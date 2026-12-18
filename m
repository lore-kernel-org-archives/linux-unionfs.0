Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621576;
	b=odav7xoCihn4eIfiO8CiIOkUEeG4vEb+SMQym7849s4ZCRuxgkG6LWrc0CoDaM3jdKAo
	 M7Pi32QW5BiL6Vx0YV3Bl9J8FTVTk1Dgd4Co/C3ctIF07M4lMsXKo29ipq1dmYe/XB5gb
	 2O7dKSudanx3P4QnFLaapyFKZZ3Xuk20MQ0CK2Ul19JAcGBeV97EYKwn2R+p+cFuVOYo1
	 mSTgwjVHP2emloJ/s3Pr0hNYVa9hLWBdBdVR7xoM4GSL65gQMcl0FUAeBqVpY5pgHrhak
	 e1wfjSTGfek1zYmnCu24An9MrRUk/vq0P2mmVfygfhFBTMe2xAE3oATIT3XjV4q/fjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621576;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=xHo+BB+CzlSNpH+/8JqMrSF6Jh7lbqeCBMHxQNcaOms=;
	b=DsVb5qOevFtXIb65dNIp1MbJAjT93Myc5pgEJtoZZD7oN7XV5aT5aH9BOmss33N18dHk
	 zsZHwa53qmY/UP+P7grwhGLssw59CALnprDAwCY8sW05eumn3sJF/ZAt+QF3/QDXssE57
	 9KmCL3gns4GhuxmuaWBlrs+6KyZJLcZoKgsL7/zZYjkBPzn4umpCuPBTJ+3e3abRz1HBw
	 Cs9aHQaGWmEDCiNaCU3G7eeu7Q+EcvcRNHwKlEu4CS7Y5MLMWAVzDyVM60WE3Zumhkp43
	 4lr+rjX1HCXU9vZhuQ7eXT1PecQgQoD12p+QKieG63cqT4tUJj+RIdrAp5RXef3QmSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aoWOqPca;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BA86606A680;
	Fri, 18 Dec 2026 19:19:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aoWOqPca
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93E7C1F000DC;
	Fri, 18 Dec 2026 19:19:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621576;
	bh=xHo+BB+CzlSNpH+/8JqMrSF6Jh7lbqeCBMHxQNcaOms=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=aoWOqPcamd2E5bNTrpLUKJYn0ACLbZlxvpUMJGJb2mm0ZzOBi+evDTC0Eql0SfkeI
	 bFOZfVOdgBvnhZpoee7jN2FxrS+M+6WasLwhs3A/EIPgP86Brs02jMNBCrWcipNkM+
	 8KYB5uBQDE4N54QWyJCfF+7Rkt2yC+oTQpHmiq6TSP3uW/bbJuakm+MnIPsdUQOwj9
	 my21m561VsQVmy0Zf6vGpGDLnJAK+/5eSisLNOyjVBleSCVR7l4AHAjUgTWbC8J2Tb
	 +gMcaZjFbZngq3xSuW0s+Y+4k9WILmJ1VUpbjMuoRNhKlSAgvk/0dLpLKdFrJogEQn
	 Sval8f/N+RGWg==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:03 +0100
Subject: [PATCH RFC 05/83] net/smc: handle spliced data that is released
 out of order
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-5-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=7866; i=brauner@kernel.org;
 h=from:subject:message-id; bh=ZCjC7Z11dag9qzvYf4Q6oOrJ0BGgZyIARAd8RCWE1lQ=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYalQJljx3XmYXTCdSRGZYE/sDUfu8jTLM5E6
 b8raqlkI+uJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGpQAKCRCOsFbVPuyx
 LUZJEACvuEb4gHeBX64PkrdUSRJD1Kt3pG/ABTP2nbuJ9/IrCzkP4qAGE+ni1GkNiyhoDZMv9XC
 s6BdwbwDYa9cv/kHbDuxgkU4vTc1cJ3MbGPWIXe9SWRUqU+13JdSw4/o28RvTCAidduT+lrHjJv
 gKYp5yYOmvphJpIX/5lih7ja0DJHHC4dxaTYwrPxyLn8J1WKcwiP7BbKyPrm5/+DZI1CcgaOTfR
 s8UTD/2ZRkhyOitohU9RASkXJugAeyZ9Xfc/wJbft6xIZ0RMWt5vwEOK7bUViKApx9scW0AdpqN
 8nvxqNwtYniwoA/x9b1WJqg4junSoRPiLPQ8rjB9vk0w3M9xb1XPQksSldV726GZjKlrEca47XG
 ISPvI0a4h+wY/cTWxvJPs0pgz7hYtzuT3dwwhAGKc5gYviJpX1uTwXPsOvkDA/EghPzDF1KeawU
 vZKtbfyCA3iaINxDPESmriMg0DFdJ3iV27iZTR2wNFVX2flMfrxY7g/dodzpLVXr4b1w0uQsGro
 WJm5FClEgUKPxMcH7G8SQn1rjShk48jNSIjAfTw3FiUi4x9WfvinQIv1OBbcO0A98mkFOx1zaNj
 Sqt1Ae2+B2lr5nyZlT9iUTIxNN5pUtO7dBccx6v3AKBkh519YWrLhaljjotfn/S6nXRo508sLEP
 WdEjcmX16i/cptQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

splice() from an SMC socket doesn't copy. smc_rx_splice() puts the pages
of the receive buffer into the pipe and the peer only gets the space
back when the pipe releases them. For that smc_rx_pipe_buf_release()
moves the consumer cursor by the length of the buffer that was released.

The cursor tells the peer how far it may overwrite the receive buffer.
So that only gives back the right space if the buffers are released in
the order in which they were spliced. A single pipe does that. But a
socket can be spliced into two pipes and splice() can move buffers from
one pipe into another one. If the data that was spliced last is released
first the cursor moves over the data that was spliced first while that
is still in a pipe. The peer overwrites it and the reader of that pipe
gets data that was sent later.

So let's keep the spliced data on a list in the connection in the order
in which it was spliced. A release only marks its entry. The cursor and
conn->splice_pending move over the entries at the head of the list that
are marked and those entries are freed. When the connection is freed we
don't give anything back to the peer anymore and empty the list. An
entry that wasn't released at that point is freed when its buffer is.

The selftests for splice() from a socket that are added in a later patch
have two cases for this. In the first one a task splices 4 MiB into two
pipes in turn and each pipe has its own reader. Without this patch the
readers get wrong data in 50 of 50 runs. With this patch they get the
data that was sent in 100 runs. The second one reads the second of two
pipes first and closes the connection before it reads the first one.
This was tested over the SMC loopback device with KASAN and lockdep.
SMC-R wasn't tested.

Fixes: 9014db202cb7 ("smc: add support for splice()")
Cc: stable@vger.kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 net/smc/af_smc.c   |  1 +
 net/smc/smc.h      |  3 +++
 net/smc/smc_core.c |  2 ++
 net/smc/smc_rx.c   | 67 +++++++++++++++++++++++++++++++++++++++++++++++-------
 net/smc/smc_rx.h   |  1 +
 5 files changed, 66 insertions(+), 8 deletions(-)

diff --git a/net/smc/af_smc.c b/net/smc/af_smc.c
index bfc0c7e71a12..932941fdc108 100644
--- a/net/smc/af_smc.c
+++ b/net/smc/af_smc.c
@@ -405,6 +405,7 @@ void smc_sk_init(struct net *net, struct sock *sk, int protocol)
 	INIT_WORK(&smc->connect_work, smc_connect_work);
 	INIT_DELAYED_WORK(&smc->conn.tx_work, smc_tx_work);
 	INIT_LIST_HEAD(&smc->accept_q);
+	INIT_LIST_HEAD(&smc->conn.splice_list);
 	sock_lock_init_class_and_name(sk, "slock-AF_SMC", &smc_slock_key,
 				      "sk_lock-AF_SMC", &smc_key);
 	spin_lock_init(&smc->accept_q_lock);
diff --git a/net/smc/smc.h b/net/smc/smc.h
index 36b243b34a9a..53cc6f3ef389 100644
--- a/net/smc/smc.h
+++ b/net/smc/smc.h
@@ -268,6 +268,9 @@ struct smc_connection {
 	atomic_t		splice_pending;	/* number of spliced bytes
 						 * pending processing
 						 */
+	struct list_head	splice_list;	/* the spliced bytes pending
+						 * processing, oldest first
+						 */
 #ifndef KERNEL_HAS_ATOMIC64
 	spinlock_t		acurs_lock;	/* protect cursors */
 #endif
diff --git a/net/smc/smc_core.c b/net/smc/smc_core.c
index feeae4323f1c..652a2a588deb 100644
--- a/net/smc/smc_core.c
+++ b/net/smc/smc_core.c
@@ -30,6 +30,7 @@
 #include "smc_wr.h"
 #include "smc_llc.h"
 #include "smc_cdc.h"
+#include "smc_rx.h"
 #include "smc_close.h"
 #include "smc_ism.h"
 #include "smc_netlink.h"
@@ -1313,6 +1314,7 @@ void smc_conn_free(struct smc_connection *conn)
 	spin_lock_bh(&smc->sk.sk_lock.slock);
 	conn->freed = 1;
 	spin_unlock_bh(&smc->sk.sk_lock.slock);
+	smc_rx_forget_spliced(conn);
 	if (!smc_conn_lgr_valid(conn))
 		/* Connection has already unregistered from
 		 * link group.
diff --git a/net/smc/smc_rx.c b/net/smc/smc_rx.c
index 55cb224b9058..788535872fb2 100644
--- a/net/smc/smc_rx.c
+++ b/net/smc/smc_rx.c
@@ -109,8 +109,59 @@ static void smc_rx_update_cons(struct smc_sock *smc, size_t len)
 struct smc_spd_priv {
 	struct smc_sock *smc;
 	size_t		 len;
+	struct list_head list;		/* on conn->splice_list */
+	bool		 released;	/* the pipe is done with it */
 };
 
+/*
+ * Pipes release what was spliced in any order as two of them can hold pieces of
+ * the same connection. But the consumer cursor tells the peer how far it may
+ * overwrite the receive buffer so we only move it over what was released in the
+ * order in which it was spliced. Called with the socket lock held. Returns true
+ * if nothing that was spliced is left.
+ */
+static bool smc_rx_consume_spliced(struct smc_sock *smc)
+{
+	struct smc_connection *conn = &smc->conn;
+	struct smc_spd_priv *priv, *next;
+	size_t len = 0;
+
+	list_for_each_entry_safe(priv, next, &conn->splice_list, list) {
+		if (!priv->released)
+			break;
+		smc_rx_update_cons(smc, priv->len);
+		len += priv->len;
+		list_del(&priv->list);
+		kfree(priv);
+	}
+	/*
+	 * smc_rx_recvmsg() adds splice_pending to the cursor to find where the
+	 * next splice starts so the two have to change under the same lock
+	 * hold.
+	 */
+	return len && atomic_sub_and_test(len, &conn->splice_pending);
+}
+
+/* The connection is freed and nothing is given back to the peer anymore. What
+ * the pipes have released is freed here, the rest when they release it. A
+ * connection that has spliced anything is freed with the socket lock held.
+ */
+void smc_rx_forget_spliced(struct smc_connection *conn)
+{
+	struct smc_sock *smc = container_of(conn, struct smc_sock, conn);
+	struct smc_spd_priv *priv, *next;
+
+	if (list_empty(&conn->splice_list))
+		return;
+
+	sock_owned_by_me(&smc->sk);
+	list_for_each_entry_safe(priv, next, &conn->splice_list, list) {
+		list_del_init(&priv->list);
+		if (priv->released)
+			kfree(priv);
+	}
+}
+
 static void smc_rx_pipe_buf_release(struct pipe_inode_info *pipe,
 				    struct pipe_buffer *buf)
 {
@@ -122,21 +173,18 @@ static void smc_rx_pipe_buf_release(struct pipe_inode_info *pipe,
 
 	lock_sock(sk);
 	if (conn->freed) {
+		/* Nothing goes back to the peer anymore so drop the entry. */
+		list_del_init(&priv->list);
 		release_sock(sk);
+		kfree(priv);
 		goto out;
 	}
-	smc_rx_update_cons(smc, priv->len);
-	/*
-	 * smc_rx_recvmsg() adds splice_pending to the cursor to find where the
-	 * next splice starts so the two have to change under the same lock
-	 * hold.
-	 */
-	wake = atomic_sub_and_test(priv->len, &conn->splice_pending);
+	priv->released = true;
+	wake = smc_rx_consume_spliced(smc);
 	release_sock(sk);
 	if (wake)
 		smc_rx_wake_up(sk);
 out:
-	kfree(priv);
 	put_page(buf->page);
 	sock_put(sk);
 }
@@ -159,6 +207,8 @@ static void smc_rx_spd_release(struct splice_pipe_desc *spd,
 	struct smc_spd_priv *priv = (struct smc_spd_priv *)spd->partial[i].private;
 	struct sock *sk = &priv->smc->sk;
 
+	/* The pipe had no space for it so it isn't spliced. */
+	list_del(&priv->list);
 	kfree(priv);
 	put_page(spd->pages[i]);
 	sock_put(sk);
@@ -223,6 +273,7 @@ static int smc_rx_splice(struct pipe_inode_info *pipe, char *src, size_t len,
 	for (i = 0; i < nr_pages; i++) {
 		get_page(pages[i]);
 		sock_hold(&smc->sk);
+		list_add_tail(&priv[i]->list, &smc->conn.splice_list);
 	}
 	spd.nr_pages_max = nr_pages;
 	spd.nr_pages = nr_pages;
diff --git a/net/smc/smc_rx.h b/net/smc/smc_rx.h
index 994f5e42d1ba..de5f175c79d3 100644
--- a/net/smc/smc_rx.h
+++ b/net/smc/smc_rx.h
@@ -18,6 +18,7 @@
 #include "smc.h"
 
 void smc_rx_init(struct smc_sock *smc);
+void smc_rx_forget_spliced(struct smc_connection *conn);
 
 int smc_rx_recvmsg(struct smc_sock *smc, struct msghdr *msg,
 		   struct pipe_inode_info *pipe, size_t len, int flags);

-- 
2.53.0

