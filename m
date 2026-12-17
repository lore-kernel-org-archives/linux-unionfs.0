Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524031;
	b=jV/3JkfyQ1/uHgjpYEaiSCJZNMvj5cRxTHTYjY8rc/iorfcMbRywcKmCQN70qW2NLxO8
	 Tl1NN1HgZWsBUwt+QQhX2u/40s4ZkT2agCnBjNjjjkNwCJwVYS4wHSw57YNnZt25Zrmku
	 /eozfMCIa9UC6naTwjHdLXw/ZWHdTsPXMYSPmQxt36+qHd+3IKQNyai8fcuu1mDEbisbj
	 SqGE4vSO1RUrhFirSdK+Sdl7FUYU9a3QIx14psGPujMo6+cOF1qBq7VGHAb6wXJnKVngx
	 VaeLXDbR5nrrnmQ2jhui8U+ofKpBG2579ICmFd/bMe5/TsUqwWfeXOnr7YjhhFn64hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524031;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=pHH2ZLqrF9G1bNbW08aqM4qLJW5ajps0N8LWnehU35o=;
	b=Rl4XM8JO/pbclBvbPIxLVIo1obIVUZbnCJmoe5cYsWsPG7qJpY/YyQ8igwl4WsuLH9MB
	 JXzsWCW46oDaUAnDr8jcoiKajnKYlHy5TtITxQSRPbFNKYFfX3VZsqu9rhWPEt47tQIvE
	 i6thjQAy0pf9A77KmuHHdgJcbF1LPUHVOp/SWbPrEVe3titONZb8IgtcEGod22vSwOZqz
	 AqrjZC28euLAnbECyVvl7KJzDy5/zIhpf+ONgr/clLULhhLt893HQbWCryNB5m5TIpvuz
	 +Gy4SwiH9HT5NgVKjh0wixkcldeREKNpe0qpYJh6afekK2zxNPgkfRmb4BDN3t2baog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=GpoXqPm3;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="w+if7/vM";
	arc=none smtp.remote-ip=202.12.124.141
Received: from flow-b6-smtp.messagingengine.com (flow-b6-smtp.messagingengine.com [202.12.124.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59E3C606A32C
	for <linux-unionfs@vger.kernel.org>; Thu, 17 Dec 2026 16:13:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59E3C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=GpoXqPm3;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=w+if7/vM
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id D8A8C13001B0
	for <linux-unionfs@vger.kernel.org>; Thu, 17 Dec 2026 11:13:50 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Thu, 17 Dec 2026 11:13:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797524029;
	 x=1797527629; bh=pHH2ZLqrF9G1bNbW08aqM4qLJW5ajps0N8LWnehU35o=; b=
	GpoXqPm3QeiRadHUlUzt7YKx+vlARvc84bJrtbXXh2ABSCrnZh3uJbdEqE+KLUd/
	nMGtSj2w7uDzIqLK/MQgfPPOVvH0mygc4HzB7kDSwWZTFG6+B2KOz9l2Ub8JKHNd
	AkjygB15E0tf59iT/y8/YT4vp7HsSYsxzVzbsDTJtjwzhcv2sLSdoTaMvg8fmVWp
	rJ+AwEk3LM5XcEiTTlXrl3TweE04LgKMrqaqPiHvKNsKZYAJstn/zW02TK+aUjrK
	Jox6btTIAionSNOqkKQC5jS/GRht/dZ7QZBmfLwZjo132TDn/sUWuGWJd8vLlhro
	w8iF/nCSNJWSfD4XQVRGnQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797524029; x=
	1797527629; bh=pHH2ZLqrF9G1bNbW08aqM4qLJW5ajps0N8LWnehU35o=; b=w
	+if7/vMU/NHjcslCyY7BG7ry9utwLwwJrScAgqbKTXHRw9Itcn/1SQOYhnewrQw4
	v7w/KnrsJ2xvXwPEmQNwtwcSj//X/i4AzwZWgeN5QN0axIfxI9JmdkY+lMfUCfBV
	5D1nnyQmqj0YSEBNZ3z1Sgoz7i3l3dmgtXYmU8pB0phMzfByqKDxexoRR+4cSh/K
	6q0OIN2ZTu9Q2EtUse7/9G+ZUTw4zQt3eev1cGqJ2Pzyp75MQrqtQbLSQU2+4b+F
	PJi6bzLhujSFl4nJLcD0TUvMDeKF+2GyjlgfG6lf8bB9IPjmlhf2zbH8YgxAq5Fs
	OjvY6ga65G1TX5F1+BcYg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797524029; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LXVuaW9uZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:WAsD47CThr2XfdiNAKea88NbaJgIShHwp4dMCzt3h1mH7M9
	yiAi2gVbPRr32lLCHcEMfr3L4TNwDq5yr17yo/DhLzI4UjhhjF6RzEOGWpH8n8Ak
	OgjO/wNduCTMFia42w9oXMZehYkXWlLHLWSET4wJVC7CQJ3um60A3wlEhZ6qLgQh
	QN0j1/VLBZL3tAvvM+ah8Jep6mqxStaWKB+k07qppBK5vPZIkDE19rDLNQl9bAsY
	wXKs+4hxbe9XqxgF2g5mjUFrjbY6cKWvvqzRcxYvpCWHmY9ndwHI6gUoBot7fVgW
	4nMbeY7cM1+//GXrQvRWk2ve/1VUX6oaoxyvxgA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:bD6thmR4MATR9r13TA0WmZTmn3dZMUrPwAbjSjPHROQ=:2zZBwstLys77lIArABgikIDYnsVWkOB4Zg3vX9JltDk=;
X-ME-Sender: <xms:PAoka3Pfnzw70Iad2v5CicD7DcpBoTMxCDOpmIO2aOivrojhbNHGIw>
    <xme:PAoka8xJZgZfGZniZ02Jgh-7eXHX7wlh31CFIUSJCeFDi3j7D-9x8Nz7t5YHOYMrQ
    SBKj2GX9wKn9iL0zX0uE5j60sLGWzJVTnCtYGOiloy8_VJl2Y9FgDwBOQ>
X-ME-Proxy-Cause: dmFkZTEhhoa818wapLupnTJljGcqrjTXST/T7PikKBgbK3/Xqek2Fd+k3gU8Vt+n+DClke
    Goe4oLL4+Nh6reyHCgNh1fmztBHTKpFq4YE5omj4P63fSOEDuxKtiXQYhe1g1B9crS2ZSH
    3ttrw9R/SOB76aFNPYhXP92FUvh+7/xMHieskzHxvao0FydlGMx2ysGAVgYaZoW0FfOMmd
    VfaalYoi1SicELFPqKr6IzMUqHnoduGnt2InXAdUq94ecyGDA8PODWop8IypeF6Iq7Nc5v
    0ovmKUuxldpGW+1KJWYwrMIdym9xwsf5dlMbmCVTkpZogVZpWjeQZS3CmGAK2TSf/61SiT
    9jjXZ3vUsL0Hfh2PVdm/6r3pKvGl+r1H1bII+AbkBLYRDHvMcktJR3T9LPkL4mBsqDSmJ/
    5O6ylpMfZE3I1AloD0Jw0mR+xg6A9ZLy4EuReGhPLgeG30ShcavRe7GFgk/BwjRvB8Zt1S
    /WlxIxeMzun4Gf5Vf4dhoBYC6YMDGGdm63wyI/x03+WqtV535zgeL5eTi24WyAqB14D+pq
    CrCaBpQ5m63PoaXdd5tl6v2M26XMjEkkz+i6/pdBzeUaxvfh3f0RYA2zad3cHyl6p8Vruv
    YRH91o0U+s/2JKH7SiqkpjesgQ5CM5ZdHjXZAalfB7+vXow690s3ZdPJ0qvw
X-ME-Proxy: <xmx:PAokawIJRevF9W-dBS9UfzzwWTScdcijgUrhnjp8hUvf76ikIa2Ekg>
    <xmx:PAoka1Xp1Gxh5ST0CCAHAidy76GyMNNxekHFVEn7CjaQVA2llw2F0w>
    <xmx:PAoka0E_EJDOG1gBH29NQ4oSL1fW-_sVccMnoqkMrHhcrfOcZE4O4Q>
    <xmx:PAoka86TyTuPPfWOSSvAtXu0p20jZ-BDiAwPKaxxZnF9lxVBTMF25w>
    <xmx:PAoka4I9TU7hOlWxK3S9LrFKR0l98X7S6FiLg8OK1tq_a_RNOT1vAJja>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id D7361B6006F; Thu, 17 Dec 2026 11:13:48 -0500 (EST)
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
Date: Thu, 17 Dec 2026 11:13:28 -0500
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
Message-Id: <20261211-b4-ovl-containerized-sync-v8-7-38df60ef4bec@bacik.io>
In-Reply-To: <20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io>
References: <20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io>
Subject: [PATCH v8 7/9] ovl: track an inode when it is modified
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

A sync that writes only the tracked inodes misses any modification that
leaves its inode off the list.

Track the inode in ovl_copyattr(), where most modifications end.  Also
track it in ovl_drop_write() and ovl_rename_end(), which cover a new inode
or link and an operation that fails halfway.  These need their own call:

 - copy up, for the inode and for its parent
 - atime updates
 - shared writable mappings
 - the xattrs that mount sets on the root
 - the "origin" xattr that lookup sets on a merge directory
 - a parent that is modified by an operation that then fails
 - a truncate, before it dirties a page whose writeback may fail

Untrack an inode when its upper inode loses the last link, because the
reference would keep its disk space allocated.  An O_TMPFILE stays tracked
while it can still get a name.

syncfs() does not look at the list yet.

Based on work by Chengguang Xu.

Link: https://lore.kernel.org/r/20211122030038.1938875-1-cgxu519@mykernel.net
Suggested-by: Amir Goldstein <amir73il@gmail.com>
Suggested-by: Miklos Szeredi <miklos@szeredi.hu>
Signed-off-by: Josef Bacik <josef@bacik.io>
---
 fs/overlayfs/copy_up.c   |  9 +++++++++
 fs/overlayfs/dir.c       |  9 +++++++++
 fs/overlayfs/file.c      |  7 ++++++-
 fs/overlayfs/inode.c     | 17 ++++++++++++++---
 fs/overlayfs/namei.c     |  9 +++++++--
 fs/overlayfs/overlayfs.h |  1 +
 fs/overlayfs/super.c     | 15 +++++++++++++++
 fs/overlayfs/util.c      | 24 ++++++++++++++++++++++--
 8 files changed, 83 insertions(+), 8 deletions(-)

diff --git a/fs/overlayfs/copy_up.c b/fs/overlayfs/copy_up.c
index c147ad155b79e..f5c89af79e15a 100644
--- a/fs/overlayfs/copy_up.c
+++ b/fs/overlayfs/copy_up.c
@@ -1223,6 +1223,15 @@ static int ovl_copy_up_one(struct dentry *parent, struct dentry *dentry,
 			err = ovl_link_up(&ctx);
 		if (!err && ovl_dentry_needs_data_copy_up_locked(dentry, flags))
 			err = ovl_copy_up_meta_inode_data(&ctx);
+		/*
+		 * All three write to the upper inode, and there may be no later
+		 * write that would track the overlay inode.  The first two
+		 * also add an entry to the upper inode of the parent, set its
+		 * "impure" xattr and restore its timestamps.
+		 */
+		ovl_track_inode(d_inode(dentry));
+		if (parent)
+			ovl_track_inode(d_inode(parent));
 		ovl_copy_up_end(dentry);
 	}
 	do_delayed_call(&done);
diff --git a/fs/overlayfs/dir.c b/fs/overlayfs/dir.c
index f1c23dda2f06d..9bb62c95d926b 100644
--- a/fs/overlayfs/dir.c
+++ b/fs/overlayfs/dir.c
@@ -401,6 +401,7 @@ static int ovl_create_upper(struct dentry *dentry, struct inode *inode,
 
 out_cleanup:
 	ovl_cleanup(ofs, upperdir, newdentry);
+	ovl_track_inode(d_inode(dentry->d_parent));
 	dput(newdentry);
 	return err;
 }
@@ -461,6 +462,8 @@ static struct dentry *ovl_clear_empty(struct dentry *dentry,
 
 	err = ovl_do_rename_rd(&rd);
 	end_renaming(&rd);
+	/* The caller tracks the parent, unless it fails after this */
+	ovl_track_inode(d_inode(dentry->d_parent));
 	if (err)
 		goto out_cleanup_unlocked;
 
@@ -586,6 +589,7 @@ static int ovl_create_over_whiteout(struct dentry *dentry, struct inode *inode,
 	err = ovl_instantiate(dentry, inode, newdentry, hardlink, NULL);
 	if (err) {
 		ovl_cleanup(ofs, upperdir, newdentry);
+		ovl_track_inode(d_inode(dentry->d_parent));
 		dput(newdentry);
 	}
 out_dput:
@@ -1367,6 +1371,11 @@ static int ovl_rename_upper(struct ovl_renamedata *ovlrd, struct list_head *list
 
 static void ovl_rename_end(struct ovl_renamedata *ovlrd)
 {
+	/* Both may have got xattrs, and ovl_drop_write() tracks only one */
+	ovl_track_inode(d_inode(ovlrd->old_dentry));
+	if (d_inode(ovlrd->new_dentry))
+		ovl_track_inode(d_inode(ovlrd->new_dentry));
+
 	if (ovlrd->update_nlink)
 		ovl_nlink_end(ovlrd->new_dentry);
 	else
diff --git a/fs/overlayfs/file.c b/fs/overlayfs/file.c
index 41a3daf3e0663..2681df7f31cdc 100644
--- a/fs/overlayfs/file.c
+++ b/fs/overlayfs/file.c
@@ -488,8 +488,13 @@ static int ovl_mmap(struct file *file, struct vm_area_struct *vma)
 		.cred = ovl_creds(file_inode(file)->i_sb),
 		.accessed = ovl_file_accessed,
 	};
+	int err;
 
-	return backing_file_mmap(of->realfile, vma, &ctx);
+	err = backing_file_mmap(of->realfile, vma, &ctx);
+	/* Stores through the mapping go straight to the upper inode */
+	if (!err && vma_is_shared_maywrite(vma))
+		ovl_track_inode(file_inode(file));
+	return err;
 }
 
 static long ovl_fallocate(struct file *file, int mode, loff_t offset, loff_t len)
diff --git a/fs/overlayfs/inode.c b/fs/overlayfs/inode.c
index f1c6df39d0ae4..6d4ca6f3dd2a2 100644
--- a/fs/overlayfs/inode.c
+++ b/fs/overlayfs/inode.c
@@ -84,6 +84,10 @@ int ovl_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 		if (err)
 			goto out_put_write;
 
+		/* Sample wb_err before a truncate dirties a page */
+		if (winode)
+			ovl_track_inode(dentry->d_inode);
+
 		inode_lock(upperdentry->d_inode);
 		with_ovl_creds(dentry->d_sb)
 			err = ovl_do_notify_change(ofs, upperdentry, attr);
@@ -582,11 +586,17 @@ int ovl_update_time(struct inode *inode, enum fs_update_time type,
 		};
 
 		if (upperpath.dentry) {
+			struct inode *upper = d_inode(upperpath.dentry);
+			struct timespec64 old = inode_get_atime(upper), new;
+
 			if (flags & IOCB_NOWAIT)
 				return -EAGAIN;
 			touch_atime(&upperpath);
-			inode_set_atime_to_ts(inode,
-					      inode_get_atime(d_inode(upperpath.dentry)));
+			new = inode_get_atime(upper);
+			inode_set_atime_to_ts(inode, new);
+			/* touch_atime() may have had nothing to do */
+			if (!timespec64_equal(&old, &new))
+				ovl_track_inode(inode);
 		}
 	}
 	return 0;
@@ -906,7 +916,8 @@ void ovl_inode_init(struct inode *inode, struct ovl_inode_params *oip,
 	oi->lowerdata_redirect = oip->lowerdata_redirect;
 
 	realinode = ovl_inode_real(inode);
-	ovl_copyattr(inode);
+	/* Nothing was changed, the inode is only being looked up */
+	__ovl_copyattr(inode);
 	ovl_copyflags(realinode, inode);
 	ovl_map_ino(inode, ino, fsid);
 }
diff --git a/fs/overlayfs/namei.c b/fs/overlayfs/namei.c
index ddf60254888a0..95f403a5d91cb 100644
--- a/fs/overlayfs/namei.c
+++ b/fs/overlayfs/namei.c
@@ -958,7 +958,8 @@ static int ovl_fix_origin(struct ovl_fs *ofs, struct dentry *dentry,
 	ovl_drop_write(dentry);
 out:
 	kfree(fh);
-	return err;
+	/* Return 1 so that the caller tracks the inode once it exists */
+	return err ? err : 1;
 }
 
 static int ovl_maybe_validate_verity(struct dentry *dentry)
@@ -1131,6 +1132,7 @@ static int ovl_lookup_layers(struct ovl_lookup_ctx *ctx, struct ovl_lookup_data
 	struct dentry *origin = NULL;
 	bool upperopaque = false;
 	bool uppermetacopy = false;
+	bool origin_fixed = false;
 	int metacopy_size = 0;
 	unsigned int i;
 	int err;
@@ -1210,10 +1212,11 @@ static int ovl_lookup_layers(struct ovl_lookup_ctx *ctx, struct ovl_lookup_data
 		 */
 		if (ctx->upperdentry && !ctx->ctr && !ofs->noxattr && d->is_dir) {
 			err = ovl_fix_origin(ofs, dentry, this, ctx->upperdentry);
-			if (err) {
+			if (err < 0) {
 				dput(this);
 				return err;
 			}
+			origin_fixed = err;
 		}
 
 		/*
@@ -1405,6 +1408,8 @@ static int ovl_lookup_layers(struct ovl_lookup_ctx *ctx, struct ovl_lookup_data
 		d->lowerdata_redirect = NULL;
 
 		ctx->inode = inode;
+		if (origin_fixed)
+			ovl_track_inode(inode);
 		if (ctx->upperdentry && !uppermetacopy)
 			ovl_set_flag(OVL_UPPERDATA, ctx->inode);
 
diff --git a/fs/overlayfs/overlayfs.h b/fs/overlayfs/overlayfs.h
index 74e5ed1fe477b..818d085f35a25 100644
--- a/fs/overlayfs/overlayfs.h
+++ b/fs/overlayfs/overlayfs.h
@@ -903,6 +903,7 @@ bool ovl_lookup_trap_inode(struct super_block *sb, struct dentry *dir);
 struct inode *ovl_get_trap_inode(struct super_block *sb, struct dentry *dir);
 struct inode *ovl_get_inode(struct super_block *sb,
 			    struct ovl_inode_params *oip);
+void __ovl_copyattr(struct inode *to);
 void ovl_copyattr(struct inode *to);
 
 /* sync.c */
diff --git a/fs/overlayfs/super.c b/fs/overlayfs/super.c
index 2371a4d529d58..7921c2510bc28 100644
--- a/fs/overlayfs/super.c
+++ b/fs/overlayfs/super.c
@@ -186,8 +186,16 @@ static int ovl_dentry_init(struct dentry *dentry)
 #define ovl_dentry_init NULL
 #endif
 
+/* An O_TMPFILE that has not got a name cannot get one without a dentry */
+static void ovl_d_iput(struct dentry *dentry, struct inode *inode)
+{
+	ovl_untrack_unlinked(inode);
+	iput(inode);
+}
+
 static const struct dentry_operations ovl_dentry_operations = {
 	.d_real = ovl_d_real,
+	.d_iput = ovl_d_iput,
 	.d_revalidate = ovl_dentry_revalidate,
 	.d_weak_revalidate = ovl_dentry_weak_revalidate,
 	.d_init = ovl_dentry_init,
@@ -196,6 +204,7 @@ static const struct dentry_operations ovl_dentry_operations = {
 #if IS_ENABLED(CONFIG_UNICODE)
 static const struct dentry_operations ovl_dentry_ci_operations = {
 	.d_real = ovl_d_real,
+	.d_iput = ovl_d_iput,
 	.d_revalidate = ovl_dentry_revalidate,
 	.d_weak_revalidate = ovl_dentry_weak_revalidate,
 	.d_hash = generic_ci_d_hash,
@@ -1657,6 +1666,12 @@ static int ovl_fill_super_creds(struct fs_context *fc, struct super_block *sb)
 		return -EINVAL;
 	}
 
+	/*
+	 * The mount may have set xattrs on the upper root.  This comes last,
+	 * because a failure above does not get to ovl_drop_tracked().
+	 */
+	ovl_track_inode(d_inode(sb->s_root));
+
 	return 0;
 
 out_free_oe:
diff --git a/fs/overlayfs/util.c b/fs/overlayfs/util.c
index 735707768a65a..b191645434928 100644
--- a/fs/overlayfs/util.c
+++ b/fs/overlayfs/util.c
@@ -50,9 +50,16 @@ void ovl_end_write(struct dentry *dentry)
 	sb_end_write(ovl_upper_mnt(ofs)->mnt_sb);
 }
 
+/*
+ * Whoever wanted to write may have modified the upper inode of @dentry, also if
+ * the operation has failed in the end.  So track the overlay inode for a sync.
+ */
 void ovl_drop_write(struct dentry *dentry)
 {
 	struct ovl_fs *ofs = OVL_FS(dentry->d_sb);
+
+	if (d_inode(dentry))
+		ovl_track_inode(d_inode(dentry));
 	mnt_drop_write(ovl_upper_mnt(ofs));
 }
 
@@ -938,6 +945,8 @@ int ovl_set_impure(struct dentry *dentry, struct dentry *upperdentry)
 	err = ovl_check_setxattr(ofs, upperdentry, OVL_XATTR_IMPURE, "y", 1, 0);
 	if (!err)
 		ovl_set_flag(OVL_IMPURE, d_inode(dentry));
+	/* Here, because the operation that needs this may still fail */
+	ovl_track_inode(d_inode(dentry));
 
 	return err;
 }
@@ -1242,6 +1251,7 @@ void ovl_nlink_end(struct dentry *dentry)
 			ovl_cleanup_index(dentry);
 	}
 
+	ovl_untrack_unlinked(inode);
 	ovl_inode_unlock(inode);
 }
 
@@ -1511,7 +1521,7 @@ int ovl_sync_status(struct ovl_fs *ofs)
 }
 
 /*
- * ovl_copyattr() - copy inode attributes from layer to ovl inode
+ * __ovl_copyattr() - copy inode attributes from layer to ovl inode
  *
  * When overlay copies inode information from an upper or lower layer to the
  * relevant overlay inode it will apply the idmapping of the upper or lower
@@ -1521,7 +1531,7 @@ int ovl_sync_status(struct ovl_fs *ofs)
  * map any lower or upper inode owned by id 1001 to id 1000. These mapping
  * helpers are nops when the relevant layer isn't idmapped.
  */
-void ovl_copyattr(struct inode *inode)
+void __ovl_copyattr(struct inode *inode)
 {
 	struct path realpath;
 	struct inode *realinode;
@@ -1545,3 +1555,13 @@ void ovl_copyattr(struct inode *inode)
 	i_size_write(inode, i_size_read(realinode));
 	spin_unlock(&inode->i_lock);
 }
+
+/*
+ * The attributes are copied because the real inode was modified through the
+ * overlay, so this is also where the overlay inode is tracked for a sync.
+ */
+void ovl_copyattr(struct inode *inode)
+{
+	__ovl_copyattr(inode);
+	ovl_track_inode(inode);
+}

