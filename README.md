# guevarra_mobprog (Lab 4A)

Kuwentuhan - Flutter social media app replica (newsfeed, notifications, profile, post detail).

## Lab Activity 4: discussion

**What I did**
- Created a `Post` model (`lib/models/post.dart`) and a list of **20 posts** (`lib/data/posts_data.dart`).
  The newsfeed, notification and profile screens all read from this one list, so there is a single source of truth.

**Enhancements**
1. **Clickable PostCard** - the card is wrapped in an `InkWell` with an `onTap` callback. Tapping it pushes the
   new `DetailScreen` using `Navigator.push`. The notification items are clickable the same way.
2. **Notification icon as image** - `CustomInfo` uses `ProfileAvatar`, which shows the user's image (network or asset)
   and falls back to a person icon when there is no image or it fails to load.
3. **Likes increment on DetailScreen** - the like button calls `setState` and does `post.numOfLikes++`.

**Challenges and how I addressed them**
- Passing data to the next screen: passed the whole `Post` object to `DetailScreen` instead of many parameters.
- The newsfeed still showed the old like count after going back: because the `Post` object is shared, I only
  needed to call `setState` after `Navigator.push` completes (`.then((_) => setState(...))`).
- A broken or empty image URL crashed/blanked the avatar: used `errorBuilder` and an empty check to show the person icon.
- A `ListView` of 20 posts: used `ListView.builder` so only visible cards are built.
