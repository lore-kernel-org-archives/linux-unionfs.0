Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621744;
	b=dLvWEJvBQv0qb1EYtdNdOEqEYG64j9snkLHhd+0A4MMNiZNxQyHuPzIcj10hsr7hrKmK
	 hsq5lPdFIH/3hL0slrNm8upCHxVAi//vbQ0/46M7ly1icnNp7kCKDcSl0zQ7r0bLweCkF
	 MNXkalFNBRjE5U/R7pa0y8VcRNvxK165dSMw/dLvOxmKQoDHtu8ibkNmKMgiPBo/H9k3M
	 R2O8fXzwcbINm+1MCl9p6I1jeQxJ9wRdozwBbxDwe/j2U1AG9ASplluJHyLoNRS042TaJ
	 +eYhdLNfSQOREGoH78ZuM4xX6UsuVRbBO4CmG78wxx2EmAJNzP0HPdEFr7fg4ACSjVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621744;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=+WJ6mPmnQtL0dIHl2zpzXoqhCvGXCx7rUWIsY/FBaoY=;
	b=hzZb66f7DQTk/KObWn/korBRVpQGy9wLEnj8dXw9VE3G/4s4lvj6ZZW2PCzhiPOwMwh0
	 MVCJWa29tLA3xQ+/rPJNutsq2iH9r1DHJb+Ol+9UbbSS9runEe+wo7/es+J/GWe4CTXio
	 EFPgATmuXYLrRzJrawcdWbDA8DbnN1oUm6eEsHJH1xB37OzEujZF2xQXahQPUqi17Qld+
	 5KB6xmeEpjYb4azJmFBHCcxRM8pNlrZKhu3pgjyi9tBZL9NSJm9sVHittsMGfGCrJMaWt
	 pWMtn7WSwvw/JOmnw1EmIBCzMMlaM0G39gtiX5gJLBK/N7SM6qphTW5TqfJz1hvTbGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LjhoQrjY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 908A4606D8DD;
	Fri, 18 Dec 2026 19:22:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LjhoQrjY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F9B91F000D9;
	Fri, 18 Dec 2026 19:22:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621744;
	bh=+WJ6mPmnQtL0dIHl2zpzXoqhCvGXCx7rUWIsY/FBaoY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=LjhoQrjYL+xszVnTnnYUkc5PP9Wvk/jJht0+rDBgdxcjGUN1m0yKJ9Jc1ChwizKg1
	 zPLnYENBpV56Y4BMfLoX6Z0SYAMjwpitamv0uEyoZU919dZ3bBHPyGiaOC4F/0Ml2q
	 6NBUQbLOQSfTCmGakshxxnGYAU1/ri7KC9wBo2/AFy6OWJdaqXUwSxyU4lSQv4DfOj
	 Rv+OvXf7kJMweE7qRUiWsyE9PvEGOVxUzlOjuQ8EhNY7KFzMRmZnNuBoh8vjCvIppW
	 8JUuy7A5N0YGpfoY8hT07fjhddq505KdsNK+hKiAOjTHKGPRR4snfeYXDTMNG3T1VM
	 +KbuBZwigFwPw==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:38 +0100
Subject: [PATCH RFC 40/83] splice: don't hold the pipe lock across
 sock_sendmsg()
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-40-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
 Jeff Layton <jlayton@kernel.org>, Chris Mason <mason@kernel.org>, 
 Josef Bacik <josef@toxicpanda.com>, David Hildenbrand <david@kernel.org>, 
 linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
 netdev@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, 
 Jan Kara <jack@suse.cz>, fuse-devel@lists.linux.dev, 
 linux-kernel@vger.kernel.org, virtualization@lists.linux.dev, 
 linux-unionfs@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, bpf@vger.kernel.org, linux-mm@kvack.org, 
 Jens Axboe <axboe@kernel.dk>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>, 
 =?utf-8?q?Ahelenia_Ziemia=C5=84ska?= <nabijaczleweli@nabijaczleweli.xyz>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=4280; i=brauner@kernel.org;
 h=from:subject:message-id; bh=MAN88PqKMQtkTpli4xaKu3R7ungcPlPfddH8pF0h5HM=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYbeLyYFlHVCazkQvw8NfdpAVbwmz1hJUibrl
 yi8W2MScYKJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWG3gAKCRCOsFbVPuyx
 LeaWD/9t1eS4jtOYxoWDIVcq8SuiD/pUMMhq9fy6oeRIG2gN6ljYQhn4ZWlvfGFgj9TsQ9VbYpG
 FJwifS1zFhYbg3k3AgRK2NtcBlA2hsAjN8XK0mvsBYbs+g5Jw0nxLq0S/0EZAkxlh+TLitKBAz8
 +Q6cdWIpGOl8w8tFZwoCqqfiDuLh581DagnI1GzLOiPkPBilu9umEOoJx95jhVoNGb0yzuS3wdr
 b3plt4Bmw2LUYL4issH1qa39+9DT5db+6OLtk4I/q1QZO5+fcf+EqP04oVy6hjlqHveuQngoyK6
 FP4mftGXkRV+ESzZMZqSvteyrfdVo8KsOvVB/jchZY7i+BwfBZpSmOc1apDzGw+IJBgDmBeAkg6
 Sk8Q3He+SwH0h1jR6b418HTj0N/1yv4X536XqJnwdtCYLrJScIo9us0sSvKnFQfL7eXvDtoQg4b
 ixSPnGi5XvAs+i8ROenj140nWzZ/SDYDSmKBm/b/arn/Zccbj0CngIpR4krTP/6tbaw/MoFHsUd
 h5WEtP95NA3cp055fZwKMy8x3gC1ZolARzPud7ArSAIPtiaTW1CMoUnbB6MzOtjzWV6HRXjbR0Q
 qHLTaZrOvmkN06RE+21Eax05SGq1qylgGM7AtFjxEbs4MRzEEKICzgQWD8mxeZnWVSucjeqP+V+
 oZ9g6elym6awGsw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

splice_to_socket() sends with the pipe locked. If the socket is full the
splice sleeps there until the other side makes space (cf. [1]). A reader
behind a splice() into a unix socket that no one reads from:

  anon_pipe_read+0x14d/0x1040
  vfs_read+0x7e5/0xb20
  ksys_read+0x1b0/0x250

  sock_alloc_send_pskb+0x50f/0xa70
  unix_stream_sendmsg+0xbaf/0x1140
  sock_sendmsg+0x316/0x3c0
  splice_to_socket+0x94f/0x1190
  do_splice+0x92b/0x2100
  __do_splice+0x273/0x2a0
  __x64_sys_splice+0x15a/0x260

Do what iter_file_splice_write() does. Claim the buffers that are sent,
drop the pipe lock for sock_sendmsg() and take it again to remove what
was sent. splice_unlock() and __pipe_consume_claimed() do that for a
socket as well.

Note that the tail of the pipe now moves with every buffer that is
released like for a splice to a file. So far splice_to_socket() moved it
once per send. A task that looks at the pipe without the pipe lock like
poll() does sees the space a bit earlier.

Writers can fill the pipe again during the send and keep the splice
going without a scheduling point. So we only let it take what was in the
pipe when it started, as it did with the pipe locked. Like a splice to a
file it ends at the head that it saw when it started.

Nothing changes for the socket. Whether the send blocks is still up to
O_NONBLOCK on the socket and SO_SNDTIMEO, MSG_MORE is still set under
the same conditions and a short send still leaves the rest in the pipe.

[1]: https://lore.kernel.org/r/b169b3bb105b4691b778ccb991f58853c95d106c.1703126594.git.nabijaczleweli@nabijaczleweli.xyz

Reported-by: Ahelenia Ziemiańska <nabijaczleweli@nabijaczleweli.xyz>
Closes: https://lore.kernel.org/r/b169b3bb105b4691b778ccb991f58853c95d106c.1703126594.git.nabijaczleweli@nabijaczleweli.xyz
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/splice.c | 46 ++++++++++++++++++++--------------------------
 1 file changed, 20 insertions(+), 26 deletions(-)

diff --git a/fs/splice.c b/fs/splice.c
index 29b3f80c9211..c912a9167c93 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -781,17 +781,16 @@ ssize_t splice_to_socket(struct pipe_inode_info *pipe, struct file *out,
 
 	splice_from_pipe_begin(&sd);
 	while (sd.total_len) {
-		unsigned int head, tail, bc = 0;
+		unsigned int tail, bc = 0;
 		size_t remain = sd.total_len;
 
 		ret = splice_from_pipe_next(pipe, &sd);
 		if (ret <= 0)
 			break;
 
-		head = pipe->head;
 		tail = pipe->tail;
 
-		while (!pipe_empty(head, tail)) {
+		while (!pipe_empty(sd.end, tail)) {
 			struct pipe_buffer *buf = pipe_buf(pipe, tail);
 			size_t seg;
 
@@ -822,43 +821,38 @@ ssize_t splice_to_socket(struct pipe_inode_info *pipe, struct file *out,
 		msg.msg_flags = MSG_SPLICE_PAGES;
 		if (flags & SPLICE_F_MORE)
 			msg.msg_flags |= MSG_MORE;
-		if (remain && pipe_occupancy(pipe->head, tail) > 0)
+		if (remain && pipe_occupancy(sd.end, tail) > 0)
 			msg.msg_flags |= MSG_MORE;
 		if (out->f_flags & O_NONBLOCK)
 			msg.msg_flags |= MSG_DONTWAIT;
 
 		iov_iter_bvec(&msg.msg_iter, ITER_SOURCE, bvec, bc,
 			      sd.total_len - remain);
+
+		/*
+		 * The socket can take a long time so don't keep the pipe locked
+		 * for it.
+		 */
+		pipe_claim(pipe, tail - pipe->tail);
+		splice_unlock(pipe, &sd);
 		ret = sock_sendmsg(sock, &msg);
-		if (ret <= 0)
+		pipe_lock(pipe);
+
+		if (ret <= 0) {
+			pipe_unclaim(pipe);
 			break;
+		}
 
 		sd.num_spliced += ret;
 		sd.total_len -= ret;
-		tail = pipe->tail;
-		while (ret > 0) {
-			struct pipe_buffer *buf = pipe_buf(pipe, tail);
-			size_t seg = min_t(size_t, ret, buf->len);
 
-			buf->offset += seg;
-			buf->len -= seg;
-			ret -= seg;
-
-			if (!buf->len) {
-				pipe_buf_release(pipe, buf);
-				tail++;
-			}
-		}
-
-		if (tail != pipe->tail) {
-			pipe->tail = tail;
-			if (!pipe_is_private(pipe))
-				sd.need_wakeup = true;
-		}
+		/* Take out what was sent. A short send leaves the rest. */
+		if (__pipe_consume_claimed(pipe, ret))
+			sd.need_wakeup = true;
+		pipe_unclaim(pipe);
 	}
 
-	pipe_unlock(pipe);
-	splice_from_pipe_end(pipe, &sd);
+	splice_unlock(pipe, &sd);
 	return sd.num_spliced ?: ret;
 }
 #endif

-- 
2.53.0

