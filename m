Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621734;
	b=ghzbTjlI1+F6DH3qELj/5iOKwrGBQzdaTGHb3/jBcK2kSta0ZxIpv4e7L3lz4WQG3cKF
	 x2T1TOkaQAYj5fej+ibdz9kPnSt71Jm2ywK8GSBpzICpoc5EjlIQtb9gJsnEhXaRKR2Kn
	 wZvj7N0C/A9tOjL3G81vF5JHJAmUA8Cf9x2qc/l9LHxbvTXCo84ZHuX88C/JiDIVEww/u
	 /KNjbF7JxtzPXTJ2tOO5a9jLvXoW16k5CGl1vDzQuqsQAMAXicbHT9cn8qVPAcFNxk656
	 YNrBaEUh2pUpBsFHccnbROXUgTIjq6PVjVY0qM2O8u34DIbJGISKLN6tdbxnkPu4MGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621734;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=P8iqkoj8HeXckVfpscGBMf+w2UB/wem/SdDooQvx53U=;
	b=Eh/zWoyZ1aDgiGbnuuxM71H068d+7g6nJDoSEH1NyAa7cfNyiRmBBWP1k4qPWeg2zGaT
	 Tg+z0gzxq2AFI0RzsyixE2mSHOwPoLFqQFZT4hPsLhZcvvCJKEjoJYRZ2ce8MDPvqtV94
	 1ReR938IVa+MpLFjrjt01T1x1KJm+pc8/Ty5jU9YNfUqDib6AOK/RuNHQWqP/6KZ/ghKc
	 7i/9h83Ms6iyxYFPXj+u5DkzUQO29g1Ca/EguCPi8CyV257/SU09qLiIppgW1p6gx2+/b
	 a5TJImqV80S24ZUGo9dst5Nv3LbjeQzC+G8vh49Iau5rVZ8x+l6H2Rc6qkIWs1O3kQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jMIlhkm7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDCBA606D07F;
	Fri, 18 Dec 2026 19:22:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jMIlhkm7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B0151F000D9;
	Fri, 18 Dec 2026 19:22:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621734;
	bh=P8iqkoj8HeXckVfpscGBMf+w2UB/wem/SdDooQvx53U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=jMIlhkm7HWkV3SlUecUE3YOC4DxXc3+ngCiNW1qGHFLJtsbi18/YLon/ON7yqWcFZ
	 iKDom1DHXzoitGXkPJYlVPZu5nRnqM3tzQHdqwPmkd4w1/1iLL8OKCDGO+s9uirzQc
	 ckThlOoOKzy9+sWBpL4G7jXbkie2/n2rOvwii/tRGLvY6h4l7YybIXswb4Qm61U2VH
	 pmnQX+hZdG4mDCqHdG4Lc6HHSOq3vCZV50Vbl9Xeabf/ITNgRwFTjY81B8idVnAMjl
	 Oi0DeFAnVGX+pCt9SAGcNQbgiobBtpg1N4mCuSQQFqSDZZ2JoqRfL1bFTVx0FTXliq
	 TJUsqmw7H9jvQ==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:36 +0100
Subject: [PATCH RFC 38/83] splice: don't hold the pipe lock across
 ->write_iter()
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-38-363587629cf2@kernel.org>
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
 "Christian Brauner (Amutable)" <brauner@kernel.org>, 
 syzbot+002fb7b2d0bc53bf7e75@syzkaller.appspotmail.com
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=7145; i=brauner@kernel.org;
 h=from:subject:message-id; bh=M1nx0jioVCyZq3o8lr+UFxyX7EPU5UKqfHulgAmR1PE=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYbbXrLLQkevUWOvStgdJzMXZtw03mzAnA3lP
 fQrHMv2rwaJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWG2wAKCRCOsFbVPuyx
 LcBND/9a99D5bChQxr387BIc1ASdRQC3VC7TUQH6eV1u3EKcyyd7SX2t8tD2bUjEKGiLYC4LAEP
 xFtE6+SfUHnPBCyDHU3ApHBTddApfiTe/fod1lklpC500wQqa0icD8Sl9En6HrLLyg+Guxrmut9
 jK0m6yhtfMrxBvyMgBujgDUVU8ykJBuFdRahlqedq88mviaznw//0+LycXw5A3d203FZQvYtfne
 k0zARGarBOkptWJuP6jvel5eqR+ulWi+Gsy0WW1JvMGcNcGumegl6XHvGp7CrI/lJP7gwAbWbpX
 t4mzYxmlWnov1bZjO97QGho2XDZQPyLkk0N0ZTlJAu7Pm4qJme1Mdp9036t22AdBZrcymJBAfmY
 eqeYfo2o/exQGzImQJoTnjljBiEdsYCRmVfTif9aKTJjifWsRU9czoCk3H5E/c7Rj4FvDawzzbH
 UhZ5miOTYHrDoeltQAWmnmh9jMDwRJowzdVI1zW99S2PY3Tr/62/OR8e6vv+HcmZYRncxriiYIu
 JDciZjMBx96Nqo44R7kHk2DgoSxRHQ6PBlQfPTkNvzM6U6UubtFDbdJ45ESpWcYcLiq9pLR5elM
 J7qLrVNC91+Ip39ajmAYB84b9CZ8AnoEb5CqmLIuEoPDnyC/+bB1gNyX7AfFDDlWOO8LNoQS0BR
 Hmh2hbDUktUj8cg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

iter_file_splice_write() calls ->write_iter() with the pipe locked. A
write to a tty that is flow controlled or to a file on FUSE or NFS takes
as long as the other side likes and no one else gets to use the pipe
until then. A reader behind a splice() into a FUSE file:

  anon_pipe_read+0x14d/0x1040
  vfs_read+0x7e5/0xb20
  ksys_read+0x1b0/0x250

  request_wait_answer+0x3ca/0x790
  fuse_chan_send+0x46c/0x790
  fuse_perform_write+0xa90/0x12c0
  fuse_file_write_iter+0x6e5/0x8b0
  iter_file_splice_write+0x870/0x11b0
  do_splice+0x92b/0x2100
  __do_splice+0x273/0x2a0
  __x64_sys_splice+0x15a/0x260

It also puts the pipe lock outside of everything that ->write_iter()
takes. syzbot found a cycle through kernfs and autofs that way. A
splice() into a sysfs file takes of->mutex with the pipe locked and a
write to /sys/power/resume looks up a path with of->mutex held. If that
walks into an autofs mount the request for the daemon is written into a
pipe:

  Chain exists of:
    &pipe->mutex --> &of->mutex --> &sbi->pipe_mutex

   Possible unsafe locking scenario:

         CPU0                    CPU1
         ----                    ----
    lock(&sbi->pipe_mutex);
                                 lock(&of->mutex);
                                 lock(&sbi->pipe_mutex);
    lock(&pipe->mutex);

Claim the buffers that go into the write, drop the pipe lock for
->write_iter() and take it again afterwards. What was written is removed
from the pipe as before and what wasn't is still there. If earlier
iterations made space in the pipe the writers that wait for it are woken
before the write and not after it as they can use it immediately now.
When the splice is done the first waiter is woken up for what is left.

Add splice_unlock() which drops the pipe lock and wakes the writers if
earlier iterations made space. It will be used in follow-up patches as
well.

How the write blocks and what the splice returns doesn't change. But the
pipe can be written to and opened while the write is going on. Other
readers of the pipe wait for the write like they did on the pipe lock
but a non-blocking one gets -EAGAIN now.

Writers can fill the pipe again during the write and keep the splice
going without a scheduling point. So we only let it take what was in
the pipe when it started, as it did with the pipe locked.
splice_from_pipe_next() remembers the head that it sees while nothing
was spliced yet and the splice ends there. A resize doesn't change head
and tail anymore so that still is the same place afterwards.

A writer can still add to the last of those buffers if it has space. The
splice takes that as well. It is less than a page and it is what was
written next.

The private pipe that sendfile() between two files uses was never
locked. Nothing changes there.

Reported-by: syzbot+002fb7b2d0bc53bf7e75@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=002fb7b2d0bc53bf7e75
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.h              | 20 ++++++++++++++++++++
 fs/splice.c            | 36 ++++++++++++++++++++++++++++++++++--
 include/linux/splice.h |  1 +
 3 files changed, 55 insertions(+), 2 deletions(-)

diff --git a/fs/pipe.h b/fs/pipe.h
index d04068436bc1..007fe521b988 100644
--- a/fs/pipe.h
+++ b/fs/pipe.h
@@ -39,6 +39,26 @@ static inline bool pipe_has_data(struct pipe_inode_info *pipe)
 	return !pipe_is_empty_lockless(pipe) && !pipe_claimed(pipe);
 }
 
+/*
+ * A consumer that drops the lock of @pipe only takes what the pipe held when it
+ * started to take. It remembers the head at that point as @end and ends there.
+ * Head and tail only count up so that is still the same place later. Returns it
+ * for @pipe, which is locked, or the tail if another task took what was left
+ * while the pipe wasn't locked.
+ */
+static inline unsigned int pipe_end(const struct pipe_inode_info *pipe,
+				    unsigned int end)
+{
+	/*
+	 * READ_ONCE() as a watch queue adds to its pipe without the pipe lock.
+	 */
+	unsigned int head = READ_ONCE(pipe->head), tail = pipe->tail;
+
+	if (pipe_occupancy(end, tail) > pipe_occupancy(head, tail))
+		return tail;
+	return end;
+}
+
 void pipe_claim(struct pipe_inode_info *pipe, unsigned int nr);
 void pipe_unclaim(struct pipe_inode_info *pipe);
 int __must_check pipe_double_wait_unclaimed(struct pipe_inode_info *ipipe,
diff --git a/fs/splice.c b/fs/splice.c
index 50dda274b538..5ced2a8af6df 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -344,6 +344,17 @@ static void wakeup_pipe_writers(struct pipe_inode_info *pipe)
 	kill_fasync(&pipe->fasync_writers, SIGIO, POLL_OUT);
 }
 
+/* Drop the pipe lock during a splice and do the wakeup that is due. */
+static inline void splice_unlock(struct pipe_inode_info *pipe,
+				 struct splice_desc *sd)
+{
+	pipe_unlock(pipe);
+	if (sd->need_wakeup) {
+		wakeup_pipe_writers(pipe);
+		sd->need_wakeup = false;
+	}
+}
+
 /**
  * splice_from_pipe_feed - feed available data from a pipe to a file
  * @pipe:	pipe to splice from
@@ -471,6 +482,15 @@ static int splice_from_pipe_next(struct pipe_inode_info *pipe, struct splice_des
 	if (eat_empty_buffer(pipe))
 		goto repeat;
 
+	/*
+	 * A splice only takes what the pipe held when it started to take, like
+	 * it would with the pipe locked for all of it. So it ends at that head.
+	 */
+	if (!sd->num_spliced)
+		sd->end = pipe->head;
+	else if (pipe_empty(pipe_end(pipe, sd->end), pipe->tail))
+		return 0;
+
 	return 1;
 }
 
@@ -627,7 +647,7 @@ iter_file_splice_write(struct pipe_inode_info *pipe, struct file *out,
 			}
 		}
 
-		head = pipe->head;
+		head = sd.end;
 		tail = pipe->tail;
 
 		/* build the vector */
@@ -657,10 +677,21 @@ iter_file_splice_write(struct pipe_inode_info *pipe, struct file *out,
 		iov_iter_bvec(&from, ITER_SOURCE, array, n, sd.total_len - left);
 		init_sync_kiocb(&kiocb, out);
 		kiocb.ki_pos = sd.pos;
+
+		/*
+		 * The write can take a long time so don't keep the pipe locked
+		 * for it.
+		 */
+		pipe_claim(pipe, tail - pipe->tail);
+		splice_unlock(pipe, &sd);
 		ret = out->f_op->write_iter(&kiocb, &from);
+		pipe_lock(pipe);
+
 		sd.pos = kiocb.ki_pos;
-		if (ret <= 0)
+		if (ret <= 0) {
+			pipe_unclaim(pipe);
 			break;
+		}
 		if (unlikely(ret > sd.total_len - left)) {
 			WARN_ONCE(1,
 				  "Splice Exceeded! ret=%zd tot=%zu left=%zu\n",
@@ -690,6 +721,7 @@ iter_file_splice_write(struct pipe_inode_info *pipe, struct file *out,
 				ret = 0;
 			}
 		}
+		pipe_unclaim(pipe);
 	}
 done:
 	kfree(array);
diff --git a/include/linux/splice.h b/include/linux/splice.h
index 0e6c955dc6ff..61efdde080aa 100644
--- a/include/linux/splice.h
+++ b/include/linux/splice.h
@@ -43,6 +43,7 @@ struct splice_desc {
 	loff_t *opos;			/* sendfile: output position */
 	size_t num_spliced;		/* number of bytes already spliced */
 	bool need_wakeup;		/* need to wake up writer */
+	unsigned int end;		/* the head when it started to take */
 };
 
 struct partial_page {

-- 
2.53.0

