package com.example.crud_api;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class CharacterService {

    @Autowired
    private CharacterRepository repository;

    public List<Character> getAllCharacters() {
        return repository.findAll();
    }

    public Optional<Character> getCharacterById(Long id) {
        return repository.findById(id);
    }

    public Character addCharacter(Character character) {
        return repository.save(character);
    }

    public Character updateCharacter(Long id, Character updatedCharacter) {
        return repository.findById(id).map(character -> {
            character.setName(updatedCharacter.getName());
            character.setDescription(updatedCharacter.getDescription());
            character.setUniverse(updatedCharacter.getUniverse());
            character.setSpecies(updatedCharacter.getSpecies());
            return repository.save(character);
        }).orElse(null); 
    }

    public void deleteCharacter(Long id) {
        repository.deleteById(id);
    }

    public List<Character> getCharactersByCategory(String category) {
        return repository.findByUniverseIgnoreCase(category);
    }

    public List<Character> searchCharactersByName(String name) {
        return repository.searchByNameSubstring(name);
    }
}