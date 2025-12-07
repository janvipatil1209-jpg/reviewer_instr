<button id="fb-login">Connect to Facebook</button>
<input id="page-id" placeholder="Enter page ID or name">
<button id="fetch-posts">Fetch Posts</button>
<div id="posts"></div>
 
<script>

  FB.login(function(response) {

    if (response.authResponse) {

      FB.api('/PAGE_ID/posts?fields=message,created_time,permalink_url,likes.summary(true),comments.summary(true)', function(response) {

        // Display posts in the #posts div

        response.data.forEach(post => {

          document.getElementById('posts').innerHTML += `
<div>
<p><strong>Caption:</strong> ${post.message}</p>
<p><strong>URL:</strong> <a href="${post.permalink_url}" target="_blank">${post.permalink_url}</a></p>
<p><strong>Timestamp:</strong> ${post.created_time}</p>
<p><strong>Likes:</strong> ${post.likes.summary.total_count}</p>
<p><strong>Comments:</strong> ${post.comments.summary.total_count}</p>
</div>

          `;

        });

      });

    }

  }, {scope: 'pages_public_content_access'});
</script>

 
