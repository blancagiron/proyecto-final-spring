package es.blanca.jpa.adapter;

import es.blanca.domain.model.User;
import es.blanca.domain.port.UserRepository;
import es.blanca.jpa.entity.UserEntity;
import es.blanca.jpa.mapper.UserPersistenceMapper;
import es.blanca.jpa.repository.UserJpaRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

@Repository
@RequiredArgsConstructor
public class UserRepositoryAdapter implements UserRepository {

	private final UserJpaRepository userJpaRepository;
	private final UserPersistenceMapper userPersistenceMapper;

	@Override
	public void deleteById(Long userId) {
		userJpaRepository.deleteById(userId);
	}

	@Override
	public boolean existsById(Long userId) {
		return userJpaRepository.existsById(userId);
	}

	@Override
	public Optional<User> findByEmail(String email) {
		return userJpaRepository.findByEmail(email).map(userPersistenceMapper::toDomain);
	}

	@Override
	public boolean existsByEmail(String email) {
		return userJpaRepository.existsByEmail(email);
	}

	@Override
	public User save(User user) {
		UserEntity  userEntity = userPersistenceMapper.toEntity(user);
		UserEntity savedEntity = userJpaRepository.save(userEntity);
		return userPersistenceMapper.toDomain(savedEntity);
	}

	@Override
	public Optional<User> findById(Long id) {
		return userJpaRepository.findById(id).map(userPersistenceMapper::toDomain);
	}

	@Override
	public List<User> findAll() {
		return userJpaRepository.findAll().stream()
				.map(userPersistenceMapper::toDomain)
				.collect(Collectors.toList());
	}


}
