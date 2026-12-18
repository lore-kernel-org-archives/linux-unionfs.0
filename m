Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621758;
	b=gVsTwgHdne/WaNkhzDt4nFcX2ab6sjbSCeHNSEtX+cfxTS45hu1uKeKJ/sp2a9duSs4F
	 MzWHEXfvMPe4I2gQ+NG3XnTWjvfs/KlZjHLWGQdkywOwsCAdA75EZqaCxRtb48EyGMaz9
	 Jf0risCYLqPBDGt3v1pIJPCd7JFxqVCzaupykxn0d2K5sczrmYYskWwWIdYT7VTz0rtog
	 WTVTtQDyNtWYET6hiPN3RjWNmzCJ6Vg4vnamyjtKjUQMYzXpR39L1YFVZWe39Mc0pseTa
	 P+j4H15TDiU05JR/qj1DKERyd2W7Ckyodj5uLvGhj4AlqYUAx3TNxpHkDoAy9FRDAIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621758;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=k4C/5xsSQJFrx5pXdIxvJ4iUhqO6S0QrYsIqo9MKFTc=;
	b=Ulv+NH55fRe2nRURXZ5gWEHoreBta9Ic4QwVA6ITEVcyREBJbUtPTYt5/n94rnmPSPaM
	 vfGZa7EpMbY4+Zno0FNqnQY/jTXVEWPZQcT0vzsm0hruVWd+74MjvJjIMtzW5u7eFYJHG
	 vSmU0xg2Y2zVGGlepXlGzCw+ASB8pwoqHOFvdW5GaORueQFKDKmmIar71htCLz0yA0Ke7
	 M3j4t/7Ur/qPkISerAulM7kgAPGb6TfhOOIfN5snVlwbb+wXoa7KseZu6YmwerGTxYrLQ
	 d4yO6oh+bt3vpCHJNZMFq1XnqOrMhsHWcqxqYE7enZYBSS5deYxcOd1xkST1Fb0bQSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RC6q6qlC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 999C6606A337;
	Fri, 18 Dec 2026 19:22:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RC6q6qlC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FBAD1F000D9;
	Fri, 18 Dec 2026 19:22:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621758;
	bh=k4C/5xsSQJFrx5pXdIxvJ4iUhqO6S0QrYsIqo9MKFTc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=RC6q6qlCqH+Wi9JEWIdDQX/TGraQ/snUwe5nm17hQxXZDhaR3PqCZup60BQywoAte
	 icGx456HVfsyj2O2vcuWD6s4SXRpx8gEyUgO659BH9QN0YJQIe3i5k/XHN0cg/nVD+
	 BL547e9Rj2kF4ekOR8PxETx0Wh0qBvZ1Myl7TCuJhswF2iBysFQSazIgtyYNX+5d7L
	 sKXRtM2PtsW7fwEB0BUKlLg5o0Ll8oSg06Y8CANtZWU2DljAO3UC1nUQX+LoAuC4dH
	 8YFQrIzEHdxCZGXjDLfD/ss4GFJDX68PGcwrKv6N2LHGvn4iFv/JTCdf6t35mQVeLH
	 vjMixJGzqV9dg==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:41 +0100
Subject: [PATCH RFC 43/83] pipe: add anon_pipe_consume()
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-43-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2283; i=brauner@kernel.org;
 h=from:subject:message-id; bh=FrFC69lgZIp2LNkHJ1iWChvv0s0bpOtDThuH2oHKqLg=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYbj2vWcHYmyre92TlVnmGzgZB06fZh3CMJTf
 yhhpnO5oiCJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWG4wAKCRCOsFbVPuyx
 LcuAD/9ZozP5HiQ1aHbXJ2t0GYcqZAgWyoMoLd63iSZ6c0l+/U1D6NsVD5YyCZyxDPrzL8FzF2O
 S2bHtmmfg2iQbCngWOfDbp9dUgs7HI8MiW9n2ZflyzcNvVRa3FMxUTcLHa0sLLU0ClMoCEGn9XK
 YTLiyjGjEJXEUDGZ7SeR1Hb+/YTu6FiQVVcpUOuExKVhwFBSg+uj8RTVBy7RumFZNs+neKw31fy
 8WenQ1L8ghLbShZDZD4gTOkwC7jqZ70Yzh2cHX1Jc5ZKfODJ84xk2ye3FW5dUn/lA9Yh0JQytBn
 1GWa3Fpvbo1ZuMt4oVatcSajXXqY0I1C6XP/yNCOTJfcJ6iV+77SFb3KDBctUCvtKR+zmnmuBPl
 xmtl4J59TSQhaU7vj15AhgCcRkWo9a4937a2lLc/n6Gi6XZJ6wIv3Vwm3HAW8QLwCtn9j2goeJq
 8BZji7Rv8TbQvbOln5qmoXxIy05LQ79hfrIwSdebtKBFj8vJpAkq7bHwwsIFDDZ3BUSe+ENyrfj
 JpsB+Qp8bBuYNUTDqaPojszMGUN1JO2qri6hf035bN/RRmLuYr2QZVKQiYiQPCxt4q6/egrBgdj
 OKIYBrcaeKaGKV+sN+OznTnjwLm0OlFKYdUNLv/E03dRj01J8S9qseKl7r9i880te9JftKh+1jE
 QZNb6uEZB5huvLg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Split out what anon_pipe_read() does with a buffer once it has copied
from it into a helper. It counts what was read, takes a buffer that is
used up out of the pipe and notes whether the writers have to be told
about the space. The next patch copies buffers without the pipe lock
and has to do the same for them afterwards.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c | 44 ++++++++++++++++++++++++++------------------
 1 file changed, 26 insertions(+), 18 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index f1169044acc4..9edc7a167209 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -764,6 +764,31 @@ static inline unsigned int pipe_update_tail(struct pipe_inode_info *pipe,
 	return tail;
 }
 
+static unsigned int
+anon_pipe_consume(struct pipe_read_state *rd, struct pipe_buffer *buf,
+		  unsigned int head, unsigned int tail, size_t chars)
+{
+	struct pipe_inode_info *pipe = rd->pipe;
+
+	rd->ret += chars;
+	rd->total_len -= chars;
+	buf->offset += chars;
+	buf->len -= chars;
+	if (buf->flags & PIPE_BUF_FLAG_PACKET) {
+		rd->total_len = 0;
+		buf->len = 0;
+	}
+
+	if (!buf->len) {
+		bool was_full = pipe_full(head, tail, pipe->max_usage);
+
+		tail = pipe_update_tail(pipe, buf, tail);
+		if (was_full && pipe_read_made_space(pipe))
+			rd->wake_writer = true;
+	}
+	return tail;
+}
+
 static ssize_t
 anon_pipe_read(struct kiocb *iocb, struct iov_iter *to)
 {
@@ -846,24 +871,7 @@ anon_pipe_read(struct kiocb *iocb, struct iov_iter *to)
 					rd.ret = -EFAULT;
 				break;
 			}
-			rd.ret += chars;
-			buf->offset += chars;
-			buf->len -= chars;
-
-			/* Was it a packet buffer? Clean up and exit */
-			if (buf->flags & PIPE_BUF_FLAG_PACKET) {
-				rd.total_len = chars;
-				buf->len = 0;
-			}
-
-			if (!buf->len) {
-				bool was_full = pipe_full(head, tail, pipe->max_usage);
-
-				tail = pipe_update_tail(pipe, buf, tail);
-				if (was_full && pipe_read_made_space(pipe))
-					rd.wake_writer = true;
-			}
-			rd.total_len -= chars;
+			tail = anon_pipe_consume(&rd, buf, head, tail, chars);
 			if (!rd.total_len)
 				break;	/* common path: read succeeded */
 			if (!pipe_empty(head, tail))	/* More to do? */

-- 
2.53.0

