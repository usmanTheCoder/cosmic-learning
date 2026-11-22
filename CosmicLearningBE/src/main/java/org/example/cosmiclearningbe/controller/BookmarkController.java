package org.example.cosmiclearningbe.controller;

import org.example.cosmiclearningbe.model.Bookmark;
import org.example.cosmiclearningbe.service.BookmarkService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@RestController
@CrossOrigin
public class BookmarkController {

    @Autowired
    BookmarkService service;

    @PostMapping("/bookmarks/add/{id}")
    public ResponseEntity<?> addBookmark(
            @PathVariable Long id,
            @RequestBody Bookmark request){
    try{

    Bookmark bookmarks = service.addBookmark(id,request);
    return new ResponseEntity<>(bookmarks, HttpStatus.OK);

     } catch( IllegalStateException e){

        return new ResponseEntity<>(e.getMessage(), HttpStatus.CONFLICT);

    } catch (Exception e){

    return new ResponseEntity<>(e.getMessage(), HttpStatus.INTERNAL_SERVER_ERROR);

}

    }

    @GetMapping("/fetchBookmarks/{id}")
    public ResponseEntity<?> getBookMarks(@PathVariable Long id){

        try{

        List<Bookmark> bookmarks = service.getBookmarksData(id);

        return ResponseEntity.ok(bookmarks);

        }
        catch (Exception e){

           return new ResponseEntity<>(e.getMessage(), HttpStatus.INTERNAL_SERVER_ERROR);

        }

    }

    @DeleteMapping("/deleteBookmark/{articleId}/{id}")
    public ResponseEntity<?> deleteBookmark(
            @PathVariable Long articleId,
            @PathVariable Long id){
        try {
            service.deleteBookmark(id, articleId);
            return ResponseEntity.ok("Bookmark deleted");
        } catch (RuntimeException e) {
            return new ResponseEntity<>(e.getMessage(), HttpStatus.NOT_FOUND);
        } catch (Exception e) {
            return new ResponseEntity<>(e.getMessage(), HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }


}