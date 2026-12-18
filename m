Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621763;
	b=s0gdVWcBGY4mUEK7/d/wO7Lb+LOyKWkuF/iOZniYUVScLy8fon7pmiNjGtyHqv5jjIAX
	 4PMcQK7sc+W/FIgfbj4TqP7YjYfFNC7kiV/meVdfxHwrzB/mEjf81DpjJY/58Q1E2y13a
	 rVEBVRq6Xv/2U7iH1IX+T97307QFB6gJLYgEfKVPRD6Rm+1GlrsuapKmrUz/X33A7uqeX
	 FvJZZKp3Dx2miOKg2Sh6C2FTm6CMd4VEP7wH44e8y5vEK7IK7tmOEOGf/lf4AwzReNpKg
	 ln4vp4lhpCb15c7m5XsrivsQa4XEnFYQyPtP7eKkpX19prUea18wkAa1InRZ9Wgs7XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621763;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=bdKfJPQS4Thb9VddVbAQMAycXWzhBffok/TbJ6GOPdQ=;
	b=QlutIr0o2BGo3spoZHJ65CbxPHDR/2JMXKTUsah7UGzD9d51TzV20hOKplvua3dA8h7I
	 N/Cm6i4+x7ve5eCMm9tOkoQE25Lrwp2yT3rrb76Fy/l11/WqExzwWw9qZvpZjCdExQ19y
	 ERr9qXIhnNyj/tUy8LEs/cUPPqj5hRgwCNO2aEDeY6gLGjNma8fOX7NSngU8Oqd1e3+eJ
	 +Qj0q3WId8KrbYTc1ptYoPvWlksg3vpo+uag2UO9qmxMxrnVl+lBtQLY0h7icQ7Rs9WdD
	 LmM4UoDSf1iAYSAJ58TBYEbvRzFJWhRlmuSW989ZI53R0s8Z7v5qG1/JAy5pjSd8bGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LKa8Pn6k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB45A606AA81;
	Fri, 18 Dec 2026 19:22:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LKa8Pn6k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F20E01F000D9;
	Fri, 18 Dec 2026 19:22:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621763;
	bh=bdKfJPQS4Thb9VddVbAQMAycXWzhBffok/TbJ6GOPdQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=LKa8Pn6kvFipVWfzFAMZBYb27r3AXs5x5bBL9nVSbY0XeO5cYHaAMwjlE0XmCvkia
	 quq7+NLNBpzMQF6zkTdGQ/sUEPZQLaZMufXFBH6gKN5/zJ9fKUNXd4rkaYWTB9qtfd
	 ugcymN1s4q2Sxe19u3yi3+4zeITSzo8B/7UrDc4S1R13S6OHrz9BYt4bMfgZUEn0bX
	 y+2Fq+z5yiloGCzIhBTL0frQdsEvPMYHzRr/5w11AOSP+cHFYBePSWZxVOUPoCENwq
	 bW5WhGJfyccMyL741w3FYJFDoiDOLc464nomOEe0IxjThAFFWozm7mQ2nakOjBAlC+
	 Jp5JiCkOVmb2Q==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:42 +0100
Subject: [PATCH RFC 44/83] pipe: add anon_pipe_read_loss()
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-44-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2769; i=brauner@kernel.org;
 h=from:subject:message-id; bh=rwN1Kj/xFHHJsRHk4rnV0PCX20dvAxmC5fUnb3Wly5U=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYblqwaVknkLyWUB1D1/yA9GnPK4H8VuNmstp
 LTnLKW+FOKJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWG5QAKCRCOsFbVPuyx
 LRwBEACxC/sluwWx1yDBkxc7QS9nPUeKuDIlIGI+pwPF9Lbpyd/Af5spDrzi+S/Kz974wcS3Eu+
 yCPsm+qVgbrb+EfEqPgkK9kIaygf/bKjuyShhtSWwRUg4CLPQ3zx/HmAayirrzrJZwsZxFKrmTd
 W+yX2EMA4H2rpAXdo37/LCguKPG44bi8rLTAH0KRMb++yKgPqb/bBASmtHmA7gwsSM48hop5vft
 5guVBbkz4KVf0ur30OFQ5ia45ioXxvXuGFEtG9BT8yu3b72TvO+YK5bokA7B+5tp8G+nQoQTAwX
 YY00TJbYHHaDe41M6ZR5Qs8j/T2GIoqiksvaTxPDE5Yj5hT9ryeUZLs8YdxD0N2qcUP7iHr4yQG
 0ggldqBTlHaacFRQ3LuK2gWrKQPVOCLErS66i9laBN149yFymxntOsrL397bpzQWs7APD+86qQR
 4YsUd6/4Z2a/ID6ApS1a8DHv3Qn6L3BwsSaFFlaPvSTkx1pRBq6gQxN6A5ypHHn9FibFI/kaL+P
 P50/PGRmxXick7QLjPaG8ugduf7DBm+5ouUMtdbQL+Sze8PI4oo0XosEIPh6wUY7GP/ngYMV3AS
 x0gQJwu9QAvYPYHpXv0f33SE1XMBLv8esGnITtOYZ16K+zt6JqiWS8hVYcQLmSgrWxXFMFoGJ+c
 bPbmF1fHeUnD/4g==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

A read from a watch queue that has lost notifications puts a
notification about that before the data. Move the code for that out of
the loop of anon_pipe_read() into a helper. Without CONFIG_WATCH_QUEUE
the helper is a stub so the loop doesn't need an #ifdef anymore.

The next patch lets that copy drop the pipe lock if the memory needs a
page fault.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c | 67 +++++++++++++++++++++++++++++++++++++++++----------------------
 1 file changed, 44 insertions(+), 23 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index 9edc7a167209..ebbcd47f7ac5 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -789,6 +789,48 @@ anon_pipe_consume(struct pipe_read_state *rd, struct pipe_buffer *buf,
 	return tail;
 }
 
+#ifdef CONFIG_WATCH_QUEUE
+/*
+ * A watch queue has lost notifications so tell the reader first. Returns false
+ * if the read is over.
+ */
+static noinline bool __anon_pipe_read_loss(struct pipe_read_state *rd)
+{
+	struct watch_notification n;
+
+	if (rd->total_len < 8) {
+		if (rd->ret == 0)
+			rd->ret = -ENOBUFS;
+		return false;
+	}
+
+	n.type = WATCH_TYPE_META;
+	n.subtype = WATCH_META_LOSS_NOTIFICATION;
+	n.info = watch_sizeof(n);
+	if (copy_to_iter(&n, sizeof(n), rd->to) != sizeof(n)) {
+		if (rd->ret == 0)
+			rd->ret = -EFAULT;
+		return false;
+	}
+	rd->ret += sizeof(n);
+	rd->total_len -= sizeof(n);
+	rd->pipe->note_loss = false;
+	return true;
+}
+
+static __always_inline bool anon_pipe_read_loss(struct pipe_read_state *rd)
+{
+	if (likely(!rd->pipe->note_loss))
+		return true;
+	return __anon_pipe_read_loss(rd);
+}
+#else
+static inline bool anon_pipe_read_loss(struct pipe_read_state *rd)
+{
+	return true;
+}
+#endif
+
 static ssize_t
 anon_pipe_read(struct kiocb *iocb, struct iov_iter *to)
 {
@@ -819,29 +861,8 @@ anon_pipe_read(struct kiocb *iocb, struct iov_iter *to)
 		unsigned int head = smp_load_acquire(&pipe->head);
 		unsigned int tail = pipe->tail;
 
-#ifdef CONFIG_WATCH_QUEUE
-		if (pipe->note_loss) {
-			struct watch_notification n;
-
-			if (rd.total_len < 8) {
-				if (rd.ret == 0)
-					rd.ret = -ENOBUFS;
-				break;
-			}
-
-			n.type = WATCH_TYPE_META;
-			n.subtype = WATCH_META_LOSS_NOTIFICATION;
-			n.info = watch_sizeof(n);
-			if (copy_to_iter(&n, sizeof(n), to) != sizeof(n)) {
-				if (rd.ret == 0)
-					rd.ret = -EFAULT;
-				break;
-			}
-			rd.ret += sizeof(n);
-			rd.total_len -= sizeof(n);
-			pipe->note_loss = false;
-		}
-#endif
+		if (!anon_pipe_read_loss(&rd))
+			break;
 
 		if (!pipe_empty(head, tail) && !pipe_claimed(pipe)) {
 			struct pipe_buffer *buf = pipe_buf(pipe, tail);

-- 
2.53.0

