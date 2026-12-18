Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621710;
	b=LksPbJab3v6pQPJP0b13GGandBCZaizrQI4+iU0JmajghX8WPxsal8De3qgZB9PpGlqJ
	 PmY+6Hz/6UXFtEX0WFCTz1rbFTP/EOTr6CX8U5a9n/mNCsw41UKTg+ps9nByTM3UsWMeH
	 9ehyXbDl5Pem0L6C/9TNmNZ9A6lSL69zA6rM67nISf9dNnQBiUElIp+ecPjtdAgFs0yKK
	 fdglMk7qVDBdR35PWbnd67pyjuRQEwG4+ZY4bIFNdi8T0JOu8w4A/2wvcTlX0XOWd0RaN
	 EzmjXgKgId4iNmLW+WbrtXcAWSkWfuzQKn3WhDmAgGp+pUYvTLeuvURQ0YWCme20avw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621710;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=xLa77/S4c2uEVc/AsPqGqPODBxjjFGxHyvo8+cxp3YQ=;
	b=qJC/WjzsZFn9JM19oqZAGsVI3LO3pO9fcdAuOycvWOf4b9xcv2ZYgSw07QNisAICen3d
	 qd4WGeiVkmYSKnIS+ToCNd5PlDW7PVc81zJLJb3tjLrfHOP4ONzcoyjOCdDbD5HoaHGQQ
	 Gzk18bTzxXreEYORTlU3ykRMhQqG3ZgR5DEOEsS/uEhNgnUKp2HbwRyxC1VfMFD417GRj
	 6Rlo6hbm1/oZ5EPqM9ndoSYbSTlgI4trZlAZNbe7maODSOvik1RaCQvOXrai+bRw+ry2Y
	 ga8yZYMLek4kPe5S4ZKMuepCoz41Hh7LOmM3dbHH2SW6wOr/71pZJy5mT/9U9HRb8zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BZNP1Epn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7DA6606A332;
	Fri, 18 Dec 2026 19:21:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BZNP1Epn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD0CA1F000D9;
	Fri, 18 Dec 2026 19:21:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621710;
	bh=xLa77/S4c2uEVc/AsPqGqPODBxjjFGxHyvo8+cxp3YQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=BZNP1EpnohspcDZBpEbnYu1s5j4tyX1jXOLqUSsg3HYpwFunnKkcanTB88TgBmc9z
	 KwVa48/dl9zqYjj6tzoYXjAIKWvIt57ZzEE8B9PshHmYdj88pzuLTu8vW28f3Xuwez
	 GBGkwJS2srdQwMsiv2H+1qjU53lCDfb6CPl6ZHnarDm9JMtwYxROvf2f/TZ45fP3Ro
	 RDv2PyWjspyExZGOEZfHBxMWBMS2FnGqz2xbJCr5JmFGz+pkA4m0HUGk+thSAURVl/
	 fSYlG72Sts6ZQ7rPkkSOBUblvk6xLOeQHA1z0pDdqRyjM+RElsmwdi7qDAyRTa2BtL
	 7FTSLTFfuNeWw==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:31 +0100
Subject: [PATCH RFC 33/83] splice: read into the private pipe when filling
 a pipe from a file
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-33-363587629cf2@kernel.org>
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
 =?utf-8?q?Ahelenia_Ziemia=C5=84ska?= <nabijaczleweli@nabijaczleweli.xyz>, 
 Kir Kolyshkin <kolyshkin@gmail.com>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=15166; i=brauner@kernel.org;
 h=from:subject:message-id; bh=+A2InKywjPQj5vWGJO/9xLBK5fFUO67aeEFTkrAry2E=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYbTgPT9kODi3CnBvv2XUa7x4Tv1MFFYvm8KV
 k7ERI94Q8iJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWG0wAKCRCOsFbVPuyx
 LdxJEADAlL3mfkdCf92sIqcIoyXOwxiG13C6yJa7CPDBA4/s2Hoxtlcz6+Ofs9rraVC2iat0ME3
 sxBwtDNKffpRyzYyIK+yo4c5YJn3vVYkdBK0hVmMxGQsHl0sVU5tT+WdEJYYFiMB4KUxLw7i8BI
 4cDwoVwtUZDIlz56oMBVJN5vtfFOaLxcgy43fykay7Sv6WavTIu8sHh7sHD22OyiVbOdNZEiRHw
 hmt7o9AaPho7XptWM+5KOqHLXG3utEowdii20NiCkmyRKvzzY1+8FHZ9rTIW5seL02vrzKJvZAz
 /eb5Dc8GbN9NwGeSAWgrDbYbByjvEJE5X2Ks5lvDS4xDwyN2BItbMveaqRlF0Xc1lQsftJ9VAeI
 jgJt89S1jUU11pdtiTlc3Q8cju2dF9Ob2NRF07mz+wagoORGauzshivsDUlL0TnDBbxyUxcE4KW
 K0NQTqn6uEEtQTu5d/O/GYA8XJpngQywHrTWTVS6LAgZOP2MXXzdtauXayca8dKtqr9WaeS6wdY
 i08QVQVdvYgunKAuyYd4kGaEOW46jcBEWFRaczIiqaLwFWa2dH4jGQiDHY8EmE4rAoOxsCs1f0R
 UXQhntrwzhGEZm65uumu7qbMj9BJf5XxVDSLFYL1S4BpFALGYG4urp91s1yKaDa+CMMyST/yNCD
 WzM/Bw5AubMbbvg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

splice() and sendfile() from a file into a pipe call ->splice_read()
with the pipe locked since commit 8924feff66f3 ("splice: lift pipe_lock
out of splice_to_pipe()") made the pipe lock the outermost lock. A
socket, a tty or /dev/fuse waits there for as long as it likes and a
read from a file on FUSE or NFS for as long as the server likes. This is
a reader of the pipe behind a splice() from a FUSE file:

  anon_pipe_read+0x14d/0x1040
  vfs_read+0x7e5/0xb20
  ksys_read+0x1b0/0x250

  request_wait_answer+0x3ca/0x790
  fuse_chan_send+0x46c/0x790
  fuse_send_readpages+0x5f2/0x960
  fuse_readahead+0x281/0x340
  read_pages+0x1c4/0x9d0
  page_cache_ra_unbounded+0x301/0x640
  force_page_cache_ra+0x217/0x370
  filemap_get_pages+0x2da/0x1760
  filemap_splice_read+0x526/0xe80
  splice_file_to_pipe+0x6d/0x110
  do_splice+0x11ff/0x2100

And this is a writer behind a splice() from an idle TCP connection:

  anon_pipe_prefill_and_lock+0x187/0x420
  anon_pipe_write+0x158/0x18f0
  vfs_write+0xa68/0xf90
  ksys_write+0x1b0/0x250

  wait_woken+0x17e/0x1d0
  sk_wait_data+0x3df/0x520
  tcp_splice_read+0x328/0xaa0
  splice_file_to_pipe+0x6d/0x110
  do_splice+0x11ff/0x2100
  __do_splice+0xf6/0x2a0
  __x64_sys_splice+0x15a/0x260

With SMC it doesn't end at all. SMC puts the pages of its receive buffer
into the pipe and the sender only gets that space back when the pipe is
read. So when the receive buffer is full and all of it has been spliced
the splice() waits for data with the pipe locked, the sender waits for
space in the receive buffer and the reader that would make that space
waits for the pipe lock:

  wait_woken+0x17e/0x1d0
  smc_rx_wait+0x454/0x780
  smc_rx_recvmsg+0x1099/0x2bc0
  smc_splice_read+0x1cc/0x360
  splice_file_to_pipe+0x6d/0x110
  do_splice+0x117f/0x2030

  wait_woken+0x17e/0x1d0
  smc_tx_sendmsg+0x1acf/0x2280
  smc_sendmsg+0x225/0x400
  __sys_sendto+0x376/0x3d0

  anon_pipe_read+0x672/0xfc0
  vfs_read+0x7ac/0xb20
  ksys_read+0x182/0x200

Only SO_RCVTIMEO, a signal or the peer closing the connection ends that.
A selftest that is added in a later patch has one task splice 4 MiB from
an SMC socket into a pipe while another one reads the pipe. With its
tasks on one CPU it gets stuck like this in 440 of 440 runs without this
series and in none of 100 with it.

So don't call ->splice_read() with a pipe locked that anyone else can
see. Wait for space in the pipe as before, reserve the space that the
read can fill and drop the pipe lock. Let ->splice_read() fill the
private pipe of the task that sendfile() between two files uses. Then
take the pipe lock again, move the buffers over and give back the rest
of the reservation.

The same pages end up in the pipe. The pipe lock and the locks that a
filesystem takes to read are never held together so we can't reintroduce
the inversion that the commit above fixed.

With the space reserved whatever the read returns fits. We don't have to
wait for space with data that was already read and we don't have to drop
anything and read it again. A lot of the data that is read here can't be
read twice. A socket, a tty and /dev/fuse hand out their data once and a
file on FUSE that is opened with direct IO may return something else the
next time as well. And a splice() that had to read again whenever
someone else was faster would get almost nothing into a busy pipe.

How much we reserve follows what the caller requested. That's a slot for
each page that the read can touch and one more as /dev/fuse puts the
header of a request before the pages. And of course only up to the free
slots and up to PIPE_HOLD_BUFS slots. With the pipe locked for the read
all of the space was blocked for other writers. Now it's only the space
that the read can use. They wait for that like for any other full pipe
or get -EAGAIN and poll() doesn't report the pipe as writable.

The private pipe has 16 slots and the reservation may be bigger. For
that we let the ring of the private pipe grow to the number of reserved
slots. The pages only stay there until they are moved and there are
never more of them than the other pipe was allowed to hold. We never
shrink the ring again and a task keeps the biggest one that it needed
until it exits. That's up to PIPE_HOLD_BUFS buffers so about 10 KiB. It
is charged to the memory cgroup of the task like the ring of any other
pipe.

A task that has no private pipe yet gets one here. If that or the bigger
ring can't be allocated we fail with -ENOMEM before anything is read. A
read with less space than the other pipe has would return a short count
where it never did. Userspace assumes the end of the file when it gets a
short count from a regular file. And /dev/fuse fails a request that
doesn't fit after it has taken it off its queue.

After the read we take the pipe lock again no matter what happened and
that can't be interrupted. The data that was taken from the source has
to be put into the pipe and the reservation has to be given back even if
the task is being killed.

If the last reader went away during the read the data goes into the pipe
anyway. With the pipe locked for the read it would have ended up there
too. As before SIGPIPE and -EPIPE are for a pipe that has no reader
before the read. The splice isn't told when the last reader of the pipe
goes away while it reads. It is like a read() of the source in that.

The last reader can go away during the read now because closing a pipe
doesn't have to wait for the splice() anymore. A task that only wanted
to exit couldn't do that for as long as someone else waited in a
sendfile() from an idle socket into its pipe (cf. [1]). It slept on the
pipe lock in pipe_release(). Now such a task can exit.

pipe_release() still takes the pipe lock though. Behind a splice() or a
vmsplice() out of the pipe and behind a read or a write that sleeps in a
page fault a task still can't close the pipe or exit. They stop sleeping
with the pipe locked in later patches.

All sockets go the same way. One whose protocol has no ->splice_read()
(e.g., datagram sockets) is read with ->read_iter() like a tty and
reserves by length like everything else.

A socket whose protocol has its own ->splice_read() puts the fragments
of its packets into the pipe and not pages. We don't know beforehand how
many buffers a read of a given size fills. That's why it gets all of the
space that the pipe has up to PIPE_HOLD_BUFS slots. In a pipe of up to
that size that is the pipe it saw when it read with the pipe locked so a
call returns what it always returned.

The protocol runs as it is and with the flags of the caller against a
pipe that has a reader and that space. Whether it blocks, for how long
and what it returns stays up to the protocol. We don't have to change
anything in tcp, mptcp, af_unix, smc, kcm or tls for it.

We could let these sockets go on reading with the pipe locked and tell
all protocols not to wait for data there. But that takes a flag for not
waiting and one for only waiting, a patch to each of the six protocols
and a loop around them that has to be shown not to spin. And it leaves
the pipe locked while a protocol takes its own locks. Let's not do that.

Note that this is a user-visible change for these sockets:

- While such a splice() waits for data other writers of the pipe see the
  space that it reserved as taken. In a pipe of up to PIPE_HOLD_BUFS
  slots that is all of the space. They wait for space interruptibly or
  get -EAGAIN and poll() doesn't report the pipe as writable. Readers,
  open() and close() aren't affected. Currently, all of them sleep on
  the pipe lock.

- If the last reader of the pipe goes away while the socket waits the
  data that comes in afterwards is taken out of the socket and put into
  the pipe and the call returns the count. This is what happened when
  the close had to wait for the splice(). The next call fails with
  -EPIPE.

- A second splice() into the same pipe waits behind the source of the
  first one like the writers do.

- F_SETPIPE_SZ that makes the pipe smaller waits for as long as the
  socket has nothing or fails with -EBUSY if it doesn't block.
  Currently, it sleeps on the pipe lock for that time.

And for any splice() into a pipe no matter what it reads from:

- Only tasks that wait for space in the pipe or were told that it has
  none while a splice() had it reserved are woken when the splice() is
  done or a reader makes space. SIGIO is only sent then if a task was
  told that there is no space and didn't sleep. As before a splice()
  into a pipe doesn't wake or signal the writers of that pipe otherwise.

- A splice() into a pipe that returns less than was requested because
  the space ran out is treated as if it had been told that there is no
  space as well. This includes a splice() that left a slot for a task
  that waits and used up the rest. It is woken right away and SIGIO is
  sent if the pipe has a writer with O_ASYNC.

- A splice() that is called over and over while tasks wait for space in
  the pipe leaves a slot for each of them up to half of the free slots.
  Such a call can return less than there is space for. A writer that got
  the pipe lock between two calls had the same effect.

- A task that doesn't wait for space gets no slot. A write() with
  O_NONBLOCK that is told to retry, a poll() and all writes through
  io_uring are woken when there is space and have to be faster than the
  next splice() that reserves it. This can take a long time if another
  task splices from a busy source in a loop. Currently, they ultimately
  get the pipe lock as they sleep on it whatever they requested.

- A splice() into a pipe with more than PIPE_HOLD_BUFS slots fills up to
  that many. It can return less than there is space for in such a pipe.

[1]: https://lore.kernel.org/r/20250122020850.2175427-1-kolyshkin@gmail.com

Fixes: 8924feff66f3 ("splice: lift pipe_lock out of splice_to_pipe()")
Reported-by: Ahelenia Ziemiańska <nabijaczleweli@nabijaczleweli.xyz>
Closes: https://lore.kernel.org/r/qk6hjuam54khlaikf2ssom6custxf5is2ekkaequf4hvode3ls@zgf7j5j4ubvw
Reported-by: Kir Kolyshkin <kolyshkin@gmail.com>
Closes: https://lore.kernel.org/r/20250122020850.2175427-1-kolyshkin@gmail.com
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/splice.c | 135 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 129 insertions(+), 6 deletions(-)

diff --git a/fs/splice.c b/fs/splice.c
index e8889b998ea7..41a69cd02ae0 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -1231,19 +1231,142 @@ static int splice_pipe_to_pipe(struct pipe_inode_info *ipipe,
 			       struct pipe_inode_info *opipe,
 			       size_t len, unsigned int flags);
 
-ssize_t splice_file_to_pipe(struct file *in,
-			    struct pipe_inode_info *opipe,
-			    loff_t *offset,
-			    size_t len, unsigned int flags)
+#ifdef CONFIG_NET
+/*
+ * A socket whose protocol has its own ->splice_read() hands out the fragments
+ * of its packets and not pages.
+ */
+static bool splice_reads_fragments(struct file *in)
+{
+	struct socket *sock = sock_from_file(in);
+
+	return sock && READ_ONCE(sock->ops)->splice_read;
+}
+#else
+static bool splice_reads_fragments(struct file *in)
+{
+	return false;
+}
+#endif
+
+/*
+ * Returns how many buffers a read of @len bytes from @in can fill. That's one
+ * per page it touches, one more if it doesn't start at a page, and one for the
+ * header of a /dev/fuse request. Fragments get all the space like they did with
+ * the pipe locked.
+ */
+static unsigned int splice_read_slots(struct file *in, size_t len)
+{
+	if (splice_reads_fragments(in))
+		return UINT_MAX;
+
+	/* do_splice_read() doesn't read more than this at a time. */
+	len = min_t(size_t, len, MAX_RW_COUNT);
+	return DIV_ROUND_UP(len + PAGE_SIZE - 1, PAGE_SIZE) + 1;
+}
+
+/*
+ * Let one read put up to @nr_slots buffers into the private pipe. That's a
+ * reservation so it is up to PIPE_HOLD_BUFS. The ring only grows. If it can't
+ * grow we don't read with less as /dev/fuse would fail a request that it has
+ * taken off its queue.
+ */
+static int splice_private_pipe_size(struct pipe_inode_info *pipe,
+				    unsigned int nr_slots)
+{
+	if (nr_slots > pipe->ring_size) {
+		unsigned int size = roundup_pow_of_two(nr_slots);
+		struct pipe_buffer *bufs;
+
+		bufs = kzalloc_objs(*bufs, size, GFP_KERNEL_ACCOUNT | __GFP_NOWARN);
+		if (!bufs)
+			return -ENOMEM;
+		kfree(pipe->bufs);
+		pipe->bufs = bufs;
+		pipe->ring_size = size;
+	}
+	pipe->max_usage = nr_slots;
+	return 0;
+}
+
+/*
+ * Move the buffers of the private pipe to @opipe, which is locked and has
+ * slots reserved for them.
+ */
+static unsigned int splice_private_to_pipe(struct pipe_inode_info *pipe,
+					   struct pipe_inode_info *opipe)
+{
+	unsigned int head = opipe->head, tail = pipe->tail;
+	unsigned int nr = pipe_buf_usage(pipe), i;
+
+	if (WARN_ON_ONCE(pipe_occupancy(head + nr, opipe->tail) >
+			 opipe->max_usage))
+		return 0;
+
+	for (i = 0; i < nr; i++) {
+		struct pipe_buffer *buf = pipe_buf(pipe, tail + i);
+
+		*pipe_buf(opipe, head + i) = *buf;
+		buf->ops = NULL;
+	}
+	pipe->tail = tail + nr;
+	opipe->head = head + nr;
+	return nr;
+}
+
+/*
+ * Fill @opipe from @in, which isn't a pipe. We reserve slots, read into the
+ * private pipe of the task without the pipe lock and move what was read.
+ */
+ssize_t splice_file_to_pipe(struct file *in, struct pipe_inode_info *opipe,
+			    loff_t *offset, size_t len, unsigned int flags)
 {
+	struct pipe_inode_info *pipe;
+	unsigned int reserved, max_usage, nr;
 	ssize_t ret;
 
+	pipe = splice_private_pipe();
+	if (unlikely(!pipe))
+		return -ENOMEM;
+	if (WARN_ON_ONCE(!pipe_is_empty(pipe)))
+		return -EINVAL;
+
 	pipe_lock(opipe);
 	ret = wait_for_space(opipe, flags);
+	if (ret) {
+		pipe_unlock(opipe);
+		return ret;
+	}
+	reserved = pipe_reserve(opipe, splice_read_slots(in, len));
+	pipe_unlock(opipe);
+
+	max_usage = pipe->max_usage;
+	ret = splice_private_pipe_size(pipe, reserved);
 	if (!ret)
-		ret = do_splice_read(in, offset, opipe, len, flags);
+		ret = do_splice_read(in, offset, pipe, len, flags);
+	pipe->max_usage = max_usage;
+
+	/*
+	 * Give the slots back and put in what was read no matter what happened.
+	 */
+	pipe_lock(opipe);
+	pipe_unreserve(opipe, reserved);
+	nr = splice_private_to_pipe(pipe, opipe);
+	/*
+	 * It came up short because the space ran out, even if a slot was left
+	 * for other tasks.
+	 */
+	if (nr == reserved && ret > 0 && (size_t)ret < len)
+		pipe_set_nospace(opipe);
+	pipe_end_reserve(opipe);
 	pipe_unlock(opipe);
-	if (ret > 0)
+
+	/* Nothing stays behind unless the reservation didn't hold. */
+	if (unlikely(!pipe_is_empty(pipe)))
+		splice_private_pipe_reset(pipe);
+	pipe->tail = pipe->head = 0;
+
+	if (nr)
 		wakeup_pipe_readers(opipe);
 	return ret;
 }

-- 
2.53.0

