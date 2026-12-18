Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621853;
	b=j0pyw6BmLbagYsBBFKn9ECqBBxJjMkkT+l0cRCSOgY8Wfwzws9jiQBGtoaX84EB/PAAs
	 25oYut5hb1U6oAJiAD1OkN7ebfHKryr+CIVJrX6zKe1+SoD/FACHOryOJAikj9PCmf1Nf
	 LRujxx5YGYVHdywCzYhsPhpC0DD1iRKTVbs4uWoPMZSlBw6N7Zcam8rov9wq2IJEwK86Z
	 SFGIOSxAEu7Smdpv04BLBuPm8AZnMGHF8dpLh5+L08s6tKe0a0Y7Uic0kyTVPqAECMr8L
	 7YwakeFUb7kErj69xd1D6jVx++0D20OKTInb8i33Zaf348sAxcYpHAisNKEXYND7aEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621853;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=LDJPPzuuGy8Lz2RSti9KSM6IxqLeOSNa7/QFVLiE6J4=;
	b=jBBO8jh+kDOS8cXs0HR2iV83iR89yKSA1Aims+B0zuXLjKD3OE/Z/yECl7gyRbozhHLx
	 8gzmQ1HDnX9EfzYfZBcBlcshMCYcWPwhje31ioFI+2zx1HPPN+GHFaJ/yZCMQZ3BPN8Gc
	 JVRRdi6JxwoPux6vgHnwRb8jHcZFZSYyEQDenwQvCzDvPa0OIa94X3V4VlnifgruvzDbi
	 N3Dmn0+EFOV+UocVxsp/q/JXuS/c203i3JESXDonRwukHez7saQFUeAYt+10apOdxHoDl
	 66Pa5rrMuvPqo6A/623Za3gAN/gN1fbo+3EqORQfjfNq9uStPudYEXhxSBRktMgJ9pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gDe7gEy/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2212606B9EA;
	Fri, 18 Dec 2026 19:24:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDe7gEy/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4577F1F000D9;
	Fri, 18 Dec 2026 19:24:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621853;
	bh=LDJPPzuuGy8Lz2RSti9KSM6IxqLeOSNa7/QFVLiE6J4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=gDe7gEy/bUalLa2c6nuSOa22YFkLe12wNieKgr5mlbncEF8VnmdzfLGKFqVxYqAX8
	 +hhf9mi0jDauLnTqEuCYdIF5EX0FQnkjqcA/i/OCjbyLCepzRspItT08erDCqMf/+F
	 4xrjAMI5155TIUhhiwM6XlUBZZ+M2gPyK3NZqgMG0JM1r9Jd0zcRz/CDh5gHOIoPF3
	 70ayL98I2pgnWXJd3PaF+pCTBmoFP+LKDUEeJ6cjylSJLvsh4jyTkOz8U+tQ5m9vSo
	 J3+M+nDzYd89ToAa25PlOSVx7ptAHRS/pfKSM8xLjO9YutH+nOHeVf6wjRGQJ0bY+A
	 Rg+o2374naQKQ==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:17:01 +0100
Subject: [PATCH RFC 63/83] pipe: don't allow ->release() to sleep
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-63-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4055; i=brauner@kernel.org;
 h=from:subject:message-id; bh=jfvdyvei+ZyijzBkJOKH0UnCZIOpF8H94J0jPvdIOuo=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYcEA2tkXF47v23n0yFYv7SXcRNajlxaIpbtw
 hr7C4sfgduJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWHBAAKCRCOsFbVPuyx
 LcplD/0XgdeWBoP+mVTryo4Y03EZaLscAgWpbErihZQAgU9ipAORXZd1vDhyYM6oYItjVh2bi7q
 xUUW6N0VvUOidG2U2kw4mBpFbIfdUjP5Z4s+kBxE+irJUWNuChur40BZycQ/nwUvGOdfZeJcAXl
 wOiNFAiABSWBuvUuJ7ooCz30tT42qf4lAJsiq6d4p1UUGHbygIyF4jrBOe8ZUcXsc28cKt0Vlfi
 gv0Bto9YZ808Goo7QXRW3LNrmGiWMs81tuqXQRH4Tz3t+LgMplaC2dB4LacErJNnpoI3AV6FFbq
 BeDoMpSrXvdDmQhJrDJJJs/F8X7/iSVpsbGLrQOJpSee4dk6L9GrlaX36oJbv4I0dBqj66coLL8
 ZFDmUleODaB47hW+zP/bamaQCVhhoqGNovuQH1spazCYbN0oXD/OwW/fYFdZnq+0zM4LLgSUtkO
 htfhGXAtwAleN4CSnSWXdaQipzwk871hIUfvt9w3KxE+AkiBrwfY4svBsrirYSaD/5iSfe2HkkZ
 x8HsfM88X6VV1NGUeS84aK9ik7wMpAb36i7qZxci36i6ozwHXM/xyE9ToGj8+oeijSJK8wk7WhI
 G1n5axjV62L35I8/yrvlPLEukpx52/b3mWP4FIa5MVjP4VeaU8C2WhUohhSdcTQupHEXVrCU/hD
 mbBDXHRNXM9AG0w==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

A consumer calls the ->release() of a buffer with the pipe locked. If it
sleeps there all other tasks that want the pipe have to wait for it. The
only ->release() that did was the one of SMC and it doesn't anymore.

A later patch turns the pipe lock into a spinlock so we can't allow
->release() to sleep at all. Document that in pipe_fs_i.h and let
pipe_buf_release() check it with non_block_start() and non_block_end()
like the mmu notifiers do it for the callbacks that they don't allow to
block. With CONFIG_DEBUG_ATOMIC_SLEEP a ->release() that calls anything
that might sleep is reported. This also works where ->release() is
called without the pipe lock, for the last close of a pipe and for the
private pipe of a task.

pipe_buf_release() stays inline as read() calls it for every buffer that
it uses up. Only a kernel with CONFIG_DEBUG_ATOMIC_SLEEP calls
__pipe_buf_release_nosleep() in fs/pipe.c for the check. This way
pipe_fs_i.h doesn't have to include linux/sched.h for it.

These are all ->release() methods that we have:

  anon_pipe_buf_release()         fs/pipe.c
  generic_pipe_buf_release()      fs/pipe.c
  buffer_pipe_buf_release()       kernel/trace/trace.c
  watch_queue_pipe_buf_release()  kernel/watch_queue.c
  zero_pipe_buf_release()         mm/shmem.c
  smc_rx_pipe_buf_release()       net/smc/smc_rx.c

They put a page, free memory, set a bit or queue work.
pipe_buf_release() is the only caller of ->release().

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c                 | 13 +++++++++++++
 include/linux/pipe_fs_i.h | 15 +++++++++++++--
 2 files changed, 26 insertions(+), 2 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index e91b27c1dc2b..e5758b750c61 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -329,6 +329,19 @@ void generic_pipe_buf_release(struct pipe_inode_info *pipe,
 }
 EXPORT_SYMBOL(generic_pipe_buf_release);
 
+#ifdef CONFIG_DEBUG_ATOMIC_SLEEP
+/* What pipe_buf_release() calls to check that ->release() doesn't sleep. */
+void __pipe_buf_release_nosleep(struct pipe_inode_info *pipe,
+				struct pipe_buffer *buf,
+				const struct pipe_buf_operations *ops)
+{
+	non_block_start();
+	ops->release(pipe, buf);
+	non_block_end();
+}
+EXPORT_SYMBOL_GPL(__pipe_buf_release_nosleep);
+#endif
+
 static const struct pipe_buf_operations anon_pipe_buf_ops = {
 	.release	= anon_pipe_buf_release,
 	.get		= generic_pipe_buf_get,
diff --git a/include/linux/pipe_fs_i.h b/include/linux/pipe_fs_i.h
index 72e11b2ec08f..7858773452ed 100644
--- a/include/linux/pipe_fs_i.h
+++ b/include/linux/pipe_fs_i.h
@@ -168,7 +168,8 @@ struct pipe_buf_operations {
 
 	/*
 	 * When the contents of this pipe buffer has been completely
-	 * consumed by a reader, ->release() is called.
+	 * consumed by a reader, ->release() is called. It must not sleep
+	 * as the reader holds the pipe lock.
 	 */
 	void (*release)(struct pipe_inode_info *, struct pipe_buffer *);
 
@@ -331,10 +332,17 @@ static inline __must_check bool pipe_buf_get(struct pipe_inode_info *pipe,
 	return buf->ops->get(pipe, buf);
 }
 
+void __pipe_buf_release_nosleep(struct pipe_inode_info *pipe,
+				struct pipe_buffer *buf,
+				const struct pipe_buf_operations *ops);
+
 /**
  * pipe_buf_release - put a reference to a pipe_buffer
  * @pipe:	the pipe that the buffer belongs to
  * @buf:	the buffer to put a reference to
+ *
+ * ->release() must not sleep. With CONFIG_DEBUG_ATOMIC_SLEEP that is checked
+ * for every caller, also for one that doesn't hold the pipe lock.
  */
 static inline void pipe_buf_release(struct pipe_inode_info *pipe,
 				    struct pipe_buffer *buf)
@@ -342,7 +350,10 @@ static inline void pipe_buf_release(struct pipe_inode_info *pipe,
 	const struct pipe_buf_operations *ops = buf->ops;
 
 	buf->ops = NULL;
-	ops->release(pipe, buf);
+	if (IS_ENABLED(CONFIG_DEBUG_ATOMIC_SLEEP))
+		__pipe_buf_release_nosleep(pipe, buf, ops);
+	else
+		ops->release(pipe, buf);
 }
 
 /**

-- 
2.53.0

