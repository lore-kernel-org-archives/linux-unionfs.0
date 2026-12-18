Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621648;
	b=V+llyqxz3V0D3PuvpYHfsqkiYH+t1SiAS5Bu4Runsa0Fwdz5TixE6IXNOkrGxkDP6FLP
	 15HMiUhzpvR7Q8svY013n1dqTe+og+2FMRHYalCfYLdk6pKb52mpJXNPQrMX44WGDEGon
	 19FrTfZn2CxOETN88mV9jDy4GV8RNdgotuR7vGFIVG0hc0E/Jd1C3QZeW6EU5ywy0Xh4t
	 /WIhTyP2kkF1Xnm7nROnFk0Ds12jPEt2PSVoLruZf5G3sU4YNPZHBE1V5mZDJmrQj/0fx
	 GMlaHvXKaMIcXgcKTn+fmnhBFqzGjkMBZIS3nEZNMooRNhEvOSJCg3kr4YSGXRH4Row==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621648;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=2OMfd+OH60YGLIllxMZZHdULzXFclBOSQErBLjenagw=;
	b=W+yzPZ3lxkQV3mqpvpP5DNKW7MB9CGTJKjBP7zlBwo2Qkd/0dpECsKjsLhNXn9KxKqjB
	 JxbC2JvCtN+oTRmiA0Ed/2XEpOzxhkQCbDqyOqc1yyNOLt70zKXHL8Em7I02/KMJ93Epz
	 D6DNVIgbmpFdzENA3qBC240SksJoHi7TnyPdiiC29Oo4KzGEW1MgoQqkXngm43pTNBQfN
	 psMeXyCw0NGQJyVaX8bI59vaxsNapm1WyWMxnrKnAT4NVL8niaGvOOoepvKpxH5mt4C/r
	 IiwWflASBV5aGdP6GUi2A6tlKNQjbpBMd906NLP3c3T3KNlmdvnyQDy3sL26tDP2s9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QdC9WuKO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1FCA606AA91;
	Fri, 18 Dec 2026 19:20:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QdC9WuKO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2099A1F000D9;
	Fri, 18 Dec 2026 19:20:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621648;
	bh=2OMfd+OH60YGLIllxMZZHdULzXFclBOSQErBLjenagw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=QdC9WuKOoz0jAZmW798XcxzLc8ADAS0eojpRWJwhJ4aMJPJB8bgR2R4KFdAZT8lHw
	 spK7EkBhfKtt70Ggxtgb/kcMLDLJFunB/rC3JbT3tbKyCA1sUu1U4oU2Up9843IB5l
	 S+W1O0wYe212OHsC/jqmtwEKOhS0ally8blwlpHJJu4bFz6Dl70Jj/nLUCZkZZ2gmH
	 GhAKuv8Jixps90/UXPK2T5HU86sSmL0lW/LnlXUO9al4zdq6EtrAD60xdkuhvxTkx5
	 H4Cj8B6KBBKUtMbpIn1COlnD54I28Ga7BkD5FAq/YzG/PScXJ0eRSzooMkXUw+NSQq
	 n6t71bwLB6QaA==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:18 +0100
Subject: [PATCH RFC 20/83] splice: use wait_for_space() in opipe_prep()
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-20-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1292; i=brauner@kernel.org;
 h=from:subject:message-id; bh=7+Fwt9x4Y80k04ED4lsF2A+A1GWhZ38ABOezSu+a/ys=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYa+wMqXpW9w1pjYtRY+/INxHhsN2tSXuO1rR
 gdQjxdAo5SJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGvgAKCRCOsFbVPuyx
 LaMzEACmm8DOLhJSVmNySfxHTCkbq+6TlA+waKJslWa7ZlImoWraL/i1DZwcgGF4UnQQRhd/HeP
 trWYSU0p031TkZ5RYRhHBmkOmxh7FYeY9XZP/4B6a1ZgsL1A6LJguPZr1CXdIjMJFVDbMJpGHsy
 uF0xZEoykydCDCmf0YGT36MW9bB0uL983ujKjIvcOeoo/nuS8tKKUsCP52qPn/YA0OwWQ/pdhFr
 pxTKms8z6YCgK2hJwglWYcaEXvcfQqTzDRN0VdaxxeNBKlaytgwmiU/tND1+MrNASiq9KVdkepV
 uuXgkfbTYmoMFlgMwI3SLDIvSqBU8SgF8ydKmqSHBlv+c037W5C4tgB7+avCy8YZ9z0YAoiGOUW
 ICUxFSemvPeQJqe6WNOuPDINvIZPUNmqzxlhYy70ymqtT1kXla818dRgCcfaFKigXqUB7KSprxm
 VY7uSvRtgymHdebR+qN5o/NizVvDv78GF2nktdFAWFs6dj2SFP++berYu5LvcLt2h9WeJucFAxN
 e8/8BqH5H9TjPPyx7MGxTN6c+BMD2Z8YMRxtYVuaTnVRg0437wHgYheWd5nqdZHiLAuIdn6VU/L
 2sdGBaVypwF9XiRDKnBcv54tUmyCop6z+yg9JLSqoHhM8dpTTJGNea8jGOdMjiO3BUQPLlGqy+f
 t2nc5VpG0Dzm37w==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

opipe_prep() open-codes the loop of wait_for_space() for the output
pipe. The only difference is that wait_for_space() looks for readers
before it looks for space. If the pipe has space but no readers
opipe_prep() returns 0 and its callers send SIGPIPE and fail with -EPIPE
as soon as they have both pipes locked. wait_for_space() immediately
does the same. So just call it.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/splice.c | 20 +-------------------
 1 file changed, 1 insertion(+), 19 deletions(-)

diff --git a/fs/splice.c b/fs/splice.c
index 55e7693c43e3..42008b0cb9f1 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -1631,26 +1631,8 @@ static int opipe_prep(struct pipe_inode_info *pipe, unsigned int flags)
 	if (!pipe_is_full_lockless(pipe))
 		return 0;
 
-	ret = 0;
 	pipe_lock(pipe);
-
-	while (pipe_is_full(pipe)) {
-		if (!pipe->readers) {
-			send_sig(SIGPIPE, current, 0);
-			ret = -EPIPE;
-			break;
-		}
-		if (flags & SPLICE_F_NONBLOCK) {
-			ret = -EAGAIN;
-			break;
-		}
-		if (signal_pending(current)) {
-			ret = -ERESTARTSYS;
-			break;
-		}
-		pipe_wait_writable(pipe);
-	}
-
+	ret = wait_for_space(pipe, flags);
 	pipe_unlock(pipe);
 	return ret;
 }

-- 
2.53.0

