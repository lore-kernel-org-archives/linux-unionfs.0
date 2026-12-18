Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621768;
	b=odLtDYAyj1Uz5UBRqLU/eWFC/xgKWmFTJtM9RZ1uy1WynegchHZGzyIsTTE1hvXRkZ6A
	 q5KzC0nwtjtptNxsWPweuoaqgMynovlP4QBV//gmBpnqR6gW2J7yq2uxt6G1s4CA6VPFg
	 oTu/h2oXSHByPHX9xfmNotr3mdYpN50v5HcQBdzHmtPpmxV8Ky3PM4HzN9mSNu74BYqvP
	 dBuJeQQrGz9aIOshStNl80jtOOCsquyREtmB6QfwSzZeALRKMhNsSeBXJTz8c3FGcoob+
	 Az6Kxtrdsd6KTulo4FaRlIEBxQ7jMtvKjop+He60EupAFC5LjX5Jxf9bE6iUSaQeNiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621768;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=y289zekYhjhkQq+M9ydxtz1NDNWtn+o0TiyHB7TplQw=;
	b=AxHd8U6CyzoF7UOjmdPgMSJAky7GHx31VcPKN2aoH6mPsxiljuf/y4BIjE8IX2bwzbIx
	 mF4lSLdIDdu+ybh12Zrcvydq5lmVXDnJVijvjaaLfhdUHOdttM+t4M02/IDGLq9TEt9nw
	 hjJMRjCyDl7cBHWZYW9ykcMwveELbtx2jpWNHMjQ4Q7b3ejEClfc/0QQdk/CIz8fmNMqA
	 ci3ATidJB9pim9B7nC+xii3b+dxPklFflw9p4yalXaxsPzZfxOvQHYT9EpsBsayY9AlOO
	 H2qfcPKq4+iIeFrScNqfClb8jnv6iexqsneMPwpJIZwK8awiWLxzoor0BYCwA1kaV3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hWnNTqui;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BA45606AA90;
	Fri, 18 Dec 2026 19:22:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hWnNTqui
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B29B71F000DB;
	Fri, 18 Dec 2026 19:22:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621768;
	bh=y289zekYhjhkQq+M9ydxtz1NDNWtn+o0TiyHB7TplQw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=hWnNTquiZNXGN1N/pxTyGke3wXN6MPUW1Tc8rn+q18ej+pUp9PItOaXUyXCqtuB1H
	 TFEgMjdqqHknvdALXkTJ4x2yRCV3sCOP4Q6/frwumLSmp0gOks4LtVMh7vR7DfWJf6
	 16T/ABAIYgRqlbkzsGnKoCzz/BiIM5ExTPDQli21Gs8Cs8C2JhlOd96qkbm+xlyaB3
	 HgxrtP2Rdue5rYUNKInWGpZnUOQefX7Z3Z0MrlgewWA+LikCyGFLkRmBwLbBLiVzQb
	 3ZV3/m6vqniXsa9zgx9VGSoEJ86HvrgFwMSZ6VunoJU4aB2R/4wmFf2kslSqv8Jo8j
	 UXYnvsepiMcUA==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:43 +0100
Subject: [PATCH RFC 45/83] pipe: don't take page faults with the pipe
 locked when reading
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-45-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=17258; i=brauner@kernel.org;
 h=from:subject:message-id; bh=TsuqCYH7TDgknVELcyZViNk2sDePRnQhu/OLkuNEoHE=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYbm9t+aesJMeA6sW1MXF1qKH82xBFOR9V4B4
 vhr7XwJzCWJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWG5gAKCRCOsFbVPuyx
 LYX7EADQOnlaBduq7EAA6ELGf4TsVPeUW2hbCssZ1WmW+smq5LJNqH/uqJNX2nIwT9YWvNeDBmn
 4+hIepdBly8SVJ8Z2pZsGmTo9HFvmEv+vjt8xSv7zgfHw7pnRd8aAGgw0Bd2r7z7JSADeyyOBDK
 l8aOcF7KrlSI/N5PRFc0kkRW9JUDYX8ozrAJ8qYjJEZe5HlGgwN75eRudNm0iCFf5ENjYOGxcnf
 q7I4FcGWENF2LyBLkicgg30BVUyc1CCoznoM+B/ZevzHHzhrkU8cntp0ey/++GgauRRKqis0S0D
 0imCxBA3h9NB/S/brB+JYXRCJaSBNo7KNPLdLqcxSsKDaMfizAUL8/X+tEG5MJXiOgbzfA9BzAR
 w6BIjII0F40nj8f+UWyd7wL/3oPGQ0vOC7xAbJxycAi2/Lcm5N5g6C3FI6Qo7L7gWJ2Hj4qZXv/
 9o/qpzuf+yGt/5cwctQoiH5/CyiZmSFxJtI31GUPRX8vwwojB+veOtXjbRie+JqfzxeAhTbE6LO
 XEHCdXpv89Wn3yasE3DprmXJA048PMrsyLkq6iOZdu36FmEPoqoHgjV1FSLBp3ADeSdWGPSmSRn
 Vn/GrblaQYMOtCCJPWuKtiVBu2Vva80cAyIIoSPjrK++2GGo6u1bl6GTGp8iox8qUcRUKhd93FW
 N90qKcpUEJfJiFw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

A read from a pipe copies to user memory with the pipe locked. If that
memory has to be faulted in then the pipe stays locked for as long as
the fault takes. With a mapping of a FUSE file as the buffer that is as
long as the server likes and no one else gets to use the pipe until
then. It doesn't take a splice() for that. A writer behind such a read:

  anon_pipe_prefill_and_lock+0x187/0x420
  anon_pipe_write+0x158/0x18f0
  vfs_write+0xa68/0xf90
  ksys_write+0x1b0/0x250

  request_wait_answer+0x3ca/0x790
  fuse_chan_send+0x46c/0x790
  fuse_do_readfolio+0x3f0/0x750
  fuse_iomap_read_folio_range_async+0x64e/0x890
  iomap_read_folio_iter+0x6a0/0xc30
  iomap_read_folio+0x288/0x570
  fuse_read_folio+0x16b/0x200
  filemap_read_folio+0x48/0x160
  filemap_fault+0x33c/0x2270
  __do_fault+0xea/0x2e0
  do_fault+0x1ed/0x1420
  __handle_mm_fault+0x6bf/0x17a0
  handle_mm_fault+0x197/0x520
  do_user_addr_fault+0x22b/0xaa0
  exc_page_fault+0x7e/0xf0
  asm_exc_page_fault+0x26/0x30
  _copy_to_iter+0x1f5/0x1550
  copy_page_to_iter+0x119/0x260
  anon_pipe_read+0x3f9/0x1040
  vfs_read+0x7e5/0xb20
  ksys_read+0x1b0/0x250

Copy with page faults disabled. As long as the memory is there that's
all and nothing changes for such a read. copy_page_to_iter_nofault()
would check every buffer for hardened usercopy which a read from a pipe
never did so we keep copy_page_to_iter() and disable page faults around
it. pipe_buf_copy_nofault() does that for a buffer and
pipe_copy_to_iter_nofault() for the loss notification of a watch queue.

If the copy comes up short the memory needs a page fault. Then we do
what a splice() out of the pipe does. Claim the buffers that the read is
going to take, drop the pipe lock, copy them with page faults enabled,
take the pipe lock again and remove what was copied in one go. The
claimed buffers can't go anywhere in the meantime and writers and
openers of the pipe don't have to wait for the fault anymore. Other
readers wait like they do today. If there were any they are woken once
the buffers are out of the pipe.

We copy the buffers from a snapshot of them on the stack. Someone may
resize the pipe while the read copies and then the buffers are in a new
ring. Nothing points into the ring during the copy for that reason and
the buffers are looked up again afterwards. They are still the first
ones from the tail. A writer may have added to the data in the last
buffer of the pipe. What was there when the buffer was claimed is copied
and removed and the rest stays.

A batch is what the rest of the read can take, up to PIPE_DEF_BUFFERS
buffers. That's what a pipe of the default size holds, it is as many
buffers as splice_to_socket() claims for one send and the snapshot of
that many fits on the stack. A bigger read takes one batch after the
other. We still copy packets and the notifications of a watch queue one
buffer at a time as read() has its own rules for those.

Memory that needed a page fault once will likely need more. So the rest
of that read doesn't try with page faults disabled again. Otherwise a
read into memory that was never touched would take every fault twice.

Note that a page that a read() touches for the first time now takes two
page faults. The copy with the pipe lock held runs with page faults
disabled and only the copy without the pipe lock takes the fault for
real. That's up to 1 us per call and a read() of 4 KiB into memory
that was never touched takes 18% longer on x86-64 and 12% longer on
arm64.

What is done with a buffer once it is copied is the same for a batch and
for the copy with the pipe locked. Both call anon_pipe_consume() which
is marked __always_inline now. gcc keeps it out of line otherwise and
then we end up with a function call with the pipe locked for every
buffer that is read. Writing 64 KiB or 1 MiB and reading it back takes
1-2% longer without it.

If the memory really isn't there the copy ends where it ends today. The
buffers that were copied completely are removed and counted. The one
that wasn't stays in the pipe as a whole with everything behind it and
the read only fails with -EFAULT if it has nothing to return. A fatal
signal that ends a page fault early is handled the same way.

Writers can add to the pipe while the read copies but that isn't for
this read. It returns what was in the pipe when it ran into the page
fault and not more, like a read that keeps the pipe locked. It remembers
the head at that point and ends there.

This is the same for a watch queue. Notifications are posted without
the pipe lock so a read() that keeps the pipe locked can return what is
posted while it copies. A read() that ran into a page fault doesn't. A
task that reads a watch queue has to read again for more anyway.

A reader that doesn't block gets -EAGAIN while buffers are claimed
although the pipe has data. On a pipe with more than one reader a
read that fails with -EAGAIN doesn't mean that the pipe is empty
anymore. poll() reports the data once the other reader is done.

The buffers of a batch stay in the pipe until all of them are copied so
a read makes space once per batch. A writer that sleeps for space, in
write() or in poll(), has to be told about it before the pipe lock is
dropped for the next batch. The read may be done much later if a page
fault takes a while. The write side is going to have the same problem
the other way around.

So the rule for both is that we never drop the pipe lock before we did
the wakeups that are due. If the pipe was only full because the rest of
it is reserved a batch checks with pipe_read_made_space() whether anyone
has to be told about the space, like a read that keeps the pipe locked.

We could fault the memory in with fault_in_iov_iter_writeable() and copy
again with the pipe locked. But that isn't what a page fault does. For
example, it doesn't grow the stack (cf. gup_vma_lookup()) so a read into
a part of the stack that wasn't used before would fail with -EFAULT. And
a buffer that is only partially there needs care not to loop forever.
Doing the exact same copy as we do today avoids all of that. What a read
returns for memory that is bad doesn't change.

The notification about lost events that a watch queue puts before the
data is copied the same way. Nothing is claimed for it so another reader
may get to report the loss first. Then our copy is reverted. The
wakeups that the read has to do are done before that copy as well.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c | 192 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++------
 fs/pipe.h |  41 ++++++++++++++
 2 files changed, 217 insertions(+), 16 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index ebbcd47f7ac5..171f22201127 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -725,15 +725,102 @@ int pipe_double_wait_unclaimed(struct pipe_inode_info *ipipe,
 	return 0;
 }
 
+void pipe_wake_writers(struct pipe_inode_info *pipe)
+{
+	wake_up_interruptible_sync_poll(&pipe->wr_wait, EPOLLOUT | EPOLLWRNORM);
+	kill_fasync(&pipe->fasync_writers, SIGIO, POLL_OUT);
+}
+
 struct pipe_read_state {
 	struct pipe_inode_info *pipe;
 	struct iov_iter *to;
 	size_t total_len;	/* how much more it may read */
 	ssize_t ret;		/* what it has read, or an error */
+	unsigned int end;	/* where it ends once it dropped the lock */
+	bool unlocked;		/* it dropped the pipe lock */
 	bool wake_writer;	/* it made space */
 	bool wake_next_reader;	/* it was woken up exclusively */
 };
 
+/* Drop the pipe lock during a read and do the wakeups that are due. */
+static void pipe_read_unlock(struct pipe_read_state *rd)
+{
+	struct pipe_inode_info *pipe = rd->pipe;
+	/* We don't use pipe_has_data() as that would mark our own claim. */
+	bool pass_on = rd->wake_next_reader && !pipe->claimed &&
+		       !pipe_is_empty(pipe);
+
+	__pipe_unlock(pipe);
+	if (rd->wake_writer) {
+		rd->wake_writer = false;
+		pipe_wake_writers(pipe);
+	}
+	if (pass_on) {
+		rd->wake_next_reader = false;
+		wake_up_interruptible_sync_poll(&pipe->rd_wait, EPOLLIN | EPOLLRDNORM);
+	}
+}
+
+/*
+ * The read is about to drop the pipe lock. From the first time on it only takes
+ * what the pipe holds at that point, like it would with the lock held, so it
+ * ends at that head. As long as it has read nothing it ends where the pipe ends
+ * now.
+ */
+static void pipe_read_set_end(struct pipe_read_state *rd)
+{
+	if (rd->unlocked && rd->ret)
+		return;
+	/* Read ->head with a barrier vs post_one_notification() */
+	rd->end = smp_load_acquire(&rd->pipe->head);
+	rd->unlocked = true;
+}
+
+/*
+ * Claim the confirmed buffer at the tail of @pipe, which is locked, and those
+ * behind it that @total reaches, up to @head. Copy them to @bufs, the last one
+ * cut to what @total takes of it, and return how many.
+ */
+unsigned int pipe_claim_tail(struct pipe_inode_info *pipe, size_t total,
+			     unsigned int head, struct pipe_buffer *bufs)
+{
+	unsigned int tail = pipe->tail;
+	struct pipe_buffer *buf = pipe_buf(pipe, tail);
+	bool single = pipe_has_watch_queue(pipe) ||
+		      (buf->flags & PIPE_BUF_FLAG_PACKET);
+	unsigned int n = 0;
+
+	for (;;) {
+		bufs[n] = *buf;
+		bufs[n].len = min_t(size_t, buf->len, total);
+		total -= bufs[n++].len;
+
+		if (single || !total || n == PIPE_DEF_BUFFERS ||
+		    pipe_empty(head, tail + n))
+			break;
+		buf = pipe_buf(pipe, tail + n);
+		if (!buf->len || (buf->flags & PIPE_BUF_FLAG_PACKET) ||
+		    pipe_buf_confirm(pipe, buf))
+			break;
+	}
+	pipe_claim(pipe, n);
+	return n;
+}
+
+/* Returns how many of the @nr buffers in @bufs were copied to @to in full. */
+unsigned int pipe_copy_claimed(const struct pipe_buffer *bufs, unsigned int nr,
+			       struct iov_iter *to)
+{
+	unsigned int i;
+
+	for (i = 0; i < nr; i++) {
+		if (copy_page_to_iter(bufs[i].page, bufs[i].offset,
+				      bufs[i].len, to) < bufs[i].len)
+			break;
+	}
+	return i;
+}
+
 static inline unsigned int pipe_update_tail(struct pipe_inode_info *pipe,
 					    struct pipe_buffer *buf,
 					    unsigned int tail)
@@ -764,7 +851,7 @@ static inline unsigned int pipe_update_tail(struct pipe_inode_info *pipe,
 	return tail;
 }
 
-static unsigned int
+static __always_inline unsigned int
 anon_pipe_consume(struct pipe_read_state *rd, struct pipe_buffer *buf,
 		  unsigned int head, unsigned int tail, size_t chars)
 {
@@ -789,14 +876,52 @@ anon_pipe_consume(struct pipe_read_state *rd, struct pipe_buffer *buf,
 	return tail;
 }
 
+/* Copy a batch to memory that needs page faults, without the pipe lock. */
+static noinline int anon_pipe_read_unlocked(struct pipe_read_state *rd)
+{
+	struct pipe_buffer bufs[PIPE_DEF_BUFFERS] __uninitialized;
+	struct pipe_inode_info *pipe = rd->pipe;
+	unsigned int head, tail, copied, nr, i;
+
+	pipe_read_set_end(rd);
+	head = pipe_end(pipe, rd->end);
+	if (pipe_empty(head, pipe->tail)) {
+		/* It has all that the pipe held. */
+		rd->total_len = 0;
+		return 0;
+	}
+	nr = pipe_claim_tail(pipe, rd->total_len, head, bufs);
+	pipe_read_unlock(rd);
+	copied = pipe_copy_claimed(bufs, nr, rd->to);
+	__pipe_lock(pipe);
+
+	/* Writers may have added to what may be a new ring. */
+	head = smp_load_acquire(&pipe->head);
+	tail = pipe->tail;
+	for (i = 0; i < copied; i++) {
+		unsigned int old_tail = tail;
+
+		tail = anon_pipe_consume(rd, pipe_buf(pipe, tail), head, tail,
+					 bufs[i].len);
+		/* Only the last buffer of a batch can have data left. */
+		if (tail == old_tail && WARN_ON_ONCE(i + 1 < copied))
+			break;
+	}
+	pipe_unclaim(pipe);
+	return copied < nr ? -EFAULT : 0;
+}
+
 #ifdef CONFIG_WATCH_QUEUE
 /*
- * A watch queue has lost notifications so tell the reader first. Returns false
- * if the read is over.
+ * A watch queue has lost notifications so tell the reader first. If its memory
+ * needs a page fault this copies without the pipe lock. Returns false if the
+ * read is over.
  */
 static noinline bool __anon_pipe_read_loss(struct pipe_read_state *rd)
 {
+	struct pipe_inode_info *pipe = rd->pipe;
 	struct watch_notification n;
+	size_t copied;
 
 	if (rd->total_len < 8) {
 		if (rd->ret == 0)
@@ -807,14 +932,26 @@ static noinline bool __anon_pipe_read_loss(struct pipe_read_state *rd)
 	n.type = WATCH_TYPE_META;
 	n.subtype = WATCH_META_LOSS_NOTIFICATION;
 	n.info = watch_sizeof(n);
-	if (copy_to_iter(&n, sizeof(n), rd->to) != sizeof(n)) {
-		if (rd->ret == 0)
-			rd->ret = -EFAULT;
-		return false;
+	copied = pipe_copy_to_iter_nofault(&n, sizeof(n), rd->to);
+	if (unlikely(copied != sizeof(n))) {
+		iov_iter_revert(rd->to, copied);
+		pipe_read_unlock(rd);
+		copied = copy_to_iter(&n, sizeof(n), rd->to);
+		__pipe_lock(pipe);
+		if (copied != sizeof(n)) {
+			if (rd->ret == 0)
+				rd->ret = -EFAULT;
+			return false;
+		}
+		/* Another reader may have reported the loss in the meantime. */
+		if (!pipe->note_loss) {
+			iov_iter_revert(rd->to, sizeof(n));
+			return true;
+		}
 	}
 	rd->ret += sizeof(n);
 	rd->total_len -= sizeof(n);
-	rd->pipe->note_loss = false;
+	pipe->note_loss = false;
 	return true;
 }
 
@@ -857,17 +994,19 @@ anon_pipe_read(struct kiocb *iocb, struct iov_iter *to)
 	 * data for us.
 	 */
 	for (;;) {
-		/* Read ->head with a barrier vs post_one_notification() */
-		unsigned int head = smp_load_acquire(&pipe->head);
-		unsigned int tail = pipe->tail;
+		unsigned int head, tail;
 
+		/* This may drop the pipe lock so look at the pipe after it. */
 		if (!anon_pipe_read_loss(&rd))
 			break;
+		/* Read ->head with a barrier vs post_one_notification() */
+		head = smp_load_acquire(&pipe->head);
+		tail = pipe->tail;
 
 		if (!pipe_empty(head, tail) && !pipe_claimed(pipe)) {
 			struct pipe_buffer *buf = pipe_buf(pipe, tail);
 			size_t chars = buf->len;
-			size_t written;
+			size_t written = 0;
 			int error;
 
 			if (chars > rd.total_len) {
@@ -886,11 +1025,32 @@ anon_pipe_read(struct kiocb *iocb, struct iov_iter *to)
 				break;
 			}
 
-			written = copy_page_to_iter(buf->page, buf->offset, chars, to);
+			/*
+			 * We don't take page faults with the pipe locked.
+			 * Memory that needed one once likely needs more so we
+			 * don't even try then.
+			 */
+			if (likely(!rd.unlocked))
+				written = pipe_buf_copy_nofault(buf, chars, to);
 			if (unlikely(written < chars)) {
-				if (!rd.ret)
-					rd.ret = -EFAULT;
-				break;
+				/*
+				 * Copy this buffer and more without the pipe
+				 * lock.
+				 */
+				iov_iter_revert(to, written);
+				error = anon_pipe_read_unlocked(&rd);
+				if (error) {
+					if (!rd.ret)
+						rd.ret = error;
+					break;
+				}
+				/* More to do? The pipe may look different now. */
+				if (!rd.total_len)
+					break;
+				/* Read ->head with a barrier vs post_one_notification() */
+				if (pipe_empty(smp_load_acquire(&pipe->head), pipe->tail))
+					break;
+				continue;
 			}
 			tail = anon_pipe_consume(&rd, buf, head, tail, chars);
 			if (!rd.total_len)
diff --git a/fs/pipe.h b/fs/pipe.h
index 007fe521b988..67e3f6914c4c 100644
--- a/fs/pipe.h
+++ b/fs/pipe.h
@@ -3,6 +3,8 @@
 #define _FS_PIPE_H
 
 #include <linux/pipe_fs_i.h>
+#include <linux/uaccess.h>
+#include <linux/uio.h>
 
 /*
  * The pipe that a task splices through on its own, see splice_private_pipe().
@@ -59,10 +61,49 @@ static inline unsigned int pipe_end(const struct pipe_inode_info *pipe,
 	return end;
 }
 
+/*
+ * Copy @len bytes of @buf to @to without taking a page fault, for a copy with
+ * the pipe locked. Returns how many were copied.
+ *
+ * copy_page_to_iter_nofault() would check every buffer for hardened usercopy,
+ * this never did.
+ */
+static __always_inline size_t
+pipe_buf_copy_nofault(const struct pipe_buffer *buf, size_t len,
+		      struct iov_iter *to)
+{
+	size_t copied;
+
+	pagefault_disable();
+	copied = copy_page_to_iter(buf->page, buf->offset, len, to);
+	pagefault_enable();
+	return copied;
+}
+
+/*
+ * Copy @len bytes at @from to @to without taking a page fault, for a copy with
+ * the pipe locked. Returns how many were copied.
+ */
+static __always_inline size_t
+pipe_copy_to_iter_nofault(const void *from, size_t len, struct iov_iter *to)
+{
+	size_t copied;
+
+	pagefault_disable();
+	copied = copy_to_iter(from, len, to);
+	pagefault_enable();
+	return copied;
+}
+
 void pipe_claim(struct pipe_inode_info *pipe, unsigned int nr);
 void pipe_unclaim(struct pipe_inode_info *pipe);
 int __must_check pipe_double_wait_unclaimed(struct pipe_inode_info *ipipe,
 					    struct pipe_inode_info *opipe);
+unsigned int pipe_claim_tail(struct pipe_inode_info *pipe, size_t total,
+			     unsigned int head, struct pipe_buffer *bufs);
+unsigned int pipe_copy_claimed(const struct pipe_buffer *bufs, unsigned int nr,
+			       struct iov_iter *to);
+void pipe_wake_writers(struct pipe_inode_info *pipe);
 
 /* The maximum number of slots that a reservation takes. */
 #define PIPE_HOLD_BUFS		256

-- 
2.53.0

