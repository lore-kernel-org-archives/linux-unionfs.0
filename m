Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621620;
	b=f57PQrwWoBofvj/GtATewfIpYt/JzuweXWQ9TE2HMD1iUa/OFkb5wAtaRY5hvuSLs9o7
	 IQfJ9uupOMaZpkflAtWXMr3L9ExE8gZa/n02tQDOlraPeH22bm94pyf5yFmQZxTB7VRJQ
	 7CVY7TVu4YoDvsbX3Yg1eWeF8tK2Jh9j/m4Cj/iGrNVVdRuQNWdEoFFDi5l5JyXb0LFIi
	 Trvls5KQBwJtr3HQ2QB92vQGz3BnlgDDdBgAgLZkZsCG+P8qkip4qVxsEXNpBBXIN/J+S
	 lUmOMQZC6mVp6VROJncQ6VqTNlF9J8hT4l7dEN56+58HQ7qyd/aA6PocSr81hikxkiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621620;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=27CaOuRLekJuA/zbrLtHeKQvLi4Is3PdLjXK8oGfZAs=;
	b=AuRYBHhT1X8rF8YiGuRaaOC8vNXtp3Gew0CMt6Lm+aySX8wx61SBY+5ym9RbG7llVDaB
	 4X6qxD9rL1jNHY+L9udjG04mzHUrXU0roXysCctVCfKWqr8U1S9TeoVx0fxcCNAAjq9Rd
	 CnoR2bgUbsgN0L7tHiT3L2RBh70IU/Q5s/GnN+aQ9GKe5nWO0Eqf9cviJMpiHzD6uU8lf
	 zKmx5al9e/+ETIV5Y4A6c8QtfVJtHmjo4Lr3lydMzHOAEIQsXNFiftG+XWyeZaOCp7wb6
	 Dula9/dxD4cbPFLDsadFaPmGeWhZG810KGV3y+PcMN8Pbgn2Y0A6nIyYB18SD5lDx6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VtTcIeD5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27195606A338;
	Fri, 18 Dec 2026 19:20:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VtTcIeD5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3DDF1F000D9;
	Fri, 18 Dec 2026 19:20:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621620;
	bh=27CaOuRLekJuA/zbrLtHeKQvLi4Is3PdLjXK8oGfZAs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=VtTcIeD5nhfdCl6q3z1auKr5QiyeSHlwOLLU+ugk0KsLGHIN6FPaizxD8YGIvaicn
	 mv+LTYfKfchIh2idn842yZPlHI+dqU0CU0UU+mgmVZOE31k988SbepltQufzMl8Cxy
	 Lto959iqh1H+ok6bR8ULONfD41mNpMZlWSvg55jICDACVgQOO/4f+ykgqFjWJYAAIR
	 53I53YjKuvl3Tckxx/tJ5x7n+HeUdLlJsPeU3Ndrx8rzfZLCBcPOUqgCXuAKfjfb0b
	 IlOrXoCrCwNUHM+appWylD/Wd5iJeelBnWEIrEAVuOtyUkbi2A4i0j5fSdtPvbLop3
	 UZAALF7q1R+qw==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:12 +0100
Subject: [PATCH RFC 14/83] pipe: top up the page pool when a write has
 waited for space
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-14-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2058; i=brauner@kernel.org;
 h=from:subject:message-id; bh=aGNvimc+OP4jVZeWXnT8y+nR8oB7UedHGNpzjnDHuaQ=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYa07XasULLXNq/6Z1KYx6JDmjwJIask70o84
 1l8XiyNwVCJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGtAAKCRCOsFbVPuyx
 LdCvD/4xYImIyAOksZIwHmf9sWJ51CijkfufyHCfV6dtXYMfk4zGU1R9y02KMlAnKfNfwLB/RWx
 raVKKEkIrDqSodSF5May+ld/EMM58q8FkSUqPROZKR3gXMCJvldN3+72tkZYAHfvw7iKFRgnSU7
 aYO6co5a4ykIiGJEVpFeXGooF4sk93zk3MnvvhJdC7+DeUJUUCAlpYdEG8NXxzLLE6QxoCtX3GE
 TR1+YEi/YMmAnuTSF/ur4IvUGBC1+Ad9YS92sCrtAq+LXkGJFKfjVjxxlJzq7q1w2kIAwZm+E9I
 G9/GRgjWSU/etPpXAwtSQVjjPGtP9OcCR+lJXUgTdLhEZ8hQYhPwok9fvVzpeFBeFHq6PGYH+Ku
 tKkEnPo101woAAOeeIEDvjEKfgIorpW6V+LPnCbvAudbZXaOFTTWvHefNBl+uUtkgfQRSvjRWtT
 jtwDQFevFLkFiTb+FOW2ccm0WyZ4lE1UwWzsJsczwm1K78+GjIirqUIQrlsfN5Gfkzs1t7RchBf
 5O5R/iDoKUEPxVoZEdSd2sBjeWWiBG3FikcFk6JpUs1durPSKE9nq9Gg0UX47Ey2Rb9EckHv5nQ
 d+W25QWccbI+Jhpk9pzz3AQmYX2hRbe04P8QQ238k5KD/75mGAsJq57d4DHBa1hP6zUDAqQUN5P
 1rCLwsg0B50XIkw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

A write() tops up the page pool of the pipe before it takes the pipe
lock. But it only does that when it starts. After it has waited for
space it just takes the pipe lock again. At that point the read() that
made the space has trimmed the pool to PIPE_PREALLOC_KEEP pages. So a
write() that is bigger than the pipe allocates all pages but the first
two of each round with the pipe locked. That's 14 of them when a pipe of
the default size was emptied.

Top up the pool after a wait as well.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index 1517cc492381..ab00d4d822c7 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -138,12 +138,12 @@ static bool anon_pipe_prealloc_push(struct anon_pipe_prealloc *prealloc,
  * lock/unlock cycle. anon_pipe_get_page() drains the pool instead of allocating
  * under the lock.
  */
-static void anon_pipe_prefill_and_lock(struct pipe_inode_info *pipe, size_t total_len)
+static void anon_pipe_prefill_and_lock(struct pipe_inode_info *pipe, size_t len)
 {
 	struct page *pages[PIPE_PREALLOC_MAX] __uninitialized;
 	unsigned int want, have, need, n = 0;
 
-	want = min_t(unsigned int, DIV_ROUND_UP(total_len, PAGE_SIZE),
+	want = min_t(unsigned int, DIV_ROUND_UP(len, PAGE_SIZE),
 		     PIPE_PREALLOC_MAX);
 	/* Unlocked read; the pool is refilled under the lock below. */
 	have = min_t(unsigned int, READ_ONCE(pipe->prealloc.count), want);
@@ -606,7 +606,8 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 			wake_up_interruptible_sync_poll(&pipe->rd_wait, EPOLLIN | EPOLLRDNORM);
 		kill_fasync(&pipe->fasync_readers, SIGIO, POLL_IN);
 		wait_event_interruptible_exclusive(pipe->wr_wait, pipe_writable(pipe));
-		mutex_lock(&pipe->mutex);
+		/* The read that made space has trimmed the pool. */
+		anon_pipe_prefill_and_lock(pipe, iov_iter_count(from));
 		was_empty = pipe_is_empty(pipe);
 		wake_next_writer = true;
 	}

-- 
2.53.0

