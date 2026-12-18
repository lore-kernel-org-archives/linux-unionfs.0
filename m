Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621820;
	b=qE13oRY/JYZcpOa5sSbXiBwbxW07hPRDL/MOC/N+LKdU9oRi592wNrfbKkEVWd50g+Tp
	 4UfgkSm2EAAUgYX71HvjtBZnMyUC6U46E0Yo/mJQTqKa/sxWZ8wAoxTuWsJz9Ql0PVSlv
	 O80pcoFbNwb/yxUBwWe6s106aPcNVtPdJDSY/K5JxJIrhulTrRHZwUdmgjhCRJdO7atZA
	 StH9RD491u/JEVk0uNA+MiIxxU1QxceBgrR3Etw3orUcky/GmZ/o/6hvzESkc5ksU1NDp
	 l3Qg687887EUmb+NGhh5LNmDDqLfgX2PHs1GYk0nBOfaaldIbdo8HxJC3HntIdg2H1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621820;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=YRH6LeclC+9O9+ur0bL3JLKFCH/Qsr2lyeJ5DL092kQ=;
	b=rug0NODDdtAqcCgWnCNC8Zp5YCazY0i9/ndbEAprqhAmTkJ4fJuIweRShcUX7xczReV6
	 Ny+A4a4kK/itC+ZdblVs0iX2qBCNH652XW/9dttHq5lIVukQIPq/1sOTAtXMvvNGuw5Kc
	 pA1YGUBHKdZnKKXSA0T17wEpAYoyB7F64fXF2yF+et3be2lJiEDppIw7oIQxfpNr+szW3
	 NSSQGwDktZVyAW4aO+t++7eoheXKfHRbsbN+REUkwMromJDl0WXh7eORhTwoivzjY/Y6p
	 XiLid3r3EnFpYmhUe2SNbDFNeH5O52OZE3Kjau6dl2gaO+mIWLOFJALc5eDeIahlvoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FjQkNBb/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6D61606A6B2;
	Fri, 18 Dec 2026 19:23:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FjQkNBb/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FA481F000DA;
	Fri, 18 Dec 2026 19:23:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621820;
	bh=YRH6LeclC+9O9+ur0bL3JLKFCH/Qsr2lyeJ5DL092kQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=FjQkNBb/KiiH1kVU1NZ8UdUGTsQcVwnZ9jewRkrru0cwF03eh6WE0F5Hswq3Ph+VV
	 /BY6JVOfUetGC7BnZBTGle+6eLXB+bkQmgp3DzVIWD2EHnxxy6NVa+/4NAQHej68Hv
	 AI72PiH+Rr0Lg+xxPySgTF+2QtGCf9h9o7qPafKDNKmoJ3Ctz+hgBV9lkhdIXH4ifn
	 rHx1sdpzg207DHj6v178QzPBWq6WNlnwLaX2s6NHqnoFsBWX2yWLrkoaBFFFQRDt80
	 57LaIV/df7dr71ipEO+wUaNB7mda6lghqBm6DFlIGWc9RuA0BoTFiRIS96jhhS0T6E
	 GKZBdI02dE1YA==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:54 +0100
Subject: [PATCH RFC 56/83] splice: confirm buffers without the pipe lock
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-56-363587629cf2@kernel.org>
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
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=8950; i=brauner@kernel.org;
 h=from:subject:message-id; bh=iniPVwWEtALM/37aG0H1YBu8w/6kNqRPQ57EtucxbiA=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYb5C9+dZjEO/QqyB1h3a4b71Yt2KOJDO486f
 GWWSMxZUcmJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWG+QAKCRCOsFbVPuyx
 Lbt6EACpbSo097wel09Bhu2S1+jOZRk9l7eeeg7MHh8effcmBOPiIDhIMi/pY/anKiPP62bBeci
 /1CK+h6mlQubn8X1+gqJicqQIPQJ9j7GRr8X82hPh8YpUbLGC0jPvUJcYolEBwNFzp5uAMaoC2x
 v3gM3AA2L3m128aTiXxOhyGy+KEuYeJxuRwimQwiQUbQUHe+2JycIyQUcvPwDzCp1XPs79mfNMl
 xniijZrDmgX5P7hMt/t6CSUH8Du89vCDDSBjT93bMNT7FiOdMOWGypuy0k15+Q7inLPG9i9ScaP
 dGqxqxnilNT0U+gcMs9Z8N59OqE5PuwmIkHKMxlj5HPraUYDbeFzH2ABkJSF0nT53GhQVgcwr/b
 Whms5FMGhR/n36p1Kp3suyqZOUuwe/wxGTZQywPxvThBqq59EnEUxmZ/rTEquOlAUW56PpVxp5T
 A8B8X9pJzo9oylz8EMmztIfT3agJbECGV9TG+uGbofZqMoHEllElKpEnyRVv3ZFb5qaLrBNdKj3
 ig6+0QFDyUBnoZz850beIUSgxn+OZvPUuJche+Fto4PAsYbhCQzAPZfO7VOdhM0H+FTpVRe0tqu
 JnnRyREhy8XAMQH/m2oDPOibiKQKVbSGnR6kjWPskS2Hdkj6wEKiuvQcyyTZe4zBvTaqV38jD1j
 9dbsWUSlgpJM2tA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

splice() out of a pipe confirms buffers with the pipe locked as well.
Let's do what read() does. Only use pipe_buf_try_confirm() with the pipe
locked. A buffer that it doesn't confirm is claimed and confirmed
without the pipe lock.

splice_from_pipe_feed() claims just that buffer and takes the pipe lock
back before it hands the buffer to the actor so the actors still run
with the pipe locked.

iter_file_splice_write() and splice_to_socket() drop the pipe lock for
the write anyway. A buffer that has to wait can only be the first of
what they write in one go. Otherwise the batch ends before it. We
confirm it right before the write and if that fails the splice ends
there. splice_batch_fill() and the new splice_batch_unlock() do that for
both of them. The batch has a copy of that buffer which is only filled
in and looked at if it is needed. So mark the batch __uninitialized to
not zero it for every write.

When a buffer fails to be confirmed a splice to a file now writes the
buffers before it first and ends at it as read() and a splice to a
socket already do. So far a splice to a file never wrote them.

__splice_from_pipe() can claim a buffer now and it drops the pipe lock
for it. Similar to all other consumers that do that it only takes what
was in the pipe when it started. splice_from_pipe_feed() goes up to the
head that splice_from_pipe_next() remembered.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/splice.c | 118 +++++++++++++++++++++++++++++++++++++++---------------------
 1 file changed, 78 insertions(+), 40 deletions(-)

diff --git a/fs/splice.c b/fs/splice.c
index 5d8192b6f006..20ada9fe6310 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -357,6 +357,26 @@ static inline void splice_unlock(struct pipe_inode_info *pipe,
 	}
 }
 
+/*
+ * Confirm the buffer at the tail of @pipe without the pipe lock as that may
+ * wait. @pipe is locked when we are called and the buffer is claimed in the
+ * meantime.
+ */
+static noinline int splice_confirm_tail(struct pipe_inode_info *pipe,
+					struct splice_desc *sd)
+{
+	/* We use a copy as the ring may be resized in the meantime. */
+	struct pipe_buffer buf = *pipe_buf(pipe, pipe->tail);
+	int ret;
+
+	pipe_claim(pipe, 1);
+	splice_unlock(pipe, sd);
+	ret = pipe_buf_confirm(pipe, &buf);
+	pipe_lock(pipe);
+	pipe_unclaim(pipe);
+	return ret;
+}
+
 /*
  * Take @bytes out of the claimed buffers at the tail of @pipe, which is locked.
  * The last one keeps what @bytes doesn't take of it. Returns whether the
@@ -409,7 +429,7 @@ static bool __pipe_consume_claimed(struct pipe_inode_info *pipe, size_t bytes)
 static int splice_from_pipe_feed(struct pipe_inode_info *pipe, struct splice_desc *sd,
 			  splice_actor *actor)
 {
-	unsigned int head = pipe->head;
+	unsigned int head = sd->end;
 	unsigned int tail = pipe->tail;
 	int ret;
 
@@ -420,11 +440,15 @@ static int splice_from_pipe_feed(struct pipe_inode_info *pipe, struct splice_des
 		if (sd->len > sd->total_len)
 			sd->len = sd->total_len;
 
-		ret = pipe_buf_confirm(pipe, buf);
-		if (unlikely(ret)) {
-			if (ret == -ENODATA)
-				ret = 0;
-			return ret;
+		if (unlikely(pipe_buf_try_confirm(pipe, buf))) {
+			ret = splice_confirm_tail(pipe, sd);
+			if (ret) {
+				if (ret == -ENODATA)
+					ret = 0;
+				return ret;
+			}
+			/* The ring may be a different one now. */
+			buf = pipe_buf(pipe, tail);
 		}
 
 		ret = actor(pipe, buf, sd);
@@ -620,26 +644,29 @@ ssize_t splice_from_pipe(struct pipe_inode_info *pipe, struct file *out,
 
 /* The buffers at the tail of a pipe that a splice writes out in one go. */
 struct splice_batch {
-	unsigned int nr;	/* segments */
-	unsigned int tail;	/* behind the last buffer */
-	size_t len;		/* bytes in the segments */
+	unsigned int nr;		/* segments */
+	unsigned int tail;		/* behind the last buffer */
+	size_t len;			/* bytes in the segments */
+	bool confirm;			/* @first has to be confirmed */
+	struct pipe_buffer first;	/* a copy of the first buffer then */
 };
 
 /*
  * Note in @bvec what the buffers at the tail of @pipe hold, for a write of up
  * to @sd->total_len bytes that ends at @sd->end. We take up to @max segments
- * and skip zero-length buffers. Returns the error of a buffer that can't be
- * confirmed. @b has the buffers before that one in that case.
+ * and skip zero-length buffers. A buffer that has to wait to be confirmed can
+ * only be the first one. @b has a copy of it for splice_batch_unlock() in that
+ * case.
  */
-static __always_inline int
+static __always_inline void
 splice_batch_fill(struct pipe_inode_info *pipe, const struct splice_desc *sd,
 		  struct splice_batch *b, struct bio_vec *bvec,
 		  unsigned int max)
 {
 	unsigned int tail = pipe->tail, n;
 	size_t left = sd->total_len;
-	int ret = 0;
 
+	b->confirm = false;
 	for (n = 0; !pipe_empty(sd->end, tail) && left && n < max; tail++) {
 		struct pipe_buffer *buf = pipe_buf(pipe, tail);
 		size_t this_len = buf->len;
@@ -649,9 +676,16 @@ splice_batch_fill(struct pipe_inode_info *pipe, const struct splice_desc *sd,
 			continue;
 		this_len = min(this_len, left);
 
-		ret = pipe_buf_confirm(pipe, buf);
-		if (unlikely(ret))
-			break;
+		/*
+		 * A buffer that has to wait to be confirmed can only be the
+		 * first one.
+		 */
+		if (unlikely(pipe_buf_try_confirm(pipe, buf))) {
+			if (n)
+				break;
+			b->first = *buf;
+			b->confirm = true;
+		}
 
 		bvec_set_page(&bvec[n], buf->page, this_len, buf->offset);
 		left -= this_len;
@@ -660,7 +694,20 @@ splice_batch_fill(struct pipe_inode_info *pipe, const struct splice_desc *sd,
 	b->nr = n;
 	b->tail = tail;
 	b->len = sd->total_len - left;
-	return ret;
+}
+
+/*
+ * Claim the buffers of @b and drop the pipe lock for the write. We do the
+ * wakeup that is due for the splice. A first buffer that has to wait to be
+ * confirmed is confirmed here. Returns 0 if the batch can be written.
+ */
+static __always_inline int
+splice_batch_unlock(struct pipe_inode_info *pipe, struct splice_desc *sd,
+		    struct splice_batch *b)
+{
+	pipe_claim(pipe, b->tail - pipe->tail);
+	splice_unlock(pipe, sd);
+	return b->confirm ? pipe_buf_confirm(pipe, &b->first) : 0;
 }
 
 /**
@@ -702,7 +749,7 @@ iter_file_splice_write(struct pipe_inode_info *pipe, struct file *out,
 
 	splice_from_pipe_begin(&sd);
 	while (sd.total_len) {
-		struct splice_batch b;
+		struct splice_batch b __uninitialized;
 		struct kiocb kiocb;
 		struct iov_iter from;
 
@@ -721,13 +768,7 @@ iter_file_splice_write(struct pipe_inode_info *pipe, struct file *out,
 		}
 
 		/* build the vector */
-		ret = splice_batch_fill(pipe, &sd, &b, array, nbufs);
-		if (unlikely(ret)) {
-			if (ret == -ENODATA)
-				ret = 0;
-			goto done;
-		}
-
+		splice_batch_fill(pipe, &sd, &b, array, nbufs);
 		iov_iter_bvec(&from, ITER_SOURCE, array, b.nr, b.len);
 		init_sync_kiocb(&kiocb, out);
 		kiocb.ki_pos = sd.pos;
@@ -736,9 +777,11 @@ iter_file_splice_write(struct pipe_inode_info *pipe, struct file *out,
 		 * The write can take a long time so don't keep the pipe locked
 		 * for it.
 		 */
-		pipe_claim(pipe, b.tail - pipe->tail);
-		splice_unlock(pipe, &sd);
-		ret = out->f_op->write_iter(&kiocb, &from);
+		ret = splice_batch_unlock(pipe, &sd, &b);
+		if (likely(!ret))
+			ret = out->f_op->write_iter(&kiocb, &from);
+		else if (ret == -ENODATA)
+			ret = 0;
 		pipe_lock(pipe);
 
 		sd.pos = kiocb.ki_pos;
@@ -762,7 +805,6 @@ iter_file_splice_write(struct pipe_inode_info *pipe, struct file *out,
 			sd.need_wakeup = true;
 		pipe_unclaim(pipe);
 	}
-done:
 	kfree(array);
 	splice_from_pipe_end(pipe, &sd);
 
@@ -806,19 +848,13 @@ ssize_t splice_to_socket(struct pipe_inode_info *pipe, struct file *out,
 
 	splice_from_pipe_begin(&sd);
 	while (sd.total_len) {
-		struct splice_batch b;
+		struct splice_batch b __uninitialized;
 
 		ret = splice_from_pipe_next(pipe, &sd);
 		if (ret <= 0)
 			break;
 
-		/* What comes before a buffer that can't be confirmed is sent. */
-		ret = splice_batch_fill(pipe, &sd, &b, bvec, ARRAY_SIZE(bvec));
-		if (!b.nr) {
-			if (ret == -ENODATA)
-				ret = 0;
-			break;
-		}
+		splice_batch_fill(pipe, &sd, &b, bvec, ARRAY_SIZE(bvec));
 
 		msg.msg_flags = MSG_SPLICE_PAGES;
 		if (flags & SPLICE_F_MORE)
@@ -834,9 +870,11 @@ ssize_t splice_to_socket(struct pipe_inode_info *pipe, struct file *out,
 		 * The socket can take a long time so don't keep the pipe locked
 		 * for it.
 		 */
-		pipe_claim(pipe, b.tail - pipe->tail);
-		splice_unlock(pipe, &sd);
-		ret = sock_sendmsg(sock, &msg);
+		ret = splice_batch_unlock(pipe, &sd, &b);
+		if (likely(!ret))
+			ret = sock_sendmsg(sock, &msg);
+		else if (ret == -ENODATA)
+			ret = 0;
 		pipe_lock(pipe);
 
 		if (ret <= 0) {

-- 
2.53.0

