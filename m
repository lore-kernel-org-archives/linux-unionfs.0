Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798181930;
	b=Q3xHQ2tDggTECpZ6p6RhcnYBS8AYM9O2+uPR+DiTDGeGD6KanWy7mvRebdmCcOmy60gR
	 pgkHTkADbIQlohVZMjvJGbRsYWy/A0WGxzR4FfZucnFYdo4Dinnd+1+O0nyd95sASY+GN
	 32UG+IZXaNlcQdWD3aKNwB4yeU1AKX6dK2Nq52BlCMfYLVTar5ITnx9BWdFLfMfXhAhiA
	 kkZr7JaQgM1MObW5psiAKoojVVLwBlH/q07u+RuVIX+zgCmW+e7elxn6pTNqPu1uhPCYN
	 qE8XWI+erT6UR895w0xTGF7cvGPEb8d5xmTO931iKDlXzLglv7Ju9znW1lOPW58rReQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798181930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=w5eSXxw549XL7FXmZtklVkxPFR1Pe7AQj74XjcvJpIw=;
	b=adWeD7LJk1K26vNdj5SZOaYbuHQ1jNd1IG28mFm+bEecVYc6DJP5E6+yoQUvZG30info
	 DNspN2ZYUeGci8x5abOv0PPTuTJw8WqQ8mu2rML+kNckZD1F1pgr1ymDvs5cwBr6RP+p2
	 on+u6AmD+f0auWy7ypCcjR/kNYcGuC/ghaqAWpJ3w0zPY+aNvjNqW+TfESNlWBQmpymU7
	 OOuJg2PlhjQbjr9g3B47caAzhkDRz9zq58KxNLtmUGPok73vlERh6ZWzz1C3teJuzyVMy
	 zF0iNtolH5JZkcLTg11cyUZS43Uli9/igYvirTn+Piye4UqJQKFnIz9oQKRWbDOBQaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IgtP308c;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D17E4606A321
	for <linux-unionfs@vger.kernel.org>; Fri, 25 Dec 2026 06:58:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D17E4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IgtP308c
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38aa699ce1cso5676035eec.1
        for <linux-unionfs@vger.kernel.org>; Thu, 24 Dec 2026 22:58:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798181929; x=1798786729; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w5eSXxw549XL7FXmZtklVkxPFR1Pe7AQj74XjcvJpIw=;
        b=IgtP308c5Cc9AAfF8E6aHu+1upSuqX3fyvZzTuwn6TIg5ncdJHd5k/oDe4dqBptK4M
         RPo1+nnATNpwPetolE4FTOu4eKAvtE8D4Ya02wgCr/wCmAT3QU+6pxwZfDR6FWS8uJBv
         OAHnAhHOX/pw6SPbchnXdQ49sPApUgVRDI1lzT3jE++CERWn0JW1iwX460OsI+vLJGxK
         Oay2EfSUgmWbui592uj0gq+HHTr+vstA5LIVHjhcIpJFSXPxhqCURw9iHOB5O0IF+KYp
         VqaEo2HjaQi66CAroQiEjGBbopmcyWU8cuTMEpI0uD3szh3xjv5rmFnNzQ676kjSMUSV
         Yx4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798181929; x=1798786729;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w5eSXxw549XL7FXmZtklVkxPFR1Pe7AQj74XjcvJpIw=;
        b=KRTYnG0raCwslI4RwDT9904rXEenNNLv8oe8ECj+fdp5Tx0A8X+tN7qsZcMAo5yulh
         2XLGbpfDv1DjfcUqbYV9W4aUIrwxkBhsuChgO/y1NT/8t+Ce4Av5elziHtMStkW1dR6j
         Oq8hxsfq9biLRKh7WC915vJgm/fH7NPh+c2ZzluT+r0yVaQ5DsAr8lv+g/NW0BBgCcrA
         oPRJjV+OBU7/Td8H/GX//2aqSgRrBC8DgjF15VP/D7tQLr0mF13TZ//dp7gJQA4z99Nt
         CCZcnbfF5Wsh+j/hJVUxlUqawo/dy1d0Z0woGp25uzGmm4zf9TRW6SoSgmdkIh2cLNzL
         D1/A==
X-Gm-Message-State: AB4q+uHHfoi9fByOnsbr/kEJNxsuCWyyQ1iRJUfjo1wiGCIQcHwZ0qYU
	LzEp/x19ZM1av/jckDPExWtVanfoU952c8iNSuMMplFRuapOtGpOcmXFVF3Xuq1kbiE=
X-Gm-Gg: AZFdTZfcRyMp3wgjfFVVWWzfHKS1rDOJuRw949efEvIK67+3JBVgXZx8NaIVPypcyhn
	0xBubKX0NTNgPf0k4B9WuVtL75mZ21nN+a+kx960bw/NGg1p7I6gLI2EmN02DThPQiyX/ymbsKj
	dnTU93R5Dm4FQxup9Nm43iEXW9Ja1HYak6Y+cNVpd9fDnGRF9Rn4xbKIAo4thVTy/ZVwSOSXsfW
	nb9+IzWRwJCwoo88ODKUggUfHd/se2F1PnOek9zHnHFNzjcszkhozOPYFmiQvcrJHMBR4qDHN03
	4wtunmYqWdnQOBs87TSUjPrWr+3ranHZpD/LCWvMaB3dbjWozOfZtvSWuOtXOpmzeQQIN63BGsC
	NVeltZ283gZu6thbL8U+otbwdN4L0g0LaNV8l7KPhLt10RJQYZwyBnaoCPcG7faxsIt8DuLeG2z
	nTq8l/8iK4fUmzM0yqYEjH6+3l+7Pi77Nkrk3L8A7NXMPasVHFzZKn73pvKqptxnPLJbbrBW+SK
	yEjWmWZlZzJr7AtmWvSRSZrG9A4HRNYY31WpX2Q/WnauboNZp7BnMGdisJFKNPsFVUxKi0j1kHu
	itDXhUprkZDnx31Y+KAEI5mX6SN9WRDQhZHLKppYZYVvkogv9K7qGZZsLDWIPciVyvgStcRE8Pv
	aFRixkNZr7n4HTJseeCsqMo8yEnGySQFTDaQc772qXTNw7A==
X-Received: by 2002:a05:7300:6c20:b0:38d:19f9:e12b with SMTP id 5a478bee46e88-38d19f9e2bbmr7057481eec.21.1798181928805;
        Thu, 24 Dec 2026 22:58:48 -0800 (PST)
Received: from LAPTOP-NTHRMJ1N (dot1xs1355.14-192-19.wlan.ms.dendai.ac.jp. [133.14.197.75])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a363e7csm57222872eec.17.2026.12.24.22.58.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 22:58:48 -0800 (PST)
From: JUCK-Kurohasu <rinkairinne2.28@gmail.com>
To: linux-unionfs@vger.kernel.org
Cc: miklos@szeredi.hu,
	amir73il@gmail.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	"JUCK (Kohei Shimo)" <rinkairinne2.28@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 1/2] ovl: do not hash non-dir by lower inode if its origin will be lost
Date: Fri, 25 Dec 2026 15:58:30 +0900
Message-ID: <20261225065831.1110-2-rinkairinne2.28@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261225065831.1110-1-rinkairinne2.28@gmail.com>
References: <20261225065831.1110-1-rinkairinne2.28@gmail.com>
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
inode at lookup time, and it stays hashed by the lower inode after copy
up.

A later lookup of the upper finds the lower inode only by decoding the
origin file handle, which is not possible when:
- the lower fs cannot decode file handles, or the mount was made from a
  user namespace, so copy up stores a null origin fh
- the lower fs has a null or a conflicting uuid, so the origin fh is not
  decoded
- the origin xattr cannot be stored, because upper has no xattr support or
  because "user.*" xattrs are not allowed on a symlink or special file

Such a lookup uses the upper inode as the key.  It does not find the
cached overlay inode and creates a second one for the same upper inode.
This happens on every new hardlink, because ovl_instantiate() drops the
new dentry to force a lookup, and on the same name after its dentry is
evicted while the inode is pinned.  The two overlay inodes differ in
st_ino, and flock(), POSIX locks and inotify watches treat them as two
files.

In these cases, a metacopy file has the same problem when its data is
copied up, because until then the lookup finds the lower inode by path.

Treat these files like a lower hardlink that will be broken on copy up: do
not hash the inode at lookup, and let copy up hash it by the upper inode.
An upper metacopy file in such a mount is hashed by the upper inode from
the start, so the key does not change when the data is copied up.  A
hashed inode never moves to another key.

Unlike with a broken hardlink, st_ino should remain constant across copy
up, so separate the condition for OVL_CONST_INO from the condition for
hashing by the lower inode.

The cost is that in these cases, an inotify watch on a file that was not
copied up stops getting events after its dentry is evicted, as it did
before the commit above.

Reproducer, from an unprivileged account:

  unshare --user --map-root-user --mount sh -c '
    d=$(mktemp -d)
    mount -t tmpfs none "$d"
    mkdir "$d"/l "$d"/u "$d"/w "$d"/m
    echo AAAA > "$d"/l/f
    mount -t overlay overlay -o userxattr \
          -o lowerdir="$d"/l,upperdir="$d"/u,workdir="$d"/w "$d"/m
    ln "$d"/m/f "$d"/m/h
    test "$d"/m/f -ef "$d"/m/h; echo "test -ef rc=$?"
  '

Before, test -ef returns 1.  After, it returns 0.

Fixes: 764baba80168 ("ovl: hash non-dir by lower inode for fsnotify")
Cc: stable@vger.kernel.org
Signed-off-by: JUCK (Kohei Shimo) <rinkairinne2.28@gmail.com>
---
 fs/overlayfs/inode.c     | 54 ++++++++++++++++++++++++++++++++--------
 fs/overlayfs/namei.c     |  3 +--
 fs/overlayfs/ovl_entry.h |  8 ++++++
 fs/overlayfs/super.c     |  2 ++
 4 files changed, 55 insertions(+), 12 deletions(-)

diff --git a/fs/overlayfs/inode.c b/fs/overlayfs/inode.c
index f1c6df39d0..92894b15a4 100644
--- a/fs/overlayfs/inode.c
+++ b/fs/overlayfs/inode.c
@@ -1180,10 +1180,10 @@ struct inode *ovl_get_trap_inode(struct super_block *sb, struct dentry *dir)
 }
 
 /*
- * Does overlay inode need to be hashed by lower inode?
+ * Does overlay inode have the st_ino of the lower inode, also after copy up?
  */
-static bool ovl_hash_bylower(struct super_block *sb, struct dentry *upper,
-			     struct dentry *lower, bool index)
+static bool ovl_const_ino(struct super_block *sb, struct dentry *upper,
+			  struct dentry *lower, bool index)
 {
 	struct ovl_fs *ofs = OVL_FS(sb);
 
@@ -1208,10 +1208,43 @@ static bool ovl_hash_bylower(struct super_block *sb, struct dentry *upper,
 	if (ofs->config.nfs_export && upper)
 		return false;
 
-	/* Otherwise, hash by lower inode for fsnotify */
 	return true;
 }
 
+/*
+ * Will lookup of the upper of a copied up non-dir not find its origin?
+ */
+static bool ovl_no_origin(struct ovl_fs *ofs, const struct ovl_path *lowerpath)
+{
+	/* index=on requires that all layers can decode origin */
+	if (ofs->config.index || d_is_dir(lowerpath->dentry))
+		return false;
+
+	/* Origin cannot be stored in upper, "user.*" only on regular files */
+	if (ofs->noxattr ||
+	    (ofs->config.userxattr && !d_is_reg(lowerpath->dentry)))
+		return true;
+
+	return lowerpath->layer->fs->nofh ||
+	       ovl_layer_bad_uuid(lowerpath->layer);
+}
+
+/*
+ * Does overlay inode need to be hashed by lower inode?
+ *
+ * An inode with const st_ino is hashed by lower inode for fsnotify, unless
+ * lookup will only have the upper inode as the key after copy up.  A hashed
+ * inode cannot move to another key, because lockless readers may be walking
+ * its hash chain.  So like a lower hardlink that will be broken on copy up,
+ * it is not hashed until copy up hashes it by upper inode.
+ */
+static bool ovl_hash_bylower(struct ovl_fs *ofs,
+			     const struct ovl_path *lowerpath, bool const_ino)
+{
+	return const_ino &&
+	       (!ovl_upper_mnt(ofs) || !ovl_no_origin(ofs, lowerpath));
+}
+
 static struct inode *ovl_iget5(struct super_block *sb, struct inode *newinode,
 			       struct inode *key)
 {
@@ -1234,9 +1267,10 @@ struct inode *ovl_get_inode(struct super_block *sb,
 		.dentry = upperdentry ?: lowerdentry,
 		.mnt = upperdentry ? ovl_upper_mnt(ofs) : lowerpath->layer->mnt,
 	};
-	bool bylower = ovl_hash_bylower(sb, upperdentry, lowerdentry,
-					oip->index);
-	int fsid = bylower ? lowerpath->layer->fsid : 0;
+	bool const_ino = ovl_const_ino(sb, upperdentry, lowerdentry,
+				       oip->index);
+	bool bylower = ovl_hash_bylower(ofs, lowerpath, const_ino);
+	int fsid = const_ino ? lowerpath->layer->fsid : 0;
 	bool is_dir;
 	unsigned long ino = 0;
 	int err = oip->newinode ? -EEXIST : -ENOMEM;
@@ -1281,9 +1315,9 @@ struct inode *ovl_get_inode(struct super_block *sb,
 			nlink = ovl_get_nlink(ofs, lowerdentry, upperdentry,
 					      oip->index, nlink);
 		set_nlink(inode, nlink);
-		ino = key->i_ino;
+		ino = const_ino ? d_inode(lowerdentry)->i_ino : key->i_ino;
 	} else {
-		/* Lower hardlink that will be broken on copy up */
+		/* Lower that will be hashed by upper on copy up */
 		inode = new_inode(sb);
 		if (!inode) {
 			err = -ENOMEM;
@@ -1302,7 +1336,7 @@ struct inode *ovl_get_inode(struct super_block *sb,
 	if (oip->index)
 		ovl_set_flag(OVL_INDEX, inode);
 
-	if (bylower)
+	if (const_ino)
 		ovl_set_flag(OVL_CONST_INO, inode);
 
 	/* Check for non-merge dir that may have whiteouts */
diff --git a/fs/overlayfs/namei.c b/fs/overlayfs/namei.c
index ddf6025488..8f2991bb70 100644
--- a/fs/overlayfs/namei.c
+++ b/fs/overlayfs/namei.c
@@ -462,8 +462,7 @@ int ovl_check_origin_fh(struct ovl_fs *ofs, struct ovl_fh *fh, bool connected,
 		 * If lower fs uuid is not unique among lower fs we cannot match
 		 * fh->uuid to layer.
 		 */
-		if (ofs->layers[i].fsid &&
-		    ofs->layers[i].fs->bad_uuid)
+		if (ovl_layer_bad_uuid(&ofs->layers[i]))
 			continue;
 
 		origin = ovl_decode_real_fh(ofs, fh, ofs->layers[i].mnt,
diff --git a/fs/overlayfs/ovl_entry.h b/fs/overlayfs/ovl_entry.h
index 5b2f1b930d..19bde35032 100644
--- a/fs/overlayfs/ovl_entry.h
+++ b/fs/overlayfs/ovl_entry.h
@@ -28,6 +28,8 @@ struct ovl_sb {
 	const struct mnt_idmap *lower_idmap;
 	/* Unusable (conflicting) uuid */
 	bool bad_uuid;
+	/* Cannot decode file handles */
+	bool nofh;
 	/* Used as a lower layer (but maybe also as upper) */
 	bool is_lower;
 };
@@ -46,6 +48,12 @@ struct ovl_layer {
 	bool has_xwhiteouts;
 };
 
+/* A lower fs uuid that is not unique cannot be matched to a layer */
+static inline bool ovl_layer_bad_uuid(const struct ovl_layer *layer)
+{
+	return layer->fsid && layer->fs->bad_uuid;
+}
+
 struct ovl_path {
 	const struct ovl_layer *layer;
 	struct dentry *dentry;
diff --git a/fs/overlayfs/super.c b/fs/overlayfs/super.c
index e61aab1999..fb63763d8b 100644
--- a/fs/overlayfs/super.c
+++ b/fs/overlayfs/super.c
@@ -1029,6 +1029,7 @@ static int ovl_get_fsid(struct ovl_fs *ofs, const struct path *path)
 	ofs->fs[ofs->numfs].sb = sb;
 	ofs->fs[ofs->numfs].pseudo_dev = dev;
 	ofs->fs[ofs->numfs].bad_uuid = bad_uuid;
+	ofs->fs[ofs->numfs].nofh = !ovl_can_decode_fh(sb);
 
 	return ofs->numfs++;
 }
@@ -1094,6 +1095,7 @@ static int ovl_get_layers(struct super_block *sb, struct ovl_fs *ofs,
 	if (ovl_upper_mnt(ofs)) {
 		ofs->fs[0].sb = ovl_upper_mnt(ofs)->mnt_sb;
 		ofs->fs[0].is_lower = false;
+		ofs->fs[0].nofh = !ovl_can_decode_fh(ofs->fs[0].sb);
 
 		if (ofs->casefold) {
 			err = ovl_set_encoding(sb, ofs->fs[0].sb);
