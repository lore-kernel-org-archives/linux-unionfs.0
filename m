Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524025;
	b=DMBK57MByILnR/VDTgRnINdEVjRJmKYrg8x6O3klWk68UCVjJoo7p8o1rT0DvqG4yOnZ
	 VfPTqlqkjk+Vc7dAIPrL814KeX/Yoenn3wPpzlfHsVYnVtBE3M+w0phCr+kdqlbMnjZsl
	 PIqtlIRerlf3OWW02D0Fx7O0GNbjryqrjJVOJ055WdEuWL2wxIep7kI4GX5bxG807IhaV
	 CsoKYRAmxFcf7FU1hJsJ7GtjMN8hRuKtdNk7u5rrYbpJaxoB+ND6aLbdfGyFuW/yJzH+j
	 5CPj7jkTu+Y7MoRaAPNHUeCOTSWrO/eUT1V7givgdeJUy8JeekG7PCyaJx/g6S4NTdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524025;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=kE9p4c0FvYFoK0gcNBqPCNnwtz6l5j0ce8nDAlt+TqI=;
	b=ItUoIbdolRcchg1J31OMNmTV4VWeWlR1qXC8AeQX3Q3DLPaZ56wqg+gd+1tOyqqvrVY3
	 9PQMDtZY0ZKckDGI5K6EhfE9NQE5CuPIEDhg0e55y2zdBwXoTvhwcRkvSppEyCL571pDP
	 LWaLcjnlS03/7GjR6g0f6YeqTMOGi6yf+XnHDmpaeAKPo8mfha3X1kA8KhF3tYZiY8m+S
	 liKAcT4Z7/B144NiC33F4VX8SM5bRgCgM6BKRX0/ydw4FKhU/IcUMUl6JjXL5a9zjx0WW
	 GSgRS0sxsbLJWmgJpsUVu3gh2hvg0SP3DuWc2+qJm/QFH/4EZ92Jk2RIvwI7Hzlq9TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=EQcNB6Oh;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ntdCv+bz;
	arc=none smtp.remote-ip=202.12.124.141
Received: from flow-b6-smtp.messagingengine.com (flow-b6-smtp.messagingengine.com [202.12.124.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F651606A6A8
	for <linux-unionfs@vger.kernel.org>; Thu, 17 Dec 2026 16:13:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F651606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=EQcNB6Oh;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ntdCv+bz
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailflow.stl.internal (Postfix) with ESMTP id 309E413001A2
	for <linux-unionfs@vger.kernel.org>; Thu, 17 Dec 2026 11:13:44 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-11.internal (MEProxy); Thu, 17 Dec 2026 11:13:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797524022;
	 x=1797527622; bh=kE9p4c0FvYFoK0gcNBqPCNnwtz6l5j0ce8nDAlt+TqI=; b=
	EQcNB6OhI1vBg1heFt9PTaS+J/24JSSybETyGF/tT2890RvUgMGSDI81jbbiitGL
	b0g9sGP1thbwRN8woS6wrIfqJM/RxaGZGLwqXxHoFusp5ErDh6OnUoe/IHk/1JcI
	8iGYAy+Kl4Va8v19EBY1Z5sr91qd07hX/1zyL+YFumq3qIgUG9wTJ/ASAe3xOn7y
	knws+W6/IlIfghYAtNu0eRNrU3+1qNpuyePOpVvQajGG+QDZJiLbHOkPoo6oJHlX
	TfXnRQXD0/aqT8j4uhdadY4fV4DyXM7Kv1R5hEJnFBS2+SkU6EQ6T3yaGhMgoYup
	bNzhIor3138mjifPczg00w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797524022; x=
	1797527622; bh=kE9p4c0FvYFoK0gcNBqPCNnwtz6l5j0ce8nDAlt+TqI=; b=n
	tdCv+bzZAOUB3zHtaF0nJH3zrpx1doAZRToI8KItCkHYo2SdBfKr143zD/yJFeJb
	C1X/UDlkv9YnoVy66nlU//YxCEAoz7N1/vlSufzhaKM70fJdUbm5torBbGIAeAN9
	N95Gn4aWaObgYoYnefeQIycJKE/otMYFCFBx9ORVUtofmKKSkatkP7vN9YDNgw8S
	DPcFNkDVOTtSTq0q3YqD2PisWlNgSQPrv7L6LYYcrH+qQW+jKDAswEHeqGAzQ8GN
	ni8wAZY6Nek4iCe5vYqVzz2USgshl/ug7TNMI9EYB8GiZzUK3HaAyWcRPsfGj3T9
	inpSAw5PNK7j6VCiORs3Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797524022; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LXVuaW9uZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:T7pfX7uMiwFokQRf6MUPsRoBEzpNc5pPvuLVfVGr+rGdMP1
	Tv+69mhCMeH4Z9ENhBHSjyEubkV0sBAfaQR3XNt0o8c/vlARl9Uk9sE+aKWwdY/f
	EPg//Kv4BPj8Io8jgtuzfi/0UV461xDqHRU609YvCNd6QSLyBrInc9wrLTJmtXaz
	8ZBUfws2JOW09FQVoLqfglsgyhyy5PwbfkePph63M4QbD/21ULhGe+eUdKs1Q2TZ
	BQ7c8JdQUdrs78IirSjgY3ZhV2gRsiDHcVKVUyr+sMz0AxU9GbSLWN9Hf29gFSYN
	JZ8DMcKqUxmgWrbWcoRjO+v97mPNp/0nIUtDu1w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:4KgOkMlY7rzUF6PfhbXmdRZW545LN6iFOpDLPeE0D6I=:dhCmJJLV9IB5zmnChkLwhPedKCc3qqmkqo9AWsYCFYg=;
X-ME-Sender: <xms:Ngoka_XB-fT_anrZahY566RvE4ASly9BGC8TMqMC0FWd-FPpTn573A>
    <xme:Ngoka58fBQAtlPNnxZb1RPuD8IXx3sMCh29FqPFusGCu330eGCXjKGXF5oheeTFDn
    zE92DWFyqf4K1SWsGRmLFRzk9_l8F8uxnLdOyWQ7wK6Nf05HkloWUAD>
X-ME-Proxy-Cause: dmFkZTGaU/Pf3XUznG1pUOgf9vpFt8FXwUJqTzWvWPY3OgebWqT5uWwXAUCt3ZMkcDPUEt
    iOa1VPTqnlHmZbg2yil0LeRJl85e63+tk42Ajd8AdBmEfCzyTrWsS8daI+nLkAqG/zyTiT
    dKMqp3YCwlo2Q9a19G6SzaTCwKFxNdDhlPULriWd7yobT6ohNazM3plybCRK9eoZgdwP6r
    TkrNtS2ALlXewvYsm4xKwOWDrCvhcSi368EDLdaT7i6PvXH9BmxQUZiGoMGPblT4SMwO75
    VOMlH+LWoX4KuKvuFz8XiY/GaY0USP4Vb6W9SBvq78cizanb/sLIlwW3GDvSMg3DddmwH/
    fP4TqW6dOV6eaCZ4ixCLBVi3nuQFmOCD46yTEhb9d2OUnLILAqhphq5kNB6M2NmrhKINNA
    8QXrVz3TTBkbKNn9N6YS1EcLeWc4yOroy1GEEJ+1syFK6I0/k8yv/5SmbtTXNPwHOfwo+J
    0lHJlpI05GwIE8OUDhsQT9FeGwibFZk1HJbCD2V1ch318flEiFG0BZIp45PoQexkL39bif
    MGHnSxH5NcyL61paWmuqlGUvBpKRDhHKcgoiLZrfym8oH4gyuJNSaaIl0mlRJ1fQvJxsXN
    CF12ZyOvj1k4Zn+cadBnR+nUXKrxU1X+z6WUv+viLoTJg/eisO+0MIxXNinA
X-ME-Proxy: <xmx:Ngoka9Y55JSMXljClvdVz41LG1TtIWdLf2YG9mf-epdZ8AhJsyYBrA>
    <xmx:Ngoka-bSCmwphcYzV56Xj-AaTV1LFwTnvlkxXLMNdI2KVYUTkWCnaQ>
    <xmx:Ngoka6Bu8DzmCdOSgPVOZI-vtjwUkXthUMA5xCCMiiivoz2El-1a6g>
    <xmx:Ngoka9avhMtzNrQLs5D1caXAkBTlCeWk1gj8xMTdg7lA-ALwNFnrWw>
    <xmx:Ngoka1thMh5h00AqXL8p5CTIPzNAVXBgtadrNMM9SAMV0V5qQr_O5Gqr>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 3F4F0B6006F; Thu, 17 Dec 2026 11:13:42 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: A9ZMF3vZ4Uro
Date: Thu, 17 Dec 2026 11:13:21 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Miklos Szeredi" <miklos@szeredi.hu>,
 "Amir Goldstein" <amir73il@gmail.com>,
 "Christian Brauner" <brauner@kernel.org>
Cc: "Alexander Viro" <viro@zeniv.linux.org.uk>, "Jan Kara" <jack@suse.cz>,
 "Christoph Hellwig" <hch@infradead.org>, "Chris Mason" <mason@kernel.org>,
 "Chengguang Xu" <cgxu519@mykernel.net>,
 "OGAWA Hirofumi" <hirofumi@mail.parknet.co.jp>,
 linux-unionfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <20261211-b4-ovl-containerized-sync-v8-4-38df60ef4bec@bacik.io>
In-Reply-To: <20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io>
References: <20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io>
Subject: [PATCH v8 4/9] fs: add sync_fs_and_bdev()
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

sync_filesystem() writes the inodes, calls ->sync_fs() and writes the block
device, first without waiting and then with.

overlayfs is about to write the inodes of its upper filesystem by itself,
only those that were modified through the overlay, and needs the other two
steps as they are.  Move them to a helper so that overlayfs does not have
to know what they are.

sync_filesystem() calls the inner helper, so it still tests for a read-only
filesystem and for s_umount once.  The exported function does both tests
for its callers.

Nothing calls the exported function yet, no functional change intended.

Suggested-by: Christian Brauner <brauner@kernel.org>
Signed-off-by: Josef Bacik <josef@bacik.io>
Reviewed-by: Jan Kara <jack@suse.cz>
---
 fs/sync.c          | 52 ++++++++++++++++++++++++++++++++++------------
 include/linux/fs.h |  1 +
 2 files changed, 40 insertions(+), 13 deletions(-)

diff --git a/fs/sync.c b/fs/sync.c
index da3a9b06808db..063d163ad43a8 100644
--- a/fs/sync.c
+++ b/fs/sync.c
@@ -23,6 +23,42 @@
 #define VALID_FLAGS (SYNC_FILE_RANGE_WAIT_BEFORE|SYNC_FILE_RANGE_WRITE| \
 			SYNC_FILE_RANGE_WAIT_AFTER)
 
+static int __sync_fs_and_bdev(struct super_block *sb, bool wait)
+{
+	int ret;
+
+	if (sb->s_op->sync_fs) {
+		ret = sb->s_op->sync_fs(sb, wait);
+		if (ret)
+			return ret;
+	}
+	if (!wait)
+		return sync_blockdev_nowait(sb->s_bdev);
+	return sync_blockdev(sb->s_bdev);
+}
+
+/**
+ * sync_fs_and_bdev - finish a sync whose inodes the caller has written
+ * @sb: the superblock, the caller holds s_umount
+ * @wait: wait for the I/O to complete
+ *
+ * These are the steps of sync_filesystem() that follow the writing of the
+ * inodes.  This is for a caller that has already written the inodes it cares
+ * about.  Like sync_filesystem() it does nothing on a read-only filesystem.
+ *
+ * Return: 0 on success, a negative error code otherwise.
+ */
+int sync_fs_and_bdev(struct super_block *sb, bool wait)
+{
+	WARN_ON(!rwsem_is_locked(&sb->s_umount));
+
+	if (sb_rdonly_any(sb))
+		return 0;
+
+	return __sync_fs_and_bdev(sb, wait);
+}
+EXPORT_SYMBOL_GPL(sync_fs_and_bdev);
+
 /*
  * Write out and wait upon all dirty data associated with this
  * superblock.  Filesystem data as well as the underlying block
@@ -30,7 +66,7 @@
  */
 int sync_filesystem(struct super_block *sb)
 {
-	int ret = 0;
+	int ret;
 
 	/*
 	 * We need to be protected against the filesystem going from
@@ -54,22 +90,12 @@ int sync_filesystem(struct super_block *sb)
 	 * at a time.
 	 */
 	writeback_inodes_sb(sb, WB_REASON_SYNC);
-	if (sb->s_op->sync_fs) {
-		ret = sb->s_op->sync_fs(sb, 0);
-		if (ret)
-			return ret;
-	}
-	ret = sync_blockdev_nowait(sb->s_bdev);
+	ret = __sync_fs_and_bdev(sb, false);
 	if (ret)
 		return ret;
 
 	sync_inodes_sb(sb);
-	if (sb->s_op->sync_fs) {
-		ret = sb->s_op->sync_fs(sb, 1);
-		if (ret)
-			return ret;
-	}
-	return sync_blockdev(sb->s_bdev);
+	return __sync_fs_and_bdev(sb, true);
 }
 EXPORT_SYMBOL(sync_filesystem);
 
diff --git a/include/linux/fs.h b/include/linux/fs.h
index 0b638cb096e51..659f6495f0cc8 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -2653,6 +2653,7 @@ extern void __init vfs_caches_init(void);
 
 void emergency_thaw_all(void);
 extern int sync_filesystem(struct super_block *);
+int sync_fs_and_bdev(struct super_block *sb, bool wait);
 extern const struct file_operations def_blk_fops;
 extern const struct file_operations def_chr_fops;
 

