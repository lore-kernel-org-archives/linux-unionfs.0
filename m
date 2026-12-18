Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621715;
	b=HGNRhnEAILavXhvrXeRbVJNDtq7e0z8CspNgaaItUyetYZftS989bZ53Rbshqzztoa+P
	 zaMMZv0FJI1P3FnLKPQ5d3yBHtJolV0RU1sJsFMp2lwOr0fqOPvsrOsre+4nK6IQLnN0l
	 FeZucM2vmVxxAPuaRymIGd3FhksVdMmrlLdruvssEvz13J/Ea2MDq2nrY7+OTcZLtTEkx
	 WtkEewjaYVmDazjW6YMbaBuqc8HI/QD7FiyQJn4NCn9xz/q3jLqzqLfdxZ/Tndm70mOBs
	 AbPM9285jGPw2FktgnQetCGRIk/seLdUr3WbQn5r1bhANDGQhuSUpFl72vpaWopXhbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621715;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Bn5QabsbqMqpPAJwuvtQDR4xSQnu4hWM1CKZcDNPkVI=;
	b=nMUjLRFTrtK7T4PztfT1D1nIstFPIiTCKM407jBCTV72FtxOheTN6Ht7dKR0VafxqFf5
	 Y2JXcRstUJ7Z4IU1eEPqOn4vcv4Upii0uxKwPAkHjTV+wcCfh0sOfhdzT3M2c2MmdjesT
	 XUuOsqBuA8f+biQmVA2eLTjqN0SKfHSv/Clv0frOlwgJ/ZLmidOX1cNzb8GjafwLKHovs
	 wQbtNv+XhnayRcS4tiPOfh9J8K3lGc1PNl0QezHtGvsyKiwDVeke3CvMr+di2ihabb624
	 uPuFa/nefxptq+C7CUNVedqijskO1QpZnW0SDDx5mJiT0zBfqJTiy19B4BIygihmaMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fg5jQdb0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFD4960A2627;
	Fri, 18 Dec 2026 19:21:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fg5jQdb0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E72E11F000DA;
	Fri, 18 Dec 2026 19:21:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621715;
	bh=Bn5QabsbqMqpPAJwuvtQDR4xSQnu4hWM1CKZcDNPkVI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Fg5jQdb0zOnvg4QJbZT8qfNIWQrRKDVOjPOqS2smyHnocoCgw9umcQsP+sSexXBOf
	 0u/tVx5uosbofvOZK55LpYatxjcvJD9uYosd0Xz4jYZd54olEM0jOBGXiMmYXe6rza
	 88+/a0U8A6rgAi/ajujvHdI3gozSGUg21geN7DG8F5ZMQbcEubCtUOg3SFPqpxmwWm
	 DGZaks/0I5znMTps1UKGOpQkBv3pwt0hPum7rvOCpGLKYJnTYSTuHsCSWqJr3Y9tGY
	 rh680Qd9P8u3V4LpLMufitlY/wVP1d1ZgcvD2NvWmDzBUObETzmAFV9Qaw/K0CDz5Y
	 2JdGonWTxONjw==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:32 +0100
Subject: [PATCH RFC 34/83] splice: exchange the rings when filling an empty
 pipe from a file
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-34-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2942; i=brauner@kernel.org;
 h=from:subject:message-id; bh=r58ja1QFxuuTQxLFk83b0arDXu0ph0t8hOERNKWto/w=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYbU2/VKrN9qsUKx9nQwwiMt5ZKr/Z4P+u0Q/
 0wwe4qaF3aJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWG1AAKCRCOsFbVPuyx
 LUA3EACjT9nzQ+4OSNWldjuvVzoevEGr3lGhdNvSL/pXtIN7qpHuiDniWdIe822cNnD0j/8PcDG
 b5fu9Bg4G60PIVAYjUmIHWFYLmBhr0n+NIfn1PDP4mMdWseaZYzNgDiVEmYqL0qzM/sTLeTcBqU
 o+TYCGvslD3cP5+4SChPR1ugRP0LlKaol3R8K4IqRr0KxCBgRBtXV4304847WLM1jjexYiT4Sz8
 FefAhTe1DqwPw6rCy9CfFrw3DVcgLL/uFEyducjFmqhT7QIObXzB00qbUF/kVwXzLY1iGjUNRq5
 aUCizFT6rDndSQGVoTVudyU4Xt+GJcOUcvTDqQ+2O0M6LqzNG0sPZ96m2upoGklBbYs0SgBgX04
 GNwf/oUsXyLW1Z5fjQ+IcK27uTHOAw96JN0S4eSW/E301R4rQX4FYWOJMUs1CXFFL9/O9eiUOCA
 SZ6hpW7V8l5Is0SF5MM3MHw1Oqh1k9jycu3ihtH2J/KuWcPB0ccrrypDQft1emPCW2kWI6zysSL
 4BKueqwrFuhnZqcrYONT6Y6FbBVHgO9uUygF+pIAseN1yNsgMrzHu0CyYqO74h7hbKizMbVU4iQ
 JcYD4xzKZGTpwiJ5wGmC0H7SALr+rZyy5tUtc3F141az8I/K7Tw4uKh77HB26VTSQzhqLcElYf1
 rhZBO74ctDy4kfA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

A splice() from a file into a pipe reads into the private pipe of the
task and moves the buffers over when it has the pipe locked again.
Moving the buffers over looks at all of them once more. We don't need
that if the pipe is empty which it is whenever a task fills a pipe from
a file and empties it again before the next splice().

Instead, let the read fill the slots that the buffers are going to have
in the pipe. If both rings have the same size just exchange them then.
No one can see that half done. The ring of a pipe is only looked at with
the pipe locked and F_SETPIPE_SZ replaces it the same way.

Moving the buffers over takes 35 instructions per buffer. On a Graviton3
that is a 4-6% regression compared to what we have now for splicing a
file to /dev/null through a pipe and a 4% regression for sendfile() into
a pipe and for reading a file through a pipe. With the exchange there's
no regression for any of them.

A ring stays charged to the memory cgroup of the task that allocated it.
After an exchange that can be a different one than that of the task or
of the pipe that has it now. It is freed when the pipe is closed or the
task exits.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/splice.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/fs/splice.c b/fs/splice.c
index 41a69cd02ae0..de5ae4e3813f 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -1291,7 +1291,8 @@ static int splice_private_pipe_size(struct pipe_inode_info *pipe,
 
 /*
  * Move the buffers of the private pipe to @opipe, which is locked and has
- * slots reserved for them.
+ * slots reserved for them. If @opipe is empty and the buffers are in the same
+ * slots of a ring of the same size just exchange the rings.
  */
 static unsigned int splice_private_to_pipe(struct pipe_inode_info *pipe,
 					   struct pipe_inode_info *opipe)
@@ -1303,11 +1304,16 @@ static unsigned int splice_private_to_pipe(struct pipe_inode_info *pipe,
 			 opipe->max_usage))
 		return 0;
 
-	for (i = 0; i < nr; i++) {
-		struct pipe_buffer *buf = pipe_buf(pipe, tail + i);
+	if (pipe_is_empty(opipe) && head == tail &&
+	    opipe->ring_size == pipe->ring_size) {
+		swap(opipe->bufs, pipe->bufs);
+	} else {
+		for (i = 0; i < nr; i++) {
+			struct pipe_buffer *buf = pipe_buf(pipe, tail + i);
 
-		*pipe_buf(opipe, head + i) = *buf;
-		buf->ops = NULL;
+			*pipe_buf(opipe, head + i) = *buf;
+			buf->ops = NULL;
+		}
 	}
 	pipe->tail = tail + nr;
 	opipe->head = head + nr;
@@ -1338,6 +1344,8 @@ ssize_t splice_file_to_pipe(struct file *in, struct pipe_inode_info *opipe,
 		return ret;
 	}
 	reserved = pipe_reserve(opipe, splice_read_slots(in, len));
+	/* Read into the slots that the buffers will have in @opipe. */
+	pipe->tail = pipe->head = opipe->head;
 	pipe_unlock(opipe);
 
 	max_usage = pipe->max_usage;

-- 
2.53.0

