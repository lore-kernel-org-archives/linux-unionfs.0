Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797250545;
	b=kiOICvwr59Y0gRCsHSDZu68b57cZLgc1qsk4h4CwGiWVed+0LhzBOg1Pt5+jmsZfGQ0U
	 buefAXpsscZbaB213WMB2mHDCMv76NuA5mx/tpazIHrCllesml0t9t1S92hY0fcWCb/pu
	 jIVOFHHhcu68AuZZT/oSBNFse8d1A0HcVMoZJtkwywRg7ZEwa9Lkv1l9Zysndm5AbOwUJ
	 0C/l4MbG+vkYRFThhEKqIFL7N/d0ltcfNVmJfq9almJpBwV53QlCXaJKq33etpWJa7tEt
	 3nRZPikxoLb8CJ31Aep07WSuNy359gPMBebIsMUO3KSsIGBldrexz2Y7qwWujpWh6iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797250545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wBzWg1Am4t39FFMxQA/897ea7GS4NzoKtzWM9Trij7U=;
	b=biUxSc1TTgRu/qr+874LfHJApPTy+f8QuI19XYFf+xvvHijL2VSUny8u9Sf61akO5sZ5
	 7hSWA1Eh3CSpIUDBozgC1AiuPp1WBgqIcTkCYsL1rmMqsJpU2yuTdY8vxQYxVoOJWQKwi
	 MhebEODucKbCTvZO3JpwvD69lYELRqUlS/5+j2dJmfeD5rdrXwu7B4wWuZowIWr4Pge/X
	 nctW32OiBDLpXubS/ekAvWTm7IRvxakxeP/cKqj+5hMkynIAra8X/Ov2YgxkLozKmIrxw
	 xiP6hyT21hnUdN/xjypcsJp7MEjtTTmo/8wEFYSH4Kyzq5NL6sTsB1NG0E+H5yiV1ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qsBrO6H1;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81CFE606A327
	for <linux-unionfs@vger.kernel.org>; Mon, 14 Dec 2026 12:15:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81CFE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qsBrO6H1
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3866a784546so4322584eec.0
        for <linux-unionfs@vger.kernel.org>; Mon, 14 Dec 2026 04:15:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797250544; x=1797855344; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wBzWg1Am4t39FFMxQA/897ea7GS4NzoKtzWM9Trij7U=;
        b=qsBrO6H13aX18p5qVfI0u5L703IeIfvZl9YlW+lh4dpe+BrZjiHstjSSejMqVn069I
         CaYKRDAipq1eoG9ilbcOTlle/m0DQTKj8amNYg5u0l7j2H9GhXgs1oPtB9DioJu9TSI7
         8il7b4xxXJhku0v7umthWm/JMkf46c1qp/6x7G1ZkVltSWqRWqOXCmiVpT3Kcq2YLDEL
         EbAmLG7EDf4ZE4xgC2q0GIARreO1bSaj2FE9HPuu2h1IvM/Xtu2titRWkO3U35XZhlGC
         8VZtZM/zoUQQViDQ4Me6mrM+WDgxKKDpC2p/MI3PHh9XXKRLSRjSJBERRsJbUYUrGKVK
         ttSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797250544; x=1797855344;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wBzWg1Am4t39FFMxQA/897ea7GS4NzoKtzWM9Trij7U=;
        b=uwvGrrq4emmKgYGgQso9sPNyH1A1gai4Yt3QNA9zFozjbyuq3VPbbG1vH6s1FlSF3R
         dnQvDrd6BelHUtcbe5wJNzUy9myk+tOkGbB9HfUwo2d6wC2GRIVS28uwZGdri5/+i6M9
         lMDxUm2EtBH923g674WlH2aAO/oYdYsdxX06F2OU3MmVQHBRA1gZ/cnGVo4ek9skIMuo
         CO+DW5avVz/xRcYZdrZfYMS+l1eBvOn/IcaTLb3AkdHNQ5jfNNI4jTVeiX+LLRy5yu55
         YDshythUJ88AeI3sO/mrDZOiB/HB9S9dhqQeYWlSVUlWzmLKWr+gA5ulgSgvjVicM1uE
         pgeQ==
X-Gm-Message-State: AB4q+uG6Uc5PZupeuq0hKoDR3n0+prPPGyCm61Zw2n3nMmWFeXjqrzL4
	GVIIbOx1IF6wK7AjrSiyRCYqATayNmIYKzKcUp3PXBx7EJOoV2Djlo8luQOl5fH6vwg=
X-Gm-Gg: AZFdTZdSsTZnCTt1w5E68pNw9mPxNOoEpC42ZWbrTPbT/cGTTUdtrBMMEddV4ykLGEl
	7W4VjvTi2EFfTuWNV4werxlQbeliUVLiJLvNc9xuFtArJUo5xtLt9phO3D+k0Fbhc+U5Wvxq9tx
	7bawK0AjqSnwQ1gDi55Aw3/FfyXqV47hYb+53MoDfTsdtT6QoAY5cho/QD1PCNDoDvR2P22/LFd
	1iE/R96TSzZNNgWEJycMQ2OywnlvNyGIA6rqoy1qp3aSbOtsvAAW5oLlT5FF8ysOlPtF0mkunYa
	FbMTy/pwCEwieTeMCOeLGwxtjsXlJ4MopiuzfW2swS9f6aQVP0MbFlMDK7Lt46bWk0Xie1NgBkv
	r6mHe9YDnQjTsgujTquSNz95XnBCVZ0JKyn6Pyc9IeTdfl9Vwyd/P0K/YjxOFZnth5fmWTqQPGv
	ISkhl08QxH11Ac9Hh4kincZubZnL9Vgzprm4kEQPoQ/GXDzJH8DuC4OHULasJsePURnFpxckeC4
	PqAC0w81W5RRBu/EXLvmJQuB/6UDMhuMM5Xh95DD2pAAxhrjlN//mJOc1z9RFavWYGEOixkSN0L
	4/vUrdQ86gutZyuyauN4CGUqF3zuUrTjRsyblNu8E8XxKOAxvqrDzlivTuhu7s5EbSKtf7pirCF
	Tkz7u3tMvqzI8JpsEiPdd+NksOzkPeUg1
X-Received: by 2002:a05:7300:72c8:b0:380:f32e:d257 with SMTP id 5a478bee46e88-389f6314a35mr7816671eec.13.1797250543371;
        Mon, 14 Dec 2026 04:15:43 -0800 (PST)
Received: from LAPTOP-NTHRMJ1N (p13602176-ipxg46401marunouchi.tokyo.ocn.ne.jp. [153.189.178.176])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ab3f0sm24734570eec.11.2026.12.14.04.15.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:15:42 -0800 (PST)
From: JUCK-Kurohasu <rinkairinne2.28@gmail.com>
To: linux-unionfs@vger.kernel.org
Cc: miklos@szeredi.hu,
	amir73il@gmail.com,
	shuah@kernel.org,
	vgoyal@redhat.com,
	linux-kselftest@vger.kernel.org,
	"JUCK (Kohei Shimo)" <rinkairinne2.28@gmail.com>
Subject: [PATCH v3 1/3] ovl: rehash inode on copy up when its lookup key changes
Date: Mon, 14 Dec 2026 21:15:27 +0900
Message-ID: <20261214121529.1640-2-rinkairinne2.28@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261214121529.1640-1-rinkairinne2.28@gmail.com>
References: <20261214121529.1640-1-rinkairinne2.28@gmail.com>
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: "JUCK (Kohei Shimo)" <rinkairinne2.28@gmail.com>

Since commit 764baba80168 ("ovl: hash non-dir by lower inode for
fsnotify"), a lower non-dir that is not a hardlink is hashed by its lower
inode at lookup time, before copy up.  ovl_inode_update() inserts the
inode into the inode hash only if it is still unhashed, so after copy up
the inode stays hashed by the lower inode.

Unless the file is a metacopy file, a later lookup of the upper dentry
finds the lower again only by decoding the origin file handle.  When the
lower fs cannot decode file handles and index is off, copy up stores a
null origin fh.  When the lower fs has a null or duplicate uuid, copy up
stores the origin fh, but ovl_check_origin_fh() does not decode it.  In
both cases the lookup has only the upper inode as the key.  It does not
find the cached overlay inode and creates a second one for the same
upper inode.  This happens on every new hardlink, because
ovl_instantiate() drops the new dentry to force a lookup, and on the
same name after its dentry is evicted while the inode is pinned, e.g. by
an inotify watch.  The two overlay inodes differ in st_ino and test -ef,
and flock(), POSIX locks, inotify watches and the ETXTBSY check treat
them as two files.

A null origin fh is stored in a mount made from a user namespace, where
ovl_can_decode_fh() checks CAP_DAC_READ_SEARCH against the initial user
namespace, and with a lower fs without export operations.

Factor the key selection out of ovl_get_inode() into ovl_hash_key() and
make ovl_inode_update() rehash the inode if the key that a lookup of the
upper dentry would use differs from the current one.  Copy up passes
c->indexed and the lower that such a lookup would find: the lower of a
directory or a metacopy file, which lookup finds by name or redirect,
and the lower of another non-dir only if its origin fh is not null and
its lower fs has a usable uuid.  Factor the uuid check out of
ovl_check_origin_fh() into ovl_layer_bad_uuid(), so that both use the
same rule.

The key does not change for directories, metacopy files, indexed files
and files with a decodable origin.  A lower hardlink that is broken on
copy up is not hashed at lookup and is hashed by its upper inode as
before.

Reproducer, from an unprivileged account:

  unshare --user --map-root-user --mount sh -c '
    d=$(mktemp -d)
    mount -t tmpfs none "$d"
    mkdir "$d"/l "$d"/u "$d"/w "$d"/m
    echo AAAA > "$d"/l/f
    mount -t overlay overlay \
          -o lowerdir="$d"/l,upperdir="$d"/u,workdir="$d"/w,userxattr "$d"/m
    ln "$d"/m/f "$d"/m/h
    stat -c "%n ino=%i" "$d"/m/f "$d"/m/h
    test "$d"/m/f -ef "$d"/m/h; echo "test -ef rc=$?"
  '

Before, the two names report different inode numbers and test -ef
returns 1.  After, they report the same inode number and test -ef
returns 0.

Fixes: 764baba80168 ("ovl: hash non-dir by lower inode for fsnotify")
Signed-off-by: JUCK (Kohei Shimo) <rinkairinne2.28@gmail.com>
---
 fs/overlayfs/copy_up.c   | 25 +++++++++++++++++++++++--
 fs/overlayfs/inode.c     | 23 ++++++++++++++++++-----
 fs/overlayfs/namei.c     |  7 +------
 fs/overlayfs/overlayfs.h |  5 ++++-
 fs/overlayfs/ovl_entry.h |  9 +++++++++
 fs/overlayfs/util.c      | 35 ++++++++++++++++++++++++++++++-----
 6 files changed, 85 insertions(+), 19 deletions(-)

diff --git a/fs/overlayfs/copy_up.c b/fs/overlayfs/copy_up.c
index c147ad1..195015a 100644
--- a/fs/overlayfs/copy_up.c
+++ b/fs/overlayfs/copy_up.c
@@ -753,6 +753,24 @@ DEFINE_CLASS(copy_up_creds, const struct cred *,
 	     if (!IS_ERR_OR_NULL(_T)) ovl_revert_copy_up_creds(_T),
 	     ovl_prepare_copy_up_creds(dentry), struct dentry *dentry)
 
+/*
+ * The lower dentry that a lookup of the copied up dentry will find: a dir or
+ * a metacopy file finds its lower by name or by redirect, and another non-dir
+ * finds it only by decoding the origin file handle, so not with a null one,
+ * nor on a lower fs with a bad uuid.
+ */
+static struct dentry *ovl_copy_up_lookup_lower(struct ovl_copy_up_ctx *c,
+					       bool has_origin_fh)
+{
+	if (S_ISDIR(c->stat.mode) || c->metacopy)
+		return c->lowerpath.dentry;
+
+	if (has_origin_fh && !ovl_layer_bad_uuid(ovl_layer_lower(c->dentry)))
+		return c->lowerpath.dentry;
+
+	return NULL;
+}
+
 /*
  * Copyup using workdir to prepare temp file.  Used when copying up directories,
  * special files or when upper fs doesn't support O_TMPFILE.
@@ -839,7 +857,8 @@ static int ovl_copy_up_workdir(struct ovl_copy_up_ctx *c)
 		ovl_set_upperdata(inode);
 	if (S_ISDIR(inode->i_mode))
 		ovl_set_flag(OVL_WHITEOUTS, inode);
-	ovl_inode_update(inode, temp);
+	ovl_inode_update(inode, temp, ovl_copy_up_lookup_lower(c, c->origin_fh),
+			 c->indexed);
 out:
 	ovl_end_write(c->dentry);
 
@@ -914,7 +933,9 @@ static int ovl_copy_up_tmpfile(struct ovl_copy_up_ctx *c)
 
 	if (!c->metacopy)
 		ovl_set_upperdata(d_inode(c->dentry));
-	ovl_inode_update(d_inode(c->dentry), newdentry);
+	ovl_inode_update(d_inode(c->dentry), newdentry,
+			 ovl_copy_up_lookup_lower(c, c->origin_fh),
+			 c->indexed);
 
 out:
 	ovl_end_write(c->dentry);
diff --git a/fs/overlayfs/inode.c b/fs/overlayfs/inode.c
index f1c6df3..9881ef0 100644
--- a/fs/overlayfs/inode.c
+++ b/fs/overlayfs/inode.c
@@ -1212,6 +1212,20 @@ static bool ovl_hash_bylower(struct super_block *sb, struct dentry *upper,
 	return true;
 }
 
+/*
+ * Return the inode that an overlay inode with these real dentries is hashed
+ * by, or NULL if it is not hashed (a lower hardlink that will be broken on
+ * copy up).
+ */
+struct inode *ovl_hash_key(struct super_block *sb, struct dentry *upper,
+			   struct dentry *lower, bool index)
+{
+	if (ovl_hash_bylower(sb, upper, lower, index))
+		return d_inode(lower);
+
+	return upper ? d_inode(upper) : NULL;
+}
+
 static struct inode *ovl_iget5(struct super_block *sb, struct inode *newinode,
 			       struct inode *key)
 {
@@ -1234,8 +1248,9 @@ struct inode *ovl_get_inode(struct super_block *sb,
 		.dentry = upperdentry ?: lowerdentry,
 		.mnt = upperdentry ? ovl_upper_mnt(ofs) : lowerpath->layer->mnt,
 	};
-	bool bylower = ovl_hash_bylower(sb, upperdentry, lowerdentry,
-					oip->index);
+	struct inode *key = ovl_hash_key(sb, upperdentry, lowerdentry,
+					 oip->index);
+	bool bylower = lowerdentry && key == d_inode(lowerdentry);
 	int fsid = bylower ? lowerpath->layer->fsid : 0;
 	bool is_dir;
 	unsigned long ino = 0;
@@ -1249,9 +1264,7 @@ struct inode *ovl_get_inode(struct super_block *sb,
 	 * not use lower as hash key if this is a broken hardlink.
 	 */
 	is_dir = S_ISDIR(realinode->i_mode);
-	if (upperdentry || bylower) {
-		struct inode *key = d_inode(bylower ? lowerdentry :
-						      upperdentry);
+	if (key) {
 		unsigned int nlink = is_dir ? 1 : realinode->i_nlink;
 
 		inode = ovl_iget5(sb, oip->newinode, key);
diff --git a/fs/overlayfs/namei.c b/fs/overlayfs/namei.c
index ddf6025..5f25470 100644
--- a/fs/overlayfs/namei.c
+++ b/fs/overlayfs/namei.c
@@ -458,12 +458,7 @@ int ovl_check_origin_fh(struct ovl_fs *ofs, struct ovl_fh *fh, bool connected,
 	int i;
 
 	for (i = 1; i <= ovl_numlowerlayer(ofs); i++) {
-		/*
-		 * If lower fs uuid is not unique among lower fs we cannot match
-		 * fh->uuid to layer.
-		 */
-		if (ofs->layers[i].fsid &&
-		    ofs->layers[i].fs->bad_uuid)
+		if (ovl_layer_bad_uuid(&ofs->layers[i]))
 			continue;
 
 		origin = ovl_decode_real_fh(ofs, fh, ofs->layers[i].mnt,
diff --git a/fs/overlayfs/overlayfs.h b/fs/overlayfs/overlayfs.h
index 646f8ff..ddddc84 100644
--- a/fs/overlayfs/overlayfs.h
+++ b/fs/overlayfs/overlayfs.h
@@ -532,7 +532,8 @@ bool ovl_has_upperdata(struct inode *inode);
 void ovl_set_upperdata(struct inode *inode);
 const char *ovl_dentry_get_redirect(struct dentry *dentry);
 void ovl_dentry_set_redirect(struct dentry *dentry, const char *redirect);
-void ovl_inode_update(struct inode *inode, struct dentry *upperdentry);
+void ovl_inode_update(struct inode *inode, struct dentry *upperdentry,
+		      struct dentry *lowerdentry, bool index);
 void ovl_dir_modified(struct dentry *dentry, bool impurity);
 u64 ovl_inode_version_get(struct inode *inode);
 bool ovl_is_whiteout(struct dentry *dentry);
@@ -878,6 +879,8 @@ struct inode *ovl_new_inode(struct super_block *sb, umode_t mode, dev_t rdev);
 struct inode *ovl_lookup_inode(struct super_block *sb, struct dentry *real,
 			       bool is_upper);
 bool ovl_lookup_trap_inode(struct super_block *sb, struct dentry *dir);
+struct inode *ovl_hash_key(struct super_block *sb, struct dentry *upper,
+			   struct dentry *lower, bool index);
 struct inode *ovl_get_trap_inode(struct super_block *sb, struct dentry *dir);
 struct inode *ovl_get_inode(struct super_block *sb,
 			    struct ovl_inode_params *oip);
diff --git a/fs/overlayfs/ovl_entry.h b/fs/overlayfs/ovl_entry.h
index 5b2f1b9..dee415e 100644
--- a/fs/overlayfs/ovl_entry.h
+++ b/fs/overlayfs/ovl_entry.h
@@ -112,6 +112,15 @@ static inline const struct mnt_idmap *ovl_upper_mnt_idmap(struct ovl_fs *ofs)
 	return mnt_idmap(ovl_upper_mnt(ofs));
 }
 
+/*
+ * If a lower fs uuid is null or not unique among the lower fs, a file handle
+ * cannot be matched to the layer, so origin file handles are not decoded.
+ */
+static inline bool ovl_layer_bad_uuid(const struct ovl_layer *layer)
+{
+	return layer->fsid && layer->fs->bad_uuid;
+}
+
 extern struct file_system_type ovl_fs_type;
 
 static inline struct ovl_fs *OVL_FS(struct super_block *sb)
diff --git a/fs/overlayfs/util.c b/fs/overlayfs/util.c
index fd4b1fc..8c76518 100644
--- a/fs/overlayfs/util.c
+++ b/fs/overlayfs/util.c
@@ -589,9 +589,14 @@ void ovl_dentry_set_redirect(struct dentry *dentry, const char *redirect)
 	oi->redirect = redirect;
 }
 
-void ovl_inode_update(struct inode *inode, struct dentry *upperdentry)
+/*
+ * @lowerdentry is the lower dentry that a lookup of @upperdentry would find,
+ * if any.
+ */
+void ovl_inode_update(struct inode *inode, struct dentry *upperdentry,
+		      struct dentry *lowerdentry, bool index)
 {
-	struct inode *upperinode = d_inode(upperdentry);
+	struct inode *key;
 
 	WARN_ON(OVL_I(inode)->__upperdentry);
 
@@ -600,9 +605,29 @@ void ovl_inode_update(struct inode *inode, struct dentry *upperdentry)
 	 */
 	smp_wmb();
 	OVL_I(inode)->__upperdentry = upperdentry;
-	if (inode_unhashed(inode)) {
-		inode->i_private = upperinode;
-		__insert_inode_hash(inode, (unsigned long) upperinode);
+
+	/*
+	 * The inode was hashed at lookup time, before copy up.  Rehash it if
+	 * a lookup of the upper dentry would now use another key, so that the
+	 * lookup finds this inode instead of creating a second one for the
+	 * same upper inode.  This hashes a lower hardlink that was broken on
+	 * copy up and was not hashed at all, and rehashes a non-dir whose
+	 * origin file handle cannot be decoded, which a lookup finds only by
+	 * its upper inode.
+	 *
+	 * The inode is not hashed between remove_inode_hash() and
+	 * __insert_inode_hash(), but no lookup looks for it in between.  The
+	 * key only changes for a non-dir whose lower is not a hardlink and is
+	 * not found by redirect, so only the dentry that is being copied up
+	 * leads to it, and that dentry is in use.  The upper inode can get
+	 * another name only by ovl_link(), which copies up first and so waits
+	 * for this copy up to finish.
+	 */
+	key = ovl_hash_key(inode->i_sb, upperdentry, lowerdentry, index);
+	if (inode->i_private != key) {
+		remove_inode_hash(inode);
+		inode->i_private = key;
+		__insert_inode_hash(inode, (unsigned long) key);
 	}
 }
 
