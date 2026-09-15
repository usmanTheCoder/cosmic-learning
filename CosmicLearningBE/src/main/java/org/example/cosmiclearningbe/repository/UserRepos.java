package org.example.cosmiclearningbe.repository;

import org.example.cosmiclearningbe.model.Users;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import javax.swing.text.html.Option;
import java.util.Optional;

@Repository
public interface UserRepos extends JpaRepository<Users, Long> {

  Optional<Users> findByEmail(String email);
  Optional<Users> findByPassword(String password);
  Optional<Users> findByUserID(Long id);
}
