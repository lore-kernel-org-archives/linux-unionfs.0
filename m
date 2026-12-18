Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621551;
	b=FfTUAsHS5Z9wx+PKcYyRL5mHY9iKd6PsdpbmQNMGCfTNOdvW3kqXt5tFeBeKrf4kAJwf
	 4ukPKvqOTSwgfHWL71ND2jfYdxBk3u95pfWVHM/LHLoSElzTdWzNXe7TfwMZkb4mmSVt9
	 i4pLCYXXwU+nIsUUcLZlAqFNZy0MQ2z6xwRTziyuguWFy+snVZjmkEyk1yvYa1SlNEO+u
	 qf+daRi0GoR/b6ceKiTuuIMVGuhCfy64/QZRqjeC6X0C1tTZWrl+ZFB+a8DeDTyb0ZwHO
	 2jf6Toh4FNXikkqeS41Il93dSVzgtSnaKQtzZtzEf6F1mPKNosMHqazmq7+Fxi6nNDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621551;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=koil9vucSrg0ybO18f6HgBnmqpuHjVzS0XyZQWgiup0=;
	b=G9lPh0OY29QBTzn3oUpETxCG0oa+oe2pbraJSP2KLNXXRN5ONyosbt31JSSc9idVJeYV
	 jDhox9EK1fjHUt0ZZXCN5ufgJu/74TcMX7CoSwWcO6ZsK+88zPNCS9Y2Dtk3pJA8ft5f3
	 9AwpINIBVOhy3A8TFVp7QmFAu/jXiPT1CcG2/1/WPMAQLb8AEb27e8Vnhg6ZBILAKlAOW
	 ZRQhXvhakWT2Oka06NwqZbZcEbEwNde4DmiU8BiRtM1tA8qWCEU5Bbb7AMd2JZAVE90QG
	 6g6i6ZQEORzY8bIbg+3bC8yoCIEbsyaMsLMbPB5RDlKsg2b4ZgXtMm7HkmA2YFbGcmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AazJID61;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 714A4606A339;
	Fri, 18 Dec 2026 19:19:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AazJID61
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C0291F000DB;
	Fri, 18 Dec 2026 19:19:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621551;
	bh=koil9vucSrg0ybO18f6HgBnmqpuHjVzS0XyZQWgiup0=;
	h=From:Subject:Date:To:Cc;
	b=AazJID614wHxVmSgv3yA6XGRL73mu4mhScY0LwrTkEU01VwxmZVcmKO9vpXnPfOda
	 CTFAgDNq9ZYdYQ8a4MWB/c0UCr8ZBgW/AWUHKSh3I7j0x/U5m2TtciFCOH1IPv81sJ
	 bi2JGAmCtdPi3X5Z44ntpwzYyZl2qugSPnvzyL844l+jhZ1V0ZzMplRjDMdtnUZfx5
	 DtYWy2pgbRi9zJoTId7ebDVQb9vLJS5JvWSP4FwdExC2cbOFQguu+8U3ywGkg5hP8O
	 w7uFIixI7lXKugmWVf0iRYdcFr9SbU/3na3fuokjYIuL3hqDwGBl+kMsDvDH8f/DSD
	 YxgjRDDAYA79Q==
From: Christian Brauner <brauner@kernel.org>
Subject: [PATCH RFC 00/83] pipe: don't sleep with the pipe locked
Date: Fri, 18 Dec 2026 20:15:58 +0100
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/zXNwQ6CMBAE0F8he3YbqYlWryZ+gFfjoa0LrEBpW
 lASwr9LUY8zmcybIFJginDKJgj04sidW0K+ycBW2pWE/FgyyK3c5zJX+O5CjZ49YTv0NGJDJZu
 GMHp2TWdr3JE6aDpaZQoFy40PVPC4Eje4Xs5w/5ZxME+yfTpPM6MjoQna2SpViRGJESsjfoz4M
 yLtYZ4/G5ncqcEAAAA=
X-Change-ID: 20261218-work-pipe-mutex-legible-spinlock-3e87ae9c8bf8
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
 "Christian Brauner (Amutable)" <brauner@kernel.org>, stable@vger.kernel.org, 
 syzbot+1f49e6ed8370198296d4@syzkaller.appspotmail.com, 
 =?utf-8?q?Ahelenia_Ziemia=C5=84ska?= <nabijaczleweli@nabijaczleweli.xyz>, 
 Kir Kolyshkin <kolyshkin@gmail.com>, 
 syzbot+002fb7b2d0bc53bf7e75@syzkaller.appspotmail.com
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=20010; i=brauner@kernel.org;
 h=from:subject:message-id; bh=8XToG5wvErbsx2UUnoW0iFDZCgZvoL5YXe/6KTECfEQ=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYad9P+8gusgNmiEZtpv9y3ZqtCjpNrWx27Uf
 47xK929HY2JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGnQAKCRCOsFbVPuyx
 LVn7EAC71TQFiOloRLnTqHFLVgJPm+JvlO26CMpDYQmtCZADQxmamWoXGi7c2RfYCCe5PstVEOB
 sj3kNseIftvWu5Wmhr4ufx2QkCVwgUA80q79DFFCqaUFox7KbcVHYlRdlUzlHTgQmmNo+5AQCVn
 XBZVvyXxo5LO3rWZQi8tNLYA4Tsq76FwWPs041hJG2b23v+bVe+p0bUtV4oIVGXC6odDAGWE1HB
 glbG5XEfxTardG465b4TWcywa41cesrEKeflwCmiCaXmdOCCTBr/u7b+fFSJyLccpZdNz5Tsrwj
 h5NLIF2qF9CdpiIlEX8GQFlygoxxqGTMDwxe/0Ni1iy4Y2ok09R3uj/ZHbfl9SQvKX4WaS7ooWI
 1tLbxi32cKKiRna9zOwu8dWqxFC5UIDHxR3dKvNrU0oYEB+e3cKtM3nK1u1EG79ke6xLsIUzorT
 DXbddu8lrIZF1VRoijqDuCl100GyAaqQEvfG86PJuNBVthfy/tiq+8DmhXQiuMKfrcF8Z+YucyH
 ZPUd7VGYHkKWa4lLtoQCCwDS1qXmbZHVaQWi81XOQvv1FMP2QSQrvlkIVInKhbY99fYzBvqm1SS
 oTpyWTI7FkR9mMM1lVvvyDfaJ6Uhv9dE+iaPxPekdoGGwSObFSwtH0V3BfLzXH1JX6oiFgAGeBo
 DfIRZOtbVhDwwtw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Hey, I've been working on this for a rather long-ish time as Linus
knows. I've discussed this briefly with off-list and here's the RFC for
this work. TL;DR splice is fscked. It used to be annoying, and it's
becoming more of a problem now. So let's do something about it. Kill the
pipe mutex, kill page faults under the mutex and turn the pipe lock into
a spinlock. The gist is: page faults under locks generally suck.

I'm neither a pipe nor a splice() expert so I sat on this "design" for
a bit. I performance tested for a really long time to see whether this
is doable. It seems it is. If there are better approaches I've missed
let's hear them. I assume I made obvious design gaffes. Given the legacy
we carry here I'd not be surprised if the end result is "we can't do
this". But let's see.

This obviously wouldn't have been tried without the use of LLMs to be
able to model check a bunch of the decisions and run countless
experiments here.

But anyway, I'm really done burning my fingers on this and I think it's
at least worth throwing it out there.

TL;DR:
                                              session 1     session 2
  8 and 256 processes on one pipe, 1 byte     +71%, +104%   +62%, +115%
  8 and 256 threads on one pipe, 1 byte       +58%, +85%    +60%, +84%
  8 and 256 processes on one pipe, 4 KiB      +38%, +29%    +36%, +43%
  8 and 256 threads on one pipe, 4 KiB        +38%, +29%    +40%, +47%
  a jobserver, 8 and 32 reader processes      +60%, +35%    +52%, +39%
  a jobserver, 8 and 32 reader threads        +52%, +37%    +57%, +37%
  vmsplice() next to 2 and 8 writers that
    sleep for space                           +17%, +27%    +16%, +27%
  128 KiB writes into a default pipe          +14%          +14%
  small writes of 1 and 100 bytes             +8%, +11%     +10%, +9%
  Python's os.read() of 4 KiB                 +9%           +10%

(I have more perf running.)

- The pipe mutex is dead.

- IOCB_NOWAIT works with splice in general O_NONBLOCK with pipes
  actually works now

- Nothing sleeps with the pipe locked anymore. No ->splice_read() into a
  pipe, no ->write_iter() or sock_sendmsg() out of one, no page faults,
  no allocations that block and no ->release() that sleeps. And then the
  pipe lock becomes a spinlock.

- Tasks that wait for a pipe can be killed and frozen again. A task that
  only wants to exit doesn't wait behind a sendfile() from an idle
  socket anymore (cf. [1]).

- A page fault on memory that is backed by a stuck FUSE server doesn't
  block every other user of the pipe anymore.

- An SMC deadlock that's in mainline today is gone and so is the lock
  cycle through kernfs and autofs that syzbot found.

- Many tasks on one pipe get up to twice as fast: +58% to +104% with
  1-byte messages, +35% to +60% for a jobserver, +7% to +16% for
  hackbench with pipes and +16% for lmbench's pipe bandwidth.

- Tasks that sleep behind a claim are woken in the order in which they
  came and none of them can be starved. That rule is checked with a TLA+
  model.

- Five fixes for bugs in the splice() of SMC that are in mainline today.
  They come first so they can go to stable on their own.

- New selftests for splice() from sockets and files and out of pipes,
  tee() and vmsplice(), concurrent users, FUSE servers that don't
  answer, page faults, the limits of a user, the bounds of a lock hold
  and page allocations that fail.

Currently, the pipe lock is a mutex and a lot of things sleep with it
held. splice() and sendfile() into a pipe call ->splice_read() with the
pipe locked and a socket, a tty or /dev/fuse waits there for as long as
it likes. A splice() out of a pipe calls ->write_iter() and
sock_sendmsg() with the pipe locked. read() and write() take page faults
on their memory with the pipe locked and with a mapping of a FUSE file
that takes as long as the server likes.

write() and F_SETPIPE_SZ allocate with the pipe locked and get throttled
by memory.high right there. And releasing an smc buffer takes the socket
lock.

All other tasks that want the pipe sleep on the pipe lock for that long:
readers, writers, open() of a fifo, close() and so exit(). None of them
takes signals. They can't be stopped and their cgroup can't be frozen. A
task that only wanted to exit couldn't do that for as long as someone
else waited in a sendfile() from an idle socket into its pipe (cf. [1]).
And because a splice() puts the pipe lock outside of everything that
->write_iter() takes syzbot found a lock cycle through kernfs and
autofs.

With SMC it isn't only waiting. SMC puts the pages of its receive buffer
into the pipe and the sender only gets that space back when the pipe is
read. So if one task splices from an SMC socket into a pipe and another
one reads the pipe, the splice() waits for data with the pipe locked,
the sender waits for space in the receive buffer and the reader that
would make that space waits for the pipe lock. Only SO_RCVTIMEO, a
signal or the peer closing the connection gets them out of that. I only
found it because the selftest for it got stuck: with its tasks on one
CPU that's 440 of 440 runs without this series and none of 100 with it.

With this series nothing sleeps with the pipe locked anymore. Tasks that
share a pipe get a lot faster with that. Against mainline, in two
sessions on the same machine:

                                              session 1     session 2
  8 and 256 processes on one pipe, 1 byte     +71%, +104%   +62%, +115%
  8 and 256 threads on one pipe, 1 byte       +58%, +85%    +60%, +84%
  8 and 256 processes on one pipe, 4 KiB      +38%, +29%    +36%, +43%
  8 and 256 threads on one pipe, 4 KiB        +38%, +29%    +40%, +47%
  a jobserver, 8 and 32 reader processes      +60%, +35%    +52%, +39%
  a jobserver, 8 and 32 reader threads        +52%, +37%    +57%, +37%
  vmsplice() next to 2 and 8 writers that
    sleep for space                           +17%, +27%    +16%, +27%
  128 KiB writes into a default pipe          +14%          +14%
  small writes of 1 and 100 bytes             +8%, +11%     +10%, +9%
  Python's os.read() of 4 KiB                 +9%           +10%

That's a machine with two EPYC 9965, so 384 cores, with 5 boots per
kernel. Mainline at 55b53566aca7 was measured twice, the second time
with its code moved by 32 bytes, and what the two differ by is the noise
of a case. A case is only in the table if it's beyond that noise and no
boot of the one kernel overlaps with a boot of the other, in both
sessions. The first session ran this version and the second one ran the
last three fixes as prototypes. Cases whose boots fall on two levels
move a lot between sessions and aren't in it, e.g., 128 processes with
1 byte are 52% and 157% faster.

Of the 89 cases of the first session 32 are faster, 51 are level and 6
are slower. Python's os.read() of 1 MiB is 5% faster and its
subprocess.run() is level.

What the kernel test robot runs for pipes, measured with the series
before the last of the three fixes on that machine and on one with two
EPYC 7763:

                                              EPYC 9965     EPYC 7763
  hackbench with pipes, up to one task
    per CPU                                   +7 to +8%     +11 to +16%
  stress-ng's pipeherd at full load           +14%          +17%
  lmbench's pipe bandwidth                    +16%          level
  lmbench's pipe latency                      +2%           +2%
  stress-ng's poll                            +3%           +3%

Everything comes from pipe-bench which is also on github, e.g.:

  ./pipe-bench columns sessions/2026-12-18-epyc-9965-r40.toml

The series does it like this:

(1) A splice() into a pipe reserves the slots that it can fill, drops
    the pipe lock and reads into the private pipe of the task. Then it
    moves the buffers over. What it read always fits and nothing has to
    be read twice.

(2) A consumer that writes the pipe out to a file or a socket claims the
    buffers at the tail and drops the pipe lock for the write. Others
    treat a claimed tail like an empty pipe. The tasks that sleep behind
    a claim are woken in the order in which they came and a task that
    was woken only loses the tail to one more claim.

(3) read() and write() copy with page faults disabled. If the memory
    isn't there they go on with a claim or a reservation and copy
    without the pipe lock. A write that fits still goes in as a whole. A
    caller that brings new memory with every call skips the copy with
    the pipe locked after two calls.

(4) Allocations happen before the pipe is locked or don't sleep and the
    page pool of a pipe isn't trimmed while a task sleeps for space.
    ->release() isn't allowed to sleep anymore. The one of SMC was the
    only one that did and it leaves what needs the socket lock to a work
    item now.

(5) What one lock hold copies and walks is bounded.

(6) The pipe lock becomes a spinlock, struct pipe_inode_info is
    reordered for it and Documentation/filesystems/splice.rst says how
    pipes are locked now.

Some of the patches at the start make sense on their own. The first five
fix bugs in the splice() of SMC that I ran into on the way. It looks at
the buffers of a connection that was freed, it reuses a receive buffer
that a pipe still points into and its accounting goes wrong with two
tasks, with two pipes and when a splice() wraps around the end of the
receive buffer. The seventh one fixes a bug in FUSE: a splice() into
/dev/fuse never woke the writers of the pipe. They're all marked for
stable.

For pipe users and splice this means:

- Nothing waits on the pipe lock for a page fault, a slow file, a socket
  or a FUSE server anymore. The pipe can be opened, polled, read,
  written and closed while a splice() waits. The tasks that wait take
  signals and can be stopped and frozen.

- A splice() or a write() that copies without the pipe lock reserves the
  space that it needs. Other writers see that space as taken. They wait
  for space or get -EAGAIN. A reader that doesn't block gets -EAGAIN
  while a claim is in the way. Before they all slept on the pipe lock,
  O_NONBLOCK or not.

- A reservation leaves a slot for each task that sleeps for space, up to
  half of what is free. A task that doesn't sleep gets none and has to
  be faster than the next reservation. That includes every write through
  io_uring.

- If the last reader goes away while a splice() into the pipe waits for
  its source the data that comes in afterwards still goes into the pipe.
  The next call fails with -EPIPE.

- A read() that waits for a claim is restarted after a signal, with
  SA_RESTART or without. So a signal without SA_RESTART doesn't end such
  a read() anymore if the claim takes all of the data. aio and io_uring
  can't restart it and get -EINTR.

- One call takes or adds up to 256 buffers on a pipe that has more
  slots. tee() and splice() between two pipes, a splice() into a pipe
  and a vmsplice() return a short count there and a write() of more than
  256 pages goes into such a pipe in pieces of 256 pages.

- F_SETPIPE_SZ waits for claims and reservations that are in its way and
  immediately fails with -EBUSY for O_NONBLOCK.

- RWF_NOWAIT works on a pipe that splice() or vmsplice() was used on.

- sendfile() between two files works for a user at
  fs.pipe-user-pages-hard as the private pipe of a task isn't charged to
  the user anymore.

- Notifications can't be posted to a watch queue from softirq context
  anymore. The keyring code is the only user and posts from process
  context.

- A page that read() or write() touches for the first time takes two
  page faults now. The first one is in the copy with page faults
  disabled. A caller that does that with every call stops trying that
  copy after two calls. More on that below.

The pipe gets its own spinlock. The copies from and to user memory are
done under it with page faults disabled, a bounded amount per lock hold,
and they are done again without the lock if the memory isn't there.

What copying with page faults disabled costs everyone else is the first
touch above. What we get for it is in the improvements at the top.

[1]: https://lore.kernel.org/r/20250122020850.2175427-1-kolyshkin@gmail.com

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
Christian Brauner (83):
      net/smc: don't look at the buffers of a connection that was freed
      net/smc: don't reuse a receive buffer that a pipe still points into
      net/smc: update splice_pending with the socket lock held
      net/smc: account for the first chunk if the second fails
      net/smc: handle spliced data that is released out of order
      pipe: annotate racy checks
      fuse: wake up writers after taking a reply out of the pipe
      pipe: add pipe_is_{empty,full}_lockless()
      virtio_console: don't wait for the host with the pipe locked
      net/smc: don't take the socket lock when a pipe buffer is released
      splice: use splice_from_pipe_next() in splice_to_socket()
      pipe: don't needlessly zero the page arrays of the pool
      pipe: don't request a full page when less is left to copy
      pipe: top up the page pool when a write has waited for space
      pipe: add fs/pipe.h header
      pipe: add pipe_double_unlock()
      pipe: add __pipe_lock() and __pipe_unlock()
      splice: add helpers for the private pipe of a task
      pipe: add pipe_is_private()
      splice: use wait_for_space() in opipe_prep()
      splice: add splice_lock_pipes()
      pipe: put pseudo_edgetrigger into pipe->flags
      pipe: move the count of the page pool before its pages
      pipe: look for readers when a write starts and after it has waited
      splice: don't call cond_resched() with the pipe locked
      pipe: don't charge the private pipe of a task to its user
      pipe: keep head and tail when the ring is resized
      pipe: let a splice reserve slots in a pipe
      pipe: tell tasks that ran out of space when a reservation ends
      pipe: leave a slot for each task that waits for space
      pipe: don't trim the page pool while a task waits for space
      splice: don't fault with the pipe locked in vmsplice_to_pipe()
      splice: read into the private pipe when filling a pipe from a file
      splice: exchange the rings when filling an empty pipe from a file
      pipe: add pipe_has_data()
      pipe: let a consumer claim the buffers at the tail
      fuse: wait for a claim on the pipe to go away
      splice: don't hold the pipe lock across ->write_iter()
      splice: add __pipe_consume_claimed()
      splice: don't hold the pipe lock across sock_sendmsg()
      splice: update comments about the pipe lock
      pipe: add struct pipe_read_state
      pipe: add anon_pipe_consume()
      pipe: add anon_pipe_read_loss()
      pipe: don't take page faults with the pipe locked when reading
      splice: don't fault with the pipe locked in vmsplice_to_user()
      pipe: add anon_pipe_buf_init()
      pipe: add the buffers of a write once per lock hold
      pipe: add struct pipe_write_state
      pipe: add anon_pipe_merge_buf()
      pipe: don't take page faults with the pipe locked when writing
      pipe: don't sleep for pages with the pipe locked when writing
      pipe: add pipe_buf_try_confirm()
      pipe: confirm buffers without the pipe lock when reading
      splice: add splice_batch_fill()
      splice: confirm buffers without the pipe lock
      pipe: allocate the ring of F_SETPIPE_SZ without the pipe lock
      pipe: serialize pipe_fasync() with the inode lock
      splice: don't grow iter_file_splice_write()'s vector
      fuse: allocate the buffers of a splice without the pipe lock
      virtio_console: allocate before the pipe is locked in splice_write
      watch_queue: allocate before locking the pipe in watch_queue_set_size()
      pipe: don't allow ->release() to sleep
      pipe: bound what is copied under one lock hold
      pipe: bound how many buffers one lock hold walks
      fuse: claim the buffers of a reply instead of taking them out first
      pipe: turn the pipe lock into a spinlock
      watch_queue: post notifications with the pipe locked
      pipe: reorder struct pipe_inode_info for the spinlock
      pipe: skip the copy with the pipe locked if it keeps failing
      splice: don't clear FMODE_NOWAIT on pipes
      Documentation: document how pipes are locked
      selftests/splice: test splice() from a socket into a pipe
      selftests/splice: test splice() from a file into a pipe
      selftests/splice: test splice() out of a pipe, tee() and vmsplice()
      selftests/pipe: test using a pipe while a splice() waits
      selftests/pipe: test page faults on the memory used for pipe I/O
      selftests/pipe: test data integrity with concurrent users
      selftests/pipe: test with a FUSE server that doesn't answer
      selftests/pipe: test the limits on the pipes of a user
      selftests/pipe: test the bounds of a lock hold
      selftests/pipe: test splicing big replies into /dev/fuse
      selftests/pipe: test a write() whose page allocations fail

 Documentation/filesystems/splice.rst             |  248 +++
 drivers/char/virtio_console.c                    |   66 +-
 fs/coredump.c                                    |    2 +-
 fs/fuse/dev.c                                    |   93 +-
 fs/overlayfs/file.c                              |    6 +-
 fs/pipe.c                                        | 1881 ++++++++++++++----
 fs/pipe.h                                        |  115 ++
 fs/splice.c                                      | 1244 ++++++++----
 include/linux/pipe_fs_i.h                        |  180 +-
 include/linux/splice.h                           |    1 +
 kernel/watch_queue.c                             |   84 +-
 net/smc/af_smc.c                                 |    1 +
 net/smc/smc.h                                    |    8 +
 net/smc/smc_cdc.c                                |    4 +-
 net/smc/smc_core.c                               |   58 +-
 net/smc/smc_diag.c                               |   18 +-
 net/smc/smc_rx.c                                 |  129 +-
 net/smc/smc_rx.h                                 |    1 +
 tools/testing/selftests/pipe/.gitignore          |    7 +
 tools/testing/selftests/pipe/Makefile            |    9 +-
 tools/testing/selftests/pipe/config              |   16 +
 tools/testing/selftests/pipe/fuse_stall.h        |  345 ++++
 tools/testing/selftests/pipe/pipe_alloc_fail.c   |  397 ++++
 tools/testing/selftests/pipe/pipe_fault.c        | 2015 ++++++++++++++++++++
 tools/testing/selftests/pipe/pipe_fuse.c         | 2195 ++++++++++++++++++++++
 tools/testing/selftests/pipe/pipe_hold.c         |  446 +++++
 tools/testing/selftests/pipe/pipe_integrity.c    |  636 +++++++
 tools/testing/selftests/pipe/pipe_splice_users.c | 2039 ++++++++++++++++++++
 tools/testing/selftests/pipe/pipe_user_limits.c  |  257 +++
 tools/testing/selftests/pipe/pipe_util.h         |  325 ++++
 tools/testing/selftests/splice/.gitignore        |    3 +
 tools/testing/selftests/splice/Makefile          |    4 +
 tools/testing/selftests/splice/config            |   16 +
 tools/testing/selftests/splice/settings          |    2 +-
 tools/testing/selftests/splice/splice_file.c     |  399 ++++
 tools/testing/selftests/splice/splice_sink.c     |  849 +++++++++
 tools/testing/selftests/splice/splice_socket.c   | 1576 ++++++++++++++++
 37 files changed, 14829 insertions(+), 846 deletions(-)
---
base-commit: 55b53566aca7ffffa2b0447ffc02e6b1dabca634
change-id: 20261218-work-pipe-mutex-legible-spinlock-3e87ae9c8bf8

