package main

import (
	"encoding/json"
	"fmt"
	"net/http"
	"sync"

	"github.com/go-chi/chi"
	"github.com/go-chi/chi/middleware"
)

func main() {

	PORT := "5000"

	// Initialize storage

	storage := NewStorage()

	r := chi.NewRouter()

	r.Use(middleware.RequestID)
	r.Use(middleware.RealIP)
	r.Use(middleware.Logger)
	r.Use(middleware.Recoverer)

	// Routes

	// Storage operations
	r.Route("/store", func(r chi.Router) {
		r.Post("/{key}", func(w http.ResponseWriter, r *http.Request) {
			key := chi.URLParam(r, "key")
			value := make([]byte, r.ContentLength)
			r.Body.Read(value)
			storage.Set(key, value)
			w.WriteHeader(http.StatusOK)
		})
		r.Get("/", func(w http.ResponseWriter, r *http.Request) {
			allData := storage.GetAll()
			b, err := json.Marshal(allData)
			if err != nil {
				http.Error(w, "Error marshalling data", http.StatusInternalServerError)
				return
			}
			w.Write(b)
		})

		r.Get("/{key}", func(w http.ResponseWriter, r *http.Request) {
			key := chi.URLParam(r, "key")
			fmt.Print("Retrieving key:", key, "\n")
			value, exists := storage.Get(key)
			if !exists {
				http.Error(w, "Key not found", http.StatusNotFound)
				return
			}
			w.Write(value)
		})
		r.Delete("/{key}", func(w http.ResponseWriter, r *http.Request) {
			key := chi.URLParam(r, "key")
			storage.Delete(key)
			w.WriteHeader(http.StatusOK)
		})

	})

	r.Get("/health", func(w http.ResponseWriter, r *http.Request) {
		w.Write([]byte("OK"))
	})

	// Account management
	r.Route("/account", func(r chi.Router) {
		r.Get("/status", func(w http.ResponseWriter, r *http.Request) {
			w.Write([]byte("Account management is not implemented yet."))
		})
	})

	// Start server
	fmt.Println("Starting storage server on :" + PORT)

	http.ListenAndServe(":"+PORT, r)

}

/*
	Storage implementation
*/

type Storage struct {
	data map[string]json.RawMessage
	mu   sync.RWMutex
}

func NewStorage() Storage {
	return Storage{
		data: make(map[string]json.RawMessage),
		mu:   sync.RWMutex{},
	}
}

func (s *Storage) Set(key string, value json.RawMessage) {
	s.mu.Lock()
	defer s.mu.Unlock()
	s.data[key] = value
	fmt.Println("Set key:", key, string(value))
}

func (s *Storage) Get(key string) (json.RawMessage, bool) {
	s.mu.RLock()
	defer s.mu.RUnlock()
	value, exists := s.data[key]
	return value, exists
}

func (s *Storage) GetAll() []json.RawMessage {
	s.mu.RLock()
	defer s.mu.RUnlock()
	var copiedData []json.RawMessage
	for _, v := range s.data {
		copiedData = append(copiedData, v)
	}
	return copiedData
}

func (s *Storage) Delete(key string) {
	s.mu.Lock()
	defer s.mu.Unlock()
	delete(s.data, key)
	fmt.Println("Deleted key:", key)
}
