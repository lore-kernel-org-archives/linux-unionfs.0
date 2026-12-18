Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621566;
	b=TvKhs1AQVIb1oIQyqrcIAn24OqE2Q7CtMbbkZByQcZX+uAIjhlUzSLjzuvX1mP5B8Bdt
	 KdwWIdNSTU4E+F9OSJq2I4HUxwpUfRuoZ74HCydabqHiGoVj70BKtumx8ZOVjpo+crMPg
	 bkwIX7ghp8BrHzUV/lUkz46EhzoXnXaGbC98KH/qxAOOHhCuIrilvivc5O65UPbLIsIf7
	 U7P2xPEp0DP8/xsQ3n5ba1+qL6VJfALJWBf8OYhO7d6W9TsvRpn0GMhKzpeslTHhhubPB
	 9UXOBEYakNrVl4+ITna2PrTjH6q6EEPC1YcWyVQTI6+m9M1fNGMq08B8GiP57WFbobA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621566;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=stKwTAOwzpZscE0+vDKbzjJDxwffaMs4vciVG4jEbq8=;
	b=RQl4KoeF/G8kRvQSdtadyNSCfZrC3/KVOhf0iyz62lkCh/Cqu3/XjKy7fUMam4rVLOuX
	 qYutDmZxGyAyUpTKEBjUyyh7Ep1+WwmplhafyvjDzkD7H9e3A/KNGtRb+AhllbrfE+ECb
	 YOXzvu1w0KNuUNvLlQ+CXJvw0sc7jo/jOlmA0Drygz9jpZDT2RTofTtNMewbXsNX0P3VE
	 m5YxO+Ovq3grnNmwyihAxT1BFTwbmIM0pjlYFDSJKtW9bX8iVjsSdxUr4VJuoyrgIQDIi
	 RG6JDL0EahZ7L5+XcMyW2yNrNTesS171H7VT92gbWwVmKgJG8vxmrgHeEJH3ODK032w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l2Zus6uK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A114606A33D;
	Fri, 18 Dec 2026 19:19:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l2Zus6uK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90C001F000E8;
	Fri, 18 Dec 2026 19:19:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621566;
	bh=stKwTAOwzpZscE0+vDKbzjJDxwffaMs4vciVG4jEbq8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=l2Zus6uK6iBXsvZeBhs9xf6CwbNy9r/9alo2uWM1njAhkVwVRokY39NA9YJ8Eyq3p
	 fE4T4YzpY6ZKrmNKOfxeIDG9IJSPspV5Tp4DM6il5a6N6E2joPiUtNwEadUsGkP7gQ
	 8fBxXPinTnHnT/ZJ8TI+m/K6ivKr+uUvRGEGx+MptLOYLHVo1b2/moDnMsr4rOSAc8
	 QJfbOCn7Iacex54Zby9pHz5rYzbQoC5CzpKPCk0wA8mHXiWJkYNsZNn+PK9ure8i7x
	 0WCiOF4SO/m9bhMyqSTmDBLYXMja+SNbx/GsNqNBzVtb7arkMu0DkvV5em7zPZDzL2
	 Cwco3rdeW144w==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:01 +0100
Subject: [PATCH RFC 03/83] net/smc: update splice_pending with the socket
 lock held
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-3-363587629cf2@kernel.org>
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
 "Christian Brauner (Amutable)" <brauner@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=2684; i=brauner@kernel.org;
 h=from:subject:message-id; bh=Nt3+w5wPTF1OmBVQ4kvQ034C+/YlylAFdEPrftJFbx0=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYai3FKQcUZLp8DozhuHn7zASuUqNPt9EjCgA
 MwY3ZukEHiJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGogAKCRCOsFbVPuyx
 LSJSEADfsdc2il7tM/GogHIkInMElexrwSITPjzvCc5921e5Glw75WLMk25nF+LKIkzt8xWkcvH
 qb0c3rQwwKjUdvs+CboCHlwZIBTPt3SYOgbT0x5CoDVrXFx+EmjWNuIzttDHzxyBiKzI6pvs56H
 tPFX9o9YUCJsoZ9NkGfpsusLxeHCOCTi3JCZj6plnYtwHtyHe2CCPXJHy/pdL/Krpv9NjXj+IOp
 /oUflp+qLLxnhXuXeqsy9dMwUdfUmDqNwPB9RgxnH67BMMY/c55Ji0P2tkH+8fUDf3D9Pff3HOg
 Qza6OzLzCBudQfTK827Ku6fotailkaSp/5JoHpFIzCwUJ0yagk3NisVDekOKFY1key+54fEGqJC
 BmNdtwvd7vj6VDzK1FOu+9cz47HvOK5kMvoi5cYjy0xoTO0bbvtycx7LIybX/YpfacRfqxe7R+A
 6KF2sKKIOgu36mLOo4tCvDuEEGNOjopsppqpngQYmhql5LGxs1nXSnfyD4AFgjNbHaov24wYvnN
 4XAg196Vnpzotw8/UcsX16xPrzvvoeY8n2EpK33tO3QF/OY96eTKBgXmuL1n1qOKn6pESCZKpv7
 ag7bM5Igo8wBmLC/bKjqB0HQ6u3fMB0DcMKc2YeXFAgRVmy53aynCe4H3x+HFOs5/vYX1MYXxaE
 hwaHfKrsVHnXLaQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

smc_rx_recvmsg() finds the place where the next splice() from the socket
starts by adding conn->splice_pending to the consumer cursor. Both are
read with the socket lock held. splice_pending counts the bytes that
were spliced into a pipe and that the pipe hasn't released yet and the
cursor only moves when it does.

In smc_rx_pipe_buf_release() we move the cursor with the socket lock
held but we only subtract from splice_pending after we've dropped the
lock. A splice() that gets the socket lock in between counts the
released bytes twice. It starts that many bytes too far into the receive
buffer and puts the wrong data into the pipe.

So subtract from splice_pending before we drop the socket lock. A recv()
that waits for the pipe is still woken after that.

Note that this can only be triggered with a second pipe. A buffer is
released with its pipe locked and a splice() into that pipe holds the
same lock. So only a task that splices from the socket into another pipe
gets the socket lock in between.

The selftests for splice() from a socket that are added in a later patch
have a case for this. One task splices 4 MiB from the socket into two
pipes in turn while another one reads them. Without this patch the
reader gets wrong data in 6 of 100 runs and in 24 of 24 with a sleep
after the socket lock is dropped. With this patch it gets the data that
was sent in 100 runs. This was tested over the SMC loopback device with
KASAN and lockdep. SMC-R wasn't tested.

Fixes: 9014db202cb7 ("smc: add support for splice()")
Cc: stable@vger.kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 net/smc/smc_rx.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/net/smc/smc_rx.c b/net/smc/smc_rx.c
index 63c178c10bf1..4fc91a42f973 100644
--- a/net/smc/smc_rx.c
+++ b/net/smc/smc_rx.c
@@ -118,6 +118,7 @@ static void smc_rx_pipe_buf_release(struct pipe_inode_info *pipe,
 	struct smc_connection *conn = &priv->smc->conn;
 	struct smc_sock *smc = priv->smc;
 	struct sock *sk = &smc->sk;
+	bool wake;
 
 	lock_sock(sk);
 	if (conn->freed) {
@@ -125,8 +126,14 @@ static void smc_rx_pipe_buf_release(struct pipe_inode_info *pipe,
 		goto out;
 	}
 	smc_rx_update_cons(smc, priv->len);
+	/*
+	 * smc_rx_recvmsg() adds splice_pending to the cursor to find where the
+	 * next splice starts so the two have to change under the same lock
+	 * hold.
+	 */
+	wake = atomic_sub_and_test(priv->len, &conn->splice_pending);
 	release_sock(sk);
-	if (atomic_sub_and_test(priv->len, &conn->splice_pending))
+	if (wake)
 		smc_rx_wake_up(sk);
 out:
 	kfree(priv);

-- 
2.53.0

