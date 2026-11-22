package org.example.cosmiclearningbe.service;

import org.example.cosmiclearningbe.model.Bookmark;
import org.example.cosmiclearningbe.model.UserProfile;
import org.example.cosmiclearningbe.model.Users;
import org.example.cosmiclearningbe.repository.BookmarkRepository;
import org.example.cosmiclearningbe.repository.UserProfileRepo;
import org.example.cosmiclearningbe.repository.UserRepos;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.awt.print.Book;
import java.util.List;
import java.util.Objects;
import java.util.Optional;

@Service
public class BookmarkService {

    @Autowired
    BookmarkRepository repository;

    @Autowired
    UserRepos userRepository;

    @Autowired
    UserProfileRepo profileRepository;
    public Bookmark addBookmark(Long userId, Bookmark request){

        Users user = userRepository.findById(userId)
                .orElseThrow(() -> new RuntimeException("User not found"));
        UserProfile profileBookmarks = profileRepository.findByForeignUserId_UserID(userId).
                orElseThrow(() -> new RuntimeException("User not found"));

        Optional<Bookmark>  checkDuplicates = repository.findByUser_UserIDAndArticleId(userId, request.getArticleId());

        if(checkDuplicates.isPresent()){

            throw new IllegalStateException("already bookmarked article");

        }

        Bookmark bookmark = new Bookmark();
        bookmark.setUser(user);
        bookmark.setArticleId(request.getArticleId());
        bookmark.setTitle(request.getTitle());
        bookmark.setImageUrl(request.getImageUrl());
        bookmark.setUrl(request.getUrl());

        Bookmark bookmarkSaving = repository.save(bookmark);


        int countBookmark = repository.countByUser_UserID(userId);

        profileBookmarks.setBookmarks(countBookmark);

        profileRepository.save(profileBookmarks);
        return bookmarkSaving;
    }

    public void removeBookmark(Long userId, Long articleId){
        repository.deleteByUser_UserIDAndArticleId(userId, articleId);
    }

    public int countBookmarks(Long userId){
        return repository.countByUser_UserID(userId);
    }

    public boolean isBookmarked(Long userId, Long articleId){
        return repository.existsByUser_UserIDAndArticleId(userId, articleId);
    }

    public List<Bookmark> getBookmarksData(Long id) {

        return repository.findByUser_UserID(id);

    }

        public void deleteBookmark(Long userId, Long articleId){

            Bookmark bookmark =
                    repository.findByUser_UserIDAndArticleId(userId, articleId)
                            .orElseThrow(() ->
                                    new RuntimeException("Bookmark not found"));


            repository.delete(bookmark);

            int count = repository.countByUser_UserID(userId);

            UserProfile profile = profileRepository
                    .findByForeignUserId_UserID(userId)
                    .orElseThrow(() ->
                            new RuntimeException("Profile not found"));

            profile.setBookmarks(count);
            profileRepository.save(profile);

        }

}