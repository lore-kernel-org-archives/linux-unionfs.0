Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621773;
	b=haDlM9pkLQ+JeqGyB976rj7+ZrC+BVTICOdgXiEPsZAW2ibxNWUObTgZbzHHLpPKa2at
	 XGw2xtniMtt0RieX9xrnRjIWaXPnMjZvB2plHmrCBXcYRKahAR9yBnbZZylMXVbgHKJy7
	 VZ3jr7nBprqZ8l9tFutvk8CH/kssem33K+2uRj1e9pzCO55hagQ4RJFe1binQVsuBwMYi
	 xgpTEAQgQc43498EnlKQTAJUHCF8jKw4XNGcvo/roD8VPtwoGVv50LLSLpUcGaDUC6ljE
	 +8yOtwwGRpc4u1B9l3v817yR9B2LclmU6pWR6CHFDk8rl1KwOC9viWYioEsMWZ1BWog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621773;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=nwUBONqHdWKsamJSfrPPxH5twjfMajv/uS3BhqxylHs=;
	b=c6+jrwtxLsGF0IypLBmsWHCHg1PuSBHt/lNbPK4g9nHIbyLdoGm/tilD0tY5zvGO0lCt
	 p+gNxiIszopvg+mlTQmNRcRTvpwVS5QvQldSob6ndtFhcf9usigjgk5mXLzr4tjGe0MXc
	 OjAe3zBgCMenhbkYBsPXf9QUn02+TeuitS89qeoZiqAj3ywQcUP5+imxY3sBE0arNQ0q1
	 8Tvu43LetKs+8thSF7v7dD/qLIZRydvYkB/Bwc3Lj96PqSyUUX1rGVGNE6/Z00AvH2CJl
	 jzaCiSjlS4t3m/CXkt3nQdd//QNm2q/ZqMQNTh7+cs2FNxq8kQL/TGjLA+pj6m4WCjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DzA2qA8j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2798F606A695;
	Fri, 18 Dec 2026 19:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DzA2qA8j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7499C1F000D9;
	Fri, 18 Dec 2026 19:22:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621772;
	bh=nwUBONqHdWKsamJSfrPPxH5twjfMajv/uS3BhqxylHs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=DzA2qA8jAXEk64Xcif/bXXlXpvUnd9tDEH5vhbv+UT4hE7ecgIHetmBBziFUI+fxq
	 lFV4bdxn1ehTAT/yxlq2H6ZnGcYiGphY1WG3USGv931k/rjgP5xRVc0QjpKes9ny7Q
	 BxrcQg6v7G0W6GSYTVgPvnG9meQ5Kx9zUpNcXuwHnhU6/ys03ZDZLmqV7Osmgo7pGg
	 qOWzEW4iPGJffQlwWmV+ekoOi0vIaY/oIiKm0tD4XSi6srqUYkhA/bWy7F5NUszIYH
	 9O+kxhjh9Dbqic830seGH6ZA6DYvXwiCRzhMn+932qAaAXwmTwy5rtstweEKdljWvp
	 IMK63HSRI2RWQ==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:44 +0100
Subject: [PATCH RFC 46/83] splice: don't fault with the pipe locked in
 vmsplice_to_user()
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-46-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5570; i=brauner@kernel.org;
 h=from:subject:message-id; bh=FygxvO4cMdlODPGbGDYk7sTDp/Vq9DE2Oc3/uZe/U9U=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYbowEln7EdNj/VIJeMErK2yYAA65zHHtlKAU
 Qt2qaev8/GJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWG6AAKCRCOsFbVPuyx
 LcbnEADNhzvCiqwgU3o9UqdWi3tNBxrgySLQ2buvPeTk1efDlde0h7igbF1NJU+oWkYvPJG5kY2
 WFW5OaAHM8We1gaRR4shABd1gFqXa+wjuGuOl12l1F6GcfsNGnfbVuuCaVK5VT0Td0WgTpMe6UF
 gzE3UznaM7LGYSUIazrHKkg8Om9p7E8IEdNZP4oACkj18Tf+DCzgcHEM1u1K0Bz+tTH7eyWgl3A
 mXq4dUDs1XhwF/LpzErY6a5+o/mgQ83f3C7tGQiKZbDdI7qPbZ+m8UGVkP3EdVEAjefG9XxrpMY
 0vT+b2h+9xWGrNzreaXrL39jqkHr0EwxgU9LHrUcgJUpQD6RwL5pm2hU6VS6lwMkAQIdjIH+sy2
 6KtMXuKX4Ouy9oW9laHc2v8sjyt3G8I8In31JT5Q706nNbdX5gV7IO1gHO4VURUJQxrmAzz9kQ6
 wlhuiRM+vQb1wxOXWny/hgV2mtd83JlGPeINqCJycyN/r13SXWu8hDW68MuVpUKWhoKXYCA046v
 R6pa5ebNOKyyuWl0gPX5DHWAxYTiG1CkTlog0ZqgmlSJz8vxAPwbF7tZoyxRlyKb+KLyQ1H/aKb
 I0Ulk9eCkAmHwZ+msl0ce7cLbzIt+QIaExy2YZ62iDcFIOTVY3tWMcFNCLKu14Aqa0qxxw34x0D
 Uul9mB5YLFXR07g==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

vmsplice() on the read end of a pipe copies to user memory with the pipe
locked just like read() did. Do what read() does now. Copy with page
faults disabled and if that comes up short claim a batch of buffers with
pipe_claim_tail() and copy them without the pipe lock. Like for read()
we tell the writers about the space that was made so far before we
drop the pipe lock and the call doesn't return more than what was in
the pipe when it ran into the page fault.

An actor of __splice_from_pipe() can't drop the pipe lock. The caller
holds on to the buffer and that may be in a new ring afterwards. So give
vmsplice() its own loop.

Update the comment of __splice_from_pipe() while at it. None of the
actors that it names exists anymore.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/splice.c | 116 +++++++++++++++++++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 108 insertions(+), 8 deletions(-)

diff --git a/fs/splice.c b/fs/splice.c
index 7d080567a45a..90455a090d34 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -563,8 +563,7 @@ static void splice_from_pipe_end(struct pipe_inode_info *pipe, struct splice_des
  * Description:
  *    This function does little more than loop over the pipe and call
  *    @actor to do the actual moving of a single struct pipe_buffer to
- *    the desired destination. See pipe_to_file, pipe_to_sendmsg, or
- *    pipe_to_user.
+ *    the desired destination. See pipe_to_null or pipe_to_sg.
  *
  */
 ssize_t __splice_from_pipe(struct pipe_inode_info *pipe, struct splice_desc *sd,
@@ -1701,11 +1700,101 @@ static size_t vmsplice_link_pages(struct pipe_inode_info *pipe,
 	return total;
 }
 
-static int pipe_to_user(struct pipe_inode_info *pipe, struct pipe_buffer *buf,
-			struct splice_desc *sd)
+static bool vmsplice_feed_user_consume(struct pipe_inode_info *pipe,
+				       struct splice_desc *sd, size_t len)
 {
-	int n = copy_page_to_iter(buf->page, buf->offset, sd->len, sd->u.data);
-	return n == sd->len ? n : -EFAULT;
+	struct pipe_buffer *buf = pipe_buf(pipe, pipe->tail);
+
+	buf->offset += len;
+	buf->len -= len;
+
+	sd->num_spliced += len;
+	sd->pos += len;
+	sd->total_len -= len;
+
+	if (buf->len)
+		return false;
+	pipe_buf_release(pipe, buf);
+	pipe->tail++;
+	sd->need_wakeup = true;
+	return true;
+}
+
+/* Copy a batch without the pipe lock. Returns like vmsplice_feed_user(). */
+static noinline int vmsplice_feed_user_unlocked(struct pipe_inode_info *pipe,
+						struct splice_desc *sd)
+{
+	struct pipe_buffer bufs[PIPE_DEF_BUFFERS] __uninitialized;
+	unsigned int copied, nr, i;
+
+	nr = pipe_claim_tail(pipe, sd->total_len, sd->end, bufs);
+	/* Wake the writers for the space made so far like read() does. */
+	pipe_unlock(pipe);
+	if (sd->need_wakeup) {
+		pipe_wake_writers(pipe);
+		sd->need_wakeup = false;
+	}
+	copied = pipe_copy_claimed(bufs, nr, sd->u.data);
+	pipe_lock(pipe);
+
+	/* The ring may be a different one now. */
+	for (i = 0; i < copied; i++) {
+		/* Only the last buffer of a batch can have data left. */
+		if (!vmsplice_feed_user_consume(pipe, sd, bufs[i].len) &&
+		    WARN_ON_ONCE(i + 1 < copied))
+			break;
+	}
+	pipe_unclaim(pipe);
+	if (copied < nr)
+		return -EFAULT;
+	return sd->total_len ? 1 : 0;
+}
+
+/*
+ * splice_from_pipe_feed() for user memory. A page fault there is taken
+ * without the pipe lock.
+ */
+static int vmsplice_feed_user(struct pipe_inode_info *pipe,
+			      struct splice_desc *sd)
+{
+	bool unlocked = false;
+
+	/* Up to where the pipe ended when the splice started to take. */
+	while (!pipe_empty(sd->end, pipe->tail)) {
+		struct pipe_buffer *buf = pipe_buf(pipe, pipe->tail);
+		size_t len = min_t(size_t, buf->len, sd->total_len);
+		size_t copied = 0;
+		int ret;
+
+		if (!len)
+			return 0;
+
+		ret = pipe_buf_confirm(pipe, buf);
+		if (unlikely(ret)) {
+			if (ret == -ENODATA)
+				ret = 0;
+			return ret;
+		}
+
+		/* Memory that needed a page fault once likely needs more. */
+		if (likely(!unlocked))
+			copied = pipe_buf_copy_nofault(buf, len, sd->u.data);
+		if (unlikely(copied < len)) {
+			/* Copy this buffer and more without the pipe lock. */
+			iov_iter_revert(sd->u.data, copied);
+			unlocked = true;
+			ret = vmsplice_feed_user_unlocked(pipe, sd);
+			if (ret <= 0)
+				return ret;
+			continue;
+		}
+
+		vmsplice_feed_user_consume(pipe, sd, len);
+		if (!sd->total_len)
+			return 0;
+	}
+
+	return 1;
 }
 
 /*
@@ -1730,8 +1819,18 @@ static ssize_t vmsplice_to_user(struct file *file, struct iov_iter *iter,
 
 	if (sd.total_len) {
 		pipe_lock(pipe);
-		ret = __splice_from_pipe(pipe, &sd, pipe_to_user);
+
+		splice_from_pipe_begin(&sd);
+		do {
+			ret = splice_from_pipe_next(pipe, &sd);
+			if (ret > 0)
+				ret = vmsplice_feed_user(pipe, &sd);
+		} while (ret > 0);
+		splice_from_pipe_end(pipe, &sd);
 		pipe_unlock(pipe);
+
+		if (sd.num_spliced)
+			ret = sd.num_spliced;
 	}
 
 	if (ret > 0)
@@ -1834,7 +1933,8 @@ static ssize_t vmsplice_to_pipe(struct file *file, struct iov_iter *iter,
  *	- Lots of nasty vm tricks, that are neither fast nor flexible (it
  *	  has restriction limitations on both ends of the pipe).
  *
- * Currently we punt and implement it as a normal copy, see pipe_to_user().
+ * Currently we punt and implement it as a normal copy, see
+ * vmsplice_feed_user().
  *
  */
 SYSCALL_DEFINE4(vmsplice, int, fd, const struct iovec __user *, uiov,

-- 
2.53.0

