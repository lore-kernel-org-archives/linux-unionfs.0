Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621796;
	b=xDXinAzigEKDpmIK1f5oe7vF1VqLkGwlHz4ND28F87IZwRoxJQfCwglN9pL78njuqCmK
	 6sE+9WC2UVARKkKuhuj4cOP4U66QIiJDKZafD0YYzrGuhM3VDeK5cCnF5iuo56WLC8vMT
	 7hfQeoGkKpqinpkL9dT0DRuqY0LIfcfkrPGKLOQN1ohMtWgLAvbKaZZyUSdF0QfRSGSoo
	 iWGLQtDcMHQoDis7i4pylIYQegX9bGWIjEnoe4Jc6lkJHrsjJTevViHv2dbfuz25tT8Fl
	 tuZic4eo6AfSeoBS1u9nhfjb5wOzEY0wkJWzp/Lxfy02r84fGCGd+lkW2C7JF5SHeew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621796;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=j5FO5w/crFuYzrcH9f+0aqn/0hrNQBiLQpQwrRUUJQw=;
	b=RBDOhwvUUIVoO8P2f7rN8dGXAzRl1DyIR2Jp106rIIz//CBU3Hi919YMTL8Z2kGGpQOY
	 RU8XVhR6E5qhD4YPT8iXsEb00SOEqM4FpVWPC9UsV50tg9YNmCw5oaKE5YhY4bn28olWL
	 iY3XzYMZErfNp2vPsroDZX3IhpkcXtKvpcJmvePo+X2W+SXwPX2S8XL+en+u+3lAyUfrd
	 qzmyZKfFLg6Cv+lUWti0Qt49vZXQy5cjm7Q0ZAbif5m5pf0EcUwvidIY8KyUUiezVzYPr
	 3evqf7Gi86UmSj9ZZWdulLMQJEdvLdWhw+qFw5BD1JfoZFZw3YfCgDG5w0A5lafnUPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RgDzIPuu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A60F9606A6B3;
	Fri, 18 Dec 2026 19:23:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RgDzIPuu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30F001F000D9;
	Fri, 18 Dec 2026 19:23:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621796;
	bh=j5FO5w/crFuYzrcH9f+0aqn/0hrNQBiLQpQwrRUUJQw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=RgDzIPuuMMau1mqNgphXSmCIlkn3vPaqU0h9GDeeNUpU+bp3zQO4nbMXOV6bjYoZ4
	 IsALZFdW5oBcK+dFRTOQrTzkVaeKXGQCwIv+Suq1M+C5mN8SbIjhhm4dMetBdlPPrD
	 1NePns1DOkArqaOMUwxlTrbYmTmn1ueFDNzLGJxnO7WFV7uc/ZtK5vj6a8jZOJpISw
	 pedkFTCmS7ToYXhbEfBpFBCvL1VBL75sHu/wXddDFHtrDjfzp0uMoWQvtG5zBKOg1E
	 rZFHG64Xpz9E6ztlXDcC5/+AkTABiZL6nrkkLgbS5KoHCWARE0/EozKCQHL5yGDVA/
	 6yrU+iwSXi07Q==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:49 +0100
Subject: [PATCH RFC 51/83] pipe: don't take page faults with the pipe
 locked when writing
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-51-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=21208; i=brauner@kernel.org;
 h=from:subject:message-id; bh=giipLZmSV9OJzaUJaSJ2SeBr1CZfXBhhUW5HiWolcxc=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYbwgzHIPowr9s8FejoYL7CqJm55dW2+1VHSj
 kXWfdz0ujaJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWG8AAKCRCOsFbVPuyx
 LUJ0EACHz2bjlICg9FFjAHd1yxaon0mLKfSoLi5jW1qVEKjFJ8isZ84FkSq5d4xyZRAp3jKRR2E
 MVZw/c7AJqHOPyxiV2PFUEI+0oDk42lyNJUqLzm+C9/HCts5XOD+1LqxYe7biWxX5NPD5vnZDCO
 P1ESntZwzsiP+VGSdfmYkLbmAAj0S+nvWMnbin9ynF9uh4ZBnzDqFoRRTy0oW/XkbwZvF2Y4xf+
 nj2xB82Bl4uZiC6AaU3DVPiedoFLRRr8iVzFU9lDuWSGlTD1DavrUBbdWg/ci4styAiG6ny+Fay
 1zD6MOtuXR/r5w1ThtUO8GIrcnC1cgNksnmgmOmpqQRR6dvQWO0VoLz4WOS6Py3yF3y0LFkayPk
 g+YX5JVdrrY2NzCAPBcjtslh86huLuRGj++S/RvI74jd11J675uwPh8o7rxgfoFoF08/9/53WIJ
 xqMHfv7tB6U7Ynz4L0clMB2Uz+lKddgppnAYz2XUmh/wSii5q3gmIBynYH47dI7PM8WkqmK3eRv
 VuFaDmw1siaD71GtoIC74Bbj+TulHh+oilUGKNXL/+qiolWN6MUiVagti/UxwkncyJk4fi9hNWZ
 ZQGXfOdghTQPpFnpQyBUIEpE9a7zixlmmZ3A+qPnJp3SYLMZOierxZZfYwVrCDvYVkDBRz2O9n0
 sMkhnjIhMk6ESCw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

A write to a pipe copies from user memory with the pipe locked and has
the same problem as a read. If the memory has to be faulted in then the
pipe stays locked until that is done. A reader behind a write from a
mapping of a FUSE file:

  anon_pipe_read+0x14d/0x1040
  vfs_read+0x7e5/0xb20
  ksys_read+0x1b0/0x250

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
  do_fault+0x86a/0x1420
  __handle_mm_fault+0x6bf/0x17a0
  handle_mm_fault+0x197/0x520
  do_user_addr_fault+0x22b/0xaa0
  exc_page_fault+0x7e/0xf0
  asm_exc_page_fault+0x26/0x30
  _copy_from_iter+0x2ac/0x15e0
  copy_page_from_iter+0xdc/0x200
  anon_pipe_write+0x623/0x18f0
  vfs_write+0xa68/0xf90
  ksys_write+0x1b0/0x250

Copy with page faults disabled. If that comes up short the memory needs
a page fault and we have to take that without the pipe lock.

A write that fits into the pipe has always gone in as a whole. Readers
never saw a part of it and nothing of another writer ever ended up
inside it. POSIX only promises that for PIPE_BUF bytes but it has held
for any write that there was space for. And any program can hit a page
fault in the buffer that it writes from. All it takes is that its pages
were reclaimed. We need to preserve this.

That means nothing of the write may be in the pipe when the pipe lock is
dropped. What a write copies under one lock hold has to go in completely
or not at all. We set up the new buffers behind the head of the pipe and
no one sees them before the head is stored at the end. The bytes for the
last buffer are copied behind its data and its length is only raised at
the end. If the copy comes up short the pages go back to the pool or are
freed and the iterator is reverted.

Then we do what a splice() into the pipe does. Reserve the space that
the rest of the write needs, drop the pipe lock, copy into new pages
with page faults enabled, take the pipe lock again, give the reservation
back and add all of it in one go. The bytes that go behind the data in
the last buffer still go there if it takes them and into their own
buffer otherwise. Whatever was copied fits.

The bytes for the last buffer are copied into their own page first. A
write that only adds to the last buffer can now fail with -ENOMEM
because of that if its memory needs a fault and no page can be
allocated. A write that needed a new buffer could always fail like that.

The write takes all of the space that it needs and leaves no slot to the
tasks that sleep for space. With the pipe locked throughout it would
have filled that space anyway. As a reservation is up to PIPE_HOLD_BUFS
slots a write that needs more pages than that goes into a bigger pipe in
pieces of that size.

Others may write while the write copies. They get the space that it
didn't reserve and their data comes first. The bytes for the last buffer
only get their own slot if one is left over. If the last buffer doesn't
take them anymore when the pipe is locked again and there is no slot for
them none of the copy goes in and the write goes on like one that
doesn't fit. Nothing is kept across a sleep.

A task whose write doesn't fit into the space that is left puts in what
fits and sleeps for more. The data of the write that faulted can land
between those parts then, where it came first with the pipe locked for
the fault. Writes that don't fit never went in as a whole so only the
order changes.

Once a write is done with what was reserved it goes on like before. The
rest is copied with page faults disabled again and if that comes up
short the same happens again. Readers can empty the pipe in the meantime
so a write whose memory keeps faulting may never wait for space. It gets
a cond_resched() in each iteration, where the pipe lock isn't held.

Readers are woken and sent SIGIO where they always were, when the write
is done and when it goes to sleep for space. When the pipe lock is
dropped for the first copy nothing of the write is in the pipe. But a
write that has put in what it copied may need another page fault for the
rest under the same lock hold. Then the readers are told about what was
added before the pipe lock is dropped again.

A writer that was woken for space and now copies without the pipe lock
passes the wakeup on before it goes if space is left, like it does when
it is done. Writers that wait for space are woken one at a time.

We check whether someone still reads when the write starts and when it
comes back from waiting for space, as before.

If the memory really isn't there the write ends like it does today, with
what was copied before the bad address or with -EFAULT.

Note that a page that a write() touches for the first time now takes
two page faults. The copy with the pipe lock held runs with page faults
disabled and only the copy without the pipe lock takes the fault for
real. That's up to 1 us per call and a write() of 4 KiB from memory
that was never touched takes 20% longer on x86-64 and 13% longer on
arm64.

We could fault the memory in with fault_in_iov_iter_readable() and try
the copy again with the pipe locked. That would have been less code. But
that can loop forever. fault_in_iov_iter_readable() touches one byte per
page and so succeeds for memory that the copy keeps failing on (e.g., a
memory tagging mismatch in the middle of a page). The copy without the
pipe lock is the same copy that is done today. There is nothing to try
again and so nothing to loop on.

Faulting the memory in before the pipe is locked like
generic_perform_write() does isn't an option either. A write that
doesn't block on a full pipe and a write to a pipe without readers
return immediately today. They would have touched their memory before
they find that out. So they could sleep in a page fault for memory that
is backed by userfaultfd or FUSE where they don't even look at it now.
And every write would touch its memory twice.

A write that copies more than 16 pages without the pipe lock needs an
array for them. We allocate it once the pipe lock is dropped. If that
fails the write ends with what went in before or with -ENOMEM.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c | 376 ++++++++++++++++++++++++++++++++++++++++++++++++++------------
 1 file changed, 308 insertions(+), 68 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index ac388526c8ed..ced7239ca1bc 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -50,6 +50,9 @@
  */
 #define PIPE_MIN_DEF_BUFFERS 2
 
+/* The pages of a write(). */
+#define PIPE_PAGE_GFP		(GFP_HIGHUSER | __GFP_ACCOUNT)
+
 /*
  * The max size that a non-root user is allowed to grow the pipe. Can
  * be set by root in /proc/sys/fs/pipe-max-size
@@ -234,7 +237,7 @@ static void anon_pipe_prefill_and_lock(struct pipe_inode_info *pipe, size_t len)
 	}
 
 	while (n < need) {
-		struct page *page = alloc_page(GFP_HIGHUSER | __GFP_ACCOUNT);
+		struct page *page = alloc_page(PIPE_PAGE_GFP);
 
 		if (!page)
 			break;
@@ -286,7 +289,7 @@ static struct page *anon_pipe_get_page(struct pipe_inode_info *pipe)
 		return page;
 
 	/* FWIW: This is called with pipe->mutex held */
-	return alloc_page(GFP_HIGHUSER | __GFP_ACCOUNT);
+	return alloc_page(PIPE_PAGE_GFP);
 }
 
 static void anon_pipe_put_page(struct pipe_inode_info *pipe,
@@ -1136,6 +1139,25 @@ struct pipe_write_state {
 	bool wake_next_writer;	/* it was woken up exclusively */
 };
 
+/* Drop the pipe lock during a write and do the wakeups that are due. */
+static void pipe_write_unlock(struct pipe_write_state *wr)
+{
+	struct pipe_inode_info *pipe = wr->pipe;
+	/* No one but us adds to the pipe while we hold the lock. */
+	bool wake_readers = wr->was_empty && !pipe_is_empty(pipe);
+	bool pass_on = wr->wake_next_writer && !pipe_is_full(pipe);
+
+	__pipe_unlock(pipe);
+	if (wake_readers) {
+		wake_up_interruptible_sync_poll(&pipe->rd_wait, EPOLLIN | EPOLLRDNORM);
+		kill_fasync(&pipe->fasync_readers, SIGIO, POLL_IN);
+	}
+	if (pass_on) {
+		wr->wake_next_writer = false;
+		wake_up_interruptible_sync_poll(&pipe->wr_wait, EPOLLOUT | EPOLLWRNORM);
+	}
+}
+
 /*
  * A write to a pipe without readers gets SIGPIPE unless the caller opted out.
  */
@@ -1163,7 +1185,7 @@ static inline void anon_pipe_buf_init(struct pipe_buffer *buf, struct file *filp
 }
 
 /* The last buffer of @pipe, which isn't empty, if it takes @len more bytes. */
-static struct pipe_buffer *
+static __always_inline struct pipe_buffer *
 anon_pipe_merge_buf(struct pipe_inode_info *pipe, size_t len)
 {
 	struct pipe_buffer *buf = pipe_buf(pipe, pipe->head - 1);
@@ -1175,6 +1197,270 @@ anon_pipe_merge_buf(struct pipe_inode_info *pipe, size_t len)
 	return buf;
 }
 
+/*
+ * Add @nr buffers with the @bytes in @pages to @pipe, which has space for them.
+ * All pages but the last one are full.
+ */
+static void anon_pipe_add_pages(struct pipe_inode_info *pipe, struct file *filp,
+				struct page **pages, unsigned int nr, size_t bytes)
+{
+	unsigned int head = pipe->head, i;
+
+	for (i = 0; i < nr; i++) {
+		size_t len = min_t(size_t, bytes, PAGE_SIZE);
+
+		anon_pipe_buf_init(pipe_buf(pipe, head + i), filp, pages[i], len);
+		bytes -= len;
+	}
+	pipe->head = head + nr;
+}
+
+/*
+ * Add the @len bytes in @page to the last buffer of @pipe, or in their own
+ * buffer if that leaves space for the @nr buffers behind them. Returns false if
+ * neither works. @page is still ours in that case.
+ */
+static bool anon_pipe_add_merge(struct pipe_inode_info *pipe, struct file *filp,
+				struct page *page, size_t len, unsigned int nr)
+{
+	struct pipe_buffer *buf = NULL;
+
+	if (!pipe_is_empty(pipe))
+		buf = anon_pipe_merge_buf(pipe, len);
+	if (buf) {
+		memcpy_page(buf->page, buf->offset + buf->len, page, 0, len);
+		buf->len += len;
+		anon_pipe_put_page(pipe, page);
+		return true;
+	}
+	if (pipe_free_slots(pipe) <= nr)
+		return false;
+	anon_pipe_add_pages(pipe, filp, &page, 1, len);
+	return true;
+}
+
+/*
+ * Add what @pipe has space for under this lock hold. The first @merge bytes go
+ * to @mbuf, the last buffer, and the rest into pages of the pool. If the pool
+ * runs out we allocate the pages here. We copy with page faults disabled and no
+ * one sees the new buffers before the head is stored at the end. Returns false
+ * if the memory needs a page fault or a page can't be had. Nothing went in
+ * then.
+ */
+static __always_inline bool anon_pipe_write_locked(struct pipe_write_state *wr,
+						   struct pipe_buffer *mbuf,
+						   size_t merge)
+{
+	struct pipe_inode_info *pipe = wr->pipe;
+	struct iov_iter *from = wr->from;
+	unsigned int head = pipe->head;
+	size_t copied, len, bytes = 0;
+
+	if (mbuf) {
+		bytes = copy_folio_from_iter_atomic(page_folio(mbuf->page),
+						    mbuf->offset + mbuf->len,
+						    merge, from);
+		if (unlikely(bytes < merge))
+			goto undo;
+	}
+	while (iov_iter_count(from) &&
+	       !pipe_full(head, pipe->tail, pipe->max_usage)) {
+		struct page *page = anon_pipe_get_page(pipe);
+
+		if (unlikely(!page))
+			goto undo;
+		len = min_t(size_t, PAGE_SIZE, iov_iter_count(from));
+		copied = copy_folio_from_iter_atomic(page_folio(page), 0,
+						     len, from);
+		bytes += copied;
+		if (unlikely(copied < PAGE_SIZE && iov_iter_count(from))) {
+			anon_pipe_put_page(pipe, page);
+			goto undo;
+		}
+		anon_pipe_buf_init(pipe_buf(pipe, head++), wr->filp, page, copied);
+	}
+
+	if (mbuf)
+		mbuf->len += merge;
+	if (head != pipe->head)
+		pipe->head = head;
+	wr->ret += bytes;
+	return true;
+
+undo:
+	/* No one has seen it so the pages go back to the pool or are freed. */
+	while (head != pipe->head)
+		pipe_buf_release(pipe, pipe_buf(pipe, --head));
+	iov_iter_revert(from, bytes);
+	return false;
+}
+
+/* What a write copies without the pipe lock. */
+struct pipe_write_batch {
+	struct page *stack[PIPE_DEF_BUFFERS];
+	struct page **pages;	/* @stack, or an array for a bigger reservation */
+	struct page *mpage;	/* the merge bytes, in their own page */
+	unsigned int nr;	/* pages that have a slot */
+	unsigned int got;	/* pages in @pages */
+	unsigned int n;		/* pages that were copied in full */
+	size_t bytes;		/* what the @n pages hold */
+};
+
+/*
+ * Reserve the slots that the rest of the write needs and take the pages that
+ * the pool has for them, with the pipe locked. Returns what was reserved.
+ *
+ * A write that fits goes in whole so we leave no slot for the tasks that sleep
+ * for space. The merge bytes only get a slot if one is left over.
+ */
+static unsigned int anon_pipe_write_reserve(struct pipe_write_state *wr,
+					    struct pipe_write_batch *b,
+					    size_t merge)
+{
+	struct pipe_inode_info *pipe = wr->pipe;
+	unsigned int reserved, nr;
+
+	nr = DIV_ROUND_UP(iov_iter_count(wr->from) - merge, PAGE_SIZE);
+	reserved = __pipe_reserve(pipe, min(nr + !!merge, pipe_free_slots(pipe)));
+	b->nr = min(nr, reserved);
+	b->pages = b->stack;
+	b->mpage = NULL;
+	b->got = 0;
+	b->n = 0;
+	b->bytes = 0;
+	while (b->got < min_t(unsigned int, b->nr, ARRAY_SIZE(b->stack)) &&
+	       pipe->prealloc.count)
+		b->stack[b->got++] = anon_pipe_prealloc_pop(&pipe->prealloc);
+	return reserved;
+}
+
+/*
+ * Copy without the pipe lock. The first @merge bytes go into their own page and
+ * the rest into a page for each slot. Returns why it stopped early if it did.
+ */
+static int anon_pipe_write_copy(struct pipe_write_state *wr,
+				struct pipe_write_batch *b, size_t merge)
+{
+	struct iov_iter *from = wr->from;
+	size_t copied, len;
+	int error = 0;
+
+	/* Up to PIPE_HOLD_BUFS pages, see __pipe_reserve(). */
+	if (b->nr > ARRAY_SIZE(b->stack)) {
+		b->pages = kmalloc_objs(*b->pages, b->nr, GFP_KERNEL_ACCOUNT);
+		if (b->pages) {
+			memcpy(b->pages, b->stack, b->got * sizeof(*b->pages));
+		} else {
+			b->pages = b->stack;
+			error = -ENOMEM;
+		}
+	}
+
+	if (!error && merge) {
+		b->mpage = alloc_page(PIPE_PAGE_GFP);
+		if (!b->mpage) {
+			error = -ENOMEM;
+		} else {
+			copied = copy_page_from_iter(b->mpage, 0, merge, from);
+			if (copied != merge) {
+				iov_iter_revert(from, copied);
+				put_page(b->mpage);
+				b->mpage = NULL;
+				error = -EFAULT;
+			}
+		}
+	}
+	while (!error && b->n < b->nr) {
+		if (b->n == b->got) {
+			b->pages[b->got] = alloc_page(PIPE_PAGE_GFP);
+			if (!b->pages[b->got]) {
+				error = -ENOMEM;
+				break;
+			}
+			b->got++;
+		}
+		len = min_t(size_t, PAGE_SIZE, iov_iter_count(from));
+		copied = copy_page_from_iter(b->pages[b->n], 0, len, from);
+		if (copied < PAGE_SIZE && iov_iter_count(from)) {
+			/* A page that can't be had in full isn't written. */
+			iov_iter_revert(from, copied);
+			error = -EFAULT;
+			break;
+		}
+		b->bytes += copied;
+		b->n++;
+	}
+	while (b->got > b->n)
+		put_page(b->pages[--b->got]);
+	return error;
+}
+
+/*
+ * Add what was copied to the pipe, which is locked again. The merge bytes go to
+ * the last buffer if it still takes them or into their own buffer, and the
+ * pages go behind them. Returns false if there is no space for the merge bytes
+ * after all. None of it went in then.
+ */
+static bool anon_pipe_write_commit(struct pipe_write_state *wr,
+				   struct pipe_write_batch *b, size_t merge)
+{
+	struct pipe_inode_info *pipe = wr->pipe;
+
+	if (b->mpage) {
+		if (!anon_pipe_add_merge(pipe, wr->filp, b->mpage, merge, b->n)) {
+			iov_iter_revert(wr->from, merge + b->bytes);
+			put_page(b->mpage);
+			while (b->n)
+				put_page(b->pages[--b->n]);
+			return false;
+		}
+		wr->ret += merge;
+	}
+	if (b->n) {
+		anon_pipe_add_pages(pipe, wr->filp, b->pages, b->n, b->bytes);
+		wr->ret += b->bytes;
+	}
+	return true;
+}
+
+/*
+ * The write goes on without the pipe lock. We reserve the slots that the rest
+ * needs, copy into our own pages and add them in one go, the first @merge bytes
+ * to the last buffer if it still takes them. We do that for memory that needs a
+ * page fault, after anon_pipe_write_locked() put nothing in.
+ */
+static noinline int anon_pipe_write_unlocked(struct pipe_write_state *wr,
+					     size_t merge)
+{
+	struct pipe_inode_info *pipe = wr->pipe;
+	struct pipe_write_batch b __uninitialized;
+	unsigned int reserved;
+	int error;
+
+	reserved = anon_pipe_write_reserve(wr, &b, merge);
+	pipe_write_unlock(wr);
+	/* Readers can keep the pipe from filling up and the write going. */
+	cond_resched();
+
+	error = anon_pipe_write_copy(wr, &b, merge);
+
+	/* The reservation has to go back no matter what happened. */
+	__pipe_lock(pipe);
+	pipe_unreserve(pipe, reserved);
+	wr->was_empty = pipe_is_empty(pipe);
+	/* The write goes on like one that doesn't fit then. */
+	if (!anon_pipe_write_commit(wr, &b, merge))
+		error = 0;
+	if (reserved)
+		pipe_end_reserve(pipe);
+
+	if (b.pages != b.stack)
+		kfree(b.pages);
+	if (error && !wr->ret)
+		wr->ret = error;
+	return error;
+}
+
 static ssize_t
 anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 {
@@ -1185,9 +1471,9 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 		.filp	= filp,
 		.from	= from,
 	};
-	unsigned int head;
 	size_t total_len = iov_iter_count(from);
-	ssize_t chars;
+	struct pipe_buffer *mbuf = NULL;
+	size_t merge;
 
 	/*
 	 * Reject writing to watch queue pipes before the point where we lock
@@ -1207,12 +1493,6 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 
 	anon_pipe_prefill_and_lock(pipe, total_len);
 
-	/*
-	 * The buffers we add are only seen once @head is stored in the pipe.
-	 * That is done when we are through or have to wait for space.
-	 */
-	head = pipe->head;
-
 	/*
 	 * We look for readers now and after each wait for space. If the last
 	 * reader goes away while we copy we still finish a write that there is
@@ -1231,60 +1511,27 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 	 * page-aligns the rest of the writes for large writes
 	 * spanning multiple pages.
 	 */
-	wr.was_empty = pipe_empty(head, pipe->tail);
-	chars = total_len & (PAGE_SIZE-1);
-	if (chars && !wr.was_empty) {
-		struct pipe_buffer *buf = anon_pipe_merge_buf(pipe, chars);
-
-		if (buf) {
-			wr.ret = copy_page_from_iter(buf->page,
-						     buf->offset + buf->len,
-						     chars, from);
-			if (unlikely(wr.ret < chars)) {
-				wr.ret = -EFAULT;
-				goto out;
-			}
-
-			buf->len += wr.ret;
-			if (!iov_iter_count(from))
-				goto out;
-		}
+	wr.was_empty = pipe_is_empty(pipe);
+	merge = total_len & (PAGE_SIZE - 1);
+	if (merge) {
+		if (!wr.was_empty)
+			mbuf = anon_pipe_merge_buf(pipe, merge);
+		if (!mbuf)
+			merge = 0;
 	}
 
 	for (;;) {
-		if (!pipe_full(head, pipe->tail, pipe->max_usage)) {
-			struct page *page;
-			size_t len;
-			int copied;
-
-			page = anon_pipe_get_page(pipe);
-			if (unlikely(!page)) {
-				if (!wr.ret)
-					wr.ret = -ENOMEM;
-				break;
-			}
-
-			len = min_t(size_t, PAGE_SIZE, iov_iter_count(from));
-			copied = copy_page_from_iter(page, 0, len, from);
-			if (unlikely(copied < PAGE_SIZE && iov_iter_count(from))) {
-				anon_pipe_put_page(pipe, page);
-				if (!wr.ret)
-					wr.ret = -EFAULT;
-				break;
-			}
-
-			anon_pipe_buf_init(pipe_buf(pipe, head), filp, page, copied);
-			head++;
-			wr.ret += copied;
-
-			if (!iov_iter_count(from))
-				break;
+		int error = 0;
 
+		if (unlikely(!anon_pipe_write_locked(&wr, mbuf, merge)))
+			error = anon_pipe_write_unlocked(&wr, merge);
+		mbuf = NULL;
+		merge = 0;
+		if (error || !iov_iter_count(from))
+			break;
+		/* Readers can make space while a write copies without the lock. */
+		if (!pipe_is_full(pipe))
 			continue;
-		}
-
-		/* What went in so far can be read while we wait. */
-		pipe->head = head;
 
 		/* Wait for buffer space to become available. */
 		if ((filp->f_flags & O_NONBLOCK) ||
@@ -1315,8 +1562,7 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 		/* Top up what the reads that made space left in the pool. */
 		anon_pipe_prefill_and_lock(pipe, iov_iter_count(from));
 		pipe->space_waiters--;
-		head = pipe->head;
-		wr.was_empty = pipe_empty(head, pipe->tail);
+		wr.was_empty = pipe_is_empty(pipe);
 		wr.wake_next_writer = true;
 		if (anon_pipe_no_readers(pipe, iocb)) {
 			if (!wr.ret)
@@ -1325,12 +1571,6 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 		}
 	}
 out:
-	/*
-	 * A merge needs no new head so keep the cacheline of head and tail
-	 * clean.
-	 */
-	if (head != pipe->head)
-		pipe->head = head;
 	if (pipe_is_full(pipe))
 		wr.wake_next_writer = false;
 	anon_pipe_trim_and_unlock(pipe);

-- 
2.53.0

