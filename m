Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621691;
	b=Ojkh7Ms3rUoYKmTevmxli+PBnptIRjMGm9eP42ubGLRbcZ+Nfc828bqHbJ0lqiGrd60f
	 wMC8vVVr52y/UXzQ7LNNia6MHj4QiDaR8IbWZQxgkpIzh+r+xOzJl8RT6IYuZ4v+hRuKo
	 SRxVR+1yPREobuzK+DAk9iE0Gcs0HB6CuX8mHBGRF0xq5L0jKjwWErTzMbk+aFpl3Ijff
	 4FLYXbPdR85NF0681f7vqKI9W7JzffUXabqUFfHIVNH2V5HoNVRtum1MRqCOs2ZXXX4nu
	 vMimrxn5Rr6CYm7J/ows7LCT1fpyuDGHPAmwa7NvrWiefnuoGaPFedU09ln6T/WpaIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621691;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=duHtMOc4WXiDxmH2MdFZbEpZbskHzfyGHV82xPIPTnE=;
	b=DxkhEeuYNAgm7RuIhfnMhMmruCZEUBn5+9XGV11Rqo3Y25RLwX5KDZQpF13ct0r3oMtg
	 F641Z9/5YtZN2XEoyAvZgBybIAfUgrr8GZYPS6fdSMvEGPQPVn1gagVb8ilh9YIMI4BQA
	 f2Ghzkm6Dl6DSMqhyPA547JP1NBywAwcOWufQ5A7xpVywqQ7mPU+InR3+qsyZpJyS+nUu
	 dOisIBmoTgI37+sltGweInr5qQPN+oiBdp25nlMIVazAcwvgbw6sZc204v3WqD3oERl+k
	 gCZcf8nqCopU1dalDyTnH4uzJ4vKz/9A9U7WeaCPM203uqqUaGnH1zPvLN0rdJR1+9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BzvLVx2k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D64E6072085;
	Fri, 18 Dec 2026 19:21:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BzvLVx2k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE9781F000DB;
	Fri, 18 Dec 2026 19:21:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621691;
	bh=duHtMOc4WXiDxmH2MdFZbEpZbskHzfyGHV82xPIPTnE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=BzvLVx2kS5TyPFGDa6IbdFvEvcUwOlyOp9TyBF1qm2murCv8Zj/G4HYVKBlak8Zqo
	 N0SK0B36ZvwUD76NBlhGOVG96SGGMIZQPeDgoalcFmqfafTKa63HZYIaUiMUui2OBh
	 Ya8eTWVm0/q1LFvx+kmNFauDvuPJ+cASg3D/8YpykpKbnYWdQqmgj5oLMoE+d/RrLb
	 Q3XWOdINu4AXwVwLlRxKpFrAWlAZ9RCr4mALs6WiHYCzvEhwzaxThLLoUgeOF+nG7r
	 A1zUE/sqgJFIc3n9jGeC6hxLmryETq4gRNyx9E5YqVeozuKhoMJDOcdvG84d+dkli0
	 yULPur/C4/t5Q==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:27 +0100
Subject: [PATCH RFC 29/83] pipe: tell tasks that ran out of space when a
 reservation ends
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-29-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=13202; i=brauner@kernel.org;
 h=from:subject:message-id; bh=fNOH37FDYTjhobrVrxdItBQtwnDu4DsD6ytdOJy++W0=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYbMw3nwUXcwl/68kBugQqOv2mV4nywoMFNe4
 THTwgpW8oKJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGzAAKCRCOsFbVPuyx
 LUouEAClFtkCZMEfjtAlDjE1KjJAsjUDXF3yB42qKhgLKLlrpowZYoefrCzJjidUFTenwcpjL/F
 U4e8hxUG7jGiQtMnv7WtlEaY+qXyyeOd1RpblJ4ocZYGmBR3utBO6siGFiGwFlDvj0Sv4T65LIX
 IYZi2Aw9So0zB6m69sEw4r+UAZqzfiaBL6ORM76xlwUJpfGP/v4ybvArf1hoAArhaRR+pUa57cm
 dYxpGhkXcnEgA7g3mUc529f7RezMzV/LL+ZeuJYOruwXTKPhArGkqGgi1gPdnwuebPkvxLi7Tm5
 oszGplGebQ1hHp0fRlLqGqz12/ZRa37UrrOCj50q5wp9dSOf/Ve8dVhsV31VW4Ucz87xyktxaSC
 qrVjvB+QP5sESZuufVFVpzcy2t4OBNhWzxH0eL0I254VfxC2Ern42Xj0CPCfRhPDw7Db/dyyf0d
 vXjg8K8z8jkdkUmFpOKOuJOp79aMrx1KCV9+KvqvYKAb0ICYmCR3I4GZG7AhYqx4UxeQyE22htn
 eWVIEIkwr36yaNV4gnC/iKefOoQeixSsmvo1dHp3/qTKXhqvqzh4Zj+zx/b/7DQBvQijliN+9nu
 BJ4ktwnNJc2/evTUC/Dbm0AMoi2DSsOTZjNVdRISF74X7StbTdPaV2lA1koVBer/Q/cZa/EMvaM
 3BdQ/UIr8g0F4aA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

We don't need a wakeup when a reservation is taken. But when space
appears while slots are reserved we only need to tell the tasks that
were told that there is none. This happens in two places. A reservation
ends and the pipe has space. Or a reader takes something out of a pipe
that is only full because the rest is reserved.

The writers of a pipe were never woken or sent SIGIO when the pipe was
filled and they were only woken by a reader that took something out of a
full pipe. If we did it every time in these two places a task with an
EPOLLET registration or with O_ASYNC on the write end would get an event
for each splice() into the pipe and for each read() during one.

So do what the socket layer does with SOCK_NOSPACE (cf. tcp_poll(),
tcp_check_space() and sk_stream_write_space()). A task that is told that
there is no space and doesn't sleep calls pipe_set_nospace() which sets
PIPE_NOSPACE in pipe->flags. That's any caller that gets -EAGAIN and any
poll().

In the two places above pipe_clear_nospace() looks for the mark and
clears it and the writers are only woken if it finds it. The owner of a
reservation calls pipe_end_reserve() for that with the pipe still locked
just like tcp_check_space() runs sk->sk_write_space() with the socket
locked. The wakeup and the signal are recorded in pipe->wake_pending
like the wakeup of pipe_unreserve() and done once the pipe lock is
dropped.

SIGIO has its own bit PIPE_ASYNC_NOSPACE like the socket layer has
SOCKWQ_ASYNC_NOSPACE. It is set before PIPE_NOSPACE and only if the pipe
has a writer that requested the signal. Both are in the same word so a
task that finds PIPE_NOSPACE finds the other one as well. We only send
SIGIO at the end of a reservation if we find that mark.

A read() sends SIGIO to the writers when it is done as before. A task
that is told that there is no space and only sets O_ASYNC afterwards
isn't signaled for that space. A socket doesn't do that either.

poll() doesn't lock the pipe and we only change the marks with atomic
bitops for that. pipe_clear_nospace() returns the marks that it cleared
like test_and_clear_bit() returns the old bit. poll() sets the marks and
then looks at the pipe again. The task that makes the space does that
first and then looks at the marks. Both have a full barrier in between.
That's the race breaker of tcp_poll().

If poll() still sees a pipe without space then the other side sees the
marks. The marks are only cleared with the pipe locked by the task that
does the wakeup and the wakeup comes after that. If a task finds the
space gone again after its mark was cleared the wakeup makes it look
again and set the mark again.

When a reservation ends we check whether the pipe has space and not
whether slots were left over. A task that looks without the pipe lock
reads the head and pipe->max_usage one after the other and can end up
with a pipe that looks full and never was.

F_SETPIPE_SZ that doesn't block fails with -EBUSY when reserved slots
are in the way. It was told to retry like the others so it sets the mark
as well and is told when the slots are given back.

We need the same for a short count. When splice() between two pipes or
tee() returns less than was requested because the pipe ran out of space
the caller may assume that the pipe is full and wait for an edge.
Currently, that works because such a short count means that the pipe is
full and the next read wakes the writers. With a reservation the pipe
isn't full when the space comes back and the caller wouldn't be told.

So set the mark there as well whether the caller would have slept or
not. tcp_sendmsg() does that before it returns a short count too. While
at it, let splice_pipe_to_pipe() and link_pipe() end a call that stops
short or can't wait in splice_pipe_stop().

The marks stay if no task comes back for them. The next time space
appears while slots are reserved they cause a wakeup and SIGIO if that
mark was set. A reader that takes something out of a pipe that is full
of data wakes the writers as before and doesn't look at the marks.

The tasks that sleep for space have to be told about it as well. The
next patch counts them for that.

Nothing reserves anything yet. The marks are already kept but nothing
depends on them until a splice reserves.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c                 | 100 ++++++++++++++++++++++++++++++++++++++++++++--
 fs/pipe.h                 |   2 +
 fs/splice.c               |  34 ++++++++++------
 include/linux/pipe_fs_i.h |   4 ++
 4 files changed, 125 insertions(+), 15 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index 6f14a4fd9e8b..cc459c682aa6 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -106,6 +106,8 @@ EXPORT_SYMBOL(pipe_lock);
  */
 enum pipe_wake {
 	PIPE_WAKE_WRITERS	= BIT(0),	/* all tasks on wr_wait */
+	PIPE_WAKE_SPACE		= BIT(1),	/* wr_wait: there is space */
+	PIPE_WAKE_SPACE_SIGIO	= BIT(2),	/* SIGIO for the writers */
 };
 
 static noinline void __pipe_unlock_wake(struct pipe_inode_info *pipe)
@@ -117,6 +119,10 @@ static noinline void __pipe_unlock_wake(struct pipe_inode_info *pipe)
 
 	if (wake & PIPE_WAKE_WRITERS)
 		wake_up_all(&pipe->wr_wait);
+	if (wake & PIPE_WAKE_SPACE)
+		wake_up_interruptible_poll(&pipe->wr_wait, EPOLLOUT | EPOLLWRNORM);
+	if (wake & PIPE_WAKE_SPACE_SIGIO)
+		kill_fasync(&pipe->fasync_writers, SIGIO, POLL_OUT);
 }
 
 /* pipe_unlock() for a pipe that has files. */
@@ -347,6 +353,63 @@ void pipe_unreserve(struct pipe_inode_info *pipe, unsigned int nr)
 	}
 }
 
+/* A task found no space in @pipe and doesn't sleep for it. */
+void pipe_set_nospace(struct pipe_inode_info *pipe)
+{
+	/*
+	 * Both bits are in one word so a task that sees PIPE_NOSPACE sees
+	 * PIPE_ASYNC_NOSPACE as well.
+	 */
+	if (READ_ONCE(pipe->fasync_writers))
+		set_bit(PIPE_ASYNC_NOSPACE, &pipe->flags);
+	set_bit(PIPE_NOSPACE, &pipe->flags);
+}
+
+/*
+ * @pipe, which is locked, has space again so clear the marks. Returns those of
+ * PIPE_NOSPACE and PIPE_ASYNC_NOSPACE that were set.
+ */
+static unsigned long pipe_clear_nospace(struct pipe_inode_info *pipe)
+{
+	const unsigned long marks = BIT(PIPE_NOSPACE) | BIT(PIPE_ASYNC_NOSPACE);
+
+	/* Pairs with the smp_mb__after_atomic() in pipe_poll_writable(). */
+	smp_mb();
+	if (likely(!(READ_ONCE(pipe->flags) & marks)))
+		return 0;
+	return set_mask_bits(&pipe->flags, marks, 0) & marks;
+}
+
+/*
+ * Called after pipe_unreserve() and after what was read has been added, in the
+ * same lock hold. Tell the tasks that were kept out if @pipe has space now.
+ * They are woken once the pipe is unlocked.
+ */
+void pipe_end_reserve(struct pipe_inode_info *pipe)
+{
+	unsigned long marks;
+
+	if (pipe_is_full(pipe))
+		return;
+	marks = pipe_clear_nospace(pipe);
+	if (marks & BIT(PIPE_NOSPACE))
+		pipe->wake_pending |= PIPE_WAKE_SPACE;
+	if (marks & BIT(PIPE_ASYNC_NOSPACE))
+		pipe->wake_pending |= PIPE_WAKE_SPACE_SIGIO;
+}
+
+/*
+ * A reader has taken a buffer out of @pipe, which is locked and was full.
+ * Returns true if the writers have to be woken. A read sends SIGIO to them
+ * anyway.
+ */
+static bool pipe_read_made_space(struct pipe_inode_info *pipe)
+{
+	if (likely(!pipe->reserved))
+		return true;
+	return pipe_clear_nospace(pipe);
+}
+
 static inline unsigned int pipe_update_tail(struct pipe_inode_info *pipe,
 					    struct pipe_buffer *buf,
 					    unsigned int tail)
@@ -469,8 +532,11 @@ anon_pipe_read(struct kiocb *iocb, struct iov_iter *to)
 			}
 
 			if (!buf->len) {
-				wake_writer |= pipe_full(head, tail, pipe->max_usage);
+				bool was_full = pipe_full(head, tail, pipe->max_usage);
+
 				tail = pipe_update_tail(pipe, buf, tail);
+				if (was_full && pipe_read_made_space(pipe))
+					wake_writer = true;
 			}
 			total_len -= chars;
 			if (!total_len)
@@ -669,6 +735,7 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 		/* Wait for buffer space to become available. */
 		if ((filp->f_flags & O_NONBLOCK) ||
 		    (iocb->ki_flags & IOCB_NOWAIT)) {
+			pipe_set_nospace(pipe);
 			if (!ret)
 				ret = -EAGAIN;
 			break;
@@ -779,6 +846,27 @@ static long pipe_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
 	}
 }
 
+/*
+ * Is @pipe writable for poll()? If it isn't we leave the marks and check again.
+ * We are on pipe->wr_wait by now.
+ */
+static bool pipe_poll_writable(struct pipe_inode_info *pipe,
+			       union pipe_index idx, poll_table *wait)
+{
+	if (!pipe_full(idx.head, idx.tail, READ_ONCE(pipe->max_usage)))
+		return true;
+	if (!(poll_requested_events(wait) & (EPOLLOUT | EPOLLWRNORM)))
+		return false;
+
+	pipe_set_nospace(pipe);
+	/*
+	 * Check again after the marks are set. Pairs with the smp_mb() in
+	 * pipe_clear_nospace().
+	 */
+	smp_mb__after_atomic();
+	return !pipe_is_full_lockless(pipe);
+}
+
 static __poll_t
 pipe_poll(struct file *filp, poll_table *wait)
 {
@@ -826,7 +914,7 @@ pipe_poll(struct file *filp, poll_table *wait)
 	}
 
 	if (filp->f_mode & FMODE_WRITE) {
-		if (!pipe_full(idx.head, idx.tail, READ_ONCE(pipe->max_usage)))
+		if (pipe_poll_writable(pipe, idx, wait))
 			mask |= EPOLLOUT | EPOLLWRNORM;
 		/*
 		 * Most Unices do not set EPOLLERR for FIFOs but on Linux they
@@ -1589,8 +1677,14 @@ static int pipe_shrink_wait(struct pipe_inode_info *pipe, unsigned int arg,
 	unsigned int usage;
 	int ret;
 
-	if (!nr_slots || pipe_has_watch_queue(pipe) || nonblock)
+	if (!nr_slots || pipe_has_watch_queue(pipe))
 		return 0;
+	if (nonblock) {
+		if (pipe->reserved &&
+		    nr_slots < pipe_buf_usage(pipe) + pipe->reserved)
+			pipe_set_nospace(pipe);
+		return 0;
+	}
 
 	for (;;) {
 		usage = pipe_buf_usage(pipe);
diff --git a/fs/pipe.h b/fs/pipe.h
index 7b158f998c32..16c2815fc814 100644
--- a/fs/pipe.h
+++ b/fs/pipe.h
@@ -19,6 +19,8 @@ void pipe_double_lock(struct pipe_inode_info *, struct pipe_inode_info *);
 void pipe_double_unlock(struct pipe_inode_info *, struct pipe_inode_info *);
 unsigned int pipe_reserve(struct pipe_inode_info *pipe, unsigned int nr);
 void pipe_unreserve(struct pipe_inode_info *pipe, unsigned int nr);
+void pipe_end_reserve(struct pipe_inode_info *pipe);
+void pipe_set_nospace(struct pipe_inode_info *pipe);
 
 /* The maximum number of slots that a reservation takes. */
 #define PIPE_HOLD_BUFS		256
diff --git a/fs/splice.c b/fs/splice.c
index e11dd0358a12..0de4f51e7f0c 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -1217,8 +1217,10 @@ static int wait_for_space(struct pipe_inode_info *pipe, unsigned flags)
 		}
 		if (!pipe_is_full(pipe))
 			return 0;
-		if (flags & SPLICE_F_NONBLOCK)
+		if (flags & SPLICE_F_NONBLOCK) {
+			pipe_set_nospace(pipe);
 			return -EAGAIN;
+		}
 		if (signal_pending(current))
 			return -ERESTARTSYS;
 		pipe_wait_writable(pipe);
@@ -1645,6 +1647,20 @@ static int splice_lock_pipes(struct pipe_inode_info *ipipe,
 	return 0;
 }
 
+/*
+ * A splice between two pipes stops short or didn't move anything. If that was
+ * because @opipe has no space we leave a mark so that the task that makes space
+ * tells us.
+ */
+static ssize_t splice_pipe_stop(struct pipe_inode_info *opipe,
+				unsigned int o_head, unsigned int o_tail,
+				ssize_t ret)
+{
+	if (pipe_full(o_head, o_tail, opipe->max_usage))
+		pipe_set_nospace(opipe);
+	return ret ?: -EAGAIN;
+}
+
 /*
  * Splice contents of ipipe to opipe.
  */
@@ -1689,12 +1705,9 @@ static int splice_pipe_to_pipe(struct pipe_inode_info *ipipe,
 		 */
 		if (pipe_empty(i_head, i_tail) ||
 		    pipe_full(o_head, o_tail, opipe->max_usage)) {
-			/* Already processed some buffers, break */
-			if (ret)
-				break;
-
-			if (flags & SPLICE_F_NONBLOCK) {
-				ret = -EAGAIN;
+			/* Already processed some buffers or can't wait, break */
+			if (ret || (flags & SPLICE_F_NONBLOCK)) {
+				ret = splice_pipe_stop(opipe, o_head, o_tail, ret);
 				break;
 			}
 
@@ -1802,11 +1815,8 @@ static ssize_t link_pipe(struct pipe_inode_info *ipipe,
 		 */
 		if (pipe_empty(i_head, i_tail) ||
 		    pipe_full(o_head, o_tail, opipe->max_usage)) {
-			if (ret)
-				break;
-
-			if (flags & SPLICE_F_NONBLOCK) {
-				ret = -EAGAIN;
+			if (ret || (flags & SPLICE_F_NONBLOCK)) {
+				ret = splice_pipe_stop(opipe, o_head, o_tail, ret);
 				break;
 			}
 
diff --git a/include/linux/pipe_fs_i.h b/include/linux/pipe_fs_i.h
index 93400f95f068..8dd3ccca0c81 100644
--- a/include/linux/pipe_fs_i.h
+++ b/include/linux/pipe_fs_i.h
@@ -81,10 +81,14 @@ struct anon_pipe_prealloc {
  *
  * PIPE_PSEUDO_EDGETRIGGER: has an EPOLLET consumer, enable per-write wakeups
  * PIPE_RESERVE_WAITERS: a resize waits for a reservation to be given back
+ * PIPE_NOSPACE: a task was told that there is no space
+ * PIPE_ASYNC_NOSPACE: the same, and the write end wants SIGIO
  */
 enum pipe_flags {
 	PIPE_PSEUDO_EDGETRIGGER,
 	PIPE_RESERVE_WAITERS,
+	PIPE_NOSPACE,
+	PIPE_ASYNC_NOSPACE,
 };
 
 /**

-- 
2.53.0

