Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621700;
	b=mZYdENHAwN/Sy7XmM/vhS2zSdfAFjTthnRibXhBuu3IPUiAXvTOVWGT16LNf+qD7X/NB
	 li2SjPjHIkTQpNVSbMZ8TPXztaLBKiYn3zDQpcaLsK81GwdNvsaef5hp/sy3kcc1zc6zr
	 JBKDrcmCUPc90T0PmxEe+Na/6iU5zAWiJlEbvHmh/jrEsbQC0PcMe2IaeFS0lxxac7RcW
	 bQZNbxpJ14oYL6prHhpHd/ckFkAlDlkt+PiEFZKkUY6TXBk+qh/PoXms2v/NRts+yMudC
	 gREBFYOdNTf4qIYvSAmuQPF0rf9iwC/kS3za3sULq47GwK8H/CuC0T4Ht76/dsGgKOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621700;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=6HHjrKls3A/vwLapmwTuIFMH3PDlJRYEDKPuQhvqxVI=;
	b=GfWRT5sC0sZNe2WOfCwCvT3X7HPD6GsA8P8qJ5LKgqQAjH1e5YK+oAMRt346+4jX/0H1
	 DkyDqCu1nXka/igzkU0wIwYAebo4I+ONUtobcQ+iPoTmzVvttGugCYY4PgJDWwQBCkKI/
	 FfQw9/nrpLMl3ynLhZLPmc/dkD88+4xMTBCSaV4VnIh3eHuN0c5Fii5Zgbw1UI9ykAT9Z
	 YfFS8inGUD7G+IlXoUX0y5OUb9aKb6oXQz8yhNDi31n3VPgOqobTQa9YzYyrhUdOXRp2m
	 5UoiimKzsPjAVhFw+A5/Lp1jrA9ROl7UazsG8vsadVc8qrT6/Y66Ob1D/ab+BasbRcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W19nEhGR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1909606C696;
	Fri, 18 Dec 2026 19:21:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W19nEhGR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D3181F000D9;
	Fri, 18 Dec 2026 19:21:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621700;
	bh=6HHjrKls3A/vwLapmwTuIFMH3PDlJRYEDKPuQhvqxVI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=W19nEhGRs801xJJBkpm5taDzg1Amv20v+oCLIcyUMyU6d/8JKzilPyvfkQF+D1KG7
	 PY22NZWOkt8DblvS7dqn2wG/FnRjt7FNpA4JiSytspgODJtm4HoU7yy3Tu7+oBU9eg
	 PV1XN+XsToYCZW++L1KbO1+wUe4WEdClA7i1FPqLivRwxpO3zs7Ri126CHoJqFxmeo
	 oHlfwB+1Qc1BvWPgnDs2sjXEfXnBiD6pz/Hxm/gq/TZzXb46ZEDZe8T4PGIxoEcxa+
	 qdSCpNjmF/RjnShL9c6nLbQAEZ2uZsqtxWK532UCELujrCD86vdv6OdadCvSbQlCgg
	 BlWUzTq2xJJ7w==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:29 +0100
Subject: [PATCH RFC 31/83] pipe: don't trim the page pool while a task
 waits for space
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-31-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3242; i=brauner@kernel.org;
 h=from:subject:message-id; bh=lzaSYNhCn4Ue7LxMTnZocl4uXuoTlBokIV76X7xT2EY=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYbQrWXYe9ZT/89yDFifs/Kk3f8ITRge4JRxY
 LX8rsZERWmJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWG0AAKCRCOsFbVPuyx
 LV13EACRtk1zd6mrjahnbXu4XhgeZ2JC7XWAtbj7i+yWffSAHEVXy3oZYt6IrwuUQWCqHfUMK7m
 g4NYE0VFkZMgOgIH8i9VxEJaGWMxFfd6CNTKIZvPIwrhhKY94bJRfizw2HjiIcmFFtaMiJOlgkK
 iJTg1JuG5TlRbTtFLx7/06AD1fFll4B2mP73HkiHlCVyFYCIGrQIPp6dySULOXjrhVX5s81dRf5
 INfcvm1UQA7uJGnSv6QcGyhGz15SoDcafmJWXtGyfutOsbYL20mmzVd+su3tk/tizvUNzHpVgld
 XFGXQ1IstIZlpSRGKjR65rQLhMvritJ9mhqOecnH/e4wXyoZNx7nsUdL9V5Z26NYFXsNs64Z9eX
 ytgun+kcHexbzMKgmpmZGmnOiSqtn3qy33WsS6c/ViGy4bgkOgiNuTN9U7hMlpiXTVNSee0NqOy
 NmpAt7rTlI5qclyO+sH+baD3Mzf7KxLggN/s/OHjm1LqudmBr6ZjB0MG6Wy1Hn6OSVIz9go9JPg
 HxUxZsxTHMeMrLu/4pihGl0Im/b2yw/75dBjnM63J6Hmo4QhIRSyDOp3Wws9t7RhWUrs8DwRp9/
 f5Ea0BeR+YXUEJmeVmnud+h+pYoSp3KUGNjRGLcosbQd3yUuhGG1oUmqDn0rky7s4rG+O89pYvJ
 3hjJt3VPBUfxKdg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

A read() puts the pages of the buffers that it has taken out into the
page pool of the pipe and trims the pool to PIPE_PREALLOC_KEEP pages
before it drops the pipe lock. A writer that sleeps for space is woken
by that read() and tops up the pool before it takes the pipe lock. So
the pages are freed by the reader and the writer immediately allocates
them again.

pipe->space_waiters counts the tasks that sleep for space and a writer
among them is about to need the pages. So don't trim the pool while a
task sleeps for space. Then the writer only allocates the pages that the
reads didn't leave in the pool. The pool is trimmed by the first read()
or write() that ends with no task waiting.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c                 | 12 +++++++++---
 include/linux/pipe_fs_i.h |  3 ++-
 2 files changed, 11 insertions(+), 4 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index 8f2702de11c0..3dc08ab89a16 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -227,14 +227,20 @@ static void anon_pipe_prefill_and_lock(struct pipe_inode_info *pipe, size_t len)
 /*
  * Called with pipe->mutex held. Trim the pool down to PIPE_PREALLOC_KEEP under
  * the lock, drop it, then free the excess outside the critical section.
+ *
+ * We don't trim the pool while a task sleeps for space. A writer that sleeps
+ * for space is woken up next and takes the pages that a read has put into the
+ * pool. The pool is trimmed once no task sleeps for space anymore.
  */
 static void anon_pipe_trim_and_unlock(struct pipe_inode_info *pipe)
 {
 	struct page *excess[PIPE_PREALLOC_MAX] __uninitialized;
 	unsigned int nexcess = 0;
 
-	while (pipe->prealloc.count > PIPE_PREALLOC_KEEP)
-		excess[nexcess++] = anon_pipe_prealloc_pop(&pipe->prealloc);
+	if (likely(!pipe->space_waiters)) {
+		while (pipe->prealloc.count > PIPE_PREALLOC_KEEP)
+			excess[nexcess++] = anon_pipe_prealloc_pop(&pipe->prealloc);
+	}
 	__pipe_unlock(pipe);
 
 	while (nexcess)
@@ -773,7 +779,7 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 			wake_up_interruptible_sync_poll(&pipe->rd_wait, EPOLLIN | EPOLLRDNORM);
 		kill_fasync(&pipe->fasync_readers, SIGIO, POLL_IN);
 		wait_event_interruptible_exclusive(pipe->wr_wait, pipe_writable(pipe));
-		/* The read that made space has trimmed the pool. */
+		/* Top up what the reads that made space left in the pool. */
 		anon_pipe_prefill_and_lock(pipe, iov_iter_count(from));
 		pipe->space_waiters--;
 		was_empty = pipe_is_empty(pipe);
diff --git a/include/linux/pipe_fs_i.h b/include/linux/pipe_fs_i.h
index cdea5cfb0d4d..707538ee78be 100644
--- a/include/linux/pipe_fs_i.h
+++ b/include/linux/pipe_fs_i.h
@@ -66,7 +66,8 @@ union pipe_index {
  *
  * Each pipe keeps a small bounded pool of preallocated pages to reduce
  * allocation overhead during writes. The pool is bounded at PIPE_PREALLOC_MAX
- * and trimmed down to PIPE_PREALLOC_KEEP after a write completes.
+ * and trimmed down to PIPE_PREALLOC_KEEP when a read or a write completes
+ * unless a task sleeps for space.
  */
 struct anon_pipe_prealloc {
 	/* Before @pages so it doesn't share a cacheline with pipe->bufs. */

-- 
2.53.0

