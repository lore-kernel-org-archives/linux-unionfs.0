Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825402;
	b=sUrkZaoz29Xzm16YMLvKj+NtSOeC2FLWk08DVPBFU0sLfg3DSQP3HGh1eI7VAxVpSvgo
	 BBSr7BavF7jjo3FdT6k3HvgPqWcyYfDFPHThYOmg0MoSMphgSdOdEpuNepavTmiFq+meb
	 PHyfXGt33JTXcaaKpe4EShcfV3KlVfwr146cIQRmkyf41B+I9SKDXlE2ERxQiZ+7kCQ81
	 DGkwhi/B/m7uNfWmGQ+Ts1Rt93iIcxugStlHmgRIR53v8O9QjOVgzXdPTyWYj1zibjRUH
	 r7KCVSlchMa+yXzyf5lkytbBPYN8KqDvrYhyKz4ySIjyVcyu6HR8cP/VmXidbEChcLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AFNb3qgiWCb9v2RBMM1vBr7WAFPglVsR57rN+uc5atg=;
	b=ssMPrD0lEG253ozNjKqMdrsxOzFSsCJoJQ435sDbBnXZnD5lOKArg7Tys7MPqNHLTWD3
	 5pJ5SMOELYJGihGZZek5VLqe53+uaIdOtl7n/yQRVNTJWJ68t/7y1LuS7PpViIr5cUbaF
	 soSf/IYxrsOv2A+1zHQTpVGWhU9/vVUjeWzJzbZGmBREArd2tYOgww4k2Mqlgkm6L8DWI
	 YQe4go2/pKAiKKp7PCckbcKxyZLr0giD1Yoaa5T7EB0/NTMbs33icKUAJXmgfNN4QWXsy
	 UtQ22aGqxXj32LV7n+jwz/YxKKcswMSPVMyjOrufqZBz1v/79Z3IwrMEQhr5Svqkqxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ByNenYHn;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8DD9606A31D
	for <linux-unionfs@vger.kernel.org>; Wed,  9 Dec 2026 14:10:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8DD9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ByNenYHn
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-385d8a00598so1282936eec.1
        for <linux-unionfs@vger.kernel.org>; Wed, 09 Dec 2026 06:10:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796825401; x=1797430201; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AFNb3qgiWCb9v2RBMM1vBr7WAFPglVsR57rN+uc5atg=;
        b=ByNenYHnuygThJ/TF58+T+xWfBvrvK5xvku7Wl0d065NlHY3Xr2QlTlBHfhrcf27lp
         fcIMHWAiUho2/AIiDE3qo1Z4uKvABE93vFerDX3O6HMXQ8w5Me0v4sOk7J5xlPLScLQ0
         8kavF3RJb/VrI6yl9KjHkP/ion8uevdKDCXZ41cSrJiyFo2GTpWMWu0XkYCIEmE6lNsl
         qJNY5IOWR3j7Iku16CSbsrlE+40vpVf2kUPTD8cK7Td0ziqWhsygXvP+MWIOuusEvAPC
         yq6uzAAZ3gn9pfXdDfVH9YpOjls/yTlc4wJKFWdF8XqVXEDQKvnc2/9y0WDK9+hv2+BN
         r/zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825401; x=1797430201;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AFNb3qgiWCb9v2RBMM1vBr7WAFPglVsR57rN+uc5atg=;
        b=GvjLc1MYvo/byFUpfua6OwDB2vCHa+dEyGnMLwxUDJ4eWLm+zlJQ+spZTJC2zuDg3Q
         BqPwAHFHc4XC9Yms2wUOrX8Ow4+cyN8/QMui4/U+kcUGlokIPMYIM09wHR9bqWjRFMNi
         N5zaXHVLJUZy96Y9FcPQDjKvC4AMKZ9jveBaJ529g1xwX1XIuNEwLc7hn78q4gfko3wm
         NlNyWavqGbyRiTELAU491W7waA/vERyIyVfj3puzQun1jyKvvYN/YaZtdl6EatksXGyN
         vlzYdg2G/WmHLP3TypAJudSngvpFuCPb8I+rpP7n36GOB98z6FWblIxIL+ob7jwAruWt
         sTKg==
X-Gm-Message-State: AB4q+uHIqIng18aoN90C8SnE7xfab4eQSvKi6GTC9nZiZswxtRM+EJQZ
	71AUvZxzuUwzPT3QoWrDkP4pyWlf5wZjErS6bF1y8IIiGLrJQaOfKf7bSvWFwndgCdg=
X-Gm-Gg: AZFdTZfJGE3SRSQLeBPJ6oQ+b8W6jAfW5VDhIXux9Nj3ISkBPHNdgD9/vqUA5pORoYU
	i5xEDLi0VLrblYbCpBjOVRWAqim5AfxtaoiT723HavKX5X6Of0/diqNwTZ765B0CztuUfg56YzF
	iXXyFGJ7QjuuPKmzNvYuK5cEk+9s7BL38Oya0q9Z7izN3eH8lcEYWqIboxir0b9rH/Ef7euoK6B
	uL6/6+yarQPFk3q/CSvXuIgzyiA8crYTd3gNxQvK1fjF4WiDZfe0/0nzHtZwTkAXkeaY1pcvZ0J
	16ZO59FVi3mVG/CfIAjbQuEnJSfXuA15rwmvV1Sf55dIpiIX/sgec8W4nrVcP2C9hPN9fLIu2nM
	wnlBJTDrCO81Zxx6AEYhWrFfQG0bhNgOqRM0bQmtdwmuvLjcHHvRvaegg3/qMVnBtGuoRzuG8LR
	LkwiziCxnKTN4VxrIZAwvy1CqEiojsV+Pw9SWxjAwgBAZdkjcfYgATUn6pyRTahRxYqR97fni2N
	3fFDFMIaketEUGEAWNOk3uF3JD+DuLTUCfQUSg6QT0Ad+AGJOaLfr813n4LO+ePGwLiMdi4ECpD
	7b1FHcAfRB0sanPjynNXXGoqPA+V81E37qJPg9o4kVQvCzksOT0/ZZQfKYwccX1u3i7nDE3uts/
	YVhkXStbHT5k8ZGVyqssG8I39XUU3M8Vt
X-Received: by 2002:a05:693c:8202:b0:386:b08e:4b7b with SMTP id 5a478bee46e88-389bc393a52mr2851083eec.29.1796825400773;
        Wed, 09 Dec 2026 06:10:00 -0800 (PST)
Received: from LAPTOP-NTHRMJ1N (p13602176-ipxg46401marunouchi.tokyo.ocn.ne.jp. [153.189.178.176])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef98e94sm8282723eec.20.2026.12.09.06.09.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:10:00 -0800 (PST)
From: JUCK-Kurohasu <rinkairinne2.28@gmail.com>
To: linux-unionfs@vger.kernel.org
Cc: miklos@szeredi.hu,
	amir73il@gmail.com,
	"JUCK (Kohei Shimo)" <rinkairinne2.28@gmail.com>
Subject: [PATCH v2] ovl: rehash inode on copy up when its lookup key changes
Date: Wed,  9 Dec 2026 23:09:52 +0900
Message-ID: <20261209140952.883-1-rinkairinne2.28@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <CAOQ4uxjbRWEhnbuhpQ40piyidzq5TFqv=LUzqJw5=ud3RFjHrQ@mail.gmail.com>
References: <CAOQ4uxjbRWEhnbuhpQ40piyidzq5TFqv=LUzqJw5=ud3RFjHrQ@mail.gmail.com>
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
its lower fs has a usable uuid.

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
v2:
- Drop the separate rehash condition.  Factor the key selection out of
  ovl_get_inode() into ovl_hash_key() and rehash in ovl_inode_update()
  only when the key changes, as suggested by Amir.
- v1 also rehashed directories and metacopy files with a null origin fh
  by their upper inode, although a later lookup still finds them by
  their lower inode.  This version keeps the lower key for them.
- One difference from the suggestion: a non-dir with a non-null origin
  fh is also rehashed by its upper inode if its lower fs has a null or
  duplicate uuid, because ovl_check_origin_fh() skips such layers and
  the lookup then has only the upper inode.  Without this, a lower on a
  separate ext2 fs with a null uuid still gives two inodes for a
  hardlink in the test below.
- Tests: added a merge directory and a metacopy file that are watched
  with inotify, copied up, evicted from the dentry cache and watched
  again.  The index=on case now runs on a mount made in the initial user
  namespace, because index cannot be enabled in a userns mount.

v1 was sent to Amir off-list, as a reply to the report:
https://lore.kernel.org/linux-unionfs/CAOQ4uxjbRWEhnbuhpQ40piyidzq5TFqv=LUzqJw5=ud3RFjHrQ@mail.gmail.com/T/#t


Testing: v7.4-rc6 under QEMU (x86_64), with lockdep, KASAN, DEBUG_LIST
and DEBUG_OBJECTS enabled; no kernel warnings.  A static test program
runs as init.  Part A runs in the initial user namespace (index=on on
tmpfs; a ramfs lower, which has no export operations, with and without
metacopy=on; an ext2 lower with a null uuid; a userxattr mount made by
root).  Part B runs in a user namespace like the reproducer, which was
also run as is with busybox as uid 1000.  Checks that report two inodes
for one file:

                                         v7.4-rc6   v1   v2
  hardlink of copied up file (userns)        split   ok   ok
  hardlink of copied up file (ramfs lower)   split   ok   ok
  hardlink of copied up file (null uuid)     split split  ok
  same name after dentry eviction            split   ok   ok
  symlink copy up + hardlink                 split   ok   ok
  merge dir after dentry eviction            ok   split   ok
  metacopy file after dentry eviction        ok   split   ok
  index=on, indexed and decodable origin     ok     ok    ok
  userxattr mount made by root               ok     ok    ok
  pure upper hardlink (control)              ok     ok    ok

Question: with metacopy=on and a lower without export operations, a
metacopy file whose data is copied up later still splits after its
dentry is evicted.  ovl_copy_up_meta_inode_data() removes the metacopy
xattr, so a lookup no longer finds the lower by name, but the inode stays
hashed by the lower inode.  Unpatched kernels behave the same, so I left
it out of this patch.  Should it be fixed here or separately?

Tool use: the code changes, the commit message draft and the test
programs in this version were written with an AI coding assistant
(Claude), based on Amir's review.  The test results above come from runs
that the assistant made in its own sandbox, not on my machine.

 fs/overlayfs/copy_up.c   | 24 ++++++++++++++++++++++--
 fs/overlayfs/inode.c     | 23 ++++++++++++++++++-----
 fs/overlayfs/overlayfs.h |  5 ++++-
 fs/overlayfs/util.c      | 26 +++++++++++++++++++++-----
 4 files changed, 65 insertions(+), 13 deletions(-)

diff --git a/fs/overlayfs/copy_up.c b/fs/overlayfs/copy_up.c
index c147ad1..b5b810a 100644
--- a/fs/overlayfs/copy_up.c
+++ b/fs/overlayfs/copy_up.c
@@ -753,6 +753,25 @@ DEFINE_CLASS(copy_up_creds, const struct cred *,
 	     if (!IS_ERR_OR_NULL(_T)) ovl_revert_copy_up_creds(_T),
 	     ovl_prepare_copy_up_creds(dentry), struct dentry *dentry)
 
+/*
+ * The lower dentry that a lookup of the copied up dentry will find: a dir or
+ * a metacopy file finds its lower by name or by redirect, and another non-dir
+ * finds it only by decoding the origin file handle, so not with a null one,
+ * nor on a lower fs with a null or duplicate uuid, see ovl_check_origin_fh().
+ */
+static struct dentry *ovl_copy_up_lookup_lower(struct ovl_copy_up_ctx *c)
+{
+	const struct ovl_layer *layer = ovl_layer_lower(c->dentry);
+
+	if (S_ISDIR(c->stat.mode) || c->metacopy)
+		return c->lowerpath.dentry;
+
+	if (c->origin_fh && !(layer->fsid && layer->fs->bad_uuid))
+		return c->lowerpath.dentry;
+
+	return NULL;
+}
+
 /*
  * Copyup using workdir to prepare temp file.  Used when copying up directories,
  * special files or when upper fs doesn't support O_TMPFILE.
@@ -839,7 +858,7 @@ static int ovl_copy_up_workdir(struct ovl_copy_up_ctx *c)
 		ovl_set_upperdata(inode);
 	if (S_ISDIR(inode->i_mode))
 		ovl_set_flag(OVL_WHITEOUTS, inode);
-	ovl_inode_update(inode, temp);
+	ovl_inode_update(inode, temp, ovl_copy_up_lookup_lower(c), c->indexed);
 out:
 	ovl_end_write(c->dentry);
 
@@ -914,7 +933,8 @@ static int ovl_copy_up_tmpfile(struct ovl_copy_up_ctx *c)
 
 	if (!c->metacopy)
 		ovl_set_upperdata(d_inode(c->dentry));
-	ovl_inode_update(d_inode(c->dentry), newdentry);
+	ovl_inode_update(d_inode(c->dentry), newdentry,
+			 ovl_copy_up_lookup_lower(c), c->indexed);
 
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
diff --git a/fs/overlayfs/util.c b/fs/overlayfs/util.c
index fd4b1fc..43988a7 100644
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
 
@@ -600,9 +605,20 @@ void ovl_inode_update(struct inode *inode, struct dentry *upperdentry)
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
+	 * copy up and was not hashed at all, and rehashes a non-dir with a null
+	 * origin file handle, which a lookup finds only by its upper inode.
+	 */
+	key = ovl_hash_key(inode->i_sb, upperdentry, lowerdentry, index);
+	if (inode->i_private != key) {
+		remove_inode_hash(inode);
+		inode->i_private = key;
+		__insert_inode_hash(inode, (unsigned long) key);
 	}
 }
 
