Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621695;
	b=wRFEO+wdXnFABYXDvGcTRGI7v9OvBi/C7d7DS8neoRRxqdS7j8XhjdNlHmYYpx3hga3N
	 hcHsz+7AV9C7970zOoVQiNpoRU8y8L4S8Q3FR2GozDww4WNAaXuVR2bE4MghNXdXXtg11
	 i1Fxg/sPpsJpv4fWT1txiSOwXv6DGFl1SHOfDSn/yfWzw+bzH6LLxmoBNpwx10llXWEDp
	 1FEVCcCmaSzksmN6OBUzpmQimFp+kY5CF5vjv4sYZj3xen3R+C1cYhsZp1tFXuJaXl8nO
	 RW80D871sKdvRrt/yB3mSD0JM08SQi9zcVhevGKTq8koCyFGM2KEfKaX4HngvlorEPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621695;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ASbtblzLXY1ksnPsxmoU/+hoe0QlgAHrSBMxeYHG+Z8=;
	b=bUJ775aSBqMBa/Aguf3IKousBBn3OPafWA4sEc0KWZgdztbHFE7d3b8maJJsXa2HNMOW
	 oucTNP1ijEHcdBQ8iNbNPcFjM+BDu+9BaSyoEwiT1EbkOp/0RFRknF9BZsMz2f3kywmG4
	 rGNMz2mdz7mKcsXM3L4uIQ6QuP0J398McVHtodzCBw+fweGTdqPLPuMWXLFP2NOkRsj4i
	 XSEwf1ITBPFe1gVT0ma1J3WHgrT5kNcrgX9X788yX+aK9vM3vwwrvts08CeNTg6h9wAUm
	 M+u08t3GReyj9mgBGMIrg/ewGTzv6Ek7MDO4v2wvmcl96oXk3qZFhgUWu2HKPXBAKVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gfbOcKdM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBBEB606A33B;
	Fri, 18 Dec 2026 19:21:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gfbOcKdM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76F931F000D9;
	Fri, 18 Dec 2026 19:21:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621695;
	bh=ASbtblzLXY1ksnPsxmoU/+hoe0QlgAHrSBMxeYHG+Z8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=gfbOcKdMhi4Qv984J62bEg2O4Mz/mILWK2jlfNcMkluXUkrYv9bRUdbS5EctWMW3k
	 jm5WEnHmvhpD20n0VBa/2640Z1nF6+XX7yAWUgHDX/TgbbTWMPSiPX+L97UD39l812
	 Kk4ZP44cw1dX8L8Y+nbMqkHOnrUIJ4pivvFpRmbYonKNUywlyU1QW/JGly7gmruoGf
	 WRHLzOAcTe0T2dvboDeqKUUuBU2dFLKeYFiqQEevQV7uiXHhFwbbxOo9k4AXlHp2PD
	 HEcuTU2Y4A9QnzcXS4OXC3s2qw4SmaCxAoRJUXKXnlaW0BFj8bJW/rS7fZj6Uxq4iQ
	 kymvHM36JO96w==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:28 +0100
Subject: [PATCH RFC 30/83] pipe: leave a slot for each task that waits for
 space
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-30-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=7182; i=brauner@kernel.org;
 h=from:subject:message-id; bh=5xs279TFlO8YH8N4vTLdT09+zYvWGRLjyx1XkXlAon8=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYbOY1W3OpCR7kOhYvPlh4/MLekLZj3WY8xOO
 NieSdJDJ0GJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGzgAKCRCOsFbVPuyx
 LYAWD/wPtILesenfgLvPFSAkRf4tydWa0PoHhbq1TbRPU48o/Yvjle1Ht0q+t7/FBoqLeUvOGSN
 tosykn8FZMX5hPLUjqLYeC8W62gcsvaQWRQGPBX6D6ZiQfGO0XJ6I9DA7e+14yxTKb27jY/FbH3
 lWR/Z3uqQ9nkJKQUIR8q5xemT5zJCydJVFonE55bH4Xnfj+eUq51WF+vee7Ka14ZDWw7t24/BVB
 RE/pXL4mfzrrotdzEa62wRG0nElqclw2OWnHAF/t+CeERmjcKrdsrQcPGU7N5rR1uQT3nnPjlP2
 PglP5URtfekhfI2y5sUW3g/FF48tKjbTV61G3kbVSVfq5aq/XcCmqKrui1QPwdfqKt5xHCw4WKU
 CPKQ95nb2xyuK+2ggZMAMcYIxzVqKNhEZV5lIz+jaBkWrmT+DhHbCcpnuHPjvZBTni5ViQrvWA/
 gylIGBQ3oHoaN8uD4hFu6JYr13ixFWzaV3iyE+dtuJb5BAz8Bs3WFc6I4d82NkAHX+5J8G/llmq
 jf70OsTo3AE+X6qsZMEMZ0IalOo0U/uLCIL9w9z6XXT6Q17p4LeHn6oF83FnS1C0NEN7h5BZNF0
 zgs+2eVB6a4sjxb2XrBDu7Y1BjoJbTZP/j3vWXhLGlpCLovVmFjAlFKKptErWtsZ4BxyTMPxjNn
 oFZ+SCTjTwcuyaA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

A reservation shouldn't take all of the space when a task waits for it.
The tasks that sleep for space are woken when there is some and look for
it without the pipe lock. A splice() that is immediately called again
has taken its next reservation at that point. If that were all of the
space every time they would never get any. With the pipe locked for the
read we got that from the mutex. A task that waited for it ultimately
got it.

So a task that sleeps for space counts itself in pipe->space_waiters
until it has the pipe lock again and pipe_reserve() leaves a slot for
each of them. We leave up to half of the free slots so the splice gets
its share as well. That's the rule that XFS has for a new caller at its
log grant heads. It gives the tasks that wait there a chance at the
space first (cf. xlog_grant_head_check()). The tasks that sleep for
space are woken when a reservation ends or a reader makes space during
one like the tasks that were told that there is none.

tee() and splice() between two pipes look for space in the output with
only that pipe locked and drop the lock to take both. If they had to
sleep for that space they still count until they hold both locks.
splice_lock_pipes() takes both locks for them.

Note that a task that doesn't sleep for space gets no slot. A task that
is told to retry because of O_NONBLOCK or by poll() is woken when there
is space and has to be faster than the next reservation. This includes
all writes through io_uring. A socket does the same for a task that
writes to it that way. Currently, such a caller ultimately gets the pipe
because it sleeps on the pipe lock whatever it requested.

We increment the count with the pipe locked before the lock is dropped
so a task that reserves can't miss it. We decrement it when the lock is
held again. A task that was woken still counts until then. This causes a
wakeup that we didn't need and a reservation is a slot smaller than it
had to be.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c                 | 25 ++++++++++++++++++++++---
 fs/splice.c               | 11 ++++++++++-
 include/linux/pipe_fs_i.h |  2 ++
 3 files changed, 34 insertions(+), 4 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index cc459c682aa6..8f2702de11c0 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -336,10 +336,25 @@ static unsigned int __pipe_reserve(struct pipe_inode_info *pipe, unsigned int nr
 	return nr;
 }
 
+/*
+ * Returns how many of the free slots of @pipe, which is locked, a fill may
+ * take. We leave a slot for each task that sleeps for space, up to half of
+ * them.
+ */
+static unsigned int pipe_fill_slots(const struct pipe_inode_info *pipe)
+{
+	unsigned int free = pipe_free_slots(pipe);
+	unsigned int sleepers = pipe->space_waiters;
+
+	if (unlikely(sleepers))
+		free -= min(sleepers, free / 2);
+	return free;
+}
+
 /* Reserve up to @nr free slots of @pipe, which is locked. */
 unsigned int pipe_reserve(struct pipe_inode_info *pipe, unsigned int nr)
 {
-	return __pipe_reserve(pipe, min(nr, pipe_free_slots(pipe)));
+	return __pipe_reserve(pipe, min(nr, pipe_fill_slots(pipe)));
 }
 
 /* Give back the @nr slots that pipe_reserve() returned. */
@@ -392,7 +407,7 @@ void pipe_end_reserve(struct pipe_inode_info *pipe)
 	if (pipe_is_full(pipe))
 		return;
 	marks = pipe_clear_nospace(pipe);
-	if (marks & BIT(PIPE_NOSPACE))
+	if ((marks & BIT(PIPE_NOSPACE)) || pipe->space_waiters)
 		pipe->wake_pending |= PIPE_WAKE_SPACE;
 	if (marks & BIT(PIPE_ASYNC_NOSPACE))
 		pipe->wake_pending |= PIPE_WAKE_SPACE_SIGIO;
@@ -407,7 +422,7 @@ static bool pipe_read_made_space(struct pipe_inode_info *pipe)
 {
 	if (likely(!pipe->reserved))
 		return true;
-	return pipe_clear_nospace(pipe);
+	return pipe_clear_nospace(pipe) || pipe->space_waiters;
 }
 
 static inline unsigned int pipe_update_tail(struct pipe_inode_info *pipe,
@@ -752,6 +767,7 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 		 * after waiting we need to re-check whether the pipe
 		 * become empty while we dropped the lock.
 		 */
+		pipe->space_waiters++;
 		__pipe_unlock(pipe);
 		if (was_empty)
 			wake_up_interruptible_sync_poll(&pipe->rd_wait, EPOLLIN | EPOLLRDNORM);
@@ -759,6 +775,7 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 		wait_event_interruptible_exclusive(pipe->wr_wait, pipe_writable(pipe));
 		/* The read that made space has trimmed the pool. */
 		anon_pipe_prefill_and_lock(pipe, iov_iter_count(from));
+		pipe->space_waiters--;
 		was_empty = pipe_is_empty(pipe);
 		wake_next_writer = true;
 		if (anon_pipe_no_readers(pipe, iocb)) {
@@ -1321,9 +1338,11 @@ void pipe_wait_readable(struct pipe_inode_info *pipe)
 
 void pipe_wait_writable(struct pipe_inode_info *pipe)
 {
+	pipe->space_waiters++;
 	pipe_unlock(pipe);
 	wait_event_interruptible(pipe->wr_wait, pipe_writable(pipe));
 	pipe_lock(pipe);
+	pipe->space_waiters--;
 }
 
 /*
diff --git a/fs/splice.c b/fs/splice.c
index 0de4f51e7f0c..bcb35643fcc8 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -1613,11 +1613,14 @@ static int ipipe_prep(struct pipe_inode_info *pipe, unsigned int flags)
 
 /*
  * Wait for data in @ipipe and for space in @opipe if we can and lock both
- * pipes. Returns 0 with both pipes locked or an appropriate error with neither.
+ * pipes. If we found space with the lock of @opipe held we count as sleeping
+ * for it until both pipes are locked. Returns 0 with both pipes locked or an
+ * appropriate error with neither.
  */
 static int splice_lock_pipes(struct pipe_inode_info *ipipe,
 			     struct pipe_inode_info *opipe, unsigned int flags)
 {
+	bool counted = false;
 	int ret;
 
 	/*
@@ -1633,6 +1636,10 @@ static int splice_lock_pipes(struct pipe_inode_info *ipipe,
 	if (pipe_is_full_lockless(opipe)) {
 		pipe_lock(opipe);
 		ret = wait_for_space(opipe, flags);
+		if (!ret) {
+			opipe->space_waiters++;
+			counted = true;
+		}
 		pipe_unlock(opipe);
 		if (ret)
 			return ret;
@@ -1644,6 +1651,8 @@ static int splice_lock_pipes(struct pipe_inode_info *ipipe,
 	 * could deadlock (one doing tee from A -> B, the other from B -> A).
 	 */
 	pipe_double_lock(ipipe, opipe);
+	if (counted)
+		opipe->space_waiters--;
 	return 0;
 }
 
diff --git a/include/linux/pipe_fs_i.h b/include/linux/pipe_fs_i.h
index 8dd3ccca0c81..cdea5cfb0d4d 100644
--- a/include/linux/pipe_fs_i.h
+++ b/include/linux/pipe_fs_i.h
@@ -107,6 +107,7 @@ enum pipe_flags {
  *	@writers: number of current writers of this pipe
  *	@files: number of struct file referring this pipe (protected by ->i_lock)
  *	@reserved: number of free slots that are reserved
+ *	@space_waiters: number of tasks that sleep for space
  *	@wake_pending: wakeups to perform when the pipe is unlocked
  *	@r_counter: reader counter
  *	@w_counter: writer counter
@@ -130,6 +131,7 @@ struct pipe_inode_info {
 	unsigned int writers;
 	unsigned int files;
 	unsigned int reserved;
+	unsigned int space_waiters;
 	unsigned int r_counter;
 	unsigned int w_counter;
 	unsigned long flags;

-- 
2.53.0

