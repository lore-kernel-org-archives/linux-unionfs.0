Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621787;
	b=bcp1G8uDaQD9N5A1YrNjG9LjGPmkWyliIrrSfryDqHjYTZ+/nl9pzjwcI5Ewf5es1jMl
	 c4J8FIg5UNJZvYPtyw7d9iXrcuKnRg3HGB4IFjmnsHxlmgvkaILThIIy0rleTgoRBis2I
	 xEajrRAq//8LGEW4OdmDnw3r8zoaU6d26msh7/u3zka1JXIXU8VFQcQUVaNosHSIotXEQ
	 HNlwQFyIuG148s080E+d9oSpRdcXUqBiWIfT3cYUKgWSDR7nCg+AGtYwzfb6JksFyFt1T
	 axGvVMQ7Vf4L2MaXRDlBpPSZULGcUdXLHGWtoBNvRI3Hlzy4izYGFUrvEN+NYmTYXfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621787;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=azkQe/yFX1VzdWsALt48bGF+oEgzoucunkzZz/r9BCc=;
	b=eZknbGfFt4gyEVtPnqV1iUmVucZ0OgkaUTcukxH0JQNfFLhTaaIz0GTk0dZVLra/HBoC
	 hm6ZiXtiSLjhN84C62C1ooR/EY1fvTLkstqu9TZOZwcdkXRJRiMSDhK2wR3/12bpUGD0L
	 ECOizT/3nsSGyjnjrMjdbksyESsXHxQTJ76T4yRBfPzGdYdyqY1yK5x849RKtmAx7C6ib
	 7rNv1isqAzXWUwFzwCOZWbisErfkJANBY5KcV4l9A9HbPaItkldEpu7v+BulYtu5I8kwN
	 Rjr1+Av4JkLcPECOUwjKWkG5bUL0JNioeJjZ5CvinMl1kjnS8MVd+D+UTxgRX8zURRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GlqKXmSS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09E14606B255;
	Fri, 18 Dec 2026 19:23:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GlqKXmSS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A678D1F000DC;
	Fri, 18 Dec 2026 19:23:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621786;
	bh=azkQe/yFX1VzdWsALt48bGF+oEgzoucunkzZz/r9BCc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=GlqKXmSSjifn5esgJ/i9EfxfShCyHoAMyfvU1TCipuNjhMbqtP3eaWBC6jODVxzB2
	 Vin0WYTFic8hL8z+8vkOtfGWpy7iixqxnxzlplvDRqT9h5w/VADHWFOgK7nHM6rsuF
	 xW9yF/Ehih3hlHMyNXC14J1IT5EyML+mABgtQcpnmvCzTzge5CYGNdX2wUYe4POiLw
	 f+ohnPipBwFpvWaufr0ms96ugZaIEA+ffqjmEiAm7DNP+8BiTWUPcHgLvKVmPWKd5U
	 lOZZoUIY1Nb437CXQ+mf6vj6khwYiYuOlRzV9oBXgAQe33LsP52h7lKk8DamqtB1X5
	 phws8MEzMzU3g==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:47 +0100
Subject: [PATCH RFC 49/83] pipe: add struct pipe_write_state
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-49-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5959; i=brauner@kernel.org;
 h=from:subject:message-id; bh=YxTO/Fv8LwbnTEGOH5Ox+i6lQ0aMivYVOWhsgz3q1JU=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYbthSTkwtre9bsTRajCadCn0JAlNM+z8Ldkj
 l2j9E3+6gGJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWG7QAKCRCOsFbVPuyx
 LSHTD/9//mPJV6Hbi5SfHQ1KLZAFRPDbNP10iCBxd2UVRKxcdIzWMxm3AC7hC0Q7EdijQxSznKx
 f8xH53jP6ye9s6/dmaJarpJV0MJthQqYwI1f+wPp/jXyV+62JHrX1GmKOpV8xHtJucZWEB/R2aA
 t+sUBY/gJsnz+Pw0rrtxOlpZSyR4mbPnPYJO0++CRFahFBFlhgKYtHALMB0Xkcmj1/IL6/XwjWc
 FeGEZw7b2PZmdjmOdP1jVE2BwOtwrUi0Jn2S4PomP48HRc0Nb6k9T4wfJ0EvuXMJLBBslcLDp1C
 Y7s27IwzE/ZeIGI1aSh0OxzdnQacUqTwQqw647F+P6k2Zbd53ChKmJMZnl1h2y8U89ULBP2Ol5A
 ZB6yayekKl+SNPkd2vjCwJMaPeVEUXZ3LQ/D/3hkiGD/qDl/DLosYsQHsPrD/IgCoIvXqGZkW3C
 FJsgLD6M8vW7H3O3y7cZW+fA8xQabq9iKlwJeK2LnrHlZBtzVtwl31Az5ug2qH1Qx+iSJLRjf7M
 NH5y9ltrWCkJ7HJXAevfChMGRgXPx7ccPL2FjsVv2i4eTaxOMdKMe/CNJd7622aWB8M3NaDB8FM
 EMfbIAoP1fNrO8KvJyA+zcnI9drVG+J0Swlq/PuOea+bBGif2pMvmPQ7rpJhCPKLmdEreTs6MiP
 Lv0u43grTbiwqgg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

anon_pipe_write() keeps what it has written so far and the wakeups that
are due in local variables. Move them into a struct like the one that
anon_pipe_read() has. The next patches split helpers out of
anon_pipe_write() that need all of them.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c | 71 ++++++++++++++++++++++++++++++++++++---------------------------
 1 file changed, 41 insertions(+), 30 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index 10ff77395a3d..c94fedcd1d67 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -1127,6 +1127,15 @@ static inline bool pipe_writable(const struct pipe_inode_info *pipe)
 	return !pipe_is_full_lockless(pipe) || !READ_ONCE(pipe->readers);
 }
 
+struct pipe_write_state {
+	struct pipe_inode_info *pipe;
+	struct file *filp;
+	struct iov_iter *from;
+	ssize_t ret;		/* what it has written, or an error */
+	bool was_empty;		/* the pipe was empty when it took the lock */
+	bool wake_next_writer;	/* it was woken up exclusively */
+};
+
 /*
  * A write to a pipe without readers gets SIGPIPE unless the caller opted out.
  */
@@ -1158,12 +1167,14 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 {
 	struct file *filp = iocb->ki_filp;
 	struct pipe_inode_info *pipe = filp->private_data;
+	struct pipe_write_state wr = {
+		.pipe	= pipe,
+		.filp	= filp,
+		.from	= from,
+	};
 	unsigned int head;
-	ssize_t ret = 0;
 	size_t total_len = iov_iter_count(from);
 	ssize_t chars;
-	bool was_empty = false;
-	bool wake_next_writer = false;
 
 	/*
 	 * Reject writing to watch queue pipes before the point where we lock
@@ -1195,7 +1206,7 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 	 * space for.
 	 */
 	if (anon_pipe_no_readers(pipe, iocb)) {
-		ret = -EPIPE;
+		wr.ret = -EPIPE;
 		goto out;
 	}
 
@@ -1207,25 +1218,25 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 	 * page-aligns the rest of the writes for large writes
 	 * spanning multiple pages.
 	 */
-	was_empty = pipe_empty(head, pipe->tail);
+	wr.was_empty = pipe_empty(head, pipe->tail);
 	chars = total_len & (PAGE_SIZE-1);
-	if (chars && !was_empty) {
+	if (chars && !wr.was_empty) {
 		struct pipe_buffer *buf = pipe_buf(pipe, head - 1);
 		int offset = buf->offset + buf->len;
 
 		if ((buf->flags & PIPE_BUF_FLAG_CAN_MERGE) &&
 		    offset + chars <= PAGE_SIZE) {
-			ret = pipe_buf_confirm(pipe, buf);
-			if (ret)
+			wr.ret = pipe_buf_confirm(pipe, buf);
+			if (wr.ret)
 				goto out;
 
-			ret = copy_page_from_iter(buf->page, offset, chars, from);
-			if (unlikely(ret < chars)) {
-				ret = -EFAULT;
+			wr.ret = copy_page_from_iter(buf->page, offset, chars, from);
+			if (unlikely(wr.ret < chars)) {
+				wr.ret = -EFAULT;
 				goto out;
 			}
 
-			buf->len += ret;
+			buf->len += wr.ret;
 			if (!iov_iter_count(from))
 				goto out;
 		}
@@ -1239,8 +1250,8 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 
 			page = anon_pipe_get_page(pipe);
 			if (unlikely(!page)) {
-				if (!ret)
-					ret = -ENOMEM;
+				if (!wr.ret)
+					wr.ret = -ENOMEM;
 				break;
 			}
 
@@ -1248,14 +1259,14 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 			copied = copy_page_from_iter(page, 0, len, from);
 			if (unlikely(copied < PAGE_SIZE && iov_iter_count(from))) {
 				anon_pipe_put_page(pipe, page);
-				if (!ret)
-					ret = -EFAULT;
+				if (!wr.ret)
+					wr.ret = -EFAULT;
 				break;
 			}
 
 			anon_pipe_buf_init(pipe_buf(pipe, head), filp, page, copied);
 			head++;
-			ret += copied;
+			wr.ret += copied;
 
 			if (!iov_iter_count(from))
 				break;
@@ -1270,13 +1281,13 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 		if ((filp->f_flags & O_NONBLOCK) ||
 		    (iocb->ki_flags & IOCB_NOWAIT)) {
 			pipe_set_nospace(pipe);
-			if (!ret)
-				ret = -EAGAIN;
+			if (!wr.ret)
+				wr.ret = -EAGAIN;
 			break;
 		}
 		if (signal_pending(current)) {
-			if (!ret)
-				ret = -ERESTARTSYS;
+			if (!wr.ret)
+				wr.ret = -ERESTARTSYS;
 			break;
 		}
 
@@ -1288,7 +1299,7 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 		 */
 		pipe->space_waiters++;
 		__pipe_unlock(pipe);
-		if (was_empty)
+		if (wr.was_empty)
 			wake_up_interruptible_sync_poll(&pipe->rd_wait, EPOLLIN | EPOLLRDNORM);
 		kill_fasync(&pipe->fasync_readers, SIGIO, POLL_IN);
 		wait_event_interruptible_exclusive(pipe->wr_wait, pipe_writable(pipe));
@@ -1296,11 +1307,11 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 		anon_pipe_prefill_and_lock(pipe, iov_iter_count(from));
 		pipe->space_waiters--;
 		head = pipe->head;
-		was_empty = pipe_empty(head, pipe->tail);
-		wake_next_writer = true;
+		wr.was_empty = pipe_empty(head, pipe->tail);
+		wr.wake_next_writer = true;
 		if (anon_pipe_no_readers(pipe, iocb)) {
-			if (!ret)
-				ret = -EPIPE;
+			if (!wr.ret)
+				wr.ret = -EPIPE;
 			break;
 		}
 	}
@@ -1312,7 +1323,7 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 	if (head != pipe->head)
 		pipe->head = head;
 	if (pipe_is_full(pipe))
-		wake_next_writer = false;
+		wr.wake_next_writer = false;
 	anon_pipe_trim_and_unlock(pipe);
 
 	/*
@@ -1326,12 +1337,12 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 	 *
 	 * PIPE_PSEUDO_EDGETRIGGER enables per-write wakeups, see pipe_poll()
 	 */
-	if (was_empty || test_bit(PIPE_PSEUDO_EDGETRIGGER, &pipe->flags))
+	if (wr.was_empty || test_bit(PIPE_PSEUDO_EDGETRIGGER, &pipe->flags))
 		wake_up_interruptible_sync_poll(&pipe->rd_wait, EPOLLIN | EPOLLRDNORM);
 	kill_fasync(&pipe->fasync_readers, SIGIO, POLL_IN);
-	if (wake_next_writer)
+	if (wr.wake_next_writer)
 		wake_up_interruptible_sync_poll(&pipe->wr_wait, EPOLLOUT | EPOLLWRNORM);
-	return ret;
+	return wr.ret;
 }
 
 static ssize_t

-- 
2.53.0

