Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621863;
	b=gL5uqGUm6YZrHNN+flB1nktenBKciMICzQpirI+YG2T5HXPQ6/MJ7GXKGq+/VhNkGd0i
	 k+Xx3ykis3XZDzWggUPtabNX5oxOg8t670yUpVFHTt+S19rRCcPQETmeXX/CwqlGZ2TmZ
	 GWGlnLsitKPeTP2ktml7NLFWk/i7SoCueEq/DH+uFCS4ebWIWZUdL5eiTM/5ZIhW6jHuQ
	 svMyxd1y5F0Eg1geI9Jkz1U8KKLpqNkci0eSMMH5dlhF+evEtOUJ2kxvuRyPuTY4KtjzO
	 ZlKTjx4/rGKphiMDHwuC8uAYJkyo3+z6AfVf2ZWlDrpJFAETckLlvedECgg/waRZGbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621863;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=joAINf6FtZK0njcJlNd8iX5ac7FxOWtx6+n74xePwJg=;
	b=2NXsupG0xRsiA6An201Ybmlx3VLiMRpmcF+yt9TgGYp0sh7S3pQnDqyzkLp3zye+hAe5
	 x+QvexwWZHEoUnBMsLKVfQ5heosjZFOePeQvSTrjUD640ZwLKwP/SKvBSVkCNdqqZW7l8
	 oP7NiLjddJNBxlzLfY+Hb2jWD+s3wJ+vgZy382v+aH5k57h6h1W7g87GC3ky1IQO1Dz2h
	 RUpiw//Gco26Swqc6QuwUcZO4NW1TYEENq5u8vgX95xHn4eWcTK6qU0PNOrMDjtPxWUKf
	 pb+9BKfa/mPahv7Se7IWThqMT+miMfxCJJ+N4D8c/nl27zwyyic4V3dB8U7TjUvB5YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=buGQNRd8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 407F0606B9EA;
	Fri, 18 Dec 2026 19:24:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=buGQNRd8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A42451F000D9;
	Fri, 18 Dec 2026 19:24:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621862;
	bh=joAINf6FtZK0njcJlNd8iX5ac7FxOWtx6+n74xePwJg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=buGQNRd8Kop6p24QVrk3zy16r8NoHnvVK3nd42GT7Fs62AXe2IHyU4D9vyfme6HWU
	 XY3xMAvJTh1Ttc2lc88PSApxPbSa3llvMD8GhOGy5m5rJ8LxQz2jn9Jyh3Myx8dG3n
	 NPUqK4Xbq1n7NXt3sVihWy4q/DfYNIE6Pzw3oY1EEYa29/y5NVEk+seRrkJLs8ouDB
	 d6WKb3a5ExqwqHFB2XmMfY5pnDJ2O8eDrcAKajITvLFgrvDDEPylELFU6JCTjaNukq
	 8QUha8MRruBWUGPDgMAcN6rQF5SrMp5CQYDDUl3JNKg1lBDnyaoJf0q3z5K2QCRBi0
	 N90fAA0UM19BQ==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:17:03 +0100
Subject: [PATCH RFC 65/83] pipe: bound how many buffers one lock hold walks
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-65-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=7068; i=brauner@kernel.org;
 h=from:subject:message-id; bh=bdKG1mo1WANO/qHySFi3H2fGTDB8pJYkEjv6aH28EQQ=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYcH/tQBqYX3YEaWr8p5His+Djv41T/ptJRDV
 br0NCETMESJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWHBwAKCRCOsFbVPuyx
 LSTfEADFuWYpdwysfT5i7Byme8T6Q4dq8ewzw6SYEZ8z6Dz+e2JzNsQZwG7dU6UcVzi4Pu4OjTL
 P2cRiYtzUDKta7dwCfSley/Q7YLS7rcEZzSteKoa3B4uuQzlQJO3cdSqPp+jwjExXyR8KG815BB
 INIf+FaClnIjJssDOAXRWigGBTTmJWxSrHOTANPxjHMDrp7rnu5vEWhcRkFLXyBcssGm2Kk3Fiq
 cnYCfB6rPyT0Yo+4+XqfIn8co7E5ESdASzfBspxE+0NGMPrBOgrcnnztt7yq5heq8WfsIfEURGX
 /02+uqaoeepRUDYV3Or9JzSZLqD7wKtKCudmxtoVl6Vv88bmIo7U/3YKvF6tf4WaJ9caJ5Jzgi2
 K+sheCcSFySpHbgIGUpcQcHN5L5e+67eFwGllN4rcvjuspVTtnqKZFET1xK1e4t6gaYJMtIr6fX
 yFmPZ355W5SVF9jMRFNbbooU4nA7+rYk32GMsJKLjv8B5rFpvPAiTtED60i3dOFKbuTqRv58BEy
 AhPuqEEncUoegRvB04B9K1HMscTTMyGEoylib29PydgZsJRP7PnGyjakykdQVT7eu28Sy/qWTeM
 PUaW9h5F8GT9xV5eWVu0eGGrTP8Rw9npi9DOltVnUHMelDq8dcoQJSCt5KX9KzHJFsmw3MQxtdY
 pw2nGOL66AjS2jg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

One lock hold copies up to PIPE_HOLD_BYTES now. But it can still walk as
many buffers as the ring has and root can have a ring with 65536 of them
on x86-64. A splice() out of a pipe releases one buffer after the other.
tee() and splice() between two pipes link or move them with both pipes
locked.

So we bound that as well. One lock hold walks up to PIPE_HOLD_BUFS
buffers. This is what the biggest pipe of an unprivileged user has so
nothing changes up to that size. A reservation and a splice() to a file
are bounded by that already. tee() and splice() between two pipes return
after PIPE_HOLD_BUFS pages.

Releasing a buffer takes longer than looking at one as it usually frees
a page. So a splice() out of a pipe drops the pipe lock after
PIPE_HOLD_RELEASE buffers:

- A splice() that hands one buffer after the other to an actor looks at
  the pipe again like after a wait. It still ends at the head that it
  saw when it started to take.
- A splice() to a file takes what it has written out of the pipe
  PIPE_HOLD_RELEASE buffers at a time. Its claim keeps the rest of the
  batch away from all other tasks in the meantime. The claim still
  counts the buffers that were taken out until it ends so F_SETPIPE_SZ
  doesn't count more buffers as claimed than there are in the pipe.

We tell the writers about the space every time.

The loop that takes written buffers out of the pipe is marked
__always_inline. A sendfile() from file to file takes 1-2% longer
without it.

A splice() into /dev/fuse still walks all of a reply. The next patch
takes care of that.

Note that this is a user-visible change for a pipe with more than
PIPE_HOLD_BUFS slots. tee() and splice() between two pipes return a
short count where they took everything before.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c   |  5 +++++
 fs/pipe.h   |  6 ++++--
 fs/splice.c | 61 ++++++++++++++++++++++++++++++++++++++++++++++++++++++-------
 3 files changed, 63 insertions(+), 9 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index 8b12f7cf8489..f481670e2edc 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -2564,6 +2564,11 @@ static int pipe_shrink_wait(struct pipe_inode_info *pipe, unsigned int arg,
 		 * A tail that is handed off to a waiter has no claimed buffers.
 		 */
 		claimed = pipe->claimed == PIPE_CLAIM_HANDOFF ? 0 : pipe->claimed;
+		/*
+		 * A claim still counts the buffers that its consumer has taken
+		 * out in the meantime.
+		 */
+		claimed = min(claimed, usage);
 		/*
 		 * There is nothing to wait for if the ring is big enough as it
 		 * is or still too small without the claimed buffers.
diff --git a/fs/pipe.h b/fs/pipe.h
index 5022207025e1..d06313f9399f 100644
--- a/fs/pipe.h
+++ b/fs/pipe.h
@@ -109,8 +109,10 @@ void pipe_wake_writers(struct pipe_inode_info *pipe);
 
 /* The maximum that is copied under one lock hold, on every page size. */
 #define PIPE_HOLD_BYTES	SZ_64K
-
-/* The maximum number of slots that a reservation takes. */
+/*
+ * The maximum number of buffers that one lock hold walks and that it releases.
+ */
 #define PIPE_HOLD_BUFS		256
+#define PIPE_HOLD_RELEASE	32
 
 #endif /* _FS_PIPE_H */
diff --git a/fs/splice.c b/fs/splice.c
index 6bba25a0968d..279534f9e4d1 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -379,12 +379,16 @@ static noinline int splice_confirm_tail(struct pipe_inode_info *pipe,
 
 /*
  * Take @bytes out of the claimed buffers at the tail of @pipe, which is locked.
- * The last one keeps what @bytes doesn't take of it. Returns whether the
- * writers have to be told about the space that this made.
+ * The last one keeps what @bytes doesn't take of it. Releasing a buffer takes
+ * longer than looking at one. So we drop the pipe lock after every
+ * PIPE_HOLD_RELEASE buffers and tell the writers about the space. The claim
+ * keeps the rest in the meantime. Returns whether the writers still have to be
+ * told about space that was made since then.
  */
-static bool __pipe_consume_claimed(struct pipe_inode_info *pipe, size_t bytes)
+static __always_inline bool
+__pipe_consume_claimed(struct pipe_inode_info *pipe, size_t bytes)
 {
-	unsigned int tail = pipe->tail;
+	unsigned int tail = pipe->tail, released = 0;
 	bool made_space = false;
 
 	while (bytes) {
@@ -400,12 +404,36 @@ static bool __pipe_consume_claimed(struct pipe_inode_info *pipe, size_t bytes)
 		pipe_buf_release(pipe, buf);
 		pipe->tail = ++tail;
 		/* The private pipe of a task isn't locked and has no writers. */
-		if (!pipe_is_private(pipe))
-			made_space = true;
+		if (pipe_is_private(pipe))
+			continue;
+		made_space = true;
+		if (++released == PIPE_HOLD_RELEASE && bytes) {
+			pipe_unlock(pipe);
+			wakeup_pipe_writers(pipe);
+			pipe_lock(pipe);
+			released = 0;
+			made_space = false;
+		}
 	}
 	return made_space;
 }
 
+/*
+ * Returns the end of what one lock hold feeds. That's PIPE_HOLD_RELEASE buffers
+ * from @tail, up to where the splice ends. The private pipe of a task isn't
+ * locked and is fed in one go.
+ */
+static inline unsigned int splice_feed_end(const struct pipe_inode_info *pipe,
+					   const struct splice_desc *sd,
+					   unsigned int tail)
+{
+	unsigned int nr = pipe_occupancy(sd->end, tail);
+
+	if (!pipe_is_private(pipe))
+		nr = min(nr, PIPE_HOLD_RELEASE);
+	return tail + nr;
+}
+
 /**
  * splice_from_pipe_feed - feed available data from a pipe to a file
  * @pipe:	pipe to splice from
@@ -429,8 +457,8 @@ static bool __pipe_consume_claimed(struct pipe_inode_info *pipe, size_t bytes)
 static int splice_from_pipe_feed(struct pipe_inode_info *pipe, struct splice_desc *sd,
 			  splice_actor *actor)
 {
-	unsigned int head = sd->end;
 	unsigned int tail = pipe->tail;
+	unsigned int head = splice_feed_end(pipe, sd, tail);
 	int ret;
 
 	while (!pipe_empty(head, tail)) {
@@ -475,6 +503,15 @@ static int splice_from_pipe_feed(struct pipe_inode_info *pipe, struct splice_des
 			return 0;
 	}
 
+	/*
+	 * The splice takes more than one lock hold feeds. Let other tasks at
+	 * the pipe before splice_from_pipe_next() looks at it again.
+	 */
+	if (unlikely(!pipe_empty(sd->end, head))) {
+		splice_unlock(pipe, sd);
+		pipe_lock(pipe);
+	}
+
 	return 1;
 }
 
@@ -2139,6 +2176,11 @@ static int splice_pipe_to_pipe(struct pipe_inode_info *ipipe,
 	int ret = 0;
 	bool input_wakeup = false;
 
+	/*
+	 * Both pipes stay locked for all of it so we only move this much per
+	 * call.
+	 */
+	len = min_t(size_t, len, PIPE_HOLD_BUFS * PAGE_SIZE);
 
 retry:
 	ret = splice_lock_pipes(ipipe, opipe, flags);
@@ -2252,6 +2294,11 @@ static ssize_t link_pipe(struct pipe_inode_info *ipipe,
 	unsigned int i_tail, o_tail;
 	ssize_t ret = 0;
 
+	/*
+	 * Both pipes stay locked for all of it so we only move this much per
+	 * call.
+	 */
+	len = min_t(size_t, len, PIPE_HOLD_BUFS * PAGE_SIZE);
 retry:
 	ret = splice_lock_pipes(ipipe, opipe, flags);
 	if (ret)

-- 
2.53.0

