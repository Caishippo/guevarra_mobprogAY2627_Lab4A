# guevarra_mobprog (Lab 4A)

Kuwentuhan - Flutter social media app replica (newsfeed, notifications, profile, post detail).

## Lab Activity 4: discussion

### How I integrated the widgets to another screen

I first made a `Post` model and one list of 20 posts (`posts_data.dart`). The newsfeed, notification and
profile screens all read from this same list, so every screen shows the same data.

To open another screen, I made the widgets clickable and passed the post to the new `DetailScreen`:
- `PostCard` and `CustomInfo` (the notification item) are each wrapped in an `InkWell` with an `onTap`
  callback. The screen that uses the widget decides what happens on tap, so the widgets stay reusable.
- On tap, the app calls `Navigator.push` with a `MaterialPageRoute` to `DetailScreen(post: post)`.
- `DetailScreen` reuses the existing widgets: `ProfileAvatar` for the profile image, `PostImage` for the
  photo, and `ActionButton` for like, comment and share. No widget was copied or rewritten.
- The like button on `DetailScreen` calls `setState` and increases `post.numOfLikes` by 1.

### Challenges and how I addressed them

1. **Passing the data to the next screen.** Sending many separate values (name, date, text, image, likes) was
   messy. I passed one `Post` object to `DetailScreen` instead.
2. **The newsfeed showed the old number of likes after going back.** `DetailScreen` and the newsfeed use the
   same `Post` object, so the count was already updated. I only needed to call `setState` after the
   navigation finished: `Navigator.push(...).then((_) => setState(() {}))`.
3. **The like count was not updating on screen.** Changing the number alone did not redraw the widget, so I
   put the increment inside `setState` in `DetailScreen`.
4. **Missing or broken images.** An empty or failing image link made the avatar blank. I added an empty
   check and an `errorBuilder`, so a person icon shows when there is no image.
5. **Many widgets on one screen.** With 20 posts, I used `ListView.builder` so only the visible cards are
   built.
6. **Notifications and posts opening different data.** I made the notifications point to real posts from the
   same list, so tapping a notification opens that exact post.
