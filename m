Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621839;
	b=HMh3FcwGkd0/4a2DpCSsRVDZhoNZN/qLY62J9ralXqe0XkIgq/cijA2jaNUgsRofdfUk
	 M39tuZ+h7uJAuVbhclAb6Q/cGRB6NRzUkaun7Vy9zjLIodJ3IoD9AQBG0qUjvyZjofkxq
	 dLVq2RQtzTWS6Y7XEzqAYjH+plCJrVd8ZBG8A1MrMlRXfOkoeKwwFGv/XBpw5/8ej6g0h
	 WNyZy4AQ1CQiTdVhymbmNCVPmwE70k9Aw1lKNQLawbYDFZ+SIdFZCJu525TYxgLbET13Q
	 h5MQnTQSWyD3MHriT0g12WbH3R5cr2ou9zWfaD0eu2r0uS4fre/nrMNyNcamZCtRAyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621839;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=tQzN1dguMOCIMO31FR6ybOoMwwNvwZX4ozCLBcPIdjU=;
	b=bln+iuR8gloPzeKl+MRXT2gLCC6xT+Q0VFWEuHxvv3KKXzMyVIHAXddayGktosmz0vti
	 anBAW7BzqMcqQz7JBNcevIRJh8reF0/SNQC66lC8b40WfVK9CzDKn5Z/tp8mufDMtfKaD
	 t3UhSQsQ1W5YwKaRoTHwHIcHC/XELZvcDB2/UbAcUC2aC6jPTx/uS/gY7xPUBl4zzfEXs
	 eIo7BU2kzRNY+gCDJR2EGGWz2Z+Q1reY/2J6WbozfRN2bm1XpufdSjS3KRm6Z6m8rdKPE
	 uIqpginBF2HFas6KhJapB6UPGHIwot6/u9SHG6wivhF/JZqxv2ziu+q8W+Vur5kgJkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c+MfzWUz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E11C60704E3;
	Fri, 18 Dec 2026 19:23:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c+MfzWUz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0F661F000D9;
	Fri, 18 Dec 2026 19:23:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621839;
	bh=tQzN1dguMOCIMO31FR6ybOoMwwNvwZX4ozCLBcPIdjU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=c+MfzWUzrpGf0mEwVuBOcsWA2UAjAICZIz7IUIWfx4bk+LvyfT9YvahEbeOBw4YJs
	 RmWeb38dRpJL3vopGy6Q+xqXRyX8mUZ6YVC5WCThcG5GJBw3qE0sosIO0UTqDrs737
	 oGX3uOExSw5gc8ou7NYoGL2J1XDB5LiFzKpY1Z3GgEkq8S9960mlJl/pWiUtotNxM4
	 7L7jGAfkRgHHEMW3uQVCRMmVDzGOWQpqcy2bRP4r97HbqR7n2Qq47D7N8NLMZBOSxJ
	 L87nNpemXUHw1w2t80V5UhujqyLNCH+qiz8swn+CaLd6UR8xA5ZkbG8v9RiiT9HVX/
	 /il7YOgNhhMBA==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:58 +0100
Subject: [PATCH RFC 60/83] fuse: allocate the buffers of a splice without
 the pipe lock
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-60-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3696; i=brauner@kernel.org;
 h=from:subject:message-id; bh=CGValEbTHiAHQ061cdI/9Px2j5CtbXLm8y7fVByTCU4=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYb/cFe3Dz+87DTv8ZzhKNIO5+6weapkpb/AD
 DAZfp3pw8mJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWG/wAKCRCOsFbVPuyx
 LYOQEACD8Wesw2ZwqAqrE5/vZPqAf9+NmR+L3MW15+iWX3vuZWwvFGu+mugZsIzTawMD1KPkDaG
 GsLrJmF9d6ffgZmjCnO5r5qKuUk/7F9BVYrwJ8bBqwSBcn7ziksou5H8uMqE562vfoOsf3ThQBi
 AILyB0zRGntSXVffIxX63Xj7RLysjrLmiPMYHzpOeMIyziAmcuQA34ypSpvIMsKUIff5ttIKZqP
 EfzD8zYLCf3fj1kjITK6L/b0MJkVGZE4/vp34e50HrBC4Z2hI8uSew8JgEPDefUL7s9T3sYl+OK
 Fr7QlJgwc/oVxBxYQt/g/pHN4kUvEqhZIV2FuIhsYFBmTQz+H/PQ3PIqjIKeByinFlBJ9D2YG09
 00IAquQVF2kgVzLcWPad6NtA7Ppmt092Bl5k8TNj4Pzu/1tSfcfdSu8vGcW4kbvUq8zDnQkKE2h
 utLGomro4Il2wlIL3mro0aXFyNe+bzehGh1fxWzIWDcpB7rfRBu+G8PDAGfN9ktvs0atEj6WY+x
 Ij74F1ogxC6Q3M9Sy1lOa8DCXI6xMUB1653GV9tp2ToAf0Y4rKY/6EMpBmgO64IxsXOxzl42MKx
 1D9d0DOsJpxLIS+jF9qctlDZvIIQrU9Cv6aG0ZkeN6eTDX4Bl3d0/h5BfiGhOy65tk3rGYrXPmh
 P1GkFN2tfXVrFjg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

fuse_dev_splice_write() allocates the array that it moves the pipe
buffers to with the pipe locked. Allocate it before the pipe is locked
for what is in the pipe at that point. If there's more once the pipe is
locked we drop the lock, allocate a bigger one and look again. An
allocation that failed is reported after waiting for a claim as before.

Add pipe_buf_usage_lockless() for the estimate.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/fuse/dev.c             | 48 +++++++++++++++++++++++++++++------------------
 include/linux/pipe_fs_i.h | 13 +++++++++++++
 2 files changed, 43 insertions(+), 18 deletions(-)

diff --git a/fs/fuse/dev.c b/fs/fuse/dev.c
index a93dd7f6fa88..aa67a16c6224 100644
--- a/fs/fuse/dev.c
+++ b/fs/fuse/dev.c
@@ -1903,28 +1903,41 @@ static ssize_t fuse_dev_splice_write(struct pipe_inode_info *pipe,
 	if (!fud)
 		return -EPERM;
 
-	pipe_lock(pipe);
+	/* For what is in the pipe now, allocated without the pipe lock. */
+	count = pipe_buf_usage_lockless(pipe);
+	bufs = kvmalloc_objs(struct pipe_buffer, count);
 
-	/*
-	 * This doesn't wait for data but another task may still be at
-	 * the tail.
-	 */
-	ret = pipe_wait_unclaimed(pipe, flags & SPLICE_F_NONBLOCK);
-	if (ret)
-		return ret;
+	for (;;) {
+		pipe_lock(pipe);
 
-	head = pipe->head;
-	tail = pipe->tail;
-	count = pipe_occupancy(head, tail);
-	/* Writers only wait for space if the pipe is full. */
-	was_full = pipe_full(head, tail, pipe->max_usage);
+		/*
+		 * This doesn't wait for data but another task may still be at
+		 * the tail.
+		 */
+		ret = pipe_wait_unclaimed(pipe, flags & SPLICE_F_NONBLOCK);
+		if (ret)
+			goto out_unlocked;
 
-	bufs = kvmalloc_objs(struct pipe_buffer, count);
-	if (!bufs) {
+		head = pipe->head;
+		tail = pipe->tail;
+		if (bufs && pipe_occupancy(head, tail) <= count)
+			break;
+
+		/*
+		 * It filled up in the meantime so allocate a bigger one and
+		 * check again.
+		 */
+		count = pipe_occupancy(head, tail);
 		pipe_unlock(pipe);
-		return -ENOMEM;
+		kvfree(bufs);
+		bufs = kvmalloc_objs(struct pipe_buffer, count);
+		if (!bufs)
+			return -ENOMEM;
 	}
 
+	/* Writers only wait for space if the pipe is full. */
+	was_full = pipe_full(head, tail, pipe->max_usage);
+
 	nbuf = 0;
 	rem = 0;
 	for (idx = tail; !pipe_empty(head, idx) && rem < len; idx++)
@@ -1981,14 +1994,13 @@ static ssize_t fuse_dev_splice_write(struct pipe_inode_info *pipe,
 			pipe_buf_release(pipe, buf);
 	}
 	pipe_unlock(pipe);
-
 	/* Like a read(), tell the writers about the buffers that were taken out. */
 	if (taken) {
 		if (was_full)
 			wake_up_interruptible_sync_poll(&pipe->wr_wait, EPOLLOUT | EPOLLWRNORM);
 		kill_fasync(&pipe->fasync_writers, SIGIO, POLL_OUT);
 	}
-
+out_unlocked:
 	kvfree(bufs);
 	return ret;
 }
diff --git a/include/linux/pipe_fs_i.h b/include/linux/pipe_fs_i.h
index 556c8b3a88f8..72e11b2ec08f 100644
--- a/include/linux/pipe_fs_i.h
+++ b/include/linux/pipe_fs_i.h
@@ -276,6 +276,19 @@ static inline bool pipe_is_full_lockless(const struct pipe_inode_info *pipe)
 	return pipe_full(idx.head, idx.tail, max_usage);
 }
 
+/**
+ * pipe_buf_usage_lockless - The number of buffers without the pipe lock
+ * @pipe: the pipe
+ *
+ * Like pipe_is_empty_lockless(), for an estimate.
+ */
+static inline unsigned int pipe_buf_usage_lockless(const struct pipe_inode_info *pipe)
+{
+	union pipe_index idx = { .head_tail = READ_ONCE(pipe->head_tail) };
+
+	return pipe_occupancy(idx.head, idx.tail);
+}
+
 /**
  * pipe_buf_usage - Return how many pipe buffers are in use
  * @pipe: the pipe

-- 
2.53.0

