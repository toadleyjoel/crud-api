package com.example.crud_api;

import com.example.crud_api.Character;
import com.example.crud_api.CharacterService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/characters")
public class MVCController {

    @Autowired
    private CharacterService service;

    // --- STEP 5: GET endpoints returning view names ---

    @GetMapping("/all")
    public String getAllCharacters(Model model) {
        model.addAttribute("characterList", service.getAllCharacters());
        return "character-list"; // matches character-list.ftlh
    }

    @GetMapping("/{id}")
    public String getCharacterById(@PathVariable Long id, Model model) {
        Character character = service.getCharacterById(id).orElse(null);
        model.addAttribute("character", character);
        return "character-details"; // matches character-details.ftlh
    }

    // --- STEP 7: Form GET and POST mappings ---

    // Display the create form
    @GetMapping("/create")
    public String showCreateForm() {
        return "character-create"; 
    }

    // Process the create form (No @RequestBody)
    @PostMapping("/create")
    public String processCreateForm(Character character) {
        service.addCharacter(character);
        return "redirect:/characters/all"; // Redirect back to list
    }

    // Display the update form
    @GetMapping("/updateForm/{id}")
    public String showUpdateForm(@PathVariable Long id, Model model) {
        Character character = service.getCharacterById(id).orElse(null);
        model.addAttribute("character", character);
        model.addAttribute("title", "Update Character: " + id);
        return "character-update";
    }

    // Process the update form
    @PostMapping("/update")
    public String processUpdateForm(Character character) {
        service.updateCharacter(character.getCharacterId(), character);
        return "redirect:/characters/" + character.getCharacterId(); // Redirect to details
    }

    // --- STEP 8: Delete mapping (Using GET for simple HTML links) ---
    @GetMapping("/delete/{id}")
    public String deleteCharacter(@PathVariable Long id) {
        service.deleteCharacter(id);
        return "redirect:/characters/all";
    }

    // Optional: About page routing
    @GetMapping("/about")
    public String showAboutPage() {
        return "about";
    }
}