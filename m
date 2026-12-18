Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621816;
	b=ueptnAqA/nGiO0CFhqT6wmY6XFwGwXpOgv5+0wuNPk5zTdbx6ti95V8KrOlhKla3K0vr
	 s2jNIqCFdXlt5nXtpJd0NNspWpVghTUj9ZMWeBNCwvzvWz187QKPSnbdx03PDwJuIGfUx
	 RSDrCK/4HBc6xs+o7GtZ515xhHKdDWvhkE7j3AsVLHcT2xJHVelX3V7wI0aQSrUWgSa2D
	 gAE0otwa7cBO8w/qgjjIGB3xkDCSr/oIWlZ0YHgVBxxqrWVrEw6IBrxJHQpaZJH7DHedI
	 s0kzR0ITv37kDk/VaHfz2sSJ1fV/+0Vmdi8AYbTqEEM82fXO7WlYqiwvs31FP8jb9Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621816;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=x63hEo52RXWFHZgFnXOeIoniqhmceZVHwQbpH6XqQAg=;
	b=I+29pReNISxM+yW7rTvM8dKG9brgJL8KOFZO8JzerK+F1Xrm58U6f69tw5EUKd3tBgxq
	 fBHVS1d7wTgIAFWzKGMg0zHSJBN2k+KiQIPwTJXNL2dkIZKfEme5Q0GlwoWr5uNC28JE5
	 uARdOC1ataBjriXhI/RlUIRUI8iGD7BBZrf5y3n9B5AQzXMH2NOx8JYdqbuSUyxWBGbvb
	 1qw2TfTe1hWvYWUE2vvILFE4szEJpE49e+m7jiJoFGdorREZPfzzafE7N7+LvvpH3alob
	 7MnzfkApPHUvLBoUqwSI6ssNb9yKZYaBeG/87L4APn5J7+s8J1mkUADLSZC/iBXGchg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GrOoLawq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03362606B7CF;
	Fri, 18 Dec 2026 19:23:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GrOoLawq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 533441F000D9;
	Fri, 18 Dec 2026 19:23:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621815;
	bh=x63hEo52RXWFHZgFnXOeIoniqhmceZVHwQbpH6XqQAg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=GrOoLawqSxXH65LzekF1fWYd1w8Qz32sxQN5NVDeytyr5MFNnrsgH3K2w+7IDDfbL
	 DxN3cHp2vUzTskCRhDYl85tbDL1GvoBipy/yXP5dd+fsrIbQod/bBPSLRhGWkvs6e7
	 ThkEzgHteWyKc+hDvvUbHjB/+g0QyB49+xQ8qa/FrCNhNtWdbDHgkb8OCqApZxn/zh
	 RdiyuTN/uPjOIbTQSdLOgjPb4amhKcHXA1kni56Xc+V1g5w2a/jtBjIJvtd/k/fYb3
	 7LD1yZU8CbdQeknrvgWEGx88MitpNQVc7856g5BsLRihJGZUqiPEzheVTiu8ixmgty
	 CNnpZKFRHXtLA==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:53 +0100
Subject: [PATCH RFC 55/83] splice: add splice_batch_fill()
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-55-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6805; i=brauner@kernel.org;
 h=from:subject:message-id; bh=n8Wy4rmUPOc+HPAGLprA/loRMmDNdH9HY2x3Ad1855A=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYb3mVCl+jYDc5RD06IB0AELNPcl0eabgRugP
 f/LslOTTFSJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWG9wAKCRCOsFbVPuyx
 LSTxEACVymjMwTJSAeLsC9GQRDNlQmZfMF5fQOxwy6cPpFnch4WTClqSNZoqVesuMV12lZYaKpw
 bgSZUu9Ry8jCZ/Kxy0HVIxXB3kWrbnFWdQOANKoo43o5JW/AjYKp120p/3O7UjvJNzlAWqCKB5j
 CInsmHckCXdY/L4YShFsNBtm8ygVs1GMBElNohNc+4pG4EibuBNqfEWGY47Xq4bw5UOgoh6WAPn
 3jEuUAmK5wBeYz6RyA2EVJxa5XxT1kn6pbVVO8QLzGAkrfPY34kN5yGglo/H1uuQkMdIoEEu82d
 RVcpWUDJFBmBDiQjjAGtfS48wAh57alAcqf4mIAczX9WzAY0i475422PFT9FwQCBpIFaTuDQyho
 n+J1OB09WZvG98Sa2NkhwofgcWfHqe0iKXLiDJeBac+n/76Dy0ailuozLaM0+jl9mi1Y93mdPZO
 6qR1KSjvhDJoU8HjWQF/B7cip1KvnxKxc+VI/f35HViZiv1xew7r5S3pcJ38b/5bz8VUfzquB/F
 6oJMKUWbeQrpFuzarJz/TDaVIqveSXkgSNgCqK6qrCsqA9zhO00WzfkWu+5DsYbSyjwbQxynt4m
 NRYQlidOKxq1ZVWMxM3Mz5GsEe2WsPL2Z2tcW5RPe84OiwDamN7FkeWubI/N7Jqf3+xPF8L/DqV
 AEBJiL06NLaXKaQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

iter_file_splice_write() and splice_to_socket() both collect the buffers
at the tail of the pipe in a bio_vec array before they write them out.
They collect them up to where the splice ends, as many as the array has
space for and as many bytes as the splice still wants, and skip the
buffers that hold no data. Add splice_batch_fill() for that and a struct
splice_batch that has the number of segments, their bytes and where the
batch ends.

Both confirm every buffer while they collect them. If that fails
iter_file_splice_write() gives up and splice_to_socket() still sends
the buffers before that one. That stays as it is here. The next patch
changes how buffers are confirmed for both of them.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/splice.c | 132 ++++++++++++++++++++++++++++++------------------------------
 1 file changed, 66 insertions(+), 66 deletions(-)

diff --git a/fs/splice.c b/fs/splice.c
index 2a92b3463e4d..5d8192b6f006 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -618,6 +618,51 @@ ssize_t splice_from_pipe(struct pipe_inode_info *pipe, struct file *out,
 	return ret;
 }
 
+/* The buffers at the tail of a pipe that a splice writes out in one go. */
+struct splice_batch {
+	unsigned int nr;	/* segments */
+	unsigned int tail;	/* behind the last buffer */
+	size_t len;		/* bytes in the segments */
+};
+
+/*
+ * Note in @bvec what the buffers at the tail of @pipe hold, for a write of up
+ * to @sd->total_len bytes that ends at @sd->end. We take up to @max segments
+ * and skip zero-length buffers. Returns the error of a buffer that can't be
+ * confirmed. @b has the buffers before that one in that case.
+ */
+static __always_inline int
+splice_batch_fill(struct pipe_inode_info *pipe, const struct splice_desc *sd,
+		  struct splice_batch *b, struct bio_vec *bvec,
+		  unsigned int max)
+{
+	unsigned int tail = pipe->tail, n;
+	size_t left = sd->total_len;
+	int ret = 0;
+
+	for (n = 0; !pipe_empty(sd->end, tail) && left && n < max; tail++) {
+		struct pipe_buffer *buf = pipe_buf(pipe, tail);
+		size_t this_len = buf->len;
+
+		/* zero-length bvecs are not supported, skip them */
+		if (!this_len)
+			continue;
+		this_len = min(this_len, left);
+
+		ret = pipe_buf_confirm(pipe, buf);
+		if (unlikely(ret))
+			break;
+
+		bvec_set_page(&bvec[n], buf->page, this_len, buf->offset);
+		left -= this_len;
+		n++;
+	}
+	b->nr = n;
+	b->tail = tail;
+	b->len = sd->total_len - left;
+	return ret;
+}
+
 /**
  * iter_file_splice_write - splice data from a pipe to a file
  * @pipe:	pipe info
@@ -657,11 +702,9 @@ iter_file_splice_write(struct pipe_inode_info *pipe, struct file *out,
 
 	splice_from_pipe_begin(&sd);
 	while (sd.total_len) {
+		struct splice_batch b;
 		struct kiocb kiocb;
 		struct iov_iter from;
-		unsigned int head, tail;
-		size_t left;
-		int n;
 
 		ret = splice_from_pipe_next(pipe, &sd);
 		if (ret <= 0)
@@ -677,34 +720,15 @@ iter_file_splice_write(struct pipe_inode_info *pipe, struct file *out,
 			}
 		}
 
-		head = sd.end;
-		tail = pipe->tail;
-
 		/* build the vector */
-		left = sd.total_len;
-		for (n = 0; !pipe_empty(head, tail) && left && n < nbufs; tail++) {
-			struct pipe_buffer *buf = pipe_buf(pipe, tail);
-			size_t this_len = buf->len;
-
-			/* zero-length bvecs are not supported, skip them */
-			if (!this_len)
-				continue;
-			this_len = min(this_len, left);
-
-			ret = pipe_buf_confirm(pipe, buf);
-			if (unlikely(ret)) {
-				if (ret == -ENODATA)
-					ret = 0;
-				goto done;
-			}
-
-			bvec_set_page(&array[n], buf->page, this_len,
-				      buf->offset);
-			left -= this_len;
-			n++;
+		ret = splice_batch_fill(pipe, &sd, &b, array, nbufs);
+		if (unlikely(ret)) {
+			if (ret == -ENODATA)
+				ret = 0;
+			goto done;
 		}
 
-		iov_iter_bvec(&from, ITER_SOURCE, array, n, sd.total_len - left);
+		iov_iter_bvec(&from, ITER_SOURCE, array, b.nr, b.len);
 		init_sync_kiocb(&kiocb, out);
 		kiocb.ki_pos = sd.pos;
 
@@ -712,7 +736,7 @@ iter_file_splice_write(struct pipe_inode_info *pipe, struct file *out,
 		 * The write can take a long time so don't keep the pipe locked
 		 * for it.
 		 */
-		pipe_claim(pipe, tail - pipe->tail);
+		pipe_claim(pipe, b.tail - pipe->tail);
 		splice_unlock(pipe, &sd);
 		ret = out->f_op->write_iter(&kiocb, &from);
 		pipe_lock(pipe);
@@ -722,11 +746,11 @@ iter_file_splice_write(struct pipe_inode_info *pipe, struct file *out,
 			pipe_unclaim(pipe);
 			break;
 		}
-		if (unlikely(ret > sd.total_len - left)) {
+		if (unlikely(ret > b.len)) {
 			WARN_ONCE(1,
 				  "Splice Exceeded! ret=%zd tot=%zu left=%zu\n",
-				  ret, sd.total_len, left);
-			ret = sd.total_len - left;
+				  ret, sd.total_len, sd.total_len - b.len);
+			ret = b.len;
 		}
 
 		sd.num_spliced += ret;
@@ -782,59 +806,35 @@ ssize_t splice_to_socket(struct pipe_inode_info *pipe, struct file *out,
 
 	splice_from_pipe_begin(&sd);
 	while (sd.total_len) {
-		unsigned int tail, bc = 0;
-		size_t remain = sd.total_len;
+		struct splice_batch b;
 
 		ret = splice_from_pipe_next(pipe, &sd);
 		if (ret <= 0)
 			break;
 
-		tail = pipe->tail;
-
-		while (!pipe_empty(sd.end, tail)) {
-			struct pipe_buffer *buf = pipe_buf(pipe, tail);
-			size_t seg;
-
-			if (!buf->len) {
-				tail++;
-				continue;
-			}
-
-			seg = min_t(size_t, remain, buf->len);
-
-			ret = pipe_buf_confirm(pipe, buf);
-			if (unlikely(ret)) {
-				if (ret == -ENODATA)
-					ret = 0;
-				break;
-			}
-
-			bvec_set_page(&bvec[bc++], buf->page, seg, buf->offset);
-			remain -= seg;
-			tail++;
-			if (remain == 0 || bc >= ARRAY_SIZE(bvec))
-				break;
-		}
-
-		if (!bc)
+		/* What comes before a buffer that can't be confirmed is sent. */
+		ret = splice_batch_fill(pipe, &sd, &b, bvec, ARRAY_SIZE(bvec));
+		if (!b.nr) {
+			if (ret == -ENODATA)
+				ret = 0;
 			break;
+		}
 
 		msg.msg_flags = MSG_SPLICE_PAGES;
 		if (flags & SPLICE_F_MORE)
 			msg.msg_flags |= MSG_MORE;
-		if (remain && pipe_occupancy(sd.end, tail) > 0)
+		if (b.len < sd.total_len && pipe_occupancy(sd.end, b.tail) > 0)
 			msg.msg_flags |= MSG_MORE;
 		if (out->f_flags & O_NONBLOCK)
 			msg.msg_flags |= MSG_DONTWAIT;
 
-		iov_iter_bvec(&msg.msg_iter, ITER_SOURCE, bvec, bc,
-			      sd.total_len - remain);
+		iov_iter_bvec(&msg.msg_iter, ITER_SOURCE, bvec, b.nr, b.len);
 
 		/*
 		 * The socket can take a long time so don't keep the pipe locked
 		 * for it.
 		 */
-		pipe_claim(pipe, tail - pipe->tail);
+		pipe_claim(pipe, b.tail - pipe->tail);
 		splice_unlock(pipe, &sd);
 		ret = sock_sendmsg(sock, &msg);
 		pipe_lock(pipe);

-- 
2.53.0

