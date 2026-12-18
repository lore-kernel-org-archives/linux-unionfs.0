Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621658;
	b=b8PT7byl/hy0EvX/1Qsws4I7604peA9pgHo37EmQAOJloDPlRu403Qv940yPNzRgmRCu
	 Cne/5r84P9KrBIL2aWmw50onLH0t/lWjkFs/S1Ia9hyvvFmxRCoovClnh2MpsnXUsyuYs
	 0VSHY6nr7WX6AOtyuH/yV7aA9npYIvp0FqqlNryVxtpMqyy84oyLV/NmWW33Wnj+xtsWX
	 CuFWyhhO9FT4EPAb371tT2064/8jKZyuHaRGRyTyz1xok3RQc1HTYrXQ2tuqmznSfu7du
	 sWiXekd+0l5Ezs4BoT4bJX43FAl10sMDpFtsUIbOA3JBUXF6XtH3O9h6MSMbfaS67Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621658;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=vKyIfu85ve54nTZmbFGNckTkfuakZpgP2QtSiM2SaHc=;
	b=oWEwT7w4XcNhsJA3+h1+Zfj4EtZiV3TTA9rJvDgH7LV2RD0aG9DuJHgX8UvOtyxL4VyV
	 T5Z8+tLyQTl9tHIVQmZrd9mvrirwN/UgMrwLCVaJNkMz4CIyD3rAjfQHNQFcl1nbxwblU
	 4AV2ibkfRyiZWRTrHMLoBu2cae895tOQ/sM5Q2QZcFh2lk50bWZnY8kr/XTt2jsxr+TXO
	 9K/6UAiuFheLkdhqHAGLSQ0K/liehHU4rASf36WCFBnoKJz7pDvrhtP8VPTjo/QQ2SmnZ
	 hhyfOdxW0/qDgmOIQQ/wwnJGAqZmG6KW2PiLbXkHwyBtzWahcMGaajEsYBxut8qn2UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JtCX9/O6";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFD6E606A33C;
	Fri, 18 Dec 2026 19:20:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JtCX9/O6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C7841F000DB;
	Fri, 18 Dec 2026 19:20:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621657;
	bh=vKyIfu85ve54nTZmbFGNckTkfuakZpgP2QtSiM2SaHc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=JtCX9/O6kcwhLl5n6N4ZyJWr9OU3AOQLUiHiswYcTQzyozkx7Ey2s24/F7C9NYPaZ
	 2cP+Ar297iTn0MGEoZ1ipiKgEJxaSqgyAFdmDPHYe8pDD9pq+Yr35TpZpuZjdu21E5
	 6E8TrOPuotbysaiJboEgJ+sh2QdHdIAenlAcY2XkTbunb6PZLUwKozDKv5ebIS16VG
	 g+3Z6IYyDKdznfzFIFpjyyJ7/Vcm1ngAe4Om3MF877TaNYIMha/AdeAHNpbUOD9O8S
	 5vA3XXTnHhKsDvlM5hM48RCs2OdGa2lYfoGg/I6R9bYSXqCu3qrnWnL3ZBmZVwDC06
	 ygnqFSB8duwuw==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:20 +0100
Subject: [PATCH RFC 22/83] pipe: put pseudo_edgetrigger into pipe->flags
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-22-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3531; i=brauner@kernel.org;
 h=from:subject:message-id; bh=CVy41F6rwalyHIQ5GSzJ2JGtxHAycNKHr57x6BJF8qM=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYbBR0eW9eRyj/1uo8OCaUD88WCNyBcnSqopz
 7WV82AI/BeJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGwQAKCRCOsFbVPuyx
 Lf8yEADgWQcD174WrMRGMvsH1Ipbnx/ygKGzSyjvBKCh0OY+izF6Me3O9GGtEGzqeoI8pK51alw
 2WfFYg5u29OAjC4JRZZ/LhM/6pl043/cTN/jwVUU07eStPT4x7qXk9kIa4rljmrMcm+fdLvIZrl
 HU90a+OhkdxZD+Hw8Aa1yBYEM9VJO2a8tGy3NfcmGvUv46r6hHkMWVwRA39baB+HFFGHR5tFkQV
 RVDuEOctEZEo4nb5Xo8562iLz3kkoft2Nx8pQBUKj8Yfbm29FCf2pgCph/Dd/4UodCOwTmbS5td
 T27FuJKWfmt3ByDPhloewXGcSBawzi8DxMrdT3VxVlnbWeZ/e9wRhAoqgk3laHjCd1s0gLMKL0Q
 ejv2ayU55xWdqtxAlnqWOmAtScjMS9IxOoQ1iDLyIs+yoGVVJ/3ccKouiOvDpQzRjcrtLOMlOOp
 uKAbKjbbvbvk3CFhDymVxn73KNqRyHxx0X2wqRm7GnkkyfBHcHjktd4QDETHxFDGSZdrNuHp0u5
 klylQ2+IvKEh4x6wHJmBLRmqKFttIa5FC8zv9Z8hX8eVS7mSM9j/rqV87KPL/MGTkv8CDOa/TR0
 xeNSl8XBp7MbZthZTUvf67M6KPgFV3yG9Id3xKXwEv7r52+w9Vn0RFBM4WcvBs3MoYvobcbcm/P
 e4pdzeYsBobdo4Q==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

The following patches set a couple of marks on a pipe and some of them
are set without the pipe lock, e.g., from poll(). That's what the
socket layer does with SOCK_NOSPACE. So let's keep them as bits in
pipe->flags that are only changed with atomic bitops.

Start with pseudo_edgetrigger. poll() sets it without the pipe lock and
anon_pipe_write() looks at it after it dropped the pipe lock.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c                 | 10 +++++-----
 include/linux/pipe_fs_i.h | 14 ++++++++++++--
 2 files changed, 17 insertions(+), 7 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index b2fee64aecc2..7d15ce76c8be 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -646,9 +646,9 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 	 * how (for example) the GNU make jobserver uses small writes to
 	 * wake up pending jobs
 	 *
-	 * ->pseudo_edgetrigger enables per-write wakeups, see pipe_poll()
+	 * PIPE_PSEUDO_EDGETRIGGER enables per-write wakeups, see pipe_poll()
 	 */
-	if (was_empty || READ_ONCE(pipe->pseudo_edgetrigger))
+	if (was_empty || test_bit(PIPE_PSEUDO_EDGETRIGGER, &pipe->flags))
 		wake_up_interruptible_sync_poll(&pipe->rd_wait, EPOLLIN | EPOLLRDNORM);
 	kill_fasync(&pipe->fasync_readers, SIGIO, POLL_IN);
 	if (wake_next_writer)
@@ -721,14 +721,14 @@ pipe_poll(struct file *filp, poll_table *wait)
 	/*
 	 * Legacy epoll(EPOLLET) users depend on historical per-write wakeups,
 	 * see 3a34b13a88ca ("pipe: make pipe writes always wake up readers")
-	 * and the ->pseudo_edgetrigger check in anon_pipe_write().
+	 * and the PIPE_PSEUDO_EDGETRIGGER check in anon_pipe_write().
 	 * Currently io_uring sets EPOLLET for multishot polls, so it gets the
 	 * same behaviour.
 	 */
 	if ((filp->f_mode & FMODE_READ) &&
 	    wait && (wait->_key & EPOLLET) &&
-	    unlikely(!READ_ONCE(pipe->pseudo_edgetrigger)))
-		WRITE_ONCE(pipe->pseudo_edgetrigger, true);
+	    unlikely(!test_bit(PIPE_PSEUDO_EDGETRIGGER, &pipe->flags)))
+		set_bit(PIPE_PSEUDO_EDGETRIGGER, &pipe->flags);
 
 	/*
 	 * Reading pipe state only -- no need for acquiring the semaphore.
diff --git a/include/linux/pipe_fs_i.h b/include/linux/pipe_fs_i.h
index 3619f650d1b9..8cb2fc9e8056 100644
--- a/include/linux/pipe_fs_i.h
+++ b/include/linux/pipe_fs_i.h
@@ -74,6 +74,16 @@ struct anon_pipe_prealloc {
 	unsigned int __data_racy count;
 };
 
+/*
+ * Bits in pipe->flags. Some of them are set without the pipe lock so they are
+ * only changed with atomic bitops.
+ *
+ * PIPE_PSEUDO_EDGETRIGGER: has an EPOLLET consumer, enable per-write wakeups
+ */
+enum pipe_flags {
+	PIPE_PSEUDO_EDGETRIGGER,
+};
+
 /**
  *	struct pipe_inode_info - a linux kernel pipe
  *	@mutex: mutex protecting the whole thing
@@ -90,7 +100,7 @@ struct anon_pipe_prealloc {
  *	@files: number of struct file referring this pipe (protected by ->i_lock)
  *	@r_counter: reader counter
  *	@w_counter: writer counter
- *	@pseudo_edgetrigger: has an EPOLLET consumer, enable per-write wakeups
+ *	@flags: PIPE_* bits, see enum pipe_flags
  *	@fasync_readers: reader side fasync
  *	@fasync_writers: writer side fasync
  *	@bufs: the circular array of pipe buffers
@@ -111,7 +121,7 @@ struct pipe_inode_info {
 	unsigned int files;
 	unsigned int r_counter;
 	unsigned int w_counter;
-	bool pseudo_edgetrigger;
+	unsigned long flags;
 #ifdef CONFIG_WATCH_QUEUE
 	bool note_loss;
 #endif

-- 
2.53.0

