Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621749;
	b=YNyjorT0PhWZO6bdtb/aB6Q9ZFrDfJjvrCWYE6uvfe03XJz+/gbdP6NjOY9YU6kat340
	 CWbURewfXeYc6d5B8eN6PRoYdxfvRIg2+KYLCXGtW7m0Oj6R8p4cTQvtmUsGB4K91r7sW
	 UuOCrS/0u2xPE+IUbNegW8cXcCW5r1RDMscwqccAzwvD841PAPh8jLK7hSHNWQIZMPwQz
	 1H0YYI/fP8bGuHwuHKbADcPpUtDdYbHSlv95HR7tIaeIRRx5CQE5PJuFsdCg6sqh4qyOa
	 Sm4pvnISl8pRLGkGxfbfYDz8K1rHXDS3C5DlwzlPd+eJX58u2IrUb3pq5XuDF9Baf5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621749;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=x88g70YyESwdFxdXTHekoRXd/JvEhC5s+Df3MHvVssA=;
	b=JO6iHlJGm9/COHNjqWbymg6LYIR/T8YHfh9FHeLqUQNtZPvPdxugjSiQK6SKOfS7e9QJ
	 hJRphPZwzB9bITiVRMGk+A1IzKDA2/VlkNiFUrFwXsulCBrHy0nCwgLPKTxNM5GSiGwCs
	 mQY2RnboBRjoZ6/WUGUOqnXEeImENd1nx6XCEwRd3p3VFWNuyG00K1bwIvAhrRDUxy799
	 XrydbVrw/rk1v2VH7tdYTtlTX8chWCzKrkJznSAeAkeCKbCwpC2WvsxWNzbQIhlKjPcHQ
	 BuHOqMuqLGHZlWhaxSjZ9TMGpPsVh/nvYIuJ1P1zeFwztmkAAJRt2X4uQwp1ep+czYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D2H54J8S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6360A606A6A0;
	Fri, 18 Dec 2026 19:22:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D2H54J8S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A13A11F000DA;
	Fri, 18 Dec 2026 19:22:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621749;
	bh=x88g70YyESwdFxdXTHekoRXd/JvEhC5s+Df3MHvVssA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=D2H54J8ShsWUBCXMUKhXX5ikgrdaZbxed00LNkt3CT8LHK3CRfsm02sMEmf8A7wUQ
	 qeOe0DCy3yhszGGIgdcq18NSuqiqOxVEthfNnRr4EjMKSahhQakXIm6BxKzNieXlTd
	 fOEOYazwHvmSLU78QXv2zkjGII6HI0g0rNayXZKgqm2asveVD8rzmdlNrvnTqdDp96
	 2SFOV4XMShFqmBtBpqGoad4Q6s/hvl/BmEwnfnOjvIcLls5fSXcm85cspDK1ooPk9i
	 VzBqkbHJoPUMYMwjTFuzxHOz9Av6Dmk3wEWmeXYbdwUwo3S8Ye1fGHuWYw4cqHsotU
	 iJrgoET9CPHHQ==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:39 +0100
Subject: [PATCH RFC 41/83] splice: update comments about the pipe lock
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-41-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1776; i=brauner@kernel.org;
 h=from:subject:message-id; bh=sxL4HIzFqY+2y1ukijgND3pQBmaVYorAurVro0AfLog=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYbgmPTHNIHsH5YgW9DbnPic17T2s4QBrbjvU
 bfv2jfDHkOJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWG4AAKCRCOsFbVPuyx
 LRUGEACfFsqv6MwG1xbMoF5sHduz1WJVJSM+YVfMmUdEHEpbOcCXfhuGo3a2+3iRp+7oFuWcR5B
 1k2AMAi2367ssuwI9haORvRyBbnzuLi6yO39Gx5p569UMZi1FxfvbkmeiGbl1oiAa+oy/X92k+k
 nOw5/8MqZu0re0BlNv9dbVVgzww3eZvLB7YUOiIaQ7GUK3LsCcmdQWvUiJljPSvaSv6X3E4isOs
 uBGKIlFPKoi+WDDHXzFbrktcEx12NwEzkWTMo+ZgM77999BxXH+FtN4Uzi9qFsSB7LY1EuImUyW
 YxNDK0zjwqIvBkULrPEprHV6qZWDFIFMeOg/gdrLhf+pjVqOQwbTGhYo5RzJfHgMcXdncbLVWK7
 FJvZUhu1+ZrW2iZaic0AQ/BcySya1GN/9BzVavV27ip5giO+jSfw+5cdvmpDFdKJB7G2of0l5aj
 SqxH3OBzJaeavJ6EmLqt6lkKwdKDU6IZT64aF6bixvlnJ4U74cSxMear4NBDEvfPYIvuJMe2dX9
 Y7VnekYtl6IPH2xWUXII6bBud/IIpOwG0KSWY5/JSuaOlKI9RHp6sNa+qeDQ3JVhZJG8aZ1OXck
 iHVoUb3nvurVUiRrGHdlN6Ixhr/Tc+tkM0020cir9CJRskE2qkiHZ5AuGMOkC4desGaxq9/iii+
 r/O/7n7utkHmMRA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

->splice_read() isn't called with a pipe locked that others can see
anymore and ->write_iter() isn't called with the pipe locked at all.
Update the comments that say otherwise.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/overlayfs/file.c | 6 +-----
 fs/splice.c         | 4 ++--
 2 files changed, 3 insertions(+), 7 deletions(-)

diff --git a/fs/overlayfs/file.c b/fs/overlayfs/file.c
index 7433220d4ad6..eaf4f22f97a4 100644
--- a/fs/overlayfs/file.c
+++ b/fs/overlayfs/file.c
@@ -400,11 +400,7 @@ static ssize_t ovl_splice_read(struct file *in, loff_t *ppos,
 }
 
 /*
- * Calling iter_file_splice_write() directly from overlay's f_op may deadlock
- * due to lock order inversion between pipe->mutex in iter_file_splice_write()
- * and file_start_write(realfile) in ovl_write_iter().
- *
- * So do everything ovl_write_iter() does and call iter_file_splice_write() on
+ * Do everything ovl_write_iter() does and call iter_file_splice_write() on
  * the real file.
  */
 static ssize_t ovl_splice_write(struct pipe_inode_info *pipe, struct file *out,
diff --git a/fs/splice.c b/fs/splice.c
index c912a9167c93..7d080567a45a 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -929,8 +929,8 @@ static ssize_t do_splice_read(struct file *in, loff_t *ppos,
  * @flags:	Splice modifier flags (SPLICE_F_*)
  *
  * Splice the requested amount of data from the input file to the pipe.  This
- * is synchronous as the caller must hold the pipe lock across the entire
- * operation.
+ * is synchronous.  If other tasks can see @pipe the caller must hold the pipe
+ * lock.
  *
  * If successful, it returns the amount of data spliced, 0 if it hit the EOF or
  * a hole and a negative error code otherwise.

-- 
2.53.0

