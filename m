Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621643;
	b=DcpuoSkURIn2s0cYyfcxbiHs7RdWhngViB79SNFC2w7KQjGIEk5w2ZqEf1FXOQn5XY9z
	 rpOizCxfRh+RM6M+TlyYVHdB4kFL7mnKFmLxYiO3JlNbXfedWZcnMLsqq3tj+YYV0u/vR
	 loMrK2sZY4ROvdMasVReAMONeBKtGQBedKCQL5gAwoi9oArDJjFJRiaYjnMNG/wch3SSY
	 1Q99SR0CVInMpicwWvYZgv0uPPXFWnsaF/RZmKlVgmhdl7XiaTv2q0UlX3ATBVQ98DHXD
	 uEo096Qnb3VsRYqLrhC9ck7DCG4NOrRVUSF3KXgteY6H8qfRbeR3DwO0/JmiO7e1SgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621643;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=d7//R0gswSOL4xLvrAznu2SZnyHnB0CMNadvMZzC+dc=;
	b=AIkVo6Rxks3Pufa74d5Da1jAe1aHRcDDgs8G+BGcLUudL6ZnYLLeZmNuct80yWv2DTb1
	 MRbnZcDIy5rnlCtvNZ0aYe86OfKvRlQt80v1hlKjUfNnFfEXj6X4YP9Wl5rz9eHd0IpOK
	 tGpPUr8oeNUwuUFF/Srp9RiX4QpqkGHlMJQ6dj/IIs9kUvKxZ1TpPudGarJkMnECCLasK
	 lv/QBESeGeEXCWhapO9cVzat7hpf6dpfwjicV5kYdLvOtkSyqIVLFVu+nPpiI9kuZwnoz
	 D5XVru16sYRucfTDShyCYRykAv1RH3rZ4I7nQOdebR8dg4+DxfqSNzQlQxCRY6ZBoQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g1pAEc72;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9394606A6A7;
	Fri, 18 Dec 2026 19:20:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g1pAEc72
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56FCC1F000D9;
	Fri, 18 Dec 2026 19:20:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621643;
	bh=d7//R0gswSOL4xLvrAznu2SZnyHnB0CMNadvMZzC+dc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=g1pAEc72Mc6nY3swux4sXoGLGgYpaiva6E494SwWrbtib8FA+l+woX8Jyrm/S3An+
	 Pz/dlNTC9c5XZCyt3w4wuSLP+NcQ68XPbe2zazPAI8MpVqoPTqjEI/m5lP82C8q1L5
	 nu10xUn/cw8OFFT22Uxs7HohAK22e9sDQ27op2FbxgONo1fkgtdul/hlVByRwKl+0b
	 IDkwjDoRyO4mkbIVwNnIvRmPrZISfMMFCdp8WuxgoKpmJ5191snMdZ+E6olgzwG6RJ
	 MjcE8XFetXb9oL1bEzUq/oG1+HF4ym+fDwlNxWQzmwd1zKd5d9QDE27oTJvL/YFzoO
	 DlypUmgKRYWCg==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:17 +0100
Subject: [PATCH RFC 19/83] pipe: add pipe_is_private()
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-19-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2757; i=brauner@kernel.org;
 h=from:subject:message-id; bh=zFfZmAjpRO/t+Q0hDrJyV8xMZ9RY0wRbspHcgAKBTZg=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYa8jaB4VUi4aHpX0LOmpYQDntmb/5RqShcuC
 Zimtc+1RgeJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGvAAKCRCOsFbVPuyx
 LV/9EACEnz7SZmkrsUVpaJ32TeQJDaFBt6sL1QPIGs/uOtZGZLN9sqaJRWhFQJJyS2anZOHHK3k
 sOr5i+L2F8ifz1cn5c6b1i49MS4Urt3vhlKyxA4yV2UQq8hLYb53Ezd4/xzL7888yLaUR9FZliu
 /4/MY/i4Kvjn7BQP4IPuLdmsrEVXZ2JaLZblYQLFxtz1JJjnOi92QWFrVRD/JYyVvT37ICDJLj+
 YD5hlyG4LxWNqgWxs4787gYm65zSx1unzMmlCB09XqqCdtAlWkjLw0F6oohYhLM8sp/GqQgoifC
 ULQbh+0MY4CGsTS++J0kNEKVDnytTCb53zbDIn0QRIoTZFA3VnokQ1FBvCbKSJBY8dlNKwBI92z
 JCWezHyp3oKSbHWrNVPQeJJZ7ei9Wgw2sHUcd+sat7UVxjib2rdhgC9tZw//tE0i+c58qccQNDi
 CDQDunrjuCsYPbLCyGztROCDr68MG+qHizRYX2Crg1XEVKIMbZasUvIpelfW6R9W0NUqFSFVAy2
 um39F2GNocdPrFni68jm12tVkBivlo7R6Tt/MY09yUfttwNfateSoRJ065R+3ZF87YpfbUCjWYM
 ggy8FOzdQNi9JOiiamkcqqirp56qgJeAEbjcKTW4xUxUWOpND+2B0SVh5HBK1r/tRwzOiqWiQ5g
 g0PvDXkdRTl29Tg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

The pipe that a task splices through on its own has no files. No other
task can see it so it isn't locked and it has no writers that would have
to be woken up. pipe_lock(), pipe_unlock() and the splice code check
pipe->files for that. Add pipe_is_private() so that the check says what
it is for. Later patches add more of them.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c   |  4 ++--
 fs/pipe.h   | 10 ++++++++++
 fs/splice.c |  6 +++---
 3 files changed, 15 insertions(+), 5 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index 46cc273ff094..b2fee64aecc2 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -94,7 +94,7 @@ static __always_inline void __pipe_lock(struct pipe_inode_info *pipe)
 
 void pipe_lock(struct pipe_inode_info *pipe)
 {
-	if (pipe->files)
+	if (!pipe_is_private(pipe))
 		__pipe_lock(pipe);
 }
 EXPORT_SYMBOL(pipe_lock);
@@ -107,7 +107,7 @@ static __always_inline void __pipe_unlock(struct pipe_inode_info *pipe)
 
 void pipe_unlock(struct pipe_inode_info *pipe)
 {
-	if (pipe->files)
+	if (!pipe_is_private(pipe))
 		__pipe_unlock(pipe);
 }
 EXPORT_SYMBOL(pipe_unlock);
diff --git a/fs/pipe.h b/fs/pipe.h
index dbb4f2b666e6..0ed0ad2e1a17 100644
--- a/fs/pipe.h
+++ b/fs/pipe.h
@@ -4,6 +4,16 @@
 
 #include <linux/pipe_fs_i.h>
 
+/*
+ * The pipe that a task splices through on its own, see splice_private_pipe().
+ * No other task sees it. It has no files and no writers and is never locked,
+ * claimed or waited on.
+ */
+static inline bool pipe_is_private(const struct pipe_inode_info *pipe)
+{
+	return !pipe->files;
+}
+
 void pipe_double_lock(struct pipe_inode_info *, struct pipe_inode_info *);
 void pipe_double_unlock(struct pipe_inode_info *, struct pipe_inode_info *);
 
diff --git a/fs/splice.c b/fs/splice.c
index 4acca4516b95..55e7693c43e3 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -401,7 +401,7 @@ static int splice_from_pipe_feed(struct pipe_inode_info *pipe, struct splice_des
 			pipe_buf_release(pipe, buf);
 			tail++;
 			pipe->tail = tail;
-			if (pipe->files)
+			if (!pipe_is_private(pipe))
 				sd->need_wakeup = true;
 		}
 
@@ -683,7 +683,7 @@ iter_file_splice_write(struct pipe_inode_info *pipe, struct file *out,
 				pipe_buf_release(pipe, buf);
 				tail++;
 				pipe->tail = tail;
-				if (pipe->files)
+				if (!pipe_is_private(pipe))
 					sd.need_wakeup = true;
 			} else {
 				buf->offset += ret;
@@ -807,7 +807,7 @@ ssize_t splice_to_socket(struct pipe_inode_info *pipe, struct file *out,
 
 		if (tail != pipe->tail) {
 			pipe->tail = tail;
-			if (pipe->files)
+			if (!pipe_is_private(pipe))
 				sd.need_wakeup = true;
 		}
 	}

-- 
2.53.0

