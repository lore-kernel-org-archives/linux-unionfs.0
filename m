Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621634;
	b=TlWfjkwKV4rn9Apwl2EM+8SeDUr3rr+iChkBYeuwA1lwO26cE529qhr52g4lxd85PcS8
	 i/J1gVxQPByrYiEHvnzwSeh5tQS4wancAKQlcDJyA+5PTsUCE4XNOgv4bXos4CTLHTfEx
	 fkVuYlNdS3BQfUSl5kIjedrBrdL4+hmXwVL9oD24CbOtjizZoTq0C76wAyyjjwBa6Pv2s
	 cYZfNxZfbagMlbJOapFHWhy2OjwMpLDOngxqCFiFOj1N+79K7iybLtDcTgYDcQ9/6nsoB
	 W6KFEb8pg9D8xex9nUxW95SNpc5Gfv+iQVp6QYJo7+LS3qKTCCNJL5/BdzYOFQY9XcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621634;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=4U3rFtTtL1+tJhOvc6uW9XleMU+XQIFKY7X/EqZTM/M=;
	b=f0hxPiizYr64nPr/N3p5TJ967KlHROImI8I/urnJ7QVhd55SowvHMKc20qAgb7jIS3Fz
	 p272dWAwuGSucF51Gx7oLmZgN5L/UMpXOCvosUxbDtrsSBVyeDqVcbhkfMcfRLRNPEbOG
	 CywulR4EguPG8mhlScMzDdHpIkK02bzThlTkoTmvfSP36OTC5arzoISZHl4KH3Wy7gp+F
	 4J+LwaWzEadKac8SxzrKb3DN4PK2kRQQU092OJM6xxxB6TJ7tl7f83wPJhkDa5t6xS/jn
	 9ew4c+3GlFK2XA/HlHr4Y5G1sIW6a+pglZ5l5zUy1pDmh0mS+yUC1LE5VrtKKQdbkhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KM7BsxlA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E7E6606A337;
	Fri, 18 Dec 2026 19:20:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KM7BsxlA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E75CE1F000DB;
	Fri, 18 Dec 2026 19:20:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621634;
	bh=4U3rFtTtL1+tJhOvc6uW9XleMU+XQIFKY7X/EqZTM/M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=KM7BsxlAMuYeW8hDsCV0eX3OrwoLecmhbf+L1T5IC+Wr+I5VtOZAJ62YpKoKPyohA
	 ykfsn2XzUYCtarVZ2UMWIhUQfGuJtaNqXDckfzSj21MvAMvhJnAc6tdubiC7b79Hg3
	 hI8cXMzKFkAFVcHnlLoZDJ4QCg7REgU5Z9bSFaub9+Kp5DPHof0E2UF8U85uEc16WT
	 bsAZ61b5so3NFzIJp6G6OTF6tDwOiGa3p2rHRxtjxeLyD2UPWCbis/mYDAzQnl6X/f
	 svaFRZwB6A08QtFGXtN03Lh9Exhx9ufI99lNuWzhE3SwlpYVX7iKU6LSHVV9qUnfxV
	 gEA8oMyaooaxw==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:15 +0100
Subject: [PATCH RFC 17/83] pipe: add __pipe_lock() and __pipe_unlock()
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-17-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=7292; i=brauner@kernel.org;
 h=from:subject:message-id; bh=TUkgtVlBkE4wZ8k0zPNkwx/sKRl60LM++HsoTlTNi2o=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYa5DhogNIMPm/W6ARinkLZU8YF+ldBfsg6ni
 zHJ9sixomOJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGuQAKCRCOsFbVPuyx
 LRGUD/9KqEebbOp6WHET+qbrhtAYtcrLml+yCO1AS3QGM5gmvBMmiNMecKQ2db8OkikyhjDtkWH
 BeiULSMSIpLWKh5/IPBVOjvOjigepMegVwGkQAsey8nUnSCvqYnilCymybNvyIFneOQfliucXif
 1WBFPecFxiccgz73RbrKY17Y27ydyZ7r8hDBDyW7bAEVWHMBEtFQtKALNQkba1nxHxxgrhAuKVs
 tsOXzDFyBjKjNJKT9JlDnXsXfhm567edps6EDhXvMzNAm9B5OWby4Fg+AVKfP1/dIX2+RQCchOg
 BhkHGGhYEjuis46rp/gLzGJJxvcejJm6gakL3sp7iSr5eCLN9sxGTYnXOeKDHAitXJu9MUZVIxR
 gXPdh+MhoZCoaHtfEB5K8vYwybPeq0ojtoeXoVZpjvFPKtljLZGXu1oWaN916ota7vhla54FJF9
 IT0w6udo+WO/quOReaT6DnkHRfP/nxFuKvhOzkFQz1AG6RydIWfYSHoainxHswbWz+Ln4WX0v/E
 Z2BuoPNAlN8By1ZL4SJhJUMYQEEJaxFFjKQCWxO7fTnXR5cOqm0nsJIeSR6VNy4b1KMAZV8szCj
 Sg0/qqzDMTxPn0jRmN7+nKjo6F6HsEi0cAlTJldipKEU+GnvVX/zlC/Il9tpf+6mU7Axn1njh4s
 8WF+E3hN5xRKchA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

fs/pipe.c takes and drops the pipe lock with mutex_lock() and
mutex_unlock() in all places where it knows that the pipe has files. Add
__pipe_lock() and __pipe_unlock() for that and let pipe_lock() and
pipe_unlock() call them. We had both from commit ebec73f4752b
("introduce variants of pipe_lock/pipe_unlock for real pipes/FIFOs")
until commit 85f273a6a1e4 ("fs/pipe: Convert to lockdep_cmp_fn").

wait_for_partner() drops the lock that fifo_open() took that way with
pipe_unlock() and takes it again with pipe_lock(). A FIFO always has
files so use the new helpers there as well.

This is in preparation for later patches where unlocking a pipe has to
do more than drop the lock and where the pipe lock becomes a spinlock.
With the helpers both only need to change in one place.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c | 60 ++++++++++++++++++++++++++++++++++++------------------------
 1 file changed, 36 insertions(+), 24 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index 6cf7c995a6f3..46cc273ff094 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -86,17 +86,29 @@ static int pipe_lock_cmp_fn(const struct lockdep_map *a,
 }
 #endif
 
+/* pipe_lock() for a pipe that has files. */
+static __always_inline void __pipe_lock(struct pipe_inode_info *pipe)
+{
+	mutex_lock(&pipe->mutex);
+}
+
 void pipe_lock(struct pipe_inode_info *pipe)
 {
 	if (pipe->files)
-		mutex_lock(&pipe->mutex);
+		__pipe_lock(pipe);
 }
 EXPORT_SYMBOL(pipe_lock);
 
+/* pipe_unlock() for a pipe that has files. */
+static __always_inline void __pipe_unlock(struct pipe_inode_info *pipe)
+{
+	mutex_unlock(&pipe->mutex);
+}
+
 void pipe_unlock(struct pipe_inode_info *pipe)
 {
 	if (pipe->files)
-		mutex_unlock(&pipe->mutex);
+		__pipe_unlock(pipe);
 }
 EXPORT_SYMBOL(pipe_unlock);
 
@@ -159,7 +171,7 @@ static void anon_pipe_prefill_and_lock(struct pipe_inode_info *pipe, size_t len)
 	need = want - have;
 
 	if (!need) {
-		mutex_lock(&pipe->mutex);
+		__pipe_lock(pipe);
 		return;
 	}
 
@@ -171,7 +183,7 @@ static void anon_pipe_prefill_and_lock(struct pipe_inode_info *pipe, size_t len)
 		pages[n++] = page;
 	}
 
-	mutex_lock(&pipe->mutex);
+	__pipe_lock(pipe);
 	while (n && anon_pipe_prealloc_push(&pipe->prealloc, pages[n - 1]))
 		n--;
 
@@ -194,7 +206,7 @@ static void anon_pipe_trim_and_unlock(struct pipe_inode_info *pipe)
 
 	while (pipe->prealloc.count > PIPE_PREALLOC_KEEP)
 		excess[nexcess++] = anon_pipe_prealloc_pop(&pipe->prealloc);
-	mutex_unlock(&pipe->mutex);
+	__pipe_unlock(pipe);
 
 	while (nexcess)
 		put_page(excess[--nexcess]);
@@ -320,7 +332,7 @@ anon_pipe_read(struct kiocb *iocb, struct iov_iter *to)
 		return 0;
 
 	ret = 0;
-	mutex_lock(&pipe->mutex);
+	__pipe_lock(pipe);
 
 	/*
 	 * We only wake up writers if the pipe was full when we started reading
@@ -417,7 +429,7 @@ anon_pipe_read(struct kiocb *iocb, struct iov_iter *to)
 			ret = -EAGAIN;
 			break;
 		}
-		mutex_unlock(&pipe->mutex);
+		__pipe_unlock(pipe);
 		/*
 		 * We only get here if we didn't actually read anything.
 		 *
@@ -430,7 +442,7 @@ anon_pipe_read(struct kiocb *iocb, struct iov_iter *to)
 			return -ERESTARTSYS;
 
 		wake_next_reader = true;
-		mutex_lock(&pipe->mutex);
+		__pipe_lock(pipe);
 	}
 	if (pipe_is_empty(pipe))
 		wake_next_reader = false;
@@ -610,7 +622,7 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 		 * after waiting we need to re-check whether the pipe
 		 * become empty while we dropped the lock.
 		 */
-		mutex_unlock(&pipe->mutex);
+		__pipe_unlock(pipe);
 		if (was_empty)
 			wake_up_interruptible_sync_poll(&pipe->rd_wait, EPOLLIN | EPOLLRDNORM);
 		kill_fasync(&pipe->fasync_readers, SIGIO, POLL_IN);
@@ -667,7 +679,7 @@ static long pipe_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
 
 	switch (cmd) {
 	case FIONREAD:
-		mutex_lock(&pipe->mutex);
+		__pipe_lock(pipe);
 		count = 0;
 		head = pipe->head;
 		tail = pipe->tail;
@@ -676,16 +688,16 @@ static long pipe_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
 			count += pipe_buf(pipe, tail)->len;
 			tail++;
 		}
-		mutex_unlock(&pipe->mutex);
+		__pipe_unlock(pipe);
 
 		return put_user(count, (int __user *)arg);
 
 #ifdef CONFIG_WATCH_QUEUE
 	case IOC_WATCH_QUEUE_SET_SIZE: {
 		int ret;
-		mutex_lock(&pipe->mutex);
+		__pipe_lock(pipe);
 		ret = watch_queue_set_size(pipe, arg);
-		mutex_unlock(&pipe->mutex);
+		__pipe_unlock(pipe);
 		return ret;
 	}
 
@@ -779,7 +791,7 @@ pipe_release(struct inode *inode, struct file *file)
 {
 	struct pipe_inode_info *pipe = file->private_data;
 
-	mutex_lock(&pipe->mutex);
+	__pipe_lock(pipe);
 	if (file->f_mode & FMODE_READ)
 		pipe->readers--;
 	if (file->f_mode & FMODE_WRITE)
@@ -792,7 +804,7 @@ pipe_release(struct inode *inode, struct file *file)
 		kill_fasync(&pipe->fasync_readers, SIGIO, POLL_IN);
 		kill_fasync(&pipe->fasync_writers, SIGIO, POLL_OUT);
 	}
-	mutex_unlock(&pipe->mutex);
+	__pipe_unlock(pipe);
 
 	put_pipe_info(inode, pipe);
 	return 0;
@@ -804,7 +816,7 @@ pipe_fasync(int fd, struct file *filp, int on)
 	struct pipe_inode_info *pipe = filp->private_data;
 	int retval = 0;
 
-	mutex_lock(&pipe->mutex);
+	__pipe_lock(pipe);
 	if (filp->f_mode & FMODE_READ)
 		retval = fasync_helper(fd, filp, on, &pipe->fasync_readers);
 	if ((filp->f_mode & FMODE_WRITE) && retval >= 0) {
@@ -815,7 +827,7 @@ pipe_fasync(int fd, struct file *filp, int on)
 		if (retval < 0 && read_ret > 0)
 			fasync_helper(-1, filp, 0, &pipe->fasync_readers);
 	}
-	mutex_unlock(&pipe->mutex);
+	__pipe_unlock(pipe);
 	return retval;
 }
 
@@ -1156,10 +1168,10 @@ static int wait_for_partner(struct pipe_inode_info *pipe, unsigned int *cnt)
 
 	while (cur == *cnt) {
 		prepare_to_wait(&pipe->rd_wait, &rdwait, TASK_INTERRUPTIBLE);
-		pipe_unlock(pipe);
+		__pipe_unlock(pipe);
 		schedule();
 		finish_wait(&pipe->rd_wait, &rdwait);
-		pipe_lock(pipe);
+		__pipe_lock(pipe);
 		if (signal_pending(current))
 			break;
 	}
@@ -1204,7 +1216,7 @@ static int fifo_open(struct inode *inode, struct file *filp)
 	filp->private_data = pipe;
 	/* OK, we have a pipe and it's pinned down */
 
-	mutex_lock(&pipe->mutex);
+	__pipe_lock(pipe);
 
 	/* We can only do regular read/write on fifos */
 	stream_open(inode, filp);
@@ -1274,7 +1286,7 @@ static int fifo_open(struct inode *inode, struct file *filp)
 	}
 
 	/* Ok! */
-	mutex_unlock(&pipe->mutex);
+	__pipe_unlock(pipe);
 	return 0;
 
 err_rd:
@@ -1290,7 +1302,7 @@ static int fifo_open(struct inode *inode, struct file *filp)
 	goto err;
 
 err:
-	mutex_unlock(&pipe->mutex);
+	__pipe_unlock(pipe);
 
 	put_pipe_info(inode, pipe);
 	return ret;
@@ -1486,7 +1498,7 @@ long pipe_fcntl(struct file *file, unsigned int cmd, unsigned int arg)
 	if (!pipe)
 		return -EBADF;
 
-	mutex_lock(&pipe->mutex);
+	__pipe_lock(pipe);
 
 	switch (cmd) {
 	case F_SETPIPE_SZ:
@@ -1500,7 +1512,7 @@ long pipe_fcntl(struct file *file, unsigned int cmd, unsigned int arg)
 		break;
 	}
 
-	mutex_unlock(&pipe->mutex);
+	__pipe_unlock(pipe);
 	return ret;
 }
 

-- 
2.53.0

