Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621887;
	b=BRbp2cDb6JD9h2hXB5xhkpheqcmO4DDxJdw6ojo75ChTYPduNEwEtvVVCGlZbbFJVWb2
	 WOBP6gJt+Ln8aFZokPqqwOE1DWupkmu/7AbRnNZiMjRNVmZK/I7N8bsRMoAX895nCdwfw
	 TwpBGjl9f3HEBLo5z5lZFeElHWWgcvCPlGPSE2AjFuI5SybOEhDlTeP0QF3Idxs6JAwz3
	 PU6ph2THFSy0OZtM2tqV2syHB3CzeklRBpTKp4PxulkNEhLjJt75r3sQIiDAeEuT9WCGQ
	 ThFXA3KAnF4I/QtsqlHm40+p2KmtuYhuvTvRr829Xdn3RMrt9wTf9T1yn+CvNrdSxrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621887;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=+zE6D2/j3O4f8UeZxmdSYABEj6MoPSmZ1LUS4X+svN0=;
	b=xFfSkQh9cCEoR8l6QSHVVMz7dPSRtjFVgsftsdXfKl+a3UqGll9mVO+76wBywClcpDWy
	 5b/aFMP2Q02I27IesEHGXiK7/ILyfdWn3SRtRv/6vEhRv3763Z95T4GfwWjV57+pVs066
	 bTztSVorExYZGN5BiwExqgYG3a98AmBzw+i3zSwmRyx32xHD2hHbwwWI/pFOdv2NiXzgH
	 JrRGP+DzBUbiWhez19JKIa3skXjLuY6K7wDmIZSiDqk4ZxItUfvdu+ncbCm+HPSRgD/YN
	 lE7cvf4QlQw+HfTEQyuW/XLkwEm+wVaFBuJKbAdE7YhFpC3I/w5xX9Y5pQjjsUehSlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nwGhi2dL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 211D4606BF5F;
	Fri, 18 Dec 2026 19:24:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nwGhi2dL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7895F1F000DC;
	Fri, 18 Dec 2026 19:24:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621886;
	bh=+zE6D2/j3O4f8UeZxmdSYABEj6MoPSmZ1LUS4X+svN0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=nwGhi2dLGvlGFtkLVuc1UyRWVZgciny8zmoLHxeZvHAAglwabUM+k6AIJllawnMEd
	 v2Ckr8yV4kcRLOqMy3zTKbrCJtmjFonfU4eKIu3PnLRFMv/H9cAlrn75tuI3m7b9tE
	 52pPsxaEhAM0e1U6lpwRvWoMaTffxxGYpZqZd+Y7e7D8yQ/3a7sLb5A0ERZyX7+i1u
	 7weGwUb7hkTVIcUCwNLeFkzMnMFXoX0gD1VfTmvdLD0CaN06QY8OisyRefoBpE0eze
	 105o0mNho5ZsjO/AcP8k6BAmigbl0H4JTOz1ue9Slf+P/Lq3c3KzJ0Jpf2IOnPBfUM
	 5BYnH8hz7nRSg==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:17:08 +0100
Subject: [PATCH RFC 70/83] pipe: skip the copy with the pipe locked if it
 keeps failing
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-70-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=10726; i=brauner@kernel.org;
 h=from:subject:message-id; bh=/WwetSj2PDRP0AqrKXpLkI9ISE/QabBSg02u8G6p0rY=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYcP5iY8SAZQNMgou8Qec5qkw4RO+Dqt0IGZG
 Ss2X5cM3riJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWHDwAKCRCOsFbVPuyx
 LV/zEAC5J7bB7r0td07Lebt/aJ3qBDIVCTfsqnsuHvAK5q/a4TM5NukcInrMCXEMl9LMS/B72a6
 P3ppr4L2JwGt1oTOQwIaGO6XmTtOWNKx/2gyzR3VnR+kTCXsNV/iIK3VKExqNHd3YW1fYS4ohpM
 2bIFOtMWnysUYbX5q0IjKoifnYg566PBuBwSADCLDA2nx7TA4sAt/HYLMnBK3Xtt5J/gFqzUw6V
 7XyfYeEzJgu8G6P8wuJlES8bJg4OP742or51r6c7BSjZgzoms1XL68/tbVCMtTr4DkDQEn5YGwT
 RWRLTdfuBNFP6q8XNiuSHKMxAuzcUphyotTdbRzJixYxN4tu3kiL14R/LQNMZkGz0c4uB7LMS6v
 9s05DzrYvljYvozjvxEnfnAQFwy4RyWfbLW/TG4tMjms4SZtOTjOqaV6h+oi758q9XVajEPIsV/
 6qCuQaazhwZwInI/nAxSSHpRtegp6gXVqTtJIEWuX6xK5ZakbAE8JWZwkvSetPSAbCwZs80sese
 8J2mlLACunyZO1ZtZujYqPrujm0GQMioxzy2lbA0O0Qyv8GazVyD7vOBGTjiQFFJCqto8b0xFqJ
 4BcyO04hXqfnh5B+XvIegajsuktQ5BQYP8ycB5FTi0tbcI9sylkYWVpoO+7zbQBzzMYRZndhuag
 88KP0Omu3NLh8hA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

read() and write() copy with the pipe locked and page faults disabled.
If the memory needs a page fault that copy comes up short and the call
copies again without the pipe lock where it takes the page fault. A
buffer that is touched for the first time does that once per page and
that's fine.

But some callers bring new memory with every call. For example,
Python's subprocess.run() reads the output of a child with one os.read()
after the other and each of them gets a new buffer. Such a caller has a
copy that comes up short with every call.

So we count for each side of a pipe how many consecutive calls had a
copy with the pipe locked that came up short. After two of them the next
call doesn't try and immediately copies without the pipe lock. A buffer
that is touched for the first time and a page that was reclaimed make
one copy come up short and the next call finds the memory there. Two
consecutive ones tell us that the caller brings new memory with every
call.

We can't tell when the memory is there again so a call has to try from
time to time. The first one tries after one call that didn't. Every time
that comes up short again twice as many calls don't try, up to 64. A
copy with the pipe locked that goes through ends all of it.

This is similar to how tcp_fastopen_active_should_disable() gives up on
TCP Fast Open for longer and longer after each failure and it limits
that to 2^6 as well. This way a caller that keeps bringing new memory
only has the failed copy once in 65 calls. Once the memory is there
again up to 64 calls copy without the pipe lock that didn't have to.

A read() counts once. After a copy that came up short it doesn't try
again. A write() counts every time it takes the pipe lock to copy.
Kernel memory needs no page fault. A copy to or from it is always tried
and doesn't reset the count.

The counts are two bytes for each side in struct pipe_miss. They go into
the group of fields that a read or a write looks at or changes with the
pipe locked. It is 54 bytes instead of 50 now.

On a machine with two EPYC 9965 a write() of 4 KiB and a read() of it
into memory that was never touched take 1330 ns without this series,
1757 ns without this change and 1359 ns with it. Python's
subprocess.run() takes 538, 558 and 528 us per MiB that it reads from a
child. A call whose memory is there checks two more bytes and the cases
that read and write such memory are level.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c                 | 95 ++++++++++++++++++++++++++++++++++++++++++++---
 include/linux/pipe_fs_i.h | 13 +++++++
 2 files changed, 102 insertions(+), 6 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index a3156a4c43e1..7f722732d3e2 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -734,6 +734,58 @@ void pipe_wake_writers(struct pipe_inode_info *pipe)
 	kill_fasync(&pipe->fasync_writers, SIGIO, POLL_OUT);
 }
 
+/*
+ * A copy with the pipe locked comes up short if the memory needs a page fault.
+ * Each side of a pipe counts the consecutive calls that this happened to in
+ * pipe->read_miss and pipe->write_miss. From PIPE_MISS_SKIP of them on the next
+ * call copies without the pipe lock immediately. The call after it tries again,
+ * and every time that comes up short twice as many calls don't try, up to 1 <<
+ * PIPE_MISS_SHIFT. A copy that goes through resets the count.
+ *
+ * A read counts once as it doesn't try again after a copy that came up short. A
+ * write counts every time it takes the pipe lock to copy. See "Page faults" in
+ * Documentation/filesystems/splice.rst.
+ */
+
+/*
+ * How many consecutive calls have to come up short before we skip the copy.
+ */
+#define PIPE_MISS_SKIP	2
+
+/*
+ * We skip up to 1 << PIPE_MISS_SHIFT calls before we try again.
+ */
+#define PIPE_MISS_SHIFT	6
+
+/* Should a call try to copy to or from @iter with the pipe locked? */
+static __always_inline bool pipe_try_locked(struct pipe_miss *miss,
+					    const struct iov_iter *iter)
+{
+	/* Kernel memory needs no page fault. */
+	if (likely(!miss->skip) || !user_backed_iter(iter))
+		return true;
+	miss->skip--;
+	return false;
+}
+
+/* A copy with the pipe locked came up short. */
+static noinline void pipe_copy_missed(struct pipe_miss *miss)
+{
+	if (miss->streak < PIPE_MISS_SKIP + PIPE_MISS_SHIFT)
+		miss->streak++;
+	if (miss->streak >= PIPE_MISS_SKIP)
+		miss->skip = 1 << (miss->streak - PIPE_MISS_SKIP);
+}
+
+/* A copy to or from @iter with the pipe locked went through. */
+static __always_inline void pipe_copy_hit(struct pipe_miss *miss,
+					  const struct iov_iter *iter)
+{
+	/* A copy to or from kernel memory says nothing about the next call. */
+	if (unlikely(miss->streak) && user_backed_iter(iter))
+		miss->streak = 0;
+}
+
 struct pipe_read_state {
 	struct pipe_inode_info *pipe;
 	struct iov_iter *to;
@@ -978,6 +1030,8 @@ anon_pipe_read(struct kiocb *iocb, struct iov_iter *to)
 		.to		= to,
 		.total_len	= iov_iter_count(to),
 	};
+	/* The last copy of this read with the pipe locked went through. */
+	bool hit = false;
 
 	/* Null read succeeds. */
 	if (unlikely(rd.total_len == 0))
@@ -1022,11 +1076,21 @@ anon_pipe_read(struct kiocb *iocb, struct iov_iter *to)
 			 * buffer to be confirmed with the pipe locked, and we
 			 * copy up to PIPE_HOLD_BYTES. Memory that needed a page
 			 * fault once likely needs more so we don't even try
-			 * then.
+			 * then, and neither if the reads before this one kept
+			 * coming up short.
 			 */
 			if (likely(!rd.unlocked && rd.ret < PIPE_HOLD_BYTES &&
-				   !pipe_buf_try_confirm(pipe, buf)))
+				   pipe_try_locked(&pipe->read_miss, to) &&
+				   !pipe_buf_try_confirm(pipe, buf))) {
 				written = pipe_buf_copy_nofault(buf, chars, to);
+				/*
+				 * A copy that comes up short is the last one
+				 * with the pipe locked.
+				 */
+				hit = written == chars;
+				if (unlikely(!hit))
+					pipe_copy_missed(&pipe->read_miss);
+			}
 			if (unlikely(written < chars)) {
 				/*
 				 * Copy this buffer and more without the pipe
@@ -1088,6 +1152,8 @@ anon_pipe_read(struct kiocb *iocb, struct iov_iter *to)
 		rd.wake_next_reader = true;
 		__pipe_lock(pipe);
 	}
+	if (hit)
+		pipe_copy_hit(&pipe->read_miss, to);
 	if (!pipe_has_data(pipe))
 		rd.wake_next_reader = false;
 	/* Consumed buffers may have refilled the pool; trim it and unlock. */
@@ -1261,7 +1327,7 @@ static __always_inline bool anon_pipe_write_locked(struct pipe_write_state *wr,
 						    mbuf->offset + mbuf->len,
 						    merge, from);
 		if (unlikely(bytes < merge))
-			goto undo;
+			goto missed;
 	}
 	while (iov_iter_count(from) &&
 	       !pipe_full(head, pipe->tail, pipe->max_usage)) {
@@ -1285,7 +1351,7 @@ static __always_inline bool anon_pipe_write_locked(struct pipe_write_state *wr,
 		bytes += copied;
 		if (unlikely(copied < PAGE_SIZE && iov_iter_count(from))) {
 			anon_pipe_put_page(pipe, page);
-			goto undo;
+			goto missed;
 		}
 		anon_pipe_buf_init(pipe_buf(pipe, head++), wr->filp, page, copied);
 	}
@@ -1295,8 +1361,12 @@ static __always_inline bool anon_pipe_write_locked(struct pipe_write_state *wr,
 	if (head != pipe->head)
 		pipe->head = head;
 	wr->ret += bytes;
+	if (bytes)
+		pipe_copy_hit(&pipe->write_miss, from);
 	return true;
 
+missed:
+	pipe_copy_missed(&pipe->write_miss);
 undo:
 	/* No one has seen it so the pages go back to the pool or are freed. */
 	while (head != pipe->head)
@@ -1433,6 +1503,16 @@ static bool anon_pipe_write_commit(struct pipe_write_state *wr,
 	return true;
 }
 
+/* pipe_try_locked() for a write. A full pipe only takes the merge bytes. */
+static __always_inline bool pipe_write_try_locked(struct pipe_write_state *wr)
+{
+	struct pipe_inode_info *pipe = wr->pipe;
+
+	if (likely(!pipe->write_miss.skip) || pipe_is_full(pipe))
+		return true;
+	return pipe_try_locked(&pipe->write_miss, wr->from);
+}
+
 /*
  * The write goes on without the pipe lock. We reserve the slots that the rest
  * needs, copy into our own pages and add them in one go, the first @merge bytes
@@ -1534,7 +1614,8 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 	for (;;) {
 		int error = 0;
 
-		if (unlikely(!anon_pipe_write_locked(&wr, mbuf, merge)))
+		if (unlikely(!pipe_write_try_locked(&wr) ||
+			     !anon_pipe_write_locked(&wr, mbuf, merge)))
 			error = anon_pipe_write_unlocked(&wr, merge);
 		mbuf = NULL;
 		merge = 0;
@@ -2709,10 +2790,12 @@ static void __init pipe_struct_check(void)
 	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_rw, space_waiters);
 	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_rw, flags);
 	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_rw, wake_pending);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_rw, read_miss);
+	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_rw, write_miss);
 #ifdef CONFIG_WATCH_QUEUE
 	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_rw, note_loss);
 #endif
-	CACHELINE_ASSERT_GROUP_SIZE(struct pipe_inode_info, pipe_rw, 50);
+	CACHELINE_ASSERT_GROUP_SIZE(struct pipe_inode_info, pipe_rw, 54);
 
 	/* Read by every read and write, changed by fcntl() and ioctl() only. */
 	CACHELINE_ASSERT_GROUP_MEMBER(struct pipe_inode_info, pipe_read_mostly, fasync_readers);
diff --git a/include/linux/pipe_fs_i.h b/include/linux/pipe_fs_i.h
index ecb72b86958a..bae5e938dfd0 100644
--- a/include/linux/pipe_fs_i.h
+++ b/include/linux/pipe_fs_i.h
@@ -94,6 +94,16 @@ enum pipe_flags {
 	PIPE_CLAIM_WAITERS,
 };
 
+/**
+ * struct pipe_miss - copies with the pipe locked that came up short
+ * @streak: how many consecutive calls had one
+ * @skip: how many calls don't try before the next one does
+ */
+struct pipe_miss {
+	u8 streak;
+	u8 skip;
+};
+
 /**
  *	struct pipe_inode_info - a linux kernel pipe
  *	@lock: spinlock protecting the whole thing
@@ -115,6 +125,8 @@ enum pipe_flags {
  *	@space_waiters: number of tasks that sleep for space
  *	@flags: PIPE_* bits, see enum pipe_flags
  *	@wake_pending: wakeups to perform when the pipe is unlocked
+ *	@read_miss: the reads that couldn't copy with the pipe locked
+ *	@write_miss: the same for writes
  *	@r_counter: reader counter
  *	@w_counter: writer counter
  *	@fasync_readers: reader side fasync
@@ -149,6 +161,7 @@ struct pipe_inode_info {
 	unsigned int space_waiters;
 	unsigned long flags;
 	u8 wake_pending;
+	struct pipe_miss read_miss, write_miss;
 #ifdef CONFIG_WATCH_QUEUE
 	bool note_loss;
 #endif

-- 
2.53.0

