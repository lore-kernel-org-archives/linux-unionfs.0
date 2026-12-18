Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621872;
	b=pqYQ+noqzQkhVJOSkAUJIJrPAhluH24zmnHKDJeoYoq+WM3XAYFGg8xdi+rgRyt6cBCb
	 u242WLrf+CxjJylYL64HCZphGNbvggX94rcEXTasUlBFaStuWRiB4bqn7kxPdwOWIp/d6
	 2ucUIZ07MXU+XG/AR94SUF84OhY4auZnKsQIKuDWsMRgx7IqXkOq4pKC56A1fTUAye31c
	 CuFXGzTJzIeQTfXntd49FfYxMqmIpPE++e4hUcrOd9WuAIID3HmG7gCH1Wo9DY8MviW5l
	 p87lFIukS60QNK7Ugb1NlTz4qeypEtlLgIQYeOOlUCIebtj2/dT/MedHJWN11rHc6lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621872;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ny2PdpPAMXoZ232GXI2ppSYU3xQRD6ONE9imRhj+dvg=;
	b=KVY0eKmiXyZ/7mXyhA17rknInL7bnH+I/Za4XkNcrOSPEuD9DfGeNI5Lc0rwRJgZ6f7U
	 IWHEf5tH1Pyq+cVwtNzVTDZtfiYd5uw/f6qmBVq4PYl7n6HbAc/KDdxIkazwEWxI9QruM
	 nz2rihwfdNnDaXg9PVWe89ZD7Bo/v84wnSdx5sBdkEnG2Oxp/ytFS6MOITzr+5bSOx8aN
	 kbWSOQMfkUE2ISCr44waazzLBRTgyhWfB/ufQQbY6A8CbJRfYmfEETsTmP1jZ/VY0zIt9
	 XZPUjFJ0MrstfceFBW/ZrpLyYE/csS4ITVgMXprQtaLjafQZF/mziN2RxKyF2+nimMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hhAkQY31;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C22BD606BF5F;
	Fri, 18 Dec 2026 19:24:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hhAkQY31
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F91A1F000D9;
	Fri, 18 Dec 2026 19:24:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621872;
	bh=ny2PdpPAMXoZ232GXI2ppSYU3xQRD6ONE9imRhj+dvg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=hhAkQY310LajEEe65SkfRiA2HXJlkW8vGumd0FXi6aZL8ZZgNf32LJQfaBf6wcQwg
	 nrn/p9uTvi5n48innhE6rsqyMN+GXGFabPeB+Wpde/zpltD13RRieUxOMfwOTxaZcH
	 oBlnMrpGWkvHUXQ44SpUDsbap4OMwE396qXATWoKMzVVs3aO4iojT971Iy55GtCmoO
	 1k0OQBplmGBdi5NNTH+zJaWk53IOkRa2vCj+Jdf75F/RMaBWg1o1VaHr5Gc0JKOQug
	 7yfixivxxAizlsu7t4vtUCtOjQB7djn57o4H+5FtNDeFVDasMYTd4uSaim9J7QLdYM
	 8VpEEVYuq6ZLw==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:17:05 +0100
Subject: [PATCH RFC 67/83] pipe: turn the pipe lock into a spinlock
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-67-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5274; i=brauner@kernel.org;
 h=from:subject:message-id; bh=JnpOfRFR5g9Vwqhvx0FIeHtoC3okiFUbjZpjkBl/9bo=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYcKrkNDg3XFj1Vt0Mj133BIldrnFNzAmyCKU
 hDu6kvm1CKJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWHCgAKCRCOsFbVPuyx
 LXSdEACsRpMAlymDv1NFfZPw9YYOsVAV1vMyKRyJN4N18YaWBAR7dOjA7rX+JnfKeSKBGhpSh3+
 5qa10dIGGPi+1Xfy4pWzwqhmT768HkRZICIMIW8OHIRcDIf3d2PhA4bSnFHXI6uEZ9ljdyGoFF7
 YYlSiwHIgpaYVkzVgj6dAYY09Tiar/E/Ye59KAuZh7b4+pTgDSxdyZcnfb3JXoot7nQMGAKZF8e
 RohXCim2paomYPxLFT9cnrjLW25xSPFoleh1T67wht2yEE1/JeCO/CmgFYD7sPTlswISpL4Mu1j
 BQK45658nTeKHlUXQZ1tGpja37Ok9XJNZu4nlGL9SEDNSWn+U6yvTKUPHRgTEluICZpACOIpzw/
 HkAtq2jGTpqVMOZScUe9M5JYCH10qHUPVQoFqCkqLB6TMWiQyIxu4uSybbDbUHw9mANsshDPCFe
 hz9EVWB79+atUuX23kNoTvA3PqBtaKOgyJmETXv1Cyf2kXZSO0FsYNLUfYV0QckCsVPx2AQo7eK
 gI/w6nMaCUKK1zVN6KtVKOZZ/iB1GA28xSqkELxw3/4juPvjmmUQghrnjo9qngdSaJaI8PuS15S
 04AudhxsFOjM/F5ArDUlU6GivG9eSxq0KKwwnzQ/CrqIW0i7CkoXwb9J2GrSaTd8wuB/AFHA0y+
 36VWnOspYO7W4Rg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Nothing sleeps with the pipe locked anymore. Page faults, waiting in
pipe_buf_confirm() and allocations that may enter reclaim all happen
without the pipe lock now and ->release() can't sleep. A write() still
allocates pages with the pipe locked if the pool runs out but that
doesn't sleep. And what one lock hold copies and walks is bounded. So
turn pipe->mutex into the spinlock pipe->lock.

The notifications of a watch queue are still posted with only
pipe->rd_wait.lock held. The next patch moves them under the pipe lock.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c                 | 22 +++++++++++-----------
 include/linux/pipe_fs_i.h |  4 ++--
 kernel/watch_queue.c      |  2 +-
 3 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index f481670e2edc..d569ee250813 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -95,7 +95,7 @@ static int pipe_lock_cmp_fn(const struct lockdep_map *a,
 /* pipe_lock() for a pipe that has files. */
 static __always_inline void __pipe_lock(struct pipe_inode_info *pipe)
 {
-	mutex_lock(&pipe->mutex);
+	spin_lock(&pipe->lock);
 }
 
 void pipe_lock(struct pipe_inode_info *pipe)
@@ -141,7 +141,7 @@ static noinline void __pipe_unlock_wake(struct pipe_inode_info *pipe)
 				wake &= ~PIPE_WAKE_SIGIO;
 		}
 	}
-	mutex_unlock(&pipe->mutex);
+	spin_unlock(&pipe->lock);
 
 	if (wake & PIPE_WAKE_READERS)
 		wake_up_all(&pipe->rd_wait);
@@ -165,7 +165,7 @@ static __always_inline void __pipe_unlock(struct pipe_inode_info *pipe)
 	if (unlikely(pipe->wake_pending))
 		__pipe_unlock_wake(pipe);
 	else
-		mutex_unlock(&pipe->mutex);
+		spin_unlock(&pipe->lock);
 }
 
 void pipe_unlock(struct pipe_inode_info *pipe)
@@ -216,7 +216,7 @@ static bool anon_pipe_prealloc_push(struct anon_pipe_prealloc *prealloc,
 }
 
 /*
- * Top up the pipe's own pool, then take pipe->mutex and return with it held.
+ * Top up the pipe's own pool, then take the pipe lock and return with it held.
  * With the pipe locked a write takes its pages from the pool first so this is
  * where we allocate them, before the lock is taken. What the pool is missing
  * then is allocated with the pipe locked, without sleeping.
@@ -258,8 +258,8 @@ static void anon_pipe_prefill_and_lock(struct pipe_inode_info *pipe, size_t len)
 }
 
 /*
- * Called with pipe->mutex held. Trim the pool down to PIPE_PREALLOC_KEEP under
- * the lock, drop it, then free the excess outside the critical section.
+ * Called with the pipe lock held. Trim the pool down to PIPE_PREALLOC_KEEP
+ * under the lock, drop it, then free the excess outside the critical section.
  *
  * We don't trim the pool while a task sleeps for space. A writer that sleeps
  * for space is woken up next and takes the pages that a read has put into the
@@ -842,8 +842,8 @@ static inline unsigned int pipe_update_tail(struct pipe_inode_info *pipe,
 
 	/*
 	 * If the pipe has a watch_queue, we need additional protection
-	 * by the spinlock because notifications get posted with only
-	 * this spinlock, no mutex
+	 * by pipe->rd_wait.lock because notifications get posted with only
+	 * that lock, not the pipe lock
 	 */
 	if (pipe_has_watch_queue(pipe)) {
 		spin_lock_irq(&pipe->rd_wait.lock);
@@ -858,7 +858,7 @@ static inline unsigned int pipe_update_tail(struct pipe_inode_info *pipe,
 
 	/*
 	 * Without a watch_queue, we can simply increment the tail
-	 * without the spinlock - the mutex is enough.
+	 * without it - the pipe lock is enough.
 	 */
 	pipe->tail = ++tail;
 	return tail;
@@ -1886,8 +1886,8 @@ static struct pipe_inode_info *__alloc_pipe_info(struct user_struct *user)
 		pipe->ring_size = pipe_bufs;
 		pipe->nr_accounted = user ? pipe_bufs : 0;
 		pipe->user = user;
-		mutex_init(&pipe->mutex);
-		lock_set_cmp_fn(&pipe->mutex, pipe_lock_cmp_fn, NULL);
+		spin_lock_init(&pipe->lock);
+		lock_set_cmp_fn(&pipe->lock, pipe_lock_cmp_fn, NULL);
 		return pipe;
 	}
 
diff --git a/include/linux/pipe_fs_i.h b/include/linux/pipe_fs_i.h
index 90cc8481a335..95c04ec2a508 100644
--- a/include/linux/pipe_fs_i.h
+++ b/include/linux/pipe_fs_i.h
@@ -96,7 +96,7 @@ enum pipe_flags {
 
 /**
  *	struct pipe_inode_info - a linux kernel pipe
- *	@mutex: mutex protecting the whole thing
+ *	@lock: spinlock protecting the whole thing
  *	@rd_wait: reader wait point in case of empty pipe
  *	@wr_wait: writer wait point in case of full pipe
  *	@pipe_index: the pipe indeces
@@ -123,7 +123,7 @@ enum pipe_flags {
  *	@watch_queue: If this pipe is a watch_queue, this is the stuff for that
  **/
 struct pipe_inode_info {
-	struct mutex mutex;
+	spinlock_t lock;
 	wait_queue_head_t rd_wait, wr_wait;
 
 	union pipe_index;
diff --git a/kernel/watch_queue.c b/kernel/watch_queue.c
index 9ed5e47c5fb6..7629a65e0514 100644
--- a/kernel/watch_queue.c
+++ b/kernel/watch_queue.c
@@ -400,7 +400,7 @@ long watch_queue_set_filter(struct pipe_inode_info *pipe,
 set:
 	pipe_lock(pipe);
 	wfilter = rcu_replace_pointer(wqueue->filter, wfilter,
-				      lockdep_is_held(&pipe->mutex));
+				      lockdep_is_held(&pipe->lock));
 	pipe_unlock(pipe);
 	if (wfilter)
 		kfree_rcu(wfilter, rcu);

-- 
2.53.0

