package org.example.cosmiclearningbe.repository;

import org.example.cosmiclearningbe.model.Bookmark;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface BookmarkRepository extends JpaRepository<Bookmark, Long> {

    int countByUser_UserID(Long userId);


    void deleteByUser_UserIDAndArticleId(Long userId, Long articleId);

    boolean existsByUser_UserIDAndArticleId(Long userId, Long articleId);

    List<Bookmark> findByUser_UserID(Long userID);

    Optional<Bookmark> findByUser_UserIDAndArticleId(Long userId, Long articleId);
}