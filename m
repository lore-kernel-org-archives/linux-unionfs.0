Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621667;
	b=3XKPjoGAQL+fQYJkvDfwBvpAMnFZumemQwyRNGcfJF/4COf/VGXHOjA+EFh3uT+n+gbC
	 fIFqHPS7pdLGiWDOzVwWwcvuXWpzgW8t/yKxAQuK6gLGdrGN5oo2byqMMILAsKk/HkDAd
	 tZ/nAUtP8+WupFv2g5/gP4o+mFNqVq61xjbdNPGsf6NSmAue4Wck593ax8n17rhw8gEtS
	 g8ZsMIXVLsQlp2fNPIIwYT6WU60kseIoY3IRuCxIk1ekUFJW8yHzlbr/dJ17z5vKjfhqe
	 2sedRL8G1Fu3Y/VNuqhSkCY7t54HZr0DCTosW7eV+6Bi7ka2xn4Vs76DV79KZYIKQ+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621667;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=eYGYYZh8geCe4nspWvqNg1M/pxaFM1Z35CJgvRy/2Pc=;
	b=ois3QuinllqDP8mQEFRS24Dpk3JWeiMK03m8EAJY0f97xrDICtq+Uu3qmwIzHgadbY8/
	 8yzouxmImDrtdeTUAbZZfQA0Qpu30OarGP+YutNL3+MZlFPcatvo1QoOEDIZPSvf22pHA
	 R+oYIiw1xaJvqMOQyUWqEBXQXhY9+3FSR6Oa1fyx0YVtlt07seLuhYcpWUzXkXyuvPMja
	 gy9g4YB3ZEK2Z4Gt43BXlksOsgY4QQzBsPXRL0hBov7ieTrqtVcb8IXKcjpZVvQrNpxhj
	 t/inLTJqah9kswrB1Mn5lHRcvDmxIksjWFKrOqwDEZzKx3Kxo9AcXRO2c/r9fFN9qxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=McNkLH+7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA7C0606A6B7;
	Fri, 18 Dec 2026 19:21:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=McNkLH+7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 163E61F000D9;
	Fri, 18 Dec 2026 19:21:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621667;
	bh=eYGYYZh8geCe4nspWvqNg1M/pxaFM1Z35CJgvRy/2Pc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=McNkLH+7sNTOliSXPw9vLaL16I92DGhmxgmPc7dXS+Y7/3T5XlAFmK/UfCOFFC/Qn
	 /3X2xtFrKMkdQOWgtpluEJgT7ku5AU/qKmuhNuZbGF/dtiRXA1LcZyQzYzYr0V3t3I
	 enxA42w2BN4EGIuSSs3lWYy2WFfwv6yyt6hWRiGdBMlc+CHzb7YaIpuQWXZZrd8f+u
	 p8EwbtVGCxU5FVcGCMW9wUNiDa1y5U/B9vT/n+xHogWs567sJQzuJnW47mlWpMN+iz
	 TdH5qCXWAy3Eo/dFfw3u17uYM8SNY+7HiJGa0Ky/MN16JR/6eD6IrSc45UGXc+CcIe
	 IYl9kQ8xuTfuw==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:22 +0100
Subject: [PATCH RFC 24/83] pipe: look for readers when a write starts and
 after it has waited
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-24-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2839; i=brauner@kernel.org;
 h=from:subject:message-id; bh=kdd8PX/BGXEBbdBj3nx/jTnKi68qNixaGKLicv2etVU=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYbE1q8Z3OTkFbjZ19OGQaA/lqporSRXu92SQ
 1dc4/WY0kOJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGxAAKCRCOsFbVPuyx
 LUapD/9vRsVanCHfeHwxNQ79GYB3rEGOhIMHFv9ni3dqH+3mhQ3paYwfAH4WA0i/gMCP4h6jmAr
 RMp7Iz1ZZp3DgZoBCfEdiSHGfHtKtbq0Vf1qSDX/KeRhLmDcVZpGArtZDeflJUhavE4CW0sq9G0
 hEI3DLkkXTLe0E3EZSJhARG6j/HVa+CW5jppFfPLvO7tXjg8ZJZ8AzwEON2JQfFkMHhz+k61YqV
 vSuisfDUKsZQkYu5lXp+U3D79pe6Kl4S5SuG7CQDSVcYTzt0wRYOwwdI0+90K1D7EqiFmu/zTKN
 ZUBmWxLXCo6bWg9iXHe52W5zcTvlYYk5n0oq3aIDuBCW2G7T/a1PbJrM554lDEccHus2c0xNKA2
 M2f5BC+WenIepFBQ2+97b7GfFCdkv/qmpGpr8kuSNJYiQaXkNyEAPzashfPYy/qEXPwtHG+kMvT
 66lp1U9oqt13G5oLoyuOndGcQKIr2GIFil+CuJ4R5XvuBJye1lM9qNtLBgFFOtr832dWhm57Xs2
 Jh+lspF2P5PM/GefhygywI7Inos25m0H1dFyL/NSuWKn+HgLZZ3zI/pwX6shcWcBHCuzxFxsJzs
 Vt+f6tZxb3MBHvk8K4rQj2cta2fMbya7eAJR8mRnJS5acm4pVmRmzr/MyHNULYpmbMS4VuUvxbp
 oBNnksJsWOmV/PQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

anon_pipe_write() checks whether the pipe still has readers before it
copies each page. The last reader can only go away while the pipe isn't
locked and a write only drops the pipe lock to wait for space. So the
checks in between can't find anything that the one at the start of the
write didn't.

Only check when the write starts and every time after it has waited for
space. Later patches let a write drop the pipe lock while it copies,
e.g., for a page fault. The last reader can then go away in the middle
of a write that fits into the pipe. Such a write has always gone in as a
whole and must not start to end early with SIGPIPE.

While at it, add anon_pipe_no_readers() for the two places that check.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c | 35 ++++++++++++++++++++++++-----------
 1 file changed, 24 insertions(+), 11 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index 7d15ce76c8be..27dc8ec0bc6c 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -481,6 +481,19 @@ static inline bool pipe_writable(const struct pipe_inode_info *pipe)
 		!READ_ONCE(pipe->readers);
 }
 
+/*
+ * A write to a pipe without readers gets SIGPIPE unless the caller opted out.
+ */
+static bool anon_pipe_no_readers(const struct pipe_inode_info *pipe,
+				 const struct kiocb *iocb)
+{
+	if (likely(pipe->readers))
+		return false;
+	if ((iocb->ki_flags & IOCB_NOSIGNAL) == 0)
+		send_sig(SIGPIPE, current, 0);
+	return true;
+}
+
 static ssize_t
 anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 {
@@ -511,9 +524,12 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 
 	anon_pipe_prefill_and_lock(pipe, total_len);
 
-	if (!pipe->readers) {
-		if ((iocb->ki_flags & IOCB_NOSIGNAL) == 0)
-			send_sig(SIGPIPE, current, 0);
+	/*
+	 * We look for readers now and after each wait for space. If the last
+	 * reader goes away while we copy we still finish a write that there is
+	 * space for.
+	 */
+	if (anon_pipe_no_readers(pipe, iocb)) {
 		ret = -EPIPE;
 		goto out;
 	}
@@ -552,14 +568,6 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 	}
 
 	for (;;) {
-		if (!pipe->readers) {
-			if ((iocb->ki_flags & IOCB_NOSIGNAL) == 0)
-				send_sig(SIGPIPE, current, 0);
-			if (!ret)
-				ret = -EPIPE;
-			break;
-		}
-
 		head = pipe->head;
 		if (!pipe_full(head, pipe->tail, pipe->max_usage)) {
 			struct pipe_buffer *buf;
@@ -631,6 +639,11 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 		anon_pipe_prefill_and_lock(pipe, iov_iter_count(from));
 		was_empty = pipe_is_empty(pipe);
 		wake_next_writer = true;
+		if (anon_pipe_no_readers(pipe, iocb)) {
+			if (!ret)
+				ret = -EPIPE;
+			break;
+		}
 	}
 out:
 	if (pipe_is_full(pipe))

-- 
2.53.0

