Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621677;
	b=azWBQJ4uOiMIc+F2ppV3IYKN/DvdL1chfl+3TEleIsLH/kuTACgCwRysMvYmEs2YqxPZ
	 X6ShaUiLIKohY9bINAZ7g4KB8E9AL6pQEbWtS4NuEFDYJ5UFr5yYZm7PKfk7aeDWGdleZ
	 2HP1AqaKsCAFE37NqRGHXoRL3e5Py1BkZ5Ncr4GX8f5ygfynhKFQADEz1wkhXJtGTQzAR
	 Pd8ORJH11pxB4b/T/G3ynFBw9pYKJLCjba42MD/VF+ZLjTHInNPXPxPL6BkodU46TaEi1
	 Qg8ty5yRDg0YkOFfR3dX/8LIbhoDCwApz4trywKBJVX8UfJaLZ1q+94hDyjtwzY0fDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621677;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=TyobQ85uwbtu6GstPTqFti/8ZulGy0DG0KCHwIMWeIM=;
	b=kHzviL82G/c4SGMTFK/VqMAGND0CqIp01AOzFTwM9Cu0c4Ly2xCO1JCSFI4mMKRaNMQJ
	 65dePUwUj098DWskIpnKN8zRrrRUp9IOWd/kXp+2IIppaxCSa0gdZcKcEO3CooDS2tDqy
	 4zIq6swKfJAuBL9dJjI7mX+Ttf6jAYikgto55ykBo6+mYKaytAI5iXAwZxhpVyHSFwmcU
	 bft/+IQh0FpO8UD5vIsnhJQBBWp1Fav+Dr90jj4a+d7YHKZTj7rteKaZWbQ+/kLNk+gNa
	 cx/vAzmXqa6HKQ1pYO/qxEIVH3SpApfkJ2rIYP634p9uWGTaDV0iCzb+pfQo08JNkMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kl+1ZnoZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F877606A339;
	Fri, 18 Dec 2026 19:21:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kl+1ZnoZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8774C1F000D9;
	Fri, 18 Dec 2026 19:21:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621676;
	bh=TyobQ85uwbtu6GstPTqFti/8ZulGy0DG0KCHwIMWeIM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=kl+1ZnoZE3ovESpW9UtfXJIAxO5Ib+1hRN1UTSZPo0iknrR2dtbV4oChbsoblquUI
	 cKCNXgk6Zw9Kbh5BzYCk3ErGN+93Or6xyqk7iXSof1EAvY+ITbIwk9EOBkIh1BEk9q
	 29pA+i/fLkh25bmiK04lPWfoixltYecp9YZrZIWRodhgcp3nuAia/10fsZUoRFCpxr
	 jQlUk5FQMin8icX9AMaDlHZ+ChJbS4+ro9Qtq0ZT8273dhHB8pXiUH4vBjem/VmnVW
	 zV+5XYoAN5CXDRNwx8CNECyltU40j1TjDtVaYRu3cpQoP3lNBEY3XyCVkWPuCkCQxS
	 menPYOZd9jnVg==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:24 +0100
Subject: [PATCH RFC 26/83] pipe: don't charge the private pipe of a task to
 its user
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-26-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5483; i=brauner@kernel.org;
 h=from:subject:message-id; bh=ge8LT+dAHMMbVbcGA/kd+dEj42JoQO7JJpr0ZfpVpjQ=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYbIU8X68pamHXO4S3kGU91HbtABri8cJn7B4
 UMvbRMXJYCJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGyAAKCRCOsFbVPuyx
 Le9xEADmjEsRBjueWmBsvzsvP983LJUtX4MeuzI5I8HmLMCgf87PcaO7sgrwIRQVH1c7V0p/+Ce
 Sn+00jV+lh2LV3y8Q4Jn99TzU82Nj7+ZFjTdpbo/1AQOydQLjy6NnFejfDXn6elN+nLGX0VoUkx
 bfXeRmCotM8g1MXaKDfYqiqK9nyLhr+Ft+IjjoowiNjJSiZ4j75bklkInF5b7S4k1//amyRC46o
 w+5W52hzHCx2szm08UDOTJTmrtqcJKvPqWFdBazZRefKZ2pXYJDTUll2p9glQLrQZR6Th1l4w0y
 zsuUphifUZcgPaEDCTeFokQn1/Gpk1LL19okVtZM4xGvg5uFieuNZHganpH0ktNXMlnW5J1AbEQ
 mhTbXKur2uVJnsQzmg4m802+pUSKC3RA/MdU1q39+eu4PKk2cY4H08fFttpUJpzKC8J7mkqT9p/
 4a4IQC3/6j+b1nj3f7zVFjki1GHf67cIH20LY7dO5ZL9WpzaKIzM28WLa+qi1sUJ0Lh3IX36sGO
 GaFBvy3qri2jU6gpoI1l2MLHoPB7Pd4a/U8RUxt+DqSpgfGAWhVoAEZbU30LfBl1ozaWIvGJEcy
 YJo3R1NmINHZrmPCKZZnf5s/gVWRdRp57WkERj49GwQCmXx5gTxhGRzGBmsP879g1vf6CtTNkUO
 ujHi6u762N9JcAQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

sendfile() between two files and everything else that ends up in
splice_direct_to_actor() goes through a pipe that the task keeps for
that purpose. It is allocated with alloc_pipe_info() on first use and
freed when the task exits.

alloc_pipe_info() charges the 16 buffers of that pipe to the user and
applies the limits on the pipes of a user to it. This has two effects
since commit 759c01142a5d ("pipe: limit the per-user amount of pages
allocated in pipes"). A sendfile() between two files fails with -ENOMEM
for a user that is at fs.pipe-user-pages-hard if the task hasn't done
one before. And each task that has done one keeps 16 of the pages that
the user may have until it exits so new pipes shrink earlier than they
should.

The limits are there to bound the memory that a user can pin by filling
pipes. The private pipe is empty whenever the task isn't in the middle
of a transfer and no other task can access it. So it doesn't pin
anything and we don't need to charge it. Add alloc_private_pipe_info()
which doesn't charge the user and doesn't apply the limits and use it
for the private pipe.

Note that this is a user-visible change. sendfile() between two files
works for a user at the hard limit now.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c   | 45 +++++++++++++++++++++++++++++++++------------
 fs/pipe.h   |  1 +
 fs/splice.c |  2 +-
 3 files changed, 35 insertions(+), 13 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index 27dc8ec0bc6c..f6b5a4f820e3 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -869,11 +869,10 @@ bool pipe_is_unprivileged_user(void)
 	return !capable(CAP_SYS_RESOURCE) && !capable(CAP_SYS_ADMIN);
 }
 
-struct pipe_inode_info *alloc_pipe_info(void)
+static struct pipe_inode_info *__alloc_pipe_info(struct user_struct *user)
 {
 	struct pipe_inode_info *pipe;
 	unsigned long pipe_bufs = PIPE_DEF_BUFFERS;
-	struct user_struct *user = get_current_user();
 	unsigned long user_bufs;
 	unsigned int max_size = READ_ONCE(pipe_max_size);
 
@@ -884,15 +883,20 @@ struct pipe_inode_info *alloc_pipe_info(void)
 	if (pipe_bufs * PAGE_SIZE > max_size && !capable(CAP_SYS_RESOURCE))
 		pipe_bufs = max_size >> PAGE_SHIFT;
 
-	user_bufs = account_pipe_buffers(user, 0, pipe_bufs);
+	if (user) {
+		user_bufs = account_pipe_buffers(user, 0, pipe_bufs);
 
-	if (too_many_pipe_buffers_soft(user_bufs) && pipe_is_unprivileged_user()) {
-		user_bufs = account_pipe_buffers(user, pipe_bufs, PIPE_MIN_DEF_BUFFERS);
-		pipe_bufs = PIPE_MIN_DEF_BUFFERS;
-	}
+		if (too_many_pipe_buffers_soft(user_bufs) &&
+		    pipe_is_unprivileged_user()) {
+			user_bufs = account_pipe_buffers(user, pipe_bufs,
+							 PIPE_MIN_DEF_BUFFERS);
+			pipe_bufs = PIPE_MIN_DEF_BUFFERS;
+		}
 
-	if (too_many_pipe_buffers_hard(user_bufs) && pipe_is_unprivileged_user())
-		goto out_revert_acct;
+		if (too_many_pipe_buffers_hard(user_bufs) &&
+		    pipe_is_unprivileged_user())
+			goto out_revert_acct;
+	}
 
 	pipe->bufs = kzalloc_objs(struct pipe_buffer, pipe_bufs,
 				  GFP_KERNEL_ACCOUNT);
@@ -903,7 +907,7 @@ struct pipe_inode_info *alloc_pipe_info(void)
 		pipe->r_counter = pipe->w_counter = 1;
 		pipe->max_usage = pipe_bufs;
 		pipe->ring_size = pipe_bufs;
-		pipe->nr_accounted = pipe_bufs;
+		pipe->nr_accounted = user ? pipe_bufs : 0;
 		pipe->user = user;
 		mutex_init(&pipe->mutex);
 		lock_set_cmp_fn(&pipe->mutex, pipe_lock_cmp_fn, NULL);
@@ -911,13 +915,28 @@ struct pipe_inode_info *alloc_pipe_info(void)
 	}
 
 out_revert_acct:
-	(void) account_pipe_buffers(user, pipe_bufs, 0);
+	if (user)
+		(void) account_pipe_buffers(user, pipe_bufs, 0);
 	kfree(pipe);
 out_free_uid:
 	free_uid(user);
 	return NULL;
 }
 
+struct pipe_inode_info *alloc_pipe_info(void)
+{
+	return __alloc_pipe_info(get_current_user());
+}
+
+/*
+ * For the pipe that a task splices through on its own. It is empty between
+ * calls so it isn't charged to the user and the user's limits don't apply.
+ */
+struct pipe_inode_info *alloc_private_pipe_info(void)
+{
+	return __alloc_pipe_info(NULL);
+}
+
 void free_pipe_info(struct pipe_inode_info *pipe)
 {
 	unsigned int i;
@@ -927,7 +946,9 @@ void free_pipe_info(struct pipe_inode_info *pipe)
 		watch_queue_clear(pipe->watch_queue);
 #endif
 
-	(void) account_pipe_buffers(pipe->user, pipe->nr_accounted, 0);
+	/* The private pipe of a task was never charged to anyone. */
+	if (pipe->user)
+		(void) account_pipe_buffers(pipe->user, pipe->nr_accounted, 0);
 	free_uid(pipe->user);
 	for (i = 0; i < pipe->ring_size; i++) {
 		struct pipe_buffer *buf = pipe->bufs + i;
diff --git a/fs/pipe.h b/fs/pipe.h
index 0ed0ad2e1a17..8d400f1d876d 100644
--- a/fs/pipe.h
+++ b/fs/pipe.h
@@ -14,6 +14,7 @@ static inline bool pipe_is_private(const struct pipe_inode_info *pipe)
 	return !pipe->files;
 }
 
+struct pipe_inode_info *alloc_private_pipe_info(void);
 void pipe_double_lock(struct pipe_inode_info *, struct pipe_inode_info *);
 void pipe_double_unlock(struct pipe_inode_info *, struct pipe_inode_info *);
 
diff --git a/fs/splice.c b/fs/splice.c
index 52ca3595aaf9..47e79831d68b 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -920,7 +920,7 @@ static struct pipe_inode_info *splice_private_pipe(void)
 	if (likely(pipe))
 		return pipe;
 
-	pipe = alloc_pipe_info();
+	pipe = alloc_private_pipe_info();
 	if (!pipe)
 		return NULL;
 

-- 
2.53.0

