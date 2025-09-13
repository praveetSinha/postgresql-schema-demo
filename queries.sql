
-- 1. Insert a new user (signup)
INSERT INTO users (full_name, email, password, profile_pic)
VALUES ('John Doe', 'john@example.com', 'hashed_password', 'https://avatar.iran.liara.run/public/42.png')
RETURNING id, email;

-- 2. Check if a user already exists by email
SELECT id, full_name, email
FROM users
WHERE email = 'john@example.com';

-- 3. Fetch a user by ID
SELECT *
FROM users
WHERE id = 1;

-- 4. Update onboarding status
UPDATE users
SET is_onboarded = TRUE,
    updated_at = NOW()
WHERE id = 1
RETURNING *;

-- 5. Update user profile details (example: bio, location)
UPDATE users
SET bio = 'Learning Spanish and open to new friends!',
    location = 'Madrid',
    updated_at = NOW()
WHERE id = 1
RETURNING *;

-- 6. Create a friend request
INSERT INTO friend_requests (sender_id, recipient_id, status)
VALUES (1, 2, 'pending')
RETURNING id, sender_id, recipient_id, status;

-- 7. Accept a friend request
UPDATE friend_requests
SET status = 'accepted',
    updated_at = NOW()
WHERE id = 5
RETURNING *;

-- 8. Get all pending friend requests for a user
SELECT fr.id, u.full_name AS sender_name, fr.status
FROM friend_requests fr
JOIN users u ON fr.sender_id = u.id
WHERE fr.recipient_id = 2 AND fr.status = 'pending';

-- 9. Get a user’s friends (all accepted requests)
SELECT u.id, u.full_name, u.email
FROM users u
WHERE u.id IN (
    SELECT sender_id FROM friend_requests WHERE recipient_id = 1 AND status = 'accepted'
    UNION
    SELECT recipient_id FROM friend_requests WHERE sender_id = 1 AND status = 'accepted'
);
