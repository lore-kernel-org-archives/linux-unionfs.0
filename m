Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621891;
	b=HOvhv0vzVXEOFY+AdWZeMdXFuU76kVV5B/D199IpJiOQTvYF7z5pSBBPtvRiklddIF49
	 JwjPeweL/f9dEyXw7rLzQeSpoIwMuwi69XMqMr4fJ8fMHjEwBLsggrc0XYXE6wlAR5v0p
	 hwNPKw6+T8cM4Gz3xxfTgF/7jQ0oZNUF/IseAymQcovz+iwT5KwmyoXIxOUPPcda68JZF
	 fEYmiO2GaUcdR2a6xfxo6n5ZgEoK+J0Y8Jpp/mj/SAAGAwZf+EbWNTlpud2hb8oVtdD6b
	 hGaVzHVA0X5nH7QZz3uFFunFIjsUaoZ7q036a81COzpBPSrZr25N2w88mrm1oSMtYKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621891;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=cyL1PXra46UJEj7bdaG/FCd8ZIhKtIebgjKvbJjGm1g=;
	b=5miXBMpco8eOZCmRdD4O84q9GG+3LhHqjWLV4lCN00jP96whzl6U2D6xsfOWma212Q5I
	 541G+3xq9grFAIjhxDZX75Dv2mc2vCnYvUUN48gZNNFKe7VfF3B1U8SXw35meXWwcDs3i
	 rURk6KVjoDlI8xM7TENL6O5m2Sa8Pnr6AfhlkTlHujVle82VJF+2mnRwwLj4PaBwiPuJD
	 pYfyhsNRzTOFzmLpUnoz/pOUE0DmgLefxlGmuhooGtO/J643H2uSk2AZj+B/1KqU0TkOg
	 DYsF6XsqDAkP7t8maTk7qeob+kx/1opQ5AmijS8cAo12mSwqs0RECnF1EUK0eswBUGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j+xq01uF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BDF96081362;
	Fri, 18 Dec 2026 19:24:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j+xq01uF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 319B91F000D9;
	Fri, 18 Dec 2026 19:24:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621891;
	bh=cyL1PXra46UJEj7bdaG/FCd8ZIhKtIebgjKvbJjGm1g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=j+xq01uFKlrzv66XMUJp082+ulR/pNOrS+uWPrkHvWmFWjG65D6gpYg3O9PyEvw0X
	 jnM9nKkeaFNFvHMmI94QtTWKy4G8BsQ4fpRWc6ooIteOfOM2QZ8/JLtAFCmhYz2/Hg
	 vQNGVLjbdamGRsJd0x9/zKoaAC685OVrIengrZjQVgghE+dVVA8eJpQbv52XF8Djxt
	 Idi+XIzeKG03/WwyGSBziaNw9J5q6aa2ul4o4FMpWmwB8YDFXV7j6CiwW1olH98VaK
	 Y5a7BuTjmRJt+0ikKE2Ja/zA+mlm32W+uZlMsyj1F5oi2zU9aVhucMdZCPgyemwlVT
	 h26pXg2FKUwTg==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:17:09 +0100
Subject: [PATCH RFC 71/83] splice: don't clear FMODE_NOWAIT on pipes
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-71-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2633; i=brauner@kernel.org;
 h=from:subject:message-id; bh=RyCpxNkAuAhiQ3bLscR8Ls5+p05IRmvuF5itS3ckCQY=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYcRE+da0hmRed8FrKQNIKhvL96v3+ThQV0tO
 GhUjGAcstWJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWHEQAKCRCOsFbVPuyx
 LZ/2EACyndhp48BOQ1fhHvodx529zLA9S6L8GTsAmj2oTYzmsMRGPCp143swBEaR+cCSHtNdYVY
 drCN/v/vvvXougO8aGiKtRcdZnqWxYzp8m8IKFFJgV3CHrkkwr43OrsRWnobR3mdLCcXD1DA8wC
 sii8fbmA15qDNJqqJTHwcLJnYnB/5IpK+QMP3A2rfPuzdu4dMwTy81bqXNaqoqYsdNq9LhNZW3P
 HsP6a/A2B0LJbgVMnrnTtRr1Lc4tk1844VLKDE1Obm+6VMWD+qjefahrg7FmGIFEY+zQzqrf7Q9
 3O7ZoWgYx3QnoFwlj5T5aTwuK162bYJ2P6qJaSu+nQ+JvKKIsG65MEB60paQTz6AGmclgIhaZ28
 m7QikAE+UMwSPbhkjL8On3Mz0W9oh0FSgYRZJKSrwVY/zElgrxaoPl+5mq3di4Juq/+iHxEDkyf
 BJZoRikQbpWPdXgfokrUda7JdhMU4shbqGqOlZENUwvEnl3Z7gQoX4sirc64Pe+8tcgYaF9uW44
 e0byBmnIBjXOCrbi0KGIFVHWkC4GiyrZ6MaIdOb1JDWqbkwOmVeH4a2JZ4jF6Vn7hJ2UtsyCgc7
 6eEyY67X4UPUPytbrUFui919Cn/pVMrMRa9+HzB5+HycnSDidY64ZLgEwILW0TbLmhMAeReUtpD
 SMeKw+hc1ZQoP1g==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

In commit 0f99fc513ddd ("splice: clear FMODE_NOWAIT on file if
splice/vmsplice is used") splice() and vmsplice() started to clear
FMODE_NOWAIT on a pipe. Splice held the pipe lock around IO so a read or
a write with IOCB_NOWAIT on such a pipe could sleep on the pipe lock for
as long as that IO took.

Nothing sleeps with the pipe locked anymore and the pipe lock is a
spinlock now. So there's no reason to clear FMODE_NOWAIT anymore.

Note that this is a user-visible change. Currently, a read or a write
with RWF_NOWAIT on a pipe that splice() or vmsplice() was used on fails
with -EOPNOTSUPP. Now it works as it does on a pipe that they weren't
used on.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/splice.c | 34 ++++------------------------------
 1 file changed, 4 insertions(+), 30 deletions(-)

diff --git a/fs/splice.c b/fs/splice.c
index bacef7615091..fe6b31ff50ed 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -40,22 +40,6 @@
 #include "internal.h"
 #include "pipe.h"
 
-/*
- * Splice doesn't support FMODE_NOWAIT. Since pipes may set this flag to
- * indicate they support non-blocking reads or writes, we must clear it
- * here if set to avoid blocking other users of this pipe if splice is
- * being done on it.
- */
-static noinline void pipe_clear_nowait(struct file *file)
-{
-	fmode_t fmode = READ_ONCE(file->f_mode);
-
-	do {
-		if (!(fmode & FMODE_NOWAIT))
-			break;
-	} while (!try_cmpxchg(&file->f_mode, &fmode, fmode & ~FMODE_NOWAIT));
-}
-
 /*
  * Check whether the contents of buf is OK to access. Since the content
  * is a page cache page, IO may be in flight.
@@ -1675,16 +1659,10 @@ static ssize_t __do_splice(struct file *in, loff_t __user *off_in,
 	ipipe = get_pipe_info(in, true);
 	opipe = get_pipe_info(out, true);
 
-	if (ipipe) {
-		if (off_in)
-			return -ESPIPE;
-		pipe_clear_nowait(in);
-	}
-	if (opipe) {
-		if (off_out)
-			return -ESPIPE;
-		pipe_clear_nowait(out);
-	}
+	if (ipipe && off_in)
+		return -ESPIPE;
+	if (opipe && off_out)
+		return -ESPIPE;
 
 	if (off_out) {
 		if (copy_from_user(&offset, off_out, sizeof(loff_t)))
@@ -1960,8 +1938,6 @@ static ssize_t vmsplice_to_user(struct file *file, struct iov_iter *iter,
 	if (!pipe)
 		return -EBADF;
 
-	pipe_clear_nowait(file);
-
 	if (sd.total_len) {
 		pipe_lock(pipe);
 
@@ -2009,8 +1985,6 @@ static ssize_t vmsplice_to_pipe(struct file *file, struct iov_iter *iter,
 	if (!pipe)
 		return -EBADF;
 
-	pipe_clear_nowait(file);
-
 	pipe_lock(pipe);
 	ret = wait_for_space(pipe, flags);
 	if (ret) {

-- 
2.53.0

