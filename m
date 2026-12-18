Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621724;
	b=tMzn5K1VqLFGISKc/xtHVRrl1dX8HU/avhjUF1TjaWdI38WYzlza7y5kmM7Kz6+/2Shj
	 Aq3VvBdUdyEEFLQ4qpPfvExX+CycOur5eIaUEKVGBRPDihAYMWaLp96H7ISPK64Ft+u8E
	 Z4dNTAExVbt7kmW7gV0uMyKgQqxsAaW9sOMiEMcItoic8/h20pK7b6/A7759YJI0EhPrw
	 QhloqL6umSNiHu1KPMDVvKfH1/QjHel94Jnm5JVqMiBbGe6ZqYd+7VAxcWqn8axIYY2dL
	 35gGryB3/rxb+K0/+OglVBbhEjlc5pRbA+t5KMx7SJw5Ih/SiyQyohpS5TDZEzbsxbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621724;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=sTFwUVdlR+tStQnhGsKoy7b9Tq5edUmeVHAaN3EI6tc=;
	b=nvlRHTf4ck3f6sYlkkrnDvqLyoGhpaCFh1K+IZVsHuDVg2H4gm/lc7E+lldfbQUByONS
	 nHAdGwZHRTE8L+fRBMBPZKgrXQDBDpTduAuzwpWVuFWRHk2IB0WKzm3W032Jv9PSPlkDK
	 ubIDLUt9HwYhgq29Y3RfQh/LQmdBxoCExui7qVkqozdIKv0OfTkXt1zXj8KKFIgyo9F7D
	 0JRpFo7LdmzVNecsbEFtf0UzoGLZkguMx7LuyQzWHg+1G4OSEibQvNrIPqSV9oxhdp5dg
	 KfYXOArvPFnIaUpD93zqcd3b5yzG4tGDZ0CUQJfNr3oEWDqf1clbpoWmXzn3ehu+42g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lNsO/U7f";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7CFE606A33D;
	Fri, 18 Dec 2026 19:22:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lNsO/U7f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 779CC1F000D9;
	Fri, 18 Dec 2026 19:22:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621724;
	bh=sTFwUVdlR+tStQnhGsKoy7b9Tq5edUmeVHAaN3EI6tc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=lNsO/U7fEBA+ZPNoJLpehHCEo9RphGcoaxVzckIgGW1LxRVxr12Qp7sSG21WUAnS5
	 txiQCboCXqYHyfCJVUMFS8/LQUVOfs71+c0FlLEI7TJoGHyqsJ/WVXB7f3aDCuptYU
	 g0Db8caT36pwiROAcRZIz/Ve0SP5XiOVAEWceZnQsB595PnbvlTMD3jY/jGHAsSKK+
	 ffysfZkcLXjtv9+zksGYU9nt2YFSIWh6hrrTwYy3YLdu2MJOQ+jyrHkhUfM65g2TP3
	 T4ulc0eCsS+Rs1PqUUipVzPn3o2UhYBNQUc/gbrwDuNVoQRZ6zkIx+YPPUfOk2CFre
	 wAjfstt+pdTzw==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:34 +0100
Subject: [PATCH RFC 36/83] pipe: let a consumer claim the buffers at the
 tail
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-36-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=27298; i=brauner@kernel.org;
 h=from:subject:message-id; bh=kkPG8EAq2W44T1Wp+qweQZkxA0oSrNQuxPa+4z/Mv6I=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYbYVdWqpCQXqSyrILJYSb3P43YT0S6ST2tRb
 IXDhjg4HRmJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWG2AAKCRCOsFbVPuyx
 La2eD/sGeOHsq0S9dfoYe9EREODtJEmUnGui99D3p/t0WPlwRIEnWma0AM22wdBOYQ8ZX2bjUz6
 R/VfMyZ5LitGqEGJM4zz4HBplFN/AHA0szYIeVnsEa+Yi3IpI9g4wx7NK+RSgUZOhjK4XU34t7m
 myE1A0i3Sh5f27KXYPcR5atIdHaqloRq+sUey/mVtyucVG12D3ebyC0bSJNwqmCB3HzdfgRqkpJ
 PYGgbT6Y5IQj6dTLX9ppBoANrO0EELLrSb+jMNa0Iu10zmzMqaYI6gTM7sHdYalB/rAvA2y1QGU
 7bI9ERNzOspOcjk8gHNxwluTuYO6APCeY5BqHYXRnRwz2aSwchoTZX7TML6H/Jri5b/d/vhCoOA
 NC30Z/tiGpFBfpd2bsAnrMJm4wlnrG+vzFW3a93sdg9ADRXn7N1PXK/afDa3ld1TPMmoB8AzH/+
 aMR09ttJDBpVUW8GKAnM76K03G0rsdlahKBsehKapzAMJrgolcnsGsomCl1mLt96Sq0BgaTeRSn
 Pe8DyxRSGHYXD5SG+zKsw2RIc1/mT+q4HGst5BKELElWHgDdUryW+a1DTGTItlIf6zz0tTVpI0t
 M65a58777MpyLK7IJ3B+9J3gNAJd4NkMqFMclTmB7UFEXuRCfazXTiBjYjXM0vLr05iLHkZ6YcO
 kWSr4XJqpMf8BYQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Currently, a consumer that writes the data of a pipe out to a file or a
socket holds the pipe lock while it does that. To stop that we need a
way for the consumer to keep the buffers to itself without the pipe
lock.

Add pipe->claimed. A consumer sets it with pipe_claim() to the number
of buffers at the tail that it is going to use and can then drop the
pipe lock. The buffers stay in the ring:

- Writers see the slots as used. They may still add to the last claimed
  buffer but only behind what the consumer is writing out.
- Nothing is lost if the write fails or comes up short. The data is
  still in the pipe.
- A resize moves the buffers to a new ring but they stay the first
  ones from the tail. The consumer must not keep pointers to them
  across the unlock though.

All other tasks that want data treat a claimed tail like an empty pipe
that still has writers. Whether there will be data for them or EOF is
only known once the consumer is done. Readers and splice() wait or fail
with -EAGAIN if they don't block and poll() reports neither EPOLLIN nor
EPOLLHUP. FIONREAD keeps counting everything that is in the pipe.

tee() would duplicate data that is about to be removed so it waits as
well. Like splice() between two pipes it does that once it holds the
locks of both pipes. Currently, both sleep on the lock of the input
pipe there.

When the consumer is done it takes the pipe lock again, removes what it
wrote out and calls pipe_unclaim(). The readers only need to be woken
and get SIGIO if the claim turned someone away. A splice() out of a pipe
must not send SIGIO for data that the readers were told about when it
was written.

So pipe_claimed() sets PIPE_CLAIM_WAITERS in pipe->flags when it finds
the tail claimed. poll() and the wait conditions call it without the
pipe lock. It sets the bit and then looks at the claim again while
pipe_unclaim() clears the claim and then looks at the bit. With a full
barrier in between on both sides one of them sees the other. Tasks that
sleep are on the wait queue before they look.

On the pipe lock a waiter that a new caller took the lock from gets it
next (cf. MUTEX_FLAG_HANDOFF). We need the same for claims. For example,
P1's write fails and P1 immediately tries again, over and over. Each
time P2 which waits for data is woken but P1 claims the tail anew before
P2 gets to look.

So we queue tasks that sleep because of a claim. Each one puts a wait
entry on pipe->rd_wait that stays there until it has the tail or gives
up, like the waiters of the page lock and of a percpu rwsem do (cf.
wake_page_function() and percpu_rwsem_wake_function()). Wakeups for
data carry a poll key and pipe_claim_wake_function() ignores them. Such
a waiter is only woken when a claim ends or the waiter before it is
done.

Like pipe_unreserve() pipe_unclaim() only records the wakeup in
pipe->wake_pending and we do it once the pipe lock is dropped. Whether
SIGIO is sent is still decided when the claim ends. Only the signal is
sent later.

A consumer that copies in batches claims the next batch before the pipe
lock is dropped. The wait of the readers isn't over then. They aren't
woken and get no SIGIO and we set PIPE_CLAIM_WAITERS again.

If the tail isn't claimed again pipe_wake_claim_waiter() wakes up the
first waiter and marks its wait entry with WQ_FLAG_WOKEN. Only that task
is woken, with wake_up_process(), and SIGIO is still sent. The tail is
free though and the waiter has to come and take it. A task that is
running may take it first.

If the tail always went from one sleeping task to the next every task
that comes while it is on its way would be turned away and sleep as
well. The page lock had that problem and commit 5ef64cc8987a ("mm: allow
a controlled amount of unfairness in the page lock") made its waiters
take the lock themselves first.

A waiter that finds the tail claimed again stays where it is. When that
claim ends its wait entry still has the mark so it has lost the tail
once and now we hand the tail off to it. The entry is marked with
WQ_FLAG_DONE as well and taken off the queue and pipe->claimed becomes
PIPE_CLAIM_HANDOFF so the tail looks claimed to all other tasks until
that task has picked it up. Callers that don't block get -EAGAIN for it
like for any claim. In both cases the waiter that got the tail tells the
next one when it drops the pipe lock, like the end of a claim does.

If no one waits or nothing is left everyone that was turned away is
woken. A task that gives up because of a signal leaves the queue. If it
was woken for the tail or got it handed off the next waiter is woken,
immediately if the tail is free and otherwise when the claim on it ends.
This way tasks that sleep behind a claim are woken in the order in which
they came and a waiter that was woken only loses the tail to one more
claim.

We only queue tasks that sleep though. A reader that doesn't block can
get -EAGAIN every time next to a consumer that fails and immediately
tries again, where today it sleeps on the pipe lock and ultimately gets
it. Callers that don't block get no place in a queue in the kernel's
locks and message queues either: mqueue, msg, tty and the trylock of an
rwsem or a spinlock.

io_uring retries a read from poll up to APOLL_MAX_RETRY times unless the
file is O_NONBLOCK or the read is RWF_NOWAIT. Then it hands the read to
a worker where it blocks and is queued.

The queue also keeps a lot of readers from all being woken for every
batch that one of them copies. With 256 readers that read 1 MiB at a
time into memory that has to be faulted in and a version of this series
where everyone was woken they read 0.27 GB per second with 6.9 million
context switches per GB. Currently, they read 1.6 GB per second. Woken
one at a time they read 2 GB per second with 32 thousand context
switches per GB, with any number of readers.

pipe_wait_unclaimed() is the wait for a claim. Every consumer that finds
the tail claimed uses it, whether it waits for data or not, and callers
that may not block get -EAGAIN from it. Currently, they all sleep on the
pipe lock for as long as the write takes, even with O_NONBLOCK, and
can't be stopped or frozen in the meantime. There's no reason to copy
that.

The caller must not have taken anything out of the pipe yet. Then we
can make the wait interruptible and restart the system call after a
signal. The handler runs and the call goes on waiting afterwards, with
SA_RESTART or without. SIGSTOP and the freezer work and userspace never
sees -EINTR because of it.

That changes what a signal does to a read() though. Currently, a reader
that sleeps on the pipe lock only sees a signal once it has the lock and
then it finds data or an empty pipe. A signal without SA_RESTART only
makes a read() fail with -EINTR if the pipe is empty then.

A read() or a tee() that waits for a claim is restarted instead. If
the claim takes all of the data the restarted read() waits for more
where it failed with -EINTR before and a signal that was meant to end
it is missed. aio and io_uring can't restart a read() and complete it
with -EINTR, as they do on an empty pipe.

F_SETPIPE_SZ can't shrink a pipe below what is in it and claimed buffers
are in it. Currently, such a resize sleeps on the pipe lock until the
consumer is done and then works. Now we wait for the claim if the
claimed buffers are all that is in the way and fail with -EBUSY for
O_NONBLOCK.

The private pipe of a task is never claimed as no one else can see it.
Nothing claims anything yet.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c                 | 337 ++++++++++++++++++++++++++++++++++++++++++++--
 fs/pipe.h                 |  14 +-
 fs/splice.c               |  22 +--
 include/linux/pipe_fs_i.h |   6 +
 4 files changed, 360 insertions(+), 19 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index 390af8dd2c1c..b81f44799922 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -27,6 +27,7 @@
 #include <linux/watch_queue.h>
 #include <linux/sysctl.h>
 #include <linux/sort.h>
+#include <linux/sched/task.h>
 
 #include <linux/uaccess.h>
 #include <asm/ioctls.h>
@@ -108,21 +109,49 @@ enum pipe_wake {
 	PIPE_WAKE_WRITERS	= BIT(0),	/* all tasks on wr_wait */
 	PIPE_WAKE_SPACE		= BIT(1),	/* wr_wait: there is space */
 	PIPE_WAKE_SPACE_SIGIO	= BIT(2),	/* SIGIO for the writers */
+	PIPE_WAKE_READERS	= BIT(3),	/* all tasks on rd_wait */
+	PIPE_WAKE_SIGIO		= BIT(4),	/* SIGIO for the readers */
 };
 
+static struct task_struct *pipe_wake_claim_waiter(struct pipe_inode_info *pipe);
+
 static noinline void __pipe_unlock_wake(struct pipe_inode_info *pipe)
 {
 	unsigned int wake = pipe->wake_pending;
+	struct task_struct *next = NULL;
 
 	pipe->wake_pending = 0;
+	if (wake & PIPE_WAKE_READERS) {
+		if (!pipe->claimed)
+			next = pipe_wake_claim_waiter(pipe);
+		/*
+		 * If the tail is claimed again or @next is woken up for it the
+		 * wait of all other tasks isn't over. @next can read the tail
+		 * so its SIGIO stays.
+		 */
+		if (pipe->claimed || next) {
+			set_bit(PIPE_CLAIM_WAITERS, &pipe->flags);
+			wake &= ~PIPE_WAKE_READERS;
+			if (!next)
+				wake &= ~PIPE_WAKE_SIGIO;
+		}
+	}
 	mutex_unlock(&pipe->mutex);
 
+	if (wake & PIPE_WAKE_READERS)
+		wake_up_all(&pipe->rd_wait);
+	if (wake & PIPE_WAKE_SIGIO)
+		kill_fasync(&pipe->fasync_readers, SIGIO, POLL_IN);
 	if (wake & PIPE_WAKE_WRITERS)
 		wake_up_all(&pipe->wr_wait);
 	if (wake & PIPE_WAKE_SPACE)
 		wake_up_interruptible_poll(&pipe->wr_wait, EPOLLOUT | EPOLLWRNORM);
 	if (wake & PIPE_WAKE_SPACE_SIGIO)
 		kill_fasync(&pipe->fasync_writers, SIGIO, POLL_OUT);
+	if (next) {
+		wake_up_process(next);
+		put_task_struct(next);
+	}
 }
 
 /* pipe_unlock() for a pipe that has files. */
@@ -431,6 +460,271 @@ static bool pipe_read_made_space(struct pipe_inode_info *pipe)
 	return pipe_clear_nospace(pipe) || pipe->space_waiters;
 }
 
+/* pipe_claimed() found a claim. Leave a mark for pipe_unclaim(). */
+bool __pipe_claimed(struct pipe_inode_info *pipe)
+{
+	set_bit(PIPE_CLAIM_WAITERS, &pipe->flags);
+	/* Pairs with the smp_mb() in pipe_tail_freed(). */
+	smp_mb__after_atomic();
+	return READ_ONCE(pipe->claimed);
+}
+
+/* Claim the @nr buffers at the tail of @pipe, which is locked. */
+void pipe_claim(struct pipe_inode_info *pipe, unsigned int nr)
+{
+	if (!pipe_is_private(pipe))
+		WRITE_ONCE(pipe->claimed, nr);
+}
+
+/*
+ * The tail of @pipe, which is locked, is free. If a task was turned away we
+ * record the wakeup and perform it once the pipe is unlocked.
+ */
+static __always_inline void pipe_tail_freed(struct pipe_inode_info *pipe)
+{
+	/*
+	 * Pairs with the smp_mb__after_atomic() in __pipe_claimed() for the
+	 * store in pipe_unclaim().
+	 */
+	smp_mb();
+	if (likely(!test_bit(PIPE_CLAIM_WAITERS, &pipe->flags)))
+		return;
+	clear_bit(PIPE_CLAIM_WAITERS, &pipe->flags);
+	pipe->wake_pending |= PIPE_WAKE_READERS;
+	if (pipe_readable(pipe))
+		pipe->wake_pending |= PIPE_WAKE_SIGIO;
+}
+
+/* End the claim on @pipe, which is locked, once what was used is removed. */
+void pipe_unclaim(struct pipe_inode_info *pipe)
+{
+	if (pipe_is_private(pipe))
+		return;
+
+	WRITE_ONCE(pipe->claimed, 0);
+	pipe_tail_freed(pipe);
+}
+
+/*
+ * A claim waiter only wants to be told that a claim is over. A wakeup for data
+ * or for space has a poll key and isn't for it.
+ */
+static int pipe_claim_wake_function(struct wait_queue_entry *wait,
+				    unsigned int mode, int sync, void *key)
+{
+	return key ? 0 : default_wake_function(wait, mode, sync, key);
+}
+
+/*
+ * Queue @wait on pipe->rd_wait before we sleep on a claim, with @pipe locked.
+ * We only do that once. It stays there until its task has the tail or gives up.
+ * pipe_wake_claim_waiter() serves the first one.
+ */
+static void pipe_add_claim_waiter(struct pipe_inode_info *pipe,
+				  struct wait_queue_entry *wait)
+{
+	if (!list_empty(&wait->entry))
+		return;
+	wait->flags = WQ_FLAG_CUSTOM;
+	spin_lock_irq(&pipe->rd_wait.lock);
+	__add_wait_queue_entry_tail(&pipe->rd_wait, wait);
+	spin_unlock_irq(&pipe->rd_wait.lock);
+}
+
+/* Take @wait off pipe->rd_wait. */
+static void pipe_del_claim_waiter(struct pipe_inode_info *pipe,
+				  struct wait_queue_entry *wait)
+{
+	spin_lock_irq(&pipe->rd_wait.lock);
+	list_del_init(&wait->entry);
+	spin_unlock_irq(&pipe->rd_wait.lock);
+}
+
+/* pipe->claimed while the tail is handed off to the first waiter. */
+#define PIPE_CLAIM_HANDOFF	UINT_MAX
+
+/*
+ * A claim has ended and the tail of @pipe, which is locked, is free. Serve the
+ * first waiter. We mark its wait entry with WQ_FLAG_WOKEN. The tail stays free
+ * and the waiter has to come and take it.
+ *
+ * If the entry has the mark already the waiter was woken up before and found
+ * the tail claimed again. In that case we hand the tail off to it. The entry is
+ * marked with WQ_FLAG_DONE as well and taken off the queue, like the page lock
+ * does it in wake_page_function(), and pipe->claimed keeps all other tasks away
+ * until that task has picked the tail up.
+ *
+ * Nothing else marks a wait entry so its marks are stable with @pipe locked.
+ *
+ * Returns the task with a reference, or NULL if nothing is left or no task
+ * waits.
+ */
+static struct task_struct *pipe_wake_claim_waiter(struct pipe_inode_info *pipe)
+{
+	struct task_struct *next = NULL;
+	struct wait_queue_entry *wait;
+	bool handoff = false;
+
+	/* Lockless: a watch queue adds to its pipe without the pipe lock. */
+	if (pipe_is_empty_lockless(pipe))
+		return NULL;
+
+	spin_lock_irq(&pipe->rd_wait.lock);
+	list_for_each_entry(wait, &pipe->rd_wait.head, entry) {
+		unsigned int flags = wait->flags | WQ_FLAG_WOKEN;
+
+		/* Only a claim waiter has it, see pipe_add_claim_waiter(). */
+		if (!(wait->flags & WQ_FLAG_CUSTOM))
+			continue;
+		next = get_task_struct(wait->private);
+		handoff = wait->flags & WQ_FLAG_WOKEN;
+		if (handoff)
+			flags |= WQ_FLAG_DONE;
+		/* Pairs with the load in pipe_claim_sleep(). */
+		smp_store_release(&wait->flags, flags);
+		if (handoff)
+			list_del_init_careful(&wait->entry);
+		break;
+	}
+	spin_unlock_irq(&pipe->rd_wait.lock);
+
+	if (handoff)
+		WRITE_ONCE(pipe->claimed, PIPE_CLAIM_HANDOFF);
+	return next;
+}
+
+/*
+ * Sleep until the tail of @pipe isn't claimed or was handed off to us. Returns
+ * false if a signal came first.
+ */
+static bool pipe_claim_sleep(struct pipe_inode_info *pipe,
+			     struct wait_queue_entry *wait)
+{
+	bool ret = true;
+
+	for (;;) {
+		set_current_state(TASK_INTERRUPTIBLE);
+		/*
+		 * The tail was handed off to us. Pairs with the store in
+		 * pipe_wake_claim_waiter().
+		 */
+		if (smp_load_acquire(&wait->flags) & WQ_FLAG_DONE)
+			break;
+		if (!pipe_claimed(pipe))
+			break;
+		if (signal_pending(current)) {
+			ret = false;
+			break;
+		}
+		schedule();
+	}
+	__set_current_state(TASK_RUNNING);
+	return ret;
+}
+
+/*
+ * @pipe is locked again after we waited for a claim. If the tail was handed off
+ * to us we pick it up, and if it is free we take it. Either way we leave the
+ * queue. If we were woken up for the tail the next waiter is served when the
+ * pipe is unlocked, like at the end of a claim. If the tail is claimed again we
+ * stay queued unless we @give_up. The end of that claim serves the next waiter
+ * then.
+ */
+static void pipe_finish_claim_wait(struct pipe_inode_info *pipe,
+				   struct wait_queue_entry *wait, bool give_up)
+{
+	/*
+	 * The tail was handed off and pipe_wake_claim_waiter() took the entry
+	 * off the queue.
+	 */
+	if (wait->flags & WQ_FLAG_DONE) {
+		pipe_unclaim(pipe);
+		return;
+	}
+	if (list_empty(&wait->entry) || (pipe->claimed && !give_up))
+		return;
+	pipe_del_claim_waiter(pipe, wait);
+	if (!pipe->claimed && (wait->flags & WQ_FLAG_WOKEN))
+		pipe_tail_freed(pipe);
+}
+
+/*
+ * A signal ended the wait so leave the queue. If we were woken up for the tail
+ * or got it handed off we take the pipe lock so that the next waiter is served.
+ */
+static void pipe_abort_claim_wait(struct pipe_inode_info *pipe,
+				  struct wait_queue_entry *wait)
+{
+	bool woken;
+
+	/* pipe_wake_claim_waiter() marks the entry under that lock as well. */
+	spin_lock_irq(&pipe->rd_wait.lock);
+	woken = wait->flags & WQ_FLAG_WOKEN;
+	if (!woken)
+		list_del_init(&wait->entry);
+	spin_unlock_irq(&pipe->rd_wait.lock);
+	if (likely(!woken))
+		return;
+
+	pipe_lock(pipe);
+	pipe_finish_claim_wait(pipe, wait, true);
+	pipe_unlock(pipe);
+}
+
+/**
+ * pipe_wait_unclaimed - wait until the tail of a pipe isn't claimed
+ * @pipe: the pipe, locked
+ * @nonblock: fail with -EAGAIN instead of waiting
+ *
+ * For a consumer that hasn't taken anything yet. Tasks that sleep here are
+ * woken up in the order in which they came, and a task that loses the tail to
+ * another claim after that gets it handed off. Returns without the pipe lock if
+ * it fails.
+ */
+int pipe_wait_unclaimed(struct pipe_inode_info *pipe, bool nonblock)
+{
+	DEFINE_WAIT_FUNC(wait, pipe_claim_wake_function);
+
+	while (pipe_claimed(pipe)) {
+		if (nonblock) {
+			pipe_unlock(pipe);
+			return -EAGAIN;
+		}
+		pipe_add_claim_waiter(pipe, &wait);
+		pipe_unlock(pipe);
+		if (!pipe_claim_sleep(pipe, &wait)) {
+			pipe_abort_claim_wait(pipe, &wait);
+			return -ERESTARTNOINTR;
+		}
+		pipe_lock(pipe);
+		pipe_finish_claim_wait(pipe, &wait, false);
+	}
+	return 0;
+}
+EXPORT_SYMBOL_GPL(pipe_wait_unclaimed);
+
+/*
+ * pipe_wait_unclaimed() for tee() and splice() between two pipes, both
+ * locked. Returns without either lock if it fails.
+ */
+int pipe_double_wait_unclaimed(struct pipe_inode_info *ipipe,
+			       struct pipe_inode_info *opipe)
+{
+	DEFINE_WAIT_FUNC(wait, pipe_claim_wake_function);
+
+	while (pipe_claimed(ipipe)) {
+		pipe_add_claim_waiter(ipipe, &wait);
+		pipe_double_unlock(ipipe, opipe);
+		if (!pipe_claim_sleep(ipipe, &wait)) {
+			pipe_abort_claim_wait(ipipe, &wait);
+			return -ERESTARTNOINTR;
+		}
+		pipe_double_lock(ipipe, opipe);
+		pipe_finish_claim_wait(ipipe, &wait, false);
+	}
+	return 0;
+}
+
 static inline unsigned int pipe_update_tail(struct pipe_inode_info *pipe,
 					    struct pipe_buffer *buf,
 					    unsigned int tail)
@@ -514,7 +808,7 @@ anon_pipe_read(struct kiocb *iocb, struct iov_iter *to)
 		}
 #endif
 
-		if (!pipe_empty(head, tail)) {
+		if (!pipe_empty(head, tail) && !pipe_claimed(pipe)) {
 			struct pipe_buffer *buf = pipe_buf(pipe, tail);
 			size_t chars = buf->len;
 			size_t written;
@@ -566,7 +860,7 @@ anon_pipe_read(struct kiocb *iocb, struct iov_iter *to)
 				continue;
 		}
 
-		if (!pipe->writers)
+		if (!pipe->claimed && !pipe->writers)
 			break;
 		if (ret)
 			break;
@@ -575,6 +869,17 @@ anon_pipe_read(struct kiocb *iocb, struct iov_iter *to)
 			ret = -EAGAIN;
 			break;
 		}
+		/*
+		 * Wait for the claim on the tail to end. A signal restarts the
+		 * read.
+		 */
+		if (pipe->claimed) {
+			ret = pipe_wait_unclaimed(pipe, false);
+			if (ret)
+				return ret;
+			wake_next_reader = true;
+			continue;
+		}
 		__pipe_unlock(pipe);
 		/*
 		 * We only get here if we didn't actually read anything.
@@ -928,7 +1233,8 @@ pipe_poll(struct file *filp, poll_table *wait)
 	idx.head_tail = READ_ONCE(pipe->head_tail);
 
 	mask = 0;
-	if (filp->f_mode & FMODE_READ) {
+	/* A claimed tail is neither data nor EOF yet. We're on rd_wait now. */
+	if ((filp->f_mode & FMODE_READ) && !pipe_claimed(pipe)) {
 		if (!pipe_empty(idx.head, idx.tail))
 			mask |= EPOLLIN | EPOLLRDNORM;
 		if (!READ_ONCE(pipe->writers) &&
@@ -1337,6 +1643,12 @@ SYSCALL_DEFINE1(pipe, int __user *, fildes)
  */
 void pipe_wait_readable(struct pipe_inode_info *pipe)
 {
+	/* A task that sleeps for a claimed tail is queued. */
+	if (pipe_claimed(pipe)) {
+		if (pipe_wait_unclaimed(pipe, false))
+			pipe_lock(pipe);
+		return;
+	}
 	pipe_unlock(pipe);
 	wait_event_interruptible(pipe->rd_wait, pipe_readable(pipe));
 	pipe_lock(pipe);
@@ -1692,14 +2004,15 @@ struct pipe_inode_info *get_pipe_info(struct file *file, bool for_splice)
 }
 
 /*
- * Wait for reservations if they are all that keeps the ring from shrinking to
- * @arg bytes. Returns an error without the pipe lock if the wait fails.
+ * Wait for claims and reservations if they are all that keeps the ring from
+ * shrinking to @arg bytes. Returns an error without the pipe lock if the wait
+ * fails.
  */
 static int pipe_shrink_wait(struct pipe_inode_info *pipe, unsigned int arg,
 			    bool nonblock)
 {
 	unsigned int nr_slots = round_pipe_size(arg) >> PAGE_SHIFT;
-	unsigned int usage;
+	unsigned int usage, claimed;
 	int ret;
 
 	if (!nr_slots || pipe_has_watch_queue(pipe))
@@ -1713,13 +2026,21 @@ static int pipe_shrink_wait(struct pipe_inode_info *pipe, unsigned int arg,
 
 	for (;;) {
 		usage = pipe_buf_usage(pipe);
+		/*
+		 * A tail that is handed off to a waiter has no claimed buffers.
+		 */
+		claimed = pipe->claimed == PIPE_CLAIM_HANDOFF ? 0 : pipe->claimed;
 		/*
 		 * There is nothing to wait for if the ring is big enough as it
 		 * is or still too small without the claimed buffers.
 		 */
-		if (nr_slots >= usage + pipe->reserved || nr_slots < usage)
+		if (nr_slots >= usage + pipe->reserved ||
+		    nr_slots < usage - claimed)
 			return 0;
-		ret = pipe_wait_unreserved(pipe);
+		if (pipe->claimed)
+			ret = pipe_wait_unclaimed(pipe, false);
+		else
+			ret = pipe_wait_unreserved(pipe);
 		if (ret)
 			return ret;
 	}
diff --git a/fs/pipe.h b/fs/pipe.h
index bede63ee631c..d04068436bc1 100644
--- a/fs/pipe.h
+++ b/fs/pipe.h
@@ -22,6 +22,13 @@ unsigned int pipe_reserve(struct pipe_inode_info *pipe, unsigned int nr);
 void pipe_unreserve(struct pipe_inode_info *pipe, unsigned int nr);
 void pipe_end_reserve(struct pipe_inode_info *pipe);
 void pipe_set_nospace(struct pipe_inode_info *pipe);
+bool __pipe_claimed(struct pipe_inode_info *pipe);
+
+/* Is the tail of @pipe claimed? If so, leave a mark for pipe_unclaim(). */
+static inline bool pipe_claimed(struct pipe_inode_info *pipe)
+{
+	return unlikely(READ_ONCE(pipe->claimed)) && __pipe_claimed(pipe);
+}
 
 /*
  * Does @pipe have data that can be taken out? Without the pipe lock that's only
@@ -29,9 +36,14 @@ void pipe_set_nospace(struct pipe_inode_info *pipe);
  */
 static inline bool pipe_has_data(struct pipe_inode_info *pipe)
 {
-	return !pipe_is_empty_lockless(pipe);
+	return !pipe_is_empty_lockless(pipe) && !pipe_claimed(pipe);
 }
 
+void pipe_claim(struct pipe_inode_info *pipe, unsigned int nr);
+void pipe_unclaim(struct pipe_inode_info *pipe);
+int __must_check pipe_double_wait_unclaimed(struct pipe_inode_info *ipipe,
+					    struct pipe_inode_info *opipe);
+
 /* The maximum number of slots that a reservation takes. */
 #define PIPE_HOLD_BUFS		256
 
diff --git a/fs/splice.c b/fs/splice.c
index f147b49c7cf9..50dda274b538 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -1886,10 +1886,10 @@ static int ipipe_prep(struct pipe_inode_info *pipe, unsigned int flags)
 }
 
 /*
- * Wait for data in @ipipe and for space in @opipe if we can and lock both
- * pipes. If we found space with the lock of @opipe held we count as sleeping
- * for it until both pipes are locked. Returns 0 with both pipes locked or an
- * appropriate error with neither.
+ * Wait for data in @ipipe and for space in @opipe if we can, lock both pipes
+ * and wait for a claim on @ipipe to go away. If we found space with the lock of
+ * @opipe held we count as sleeping for it until both pipes are locked. Returns
+ * 0 with both pipes locked or an appropriate error with neither.
  */
 static int splice_lock_pipes(struct pipe_inode_info *ipipe,
 			     struct pipe_inode_info *opipe, unsigned int flags)
@@ -1927,7 +1927,9 @@ static int splice_lock_pipes(struct pipe_inode_info *ipipe,
 	pipe_double_lock(ipipe, opipe);
 	if (counted)
 		opipe->space_waiters--;
-	return 0;
+	if (flags & SPLICE_F_NONBLOCK)
+		return 0;
+	return pipe_double_wait_unclaimed(ipipe, opipe);
 }
 
 /*
@@ -1984,9 +1986,9 @@ static int splice_pipe_to_pipe(struct pipe_inode_info *ipipe,
 
 		/*
 		 * Cannot make any progress, because either the input
-		 * pipe is empty or the output pipe is full.
+		 * pipe is empty or claimed or the output pipe is full.
 		 */
-		if (pipe_empty(i_head, i_tail) ||
+		if (pipe_empty(i_head, i_tail) || pipe_claimed(ipipe) ||
 		    pipe_full(o_head, o_tail, opipe->max_usage)) {
 			/* Already processed some buffers or can't wait, break */
 			if (ret || (flags & SPLICE_F_NONBLOCK)) {
@@ -2093,10 +2095,10 @@ static ssize_t link_pipe(struct pipe_inode_info *ipipe,
 			break;
 
 		/*
-		 * If we have iterated all input buffers or run out of
-		 * output room, break.
+		 * If we have iterated all input buffers, they are claimed or
+		 * we have run out of output room, break.
 		 */
-		if (pipe_empty(i_head, i_tail) ||
+		if (pipe_empty(i_head, i_tail) || pipe_claimed(ipipe) ||
 		    pipe_full(o_head, o_tail, opipe->max_usage)) {
 			if (ret || (flags & SPLICE_F_NONBLOCK)) {
 				ret = splice_pipe_stop(opipe, o_head, o_tail, ret);
diff --git a/include/linux/pipe_fs_i.h b/include/linux/pipe_fs_i.h
index 707538ee78be..f0dcd89d32f8 100644
--- a/include/linux/pipe_fs_i.h
+++ b/include/linux/pipe_fs_i.h
@@ -84,12 +84,14 @@ struct anon_pipe_prealloc {
  * PIPE_RESERVE_WAITERS: a resize waits for a reservation to be given back
  * PIPE_NOSPACE: a task was told that there is no space
  * PIPE_ASYNC_NOSPACE: the same, and the write end wants SIGIO
+ * PIPE_CLAIM_WAITERS: a task was turned away by a claim
  */
 enum pipe_flags {
 	PIPE_PSEUDO_EDGETRIGGER,
 	PIPE_RESERVE_WAITERS,
 	PIPE_NOSPACE,
 	PIPE_ASYNC_NOSPACE,
+	PIPE_CLAIM_WAITERS,
 };
 
 /**
@@ -107,6 +109,7 @@ enum pipe_flags {
  *	@readers: number of current readers of this pipe
  *	@writers: number of current writers of this pipe
  *	@files: number of struct file referring this pipe (protected by ->i_lock)
+ *	@claimed: number of buffers at the tail that a consumer has claimed
  *	@reserved: number of free slots that are reserved
  *	@space_waiters: number of tasks that sleep for space
  *	@wake_pending: wakeups to perform when the pipe is unlocked
@@ -131,6 +134,7 @@ struct pipe_inode_info {
 	unsigned int readers;
 	unsigned int writers;
 	unsigned int files;
+	unsigned int claimed;
 	unsigned int reserved;
 	unsigned int space_waiters;
 	unsigned int r_counter;
@@ -351,6 +355,8 @@ void pipe_unlock(struct pipe_inode_info *);
 void pipe_wait_readable(struct pipe_inode_info *);
 void pipe_wait_writable(struct pipe_inode_info *);
 
+int __must_check pipe_wait_unclaimed(struct pipe_inode_info *pipe, bool nonblock);
+
 struct pipe_inode_info *alloc_pipe_info(void);
 void free_pipe_info(struct pipe_inode_info *);
 

-- 
2.53.0

