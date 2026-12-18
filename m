Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621672;
	b=L72G3wvRUZicW7rR6BKuDtIJl25Ak6f/RVESKXHuhKhjYesL2oZ51pfQjbkr+3FcC54B
	 gH2M/ygCnM3zBFM9TmYnDJzu4QU5j2Y3rDa6/6YWo4RvJrrYzD6prl8q7uSa43i9qtQgD
	 UOSrBKBJlCdc2E+ga8u6GhCxoT/xfnCB32RUjSZ+zxHCj8+EWaaMOH7EXqMiqmDSRHYm5
	 I6QJb1Xfa78zPp7AlsuI6c8fdh5MCCCoBkUOVV0Sm3N04mv4hrehI7f54erxYf2WfQ/CD
	 XpUz/5/YyzW33JS3zhIj4DeswBczXBAFOtZF1TVp+Hris9XVVSNwul66KNwOHbi9WyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621672;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=bRfmFYl5nW1dU1f3r539/SVfvuH7XYXdoFkQ4kDHw3w=;
	b=Ght8YMpibwv45XVJLmrxHJXpFn4T/ZHbgaXFBq1JbyYAEUf5VQLnVX9ju4FRntOMD5B+
	 9rkKiY+VPmZJz+6vMIff6kuE9glUf5Dq3j9OjwgIUqXCkgpVppWEILm0rCFL4AS54mYuj
	 /waczHh9fMCac2HC3IhXLjSa7hjiiP0jXqYUwD02x8fnxyoqLFT2yPf58LPuyA0VScBqa
	 k8uQ9moowZi/xr9lENOwN7SHszrYHDrsR1ykN3uwWXKoGrlkgip0+BPUN4afxkOcI6FSq
	 Xg0U6XvTgFFZoGUBMVJ+LB774nfm8nm8Ox9KF7GgnXcRkVu6q6aXcOGpysG6BTalDfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oAV1J7D7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 315B460A3808;
	Fri, 18 Dec 2026 19:21:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oAV1J7D7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C14021F000DC;
	Fri, 18 Dec 2026 19:21:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621672;
	bh=bRfmFYl5nW1dU1f3r539/SVfvuH7XYXdoFkQ4kDHw3w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=oAV1J7D7TaXOf+cGKoWVKbMsLLIVTeSnVf8eO7+L0KW7BfVkWWidr8bjONXNVBo12
	 M2soJqEFAivtR/xuTHdCrscIAUZiZvURkERz+JefwnPWgRwi3JNOPm+oNiidAnlh+s
	 oDwcaBLdpiEjeOqNqQwi8UR3mgI8AuGGGIZYLFG2ow0djlclxe5ndBDFF+lvtEx+T7
	 NlDzqAvEi+L+VjC99BCC0GOPEY+T72Qm778Uus38bxmODRFdVBVprTizkIxDPfFYnS
	 rGTQ0cq1k3Luw6BdjOiSLxt8iNoMFdWRMUhugLfBKOt9MjZcvIYSqDmWuu154g6C78
	 9Eig6dgGS0i8Q==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:23 +0100
Subject: [PATCH RFC 25/83] splice: don't call cond_resched() with the pipe
 locked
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-25-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1865; i=brauner@kernel.org;
 h=from:subject:message-id; bh=f0klVj3OeArdAM6OP98yoS0bpRpBdTFTStdYJBZl1o8=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYbGI5ZQAiGC1lx2d06hrHN3zR23Nl2vTTXeh
 CGF0/h1QW+JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGxgAKCRCOsFbVPuyx
 LQ/6D/46DY9qI+9bYaU7u9wx18yPDBgkqxiK+MmujdKlvMYFTRzvqpN36tVjcUcwUgkqZ3LnRNt
 nw8FE4F9E3gZaweRF0xnAQN0SasXX9exZJGXMaPCjQIjGngZC+GAFnXMHZxVgaebq+1VZTilz3/
 84GO4k0glmb5BSyzfABVes7tS5CV5bISDIgwM+KrOKEoYKZ07bmaTjGolNj6pYINBkZNuiqHufi
 VAbi05dqfOi4vmZAvwrADChSbP6yZOKkeXTPRvVZpkUA3IjZZAuHwgS6ldFrJpD/9heyLlO58Vp
 8+KMfge7TZVMqB1LCwd6h85rTS0wWrq0obtmJQ9szh99/so1hQ5JdMC5Y33vWTffRuvqzzu2fvk
 RM14Vo43G619A2xWyAHHbIgcBDacwqjcOouXdzcxJLgTKKcQ5OKtle1lIAne9uUUBlU2QC3VKID
 s1HzeBG2z2fBtLb2UoUSBmzqHQ7mupusxk3JmV3K7pD2YEljUKGl7v+NBeKGvkqW/pImgKpKr59
 Fue5DEW9rSJA7f5A/JlBxPAJJ6rPhWatx3ZNZ7QWXrfsfQSrOX22vzam2ovoP903sccUeiQFo2Z
 4c55jmYArCJ31xmuEm/b7EZhOHClBVf5d5CMndQqqVbOEkqDmjjokQIvDDDJ7QOll/Nv596aDYR
 KsjTAynXnB6mJqQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

__splice_from_pipe() calls cond_resched() with the pipe locked and all
other tasks that want the pipe wait for as long as that takes.
Commit c2489e07c0a7 ("vfs: Avoid softlockups with sendfile(2)") added
it for sendfile() which loops in splice_direct_to_actor() over the
private pipe and had no other place to schedule.

We don't need it for a pipe that others can see. No other task can add
to the pipe while it is locked and once it is empty the loop ends unless
nothing was spliced yet. So a call takes up to what the ring holds and
then returns to userspace.

The loop in splice_direct_to_actor() still needs it. Neither
->splice_read() nor the actor has to schedule there. For example,
copy_splice_read() and splice_write_null() don't. So move the
cond_resched() into that loop where no pipe lock is held.

Note that cond_resched() only schedules without CONFIG_PREEMPTION so
architectures with lazy preemption don't see a difference.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/splice.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/splice.c b/fs/splice.c
index 475d98ba8805..52ca3595aaf9 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -525,7 +525,6 @@ ssize_t __splice_from_pipe(struct pipe_inode_info *pipe, struct splice_desc *sd,
 
 	splice_from_pipe_begin(sd);
 	do {
-		cond_resched();
 		ret = splice_from_pipe_next(pipe, sd);
 		if (ret > 0)
 			ret = splice_from_pipe_feed(pipe, sd, actor);
@@ -1002,6 +1001,8 @@ static ssize_t splice_direct_to_actor(struct file *in, struct splice_desc *sd,
 		size_t read_len;
 		loff_t pos = sd->pos, prev_pos = pos;
 
+		/* Neither the read nor the actor has to schedule. */
+		cond_resched();
 		ret = do_splice_read(in, &pos, pipe, len, flags);
 		if (unlikely(ret <= 0))
 			goto read_failure;

-- 
2.53.0

