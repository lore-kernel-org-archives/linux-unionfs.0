Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621653;
	b=G+0bOjrMwEoZMXwrPGhMov00kjwtU0p4D9xv6uuwtzxrDNYdb4vegRERFXbU4z7RkMLu
	 OM72+tiS93a7QNxv13fvdLkL7z1KkhnkOygs+tgPcpK3CYKrwCtXrDVPwWvcjjg94N+TW
	 SiK5RXL85BmC60MtNnAYENU7NVBkEhyXKrVM5E8rFg2X2CnbiKotmPA7CmCbYnAISKh0S
	 dAJnNX9KL3yoZapiul+O2lv1ur6UTSih7UvALs+b80RuyFZJEubSQKEprMFFCh9h8jGUo
	 hqgUmTLkSboZrJm4yzD3CwUh2iOf0I6Z+0Zj0gSQHticct2dKAZLsDzL0XZK3b3VOBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621653;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=wg2akphdBU+dFyVjzBpCs7FNLTa9NR8squ3yhpg8AGo=;
	b=LrdvIdZvCiEX73uSn4b7L5vib33oAZlbXza2BkiotGjkYGmEh3IFLa75OtZ64Oowv+g0
	 7lN2damXun93Uv3P3fiO104NarhidkbJ+Np09kf5+rztm8UzLULpQ3vQPNl8yn85GqMRs
	 Ecok0XdpNxnoXMjICQaAh5Styn8U4aFd3I//lZkjGxd2fBHxhDBKNJRlznFQfPJ2mPnll
	 eP3quBCYoZaZdS+llsFlIsYTqalgJhIGs7xTJwM2owyKumLAqDEDWXiqbWLDxJYzaED9g
	 eH6J5QTPpye2wds8uTPi4TOU9PdMF7gCnHuOBDxLqM5U1XFVznAVHh7YzYvZSLQQd/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ls5hgjo8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C534606A684;
	Fri, 18 Dec 2026 19:20:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ls5hgjo8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D06A91F000DA;
	Fri, 18 Dec 2026 19:20:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621653;
	bh=wg2akphdBU+dFyVjzBpCs7FNLTa9NR8squ3yhpg8AGo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ls5hgjo85OsnFi+GhHbDmYL/JgLuJyQ2GZMDudBPOev0rht4UBuBthJsd/sK96/Yc
	 YTke/Ahkl9vKYxN7Z28Jl9xDVaP7UUnzUUCo/4tdQ3N7+cA86V2ql+NA3Ehln4ZaZL
	 mvZu0Ixiwwi8002IkeNc9BdzHApvCTs5MCnIS8BsxJJK0NeNrjhSGaH6JmfeTgOp1q
	 Y8ekm2T9pYHge9M5ktPNnDyjKQ55aHmRTcExs0GFjeIFEw85JXhCGagKcGBLo3azR8
	 0usuFov3+bkofaGAz2R+kND5LW9GFok2eqNBSaNYgbdx9C4e6By7sYxHr/VnLRYay9
	 u5BnvZZnQ9WyQ==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:19 +0100
Subject: [PATCH RFC 21/83] splice: add splice_lock_pipes()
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-21-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4054; i=brauner@kernel.org;
 h=from:subject:message-id; bh=Z9ObedTd/1eqqtYZx0iBDUiRC+no9L7ohUKuz/ZrJWg=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYa/TVsmIXnlikI8LipbzZqvJHwjrf4NqH8UA
 gODZN/F6ZmJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGvwAKCRCOsFbVPuyx
 LQLKEACDpLgp+1frsofcdbyFr0utPmxuuyqGJUhUao/IXr2w6ah+mhL1ZUMpZKqxmh7UAH6ByBf
 dL7SD9adp3+y1A8s5ZmtTzpXQdkiQ3v0IzW0c5wGS5edhpOINgcqy8Hzt357tTd3EvmctU3y4gg
 K/0UY2U7CHqHKysIGwgcgbap7GXGYHf5SU0NKgnTPGx9Nfzpy7CMGatlF0EbIfmQyydCv1fcofu
 9A1m9AF5FOxhbhP9JbKP8oRMBDmF7H0mxoHOYGC7mkUWNbKGh5FKDLIjTrzLptyWgCVg6YgT5hl
 sC85lB9esEROI36GLa2t9SVlgJBBHfl6J0WqQaTbHIX8E7ewXsXSWbTY6fB6M7mny0Fyi7SwkAE
 enKLH5bOtjgVhPeA3ztwf8U0n9CIUL/kGzkYYeQLJXZ4NpRwRT1ZXeYJIUM2UBG2wQ4nufqLBId
 1vbmyRz2muKY8erEP5nbnQfHdrBFz1VrZr3jvqa+m6h5vl9kbonluPsU8HCWuzhNoDK65TywqX5
 KeDtxrUMBHnv5llpKU5efAEIGJXh/UTvqTiSItq1VPAvHb8X6hJ4I4c8mI+oDg8cdMWq/TLfhnL
 0G04bapSNhXX5A78wX/lSPVPk6MhPmWTsWoFtVF6QDBF+wPNH/wOMM4FFIZSboPF4PQx1RNctd9
 oM75h6FCucj4l7w==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

tee() and splice() between two pipes call ipipe_prep() and opipe_prep()
to wait for data in the input pipe and for space in the output pipe and
then take the locks of both pipes. Turn opipe_prep() into
splice_lock_pipes() which does all of that for them. It looks at both
pipes without their locks first so that check moves out of ipipe_prep().

In a later patch a task that had to sleep for space counts as waiting
for it until it holds both locks. This way that stays in one function.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/splice.c | 69 ++++++++++++++++++++++++-------------------------------------
 1 file changed, 27 insertions(+), 42 deletions(-)

diff --git a/fs/splice.c b/fs/splice.c
index 42008b0cb9f1..475d98ba8805 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -1586,16 +1586,8 @@ SYSCALL_DEFINE6(splice, int, fd_in, loff_t __user *, off_in,
  */
 static int ipipe_prep(struct pipe_inode_info *pipe, unsigned int flags)
 {
-	int ret;
-
-	/*
-	 * Check the pipe occupancy without the inode lock first. This function
-	 * is speculative anyways, so missing one is ok.
-	 */
-	if (!pipe_is_empty_lockless(pipe))
-		return 0;
+	int ret = 0;
 
-	ret = 0;
 	pipe_lock(pipe);
 
 	while (pipe_is_empty(pipe)) {
@@ -1617,10 +1609,11 @@ static int ipipe_prep(struct pipe_inode_info *pipe, unsigned int flags)
 }
 
 /*
- * Make sure there's writeable room. Wait for room if we can, otherwise
- * return an appropriate error.
+ * Wait for data in @ipipe and for space in @opipe if we can and lock both
+ * pipes. Returns 0 with both pipes locked or an appropriate error with neither.
  */
-static int opipe_prep(struct pipe_inode_info *pipe, unsigned int flags)
+static int splice_lock_pipes(struct pipe_inode_info *ipipe,
+			     struct pipe_inode_info *opipe, unsigned int flags)
 {
 	int ret;
 
@@ -1628,13 +1621,27 @@ static int opipe_prep(struct pipe_inode_info *pipe, unsigned int flags)
 	 * Check pipe occupancy without the inode lock first. This function
 	 * is speculative anyways, so missing one is ok.
 	 */
-	if (!pipe_is_full_lockless(pipe))
-		return 0;
+	if (pipe_is_empty_lockless(ipipe)) {
+		ret = ipipe_prep(ipipe, flags);
+		if (ret)
+			return ret;
+	}
 
-	pipe_lock(pipe);
-	ret = wait_for_space(pipe, flags);
-	pipe_unlock(pipe);
-	return ret;
+	if (pipe_is_full_lockless(opipe)) {
+		pipe_lock(opipe);
+		ret = wait_for_space(opipe, flags);
+		pipe_unlock(opipe);
+		if (ret)
+			return ret;
+	}
+
+	/*
+	 * Potential ABBA deadlock, work around it by ordering lock
+	 * grabbing by pipe info address. Otherwise two different processes
+	 * could deadlock (one doing tee from A -> B, the other from B -> A).
+	 */
+	pipe_double_lock(ipipe, opipe);
+	return 0;
 }
 
 /*
@@ -1652,21 +1659,10 @@ static int splice_pipe_to_pipe(struct pipe_inode_info *ipipe,
 
 
 retry:
-	ret = ipipe_prep(ipipe, flags);
-	if (ret)
-		return ret;
-
-	ret = opipe_prep(opipe, flags);
+	ret = splice_lock_pipes(ipipe, opipe, flags);
 	if (ret)
 		return ret;
 
-	/*
-	 * Potential ABBA deadlock, work around it by ordering lock
-	 * grabbing by pipe info address. Otherwise two different processes
-	 * could deadlock (one doing tee from A -> B, the other from B -> A).
-	 */
-	pipe_double_lock(ipipe, opipe);
-
 	i_tail = ipipe->tail;
 	o_head = opipe->head;
 
@@ -1778,21 +1774,10 @@ static ssize_t link_pipe(struct pipe_inode_info *ipipe,
 	ssize_t ret = 0;
 
 retry:
-	ret = ipipe_prep(ipipe, flags);
-	if (ret)
-		return ret;
-
-	ret = opipe_prep(opipe, flags);
+	ret = splice_lock_pipes(ipipe, opipe, flags);
 	if (ret)
 		return ret;
 
-	/*
-	 * Potential ABBA deadlock, work around it by ordering lock
-	 * grabbing by pipe info address. Otherwise two different processes
-	 * could deadlock (one doing tee from A -> B, the other from B -> A).
-	 */
-	pipe_double_lock(ipipe, opipe);
-
 	i_tail = ipipe->tail;
 	o_head = opipe->head;
 

-- 
2.53.0

