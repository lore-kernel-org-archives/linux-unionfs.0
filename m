Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621581;
	b=IPyMpieyEzUdZy0syEU+8VXGdXCJt96Ntw9TNdFkM0OpwPvgsmZEcOqAhbhb8fVOnesM
	 8KW5JZXQRlvkFDSIZ6LM8kWaC0rCTwjJZKX4Fsm8/MBQP9vJeIcUZDREUOnd/HKEnucJM
	 mCx4j8vzK5hwZueSfSxZTl8E2vjLSndes1UQ9mGIMY/le0qink+mnpStDP+RbZwvJvVVX
	 Qd6XmD35hSNVDN49aawwghZAvlRlBkZ7IWFrQPQ/Ctm7LCXMHTIT+/yovLKG7d0sgYgiC
	 QM3XyzUDlAS56MUwL5877po1Xem8oxXO3YA29MJTlUp1ad3KZHM+1STxUNr6km0vinw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621581;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=HS3O8LNm4aeW+iq8cdo4B8mWoYtSwzblZYJwwHpNing=;
	b=Yck4dogKUUbYAIh3Ri8j5YyXWGftzN8O5PHtFM+T4ZMygjSH7T/wj+XFK/c+Kl5lh+Ha
	 /fXKRaV52qAh7GHMbWGDAPRqkI/mDlSdWkCUI+V2A9hGBAyAkQA3N+xhTCYTM7YTrpsR8
	 PJRfdDmKUBhKPNs2cdWxXxJJpzjlRB5QvooT8kDfXHIRvMIMb4BS6zVXGvoOrP38lKWjx
	 xPBqclxiRMgwj46ZWxRN8M+KIOwBtfnHtnJwC2Mq7TYLQJ+9lLtEkI87n/eOQ6TnbiqE8
	 47g9VfDAa2tRF1xaMMUw7QFNwep9cLiKkrjCzWRCR8NGoS/NEHwmPGBqcaAwyFEJLvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KVV8puQM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B1CC60A260F;
	Fri, 18 Dec 2026 19:19:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KVV8puQM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81FA21F00AE8;
	Fri, 18 Dec 2026 19:19:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621580;
	bh=HS3O8LNm4aeW+iq8cdo4B8mWoYtSwzblZYJwwHpNing=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=KVV8puQMG9KZIFhKhw2S8hHk5qnAD5HQvrQgeBWlrF8AOcQnyzG5wapaf/aE+3lw+
	 9S5W8RNP42ixL3T7ncHOFLRZC142J1bjaFfkbOaNXHTY5pC8sJxVxJt+RlRt8+lVPl
	 nUUO5gwHeDRWfs3SwEtoVneQA8NnF1KyRCvBNFjSlWJXw1s+gcuGYXuwUaXcJSdHpC
	 AbeVAgbeSfxwQ2kxizSlPQCzFfpxtLd1BzjGblyMYA8SxjviFTnsp0/YEHfmtM79g9
	 8gTAYh33tzk5jBAc4QxVpdwSBpNbgcw3HVNkN1iaRQnmJ/d6xxU9p3Z2GN7mDNYt/h
	 a8M59HGcl6Ipw==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:04 +0100
Subject: [PATCH RFC 06/83] pipe: annotate racy checks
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-6-363587629cf2@kernel.org>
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
 syzbot+1f49e6ed8370198296d4@syzkaller.appspotmail.com
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=2211; i=brauner@kernel.org;
 h=from:subject:message-id; bh=7xWbycVdaQ+kkEUSjVpBIO09U3iOViHlciUNyH2wICY=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYaneWB0OTFbpyLx1S0Ro7LrF2eXYtOrJUJiV
 Owemx0mpeWJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGpwAKCRCOsFbVPuyx
 LSH6D/0XVOvZbJ5WD7l8ULYybNs99basBBmD9Uh7Ej3akI3uIgs5Lwz7Y91kqZqXfZAgak+qBVp
 MsW2gtRvhHMbiOGnad+vhOeDex/8Kz6WfjPJP7WUwv14zSUOantOrmAShzR+IjmC8TSRL1novML
 DeIpOpcHx6g+LJUSdiVtSsRvV/x6htL50nTr7aToQGCBR9fRjZbGf2TRPMvBKcrNQjwunOfEYQ/
 dstZMAORRjT1OOfTDl5XQ1mxLol1Ve2+EP5PoBjVsekUAVVRJAgNBUdQA7HwNTwjhaoELw9XdC0
 0LNpmZV/Ylrh2CoEkMT+6bahF38w5YdClX/PaMlPakru1WQT5pjaAGPU7pIZ6FZkr+l+gNVtzae
 YxYcuOcNdVzZIjdZ2tMBljXFXQNGC43i5dc2oUF646Lz+P8dtK2RoH9tWHduRuvidQPF5CvzD/1
 5N856E9wiCzqsFSD8woJS6BTM8HLa1HyqXgUj3wHDqCDHdBZXn2/OwNDTWd2uP9NlT9sgQ2ko2u
 N/Keae3z0lih6ILo5fQvU35A+40UwL5Wf+2eXPCwKnfWVOWuZcJ1ok7CGrsS5oZNlYFG9jKFmZK
 7L9+qaDzOK1kI4QAegYik5+5j8XGNl6vmiTk7upF5LdT6GOAh4YyXjjsjIkawEI0gM7fxZeGGfl
 yVY7lbCE2A5baeQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

pipe_poll() checks pipe->readers, pipe->writers, pipe->w_counter and
pipe->max_usage without holding the pipe lock. wait_for_dump_helpers()
does the same with pipe->readers while it waits for the usermode helper
to close its end of the pipe. That's fine as both check again once
they're woken. Annotate these races by using READ_ONCE() like
pipe_readable() and pipe_writable() already do.

Reported-by: syzbot+1f49e6ed8370198296d4@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/r/0000000000001d314b061fc9d5c1@google.com
Link: https://lore.kernel.org/r/20220308025820.2077261-1-lv.ruyi@zte.com.cn
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/coredump.c | 2 +-
 fs/pipe.c     | 7 ++++---
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/fs/coredump.c b/fs/coredump.c
index 82ef9d115999..f3d7f2b58402 100644
--- a/fs/coredump.c
+++ b/fs/coredump.c
@@ -607,7 +607,7 @@ static void wait_for_dump_helpers(struct file *file)
 	 * We actually want wait_event_freezable() but then we need
 	 * to clear TIF_SIGPENDING and improve dump_interrupted().
 	 */
-	wait_event_interruptible(pipe->rd_wait, pipe->readers == 1);
+	wait_event_interruptible(pipe->rd_wait, READ_ONCE(pipe->readers) == 1);
 
 	pipe_lock(pipe);
 	pipe->readers--;
diff --git a/fs/pipe.c b/fs/pipe.c
index 4c1122597a3c..b5eea3a991c9 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -728,18 +728,19 @@ pipe_poll(struct file *filp, poll_table *wait)
 	if (filp->f_mode & FMODE_READ) {
 		if (!pipe_empty(idx.head, idx.tail))
 			mask |= EPOLLIN | EPOLLRDNORM;
-		if (!pipe->writers && filp->f_pipe != pipe->w_counter)
+		if (!READ_ONCE(pipe->writers) &&
+		    filp->f_pipe != READ_ONCE(pipe->w_counter))
 			mask |= EPOLLHUP;
 	}
 
 	if (filp->f_mode & FMODE_WRITE) {
-		if (!pipe_full(idx.head, idx.tail, pipe->max_usage))
+		if (!pipe_full(idx.head, idx.tail, READ_ONCE(pipe->max_usage)))
 			mask |= EPOLLOUT | EPOLLWRNORM;
 		/*
 		 * Most Unices do not set EPOLLERR for FIFOs but on Linux they
 		 * behave exactly like pipes for poll().
 		 */
-		if (!pipe->readers)
+		if (!READ_ONCE(pipe->readers))
 			mask |= EPOLLERR;
 	}
 

-- 
2.53.0

