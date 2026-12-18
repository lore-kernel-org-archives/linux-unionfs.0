Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621729;
	b=nSDO7CTifRvRZ0PAYRzlYuJ3gHY/Fu8AaPUx6o0vuSiN5wUJhzwv/56mlwysNNupipE2
	 PmUwlWgOu4PqTAtIn4lPMY3ul8pXKPlip/d8PEySHUm7uMATZO1FXdR40KnOaL9Bg07Xx
	 STxSYcVwxmTClMBBuFIKbO0agFS1e4+lRKrOsdkuOnHshr27l0Z1+DTevu3663tyKwWkF
	 U3sTK2Ie3nYEuwYoLuB+yGup1Pztw/7kc75WYTy/pDhaB3gRq2Q7HqM5Ox+gVhOdmTd7u
	 wMVppn+olzGcX1alQgdeQlppXK/s9ySuoui8VEDlUNkQlOdwLe6Ygvy1mY70fmQ2Ukw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621729;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=1T2aISH5ea0trL1CH38kI8T4K/QBcWlacfzsv754u2Y=;
	b=xQZRF7LlZKK0+KXSiPJDsALOGslPgD64Uv7/fwponJRuCpx6SP2ADXvhlTZeLJM79fV2
	 ++HyeR9oH8SYTJjH2Gx+KRuCrxeyV6QVT1VPkxs63dG+x/S0f1fPDDbAbbTYP3HJ/le7Q
	 7wldUdwXQN0kUr9Q4SmtSFbiC+z5nQLs9+LzE8HB7biWjnF6yFnykfbgC2n3OidTBXQr9
	 JapQNr8021pZ8F00nhBiekuBQ0zlohySazGUBAGoMvV0P7U+ZUBNwz5ASgdmZJhnn7K6P
	 WF0BY4Yip2ayFOr8KWJnroH31o3M/AGgcOBP3J+l1jpFr3hEUkL6hZd1bYc3Q2peiNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="A/sO6rMm";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7AEF606D077;
	Fri, 18 Dec 2026 19:22:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A/sO6rMm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AD331F000DA;
	Fri, 18 Dec 2026 19:22:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621729;
	bh=1T2aISH5ea0trL1CH38kI8T4K/QBcWlacfzsv754u2Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=A/sO6rMm3jmzNm9fPbUj+eXtacQcy5/PW24gXRa0eh7+iiMjw4+x+g98DRiQewflQ
	 nJgFCmN36PD4Rklz4D8fwKLw6GDrXzAssM3lvIVB7cRq1bHH9OY4655FDQkfF+Fkhm
	 7h4/VW9aMDmZsxoWQcg5aFADF6jJww/jOfhbOtUvOX4AE3KLqmLs7+phee/2IMd93o
	 vwMs/DhrYW3vMRmdUIYzZzUY78fSR4wp5lAHEO8U5oWjmwn5ENIZ97zj4cvPHBd7iM
	 +/Cox2jkQ/2CZ9oSE1t7dVUKqTIH364KCx25frBCKWqdzKRC9RMLHNpJIDUUqxuOu3
	 gd3+v9VWo0wYw==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:35 +0100
Subject: [PATCH RFC 37/83] fuse: wait for a claim on the pipe to go away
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-37-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2144; i=brauner@kernel.org;
 h=from:subject:message-id; bh=CuvYzMoOiTJl6Har1Xu1HDy4bWVKkV6Kem0cYaTlRc8=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYbZmVw8oovO0EYC1gjSfd3x4L6kzhSlLbUCM
 pkERgTMeq+JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWG2QAKCRCOsFbVPuyx
 Lf9ID/9eq+t69z4nOBgISyXCN5d1sasYlQV/YoQPX+E+LGcHYLJac70WocGY5AUlePKGBhLmaeC
 FZS2W5zdFHT6LfNEKF7zlX0k7NnhzGWRGmJBbuXNtIYjIcrHCBaZ4JyxJpMl0V0TIwjo08dkYD4
 Yg+Jod5HkJNSo4ED4+xSVyAX5wFCEuAlDq+B4a+AcUA0c+KewkDqtiZNbXCDgUUuDM25wdQ5Gd0
 U1nvTY452CJf0rzdL5YpbvBxOaDP6mbmazvjSFSFWrtf4XTMyUYk0Cr3eBxYdclcCARftFsyon5
 r26SEGn0u/Zg/1o7jYAxChP9Gw2NgCEH2AG2oVoGqUO/ayqt/u1z0y6RNsiWPoPC8FLuzdnmfLn
 VMA6cZb7du6PfkAm7UAEaOCL2y7S7b52QHYLF5JqNTSY8YPxUrJy2Np6VqoE/orz3sebkSXIcsv
 iXJBeQh/2oUNPt9L66valyq+EBY2wT7z/d868iervEjWNqUH8AA+9ChL+x8Y2/hxCAud41zMDCH
 wvc6Wda4QaxN4Ig9XHgZotKiPI29kT/q/Up1Lpk1cqQSC7t5YlK3arKwlDMDDYuuAbiTW5yT8i1
 sl2xiWlSWegwZH78s/OTOzu2N1uSijqWtnkfu4med6F1kuv7ZnIzliiRGHhyD/5PccSD4dl0AZQ
 hzL4cUqeK6I/0aA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

fuse_dev_splice_write() doesn't wait for data. It takes what is in the
pipe and fails if that is less than what it has to write. It must
not take buffers that another consumer has claimed and it must not fail
because of them either. So wait until the claim is gone. Currently,
that wait happens on the pipe lock.

Nothing was taken out of the pipe at that point. So we make the wait
interruptible and restart the system call after a signal. The task
takes signals and can be stopped and frozen while it waits, which it
can't on the pipe lock, and splice() doesn't fail with -EINTR because
of it.

io_uring does its splices in a worker and has no system call to
restart. A request that is cancelled while its worker waits here
completes with -EINTR. Currently, a worker that sleeps on the pipe lock
there can't be cancelled and the task that is destroying the ring spins
until the worker comes back. The request also completes with -EINTR if
the worker is stopped or frozen while it waits. That's what io_uring
does for every wait of a worker that a signal can end, like the one for
data in the pipe.

A caller that doesn't want to block isn't made to wait though. With
SPLICE_F_NONBLOCK we fail with -EAGAIN. splice() also sets that flag for
a pipe that was opened with O_NONBLOCK. The caller counts as turned away
by the claim like a reader does. When the claim is gone the readers of
the pipe are woken, poll() reports the data and SIGIO is sent.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/fuse/dev.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/fuse/dev.c b/fs/fuse/dev.c
index 432f9c15499c..a93dd7f6fa88 100644
--- a/fs/fuse/dev.c
+++ b/fs/fuse/dev.c
@@ -1905,6 +1905,14 @@ static ssize_t fuse_dev_splice_write(struct pipe_inode_info *pipe,
 
 	pipe_lock(pipe);
 
+	/*
+	 * This doesn't wait for data but another task may still be at
+	 * the tail.
+	 */
+	ret = pipe_wait_unclaimed(pipe, flags & SPLICE_F_NONBLOCK);
+	if (ret)
+		return ret;
+
 	head = pipe->head;
 	tail = pipe->tail;
 	count = pipe_occupancy(head, tail);

-- 
2.53.0

