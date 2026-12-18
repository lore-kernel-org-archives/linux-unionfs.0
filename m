Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621601;
	b=3/f+6HbtC0I2FwBQdUjmbJ8gMQOAtAVAMI4ZMJBeKEJSypzDXkI+8iW9w9FdafAnZ6UJ
	 ohnaEJK8ZtLAP1m7uPGrx/PF1+gkJlpyCg43Ta6WFwBQh4km7Lgj03xs/fC6jgJlQE/P4
	 hcifYAirUv3EbZfEx2ZTTLW47WKUkM0/Tow6DCaM//wNSfYobez3y0+VnBxYFlIJyxUz/
	 1v4DMGKsS98bZh/umgcn/LIiH+/sKHBtdTsEQHQ3LesnfNX094URAqEQe+sN3Kx9uR/wy
	 kq7tnzb1lU7VQ7AsKwZFYVI28WRp8NMwqY+i93KWEdwaBPuD3CEbFcUyexXJyG8phug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621601;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=4/SDqICA4+TNeVxbHHTm0J7OtbdvyM+ub2ei5zYYNr4=;
	b=SVDwxuI2J1mGnGYiXuDhWoKfey37Ue3ePuh94D8qQ/aG0ECJ26j/tfs19CtlrBU4CvaF
	 gcPEfYZHdL3E63TGpfZGs3GbRbnSyA1PjtdNFC5NzEKNyQN+Jwk7jtoChkrnmxjZ6wIMK
	 g+/zvwCxUcJuKdPSgPojC54d5q5tScgvkXQ/89qoZsHXUGGKZqK4jzhfhZwc6BZ2ZhLdB
	 yRZKY7al4T7yrH61n0LLreUmPcxSRlyg7DKQWzNyBhKLA2+PFUozIWMbC/SWP8bNwo9DH
	 zo2G1gm4lYlWfJeXla3WO90O+MhZ5mKL5t98PUnl7P874/C8N49VMNoElCjhr7ePcbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gvfZDm0C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24DCA606A32E;
	Fri, 18 Dec 2026 19:20:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gvfZDm0C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AAAC1F00AF0;
	Fri, 18 Dec 2026 19:19:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621601;
	bh=4/SDqICA4+TNeVxbHHTm0J7OtbdvyM+ub2ei5zYYNr4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=gvfZDm0CReMrcLWoLbhBrlFqIR8rewc4hI/S1krWsi0x8jo4OdDlAS8k7kb/DqwD2
	 JMTx6JnDDHOLjhiNZ8oSjFmu3tCAGYB0CiM9dlZbJUN1m+DAA+7n71OqvL04ea7Juo
	 vjZZJEI5hzXm3dJMPxFJjF3jn3ZVA6Xh08LBkerr4w2l5JaC7d3Pc/YE54Dldi/Hxd
	 gHYZVjsim8AglW6GMr12o08xB7oi3fVZFZQ0wYRjkhCaTdXn8dDDk0vTaZ1EcesGTC
	 BrBNhiGQ5a6z6FrhJ7jOZbeQzr4wZhm6i+E/ZR1fYTdIm+QtVtWQS6+h6Gu4vH0A8n
	 3KS3wXVF8yl7Q==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:08 +0100
Subject: [PATCH RFC 10/83] net/smc: don't take the socket lock when a pipe
 buffer is released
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-10-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=7395; i=brauner@kernel.org;
 h=from:subject:message-id; bh=D3/GvQ1tdbkzzgKbh8cThj7TeRU/gtyzIV3WDJlA350=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYatTct5oBR2qeOnwwyYpqxBe3vFoEriXk44s
 2kxQnLGHZuJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGrQAKCRCOsFbVPuyx
 Lcd6D/9hXy/MNwguExpoWC71ym+VOUcabiCDrc0xkF742B6sZ8rOtD8hRue+zcm2lPEBaLBzIw7
 8UPQ1jaVALkLfjGJSfDZ2RfpoS+s/mJmwUrg51EbVTimChdjQu8bq5eKMB3O9dSfPDRL7tbMsFe
 378cuy9+DJEjlAswsVURVgcBwHi9lErMGp4xPcQc3zR5iNrov68lyOH1xaUnd5YPthegjJsmhvf
 LaTlLYku/LMRxGX438KYyXwjxEY/XeVDuDd/eMzQ8UCTUqZMU3TsyTbLpfEfsqOgG2bVWy0cQYl
 mg9y2EARiRd1b5nPbbMD79a4Glsh3S0fzwXs51rXEu9QjsiS7I/0gbPPQPoCYRJ4QBRhunDt8Gb
 AggwGV4QaFZZaaAzpvX02KNaMZ57FF67ENLoRRAJqCu76X70fqJTU/Aap3KeUbDVDQUYuN6Dn0i
 56w/gtgOpuBgKRJIfKzpG8z69g0Nag728gOPYa8fT0o128fs/nQLwcc2FdnxE6iRAJG7KPuujyI
 9dRloxN41ufuS5oQuqa1iAjhYy6rWnaf2dxvi/nPco+rjEas4s6Y4hoBkHEBpKbE/JgFk8lmAop
 wuOpE1FTa7j4P4Jww3jjgJl8m8iB+WGgfDU9r8xsJW08CGuiVbs5CSVZyDC8I67oueyYEZ9Eo+Z
 OGUftnLnzMP0tAg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

splice() from an SMC socket into a pipe doesn't copy. smc_rx_splice()
puts the pages of the receive buffer into the pipe and the consumer
cursor is only updated once the pipe is done with them. This happens in
smc_rx_pipe_buf_release() and we take the socket lock for it.

A reader of the pipe calls ->release() with the pipe locked so it sleeps
with the pipe locked for as long as someone else holds the socket lock
(e.g., a send() that faults on its buffer). All other tasks that want
the pipe have to wait as well:

  __lock_sock+0x11a/0x240
  lock_sock_nested+0xc1/0xf0
  smc_rx_pipe_buf_release+0xb8/0x3e0
  anon_pipe_read+0xa92/0x1040
  vfs_read+0x7e5/0xb20
  ksys_read+0x1b0/0x250

No other ->release() of a pipe buffer sleeps. I noticed this one while
making sure that nothing sleeps with the pipe locked because a later
patch turns the pipe lock into a spinlock.

So only drop the reference to the page in ->release() and defer the rest
to a work item. smc_rx_pipe_buf_release() adds the buffer to a list in
the connection and queues the work on smc_close_wq. The work takes the
socket lock once and does for each buffer on the list what ->release()
did before. If the connection is still there it marks them as released
and moves the consumer cursor and conn->splice_pending over what was
released in the order in which it was spliced. Otherwise it frees them.
Then it wakes up a recv() that waits for the pipe.

Each buffer in a pipe pins the socket as before and the work drops those
references when it is done with the buffers. A queued work holds its own
reference like close_work and abort_work do. So we keep the socket alive
for as long as the work needs it. smc_exit() destroys smc_close_wq which
waits for the work.

Note that this changes when the peer is notified about the space. We
update the cursor from the workqueue after the pipe was read and for all
buffers that were released until then at once. A recv() that doesn't
block returns -EAGAIN until then as it did while the data was still in
the pipe.

The selftests for splice() from a socket that are added in a later patch
have a case for this. A send() on the socket waits for a page fault
while another task reads the pipe. Without this patch the read() sleeps
with the trace above until the page fault is resolved. With this patch
it returns immediately. This was tested over the SMC loopback device
with KASAN, lockdep and CONFIG_DEBUG_ATOMIC_SLEEP.

Fixes: 9014db202cb7 ("smc: add support for splice()")
Cc: stable@vger.kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 net/smc/smc.h    |  5 ++++
 net/smc/smc_rx.c | 73 +++++++++++++++++++++++++++++++++++++++++++-------------
 2 files changed, 61 insertions(+), 17 deletions(-)

diff --git a/net/smc/smc.h b/net/smc/smc.h
index 53cc6f3ef389..c0f830fb510b 100644
--- a/net/smc/smc.h
+++ b/net/smc/smc.h
@@ -11,6 +11,7 @@
 #ifndef __SMC_H
 #define __SMC_H
 
+#include <linux/llist.h>
 #include <linux/socket.h>
 #include <linux/types.h>
 #include <linux/compiler.h> /* __aligned */
@@ -271,6 +272,10 @@ struct smc_connection {
 	struct list_head	splice_list;	/* the spliced bytes pending
 						 * processing, oldest first
 						 */
+	struct llist_head	splice_bufs;	/* spliced bytes that the pipe
+						 * is done with
+						 */
+	struct work_struct	splice_work;	/* process splice_bufs */
 #ifndef KERNEL_HAS_ATOMIC64
 	spinlock_t		acurs_lock;	/* protect cursors */
 #endif
diff --git a/net/smc/smc_rx.c b/net/smc/smc_rx.c
index 788535872fb2..113240df96dc 100644
--- a/net/smc/smc_rx.c
+++ b/net/smc/smc_rx.c
@@ -110,6 +110,7 @@ struct smc_spd_priv {
 	struct smc_sock *smc;
 	size_t		 len;
 	struct list_head list;		/* on conn->splice_list */
+	struct llist_node node;		/* on conn->splice_bufs */
 	bool		 released;	/* the pipe is done with it */
 };
 
@@ -143,8 +144,9 @@ static bool smc_rx_consume_spliced(struct smc_sock *smc)
 }
 
 /* The connection is freed and nothing is given back to the peer anymore. What
- * the pipes have released is freed here, the rest when they release it. A
- * connection that has spliced anything is freed with the socket lock held.
+ * smc_rx_splice_work() has seen released is freed here, the rest when it gets
+ * to it. A connection that has spliced anything is freed with the socket lock
+ * held.
  */
 void smc_rx_forget_spliced(struct smc_connection *conn)
 {
@@ -162,31 +164,66 @@ void smc_rx_forget_spliced(struct smc_connection *conn)
 	}
 }
 
-static void smc_rx_pipe_buf_release(struct pipe_inode_info *pipe,
-				    struct pipe_buffer *buf)
+/*
+ * The pipe is done with the spliced data on conn->splice_bufs. Update the
+ * consumer cursor so that the peer can reuse the space. That needs the socket
+ * lock which smc_rx_pipe_buf_release() can't take.
+ */
+static void smc_rx_splice_work(struct work_struct *work)
 {
-	struct smc_spd_priv *priv = (struct smc_spd_priv *)buf->private;
-	struct smc_connection *conn = &priv->smc->conn;
-	struct smc_sock *smc = priv->smc;
+	struct smc_connection *conn = container_of(work, struct smc_connection,
+						   splice_work);
+	struct smc_sock *smc = container_of(conn, struct smc_sock, conn);
+	struct smc_spd_priv *priv, *next;
 	struct sock *sk = &smc->sk;
-	bool wake;
+	struct llist_node *bufs;
+	unsigned int nr = 0;
+	bool wake = false;
 
-	lock_sock(sk);
-	if (conn->freed) {
-		/* Nothing goes back to the peer anymore so drop the entry. */
-		list_del_init(&priv->list);
-		release_sock(sk);
-		kfree(priv);
+	bufs = llist_del_all(&conn->splice_bufs);
+	if (!bufs)
 		goto out;
+
+	lock_sock(sk);
+	llist_for_each_entry_safe(priv, next, bufs, node) {
+		nr++;
+		if (conn->freed) {
+			/* Nothing goes back anymore so drop the entry. */
+			list_del_init(&priv->list);
+			kfree(priv);
+		} else {
+			priv->released = true;
+		}
 	}
-	priv->released = true;
-	wake = smc_rx_consume_spliced(smc);
+	if (!conn->freed)
+		wake = smc_rx_consume_spliced(smc);
 	release_sock(sk);
 	if (wake)
 		smc_rx_wake_up(sk);
+
+	while (nr--)
+		sock_put(sk); /* sock_hold in smc_rx_splice() */
 out:
+	sock_put(sk); /* sock_hold done by the task that queued splice_work */
+}
+
+/*
+ * A reader of the pipe calls this with the pipe locked. Taking the socket lock
+ * here would keep all other tasks from the pipe for as long as the socket lock
+ * is held so leave what needs it to smc_rx_splice_work().
+ */
+static void smc_rx_pipe_buf_release(struct pipe_inode_info *pipe,
+				    struct pipe_buffer *buf)
+{
+	struct smc_spd_priv *priv = (struct smc_spd_priv *)buf->private;
+	struct smc_connection *conn = &priv->smc->conn;
+	struct sock *sk = &priv->smc->sk;
+
 	put_page(buf->page);
-	sock_put(sk);
+	sock_hold(sk); /* sock_put in splice_work */
+	llist_add(&priv->node, &conn->splice_bufs);
+	if (!queue_work(smc_close_wq, &conn->splice_work))
+		sock_put(sk);
 }
 
 static bool smc_rx_pipe_buf_get(struct pipe_inode_info *pipe,
@@ -626,5 +663,7 @@ void smc_rx_init(struct smc_sock *smc)
 {
 	smc->sk.sk_data_ready = smc_rx_wake_up;
 	atomic_set(&smc->conn.splice_pending, 0);
+	init_llist_head(&smc->conn.splice_bufs);
+	INIT_WORK(&smc->conn.splice_work, smc_rx_splice_work);
 	smc->conn.urg_state = SMC_URG_READ;
 }

-- 
2.53.0

