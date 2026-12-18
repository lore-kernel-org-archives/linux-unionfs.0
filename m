Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621777;
	b=p/8xy/3nBCsOkVGz2vcPm3VSsJxuewFJ1Xk7JgEClnNJ7k4blnOZQNlc1acVyXqw/sj2
	 9SNzSWh3XaxsOy8bk+7UZZlmpJ9iYOvEB2Mlikz3qZNcGeTH/qbBKS0X1Yi2Vay8z3Hah
	 1/rQ3jkyFlJNZTX24xC9OHHD7cVpEzjNHZ3edEJ0mDstpEWHgExSXQU/eNwWHT/fH91nP
	 qT7oBUrR0vkUio/hbh+U36MLU5uzhZbaQ6lCxWm6KFt3LFFvx9npMnPzPNrz6geDmLx0c
	 AlV2m7c3TIg99ginFIcBV5sNyeQT4RqxM7P5elmDwD4dr/HdT9XhwErlhw5GZzTf1fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621777;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=0+cP9Foe1wooILRz9I7VlBVPY4LCIB6hqcBo76mPTDM=;
	b=rlPshaa5zc2OxynHjsc65bYAi8+f6IjVEMpl1784viPXbQwXr/A5HLF8jSWj0IyYxz+w
	 0OGXGTAY1YDs6wSd5hzYR5omLPATCXZ4elUsQgWrAz0Xi0HiEeFHi8LGNvg4SOzhdULXP
	 LfVhVi+vTYTrkXCjilTd2gF3Gap7BakMJA7Mlba83AVWvkKU/8WKrFhsCdYGUiL9d3pxN
	 4S49CMjj7b5drpdCnXI+bWofPmo/HO2KRKeKMQeCfzvjVW6mkLqqotGchPFMQFTz7q2U8
	 7e6hR6MWyVhBtBRWFkW90h0Gv3v8bkxR9540UI67Pf9TfHKZBdTiuqiMG49bu5J11fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KpI6ACCG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94735606AABA;
	Fri, 18 Dec 2026 19:22:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KpI6ACCG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DC751F000DA;
	Fri, 18 Dec 2026 19:22:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621777;
	bh=0+cP9Foe1wooILRz9I7VlBVPY4LCIB6hqcBo76mPTDM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=KpI6ACCGaRgLlqQwYYpaeUdv6MyIEDjAVbaC1Qhf2ly4gORoA06+bnADTiOz4jLrR
	 jtz1NULvwdg9f4vaxMm0KOaZQFpWhzXiU5lXt6VdAb29XYhOnaNnjLGTT2F5sChwe/
	 4tn61NSojFlZ7kMrbQBAMnT7Kj2u1OEkyG9TuUir9xgPnwoZpXy8utCdOdT5pJ4y64
	 BFBg+6U1+og2AeL8FvG7PJNBJnvacas5DKkaf4DwGca9m69GoAzw8EyZThaIA/tBIu
	 rdFAwXfU2j+yx+vTmIwVGueWTkBeOBe+OAua4tYLUcUh7RjLVF1DFf3+1WNL4uM9C4
	 mKIPejPul5GZg==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:45 +0100
Subject: [PATCH RFC 47/83] pipe: add anon_pipe_buf_init()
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-47-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1896; i=brauner@kernel.org;
 h=from:subject:message-id; bh=OZ4HZIpy/AgN5a/HRllJQu12E66N1Ot6quSdQKTr6rE=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYbqHFCxXA83D+I5BSrnKZDytA0Ex3+nfIixi
 HJx5HFshzyJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWG6gAKCRCOsFbVPuyx
 LbWiD/9Bv9RFL+PYEaTNnfYMogKMXPgWC/UI9IxXV0c77hw8jGhN6Rh0Xq3mTfumChbsmPZCl2z
 Crx+2aZQLHmFPRqAGffSulkY9gSa6k7Ije7PsCd9HOgQzegWsT8P4hx6UItqtyfqvbH2IDhQ7W9
 0eMPQz33pquUrCZtoKt+JugCo8O3oqqOK4s5ahrZWYZfd50eqjuEXknTOhd/yo48aj8diQ5fyJy
 vwJDOO/M72I5qtW6WTlppzY9+SFXsJBBKKLm/ziWHaZbKEq9XlfXiDG3xVyaz4tMaE3kdLn/onT
 v0Moj8kcVduyCtvFvkGYDWIoMrxHBnYLyfTc1IDbIjwYH0LvCucISJIjcR5St3eP2s6449t0ze1
 5OP6QfqsQdPGtJDt1su07nBcITtMpvUOaKcCZBkhrXXTJAifJ5f+3yR7FR6QPukZQ8BpRlJnLRW
 g/iD3SXiqTH0Cip+8odYgll3IWzlEUxffukQCWxLI9JZ9R7BpPpbbIdIyk0gH9fEF8jZvlFiH4Y
 0bG9ZrS6Bew4CQW21oR+qiIGo509PEv6rBLsAWyqbjPWuA7oRihQlBcNFrHRJmvngz6TNtCt7hE
 ZYZDPwjuCeK4vdU8h3/nkuhrepSDn2XxYq2iqONsw9rjW89DYtIm7AClwUiU1pgXdqwEJc9GslC
 R29dPlwj9seMc1g==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Split out initializing the pipe buffer for a page of a write into a tiny
helper. We will use it in later patches for writes that copy into their
pages without the pipe lock and only add them to the pipe afterwards.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c | 25 ++++++++++++++-----------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index 171f22201127..3bd1863c1cbf 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -1140,6 +1140,19 @@ static bool anon_pipe_no_readers(const struct pipe_inode_info *pipe,
 	return true;
 }
 
+static inline void anon_pipe_buf_init(struct pipe_buffer *buf, struct file *filp,
+				      struct page *page, size_t len)
+{
+	buf->page = page;
+	buf->ops = &anon_pipe_buf_ops;
+	buf->offset = 0;
+	if (is_packetized(filp))
+		buf->flags = PIPE_BUF_FLAG_PACKET;
+	else
+		buf->flags = PIPE_BUF_FLAG_CAN_MERGE;
+	buf->len = len;
+}
+
 static ssize_t
 anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 {
@@ -1216,7 +1229,6 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 	for (;;) {
 		head = pipe->head;
 		if (!pipe_full(head, pipe->tail, pipe->max_usage)) {
-			struct pipe_buffer *buf;
 			struct page *page;
 			size_t len;
 			int copied;
@@ -1239,16 +1251,7 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 
 			pipe->head = head + 1;
 			/* Insert it into the buffer array */
-			buf = pipe_buf(pipe, head);
-			buf->page = page;
-			buf->ops = &anon_pipe_buf_ops;
-			buf->offset = 0;
-			if (is_packetized(filp))
-				buf->flags = PIPE_BUF_FLAG_PACKET;
-			else
-				buf->flags = PIPE_BUF_FLAG_CAN_MERGE;
-
-			buf->len = copied;
+			anon_pipe_buf_init(pipe_buf(pipe, head), filp, page, copied);
 			ret += copied;
 
 			if (!iov_iter_count(from))

-- 
2.53.0

