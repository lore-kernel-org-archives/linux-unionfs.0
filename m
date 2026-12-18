Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621825;
	b=oxTlAXiJ2gzGkrgbYRkvrA3DTDV6mtgVAv6PA4hka/XVpkA4Q+7Jrk8vSJvGM6j3Nhw4
	 TbXnjINPI2TvnMtVoi2GhV0HU6enxdYGuyxlSVkl4YLaZnHMf3X9bQ2DGh3qrVFoxeWXc
	 O5jWbkFacZniMpumF3I/slw51BwimPzg3mD+DsvoZEzr4zov1LFfxZ4RWgXikoJav6Fr/
	 kwfHqXCgl+DtSihAAXUdwWGDjEuhhuvpsLboouW2Qb+vM/q5D17X3F3/IbjJjV8Y5U1sC
	 fAjajWQaUVgC042h8pgm/9m+wzANT34LqgsLvU9FgVAEtAz+oSlfJ8eh9V3Ldns7FGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621825;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=pZjUKDwMdgsqrUvNeBWf4yuv5fKOu/3ZDfvHQU366z8=;
	b=xfLYS88y54/ZUfX7tX6LMvrPlAX6pxNKOJZG1Bu1O3JIeP7bZwTw1HU22Q62A6oJHaLd
	 4OX7x+D/kSc/V+AVLaETPVUmpxnG3w3RmJAdO9xKN1/Qg7j+PZ8S/QLor8P6u8VZSy9l/
	 vlPE69oEvDHhjSxIM825SYzKNZd2jQLNhjJjhPmLKW/Jyc8X5k98CJZVyw4GpYe7OxnAG
	 EP7/zscTF7Z00dEgVHOczzwun3dlOWsMULsDmy0Cdwyc9Wrsw5ySfEl5l8/BvzZ/uyEl5
	 QQ2q6LmOr2n64aWc6qXA51Wotahshv539afJwXh1W9Ph2CLQlgBp3oO02aafAjAx70Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=babdZWOd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3233E606B9C2;
	Fri, 18 Dec 2026 19:23:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=babdZWOd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D39E51F000D9;
	Fri, 18 Dec 2026 19:23:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621825;
	bh=pZjUKDwMdgsqrUvNeBWf4yuv5fKOu/3ZDfvHQU366z8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=babdZWOdWOyQ+4uKKwueX1zKaeIcp2kfIe2eDecwN4Wiy7DzelbczIADOBBK+GMZf
	 874djJghVxVFeYwrYRGqRNActn+fpk8UZJuWf0vyxm9HBIJhvAUONam4hsBDJNXLpL
	 9gAvowtlJr+1LZDv+gx+hmxedE4nBaAATVoXGiw52g4v5SX1AaHpzzTHMz3wO0MWGh
	 ojP90Ue2rYGmFLqK3IoqmMkXcJKr3ta4+ylEhgavqcBhAyqGX6v8ya30GPs8ewDWZ7
	 i88hLXNvgA1ugL4J2zrzmpeI+MiRBA9gObNCSX9aEXPLXlmkiBldl9fjj4l++8NDRh
	 0pVPnmJZOCB0Q==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:55 +0100
Subject: [PATCH RFC 57/83] pipe: allocate the ring of F_SETPIPE_SZ without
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-57-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=8844; i=brauner@kernel.org;
 h=from:subject:message-id; bh=mBu84YUVp6UbMniG+DYFLEaSjBexXmdkpqaVOaV1KoE=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYb6CsEjiKCW9QLQolfTItQ2I/4zjuNjvTUAx
 Ho4UvSqnA2JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWG+gAKCRCOsFbVPuyx
 LVRAEADKoLr0cXcPGu4R//0/0awEYg3ezYQM0pAfH8SinNDtiTEppnV1johxwfH/T3TNBBOdN1K
 o23mnQrh4FqHWYwpckwvDqKIHvYCC1zYtHUuEFSBPdcXOQQ+eGdbzeH4cLnSqc5JGFX7J0AR10W
 IGs7RClq9qMa9Ee5v3lwtgDSax0Ze7jbHY+4NSGbgJn9Wv8AhtKgFKhcYJHMiaNyLs554Br1ENC
 sadvZJMQ7R5SHNbaZtjro5JlxdrqFF/U5Dogd+ozoA6OyjZH8Qx6736EAtHw3+GD0ZVbxedp1At
 OHQctL2/3d1aBpXl3s5tPSRCcWp7PQpBoYS3WsgMRQcd3QZkF/tZcV0zoxNMowuuN17sl6ZRi5c
 MMBYTOq2l0bFP0HflxN55dphM+gZFrYLCTREVMe6JT2cZ/bVDo27T/TKqDnx42H19obZjxZepME
 w9NZK6Mf0t3g589ZRG+dbNWr8JuAiHKpFQc4dX7qPK/UtmAyYqj4QqpRDYMVod4IVTc0Pu2msbr
 RUGnx/granG4vkKjk5zzG2YGqpfUu7HfW/61Pvl2bzz4yvsfJGrAVyQCJR3ve4Mzq3JSymfttoU
 ki0m+RAs6/QBAZizCjF/jD55ALbOgCyEIGGEgqStj4hSHBP6KwlA7UFiPUDj2RnGtI3klm1GWt/
 MzDtawYMMyPdACQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

F_SETPIPE_SZ allocates the new ring with the pipe locked. A big one is
charged to the memory cgroup in one go and a cgroup that is over its
memory.high throttles the task right there for seconds while all other
tasks that want the pipe wait behind it:

  __mem_cgroup_handle_over_high+0x57a/0x7c0
  try_charge_memcg+0xb87/0x1100
  __memcg_kmem_charge_page+0x1dd/0x610
  __kmalloc_noprof+0x592/0x7c0
  pipe_resize_ring+0x31/0x550
  pipe_fcntl+0x742/0xc00
  do_fcntl+0xd69/0x1640

So we look at the request with the pipe locked as before. If it may go
ahead but there's no ring for it yet then we give the user back what it
was charged, drop the pipe lock, allocate the ring and look again. The
pipe may look different at that point. We remember what capable()
returned the first time so it's called when and as often as before.
pipe_resize_ring() takes the ring from its caller for that and hands
back the old one which is freed once the pipe lock is dropped.

Note that capable() is still called with the pipe locked. That's fine
when the pipe lock becomes a spinlock later on. ipcperms() calls
ns_capable() under rcu_read_lock() as well.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c                 | 82 +++++++++++++++++++++++++++++++++++------------
 include/linux/pipe_fs_i.h |  4 ++-
 kernel/watch_queue.c      |  7 +++-
 3 files changed, 71 insertions(+), 22 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index 347524ae012a..b0dc3e2360e6 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -2363,25 +2363,33 @@ unsigned int round_pipe_size(unsigned int size)
 	return roundup_pow_of_two(size);
 }
 
+struct pipe_buffer *pipe_alloc_ring(unsigned int nr_slots)
+{
+	return kzalloc_objs(struct pipe_buffer, nr_slots,
+			    GFP_KERNEL_ACCOUNT | __GFP_NOWARN);
+}
+
 /*
- * Resize the pipe ring to a number of slots.
+ * Resize the pipe ring to a number of slots, with a ring of that many from
+ * pipe_alloc_ring() in *@ring. On success *@ring is the old ring, which the
+ * caller frees once the pipe is unlocked. Without a ring it returns 0 if the
+ * size is possible and the caller allocates it without the pipe lock.
  *
  * Note the pipe can be reduced in capacity, but only if the current
  * occupancy and what is reserved don't exceed nr_slots; if they do, EBUSY
  * will be returned instead.
  */
-int pipe_resize_ring(struct pipe_inode_info *pipe, unsigned int nr_slots)
+int pipe_resize_ring(struct pipe_inode_info *pipe, unsigned int nr_slots,
+		     struct pipe_buffer **ring)
 {
-	struct pipe_buffer *bufs;
+	struct pipe_buffer *bufs = *ring;
 	unsigned int head, tail, mask, n;
 
 	/* nr_slots larger than limits of pipe->{head,tail} */
 	if (unlikely(nr_slots > (pipe_index_t)-1u))
 		return -EINVAL;
-
-	bufs = kzalloc_objs(*bufs, nr_slots, GFP_KERNEL_ACCOUNT | __GFP_NOWARN);
-	if (unlikely(!bufs))
-		return -ENOMEM;
+	if (!bufs)
+		return 0;
 
 	spin_lock_irq(&pipe->rd_wait.lock);
 	mask = pipe->ring_size - 1;
@@ -2391,7 +2399,6 @@ int pipe_resize_ring(struct pipe_inode_info *pipe, unsigned int nr_slots)
 	n = pipe_occupancy(head, tail);
 	if (nr_slots < n + pipe->reserved) {
 		spin_unlock_irq(&pipe->rd_wait.lock);
-		kfree(bufs);
 		return -EBUSY;
 	}
 
@@ -2399,7 +2406,7 @@ int pipe_resize_ring(struct pipe_inode_info *pipe, unsigned int nr_slots)
 	for (; n; n--, tail++)
 		bufs[tail & (nr_slots - 1)] = pipe->bufs[tail & mask];
 
-	kfree(pipe->bufs);
+	*ring = pipe->bufs;
 	pipe->bufs = bufs;
 	pipe->ring_size = nr_slots;
 	if (pipe->max_usage > nr_slots)
@@ -2417,11 +2424,31 @@ int pipe_resize_ring(struct pipe_inode_info *pipe, unsigned int nr_slots)
 	return 0;
 }
 
+/* F_SETPIPE_SZ allocates the ring without the pipe lock and then looks again. */
+struct pipe_resize {
+	struct pipe_buffer *bufs;	/* the new ring, then the old one */
+	int sys_resource, sys_admin;	/* what capable() said, -1 if not asked */
+};
+
+/*
+ * What capable() said before the ring was allocated holds after it. This way we
+ * call it just when and as often as if we had looked at the pipe once.
+ */
+static bool pipe_resize_capable(struct pipe_resize *rs, int cap)
+{
+	int *granted = cap == CAP_SYS_ADMIN ? &rs->sys_admin : &rs->sys_resource;
+
+	if (*granted < 0)
+		*granted = capable(cap);
+	return *granted;
+}
+
 /*
- * Allocate a new array of pipe buffers and copy the info over. Returns the
- * pipe size if successful, or return -ERROR on error.
+ * Move the buffers to a ring of @arg bytes. Returns the pipe size if
+ * successful, 0 if it may but @rs has no ring yet, or -ERROR on error.
  */
-static long pipe_set_size(struct pipe_inode_info *pipe, unsigned int arg)
+static long pipe_set_size(struct pipe_inode_info *pipe, unsigned int arg,
+			  struct pipe_resize *rs)
 {
 	unsigned long user_bufs;
 	unsigned int nr_slots, size;
@@ -2444,7 +2471,8 @@ static long pipe_set_size(struct pipe_inode_info *pipe, unsigned int arg)
 	 * if the user is currently over a limit.
 	 */
 	if (nr_slots > pipe_slots(pipe) &&
-			size > pipe_max_size && !capable(CAP_SYS_RESOURCE))
+			size > pipe_max_size &&
+			!pipe_resize_capable(rs, CAP_SYS_RESOURCE))
 		return -EPERM;
 
 	user_bufs = account_pipe_buffers(pipe->user, pipe->nr_accounted, nr_slots);
@@ -2452,13 +2480,14 @@ static long pipe_set_size(struct pipe_inode_info *pipe, unsigned int arg)
 	if (nr_slots > pipe_slots(pipe) &&
 			(too_many_pipe_buffers_hard(user_bufs) ||
 			 too_many_pipe_buffers_soft(user_bufs)) &&
-			pipe_is_unprivileged_user()) {
+			!pipe_resize_capable(rs, CAP_SYS_RESOURCE) &&
+			!pipe_resize_capable(rs, CAP_SYS_ADMIN)) {
 		ret = -EPERM;
 		goto out_revert_acct;
 	}
 
-	ret = pipe_resize_ring(pipe, nr_slots);
-	if (ret < 0)
+	ret = pipe_resize_ring(pipe, nr_slots, &rs->bufs);
+	if (ret < 0 || !rs->bufs)
 		goto out_revert_acct;
 
 	return pipe_slots(pipe) * PAGE_SIZE;
@@ -2530,6 +2559,7 @@ static int pipe_shrink_wait(struct pipe_inode_info *pipe, unsigned int arg,
 
 long pipe_fcntl(struct file *file, unsigned int cmd, unsigned int arg)
 {
+	struct pipe_resize rs = { .sys_resource = -1, .sys_admin = -1 };
 	struct pipe_inode_info *pipe;
 	long ret;
 
@@ -2541,10 +2571,19 @@ long pipe_fcntl(struct file *file, unsigned int cmd, unsigned int arg)
 
 	switch (cmd) {
 	case F_SETPIPE_SZ:
-		ret = pipe_shrink_wait(pipe, arg, file->f_flags & O_NONBLOCK);
-		if (ret)
-			return ret;
-		ret = pipe_set_size(pipe, arg);
+		for (;;) {
+			ret = pipe_shrink_wait(pipe, arg, file->f_flags & O_NONBLOCK);
+			if (ret)
+				goto out;
+			ret = pipe_set_size(pipe, arg, &rs);
+			if (ret || rs.bufs)
+				break;
+			__pipe_unlock(pipe);
+			rs.bufs = pipe_alloc_ring(round_pipe_size(arg) >> PAGE_SHIFT);
+			if (!rs.bufs)
+				return -ENOMEM;
+			__pipe_lock(pipe);
+		}
 		break;
 	case F_GETPIPE_SZ:
 		ret = pipe_slots(pipe) * PAGE_SIZE;
@@ -2555,6 +2594,9 @@ long pipe_fcntl(struct file *file, unsigned int cmd, unsigned int arg)
 	}
 
 	__pipe_unlock(pipe);
+out:
+	/* The old ring, or one that wasn't needed after all. */
+	kfree(rs.bufs);
 	return ret;
 }
 
diff --git a/include/linux/pipe_fs_i.h b/include/linux/pipe_fs_i.h
index 269efb73a831..556c8b3a88f8 100644
--- a/include/linux/pipe_fs_i.h
+++ b/include/linux/pipe_fs_i.h
@@ -388,7 +388,9 @@ bool too_many_pipe_buffers_hard(unsigned long user_bufs);
 bool pipe_is_unprivileged_user(void);
 
 /* for F_SETPIPE_SZ and F_GETPIPE_SZ */
-int pipe_resize_ring(struct pipe_inode_info *pipe, unsigned int nr_slots);
+struct pipe_buffer *pipe_alloc_ring(unsigned int nr_slots);
+int pipe_resize_ring(struct pipe_inode_info *pipe, unsigned int nr_slots,
+		     struct pipe_buffer **ring);
 long pipe_fcntl(struct file *, unsigned int, unsigned int arg);
 struct pipe_inode_info *get_pipe_info(struct file *file, bool for_splice);
 
diff --git a/kernel/watch_queue.c b/kernel/watch_queue.c
index e2bdd5fb0db1..ffb28b9ba69b 100644
--- a/kernel/watch_queue.c
+++ b/kernel/watch_queue.c
@@ -237,6 +237,7 @@ long watch_queue_set_size(struct pipe_inode_info *pipe, unsigned int nr_notes)
 	struct watch_queue *wqueue = pipe->watch_queue;
 	struct page **pages;
 	unsigned long *bitmap;
+	struct pipe_buffer *bufs;
 	unsigned long user_bufs;
 	int ret, i, nr_pages;
 
@@ -262,7 +263,11 @@ long watch_queue_set_size(struct pipe_inode_info *pipe, unsigned int nr_notes)
 	}
 
 	nr_notes = nr_pages * WATCH_QUEUE_NOTES_PER_PAGE;
-	ret = pipe_resize_ring(pipe, roundup_pow_of_two(nr_notes));
+	ret = -ENOMEM;
+	bufs = pipe_alloc_ring(roundup_pow_of_two(nr_notes));
+	if (bufs)
+		ret = pipe_resize_ring(pipe, roundup_pow_of_two(nr_notes), &bufs);
+	kfree(bufs);
 	if (ret < 0)
 		goto error;
 

-- 
2.53.0

