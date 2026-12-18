Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621586;
	b=UBxrly3NJ4l8V9emYWzo1snXSDqKEzQk+Fmi7IlAERbp+wAULbGuxVSJDcquVOofCZA8
	 Fhx3xVOAdMp6Pr466uVlNbjuPv7wZoZjlndYFQakKCjuLx9veOPGhDZiBsBEbaLgDH26f
	 yhxtFhX/WSHy9WH0KdTmOa9AFP9+bUyk6ei3Za8YsVAIaUZ0++Ft/SOKDz4/qwMyyd2Ny
	 Kbv7aSHwvFLjmyzRa7jGya5cVq93SVW7PXRVKzLtKGyFVi+I3XteY6s2DiZvhUKaf5Q9t
	 P205y5iVuUe5NUakyBZJsgfQVMvGtC1KTe+uggAfRQQesiaZiogI9A53rNMhMYKjqzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621586;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=fdVW+zm7kjV2TtnnPbrzzNkuc6Z14dUoBAoUfpNZYLo=;
	b=nHju2ptqmvYzblErS3MtXiTFJcrgQ68gYulENxwweFocPCbd1V7LqtKfe0YVTOdw7Er1
	 qi1QgXi4ul0IoAnuDbyF6ySAsyvlPTdKOWLXaqtee+64Flt+nwiscp4lgAMxOZi4M98Af
	 0gDcCubSPpEXehkf89L4jI+18UOCj4h351zkleddk13zCDK8V7lZ2y9DxJ60NA7A25NtD
	 JZc602KwaPVbmrBxzXFrmr2tb1y5Rr47Ju6fFf2svo6eiZEAmUVYPGxn4sj6jvDalWtaY
	 u105yWI4ZS8xsK07HyEtSUPkKbioFt5vfCAwfDI3bW7ZFFGFUebStj4HhNSHeEgFCgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JVAUeKGs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A6FD606A32E;
	Fri, 18 Dec 2026 19:19:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JVAUeKGs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67E991F000DD;
	Fri, 18 Dec 2026 19:19:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621586;
	bh=fdVW+zm7kjV2TtnnPbrzzNkuc6Z14dUoBAoUfpNZYLo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=JVAUeKGsXKLY6Qo9Od5/08E3+atEethvMVdQ1YeIvrviQ2XMmowYqKbRSp3OFRSVi
	 pTCmi/FEuqpjacLBSnQbMOfZmkG0xzTJGvvuUu7Im1fNH0+kMZkj4YJNCK9aKCHKUE
	 aT/4tB4DNTZU1AB3FmxvKEdYhrOSSRfsdClqEWLL+hypeGqc3bBKkn3jQCrU9fq1W7
	 Mz+qEtF5ojfj3vRHsW1WANhY31Rf+c37ASrCxBsHIk8iQrzOMGU/cBWsfaP9pcGWEK
	 ekFEOHcVzAV0UAH2nN737UXohuApatube+vw7XyD/xqrz4fr+BBJr7t6xCX+cVh9Mh
	 ce4rqzAXnrUuw==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:05 +0100
Subject: [PATCH RFC 07/83] fuse: wake up writers after taking a reply out
 of the pipe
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-7-363587629cf2@kernel.org>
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
 "Christian Brauner (Amutable)" <brauner@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=2105; i=brauner@kernel.org;
 h=from:subject:message-id; bh=rmyVGtVdT1ghP5Q2dqiQctG/lv9OclC+Slwg4/vBQK0=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYaoPX7SlrC8ebP5ouni4aculooLdKLEsgeC4
 wZGUQIv0/GJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGqAAKCRCOsFbVPuyx
 LdheD/9omwoXCcrTZW14fA6p5Yovpocamhz84exQ/0rj9QLrkm28DOizd9+UcUsbLZIlMrCXN0A
 M0sIuu9Mh6dJLZ5N5F6zCNW5xdSt06PA8V5IAASdqB9bPUnFiTsB7qwLoUhpITzta/4iIMMIkR8
 MnrH1wOUQBDyNxYwB9UWNHr7j39+Zy7yaoDrvQwTYSbnYTL2g1Dmu82InFpgKRrBOEXY6ec2aS0
 MBkH50SmHL/vBX/2aAjg3aZGXB86hKMoRozSTbtmjClDERAjT6ROk364IaLZ4xdZ6lLgniUC3M2
 smpf+FMC3gLngdeXiDdavIWQR1njQKUgGhj8JWCKIgGvoRt0tcmC8I7tmkgkMF6LOzlJOjU0OzE
 CjF9rrdQ0w+p3fVhQfh/sh6A2w2wbvVq+/JlKn3AyuNkGYaxWo2lJtMuf6nVR/tSYeUdAwWinqf
 jZKuV3mvlTj/m9ZBXH1Z6tZV1wYlylSN22iMtO2ZTRdqqcWokhM8e2120j1Hf+G1I9Ed0qc70qT
 qr2OhCec8bBNediaScDWuAvCQf7FdNnLhAfq4ISZPvGXHKeS1Y83/Z6Y4koKRCOEPeA1kRQcCCV
 w091JqUX9TBwsF0SK2iyVqgovl1/UWugdmPalkYfSx4LXm6uRnEjoBVmJ4HjqVgYV9mt0iUrBm5
 oOGbGHQSdTpZqUQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

fuse_dev_splice_write() takes the buffers of a reply out of the pipe but
never tells the writers about it. A task that waits for space in a full
pipe keeps sleeping until someone else reads from the pipe or a signal
comes in. If splice() into /dev/fuse is the only thing that takes data
out of the pipe the task is never woken.

Do what read() does. When buffers were taken out of the pipe wake up
the writers if it was full and send SIGIO.

Fixes: dd3bb14f44a6 ("fuse: support splice() writing to fuse device")
Cc: stable@vger.kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/fuse/dev.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/fs/fuse/dev.c b/fs/fuse/dev.c
index b198cc729cba..432f9c15499c 100644
--- a/fs/fuse/dev.c
+++ b/fs/fuse/dev.c
@@ -1896,6 +1896,7 @@ static ssize_t fuse_dev_splice_write(struct pipe_inode_info *pipe,
 	struct pipe_buffer *bufs;
 	struct fuse_copy_state cs;
 	struct fuse_dev *fud = __fuse_get_dev(out);
+	bool was_full, taken = false;
 	size_t rem;
 	ssize_t ret;
 
@@ -1907,6 +1908,8 @@ static ssize_t fuse_dev_splice_write(struct pipe_inode_info *pipe,
 	head = pipe->head;
 	tail = pipe->tail;
 	count = pipe_occupancy(head, tail);
+	/* Writers only wait for space if the pipe is full. */
+	was_full = pipe_full(head, tail, pipe->max_usage);
 
 	bufs = kvmalloc_objs(struct pipe_buffer, count);
 	if (!bufs) {
@@ -1939,6 +1942,7 @@ static ssize_t fuse_dev_splice_write(struct pipe_inode_info *pipe,
 			ibuf->ops = NULL;
 			tail++;
 			pipe->tail = tail;
+			taken = true;
 		} else {
 			if (!pipe_buf_get(pipe, ibuf))
 				goto out_free;
@@ -1970,6 +1974,13 @@ static ssize_t fuse_dev_splice_write(struct pipe_inode_info *pipe,
 	}
 	pipe_unlock(pipe);
 
+	/* Like a read(), tell the writers about the buffers that were taken out. */
+	if (taken) {
+		if (was_full)
+			wake_up_interruptible_sync_poll(&pipe->wr_wait, EPOLLOUT | EPOLLWRNORM);
+		kill_fasync(&pipe->fasync_writers, SIGIO, POLL_OUT);
+	}
+
 	kvfree(bufs);
 	return ret;
 }

-- 
2.53.0

