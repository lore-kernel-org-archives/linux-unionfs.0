Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621882;
	b=mZhCEq9Xtix+bFvtdndHVFYsXRLUctZpHj28o0alonfs/wS6yyWD0NCZ4HiWxFtjFo0Y
	 w1qgZTwhC2V26C+20E0x0u3tYiWte7ZLdaOa2YM81RPmXvnwP0gvUj+keaQ2+bxpC/SMO
	 uP8wYtldyfjbUb7DzAN60Bgi1eYuUG7xEvUnBX2LiSV+yTlR5cTixs7+spdIxHuAPmrjK
	 DhYLFkZUTSkbOtOP0Zqwz+MgLyMDOL/vrvh8HklYMYGyEgq1/5JfeWv5ToI0LIMA6x4bO
	 6i8DpPmbnVk7VDbbDFYwaSxng9CXKItjCKQNTyzRvtM+8TvLajvbY6mKtsuHnoY77ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621882;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=qA34m6K1xF4COeDh8hslZa4QNAMlmyIN1tesH93MWMI=;
	b=Cp7w/nPDzl7xq4MMr2Afb7Db5dcyEW+OexOr0e9dLi7ZkAH2OgBN3WIIA+nt6yqUTIz7
	 w2Rueo1YKTr337f05jHJ1n6HV6pCLW6qLbFgRspCsJvfqG8EcaZw9b7NPDRjBavmPPBqK
	 apHpRY4pD0YEO4zNA4EADhC9wbqT7M47Ib3VMloGO+ciGwPuzk+tI8xGRiY/AfUloW1EE
	 b39VL/HtmIvHUV7lV6xlR7EtvlsK6dA2LrRtUUVXDRcpLVcrMfgNPBct14IWprBcJHutq
	 6/rHhl/TZYZdHVkcMb9M8fLxAiiVd1gwC/AFtxLmyxyH1kodwjB3+B3nkLevxuD2Fuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nsyQrghQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B52D60720A8;
	Fri, 18 Dec 2026 19:24:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nsyQrghQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB6F41F000DA;
	Fri, 18 Dec 2026 19:24:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621882;
	bh=qA34m6K1xF4COeDh8hslZa4QNAMlmyIN1tesH93MWMI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=nsyQrghQFw8+OSdrWlsxIrtZaszIcb3wamiEsnAg3k3hMUIOhu04gvWybngJE0WaQ
	 KUXFgadJ6pyiZo/ADyOA6ZClxfHHGUtdenf+npYKj9tgc0uGUAhq5+EUlbEEqsm9Qm
	 XSthkoPws5LdxEiUYYvHiHMuokZSYIHtXMJS41shKZ5fG7hv56jzIHWZl2O4fg58zZ
	 7io7HpovMpVYtiaUOOiBhigO1+LOwhyf6Itj8njVB0Ek6OO6mzHlNgotLwhLnbv9eq
	 OLVQ4WbJXnX6XLGEFBh+jgokwHY9sdHvX8NxDDFMhDFsxDc8+0FFt6YGNT2Ce7+ZqC
	 QKppyxuBahxAw==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:17:07 +0100
Subject: [PATCH RFC 69/83] pipe: reorder struct pipe_inode_info for the
 spinlock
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-69-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=7760; i=brauner@kernel.org;
 h=from:subject:message-id; bh=9/3XhOOd6JTch941KuvCC8LpTYKgR0PpMJVFFQNnDE0=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYcOdtl+janSaIROQ/tNrWi4WUWCLhGEh5jvE
 XefxbXN6lGJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWHDgAKCRCOsFbVPuyx
 LU4PD/9zrFz9lpXYp7ZLCKfdjpIFyrxrVvJbxbjsyXyeP4qD+rKgvhsVRUZ7ulgDarDpZ95eU3O
 Xgv7CAklZdSpZjB6A2psfMM9/xUOvATKOENgcWM+fL5ALyfPl4fCVxRm1qo0fj1xpa4uCiQChwJ
 rHM1u21OJglF+CVVi+cBml2wG7zOkJz+SG6v8vmAkO/ijV49VEWrIMPfM7ITqTQNS3u2Fh0Urbs
 kgtPCchTy12TMSP7sskbvWrToo1rF6hzdZx1Ikv0KxwTqXBb2KSKf2156s5vXezvYSrywZo9hym
 RzCD3i9YK0xsNgg8gHl7kTuHQFshvACafpTraqYQT/sxAns/LNZFE6yvpPyTcFnS99JlJUNMQjg
 FK85LV620xzMwbeeu8p/lgfaOGE6RK5nByGuMoONkXiMXVyZVCi0gAIJSIHQkZ/1gm0GCbgKX9F
 Qayrig/PNJtlIWDP9KnchRgtjAS8mC6kExdKUIVYRz1LqKmLlTGwHm9m3nAXR3n8IxlW+ku+6PD
 vMM1e9P0+jsoyXDU9X8Z9/rZ80tPM0uT/ItgaY4hdZs2/5MVw9KjQAGOtb2b1X8lMUMcGeKupRW
 TNOPqC4HLZS89fYiKfqiwGjekJa+QA5T60XS6tzTI7EP1rVVifE/r/NNZxwGnBR7jiFL+niD9er
 8Rea6zMrKJPALuA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

The pipe lock is the first member of struct pipe_inode_info and as a
spinlock it is 16 bytes smaller. All members behind it moved up and
head and tail are on the cacheline of the lock now. Readers write to
tail and writers to head with the pipe lock held and every task that
spins on the lock reads that cacheline. That's pointless cacheline
ping-pong.

So we group the members by who uses them:

- The lock and the wait queues. pipe->user fills what is left of their
  cacheline. It is only used when a pipe is allocated, when its size is
  changed and when it is freed.
- What a read or a write looks at or changes with the pipe locked. This
  starts a cacheline of its own. The count of the page pool is behind it
  on the same cacheline, where it was before. A read or a write changes
  head or tail and takes a page from the pool or puts one back.
- What every read and write looks at and only fcntl() and ioctl()
  change. These are pipe->bufs, the fasync pointers and the watch queue.
- nr_accounted, r_counter and w_counter. Reads and writes don't use
  them.

pipe->wake_pending and pipe->note_loss would fit into the hole behind
the lock. But then the task that holds the lock writes to the cacheline
that all other tasks spin on. So we keep them behind pipe->flags.

pipe_struct_check() checks at build time that the members stay in their
groups like tcp_struct_check() does it for struct tcp_sock.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c                 | 49 ++++++++++++++++++++++++++++++++++++++++++++++-
 include/linux/pipe_fs_i.h | 33 +++++++++++++++++++++++++------
 2 files changed, 75 insertions(+), 7 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index 3ce7a79ab4e4..a3156a4c43e1 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -2685,10 +2685,57 @@ static const struct ctl_table fs_pipe_sysctls[] = {
 };
 #endif
 
+/*
+ * The fields of struct pipe_inode_info are grouped by who uses them, see there.
+ * If you move one you have to say so here.
+ */
+static void __init pipe_struct_check(void)
+{
+	/* The lock and the wait queues. */
+	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_wait, lock);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_wait, rd_wait);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_wait, wr_wait);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_wait, user);
+
+	/* What a read or a write looks at or changes with the pipe locked. */
+	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_rw, head_tail);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_rw, max_usage);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_rw, ring_size);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_rw, readers);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_rw, writers);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_rw, files);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_rw, claimed);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_rw, reserved);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_rw, space_waiters);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_rw, flags);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_rw, wake_pending);
+#ifdef CONFIG_WATCH_QUEUE
+	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_rw, note_loss);
+#endif
+	CACHELINE_ASSERT_GROUP_SIZE(struct pipe_inode_info, pipe_rw, 50);
+
+	/* Read by every read and write, changed by fcntl() and ioctl() only. */
+	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_read_mostly, fasync_readers);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_read_mostly, fasync_writers);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_read_mostly, bufs);
+#ifdef CONFIG_WATCH_QUEUE
+	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_read_mostly, watch_queue);
+#endif
+	CACHELINE_ASSERT_GROUP_SIZE(struct pipe_inode_info, pipe_read_mostly, 32);
+
+	/* Reads and writes don't use these. */
+	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_cold, nr_accounted);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_cold, r_counter);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_cold, w_counter);
+	CACHELINE_ASSERT_GROUP_SIZE(struct pipe_inode_info, pipe_cold, 12);
+}
+
 static int __init init_pipe_fs(void)
 {
-	int err = register_filesystem(&pipe_fs_type);
+	int err;
 
+	pipe_struct_check();
+	err = register_filesystem(&pipe_fs_type);
 	if (!err) {
 		pipe_mnt = kern_mount(&pipe_fs_type);
 		if (IS_ERR(pipe_mnt)) {
diff --git a/include/linux/pipe_fs_i.h b/include/linux/pipe_fs_i.h
index 95c04ec2a508..ecb72b86958a 100644
--- a/include/linux/pipe_fs_i.h
+++ b/include/linux/pipe_fs_i.h
@@ -99,6 +99,7 @@ enum pipe_flags {
  *	@lock: spinlock protecting the whole thing
  *	@rd_wait: reader wait point in case of empty pipe
  *	@wr_wait: writer wait point in case of full pipe
+ *	@user: the user who created this pipe
  *	@pipe_index: the pipe indeces
  *	@note_loss: The next read() should insert a data-lost message
  *	@max_usage: The maximum number of slots that may be used in the ring,
@@ -112,46 +113,66 @@ enum pipe_flags {
  *	@claimed: number of buffers at the tail that a consumer has claimed
  *	@reserved: number of free slots that are reserved
  *	@space_waiters: number of tasks that sleep for space
+ *	@flags: PIPE_* bits, see enum pipe_flags
  *	@wake_pending: wakeups to perform when the pipe is unlocked
  *	@r_counter: reader counter
  *	@w_counter: writer counter
- *	@flags: PIPE_* bits, see enum pipe_flags
  *	@fasync_readers: reader side fasync
  *	@fasync_writers: writer side fasync
  *	@bufs: the circular array of pipe buffers
- *	@user: the user who created this pipe
  *	@watch_queue: If this pipe is a watch_queue, this is the stuff for that
  **/
 struct pipe_inode_info {
+	/* The lock and the wait queues. */
+	__cacheline_group_begin(pipe_wait);
 	spinlock_t lock;
 	wait_queue_head_t rd_wait, wr_wait;
+	/* Cold. It fills what is left of the cacheline of the lock. */
+	struct user_struct *user;
+	__cacheline_group_end(pipe_wait);
 
+	/*
+	 * What a read or a write looks at or changes with the pipe locked. It
+	 * starts its own cacheline so head and tail aren't on the cacheline of
+	 * the lock.
+	 */
+	__cacheline_group_begin(pipe_rw) ____cacheline_aligned;
 	union pipe_index;
 
 	unsigned int max_usage;
 	unsigned int ring_size;
-	unsigned int nr_accounted;
 	unsigned int readers;
 	unsigned int writers;
 	unsigned int files;
 	unsigned int claimed;
 	unsigned int reserved;
 	unsigned int space_waiters;
-	unsigned int r_counter;
-	unsigned int w_counter;
 	unsigned long flags;
 	u8 wake_pending;
 #ifdef CONFIG_WATCH_QUEUE
 	bool note_loss;
 #endif
+	__cacheline_group_end(pipe_rw);
+
+	/* Its count is on the cacheline of head and tail. */
 	struct anon_pipe_prealloc prealloc;
+
+	/* Read by every read and write, changed by fcntl() and ioctl() only. */
+	__cacheline_group_begin(pipe_read_mostly);
 	struct fasync_struct *fasync_readers;
 	struct fasync_struct *fasync_writers;
 	struct pipe_buffer *bufs;
-	struct user_struct *user;
 #ifdef CONFIG_WATCH_QUEUE
 	struct watch_queue *watch_queue;
 #endif
+	__cacheline_group_end(pipe_read_mostly);
+
+	/* Reads and writes don't use these. */
+	__cacheline_group_begin(pipe_cold);
+	unsigned int nr_accounted;
+	unsigned int r_counter;
+	unsigned int w_counter;
+	__cacheline_group_end(pipe_cold);
 };
 
 struct pipe_buf_operations {

-- 
2.53.0

