Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621782;
	b=QUcWCPHzNmARfTt0LNoaqbY2j0qlJiN4moiVw8CIgQ+V33rMd/26IqRCW09q7kwsxNAm
	 Hq59T8ZAufkNzAJ7VBXv1Sxr61GJozlpE/ARW2tirX80gBdbG6EXKwTVYxm+tkSiobOjc
	 XaHvtDqYeZYDomDN3LUUSeHCphopRtCxeGFLSoyO4ggPopq73siCE2IhN9bDNTQm6zHLO
	 HaWM/QmcpVDdYg49wC5Hkl1Tjg1Hhmun/GjMOyVIF08fwBoesG+HC4RC70ImKkDWRyj5P
	 nOD/mmwZyDsCNl2lZ70LH8h4iudwZYsmyQYJiM6j7hAWIvJyFaT5b0mymkdOf4grtEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621782;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=pS8jP0FtH/aMX2870/sa64sWITPDaQ2A4UqbyMW8AG4=;
	b=MhJyhP6JpQ1H3Xwi5NkmmF7ZZ6gVXQQ+g0fTrlzi/pokO2Q74fhN2uFEBVYkkJS2qpq0
	 rVYCxF6yKWaD8GJCrAj57K9JXhj+ueeP0PaFb4oPIGmIpIWhdhNmyTLXSKb8xknxmyNDq
	 w+TQFWQ2r2ejIrxL/YDxO4GlAk38F41x235coMWavQ9PsTfasRBNaS+vxs9r+iA2IxR4L
	 DPz4jSdp1TokL7O9+R1Pb/y6ITqIc0FWSBVCyzpd19dxDQSwd+Z4vp8nr5cJFH9vgdMW1
	 yotan6Rjl9KwZ3j335EO9fLSnxKncSbdYo1LfR9mTvCMJR2mFpjUtcR9ce2jYdWJwjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A9V3XeQL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D07E606A68B;
	Fri, 18 Dec 2026 19:23:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A9V3XeQL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA8F91F000DA;
	Fri, 18 Dec 2026 19:22:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621782;
	bh=pS8jP0FtH/aMX2870/sa64sWITPDaQ2A4UqbyMW8AG4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=A9V3XeQLWnSh0PUX9/2kpgTNP8+H+Q4ofu2zeino1wEDnTIEna5btvhqEOGsAMJD6
	 ciqc1r67G29fpnEBQU083227ZxEEa4ni72tP8+QK/KIYDKlxUB5v77adHz6KIOPNjF
	 f0bclXYUw1YT+x9bDwskirkb9zbcFZ/gwMDMaisXWu9KcBVhvXI/TCthxRGvhZ658H
	 G0cbooItJeYzsjZdw8Q/8E1gSkthU1Tw81kVACjx8pURrfFgCJp88aqPtu6hQdwAm4
	 16/VP1NN+Cbz+kyiY3UtaWPKbyk8M3IoQ7Rg+UabkJ4FvTImnMPWWRnAdHOKMXV/Ox
	 kcfuz9/dyxhTw==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:46 +0100
Subject: [PATCH RFC 48/83] pipe: add the buffers of a write once per lock
 hold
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-48-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3260; i=brauner@kernel.org;
 h=from:subject:message-id; bh=UrFT4NAAQgRO9FQheo1i7JVR724R+aa+75rv1+m3+48=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYbrdEsqvl9YzsCcP+Om4rIBP7KhJBQ6oA1aR
 JEWTwCUV/qJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWG6wAKCRCOsFbVPuyx
 LToOD/9NpwCW2MQK9fJODwVZBndqt4e4tMJJKqBtlTvX+ocz8AnKz3JKI3wa8tl92icMD9bClFU
 ET7OAxGs9912Vn/iqI0goey59FY0q/Xf7WMSW+gRE/ooEs7XBvkOZ81h1JD1azgQu7Ouau+tTZp
 rEhrE53OPyfpKAiI2LlnLaqEkq4AneV0qzQWBFHz56W3qPdHd0dJWZxMgUMGawWnsWpQ6LjwLLy
 ZviSzBtciHdP5XiLpKugadZclt3vyEQzKRQRB18woDHOhGV1i60bXPAn+UO8e5MzkzZ6dFen5Wc
 xtxGH5QZfIVFxIwZ5o4ptijWhW7PlV47nINTFvrDSzxx72bO3eFz0e3MS7qTbNrnPJ9KeMPuGVZ
 OBVzTt5RJIZGrTIDuR8SlrE9Kb1hagQBBDM5b4hRtrDF75NCMsNC7+YN3s+Wun+Iifqy0kNG9ql
 ac6GVDvGPuVzJe/1BXYUsc680iOZh99ARynTi3owT+M6yiiN0NtvqKifF/Hz5kWa0qylAm/CB5Q
 gzv+DSj+7ulqEvlFYx3DI0tgx7DCjME9Szy9ugFCSEtrP9cUg1ECjlR/McgTBNqpz1vD5K+0mJw
 Zgt6DZlBODvtxl2FQu1c6/9tsSjH+oBwUsdLhjseXqr4LxQtTlOuWTWQ+y5qKXtNmGzkIBKLxKs
 +ZPTDbq0vyodhLw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

anon_pipe_write() stores the new head of the pipe for every page that it
adds. No one can take anything out of the pipe before the write drops
the pipe lock. All that the early store does is let poll() and the wait
conditions, which look at the head without the pipe lock, see buffers
that can't be read yet.

Keep the head in a local variable and store it when the write is done or
has to wait for space.

This is in preparation for a write that has to drop the pipe lock in the
middle and must not have shown anything of itself at that point.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index 3bd1863c1cbf..10ff77395a3d 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -1183,6 +1183,12 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 
 	anon_pipe_prefill_and_lock(pipe, total_len);
 
+	/*
+	 * The buffers we add are only seen once @head is stored in the pipe.
+	 * That is done when we are through or have to wait for space.
+	 */
+	head = pipe->head;
+
 	/*
 	 * We look for readers now and after each wait for space. If the last
 	 * reader goes away while we copy we still finish a write that there is
@@ -1201,7 +1207,6 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 	 * page-aligns the rest of the writes for large writes
 	 * spanning multiple pages.
 	 */
-	head = pipe->head;
 	was_empty = pipe_empty(head, pipe->tail);
 	chars = total_len & (PAGE_SIZE-1);
 	if (chars && !was_empty) {
@@ -1227,7 +1232,6 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 	}
 
 	for (;;) {
-		head = pipe->head;
 		if (!pipe_full(head, pipe->tail, pipe->max_usage)) {
 			struct page *page;
 			size_t len;
@@ -1249,9 +1253,8 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 				break;
 			}
 
-			pipe->head = head + 1;
-			/* Insert it into the buffer array */
 			anon_pipe_buf_init(pipe_buf(pipe, head), filp, page, copied);
+			head++;
 			ret += copied;
 
 			if (!iov_iter_count(from))
@@ -1260,6 +1263,9 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 			continue;
 		}
 
+		/* What went in so far can be read while we wait. */
+		pipe->head = head;
+
 		/* Wait for buffer space to become available. */
 		if ((filp->f_flags & O_NONBLOCK) ||
 		    (iocb->ki_flags & IOCB_NOWAIT)) {
@@ -1289,7 +1295,8 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 		/* Top up what the reads that made space left in the pool. */
 		anon_pipe_prefill_and_lock(pipe, iov_iter_count(from));
 		pipe->space_waiters--;
-		was_empty = pipe_is_empty(pipe);
+		head = pipe->head;
+		was_empty = pipe_empty(head, pipe->tail);
 		wake_next_writer = true;
 		if (anon_pipe_no_readers(pipe, iocb)) {
 			if (!ret)
@@ -1298,6 +1305,12 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 		}
 	}
 out:
+	/*
+	 * A merge needs no new head so keep the cacheline of head and tail
+	 * clean.
+	 */
+	if (head != pipe->head)
+		pipe->head = head;
 	if (pipe_is_full(pipe))
 		wake_next_writer = false;
 	anon_pipe_trim_and_unlock(pipe);

-- 
2.53.0

