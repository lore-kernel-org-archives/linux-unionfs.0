Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621834;
	b=U1QjEMMzC+KPXq7WeLfS0XjC6aEGPosrjMhh/1GvFRAmMdSbiZU2xiKjBQjbLpUJCtEy
	 lfWfQjs8e62ucTcpZWJCJWP2VsQ6fGx+unRKkdSfC8x+WqnPzXyIEU1Gko2+Jwmy3u4n0
	 MukoJRBK9PulUMj8RuXAd+WGv4Bed4XidcK3b/eHnrkQ+PX+l8nskKf2eI064tCbwLhgY
	 dOqlmg0pE9Yh85c41qQkEbqGfq/qm3B3d/LRbaZRYGnPPg0hE7kszngikvJeEqiIu7Rbu
	 H6bz+QLZNYND28Ad6BW/IAmSnJPhnOJfpvcBo+DI6vTCFFDZSz1aFgnNBcm8ZqUuG8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621834;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=CLVqSvt2+HQxEzixg9oKroLCHQ+AUJ9AOmx/deXmUxQ=;
	b=qsbyXiip+4T1YkdAP5BIoMQrzUsJpkssLZ0ttGkaAm6NzCW6RZjYVfgiyE8lU3INLrye
	 jeYYJO0ovGwJ4iU6VLNHULnFNqladcRj8hp1RKixEoGimXipmRDRcY4rwdCTRcnSH6wUf
	 XnRg1fsUXi/ZyFInykJeV18Hw4feiA2WakSh97EITF1coA7eMuBoouxogjB5CRHz1PXw5
	 yPGRL2f4Lv5uJ+G7FN7RUcDqsyMmN/H5kOtckDc7dTm0rAczI7TgEQ3/412UNUB9v68UJ
	 7wxGuIDWeIWLbbH+p8XjITGZXRnzkV+sEvMv7B3qb8g/SFGUeIGeQ95jurSBFQNDuYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OtvfXPuc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B5CC606A33C;
	Fri, 18 Dec 2026 19:23:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OtvfXPuc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B4011F000D9;
	Fri, 18 Dec 2026 19:23:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621834;
	bh=CLVqSvt2+HQxEzixg9oKroLCHQ+AUJ9AOmx/deXmUxQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=OtvfXPucFEDKloQGNaYP+9O6BD6mADfDCG6jS8jwwoQ0x/ipOidRR/RKhFaErq888
	 LOtGEnrmXOuLtgY6yh4awmoVg1vpxlccK5S9J8NlcJSbmgob00HXKmj9XlxsfyH+7S
	 iGei2YPxWNH+qSO1fKDNjnc4GlsO7m7F0kr2D3kxYTH7JacW5s2Odjk7yt14Y1jE53
	 YRGp/FQCd+PRTQQUyhcrEkoWz5a+Q5IUq0U0hnqneXpBqATY5CYqsTfw7HmO8q7AyO
	 l7ezg5GNNgnrm0D4vYi8VRbkdErb4xdQd2rwu9O1t+y6GMQLPChiXWkDlW7QKf4tr9
	 JX7BE1RNqDdWQ==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:57 +0100
Subject: [PATCH RFC 59/83] splice: don't grow iter_file_splice_write()'s
 vector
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-59-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2803; i=brauner@kernel.org;
 h=from:subject:message-id; bh=KFqNdB5gJEBdHP4/SUUsHQd+u2YRtEubqWbTyI6NBCs=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYb90OcqJBDzTZXueI03qntymMZwAaRSVhDzE
 BpIu4zy4weJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWG/QAKCRCOsFbVPuyx
 LeIBD/4paVudzi/oRyna2ePALYP061AIdsT5wEqU7LMycqP4Yotb+zUj99ipjho2UgwQtMVG0/0
 Kkjo035r2iL6WiyyhD3QQLnkXSVz8IUrAUjyTBXJjaTfCkjWPonNEHAa4p2JZQid/dOm/z3i+FI
 xrCisakRgIoTpaVYZ4LVxIllZmE9sYC/QvhyknRd6+Psvw8LH22mNye7yTCWiRjjw2hQCoLq9am
 ph35S5//eXQuuj5jbabClgdbQrRz2zF/RjH+hkTeaWtN21TsBd93T1KJck4ZxngeL7fnC4RZo0a
 hdNBJwStlwSaLruZrHIwPYpRAwzirneSGKpxgHlmlO8Pn9KqX0PQm5PaLYSpeSIVfa9v7nupeH+
 /xeFm2aRt35mvqOjdr8mCC5NRMmvp+L3yUXmx1gIod0ybSjHmIUqbkLHSvt09enkz2dsC/sICW+
 wWoSZcp5ven2+lOpOjZwkb9U6NjLJsMmeLE3Z53b+cwrK8rWbujWDkU3RJkf3gCgHD1HZ2DBAH1
 dKhzp859rDCgod5W+QxK5Lx96Bhzf71IPekFJRRe2zQrTbVdc+0Bx1n5k9S5MRJ56vTaK7rk0DH
 OaQQwRs12IT26tgIW9KWiL3y5uBZH4tpovPARVVYnxE1YB/dzk7lL2Ftx5RLoLu+zAsWnI7Iyn1
 S+xO15Nx2plSanA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

iter_file_splice_write() allocates a bio_vec for each slot of the pipe.
If the pipe grew in the meantime it allocates a bigger array with the
pipe locked.

Instead, size the array once before the pipe is locked. If the pipe
grows in the meantime the splice takes more than one write. For a pipe
of the default size we use an array on the stack like the one that
splice_to_socket() has so we don't need to allocate anymore.

A bigger pipe gets an array of 4 KiB for up to PIPE_HOLD_BUFS buffers.
This is what the biggest pipe of an unprivileged user has so nothing
changes up to that size. A splice() out of a bigger pipe needs more than
one write.

While at it, don't zero the array and only free it once the pipe lock is
dropped.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/splice.c | 32 ++++++++++++++++----------------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/fs/splice.c b/fs/splice.c
index 20ada9fe6310..8f3120d6f9d8 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -734,16 +734,25 @@ iter_file_splice_write(struct pipe_inode_info *pipe, struct file *out,
 		.pos = *ppos,
 		.u.file = out,
 	};
-	int nbufs = READ_ONCE(pipe->max_usage);
-	struct bio_vec *array;
+	/* For a pipe of the usual size. The loop below fills it in. */
+	struct bio_vec stack[PIPE_DEF_BUFFERS] __uninitialized;
+	struct bio_vec *array = stack;
+	/* If the pipe grows in the meantime it takes more than one write. */
+	unsigned int nbufs = READ_ONCE(pipe->ring_size);
 	ssize_t ret;
 
 	if (!out->f_op->write_iter)
 		return -EINVAL;
 
-	array = kzalloc_objs(struct bio_vec, nbufs);
-	if (unlikely(!array))
-		return -ENOMEM;
+	if (nbufs > ARRAY_SIZE(stack)) {
+		/* Only what one lock hold walks. */
+		nbufs = min(nbufs, PIPE_HOLD_BUFS);
+		array = kmalloc_objs(struct bio_vec, nbufs);
+		if (unlikely(!array))
+			return -ENOMEM;
+	} else {
+		nbufs = ARRAY_SIZE(stack);
+	}
 
 	pipe_lock(pipe);
 
@@ -757,16 +766,6 @@ iter_file_splice_write(struct pipe_inode_info *pipe, struct file *out,
 		if (ret <= 0)
 			break;
 
-		if (unlikely(nbufs < pipe->max_usage)) {
-			kfree(array);
-			nbufs = pipe->max_usage;
-			array = kzalloc_objs(struct bio_vec, nbufs);
-			if (!array) {
-				ret = -ENOMEM;
-				break;
-			}
-		}
-
 		/* build the vector */
 		splice_batch_fill(pipe, &sd, &b, array, nbufs);
 		iov_iter_bvec(&from, ITER_SOURCE, array, b.nr, b.len);
@@ -805,10 +804,11 @@ iter_file_splice_write(struct pipe_inode_info *pipe, struct file *out,
 			sd.need_wakeup = true;
 		pipe_unclaim(pipe);
 	}
-	kfree(array);
 	splice_from_pipe_end(pipe, &sd);
 
 	pipe_unlock(pipe);
+	if (array != stack)
+		kfree(array);
 
 	if (sd.num_spliced)
 		ret = sd.num_spliced;

-- 
2.53.0

