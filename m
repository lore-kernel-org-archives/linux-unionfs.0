Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524033;
	b=Yh6VpjpWZNmjBwnIkVWnKpNsM/RKYnI4tNgkLUizPiIXbPzN5H5lN2c6X0tsjJZPvkBW
	 8zGkxLr/2jyVSGaBssHJVR4Cz0W519v0CN5vDITaQngsgT5/eSnhGrGfqH3O6qET6+XTB
	 3OfUCtlJjCq5vBWtU0MTwoo4SxYNz8TPuHGdh8fFN8hHvtj2YSPwGEO5fTLrDZw4gwP2N
	 g1Z5nGgNexuDrSAHVwSlLM5k25yg84I1VAPgQ3jLsp6bdwxG6/F7BTVm4m0m/9KT48jlt
	 EUwHeM1SAYViVjaEexBoS4mM5RLO3EdPHxBh4UD9BGdhaHGMVeJmF5YAsODkSxeiqPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524033;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=oNUVQWJ+yDK/qNf8+jq6i1R8ziL72ibPfIIVX3wuQiw=;
	b=hzOa7bxsmyZHEe2fgPZ7WkJ3ga3u10vaEUR4IWQ37US/FEaGTGB5AEbNyVDL2K5i1hgv
	 4xzeBJ3bc3k2EFsar0FIBw8FvW0Q13PaJhmU2Eh3m1zKRYPomnMy2IsM+yntbpf0HAuvQ
	 bo9/fXxpnzs646QX76sYeTNPdDumSqxvG1YboPRsOtTGY+g/MbjzUXS045J3TIsOmX2Ol
	 KK5FCly0Tu+tx5KYRNfDet+4aBCTiBSUK3p9t3JxfvqNWeKH5bEk5Diqh9qvZV+0WDIRW
	 PhiyjbTv+f6SoiuZnLFE1ZQurnzZKxp74IgZpVRo2yb+MWcAm7QZGRgZeK7SkCH4JwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=Dx3hA6ku;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=NsPTV0gC;
	arc=none smtp.remote-ip=202.12.124.141
Received: from flow-b6-smtp.messagingengine.com (flow-b6-smtp.messagingengine.com [202.12.124.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A60A60A2624
	for <linux-unionfs@vger.kernel.org>; Thu, 17 Dec 2026 16:13:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A60A60A2624
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=Dx3hA6ku;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=NsPTV0gC
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 2A13B130019C
	for <linux-unionfs@vger.kernel.org>; Thu, 17 Dec 2026 11:13:52 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Thu, 17 Dec 2026 11:13:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797524030;
	 x=1797527630; bh=oNUVQWJ+yDK/qNf8+jq6i1R8ziL72ibPfIIVX3wuQiw=; b=
	Dx3hA6kuRsgcAgLM+1yPSNBSiPvs4kWLoDkMiIto77gIJtng+K28gBIlYuNT0yHN
	VxdRqTVyM3W/ZvxFJiWkY5IYSDLS+VfbDR9zPa7xELL29gf3aY+dGDPIZnuBpo42
	Z4bl0ONpFDVEcaRVRR5Mx25zR5XkdW35x83uewUcKLl3k5qRKXoUP+A7dEEVgkYj
	yrht3xWZqNak1UeT6nDq9Dk9pD+W1nvFWV0NfldbRmMTavls+pJk5a2ewkNGhuYA
	XTGxvEhXO+LefXj72spk/9t4ubnParFHXRUKdWuAp7dOe45e26ge/tK7HDJAhxH/
	cdZ37Vw24ym+DetTFovsHQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797524030; x=
	1797527630; bh=oNUVQWJ+yDK/qNf8+jq6i1R8ziL72ibPfIIVX3wuQiw=; b=N
	sPTV0gCNHm17ahcemeUEMiUpNKxdobm13Jl5w9Ngp1hiXgA4709vTyzAI8NG2uC4
	eD7VhDy0Gwh3s2UbvydRpWyxd4fxgCYBZzUpHOWXim/vtqSaY6ZTxZXDp2ITumq/
	O+tvqGiMIXt7tTmCbUlvcmqG4Yb2z+2bvz9aD1ukeV2A/1x1/gMpJcu4wBXmEKQR
	C1D6BYEzP4wrrnZRRhJylcUzVfNfDBRWmSdk5dYiRyNMnvNoMCjRVGlXKuRVeh9N
	b/+LIkq16r0BAPqWpy/Pwr+eBHSavRRp/oRkS8eJWWP0tJ2/fH5yCO8pSuPCSRTe
	tDS6wechJ4Pt/kDe+0qoA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797524030; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LXVuaW9uZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:CQnrRadIVtjqFp0iLGDIl2qeExOyPyw3sZHzUMsMYAS5CXv
	1gg4zQSicUQ4lFwZV5roIyaRt77IgC2jfvo5kLlJoVy9+rNkS45HxwQXd8WL4ukj
	aTMdfET5M1NFfgB+kGqoHeRPO6w7QHJuuEYQUAHn9nC6CP53/f7CWm0pXU/rPF0j
	QX78ryRj/tQPxVJVu+e07QR+VK7PqJogbIKqnjm8HgC82mAjbnDnesfsoxZLBzCs
	JDTFR2uN2EwFYYfM23cwhuKAnYii27JrlBBS2cvH2NAeR82P/9F9/SYhQiWL3di5
	q36Y+bzVUF5Gm+S1jOOlGrUicSZbI4cl3t2AiiQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:/hAtxiASCkITiAMcrK83fwW8SknMLhWtdLptQQt0yH4=:k+gDUGg6v6pqyy6vYOWy3QOEvF/1z9nPbP8sf4TVXbY=;
X-ME-Sender: <xms:Pgoka-5vAzaD1dEjx_deB-u-OoXvxSfKsB6anSPWGRZqvWpoXr1fRA>
    <xme:PgokaytQ_YQnriC5gs1kfXki7YduBj2v3sq8SXzRyrWJ9DPcSbnmqfb7lSS1ovddg
    ztAjVNyfxeyyOPsB0uhn6_V5R1tb-ZSU3LrdC9wxrDjTI-eSjiGMCoA>
X-ME-Proxy-Cause: dmFkZTEUv+1XuPXsfnnHB9JRFYkmC9bY+cHHMzEjGIgIRVkrJcXhoLweCWVfszjuKm1j4E
    PFaIg+O6CYZVJYNuPuZHa5wE14+a8/malyBShKjHydRdVjnr6kzgcUcZkiznnpeiOtKrxy
    HmPRRc1Bca7sJE5l36g1rr4fllMpEyGKqvGzjPLpCf+g3iQUMyNYU/O/3IcLPKZiCmWXXU
    w2ZSdb56elZnVtIgB/E9KpRkzh41ef4PjxNhbZOwkv7cd6/RDtFyNhiUpHFyBXHMjQ/PbS
    /XRrchhM06HEo5fH7dIFNGlMkLWtgfy895F6qjsQ26xmLYKb8qO8awybonzG9g/z++TOER
    AzkSQieWUdr0pwOzxOnxbEEV9xU8LHCMVuVLfyHa6FbGGxbhv1/YZLOgiD7Mnaz5aBHg18
    dU42m+s5GguDjxwJFSE3jLQOVJGWWrKaNoeiv6Zr5Ib01IXBSOfIF9iXBL3JnXC7joLSM5
    1wBw28dLZROaw/jtO4sd0MKaFFKP9qzmVyO4SIQsPpCCZ+60ojVPIIs6BaTTq09QvByqUT
    cWAnjBvLs9l8vYVVobsZTPdxjt2Uug8BGAKZzMevMsJFsp17e/WOgMj8XCFfMBONFkqmVB
    MZYMIBhm1ts07ysicBm2pCFhcY8WqcSoONbYo6gVt/yI7DFoqcuII/OMikJw
X-ME-Proxy: <xmx:Pgoka52Nh5ITnTj3KIBEmrlev20ykjvgmGL_PcDt2KZ1hjn1AVhs0A>
    <xmx:Pgoka1ShLhAUK2rsHiqo0THGmgOoSvcrepdoU4Hk7uHV7CWR6F6pJQ>
    <xmx:Pgoka9SwpnmRQBMB1uDiV1C_jBEmgGh0kZSQctu9O1gK9-nb-fJjjw>
    <xmx:Pgoka2UBZgg2YOafOfJwczXAux-r6I5NJOCPzI_KciYyyQ_wErPyEg>
    <xmx:Pgoka6V7uYpR_FxpxgHVOOhO3qxgE0z8aOk091z2vRpsQcbaKaCWbf8S>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 1E865B60071; Thu, 17 Dec 2026 11:13:50 -0500 (EST)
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
Date: Thu, 17 Dec 2026 11:13:29 -0500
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
Message-Id: <20261211-b4-ovl-containerized-sync-v8-8-38df60ef4bec@bacik.io>
In-Reply-To: <20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io>
References: <20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io>
Subject: [PATCH v8 8/9] ovl: implement containerized syncfs for overlayfs
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

From: Chengguang Xu <charliecgxu@tencent.com>

Now overlayfs can only sync own dirty inodes during syncfs,
so remove unnecessary sync_filesystem() on upper file system.

With many containers on one upper filesystem, stopping one of them stalls
until the dirty data of all the others is written.

With fsync=relaxed, which the default selects on most filesystems, take the
steps of sync_filesystem() for the tracked inodes only.  Do that for
syncfs(), unmount and a read-only remount, and move the code to sync.c.

In an emulated guest whose disk is throttled to 100 MB/s after a short
burst, unmounting an overlay with 4 MB of dirty data next to 192 MB of
other dirty data takes:

              before     after
    ext4     1896 ms     28 ms
    xfs      1881 ms     28 ms
    btrfs    2957 ms     99 ms

The writes of the overlay still queue behind I/O that is already submitted,
and a sync spends 31 to 55 ms on 10000 tracked inodes that are clean.

A sync now also returns the error of earlier writeback of a tracked inode,
unless the upper filesystem is frozen or read-only.  A read-only remount
fails if it is the first sync to see such an error.

Upper inodes that have no overlay inode, like whiteouts, are not tracked.
They rely on sync_fs_and_bdev(), which covers them on ext4, xfs and btrfs.
A sync can also miss pages that a direct read into a shared mapping dirties
after the last munmap() and close().

Signed-off-by: Chengguang Xu <charliecgxu@tencent.com>
[josef: everything after the first paragraph]
Signed-off-by: Josef Bacik <josef@bacik.io>
---
 Documentation/filesystems/overlayfs.rst |  10 +-
 fs/overlayfs/overlayfs.h                |   2 +
 fs/overlayfs/ovl_entry.h                |   3 +
 fs/overlayfs/params.c                   |  14 +-
 fs/overlayfs/super.c                    |  39 -----
 fs/overlayfs/sync.c                     | 216 ++++++++++++++++++++++++
 6 files changed, 233 insertions(+), 51 deletions(-)

diff --git a/Documentation/filesystems/overlayfs.rst b/Documentation/filesystems/overlayfs.rst
index 61d6180c9e3d2..1917d47b1c4f1 100644
--- a/Documentation/filesystems/overlayfs.rst
+++ b/Documentation/filesystems/overlayfs.rst
@@ -840,7 +840,15 @@ Traditionally, syncfs(2) and unmount of an overlay sync the entire upper
 filesystem, including the dirty data of other overlays that share it.
 Overlayfs can be told to only write back the files that were modified
 through the overlay, and then ask the upper filesystem to commit its
-metadata.
+metadata and write its block device.
+
+In that mode syncfs(2) also returns the error of writeback of such a file
+that has failed earlier, like fsync(2) on the file does.  As after fsync(2),
+a file that is opened on the upper filesystem later does not get that error
+any more.  A read-only remount of the overlay fails with such an error once.
+While the upper filesystem is frozen or read-only, a sync of the overlay does
+nothing, so the error is only returned once that filesystem is writable again.
+If an error has made it read-only, syncfs(2) fails with EROFS.
 
 On traditional local filesystems with a single journal (e.g. ext4, xfs),
 fsync on a file also persists the parent directory changes, because they
diff --git a/fs/overlayfs/overlayfs.h b/fs/overlayfs/overlayfs.h
index 818d085f35a25..37a810478327b 100644
--- a/fs/overlayfs/overlayfs.h
+++ b/fs/overlayfs/overlayfs.h
@@ -914,6 +914,8 @@ void ovl_untrack_unlinked(struct inode *inode);
 void ovl_drop_tracked(struct ovl_fs *ofs);
 long ovl_nr_cached_objects(struct super_block *sb, struct shrink_control *sc);
 long ovl_free_cached_objects(struct super_block *sb, struct shrink_control *sc);
+int ovl_sync_upper(struct super_block *sb);
+int ovl_sync_fs(struct super_block *sb, int wait);
 
 /* vfs fileattr flags read from overlay.protattr xattr to ovl inode */
 #define OVL_PROT_I_FLAGS_MASK  (S_APPEND | S_IMMUTABLE)
diff --git a/fs/overlayfs/ovl_entry.h b/fs/overlayfs/ovl_entry.h
index 0446c1afc4410..3d150c846aff3 100644
--- a/fs/overlayfs/ovl_entry.h
+++ b/fs/overlayfs/ovl_entry.h
@@ -97,6 +97,9 @@ struct ovl_fs {
 	/* The inodes that syncfs() and unmount have to write, see sync.c */
 	spinlock_t track_lock;
 	struct list_head tracked;
+	/* The part of that list that the running sync has taken */
+	struct list_head sync_todo;
+	struct list_head sync_done;
 	atomic_long_t nr_tracked;
 	/* Drops clean inodes from the list when memory is needed */
 	struct work_struct release_work;
diff --git a/fs/overlayfs/params.c b/fs/overlayfs/params.c
index 9133a2ea1c53c..724a25bfe9789 100644
--- a/fs/overlayfs/params.c
+++ b/fs/overlayfs/params.c
@@ -789,22 +789,14 @@ static int ovl_reconfigure(struct fs_context *fc)
 {
 	struct super_block *sb = fc->root->d_sb;
 	struct ovl_fs *ofs = OVL_FS(sb);
-	struct super_block *upper_sb;
-	int ret = 0;
 
 	if (!(fc->sb_flags & SB_RDONLY) && ovl_force_readonly(ofs))
 		return -EROFS;
 
-	if (fc->sb_flags & SB_RDONLY && !sb_rdonly(sb)) {
-		upper_sb = ovl_upper_mnt(ofs)->mnt_sb;
-		if (ovl_should_sync(ofs)) {
-			down_read(&upper_sb->s_umount);
-			ret = sync_filesystem(upper_sb);
-			up_read(&upper_sb->s_umount);
-		}
-	}
+	if (fc->sb_flags & SB_RDONLY && !sb_rdonly(sb) && ovl_should_sync(ofs))
+		return ovl_sync_upper(sb);
 
-	return ret;
+	return 0;
 }
 
 static const struct fs_context_operations ovl_context_ops = {
diff --git a/fs/overlayfs/super.c b/fs/overlayfs/super.c
index 7921c2510bc28..b0a508d812b56 100644
--- a/fs/overlayfs/super.c
+++ b/fs/overlayfs/super.c
@@ -267,45 +267,6 @@ static void ovl_put_super(struct super_block *sb)
 	}
 }
 
-/* Sync real dirty inodes in upper filesystem (if it exists) */
-static int ovl_sync_fs(struct super_block *sb, int wait)
-{
-	struct ovl_fs *ofs = OVL_FS(sb);
-	struct super_block *upper_sb;
-	int ret;
-
-	ret = ovl_sync_status(ofs);
-
-	if (ret < 0)
-		return -EIO;
-
-	if (!ret)
-		return ret;
-
-	/*
-	 * Not called for sync(2) call or an emergency sync (SB_I_SKIP_SYNC).
-	 * All the super blocks will be iterated, including upper_sb.
-	 *
-	 * If this is a syncfs(2) call, then we do need to call
-	 * sync_filesystem() on upper_sb, but enough if we do it when being
-	 * called with wait == 1.
-	 */
-	if (!wait)
-		return 0;
-
-	upper_sb = ovl_upper_mnt(ofs)->mnt_sb;
-
-	down_read(&upper_sb->s_umount);
-	ret = sync_filesystem(upper_sb);
-	up_read(&upper_sb->s_umount);
-
-	/* syncfs(2) only checks the superblock of the overlay for this */
-	if (!ret && sb_emergency_ro(upper_sb))
-		ret = -EROFS;
-
-	return ret;
-}
-
 /**
  * ovl_statfs
  * @dentry: The dentry to query
diff --git a/fs/overlayfs/sync.c b/fs/overlayfs/sync.c
index 8d5c25e4c754f..d204daabc1c72 100644
--- a/fs/overlayfs/sync.c
+++ b/fs/overlayfs/sync.c
@@ -14,8 +14,12 @@
  *
  * OVL_TRACKED says that an inode is on the list.  It changes under i_lock.
  * ofs->track_lock protects the list and nests inside i_lock.
+ *
+ * A sync walks the inodes by moving them from ofs->sync_todo to ofs->sync_done.
+ * Those count as part of the list, and are empty when no sync is running.
  */
 
+#include <linux/blkdev.h>
 #include <linux/fs.h>
 #include <linux/list.h>
 #include <linux/mount.h>
@@ -247,6 +251,9 @@ static void ovl_release_work(struct work_struct *work)
 
 	nr = min(nr, atomic_long_read(&ofs->nr_tracked));
 	ovl_release_list(ofs, &ofs->tracked, nr);
+	/* Reclaim cannot wait until a slow sync gets to the clean inodes */
+	ovl_release_list(ofs, &ofs->sync_todo, nr);
+	ovl_release_list(ofs, &ofs->sync_done, nr);
 }
 
 long ovl_nr_cached_objects(struct super_block *sb, struct shrink_control *sc)
@@ -278,6 +285,8 @@ void ovl_track_init(struct ovl_fs *ofs)
 {
 	spin_lock_init(&ofs->track_lock);
 	INIT_LIST_HEAD(&ofs->tracked);
+	INIT_LIST_HEAD(&ofs->sync_todo);
+	INIT_LIST_HEAD(&ofs->sync_done);
 	INIT_WORK(&ofs->release_work, ovl_release_work);
 }
 
@@ -303,3 +312,210 @@ void ovl_drop_tracked(struct ovl_fs *ofs)
 		cond_resched();
 	}
 }
+
+/* Start to write the data of the upper inode */
+static int ovl_start_inode(struct inode *inode)
+{
+	return filemap_fdatawrite(ovl_inode_upper(inode)->i_mapping);
+}
+
+/* Write the upper inode and the data that is dirty by now, without waiting */
+static int ovl_write_inode(struct inode *inode)
+{
+	return writeback_inode(ovl_inode_upper(inode));
+}
+
+/*
+ * Wait for the data of the upper inode, whoever has started to write it.
+ * @inode comes off the list first, so a later modification tracks it again.
+ * The caller holds its own reference to @inode.
+ *
+ * Writeback of the upper inode that has failed since @inode was tracked,
+ * whoever has done it, shows in the wb_err of the mapping.  Unlike AS_EIO, that
+ * is not cleared when somebody else checks it.
+ *
+ * btrfs records an error after it has ended writeback.  If that is too late for
+ * the look here, the error is reported once the inode is modified again.
+ */
+static int ovl_wait_inode(struct inode *inode)
+{
+	struct inode *upper = ovl_inode_upper(inode);
+	struct ovl_inode *oi = OVL_I(inode);
+	errseq_t since;
+	bool tracked;
+	int err;
+
+	spin_lock(&inode->i_lock);
+	/* A copy, because tracking @inode again takes a new sample */
+	since = oi->wb_err;
+	tracked = ovl_untrack_locked(inode);
+	spin_unlock(&inode->i_lock);
+
+	/* It was just unlinked, or the work item has seen it clean */
+	if (!tracked)
+		return 0;
+
+	filemap_fdatawait_keep_errors(upper->i_mapping);
+
+	spin_lock(&inode->i_lock);
+	err = errseq_check_and_advance(&upper->i_mapping->wb_err, &since);
+	oi->wb_err = since;
+	/*
+	 * An unlink could not untrack @inode while it was off the list, so
+	 * this relies on ovl_track_locked() to check the link count again.
+	 */
+	if (!ovl_upper_clean(inode))
+		ovl_track_locked(inode);
+	spin_unlock(&inode->i_lock);
+	iput(inode);
+
+	return err;
+}
+
+/*
+ * Move each inode that is on @list now to ofs->sync_done, and call @fn for it.
+ * An unlink or the work item can untrack an inode at any time.
+ *
+ * An error goes to s_wb_err before the caller drops s_sync_lock, so a syncfs()
+ * that has waited for its turn reports it as well.
+ */
+static int ovl_walk_tracked(struct super_block *sb, struct list_head *list,
+			    int (*fn)(struct inode *))
+{
+	struct ovl_fs *ofs = OVL_FS(sb);
+	struct list_head *todo = &ofs->sync_todo;
+	struct blk_plug plug;
+	struct inode *inode;
+	int err, ret = 0;
+
+	spin_lock(&ofs->track_lock);
+	list_splice_init(list, todo);
+	spin_unlock(&ofs->track_lock);
+
+	/* Let the writes of small files merge, like the flusher does */
+	blk_start_plug(&plug);
+	while ((inode = ovl_next_tracked(ofs, todo, &ofs->sync_done))) {
+		err = fn(inode);
+		if (err)
+			errseq_set(&sb->s_wb_err, err);
+		ret = ret ?: err;
+		iput(inode);
+		if (need_resched()) {
+			/* cond_resched() does not unplug */
+			blk_finish_plug(&plug);
+			cond_resched();
+			blk_start_plug(&plug);
+		}
+	}
+	blk_finish_plug(&plug);
+
+	return ret;
+}
+
+/*
+ * syncfs(), unmount and a read-only remount with fsync=relaxed: take the steps
+ * of sync_filesystem() on @upper_sb, but only write the tracked inodes.
+ *
+ * The caller holds s_umount of @upper_sb.  That keeps a remount out, and keeps
+ * a freeze from going past SB_FREEZE_WRITE.
+ */
+static int ovl_sync_tracked(struct super_block *sb,
+			    struct super_block *upper_sb)
+{
+	struct ovl_fs *ofs = OVL_FS(sb);
+	int err, ret;
+
+	/*
+	 * SB_FREEZE_WRITE does not count as frozen.  freeze_super() has dropped
+	 * s_umount to wait for the writers, and has not written anything yet.
+	 *
+	 * Leave the list as it is.  A freeze succeeds even if writing the data
+	 * of a file fails, and a later sync has to report that.
+	 */
+	if (sb_rdonly_any(upper_sb) ||
+	    upper_sb->s_writers.frozen == SB_FREEZE_COMPLETE)
+		return 0;
+
+	/*
+	 * Syncs take turns, or one would miss the inodes that another holds.
+	 *
+	 * Only syncfs() can be killed here.  Every sync holds s_umount of the
+	 * overlay, and unmount and remount hold it exclusively.  So they find
+	 * the mutex free, and get it even with a fatal signal pending.
+	 */
+	ret = mutex_lock_killable(&sb->s_sync_lock);
+	if (ret)
+		return ret;
+
+	/*
+	 * What is tracked after this is left to the next sync.  Only the last
+	 * walk waits, so that the I/O of all inodes overlaps.  It also takes
+	 * every inode off ofs->sync_done.
+	 */
+	ret = ovl_walk_tracked(sb, &ofs->tracked, ovl_start_inode);
+	err = sync_fs_and_bdev(upper_sb, false);
+	ret = ret ?: err;
+	err = ovl_walk_tracked(sb, &ofs->sync_done, ovl_write_inode);
+	ret = ret ?: err;
+	err = ovl_walk_tracked(sb, &ofs->sync_done, ovl_wait_inode);
+	ret = ret ?: err;
+	mutex_unlock(&sb->s_sync_lock);
+
+	/* This also has to cover upper inodes that have no overlay inode */
+	err = sync_fs_and_bdev(upper_sb, true);
+
+	return ret ?: err;
+}
+
+/* The caller holds s_umount of the overlay */
+int ovl_sync_upper(struct super_block *sb)
+{
+	struct ovl_fs *ofs = OVL_FS(sb);
+	struct super_block *upper_sb = ovl_upper_mnt(ofs)->mnt_sb;
+	int ret;
+
+	down_read(&upper_sb->s_umount);
+	if (ovl_should_sync_upper_fs(ofs))
+		ret = sync_filesystem(upper_sb);
+	else
+		ret = ovl_sync_tracked(sb, upper_sb);
+	up_read(&upper_sb->s_umount);
+
+	return ret;
+}
+
+/* Sync real dirty inodes in upper filesystem (if it exists) */
+int ovl_sync_fs(struct super_block *sb, int wait)
+{
+	struct ovl_fs *ofs = OVL_FS(sb);
+	struct super_block *upper_sb;
+	int ret;
+
+	ret = ovl_sync_status(ofs);
+
+	if (ret < 0)
+		return -EIO;
+
+	if (!ret)
+		return ret;
+
+	/*
+	 * Not called for sync(2) call or an emergency sync (SB_I_SKIP_SYNC).
+	 * All the super blocks will be iterated, including upper_sb.
+	 *
+	 * If this is a syncfs(2) call, then we do need to sync upper_sb, but
+	 * enough if we do it when being called with wait == 1.
+	 */
+	if (!wait)
+		return 0;
+
+	upper_sb = ovl_upper_mnt(ofs)->mnt_sb;
+
+	ret = ovl_sync_upper(sb);
+
+	/* syncfs(2) only checks the superblock of the overlay for this */
+	if (!ret && sb_emergency_ro(upper_sb))
+		ret = -EROFS;
+
+	return ret;
+}

