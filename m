Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621556;
	b=WmgdDvYAd+OUSLk1xJ1rERfZhtAEmEvKzRBelJSu/5HtaU2IQGwSwLy7+A4Q8+MUCnEW
	 ZhtJwXMD079BKmuJZJ9TV0OLby6DYbR7SIWxc4nDyRqhi5SlSzGnd/GRiFghcukKyevku
	 eTDUH3nPaZeP7JzRaTWPgMC3jh3Bkqb+Wie7XdnmXv7vJDtWmzLGCDQzxz4MoZxESIZCE
	 BvGvYUgNWkydwfKinw4Ek6Q4mmvWvPIYDHct1G/Oq2SRjVsU3JT4F3bJw/VisCnO9hlIy
	 8EsZqe+lSXI6igOIjVddkhPG0KeCjjaS6aN1FzHWVRMQbhJgJDQO+7d6ZSrwX/95y/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621556;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=C+asZEmRnlyQp2kV6n2aoxAKAyzIPPEtEF1ZkInvj0M=;
	b=0oI1ZCjiUzfVuyRSIjlDU9OfAKmwb+LPed4MV8PegdTqVKQTfbnCEL+OCYAj2FdfJNdh
	 IWFTkou/gcpBosRPIoN7+z1s85M8AAbauxXQ07Vlf3gQsv1myZ+7mwO5ocgQqXgTSaGZB
	 NKTyNoLQuXfNsnsHJr/BUHLW58jom2K3j1AF7gNq2Byd7slj0v0OGyYDsPz04GKvwjTve
	 1D65K3y35rTdXxwsS/Dy4ZFI7yu9D4/nCqBHe7cPcU/HJrt1Kr9JthDXs+TUZUiN7FTDp
	 WcecrJSOzcVlB4AcMjlfA7ejEXAT6HgWbydCeY3Gkd8aa/Ys2+FMm5JeP/T6CRdlpTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VkJ71Ql+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B78D606A337;
	Fri, 18 Dec 2026 19:19:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VkJ71Ql+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EC8C1F000DA;
	Fri, 18 Dec 2026 19:19:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621556;
	bh=C+asZEmRnlyQp2kV6n2aoxAKAyzIPPEtEF1ZkInvj0M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=VkJ71Ql+e+wP2GsVBSrd6inv5mMgaOMXBvLTGWUM4GurJzTzSdtxyVRR/1PZ4vS4W
	 S9Vz0+zU4y1GrbxF7hSgFjQPoJC2QBOnIuSzPXUknIgkcwSA+ybBP4zdbZVXHh38w3
	 sG+JQ2ApBxlDKsXUMZ2612IIvpXRUZ/7/jJIAzYd09in7DtKc8EwpP3m49TfKNioUg
	 921tQpg6xPeOXP00jDq2oKgtSQoL6CI7QKCipMxHaOADlsno0WrbwVLm9VuDjt4Lpz
	 vvaJHRT/GnylHkprn4h/Y3JNrSehTUV14r/A0r4GAtv63dPEnscmbWJScaD5xVslZk
	 fOWpiwzOGGJEw==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:15:59 +0100
Subject: [PATCH RFC 01/83] net/smc: don't look at the buffers of a
 connection that was freed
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-1-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5229; i=brauner@kernel.org;
 h=from:subject:message-id; bh=matwArYUoB+rxUphU6ZuQd6Fk7X+kRKC4MV6jwtXsyo=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYaf1JERmveBfkyZvEFgamSWQ4vYvkzfOcaHd
 yE2t83THhCJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGnwAKCRCOsFbVPuyx
 LcuZD/4nuNhB+/KjVHrwH/aydZW376Pfrs5US7x0tvXr69PRTSvqv/5Ybw18tAeFzOF5h3HY7Ep
 QoK64gLpDkO25SjR9uH+TlGJmG71XBkyVt515te0MiUfHGWP3uyj5yGLDd8A4Is3Cp50X0AeK8a
 8xfBdZaNmf4Sf+LYqHLsWl09/fVS15RhDJYfzqpl1J/dkttKCwWvSVewiD7dv+W6g1FhCADeStb
 8gjiRVmqLOkfzF0PZEz6MMHpomu3GQCPg71Aop+RJsW4ER67jxX5x8G9ilqd//jugMSykP4z4ko
 /3Sex+TWcYd2C1GKhQby2mFM40POIie6bM8ZOz6Dh6Ln1R0YDEscmmU3JlzT68iyp8EVzjOzGAL
 a3DcJHiA3dcCRftAoZizdrN/Y6VmDyqAhJHvJNNFkye+hHCIPG42QCId/EUfEUQSPyfnN0WO0pC
 UuOk0Lbvng+DV1gXepK/KxpmL4y9fFLkw0TLTdGGGniZH2Z4BrKMiTv+eDNICQNV2+8W+ggYGlQ
 40/MBFyCMRdSCHAIY3tTWSksQF90brOXVvS0IIQzb2G16WgZy0szpqbWAOqIdAsOtllnZZuyHW0
 l/yk8uQ3IVjWmViXdV7hCo+SUZB00q3K5DMivPIToxRouig7DRBMrRZI+ln8jBzCi/2ja3ZUvtv
 4FwgAwqmvS/814A==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

smc_conn_free() gives the buffers of a connection back to the link group
or frees them if their registration failed. It is called with the socket
lock held. Two readers of conn->rmb_desc don't take the socket lock:

- smc_cdc_msg_recv() processes a CDC message of the peer with only the
  spinlock of the socket held. This doesn't protect against a task that
  holds the socket lock. If a CDC message for the connection comes in
  while it is freed smc_cdc_msg_recv_action() still reads the length of
  the receive buffer and the urgent byte through conn->rmb_desc.
- __smc_diag_dump() walks the sockets with the lock of the hash table
  held and reads the sizes of both buffers and the token of the receive
  buffer for a netlink dump.

Both can end up with a descriptor that was freed or with a buffer that
already belongs to the next connection.

Set conn->freed with the spinlock of the socket held before any buffer
is given back and let both readers check it under that spinlock. A
reader that got the spinlock first is done before smc_conn_free() goes
on and any later one doesn't look at the buffers anymore. We can't
sleep with the lock of the hash table held so the dump couldn't take the
socket lock anyway.

We don't need more than that for the tasklet of SMC-D. smc_conn_free()
prevents the device from scheduling it and waits for it with
tasklet_kill() before it gives the buffers back.

I noticed this while looking at what happens to a receive buffer when
its connection is freed. I don't have a reproducer for it as it takes a
message of the peer or a dump in a window of a few instructions.

Fixes: 69cb7dc0218b ("net/smc: add common buffer size in send and receive buffer descriptors")
Cc: stable@vger.kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 net/smc/smc_cdc.c  |  4 +++-
 net/smc/smc_core.c |  8 ++++++++
 net/smc/smc_diag.c | 18 ++++++++++++++----
 3 files changed, 25 insertions(+), 5 deletions(-)

diff --git a/net/smc/smc_cdc.c b/net/smc/smc_cdc.c
index 32d6d03df321..9f9bd51fdea2 100644
--- a/net/smc/smc_cdc.c
+++ b/net/smc/smc_cdc.c
@@ -428,7 +428,9 @@ static void smc_cdc_msg_recv(struct smc_sock *smc, struct smc_cdc_msg *cdc)
 {
 	sock_hold(&smc->sk);
 	bh_lock_sock(&smc->sk);
-	smc_cdc_msg_recv_action(smc, cdc);
+	/* the buffers of a freed connection may be gone or in use again */
+	if (!smc->conn.freed)
+		smc_cdc_msg_recv_action(smc, cdc);
 	bh_unlock_sock(&smc->sk);
 	sock_put(&smc->sk); /* no free sk in softirq-context */
 }
diff --git a/net/smc/smc_core.c b/net/smc/smc_core.c
index a3164201c142..ce2d96d7bdef 100644
--- a/net/smc/smc_core.c
+++ b/net/smc/smc_core.c
@@ -1276,6 +1276,7 @@ static void smc_buf_unuse(struct smc_connection *conn,
 /* remove a finished connection from its link group */
 void smc_conn_free(struct smc_connection *conn)
 {
+	struct smc_sock *smc = container_of(conn, struct smc_sock, conn);
 	struct smc_link_group *lgr = conn->lgr;
 
 	if (!lgr || conn->freed)
@@ -1284,7 +1285,14 @@ void smc_conn_free(struct smc_connection *conn)
 		 */
 		return;
 
+	/*
+	 * smc_cdc_msg_recv() processes a CDC message under this lock. A message
+	 * that came first is done now and any later one is ignored so nothing
+	 * looks at the buffers when they are given back below.
+	 */
+	spin_lock_bh(&smc->sk.sk_lock.slock);
 	conn->freed = 1;
+	spin_unlock_bh(&smc->sk.sk_lock.slock);
 	if (!smc_conn_lgr_valid(conn))
 		/* Connection has already unregistered from
 		 * link group.
diff --git a/net/smc/smc_diag.c b/net/smc/smc_diag.c
index 15485a08d9a0..8203cde0dba1 100644
--- a/net/smc/smc_diag.c
+++ b/net/smc/smc_diag.c
@@ -112,9 +112,6 @@ static int __smc_diag_dump(struct sock *sk, struct sk_buff *skb,
 		struct smc_connection *conn = &smc->conn;
 		struct smc_diag_conninfo cinfo = {
 			.token = conn->alert_token_local,
-			.sndbuf_size = conn->sndbuf_desc ?
-				conn->sndbuf_desc->len : 0,
-			.rmbe_size = conn->rmb_desc ? conn->rmb_desc->len : 0,
 			.peer_rmbe_size = conn->peer_rmbe_size,
 
 			.rx_prod.wrap = conn->local_rx_ctrl.prod.wrap,
@@ -143,6 +140,16 @@ static int __smc_diag_dump(struct sock *sk, struct sk_buff *skb,
 			.tx_fin.count = conn->tx_curs_fin.count,
 		};
 
+		/* smc_conn_free() gives the buffers back or frees them */
+		spin_lock_bh(&sk->sk_lock.slock);
+		if (!conn->freed) {
+			if (conn->sndbuf_desc)
+				cinfo.sndbuf_size = conn->sndbuf_desc->len;
+			if (conn->rmb_desc)
+				cinfo.rmbe_size = conn->rmb_desc->len;
+		}
+		spin_unlock_bh(&sk->sk_lock.slock);
+
 		if (nla_put(skb, SMC_DIAG_CONNINFO, sizeof(cinfo), &cinfo) < 0)
 			goto errout;
 	}
@@ -181,7 +188,10 @@ static int __smc_diag_dump(struct sock *sk, struct sk_buff *skb,
 		copy_to_smcdgid(&smcd_gid, &smcd->dibs->gid);
 		dinfo.my_gid = smcd_gid.gid;
 		dinfo.my_gid_ext = smcd_gid.gid_ext;
-		dinfo.token = conn->rmb_desc->token;
+		spin_lock_bh(&sk->sk_lock.slock);
+		if (!conn->freed)
+			dinfo.token = conn->rmb_desc->token;
+		spin_unlock_bh(&sk->sk_lock.slock);
 		dinfo.peer_token = conn->peer_token;
 
 		if (nla_put(skb, SMC_DIAG_DMBINFO, sizeof(dinfo), &dinfo) < 0)

-- 
2.53.0

