Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621801;
	b=mFP47wudq10tqUA2ZtkvYy0TqwmdzEEsZh8JXPtktht7zBnNVq89n1uX9ssXpZfvK4zo
	 8xl6yMOZEny08RlBZN1eO4KPu4fHN2Un9s8cK6H+liLTJrSlDwrJaMM6Ii60sHdVs/yht
	 GsR9M5+s+1hmskCYifYvYBtenIXC2w5CLJr+AqLS3jOX+tATwWIg972YHWk3hmQ2sgsDb
	 hW9h7Y0ezMIJA2G5wm3ew6fi2H5/DkBM5bukyi9AyLpRuJ6q78g9bmijPpmrU1nY/VW05
	 RIs5RVpYiS/Own3Edru7LXET+RmFL/D+Lu/MjrzKE+wNb/qvLfmC0EANiOXWZzDX8lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621801;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=L++mPzAKvuIaDqsAwwHVc78Sk0IpBQfK6n8B8gzf3k0=;
	b=pdL6ienYqoykv0o/x1XjEeyiVr3NhL1uwxF1d2uJEKScKKWuzZ+73Ix7TSV3LWeacrqo
	 mVvXwPq8bvmLewFtAcUaaJ60uvPPZwq/HTh5Gcka2Zmy7SNgnZ/X5UsrU1Ln208jf7IMe
	 0LAz/HYEYOgbKRA4UxxX8PMbIRzXRHNDka1Tdwv6WlgRZR/IHNcT2aEVxkXnVGfb8znns
	 vMxqkb12jqauYRdu7qCmrG2Ny3iS4ezz13HEsJ7jGs6v0MMkuGjdsqDxEScGN1HIqu0z5
	 dgjhayMGwtM6ffnhVh+jZ4iDQRw8f0OuXarCazjIbooB+Iryr48XnG5YlxTH+bNz1cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MheLLSoJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 585DC606A6B2;
	Fri, 18 Dec 2026 19:23:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MheLLSoJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 056FA1F000DA;
	Fri, 18 Dec 2026 19:23:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621801;
	bh=L++mPzAKvuIaDqsAwwHVc78Sk0IpBQfK6n8B8gzf3k0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=MheLLSoJx4LGBdzT+Frn1yDYHQm7d9egdhVrjmribbBEexmkztDhjVzz0k15CRIw7
	 GTjbfs0jGeBPy31bY5lupnBRx6m4ESLK4AdJunbVyPYqrQAtj7uQRX0smYUkgt5BtG
	 V9JFqnNZcrxor3qtwmULWV6MYzcNAMMUKLGrg7e1VtJ2+9LbDekG553eDmLYEkkgaG
	 K1nFL/AKz0irgdM+8sNMQ62icf3ps2IpVHJlctxT3w4oI307YhoP8nzUwni+8kO6Lt
	 +ZdJSo/lZ6Mw/zzYSjxb7n7Vur9QWkPhdOUwPxwkLABpKEMwhIZi0wSMddVq1/oquF
	 YbmCWmoQzRUew==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:50 +0100
Subject: [PATCH RFC 52/83] pipe: don't sleep for pages with the pipe locked
 when writing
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-52-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5719; i=brauner@kernel.org;
 h=from:subject:message-id; bh=PzRor3DeetR7NY7fqUHz7gn1pHsHWFbNFh0N6wJttvg=;
 b=kA0DAAoBjrBW1T7ssS0ByyZiAGslhvKhLcQQGJ0xrd9W4pIqnym96KVteyFaD7pctz5n0RiLm
 okCMwQAAQoAHRYhBO27a3LjkS29V1IRMI6wVtU+7LEtBQJrJYbyAAoJEI6wVtU+7LEtm+oP/3F5
 U3+cxhYkOD1VoiIzHyLjCQMwWkvd6SmHRLw1sMbOdyEuqB4dCKxHJSlG7CzdyeDGmN2Vx3fLBs8
 oVIu9mPe3FxJLm5MqyAgVA14aiuj1aXHISkLdMkaqsyAxu3NNNBCECul8hBvlZ220HmeLthHCBH
 EQrIeMOzue1quOyYo3ZWTfWSgY8uPA1P6HZZ/44TgtG3u+Cdh9F787xmXeYG12cuwS9YZq+Ag/i
 bwb9w8fScCcA7HXS89zXfR71zsRk1qNtbLdWNYTg3kG6SUBu1u2UexeEBLuh0iF8MZeOv0gGFxp
 5leGCRF3ihG8ZG/leOGrB0NiO1lP2M3far9n4HN/tQP22xYSUA9zvcUWQr9s3GIyJrBasUaUgAi
 tg9n260qjX4W4PHQgSuZE5dmowhGVUdBsg2r/QrvJyRQUt+y7YnTPmmD4mj+txlteyzlulDYyFy
 0uTlpq+VLbN8a3jL76jB1BAWuJB33NgZtcXIcGC2hQ57l6k/D0A+TfztrFPoAP3apC/ykLMmWmq
 IcF1QGS/CSQBD13mvV7WgrRqjxd1hH7EJGBxsP1N/G1KDE037HULyKo/hCmSi1a8bV0xxLS15+F
 1tVqZZbsSbtA0PsLwfug3v1HpbxpmsL3G3RXaumwCwMaCgFmGQHTW6YAYXdo1CMeter889Zk+zK
 PNwup
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

A write() fills the pool of the pipe before it takes the pipe lock but
the pool only holds eight pages. Every page after them is allocated with
the pipe locked and that allocation can enter reclaim or be throttled
for seconds in a memory cgroup that is over memory.high. All other tasks
that want the pipe wait for that too. A FIONREAD waits behind such a
write():

  __mem_cgroup_handle_over_high+0x57a/0x7c0
  try_charge_memcg+0xb87/0x1100
  __memcg_kmem_charge_page+0x1dd/0x610
  __alloc_frozen_pages_noprof+0x6af/0x30b0
  alloc_pages_noprof+0x12/0x90
  anon_pipe_write+0xb1d/0x1f50
  vfs_write+0xa68/0xf90

So don't let these allocations sleep. With the pipe locked we still take
the pages of the pool first but allocate the rest without direct
reclaim. A memory cgroup that is over memory.high then throttles the
task when it returns to userspace. If such an allocation fails the write
goes on as if its memory needed a page fault. It can sleep for the pages
there. This is what xas_alloc() does with the xa_lock held and
xas_nomem() once it is dropped. As long as memory isn't tight nothing
changes for a write.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c | 51 +++++++++++++++++++++++++--------------------------
 1 file changed, 25 insertions(+), 26 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index ced7239ca1bc..4c3da5eb2416 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -50,8 +50,10 @@
  */
 #define PIPE_MIN_DEF_BUFFERS 2
 
-/* The pages of a write(). */
+/* The pages of a write(). With the pipe locked we don't do direct reclaim. */
 #define PIPE_PAGE_GFP		(GFP_HIGHUSER | __GFP_ACCOUNT)
+#define PIPE_PAGE_GFP_NOWAIT	((PIPE_PAGE_GFP & ~__GFP_DIRECT_RECLAIM) | \
+				 __GFP_NOWARN)
 
 /*
  * The max size that a non-root user is allowed to grow the pipe. Can
@@ -215,10 +217,9 @@ static bool anon_pipe_prealloc_push(struct anon_pipe_prealloc *prealloc,
 
 /*
  * Top up the pipe's own pool, then take pipe->mutex and return with it held.
- * The shortfall is allocated outside the lock; the push and the caller's write
- * then run under a single lock acquisition, avoiding a separate prefill
- * lock/unlock cycle. anon_pipe_get_page() drains the pool instead of allocating
- * under the lock.
+ * With the pipe locked a write takes its pages from the pool first so this is
+ * where we allocate them, before the lock is taken. What the pool is missing
+ * then is allocated with the pipe locked, without sleeping.
  */
 static void anon_pipe_prefill_and_lock(struct pipe_inode_info *pipe, size_t len)
 {
@@ -279,19 +280,6 @@ static void anon_pipe_trim_and_unlock(struct pipe_inode_info *pipe)
 		put_page(excess[--nexcess]);
 }
 
-static struct page *anon_pipe_get_page(struct pipe_inode_info *pipe)
-{
-	struct page *page;
-
-	/* Drain the prealloc pool before allocating. Called with mutex held. */
-	page = anon_pipe_prealloc_pop(&pipe->prealloc);
-	if (page)
-		return page;
-
-	/* FWIW: This is called with pipe->mutex held */
-	return alloc_page(PIPE_PAGE_GFP);
-}
-
 static void anon_pipe_put_page(struct pipe_inode_info *pipe,
 			       struct page *page)
 {
@@ -1242,10 +1230,10 @@ static bool anon_pipe_add_merge(struct pipe_inode_info *pipe, struct file *filp,
 /*
  * Add what @pipe has space for under this lock hold. The first @merge bytes go
  * to @mbuf, the last buffer, and the rest into pages of the pool. If the pool
- * runs out we allocate the pages here. We copy with page faults disabled and no
- * one sees the new buffers before the head is stored at the end. Returns false
- * if the memory needs a page fault or a page can't be had. Nothing went in
- * then.
+ * runs out we allocate the pages here, without sleeping. We copy with page
+ * faults disabled and no one sees the new buffers before the head is stored at
+ * the end. Returns false if the memory needs a page fault or a page can't be
+ * had without sleeping. Nothing went in then.
  */
 static __always_inline bool anon_pipe_write_locked(struct pipe_write_state *wr,
 						   struct pipe_buffer *mbuf,
@@ -1265,10 +1253,20 @@ static __always_inline bool anon_pipe_write_locked(struct pipe_write_state *wr,
 	}
 	while (iov_iter_count(from) &&
 	       !pipe_full(head, pipe->tail, pipe->max_usage)) {
-		struct page *page = anon_pipe_get_page(pipe);
+		struct page *page = anon_pipe_prealloc_pop(&pipe->prealloc);
 
-		if (unlikely(!page))
-			goto undo;
+		if (unlikely(!page)) {
+			/*
+			 * The pool is empty. Allocate with the pipe lock held
+			 * but don't sleep for it, like xas_alloc() does with
+			 * the xa_lock held. If that fails the write goes on
+			 * by reservation where it may sleep for the memory,
+			 * like xas_nomem() does once the lock is dropped.
+			 */
+			page = alloc_page(PIPE_PAGE_GFP_NOWAIT);
+			if (unlikely(!page))
+				goto undo;
+		}
 		len = min_t(size_t, PAGE_SIZE, iov_iter_count(from));
 		copied = copy_folio_from_iter_atomic(page_folio(page), 0,
 						     len, from);
@@ -1427,7 +1425,8 @@ static bool anon_pipe_write_commit(struct pipe_write_state *wr,
  * The write goes on without the pipe lock. We reserve the slots that the rest
  * needs, copy into our own pages and add them in one go, the first @merge bytes
  * to the last buffer if it still takes them. We do that for memory that needs a
- * page fault, after anon_pipe_write_locked() put nothing in.
+ * page fault and for pages that can't be had without sleeping, after
+ * anon_pipe_write_locked() put nothing in.
  */
 static noinline int anon_pipe_write_unlocked(struct pipe_write_state *wr,
 					     size_t merge)

-- 
2.53.0

