Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621611;
	b=VxOjoLiOcu5Lwuc+f0jIt6BRaRzzjdhU9xxpO8mxfjL2oDxgAhS50CNh5+hCrg5bcXrF
	 TOooyIUM2ksthOXl0XTsCKSEPUtDS5Vbrgv4wq7G/yi1W3lg6JyDLZlj7sfxxCHubbYZz
	 FgEc41Ujojz4opBwFNiBQZ30IjtRNIBGQ5GoJuBMY4STTyRWnw7rzo2EqNQ9WYHShQZxp
	 A6V1/O9kQ8FykTQwSjCUXEhbSqET0OM3hv+jyxYnKFB9ZveRn9Alu+0QNaU9PlRePlsmF
	 XTV4D5d6UbLmAdFtZSEyq25rcyjY2Ba4r1mothbHm8BmXyJh5Syziw9sVumr30ARuzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621611;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=xKphHX/T6TLEv1Vay1nosBUjnr8AmOVKF7eB4acBaiE=;
	b=pm7WdSvO8w7pRHtS3T5brLOR0oqkhrdFDKkIgXT9S22n0QpEawxGertE6lJhmjj5oy4j
	 ESmXOQXqQ2d4wWAkTg3K0Jh7OyRSLytOS8xsMUGjpE3IjYAse7FiQbitmJuSyTefAj9hE
	 yhhWB29u7+l6O0xL7iciyVok1v6jVYMWgoFl6Z9kJo1ZF3vyMfSKtq4vxAfHCB106vKFx
	 vEmBAiM0v+wEBpZbtAnbrQ4U/wv2h1YgMNBZ1NJJm08zOjC2wlFBfcOsX3AP12gWwGN1Y
	 Pewk++M3DuviajfrLw+cNA/sdVH1+BAP4dhbFZEckfR2wE2ahXjqCj71CH6OlCfG81Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tbt6REbV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E588B606A332;
	Fri, 18 Dec 2026 19:20:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tbt6REbV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4623E1F000DB;
	Fri, 18 Dec 2026 19:20:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621610;
	bh=xKphHX/T6TLEv1Vay1nosBUjnr8AmOVKF7eB4acBaiE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Tbt6REbV1JeZWQDvXpIVi1CHSqJ0Nvl809rRbCL3Er96Kdf2S/co3L7xVVWUROqYF
	 jNzmB7XT8y11EUIypGsTRE2tp+WJKSf2y/GztVE6wzVu2RK6Cv/CB5bsVNjZR4cu78
	 AAbRy3YCvQyXUlUKpVoftlvBzpx+ey7t2a8MYu77AHNvgjvbxdbweLX35z0/R8x1h4
	 8UxjAkdGrJ4HxAJxi4CRiplVAS72cszB8CUVNO7jYWlGQdkA45esU4la1OczwUWzYo
	 y24I8sy0VdusdwcKnmv4Q2n83amFZ+vc7Ow/mDxj+kLR7qhhiaiWOSAXUegVnoa0Uf
	 k+2U0dsZpEg7A==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:10 +0100
Subject: [PATCH RFC 12/83] pipe: don't needlessly zero the page arrays of
 the pool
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-12-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1471; i=brauner@kernel.org;
 h=from:subject:message-id; bh=HYEwEBNtxszB3iJynmk8uISZHpPDkVCCmNODOpcsYk4=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYaxVup3K/8dAF4G1K88kstCFFzRRO9GIq06e
 K84HtIIvZ2JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGsQAKCRCOsFbVPuyx
 LbI+EAC9rGIbfej4otWZ34omH9KlLV8SIUdA+j8u023GtOm56HcSA9Sb8q9rbeNQThtZ+OZmPLr
 2pXVFOYrq15YsYzAeU8Ie0NBYcAlIthIwuYbuEoSPPoI/+e2MgvmQw4rJrUKSTV1FJaGgazQSAo
 RivH2nY+Ue5TMewtNCq8Hn8+M79tHSUHED3ExofupIpTCq/ATzC0sOEdSx2BvzTqWDHATfV/hv1
 6Y8Ufv/rBQWioGgUnvBjyma4p4BrYGtH4h+wsIrmFZpk7Z/5JchBYOdD6afFAkCX1j9aMHw1NtF
 qLk5MtyXtKN8sPlu7r++9oEYM1XxY72OqslHrmy8Fiv9Pst91jmqCpJPxJlQIJHFRjg68m4tsU/
 TyxM7AzWkp31m6wVaxUWUJ2LuJPzbyF42QyU2HPJKIWm6otFLBBDss/MjXtqFIersv2kXDAaxc7
 RIsWL39bPl8iFhpyGXLkWtHfARd3rRvxJfNEoaM9JcsbxOIlnGC1rqLg/bCwKXypA3PkzKRSkvv
 r4px6Eb3AjPHdFVYNejmkEy1odC9WrxQf1XbdMb5mKpUaKaBXmc4LzQ1X82/tnbImDyWIm1Qfau
 O0iBbF3X/R7Ktrps+G9fajbwxtqHgeqFqIoUS9GASZmQgx5BkflLJbLGZ+/8kGjA8747ASwbhqT
 poeh9vCJ2fZ6DYQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

anon_pipe_prefill_and_lock() and anon_pipe_trim_and_unlock() both keep
an array of pages on the stack. With CONFIG_INIT_STACK_ALL_ZERO that is
initialized to zero on every call. So that happens once when a write
starts and once when a read or a write is done. Both only look at the
entries that they have set before. So mark both as __uninitialized.

This gets rid of 41 instructions for a write() and the read() of it.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index b5eea3a991c9..d0903aa16a84 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -140,7 +140,7 @@ static bool anon_pipe_prealloc_push(struct anon_pipe_prealloc *prealloc,
  */
 static void anon_pipe_prefill_and_lock(struct pipe_inode_info *pipe, size_t total_len)
 {
-	struct page *pages[PIPE_PREALLOC_MAX];
+	struct page *pages[PIPE_PREALLOC_MAX] __uninitialized;
 	unsigned int want, have, need, n = 0;
 
 	want = min_t(unsigned int, DIV_ROUND_UP(total_len, PAGE_SIZE),
@@ -180,7 +180,7 @@ static void anon_pipe_prefill_and_lock(struct pipe_inode_info *pipe, size_t tota
  */
 static void anon_pipe_trim_and_unlock(struct pipe_inode_info *pipe)
 {
-	struct page *excess[PIPE_PREALLOC_MAX];
+	struct page *excess[PIPE_PREALLOC_MAX] __uninitialized;
 	unsigned int nexcess = 0;
 
 	while (pipe->prealloc.count > PIPE_PREALLOC_KEEP)

-- 
2.53.0

