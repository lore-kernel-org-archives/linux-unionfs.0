Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621858;
	b=Rv1JOt7cY6+SEjNYyepfo4BfAvfWUk7deRiWpIwAC/M6F2Gd1GbO0nr+Lg5DFb30fzSO
	 BNl2P+HvgKfeCuTvlIAi5h+s2OQYhIMBBFLGcYZSlricjKSOO1psG3SDUUzH1W0ZWaEcV
	 3OeA9mfeVfUXMEjB5YxROkQVZPkyyVCWZ2Bv85hZ8DlXHa/NNlj1nWwyYobbEiWTdtoyw
	 U/z6ow5UYBSPl+daFgYD7Pd7t8hQ+TLKzlnx7P5Qd3Nl4e5257DBYzAjzvNzU3p6LZ0+L
	 VpTsPYf4GoxNQDN1WNbqkRyfzER6g/cbAySsrddvJrclP0sb499D2qDv/jhDVhkasIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621858;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=/sRQlbYn2gPY1R2Z1l8yFRYlAT2eWkSLsNfgMbZGsps=;
	b=1M982nWshXDz+MADjQ3PpIw4U9cY+POcUS5EJ6AkwPr1iEXnSL5v/JHMFW71g1j3NkK+
	 61LeKmjKIwzzlslgWZbacWvhrQGiu51LkCqg4gxzswUG53hk08pjNr6xJBU0hBcgwkM9J
	 l/9tDCiG9OQ1KQ/R+f8cvpJjy38uhlxZxJnxlsBlpAXTPAhAhakX0if9yebX1DpPHkhs3
	 ZGHiFE+JzOhB4QDYIoJDgw/VL6dJtl7Y4RK6fTxccXbd7IYPky6SC1J1fwxAwyRgnht1G
	 Mg7MhxvR9Myy16HDNqcKPj4Cqe72wdgI5sfBrndu/aK2uOI3OAwcQ9P3m4gI80x0bQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pe96jYGh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5006D606A339;
	Fri, 18 Dec 2026 19:24:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pe96jYGh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFAFD1F000DA;
	Fri, 18 Dec 2026 19:24:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621858;
	bh=/sRQlbYn2gPY1R2Z1l8yFRYlAT2eWkSLsNfgMbZGsps=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Pe96jYGh3e66Qo/7wgCiiXJjIf9e9Q1Ou5QYh+x6MVvl8M8pSe0Z8Gx0niO2ysU+4
	 PRVN7fDOZj9NUQVvBrg0+Yag/fSrSouitPsUXy/lUxcMfIlj/ay72rdELCgc2KwUW9
	 s37gO7BaX/FmrqvXs58/zmldw4fWpK14AAvZczBLzdAWYWAkYKSUxnAGzgt1QLcnPz
	 9DmBFLZNFBuWxEmQGN+Nj4mzMnQsCZsvJOX3NZXP7few7AQCREsFQav0q+4L9JcnKL
	 Ehx+S7Hzsyu+OtnMqqctkl1GS0Sq1VPSpAmt/qCmyGp0ohCXdggCJzBR908EzQ6WON
	 rJMWtJvA6DEAQ==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:17:02 +0100
Subject: [PATCH RFC 64/83] pipe: bound what is copied under one lock hold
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-64-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=7071; i=brauner@kernel.org;
 h=from:subject:message-id; bh=0nmA76E9HpRSXsJkmAJItdpnQIQi0PZdaCsSJDc+fMU=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYcFWqCPUPTAN63XaFWo/6FNq5QbMVnekhE5W
 WrqbpBYvpWJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWHBQAKCRCOsFbVPuyx
 LVs9D/4vsbREY/zhWYSThu80iGK4HoHrb5AonX36MmxKx87l7bk8hMP+Ju80iS4NkCP0Trd4Yf5
 6ugDGv9INnN5WwdaapG5DUNDv1iOVY8uDdUdQd6fsYKbnXcISoCwObznbaGl1brsNjC87i5NYfH
 QOQhX6w4lW60gvu7WK/jov5IdAOmmCcv9c/5qwh4feoWiP21m66tiOUamGDF5VcqV42uSdHiIqU
 0yeMbpyeIP5lTWG17+pfbvUPcAtpuq6VtI8wPEF27+ldIpO3TRQD5J9kDyiwUmc29Ktud6OE/d5
 mjLE19HZx1zfgNSQpBWhS3TrbUgp/omSNPE6lVE/vcu+L0jtPwde/fsDwFykK6mi5U4s7jYjoqV
 X145z6pmYhL2wksNHl5NFnTz2jA9qWh3oAQlp3SEBZYMuYthnYimaBOj8ya6bf3z9DPy6/9805O
 czm+mCIf3MQlfLSxMqUXFdfQD5oW8CxCEq1g/8o2l4324ncnOMVDvsJ7Qa/8LI5lz0zeSlY0aFs
 DHNUQYmYIc5c5hsK7uHaMnLE4OYPicgPKHckOUpmZ8+TniFLlhXK2WeKhYFOlxqjXnWqZ2O8ybc
 kSY6wrZLyEO9spluc6Sk7hK8upEGwLsFbEXONRz0jfIilwesFWUCqauwl4i6KjlRVz4gTlZ7U08
 cqTrfhe9h0PYGTw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Nothing sleeps with the pipe lock held anymore. But one lock hold can
still copy as much as the pipe holds. A read() or a vmsplice() to memory
copies whatever is in the pipe and a write() that fits copies all of its
pages. For a pipe of the default size that is 64 KiB. For the biggest
pipe an unprivileged user can have it is 1 MiB and for the biggest ring
it is 256 MiB. All other tasks that want the pipe wait for that.

So let's bound it. One lock hold copies up to 64 KiB. This is what a
pipe of the default size holds with 4 KiB pages so nothing changes for
such a pipe. With 64 KiB pages it holds 1 MiB. The pipe lock is going to
be a spinlock and a realtime task that shares the CPU with a copy of
1 MiB under it runs up to 43.9 us late in 99.9% of its wakeups. With
this bound it's 6.5 us. That's why we use the same bound on every page
size. A write() into a bigger pipe whose first bytes go behind the data
in the last buffer can be over that by less than a page.

A read() or a vmsplice() to memory that has copied that much goes on
like after a page fault. We claim a batch of buffers, copy them without
the pipe lock and remove what was copied in one go. The claimed buffers
can't go anywhere in the meantime and other readers wait like they do
behind a read that takes a page fault. Similar to such a read the call
only takes what the pipe holds at that point.

A write() that has space for more than that goes on like after a page
fault as well. We reserve the space, copy into new pages without the
pipe lock and add them in one go. A write that fits still goes in as a
whole unless it has more than PIPE_HOLD_BUFS pages. vmsplice() into a
pipe doesn't copy. It links up to PIPE_HOLD_BUFS pages.

Note that this is a user-visible change:

- Others see the space that a write() of more than 64 KiB reserved as
  taken while it copies. They wait for space or get -EAGAIN. Currently,
  they sleep on the pipe lock for that time.
- Nothing of such a write is in the pipe until all of it is copied. A
  write that is throttled by memory.high of its cgroup while it
  allocates leaves readers and poll() without data for that long.
  Currently, it is throttled once the data is in the pipe.
- Others find the data claimed while a read() of more than 64 KiB copies
  its batches. They wait in order or get -EAGAIN. Currently, they sleep
  on the pipe lock for that time.
- A read() takes the pipe lock again for each batch after the first
  64 KiB.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c   | 26 ++++++++++++++++++--------
 fs/pipe.h   |  4 ++++
 fs/splice.c |  8 ++++++--
 3 files changed, 28 insertions(+), 10 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index e5758b750c61..8b12f7cf8489 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -1037,11 +1037,12 @@ anon_pipe_read(struct kiocb *iocb, struct iov_iter *to)
 
 			/*
 			 * We don't take page faults and don't wait for the
-			 * buffer to be confirmed with the pipe locked. Memory
-			 * that needed a page fault once likely needs more so we
-			 * don't even try then.
+			 * buffer to be confirmed with the pipe locked, and we
+			 * copy up to PIPE_HOLD_BYTES. Memory that needed a page
+			 * fault once likely needs more so we don't even try
+			 * then.
 			 */
-			if (likely(!rd.unlocked &&
+			if (likely(!rd.unlocked && rd.ret < PIPE_HOLD_BYTES &&
 				   !pipe_buf_try_confirm(pipe, buf)))
 				written = pipe_buf_copy_nofault(buf, chars, to);
 			if (unlikely(written < chars)) {
@@ -1253,8 +1254,9 @@ static bool anon_pipe_add_merge(struct pipe_inode_info *pipe, struct file *filp,
  * to @mbuf, the last buffer, and the rest into pages of the pool. If the pool
  * runs out we allocate the pages here, without sleeping. We copy with page
  * faults disabled and no one sees the new buffers before the head is stored at
- * the end. Returns false if the memory needs a page fault or a page can't be
- * had without sleeping. Nothing went in then.
+ * the end. Returns false if the memory needs a page fault, a page can't be had
+ * without sleeping or more than PIPE_HOLD_BYTES of the write would fit. Nothing
+ * went in then.
  */
 static __always_inline bool anon_pipe_write_locked(struct pipe_write_state *wr,
 						   struct pipe_buffer *mbuf,
@@ -1265,6 +1267,14 @@ static __always_inline bool anon_pipe_write_locked(struct pipe_write_state *wr,
 	unsigned int head = pipe->head;
 	size_t copied, len, bytes = 0;
 
+	/*
+	 * If more than PIPE_HOLD_BYTES of the write would fit don't copy it
+	 * with the pipe locked. It goes by reservation.
+	 */
+	if (unlikely(iov_iter_count(from) > PIPE_HOLD_BYTES) &&
+	    pipe_free_slots(pipe) > PIPE_HOLD_BYTES / PAGE_SIZE)
+		return false;
+
 	if (mbuf) {
 		bytes = copy_folio_from_iter_atomic(page_folio(mbuf->page),
 						    mbuf->offset + mbuf->len,
@@ -1446,8 +1456,8 @@ static bool anon_pipe_write_commit(struct pipe_write_state *wr,
  * The write goes on without the pipe lock. We reserve the slots that the rest
  * needs, copy into our own pages and add them in one go, the first @merge bytes
  * to the last buffer if it still takes them. We do that for memory that needs a
- * page fault and for pages that can't be had without sleeping, after
- * anon_pipe_write_locked() put nothing in.
+ * page fault, for pages that can't be had without sleeping and for more than
+ * PIPE_HOLD_BYTES, after anon_pipe_write_locked() put nothing in.
  */
 static noinline int anon_pipe_write_unlocked(struct pipe_write_state *wr,
 					     size_t merge)
diff --git a/fs/pipe.h b/fs/pipe.h
index 403ba2d5d3b3..5022207025e1 100644
--- a/fs/pipe.h
+++ b/fs/pipe.h
@@ -3,6 +3,7 @@
 #define _FS_PIPE_H
 
 #include <linux/pipe_fs_i.h>
+#include <linux/sizes.h>
 #include <linux/uaccess.h>
 #include <linux/uio.h>
 
@@ -106,6 +107,9 @@ unsigned int pipe_copy_claimed(struct pipe_inode_info *pipe,
 			       struct iov_iter *to, int *error);
 void pipe_wake_writers(struct pipe_inode_info *pipe);
 
+/* The maximum that is copied under one lock hold, on every page size. */
+#define PIPE_HOLD_BYTES	SZ_64K
+
 /* The maximum number of slots that a reservation takes. */
 #define PIPE_HOLD_BUFS		256
 
diff --git a/fs/splice.c b/fs/splice.c
index 8f3120d6f9d8..6bba25a0968d 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -1812,8 +1812,12 @@ static int vmsplice_feed_user(struct pipe_inode_info *pipe,
 		if (!len)
 			return 0;
 
-		/* Memory that needed a page fault once likely needs more. */
-		if (likely(!unlocked && !pipe_buf_try_confirm(pipe, buf)))
+		/*
+		 * We copy up to PIPE_HOLD_BYTES with the pipe locked. Memory
+		 * that needed a page fault once likely needs more.
+		 */
+		if (likely(!unlocked && sd->num_spliced < PIPE_HOLD_BYTES &&
+			   !pipe_buf_try_confirm(pipe, buf)))
 			copied = pipe_buf_copy_nofault(buf, len, sd->u.data);
 		if (unlikely(copied < len)) {
 			/* Copy this buffer and more without the pipe lock. */

-- 
2.53.0

