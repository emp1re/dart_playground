package main

import (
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
		r.Get("/{key}", func(w http.ResponseWriter, r *http.Request) {
			key := chi.URLParam(r, "key")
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
	data map[string][]byte
	mu   sync.RWMutex
}

func NewStorage() Storage {
	return Storage{
		data: make(map[string][]byte),
		mu:   sync.RWMutex{},
	}
}

func (s *Storage) Set(key string, value []byte) {
	s.mu.Lock()
	defer s.mu.Unlock()
	s.data[key] = value
}

func (s *Storage) Get(key string) ([]byte, bool) {
	s.mu.RLock()
	defer s.mu.RUnlock()
	value, exists := s.data[key]
	return value, exists
}
func (s *Storage) Delete(key string) {
	s.mu.Lock()
	defer s.mu.Unlock()
	delete(s.data, key)
}
