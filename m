Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524027;
	b=IBPtAA0KK6nPFG1raMfkUoQCt26QGv7C6fpJq0UcdXXBTBATug9yZyb6gskEOYP5OO1t
	 LkY8cbYzenlZkYeWViPygjTPhv8QLyu7Tjs9a+OQjsH60icMJCRKGBLF4AiHRf7a6NW0a
	 mynnsy6qKLYpHSbHil78O0BBHT2X7AcaPEAjx3N6mbaCMwAc9OCoNrfhSvuC3w//U2GdM
	 8S/2xT2xG7GIyIh6LgecPlfW7lUNiVIfsUDVwXIwblWv2Svp2emhAnbtxFSolXkCn7bfg
	 8jEXJgBSRMEzVf8jgxPwk2GHvZ19x7DqSD4nZYf4JvTv9J8xGszOuz0zwgpQrb70NWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524027;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=g4oUmE0TZQQYTedf+qDWg+peariUKTfA6lwGC3Hav4I=;
	b=NWapP4J+ECL3/EXKk8WqKfcMjyhbe2JsqN5cyUdDpFFekjgdyylPVis7rf221yB6LJ7c
	 eOsnrQp4g5bHyK1E/ZJU1s03MXQik3c4Z7ALY6Wd3tUEp9ZIao0c8ZXivM9GkKtEP9GSN
	 r55c+htAWER++lQspLfDyZENZhYdwisezEe+3TuoTd49+Avt0oAZwdO2ajW/55TLEZMAY
	 uqHXmOcXiyYD8GPLqVj3XZhxsqVlTumfmXozafyrIlSnQQ4ZlPyOvHhvAjKvZibnQSwWG
	 Qju9mwxBRy+9rdR3V1zF23VSUImsqLTZgkbd4ojqb+41JMmLqs4BsWiHuGNpfwrZ47A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=MvVvRaK9;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="OLj5/QXv";
	arc=none smtp.remote-ip=202.12.124.141
Received: from flow-b6-smtp.messagingengine.com (flow-b6-smtp.messagingengine.com [202.12.124.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7CD3606A6B0
	for <linux-unionfs@vger.kernel.org>; Thu, 17 Dec 2026 16:13:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7CD3606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=MvVvRaK9;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=OLj5/QXv
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 676FF130019C
	for <linux-unionfs@vger.kernel.org>; Thu, 17 Dec 2026 11:13:45 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Thu, 17 Dec 2026 11:13:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797524023;
	 x=1797527623; bh=g4oUmE0TZQQYTedf+qDWg+peariUKTfA6lwGC3Hav4I=; b=
	MvVvRaK9apokAT6RKTV+fQe1nAKEBbt9hMUvLtcV7birJ0PmtBEozSVGTNukrSEk
	dKpSK07vZfPLRXw2VJtcVob11aFeAy7kriGo/nTsWxRHrKKLNiAyoDHMHHafAfOl
	LZs2YWM6q4mumk8O7BaL9ft6cO4lRSbtAd4xwQyHWfgdYnEy6VtC9w6s3a7MdZ6r
	65GVdOLMmjbhVDASyhWKrMKXcaeHwUOr0SZ8+5UdpFuF2qXF0kZy8AFJAjKFeMrR
	d1sdiu6lUECclyuk8vlRXY1m1VIl7RGLvjwSMiKXVUn5yWZ6uhojXpC7t2YMXbyn
	DDTyFpY4MmNqBc04rtb9Dw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797524023; x=
	1797527623; bh=g4oUmE0TZQQYTedf+qDWg+peariUKTfA6lwGC3Hav4I=; b=O
	Lj5/QXvSwaTddB5lNH/bhshm7guiIsLhT96EdpX3TF4KI2gG2db/aDH98iioTjDo
	As16XNJGmWNgonU0L3Gy7QwBf4s2Oaf3gS4NAIPJ1pj6u027isuD5KN8vUOJ9517
	i5gcgnrXxN0eskOQAYNOe8d6RfVwxxevyRydjcbAakrsW5gl9yursotSYfArEaoG
	DdRWmOMShdoV5UvMSnYzIs3fL6raIoyZYAj01lkubSM1ViPJCfTDI0rIic5AcsBz
	pSgy7NvausZ7/avugD+SK9Z49Ry5Wj5FlxqZ/BE1W2AkjkeBODjwhLsaRse50l0o
	e+MkP6GNEO63SSKg2+Fdw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797524023; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LXVuaW9uZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:HaxznXvIr3JyAruPSSZfDtSqN3Fa4pNhnyERWjHpFlVbW4y
	lwxcegN747pgYsQvuaNhpen/TSvoZs/WCebfWHBZaQ3v+llC9lA456w/vFgiMrTY
	E5k8luByk4+Zs5f8cIuTWx9n07U7IfD4jwSHJMvIIg9TvUzS4q2MfXhckxdO7KsK
	xt2EpwQi2ij6GWvfKuzPvY0s5b1r0cVAx8SVu4kohQROQrlvM7qd5WQYyiPwdyrT
	7jFH8YgJdAssvr0AUIiacEmn5kTEt7zTyYw46pIqdD9hmmIqDQ/XCp5SjUuTiVGs
	t+9Qc+dH+WQS/j9VrvXvlZEVsGucaMg/lVJJB/g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:NlA1jVphkOc/qIlrbVpb6MP9DGg8PlfBuGvd5Sj7Koo=:/4r0w2lgdnPeJ//x405gAdbDR7FeF9IiJZpcC+P1Ipk=;
X-ME-Sender: <xms:Nwoka-KYfttFRHg1mm0rsx2hcpyIm6Dkbl-2DIp4W8IdMjyvfoQ7nw>
    <xme:Nwoka05CfKctxF17smJ5L3Tl_VcFREamSQyKUSOPrBRC70lm0s_FQTzqCjGZUQiR8
    -Fux-ovycx_afPy9GQuwniN6QdI27Rb0HGGAhdt2G_ItmC4LZ1r7Q1s>
X-ME-Proxy-Cause: dmFkZTGCfsspkvcXvue0he5GCY0Kg+6acgyKHlyJ+FwKmVM4+q4m7T1RB+uH8Bi1KW60VI
    teTtJcJCOPTrkSaJLo3h8JiJwJA2EKEWiIFSi3UK51XFmjdg88yf9gtsx6br2NtNU1Co0r
    VkueMUHS5SSksHJ/rI66xqblY9bWJnNScAluBWmuiAyZCK85fDo6+hK6yq1dnL4CoRVeTw
    JmVDbPGg1jSogfqW9tGUNlM+sQDtejTitX3Ld1czIqEHKfYxdKpjcsxCoY01jDHS0wMZXh
    hQDMQpOtwblNthYG9uvzjK90djJrg8fImB+UtG277s8WeXvfBS7ilZ9z0fMxuj0oZUJXY8
    pf21jkcvVo27aHIk+LPGbfpaJQRDYKfXWtvmQWEhaH2FSai36EfomcnmQvuHEAgOnpSAKO
    pn7OcxBkDcWCUgtLpUiAGzgNY3iKCb4PIDvdEUeTQ4K4AIprlsyegLmrialNDOzXrNWwqa
    gX8rnDb4CsUfeDAeGaiyx3GCZBauMwet2tPgUOjbCmgDRJ8+ViLOim5IzSSYSe2yF6byPL
    YSALoqVF/cnhAnVJ4JbuYG8g0p3R4Kcfeu6nh3AbG1EomLtFUsCR3lugJDARB+3m9Md4cr
    3COxwYMzP2TSQGufBrowt+MQKI9TFqyxLBpcHqw6ZKGw5k9SZcqEe77JPiKw
X-ME-Proxy: <xmx:Nwoka3PUiTxFFA3BTHUu1lYlbckGwOpUn8xfonf6R1ne7A1CSt_wrw>
    <xmx:Nwoka4i0ub_tNK2T05Mg6oxUS8qSTE0_pA5CqPtT7UsvPFJOQLfZlQ>
    <xmx:NwokazCjp8eALs6qslxTpjpUkXLsYIr2CMteksL2KFjWrwrSeBzxRw>
    <xmx:Nwoka0WGoFGRcD9tyWykK1tTtORZ9bF6WT2wJbwy_A5tVhVuObmZJQ>
    <xmx:Nwoka8IpQgG589vGJ92dsdn3Hq4ird_nxMcv-MsjlkFsb6XxgYSn9Szq>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 6BB59B60070; Thu, 17 Dec 2026 11:13:43 -0500 (EST)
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
Date: Thu, 17 Dec 2026 11:13:23 -0500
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
Message-Id: <20261211-b4-ovl-containerized-sync-v8-5-38df60ef4bec@bacik.io>
In-Reply-To: <20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io>
References: <20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io>
Subject: [PATCH v8 5/9] ovl: add a list of the inodes that a sync has to write
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

syncfs() and unmount of an overlay write all of the upper filesystem,
because overlayfs does not know which upper inodes it has modified.

Add a list of the modified overlay inodes, so that a sync can ask the upper
inode of each what there is to write.  The list holds a reference, so
repeated lookups of a file do not keep adding entries.

Nothing tells overlayfs when an upper inode becomes clean, so drop the
clean inodes from the list when memory is needed.  Use the hooks of the
superblock's own shrinker, since reclaim in a memory cgroup would not run a
separate one that has no list_lru.

The hook only queues a work item, because dropping an inode can delete an
unlinked upper inode or write the timestamps that lazytime has deferred.
Both need locks under which filesystems allocate memory.  While the upper
filesystem is frozen, the work item only drops inodes that need neither,
though it can sleep until the thaw if it races with the deletion of a file.

When an inode is tracked, sample the wb_err of the upper mapping.  If
writeback fails from there on, the inode is not clean until a sync has
reported the error.

Nothing is tracked yet, and syncfs() still syncs the upper filesystem.

Suggested-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: Josef Bacik <josef@bacik.io>
---
 fs/overlayfs/Makefile    |   2 +-
 fs/overlayfs/overlayfs.h |  11 ++
 fs/overlayfs/ovl_entry.h |  12 ++
 fs/overlayfs/params.c    |   2 +
 fs/overlayfs/super.c     |   7 +-
 fs/overlayfs/sync.c      | 305 +++++++++++++++++++++++++++++++++++++++
 6 files changed, 337 insertions(+), 2 deletions(-)
 create mode 100644 fs/overlayfs/sync.c

diff --git a/fs/overlayfs/Makefile b/fs/overlayfs/Makefile
index 5648954f8588b..080fb902bafd8 100644
--- a/fs/overlayfs/Makefile
+++ b/fs/overlayfs/Makefile
@@ -6,4 +6,4 @@
 obj-$(CONFIG_OVERLAY_FS) += overlay.o
 
 overlay-objs := super.o namei.o util.o inode.o file.o dir.o readdir.o \
-		copy_up.o export.o params.o xattrs.o
+		copy_up.o export.o params.o xattrs.o sync.o
diff --git a/fs/overlayfs/overlayfs.h b/fs/overlayfs/overlayfs.h
index 4749979b4ebea..74e5ed1fe477b 100644
--- a/fs/overlayfs/overlayfs.h
+++ b/fs/overlayfs/overlayfs.h
@@ -65,6 +65,8 @@ enum ovl_inode_flag {
 	OVL_CONST_INO,
 	OVL_HAS_DIGEST,
 	OVL_VERIFIED_DIGEST,
+	/* On the list of inodes that a sync has to write, under i_lock */
+	OVL_TRACKED,
 };
 
 enum ovl_entry_flag {
@@ -903,6 +905,15 @@ struct inode *ovl_get_inode(struct super_block *sb,
 			    struct ovl_inode_params *oip);
 void ovl_copyattr(struct inode *to);
 
+/* sync.c */
+void ovl_track_init(struct ovl_fs *ofs);
+void ovl_track_exit(struct ovl_fs *ofs);
+void ovl_track_inode(struct inode *inode);
+void ovl_untrack_unlinked(struct inode *inode);
+void ovl_drop_tracked(struct ovl_fs *ofs);
+long ovl_nr_cached_objects(struct super_block *sb, struct shrink_control *sc);
+long ovl_free_cached_objects(struct super_block *sb, struct shrink_control *sc);
+
 /* vfs fileattr flags read from overlay.protattr xattr to ovl inode */
 #define OVL_PROT_I_FLAGS_MASK  (S_APPEND | S_IMMUTABLE)
 /* vfs fileattr flags copied from real to ovl inode */
diff --git a/fs/overlayfs/ovl_entry.h b/fs/overlayfs/ovl_entry.h
index 294f68340f415..0446c1afc4410 100644
--- a/fs/overlayfs/ovl_entry.h
+++ b/fs/overlayfs/ovl_entry.h
@@ -94,6 +94,14 @@ struct ovl_fs {
 	/* r/o snapshot of upperdir sb's only taken on volatile mounts */
 	errseq_t errseq;
 	bool casefold;
+	/* The inodes that syncfs() and unmount have to write, see sync.c */
+	spinlock_t track_lock;
+	struct list_head tracked;
+	atomic_long_t nr_tracked;
+	/* Drops clean inodes from the list when memory is needed */
+	struct work_struct release_work;
+	/* How many inodes reclaim has asked release_work to look at */
+	atomic_long_t release_nr;
 	/* ->layers, ->fs and ->creator_cred are read by rcu pathwalks */
 	struct rcu_head rcu;
 };
@@ -168,6 +176,10 @@ struct ovl_inode {
 	const char *redirect;
 	u64 version;
 	unsigned long flags;
+	/* On ofs->tracked */
+	struct list_head track_list;
+	/* wb_err of the upper mapping up to where a sync has reported it */
+	errseq_t wb_err;
 	struct inode vfs_inode;
 	struct dentry *__upperdentry;
 	struct ovl_entry *oe;
diff --git a/fs/overlayfs/params.c b/fs/overlayfs/params.c
index 3e503d0f08608..9133a2ea1c53c 100644
--- a/fs/overlayfs/params.c
+++ b/fs/overlayfs/params.c
@@ -863,6 +863,7 @@ int ovl_init_fs_context(struct fs_context *fc)
 	fc->ops			= &ovl_context_ops;
 
 	mutex_init(&ofs->whiteout_lock);
+	ovl_track_init(ofs);
 	return 0;
 
 out_err:
@@ -914,6 +915,7 @@ void ovl_free_fs(struct ovl_fs *ofs)
 	for (i = 0; i < ofs->numfs; i++)
 		free_anon_bdev(ofs->fs[i].pseudo_dev);
 
+	ovl_track_exit(ofs);
 	call_rcu(&ofs->rcu, ovl_free_fs_rcu);
 }
 
diff --git a/fs/overlayfs/super.c b/fs/overlayfs/super.c
index 56a802cd23aca..2371a4d529d58 100644
--- a/fs/overlayfs/super.c
+++ b/fs/overlayfs/super.c
@@ -220,6 +220,7 @@ static struct inode *ovl_alloc_inode(struct super_block *sb)
 	oi->__upperdentry = NULL;
 	oi->lowerdata_redirect = NULL;
 	oi->oe = NULL;
+	INIT_LIST_HEAD(&oi->track_list);
 	mutex_init(&oi->lock);
 
 	return &oi->vfs_inode;
@@ -251,8 +252,10 @@ static void ovl_put_super(struct super_block *sb)
 {
 	struct ovl_fs *ofs = OVL_FS(sb);
 
-	if (ofs)
+	if (ofs) {
+		ovl_drop_tracked(ofs);
 		ovl_free_fs(ofs);
+	}
 }
 
 /* Sync real dirty inodes in upper filesystem (if it exists) */
@@ -330,6 +333,8 @@ static const struct super_operations ovl_super_operations = {
 	.drop_inode	= inode_just_drop,
 	.put_super	= ovl_put_super,
 	.sync_fs	= ovl_sync_fs,
+	.nr_cached_objects = ovl_nr_cached_objects,
+	.free_cached_objects = ovl_free_cached_objects,
 	.statfs		= ovl_statfs,
 	.show_options	= ovl_show_options,
 };
diff --git a/fs/overlayfs/sync.c b/fs/overlayfs/sync.c
new file mode 100644
index 0000000000000..8d5c25e4c754f
--- /dev/null
+++ b/fs/overlayfs/sync.c
@@ -0,0 +1,305 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * The inodes that syncfs() and unmount have to write with fsync=relaxed.
+ *
+ * An overlay inode has no pages and no metadata of its own.  What is dirty,
+ * under writeback or deferred by lazytime is the state of the upper inode, and
+ * nothing tells overlayfs when it changes.  So overlayfs does not mirror that
+ * state.  It only remembers which overlay inodes were modified, and a sync
+ * asks the upper inode of each of them.
+ *
+ * ofs->tracked is the list of those overlay inodes, and it holds a reference to
+ * each.  An inode leaves it in a sync, when it is unlinked, or when memory is
+ * needed and its upper inode has become clean.
+ *
+ * OVL_TRACKED says that an inode is on the list.  It changes under i_lock.
+ * ofs->track_lock protects the list and nests inside i_lock.
+ */
+
+#include <linux/fs.h>
+#include <linux/list.h>
+#include <linux/mount.h>
+#include <linux/pagemap.h>
+#include <linux/workqueue.h>
+#include <linux/writeback.h>
+#include <linux/xattr.h>
+#include "overlayfs.h"
+
+/*
+ * Nobody needs an unlinked file to be durable, and the reference of the list
+ * would keep its disk space allocated.  An O_TMPFILE that can still get a name
+ * is not such a file, but it cannot get one without a dentry.  The caller holds
+ * i_lock.
+ */
+static bool ovl_unlinked(struct inode *inode)
+{
+	/* The link count of the overlay inode can be out of date */
+	if (ovl_inode_upper(inode)->i_nlink)
+		return false;
+
+	return !(inode_state_read(inode) & I_LINKABLE) ||
+	       hlist_empty(&inode->i_dentry);
+}
+
+/*
+ * Is there nothing that a sync would have to do for the upper inode?  The
+ * caller holds i_lock.
+ *
+ * Stores through a shared mapping dirty the pages without a call into
+ * overlayfs, so the inode has to stay tracked while there may be one.  The
+ * mapping holds the real file open for writing.  Read i_writecount first: the
+ * page cache tag is set before the last fput().
+ *
+ * That does not cover pages that are pinned through such a mapping.  A direct
+ * read into it that completes after the last munmap() and close() dirties them
+ * with nobody looking.
+ *
+ * An error that was not reported yet is something to do as well.
+ */
+static bool ovl_upper_clean(struct inode *inode)
+{
+	struct inode *upper = ovl_inode_upper(inode);
+	struct address_space *mapping = upper->i_mapping;
+
+	if (atomic_read_acquire(&upper->i_writecount) > 0)
+		return false;
+
+	return !mapping_tagged(mapping, PAGECACHE_TAG_DIRTY) &&
+	       !mapping_tagged(mapping, PAGECACHE_TAG_WRITEBACK) &&
+	       !(inode_state_read_once(upper) & (I_DIRTY_ALL | I_SYNC)) &&
+	       !filemap_check_wb_err(mapping, OVL_I(inode)->wb_err);
+}
+
+/* Returns false if @inode is on the list already, or is unlinked */
+static bool ovl_track_locked(struct inode *inode)
+{
+	struct ovl_fs *ofs = OVL_FS(inode->i_sb);
+
+	lockdep_assert_held(&inode->i_lock);
+
+	if (ovl_test_flag(OVL_TRACKED, inode) || ovl_unlinked(inode))
+		return false;
+
+	__iget(inode);
+	ovl_set_flag(OVL_TRACKED, inode);
+	spin_lock(&ofs->track_lock);
+	list_add_tail(&OVL_I(inode)->track_list, &ofs->tracked);
+	spin_unlock(&ofs->track_lock);
+	atomic_long_inc(&ofs->nr_tracked);
+
+	return true;
+}
+
+/* If this returns true, the caller has to drop the reference of the list */
+static bool ovl_untrack_locked(struct inode *inode)
+{
+	struct ovl_fs *ofs = OVL_FS(inode->i_sb);
+
+	lockdep_assert_held(&inode->i_lock);
+
+	if (!ovl_test_flag(OVL_TRACKED, inode))
+		return false;
+
+	ovl_clear_flag(OVL_TRACKED, inode);
+	spin_lock(&ofs->track_lock);
+	list_del_init(&OVL_I(inode)->track_list);
+	spin_unlock(&ofs->track_lock);
+	atomic_long_dec(&ofs->nr_tracked);
+
+	return true;
+}
+
+/*
+ * The upper inode was modified through this overlay, remember the overlay
+ * inode for syncfs() and unmount.  The caller holds a reference to @inode.
+ *
+ * Do not ask if the upper inode is dirty here.  Its dirty flags are cleared
+ * when its writeback starts, not when it completes.
+ *
+ * This takes i_lock even if @inode is tracked already.  So whoever takes @inode
+ * off the list either sees what the caller has done, or the caller finds the
+ * flag clear and puts @inode back.
+ */
+void ovl_track_inode(struct inode *inode)
+{
+	struct inode *upper = ovl_inode_upper(inode);
+
+	if (!ovl_tracks_dirty(OVL_FS(inode->i_sb)) || !upper)
+		return;
+
+	spin_lock(&inode->i_lock);
+	/* A sync reports what fails from here on, or what nobody has seen */
+	if (ovl_track_locked(inode))
+		OVL_I(inode)->wb_err = filemap_sample_wb_err(upper->i_mapping);
+	spin_unlock(&inode->i_lock);
+}
+
+/* The caller holds its own reference to @inode */
+static bool ovl_untrack_if(struct inode *inode, bool (*test)(struct inode *))
+{
+	bool done;
+
+	spin_lock(&inode->i_lock);
+	done = test(inode) && ovl_untrack_locked(inode);
+	spin_unlock(&inode->i_lock);
+
+	if (done)
+		iput(inode);
+	return done;
+}
+
+/*
+ * @inode may have lost its last link, or it is an O_TMPFILE that has lost its
+ * dentry.  The caller holds a reference to @inode.
+ */
+void ovl_untrack_unlinked(struct inode *inode)
+{
+	struct inode *upper = ovl_inode_upper(inode);
+
+	if (ovl_tracks_dirty(OVL_FS(inode->i_sb)) && upper && !upper->i_nlink)
+		ovl_untrack_if(inode, ovl_unlinked);
+}
+
+/*
+ * Get a reference to the first inode on @from, and move it to the end of @to.
+ * It stays tracked.
+ */
+static struct inode *ovl_next_tracked(struct ovl_fs *ofs,
+				      struct list_head *from,
+				      struct list_head *to)
+{
+	struct ovl_inode *oi;
+
+	guard(spinlock)(&ofs->track_lock);
+
+	oi = list_first_entry_or_null(from, struct ovl_inode, track_list);
+	if (!oi)
+		return NULL;
+
+	list_move_tail(&oi->track_list, to);
+	ihold(&oi->vfs_inode);
+	return &oi->vfs_inode;
+}
+
+/* Does only lazytime keep @upper from being clean? */
+static bool ovl_only_lazytime(struct inode *upper)
+{
+	return (inode_state_read_once(upper) & I_DIRTY_ALL) == I_DIRTY_TIME &&
+	       atomic_read(&upper->i_writecount) <= 0;
+}
+
+/*
+ * Drop @inode if its upper inode is clean.
+ *
+ * lazytime holds timestamps back for up to a day.  The last iput() would write
+ * them, but that cannot come while the overlay inode is tracked.  So hand them
+ * to the upper filesystem.  Nobody has asked for them to be on disk, so there
+ * is nothing to wait for.
+ */
+static void ovl_release_inode(struct vfsmount *mnt, struct inode *inode)
+{
+	struct inode *upper = ovl_inode_upper(inode);
+	int err;
+
+	if (ovl_untrack_if(inode, ovl_upper_clean) ||
+	    !ovl_only_lazytime(upper) || mnt_get_write_access(mnt))
+		return;
+
+	err = writeback_inode(upper);
+	mnt_put_write_access(mnt);
+	if (err)
+		errseq_set(&inode->i_sb->s_wb_err, err);
+
+	ovl_untrack_if(inode, ovl_upper_clean);
+}
+
+/*
+ * Look at up to @nr inodes on @list.  Dropping a clean one needs no write
+ * access, so that also works on an upper filesystem that is read-only or
+ * frozen.  Only drop an unlinked upper inode with a freeze kept out, because on
+ * a frozen filesystem its last iput() sleeps until the thaw.
+ */
+static void ovl_release_list(struct ovl_fs *ofs, struct list_head *list,
+			     long nr)
+{
+	struct vfsmount *mnt = ovl_upper_mnt(ofs);
+	struct inode *inode;
+
+	/* Leave each inode on @list, where a sync has to find it */
+	while (nr-- > 0 && (inode = ovl_next_tracked(ofs, list, list))) {
+		if (sb_start_write_trylock(mnt->mnt_sb)) {
+			ovl_release_inode(mnt, inode);
+			iput(inode);
+			sb_end_write(mnt->mnt_sb);
+		} else {
+			if (ovl_inode_upper(inode)->i_nlink)
+				ovl_untrack_if(inode, ovl_upper_clean);
+			iput(inode);
+		}
+		cond_resched();
+	}
+}
+
+static void ovl_release_work(struct work_struct *work)
+{
+	struct ovl_fs *ofs = container_of(work, struct ovl_fs, release_work);
+	long nr = atomic_long_xchg(&ofs->release_nr, 0);
+
+	nr = min(nr, atomic_long_read(&ofs->nr_tracked));
+	ovl_release_list(ofs, &ofs->tracked, nr);
+}
+
+long ovl_nr_cached_objects(struct super_block *sb, struct shrink_control *sc)
+{
+	return atomic_long_read(&OVL_FS(sb)->nr_tracked);
+}
+
+/*
+ * A tracked inode, its upper inode and the dentry of that cannot be reclaimed.
+ * While the upper inode is dirty that is as with any filesystem.  Afterwards
+ * nothing tells overlayfs, so look when memory is needed.
+ *
+ * Not from reclaim itself.  The reference that is dropped may be the last one
+ * to an upper inode that was unlinked, and handing over timestamps takes locks
+ * of an upper inode that is in use.  Filesystems allocate memory under the
+ * locks that both need.
+ */
+long ovl_free_cached_objects(struct super_block *sb, struct shrink_control *sc)
+{
+	struct ovl_fs *ofs = OVL_FS(sb);
+
+	atomic_long_add(sc->nr_to_scan, &ofs->release_nr);
+	queue_work(system_dfl_wq, &ofs->release_work);
+
+	return 0;
+}
+
+void ovl_track_init(struct ovl_fs *ofs)
+{
+	spin_lock_init(&ofs->track_lock);
+	INIT_LIST_HEAD(&ofs->tracked);
+	INIT_WORK(&ofs->release_work, ovl_release_work);
+}
+
+void ovl_track_exit(struct ovl_fs *ofs)
+{
+	WARN_ON(!list_empty(&ofs->tracked));
+}
+
+/*
+ * Unmount.  The sync of generic_shutdown_super() has written what it could, if
+ * the overlay is not read-only.  evict_inodes() has left alone what is still
+ * on the list.  Only the work item can still be looking at the list.
+ */
+void ovl_drop_tracked(struct ovl_fs *ofs)
+{
+	struct ovl_inode *oi, *next;
+
+	cancel_work_sync(&ofs->release_work);
+
+	list_for_each_entry_safe(oi, next, &ofs->tracked, track_list) {
+		list_del(&oi->track_list);
+		iput(&oi->vfs_inode);
+		cond_resched();
+	}
+}

