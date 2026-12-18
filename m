Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621877;
	b=EAVniSaA0AwYIpuYmMegp9QFLy6hL0qJmWtepPYEr5r1dO2eiZ2bU4G5bddG1cY7Jg6N
	 ZPKcqNXx09mgV7jLqDyXm2pZvu9XLBTrzrfdUxsmSt4lOfb6a4TUv5KhgrmWxYCaw/f9u
	 O+9vT6wp5ib5oFdQRAwaZtgTMHhZlex4QRMl3WKedVvCVyr+E700EiDYTYSpXP+wgzDLg
	 Dg6iNRRr3qqLZ0QLtcodnpto/g50TuHr28374Hw/XxgCvTTxXDeXW1NY/oKnX2hesDf/w
	 tVOBNhNGFzLbiMMQ3hJ+XXOI5LaN7qws5O7GBt8rGUxn2kyS0SIdrCKoHTBljpjcJ6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621877;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=QYZ7EfZ/RvpJdN8B5vCQLEUaTPiZXu1tnOCY/Uhf2dA=;
	b=Bc3f+sJF/gIgzQTL3zbYXEsxqAKjk8pCMRHYxMxq38OyYNK0moHYqOnwS4aXKwhfClH5
	 1n9XTSVi8zdLInxJFVz+moQVaeMckIXvI22v/DXuCyVoGBYBriolOVaaMzAYjwWzpN1m+
	 ETMvQNL+mUbthijmt8H/t3Btk0Ag0QVY2Pcry4qNjTAmUt9cHqG001VM1560HZqJXHT5P
	 tMSOpqLvNZ4R352unwJBDAbQ7AuAVrQHDVNNlTb5LHUmXMpCYGeXXZeFzjq5ncnlJg9jH
	 ao6iZJ43AJu/b/+zEhbE/oX0elDr9fPtNn5HTgOpw4cKOMnstA5TjJppa98KPAKKalg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tv0JHdvU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9912F606A6BD;
	Fri, 18 Dec 2026 19:24:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tv0JHdvU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDE6E1F000DB;
	Fri, 18 Dec 2026 19:24:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621877;
	bh=QYZ7EfZ/RvpJdN8B5vCQLEUaTPiZXu1tnOCY/Uhf2dA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Tv0JHdvUiZTYilTLnJnH1YdD3C+p/hcQzqGTz2c6Vr3su5EG3SVgIvoSjc5j0ZIls
	 57i1aaKz0hUxr02mVSs1PM/HEdZhL5jSM5dWmzWFSRRcBmvbq2l/OlV9FqfsqHt36z
	 4/er3eKerJIdrAiG88uLY0uGVuv/t1zYFLAsUxgayETaSWAckQQQl8B/yFTe0qLtn7
	 58UL4k97moxYNpdOtHNGV8AiX3x0dSiaimbwG67VLjafDq42G6uAvjZejqb6zKMGC9
	 svBwpm75nlZU82imkc3JVNI9Aptz/AfwVm4iEEsne6/mCGR0uDY5OLp0XGYtw3h7/Y
	 XGsTsNMSwQj5w==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:17:06 +0100
Subject: [PATCH RFC 68/83] watch_queue: post notifications with the pipe
 locked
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-68-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6831; i=brauner@kernel.org;
 h=from:subject:message-id; bh=k8e5b9edtrt21wKc4CR5Y99KdIUzMkZ9cSzQpxj/NAg=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYcMtZnsfKSK6XJkkU/PLdockGdAJkD67k7Sw
 /Kb4tFr97uJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWHDAAKCRCOsFbVPuyx
 LUngEADdbDZ9F5AmoXonPO9zq+EVNoANJMXAl9gSCOnczRImJIwzUnFTOhuV90t6LWTCaPP7zT2
 ++ykK+2PO6eiKL4gT01FqBzi5soDT17w8a5SYhC+v4jwvrFdy5BzsT9+7/zvUthi83m3QedcjGe
 ZDtX2CQ+pbcgMwyMBr2huypX7t4ElpjtX7k8Ue2U7tox4sh0cFB2/v5pAXEj2xW+X69C8womfyl
 p3Sl7GI+6h6LbSoob+7s5otTG2NS6Mia383aOWfHsfbQTgmrOK5T+LvcyDLkP5wU262gu4hBEYu
 z52FiFEl99mcM9q9LAVYMolkQTe085mRSAIzAyYqrUjTrkkoEUh+9LtEvSmcsxyS7EfsdhWxu3V
 lrncjPAfKX9TzlUUiNqs3uF/emOkrkW6ATwAt3HtMW3TsgLDk1SGbSHzS1PTVPoZYHgprNdOq7D
 RUxUHNyRJqprtZtXkAC7xulKtpUUMyMLTMqjX9/ArObMIchm58jIO7szv+fx/U5W/2Vc1Epp+1W
 3vu+lpg3n5HgY91OYPqWu5bTG9bdlZPwvA4meS2eX6G5cJAWd6LZ6sWF7dZMyM1MH1R8mNqHVkn
 993JisQpTm354pXIKXjcKAJzhuJIV1YYRIgt04xHvOmf/TAihCEh8WcIve12wz5XFXxrTMfmThX
 SSReNQp4v3X6ACg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Since commit c73be61cede5 ("pipe: Add general notification queue
support") the ring of a pipe that is a watch queue has a second lock.
Notifications are posted without the pipe mutex so
post_one_notification() takes pipe->rd_wait.lock and so does every
caller that moves the tail or replaces the ring of such a pipe. Now that
the pipe lock is a spinlock we can let post_one_notification() take it
instead and wake the readers once the pipe lock is dropped.

So the head of a watch queue doesn't change under the task that has the
pipe locked anymore. Read the head without a barrier in read() and in
pipe_end() and store it without one in post_one_notification(). And
treat a watch queue like any other pipe in pipe_wake_claim_waiter().

Note that interrupts stay enabled with the pipe lock held. This means
notifications can't be posted from softirq context or with a lock held
that is taken in softirq context anymore. That's fine as the keyring
code is the only user of watch queues and it adds notifications from
process context with nothing but sleeping locks held.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c            | 42 +++++++++---------------------------------
 fs/pipe.h            |  5 +----
 kernel/watch_queue.c | 13 +++++++------
 3 files changed, 17 insertions(+), 43 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index d569ee250813..3ce7a79ab4e4 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -569,8 +569,7 @@ static struct task_struct *pipe_wake_claim_waiter(struct pipe_inode_info *pipe)
 	struct wait_queue_entry *wait;
 	bool handoff = false;
 
-	/* Lockless: a watch queue adds to its pipe without the pipe lock. */
-	if (pipe_is_empty_lockless(pipe))
+	if (pipe_is_empty(pipe))
 		return NULL;
 
 	spin_lock_irq(&pipe->rd_wait.lock);
@@ -775,8 +774,7 @@ static void pipe_read_set_end(struct pipe_read_state *rd)
 {
 	if (rd->unlocked && rd->ret)
 		return;
-	/* Read ->head with a barrier vs post_one_notification() */
-	rd->end = smp_load_acquire(&rd->pipe->head);
+	rd->end = rd->pipe->head;
 	rd->unlocked = true;
 }
 
@@ -840,26 +838,11 @@ static inline unsigned int pipe_update_tail(struct pipe_inode_info *pipe,
 {
 	pipe_buf_release(pipe, buf);
 
-	/*
-	 * If the pipe has a watch_queue, we need additional protection
-	 * by pipe->rd_wait.lock because notifications get posted with only
-	 * that lock, not the pipe lock
-	 */
-	if (pipe_has_watch_queue(pipe)) {
-		spin_lock_irq(&pipe->rd_wait.lock);
 #ifdef CONFIG_WATCH_QUEUE
-		if (buf->flags & PIPE_BUF_FLAG_LOSS)
-			pipe->note_loss = true;
+	/* Notifications are posted with the pipe locked as well. */
+	if (pipe_has_watch_queue(pipe) && (buf->flags & PIPE_BUF_FLAG_LOSS))
+		pipe->note_loss = true;
 #endif
-		pipe->tail = ++tail;
-		spin_unlock_irq(&pipe->rd_wait.lock);
-		return tail;
-	}
-
-	/*
-	 * Without a watch_queue, we can simply increment the tail
-	 * without it - the pipe lock is enough.
-	 */
 	pipe->tail = ++tail;
 	return tail;
 }
@@ -913,7 +896,7 @@ static noinline int anon_pipe_read_unlocked(struct pipe_read_state *rd)
 	__pipe_lock(pipe);
 
 	/* Writers may have added to what may be a new ring. */
-	head = smp_load_acquire(&pipe->head);
+	head = pipe->head;
 	tail = pipe->tail;
 	for (i = 0; i < copied; i++) {
 		unsigned int old_tail = tail;
@@ -1016,8 +999,7 @@ anon_pipe_read(struct kiocb *iocb, struct iov_iter *to)
 		/* This may drop the pipe lock so look at the pipe after it. */
 		if (!anon_pipe_read_loss(&rd))
 			break;
-		/* Read ->head with a barrier vs post_one_notification() */
-		head = smp_load_acquire(&pipe->head);
+		head = pipe->head;
 		tail = pipe->tail;
 
 		if (!pipe_empty(head, tail) && !pipe_claimed(pipe)) {
@@ -1060,8 +1042,7 @@ anon_pipe_read(struct kiocb *iocb, struct iov_iter *to)
 				/* More to do? The pipe may look different now. */
 				if (!rd.total_len)
 					break;
-				/* Read ->head with a barrier vs post_one_notification() */
-				if (pipe_empty(smp_load_acquire(&pipe->head), pipe->tail))
+				if (pipe_is_empty(pipe))
 					break;
 				continue;
 			}
@@ -2414,16 +2395,13 @@ int pipe_resize_ring(struct pipe_inode_info *pipe, unsigned int nr_slots,
 	if (!bufs)
 		return 0;
 
-	spin_lock_irq(&pipe->rd_wait.lock);
 	mask = pipe->ring_size - 1;
 	head = pipe->head;
 	tail = pipe->tail;
 
 	n = pipe_occupancy(head, tail);
-	if (nr_slots < n + pipe->reserved) {
-		spin_unlock_irq(&pipe->rd_wait.lock);
+	if (nr_slots < n + pipe->reserved)
 		return -EBUSY;
-	}
 
 	/* Every buffer keeps its index so head and tail stay as they are. */
 	for (; n; n--, tail++)
@@ -2440,8 +2418,6 @@ int pipe_resize_ring(struct pipe_inode_info *pipe, unsigned int nr_slots,
 		pipe->nr_accounted = nr_slots;
 	}
 
-	spin_unlock_irq(&pipe->rd_wait.lock);
-
 	/* This might have made more room for writers */
 	wake_up_interruptible_poll(&pipe->wr_wait, EPOLLOUT | EPOLLWRNORM);
 	return 0;
diff --git a/fs/pipe.h b/fs/pipe.h
index d06313f9399f..134feb8376bb 100644
--- a/fs/pipe.h
+++ b/fs/pipe.h
@@ -52,10 +52,7 @@ static inline bool pipe_has_data(struct pipe_inode_info *pipe)
 static inline unsigned int pipe_end(const struct pipe_inode_info *pipe,
 				    unsigned int end)
 {
-	/*
-	 * READ_ONCE() as a watch queue adds to its pipe without the pipe lock.
-	 */
-	unsigned int head = READ_ONCE(pipe->head), tail = pipe->tail;
+	unsigned int head = pipe->head, tail = pipe->tail;
 
 	if (pipe_occupancy(end, tail) > pipe_occupancy(head, tail))
 		return tail;
diff --git a/kernel/watch_queue.c b/kernel/watch_queue.c
index 7629a65e0514..d26598fce01d 100644
--- a/kernel/watch_queue.c
+++ b/kernel/watch_queue.c
@@ -100,7 +100,7 @@ static bool post_one_notification(struct watch_queue *wqueue,
 	unsigned int head, tail, note, offset, len, nr_notes;
 	bool done = false;
 
-	spin_lock_irq(&pipe->rd_wait.lock);
+	spin_lock(&pipe->lock);
 
 	head = pipe->head;
 	tail = pipe->tail;
@@ -128,19 +128,20 @@ static bool post_one_notification(struct watch_queue *wqueue,
 	buf->offset = offset;
 	buf->len = len;
 	buf->flags = PIPE_BUF_FLAG_WHOLE;
-	smp_store_release(&pipe->head, head + 1); /* vs pipe_read() */
+	pipe->head = head + 1;
 
 	if (!test_and_clear_bit(note, wqueue->notes_bitmap)) {
-		spin_unlock_irq(&pipe->rd_wait.lock);
+		spin_unlock(&pipe->lock);
 		BUG();
 	}
-	wake_up_interruptible_sync_poll_locked(&pipe->rd_wait, EPOLLIN | EPOLLRDNORM);
 	done = true;
 
 out:
-	spin_unlock_irq(&pipe->rd_wait.lock);
-	if (done)
+	spin_unlock(&pipe->lock);
+	if (done) {
+		wake_up_interruptible_sync_poll(&pipe->rd_wait, EPOLLIN | EPOLLRDNORM);
 		kill_fasync(&pipe->fasync_readers, SIGIO, POLL_IN);
+	}
 	return done;
 
 lost:

-- 
2.53.0

