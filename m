Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621686;
	b=2Q1mSwFAXD6S7hQaMMo2IGbAd7yo9v8MA3pfqpQeQrWyAD5ac8WSSK2v3xwehsDFWIaA
	 oUtf8zh3xL3mih7IdhUz2R0yrMLaiz6HPKNdsBayDa2Xq4JbAkjO4QkXZ8d0MHx8lyokI
	 uLG/AVx+8Gd7pDxedma2FNbItUoFxCeuAFpgwbUkLjqPrzRr0JZyw50UGQUcUnbCyK7bR
	 NZCxN79P1ykDJ5anDV6Luxr5k/LcfjYV0H1s5UCS4r/QO/8ro5S4BLUv1807LIFYeGJDo
	 v/YQqufDFyL92LGEWNUsN40T73VOJHBBfbA5zXpKWR1lZ3YWMh5qFiKE6kadfPZGVow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621686;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=V4YGDiERRG8Y2ElX2PeWrzvR0zk+Y91cDyGZF5lSuaM=;
	b=O+No6oAI1vt4T/kTp2DZeIKX3xeA5DK09KObTiBIxLwPtHoPipyQsd144OEVXNtGgSgH
	 hbP3ta0MDRhpNe4wUHur4dj0/VD5sZcRltgUkWucQAUwUpRvnS8ME2/PfBJXzSc6aWJDR
	 fpdl8LbVNhIcPM3S/Ajcwx7RcBslnEz9iH9BCr4mArbbJHrhr2vpQ7Qaf96LSZ9t9O6hc
	 tq3L86GXRnAj8tgYGOMYH0hgS+ycxba12iKUDl6bILoUeBhOpQ62duz07RvWdr9SE2S2k
	 F37GbPBzAaiZscbmfbqLP0xPahLDbvKnAQu6VPltmnKIFWi1z0e/u59uwyNDMxyFn1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nq12BMer;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90C74606A331;
	Fri, 18 Dec 2026 19:21:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nq12BMer
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0071B1F000DA;
	Fri, 18 Dec 2026 19:21:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621686;
	bh=V4YGDiERRG8Y2ElX2PeWrzvR0zk+Y91cDyGZF5lSuaM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=nq12BMerej/9VQCjjKyWPAk3tgxH3TSyFIX+dvzomDU/mJ6rjknwcqAHMZWKg/KiB
	 EMAAwYMIfm1thqJjBh4CvbIHMj8w4XigmIS2/SuOTNbQ6bJPrQLbB//e3Oc0HrVhBq
	 w4KlHSEwWWGFJhumFplGZ+UdU/MnSO95+EoC54MvZP3eCQvGyy9kPXWPU/NBdJ43ju
	 Pdkxd5H6bUHpMk/AuSb4YGRt05DKcH87GoP2MmW+iYLaHvCASeL7HPfpurdaFaRFyi
	 quFtoGsbokx2WNpRimurinri1W6IquqJVurmQMAN9Yo5GfS5sWY5JnPLOR3IXGD7EQ
	 ObAOCrmCTot1g==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:26 +0100
Subject: [PATCH RFC 28/83] pipe: let a splice reserve slots in a pipe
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-28-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=14349; i=brauner@kernel.org;
 h=from:subject:message-id; bh=h9nDdhF9deE8dZAT1r5wg5fPn0dx8ELgyeDRs8I92WY=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYbLaYY1Kawuz+7GJCvkLImaVXdaxUWxx3oBE
 qfn1X40vFGJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGywAKCRCOsFbVPuyx
 LeIxEACwRsthce86Z4T34Sdr9aPvye3t1E6DYLNbR/cCtpJBd6PM4Q37YyDKjRkBFlVMgZAbcMQ
 m8WSnbHf7jHA/So8L4tCithGoHM4oy+26fVdwPT0wnU/RFloVZK6/JFNK3Kaue8lwKd61FLL1Ss
 rDxKy519T/xfAmbl23Fcclk194nk+PRMpjvzmc1CtKi6bWL61oRt7zduzX9ldaYJ8iGUWJ/8tRf
 AxgClZEVxggkNml8Ha8tkEGPsh0W5l4m1I1bkV+7lR537P4wZ9d+5qsw1B8THrxslufk/xlOGV9
 cQTbo4K0ULdIgdmY6oHUzVtgvSN7n0npQgJCMWcFMmByzs509SSqM9ZoYsh+RMyqiPCr1VTh9HN
 z4DL4APBS9IN8MChuJt+7q+qx9EiB23ZP/O6JWNqZwCzZNG1TuZdvcoVrN6CIdGKIJGlsx59B6w
 oHTyjcQnTaOGD6vPH/UeJiTWcbiErzWY/n7P9pSp6WXMh1qLNAlxGe6OWNoDXTro4J9MK87yg0J
 Q0w3D8/foCgMsrAJukhJrFeWh8BjgEY6it+75Dfgd14WmtBVod9ukyyGOY7bKqnvW/bE32vtot5
 2MlgFekRU9IU3kD8qT8Rs3IZeQ+2R+HwRnEFq/0S6JFuYmVrADr6R3MXjpGgcW+2ms91qEwIEvB
 TMkkSSgAuvr0viw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

A splice() that reads its source without the pipe locked has to know
that the data it gets still fits into the pipe afterwards. Others may
have written to the pipe in the meantime and used up the space. Then we
would have to drop the data that was read and read it again which is
wrong for everything that doesn't hand out the same data twice. Or the
splice would have to wait for space with data that it can't put back.

Instead, let it reserve free slots before it reads. pipe_reserve()
takes up to as many free slots as requested off pipe->max_usage
and pipe_unreserve() gives them back.

pipe->max_usage is what each caller that adds to a pipe or checks
whether it has space already looks at: write(), vmsplice(), tee() and
splice() into the pipe, the tasks that sleep for space in
pipe_writable() and poll(). To all of them the reserved slots are in
use. This way none of them has to learn about reservations. Readers and
all other tasks that want the data in the pipe don't see a difference.

A reservation is up to PIPE_HOLD_BUFS slots. That's what the biggest
pipe of an unprivileged user has and it keeps the memory that we have to
allocate for a reservation small.

The size of the pipe is pipe->max_usage plus the currently reserved
slots. F_GETPIPE_SZ and F_SETPIPE_SZ add that back. A pipe can grow
while slots are reserved. It can't shrink below the buffers in it and
the reserved slots.

If the reserved slots are all that is in the way F_SETPIPE_SZ waits
until they are given back. Without reservations it would sleep on the
pipe lock there for as long as the read of the task that reserved the
slots takes. A caller with O_NONBLOCK on its file descriptor doesn't
want to be put to sleep. For it the resize immediately fails with -EBUSY
like it does when too much is in the pipe.

Note that a task that sleeps on the pipe lock doesn't take signals. It
can't be stopped and the cgroup it is in can't be frozen. There's no
reason to copy that. The resize hasn't done anything yet when it waits.
So we can sleep interruptibly and restart the system call after a
signal.

A resize that waits for the slots sets PIPE_RESERVE_WAITERS in
pipe->flags and pipe_unreserve() wakes it up. pipe_unreserve() runs with
the pipe locked and a task that is woken with the pipe locked
immediately blocks on the pipe lock. So we only record the wakeup in
pipe->wake_pending and do it once the pipe lock is dropped. Each unlock
of a pipe that has files goes through __pipe_unlock() for that and it
tests one byte.

iter_file_splice_write() looks at pipe->max_usage without the pipe lock.
Annotate that as it changes more often now.

The helpers are only for fs/ and are declared in fs/pipe.h. Nothing
reserves anything yet.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c                 | 135 +++++++++++++++++++++++++++++++++++++++++-----
 fs/pipe.h                 |   5 ++
 fs/splice.c               |   2 +-
 include/linux/pipe_fs_i.h |  21 ++++++--
 4 files changed, 144 insertions(+), 19 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index 9ca7fc233484..6f14a4fd9e8b 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -99,10 +99,33 @@ void pipe_lock(struct pipe_inode_info *pipe)
 }
 EXPORT_SYMBOL(pipe_lock);
 
+/*
+ * A task that is woken up with the pipe locked blocks on the pipe lock
+ * immediately. So we record such a wakeup in pipe->wake_pending and perform it
+ * once the pipe is unlocked.
+ */
+enum pipe_wake {
+	PIPE_WAKE_WRITERS	= BIT(0),	/* all tasks on wr_wait */
+};
+
+static noinline void __pipe_unlock_wake(struct pipe_inode_info *pipe)
+{
+	unsigned int wake = pipe->wake_pending;
+
+	pipe->wake_pending = 0;
+	mutex_unlock(&pipe->mutex);
+
+	if (wake & PIPE_WAKE_WRITERS)
+		wake_up_all(&pipe->wr_wait);
+}
+
 /* pipe_unlock() for a pipe that has files. */
 static __always_inline void __pipe_unlock(struct pipe_inode_info *pipe)
 {
-	mutex_unlock(&pipe->mutex);
+	if (unlikely(pipe->wake_pending))
+		__pipe_unlock_wake(pipe);
+	else
+		mutex_unlock(&pipe->mutex);
 }
 
 void pipe_unlock(struct pipe_inode_info *pipe)
@@ -288,6 +311,42 @@ static inline bool pipe_readable(const struct pipe_inode_info *pipe)
 	return !pipe_empty(idx.head, idx.tail) || !writers;
 }
 
+static unsigned int pipe_free_slots(const struct pipe_inode_info *pipe)
+{
+	unsigned int usage = pipe_buf_usage(pipe);
+
+	return usage < pipe->max_usage ? pipe->max_usage - usage : 0;
+}
+
+/*
+ * What is reserved is filled under one lock hold so it is up to PIPE_HOLD_BUFS
+ * slots.
+ */
+static unsigned int __pipe_reserve(struct pipe_inode_info *pipe, unsigned int nr)
+{
+	nr = min(nr, PIPE_HOLD_BUFS);
+	pipe->reserved += nr;
+	WRITE_ONCE(pipe->max_usage, pipe->max_usage - nr);
+	return nr;
+}
+
+/* Reserve up to @nr free slots of @pipe, which is locked. */
+unsigned int pipe_reserve(struct pipe_inode_info *pipe, unsigned int nr)
+{
+	return __pipe_reserve(pipe, min(nr, pipe_free_slots(pipe)));
+}
+
+/* Give back the @nr slots that pipe_reserve() returned. */
+void pipe_unreserve(struct pipe_inode_info *pipe, unsigned int nr)
+{
+	pipe->reserved -= nr;
+	WRITE_ONCE(pipe->max_usage, pipe->max_usage + nr);
+	if (unlikely(test_bit(PIPE_RESERVE_WAITERS, &pipe->flags))) {
+		clear_bit(PIPE_RESERVE_WAITERS, &pipe->flags);
+		pipe->wake_pending |= PIPE_WAKE_WRITERS;
+	}
+}
+
 static inline unsigned int pipe_update_tail(struct pipe_inode_info *pipe,
 					    struct pipe_buffer *buf,
 					    unsigned int tail)
@@ -474,11 +533,7 @@ static inline int is_packetized(struct file *file)
 /* Done while waiting without holding the pipe lock - thus the READ_ONCE() */
 static inline bool pipe_writable(const struct pipe_inode_info *pipe)
 {
-	union pipe_index idx = { .head_tail = READ_ONCE(pipe->head_tail) };
-	unsigned int max_usage = READ_ONCE(pipe->max_usage);
-
-	return !pipe_full(idx.head, idx.tail, max_usage) ||
-		!READ_ONCE(pipe->readers);
+	return !pipe_is_full_lockless(pipe) || !READ_ONCE(pipe->readers);
 }
 
 /*
@@ -1364,6 +1419,27 @@ static const struct file_operations pipeanon_fops = {
 	.splice_write	= iter_file_splice_write,
 };
 
+/*
+ * Wait for a reservation to be given back. Nothing was done yet so a signal
+ * restarts the call. Returns without the pipe lock in that case.
+ */
+static int pipe_wait_unreserved(struct pipe_inode_info *pipe)
+{
+	set_bit(PIPE_RESERVE_WAITERS, &pipe->flags);
+	__pipe_unlock(pipe);
+	if (wait_event_interruptible(pipe->wr_wait,
+				     !test_bit(PIPE_RESERVE_WAITERS, &pipe->flags)))
+		return -ERESTARTNOINTR;
+	__pipe_lock(pipe);
+	return 0;
+}
+
+/* The size of the pipe in slots. What is reserved isn't in ->max_usage. */
+static unsigned int pipe_slots(const struct pipe_inode_info *pipe)
+{
+	return pipe->max_usage + pipe->reserved;
+}
+
 /*
  * Currently we rely on the pipe array holding a power-of-2 number
  * of pages. Returns 0 on error.
@@ -1384,8 +1460,8 @@ unsigned int round_pipe_size(unsigned int size)
  * Resize the pipe ring to a number of slots.
  *
  * Note the pipe can be reduced in capacity, but only if the current
- * occupancy doesn't exceed nr_slots; if it does, EBUSY will be
- * returned instead.
+ * occupancy and what is reserved don't exceed nr_slots; if they do, EBUSY
+ * will be returned instead.
  */
 int pipe_resize_ring(struct pipe_inode_info *pipe, unsigned int nr_slots)
 {
@@ -1406,7 +1482,7 @@ int pipe_resize_ring(struct pipe_inode_info *pipe, unsigned int nr_slots)
 	tail = pipe->tail;
 
 	n = pipe_occupancy(head, tail);
-	if (nr_slots < n) {
+	if (nr_slots < n + pipe->reserved) {
 		spin_unlock_irq(&pipe->rd_wait.lock);
 		kfree(bufs);
 		return -EBUSY;
@@ -1423,7 +1499,7 @@ int pipe_resize_ring(struct pipe_inode_info *pipe, unsigned int nr_slots)
 		pipe->max_usage = nr_slots;
 
 	if (!pipe_has_watch_queue(pipe)) {
-		pipe->max_usage = nr_slots;
+		pipe->max_usage = nr_slots - pipe->reserved;
 		pipe->nr_accounted = nr_slots;
 	}
 
@@ -1460,13 +1536,13 @@ static long pipe_set_size(struct pipe_inode_info *pipe, unsigned int arg)
 	 * Decreasing the pipe capacity is always permitted, even
 	 * if the user is currently over a limit.
 	 */
-	if (nr_slots > pipe->max_usage &&
+	if (nr_slots > pipe_slots(pipe) &&
 			size > pipe_max_size && !capable(CAP_SYS_RESOURCE))
 		return -EPERM;
 
 	user_bufs = account_pipe_buffers(pipe->user, pipe->nr_accounted, nr_slots);
 
-	if (nr_slots > pipe->max_usage &&
+	if (nr_slots > pipe_slots(pipe) &&
 			(too_many_pipe_buffers_hard(user_bufs) ||
 			 too_many_pipe_buffers_soft(user_bufs)) &&
 			pipe_is_unprivileged_user()) {
@@ -1478,7 +1554,7 @@ static long pipe_set_size(struct pipe_inode_info *pipe, unsigned int arg)
 	if (ret < 0)
 		goto out_revert_acct;
 
-	return pipe->max_usage * PAGE_SIZE;
+	return pipe_slots(pipe) * PAGE_SIZE;
 
 out_revert_acct:
 	(void) account_pipe_buffers(pipe->user, nr_slots, pipe->nr_accounted);
@@ -1502,6 +1578,34 @@ struct pipe_inode_info *get_pipe_info(struct file *file, bool for_splice)
 	return pipe;
 }
 
+/*
+ * Wait for reservations if they are all that keeps the ring from shrinking to
+ * @arg bytes. Returns an error without the pipe lock if the wait fails.
+ */
+static int pipe_shrink_wait(struct pipe_inode_info *pipe, unsigned int arg,
+			    bool nonblock)
+{
+	unsigned int nr_slots = round_pipe_size(arg) >> PAGE_SHIFT;
+	unsigned int usage;
+	int ret;
+
+	if (!nr_slots || pipe_has_watch_queue(pipe) || nonblock)
+		return 0;
+
+	for (;;) {
+		usage = pipe_buf_usage(pipe);
+		/*
+		 * There is nothing to wait for if the ring is big enough as it
+		 * is or still too small without the claimed buffers.
+		 */
+		if (nr_slots >= usage + pipe->reserved || nr_slots < usage)
+			return 0;
+		ret = pipe_wait_unreserved(pipe);
+		if (ret)
+			return ret;
+	}
+}
+
 long pipe_fcntl(struct file *file, unsigned int cmd, unsigned int arg)
 {
 	struct pipe_inode_info *pipe;
@@ -1515,10 +1619,13 @@ long pipe_fcntl(struct file *file, unsigned int cmd, unsigned int arg)
 
 	switch (cmd) {
 	case F_SETPIPE_SZ:
+		ret = pipe_shrink_wait(pipe, arg, file->f_flags & O_NONBLOCK);
+		if (ret)
+			return ret;
 		ret = pipe_set_size(pipe, arg);
 		break;
 	case F_GETPIPE_SZ:
-		ret = pipe->max_usage * PAGE_SIZE;
+		ret = pipe_slots(pipe) * PAGE_SIZE;
 		break;
 	default:
 		ret = -EINVAL;
diff --git a/fs/pipe.h b/fs/pipe.h
index 8d400f1d876d..7b158f998c32 100644
--- a/fs/pipe.h
+++ b/fs/pipe.h
@@ -17,5 +17,10 @@ static inline bool pipe_is_private(const struct pipe_inode_info *pipe)
 struct pipe_inode_info *alloc_private_pipe_info(void);
 void pipe_double_lock(struct pipe_inode_info *, struct pipe_inode_info *);
 void pipe_double_unlock(struct pipe_inode_info *, struct pipe_inode_info *);
+unsigned int pipe_reserve(struct pipe_inode_info *pipe, unsigned int nr);
+void pipe_unreserve(struct pipe_inode_info *pipe, unsigned int nr);
+
+/* The maximum number of slots that a reservation takes. */
+#define PIPE_HOLD_BUFS		256
 
 #endif /* _FS_PIPE_H */
diff --git a/fs/splice.c b/fs/splice.c
index 47e79831d68b..e11dd0358a12 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -592,7 +592,7 @@ iter_file_splice_write(struct pipe_inode_info *pipe, struct file *out,
 		.pos = *ppos,
 		.u.file = out,
 	};
-	int nbufs = pipe->max_usage;
+	int nbufs = READ_ONCE(pipe->max_usage);
 	struct bio_vec *array;
 	ssize_t ret;
 
diff --git a/include/linux/pipe_fs_i.h b/include/linux/pipe_fs_i.h
index a35d8564303a..93400f95f068 100644
--- a/include/linux/pipe_fs_i.h
+++ b/include/linux/pipe_fs_i.h
@@ -80,9 +80,11 @@ struct anon_pipe_prealloc {
  * only changed with atomic bitops.
  *
  * PIPE_PSEUDO_EDGETRIGGER: has an EPOLLET consumer, enable per-write wakeups
+ * PIPE_RESERVE_WAITERS: a resize waits for a reservation to be given back
  */
 enum pipe_flags {
 	PIPE_PSEUDO_EDGETRIGGER,
+	PIPE_RESERVE_WAITERS,
 };
 
 /**
@@ -92,13 +94,16 @@ enum pipe_flags {
  *	@wr_wait: writer wait point in case of full pipe
  *	@pipe_index: the pipe indeces
  *	@note_loss: The next read() should insert a data-lost message
- *	@max_usage: The maximum number of slots that may be used in the ring
+ *	@max_usage: The maximum number of slots that may be used in the ring,
+ *		    less what is reserved
  *	@ring_size: total number of buffers (should be a power of 2)
  *	@nr_accounted: The amount this pipe accounts for in user->pipe_bufs
  *	@prealloc: per-pipe page preallocation pool
  *	@readers: number of current readers of this pipe
  *	@writers: number of current writers of this pipe
  *	@files: number of struct file referring this pipe (protected by ->i_lock)
+ *	@reserved: number of free slots that are reserved
+ *	@wake_pending: wakeups to perform when the pipe is unlocked
  *	@r_counter: reader counter
  *	@w_counter: writer counter
  *	@flags: PIPE_* bits, see enum pipe_flags
@@ -120,9 +125,11 @@ struct pipe_inode_info {
 	unsigned int readers;
 	unsigned int writers;
 	unsigned int files;
+	unsigned int reserved;
 	unsigned int r_counter;
 	unsigned int w_counter;
 	unsigned long flags;
+	u8 wake_pending;
 #ifdef CONFIG_WATCH_QUEUE
 	bool note_loss;
 #endif
@@ -241,13 +248,19 @@ static inline bool pipe_is_empty_lockless(const struct pipe_inode_info *pipe)
  * pipe_is_full_lockless - Check if the pipe is full without the pipe lock
  * @pipe: the pipe
  *
- * See pipe_is_empty_lockless().
+ * Like pipe_is_empty_lockless(). ->max_usage is loaded first. A task that
+ * raises it wakes the writers so a pipe that looks full was full or they were
+ * woken.
  */
 static inline bool pipe_is_full_lockless(const struct pipe_inode_info *pipe)
 {
-	union pipe_index idx = { .head_tail = READ_ONCE(pipe->head_tail) };
+	unsigned int max_usage = READ_ONCE(pipe->max_usage);
+	union pipe_index idx;
 
-	return pipe_full(idx.head, idx.tail, READ_ONCE(pipe->max_usage));
+	/* A lowered ->max_usage comes with the tail of the reads before it. */
+	smp_rmb();
+	idx.head_tail = READ_ONCE(pipe->head_tail);
+	return pipe_full(idx.head, idx.tail, max_usage);
 }
 
 /**

-- 
2.53.0

