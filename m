Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621791;
	b=y0USkb8MIah4w7EPpPQ4wUMj2OcuV3JM1wHJeCPAm7iqEjkFlshHxE8hUzIg0BV6MZ7J
	 aMoWkECNrfOCu21x1kh9TZav91zAA+6bs1LIZHf5HMzB3+icr+IfY3VxfJDy30nUyOPho
	 rmGrKPszou2NNAfl36pFk4fr7huZ4Uf78AZGI3C7xls5cV+WlwCJ9SrMd8rO2aOd6LpZh
	 Rl4RUNJBgQXPjY3tocH1xOjh/BxwjDMxsyOrC/zbm6EdpdyRA7Y1Z1ljPunfqhG3Xqm/E
	 0msuW2N9hj/ILTpKUXOB9FGyhsiDDzeg2rIzyxaFCaPv03H+ULyS1rywcYmGBvAoxjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621791;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=nEKsHiyHMxwtofjVA6hj5rqSeQ/IwsigVsD/78hCYHE=;
	b=ZMHeQ1E6c22kjU1SneLXB8Z4sK29eoEhR5vhv4WxfxwHZO+THc3jQbuK0nfs2jXazwH8
	 G5yFQ+tIwcFt6/I4Ky0OmKRcjXRwb8t+F0GWwJRh0WxGcK73cyhEVSOxHL0LHprZbEeP3
	 GdaiB89eZ2tPh0gIfIj5QgtYRNNyHNjXJUzD7rp8dgab0YlBPRw/NpCYnlh+2zyWpFCoV
	 Qxq9/j2bJkDjMwHpCj7dkqsMP+hHRkp5HEdk23h3ZvVd7kyMxDcZIlpej0yAW1m8yJxxS
	 85+5hdKM6gMyiD7nKuRdhzcQ8/a3Uh5X2NAl2FyOH7Im0TFJMwi0wQyagcLWBlp6ckQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P4oy6Hsu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE301606A33E;
	Fri, 18 Dec 2026 19:23:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P4oy6Hsu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F0771F000DB;
	Fri, 18 Dec 2026 19:23:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621791;
	bh=nEKsHiyHMxwtofjVA6hj5rqSeQ/IwsigVsD/78hCYHE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=P4oy6HsuqIhLHHCzAjgfbEqPSYyvJfQreDgipXfEp8cb8b9TXSikFYdRxqEMj9fxx
	 LoaipaLsM6L3agaS/aYUDQCylDQrAhm5U7Ojc2f7a+u6MFRBn1ilvpQBtX+8BhOLhN
	 0cD4ZxESr+42FZWV6uC2u4qMenxpv2vaPiVLXnwcjs8yDr0vLIjAJXswEa53N/hlgf
	 Dd9Kw8bn8NnggxvB6MP/SzPXd4BRvFsu874H+sTrKXZ9AjAOgVFWwmIBV/WYaviAtY
	 lw5kj2Y7R/zubXiNL8bgMGc6mseaCEWRPJs5Zq4ABSHiwnCRxqusp7tUIFUDBdkaEc
	 yFmEeC3U+Q+8g==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:48 +0100
Subject: [PATCH RFC 50/83] pipe: add anon_pipe_merge_buf()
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-50-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2214; i=brauner@kernel.org;
 h=from:subject:message-id; bh=KQCt+McpdBMLy2p/mx1Scj5+d6O117eTuPtdD8/YxNQ=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYbuHI1+o8D4J3ffpYyz135rQYSagMP6DKray
 rCQTYa/qY6JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWG7gAKCRCOsFbVPuyx
 LWiREAC6DJHBf6v2xwAmpmXH/hyNTWaGKvfhaFOxSlgjEcCYz7bd2N43o78YvXP5w/nbboV6E2v
 TvQaRqQEx8SwCovMhiwFT1zg6/qRN9qMp1dIi1BXrwThvnMHlbiwQ/S4QtPPQ8CK3sVIkqIKkzE
 N4QvGgeh2+cygJ/7hNWiR/f2Y6jxbkuX9dx/Tw7rNkgygH4pyqENwuAdHZC5ymWqMtYjxA/KzjR
 Jx7v5nRXWulX14MkMqzm0GDYxKWXlkqN5TXl6J32bTynff+ZLHT6iUC0dTD4luMF7QVXDILKLBa
 c9oEktZ7EV6J+GcEr7oQc9L1br5erW6Upxzr17oOMP/4MBru75TbIRj8tJycMuuOGTXSNHkJSil
 EdDUObZaBOrCq1dzkgi0W9Upe/YBjFE4cq1bpLf/F7y54/CPTzlA3Kalnp31IKuYsWbA3mkg8Bu
 ktEJ/ktMUfytoaJ8lAR4MVCVn+vlRJiDgFY5FfcsslpSTr1e56NL9pKsqgsD3yShHifEsaZAdOL
 o6b4QtNFXxLRcBa/2KBGiTOnjGGLdjpWyJ2KofnefX3fW+RMSdOLGiQv4w9+OePPwlI/itRJKgl
 v+lKES0eK7ZvMg/5NiDzdXHVCPWoSxdfeBQ0UXKVpr+vnxNIL94MOTMupBwB2HKJtD3vdOu/0Xp
 0PXE47x0vJlEYSg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Split out the check whether the last buffer of the pipe takes the first
bytes of a write into a helper. The next patch needs it in a second
place, for a write that looks at the pipe again after it copied without
the pipe lock.

The helper also confirms the buffer. A write used to fail if that
failed. Now the bytes go into their own buffer. That doesn't matter as
only the buffers of write() itself can be added to and they have no
->confirm().

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c | 27 ++++++++++++++++++---------
 1 file changed, 18 insertions(+), 9 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index c94fedcd1d67..ac388526c8ed 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -1162,6 +1162,19 @@ static inline void anon_pipe_buf_init(struct pipe_buffer *buf, struct file *filp
 	buf->len = len;
 }
 
+/* The last buffer of @pipe, which isn't empty, if it takes @len more bytes. */
+static struct pipe_buffer *
+anon_pipe_merge_buf(struct pipe_inode_info *pipe, size_t len)
+{
+	struct pipe_buffer *buf = pipe_buf(pipe, pipe->head - 1);
+
+	if (!(buf->flags & PIPE_BUF_FLAG_CAN_MERGE) ||
+	    buf->offset + buf->len + len > PAGE_SIZE ||
+	    pipe_buf_confirm(pipe, buf))
+		return NULL;
+	return buf;
+}
+
 static ssize_t
 anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 {
@@ -1221,16 +1234,12 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 	wr.was_empty = pipe_empty(head, pipe->tail);
 	chars = total_len & (PAGE_SIZE-1);
 	if (chars && !wr.was_empty) {
-		struct pipe_buffer *buf = pipe_buf(pipe, head - 1);
-		int offset = buf->offset + buf->len;
-
-		if ((buf->flags & PIPE_BUF_FLAG_CAN_MERGE) &&
-		    offset + chars <= PAGE_SIZE) {
-			wr.ret = pipe_buf_confirm(pipe, buf);
-			if (wr.ret)
-				goto out;
+		struct pipe_buffer *buf = anon_pipe_merge_buf(pipe, chars);
 
-			wr.ret = copy_page_from_iter(buf->page, offset, chars, from);
+		if (buf) {
+			wr.ret = copy_page_from_iter(buf->page,
+						     buf->offset + buf->len,
+						     chars, from);
 			if (unlikely(wr.ret < chars)) {
 				wr.ret = -EFAULT;
 				goto out;

-- 
2.53.0

