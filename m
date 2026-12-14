Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797250549;
	b=Z1Lxl0zIGbU/ZBmWMYwxEjhE8h3Gn4yTvJiPJ8QnoSP4a2HqWm5Y/HJtbcg7wSIIquIT
	 PcEaLBFHTdetVDY09voljX4781g0YlMwsChK7xomz4HykEIEw7xusABFIDBHNNyDbWHEx
	 vLwoVwiGaZnnyUO9duNvviP8gPzyBQT6gaKJuVhhwOnB72AZO9ctJwlj3XUwCNyF/jVnc
	 ctpmLOM364NARgvhc0IL2gazJ8smXPXAOCW6kJCvtK48ZJyytOnPFAQlz5BkpI0dHzI8+
	 vyg+xeCqfuFf/OpI3psnHhOq/7FsDJ4adW//8syjkdEPwchsvgjLHgwuK+Btoe5CapA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797250549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c0QlbPdQygpccXaT2+Tqm8nqB5a3MIM9uhKoMl2h8Sg=;
	b=CB9jg0pRwOvD6fb+DO3TrIUReVgTXs3MXQg3FddpL0hc3XPKqorrm/48zgOWrzjHFZW8
	 YuWMRwJYyxijVIFeiHWm0CrkoTxebpCGcshgY15Tj+XfDLUBuqm7fc5ANG1CxuxFrquSz
	 KBwLhVnDd7nKTaYnwFkQn6JcTNfF+bNYEc4Q4QGbVvWaUzfetJOqnzzi/CxUxyKiaOhHx
	 z0XPjuvXoy1iDiEgbu7LvcB2hCIpeQZRHndkDUopvFa0jqeQy/UalScUR6RD1sVbhQiwH
	 NzjM854IYwC9/+bKhv2sroM0DSi+AE7ag4ejkr76TBIMvzHHVsWR3TJADYSpiUm7olg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=svPeuzyC;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CC74606A327
	for <linux-unionfs@vger.kernel.org>; Mon, 14 Dec 2026 12:15:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CC74606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=svPeuzyC
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso8513909eec.0
        for <linux-unionfs@vger.kernel.org>; Mon, 14 Dec 2026 04:15:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797250547; x=1797855347; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c0QlbPdQygpccXaT2+Tqm8nqB5a3MIM9uhKoMl2h8Sg=;
        b=svPeuzyCsU4v1O6SJvv7WAw/k06qiwEniSI3hONmCEJWKu46/3Zn/NXWPt3dWa1QHZ
         9L/iWtZ6p2XtNyhg/2TyQz0e+wH8ZEos6wrHb+osywbzcNwJVV9OB9KkQBqF7wrddygC
         VRr2zUYrLtfjvRwXT8FrlMtghj+ol+ikqjTZ+9bM6bRRuqYJE+6/rpvv+CZ755yBbYuj
         C79fLZjrTC47MqynSsUvRjbJ2k9mKOExW5e3ph6Zby0KLvJl5ve7qpjw3qiG+wrhhMSo
         EJHxt2cYT6OS4rktbEg6QbA5k9mFotozBEXe3Qmf581Rs1nV/trp+27zeFj9IEHjAhCu
         pApw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797250547; x=1797855347;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c0QlbPdQygpccXaT2+Tqm8nqB5a3MIM9uhKoMl2h8Sg=;
        b=v8Sa142a7j+79M12QdEzHJSc+Lr/fR1VZW+XD0IfijcQG2kJQjObr4xxrYsKLMVzCS
         Wf/sTD8Lpn2ZR9jXhrmzIWJIli0v2s7ih9cLreX0FARZEuNicMgBpR2w2+OQIB+gDb1U
         JelZcL66rJhT4Ph1VocWu8tVEyKablTj3giPYYBFg6rNkc0uW3azgqx+tNe93nw7CRxR
         fjqvHCPwg0rNMr4EpLdKt4gSHFw4ZYEnsdr4TqL8x/n9Tf4eERbhLVSngKX8rw15U2/e
         f6ezNHhvvnviuwUJL98k/nGGyQv6zOcu2bYw4CfrRjuXTFetOCagegz14cUGpUVnCe+b
         XHPw==
X-Gm-Message-State: AB4q+uFDqB8YGlu5/ekM7qlcNSCRxKp3yhembA/yCWzLFpC35nucyKbR
	jxSiYoZAeDhAPadSDbwMfbaifBoUSkOOoWOYV4f00fVPxrPt/DX69/H6jEKtX1zSgSw=
X-Gm-Gg: AZFdTZdCBTDL+4USo+oiuZp0VjhMpwvNoCTv0L6pFS/EDAUcFlf37552BsjKd3saU3p
	CzUyJ48TWSLd/VmaWWudUMtqbjo/avtItiHz6o39GJJv/R6CpEufdTOIIUqwbbTKMrZNPalC0SM
	EIlPZ1YWOHp4PM8HIZaZ9mmH23J+rOLPEMsheRWP/yeQtlas5Nj8rqaQUqwj1HkY/diIsYfGDO5
	ALjVFX7hFXcb5qvFgf4L0nbTncVQ6LSvm6SZn0HcfaxbyTZR2+OedSx2Liyl9PGlEy5jrcfLI1N
	e3wPNHfLDhNGqIMWHEWwTopweP5Vfh1Pw2q0ej8nVE6y2tgnhBnRRMDD0X4v12tDDVzaSocQ3xA
	Yt00QEb3vemXYkf9EyKZTGw3wHN+Fu++2Xc5DHsZHGGtJgiolwxRdMAKV5ULbLA79dTy+44x3fj
	vA+RD/SIuPhg5YXogzRlNj1kdceKBqEgPTShiY0ygjWXobw549KRD9o5qI4Csvvd7IZLDpYRoem
	iF4M6gMouJPewbKF33WydBEU4ObzhuayYgzzsQW97SgdsP/XwVP5twXekWT1dcQLwUfRo42DSYI
	9pSQsVPvtNHuNb0ucHMoFuJct5OQQjslg1lzGCCo9jlEeC7d2TkuaOmYu3fYCNrypd12E7RrZDz
	auHAEpNM17vRZQpxohsO74D16gx5vOlKuyg==
X-Received: by 2002:a05:7300:30cb:b0:386:da66:671f with SMTP id 5a478bee46e88-389fc953575mr8351863eec.28.1797250547107;
        Mon, 14 Dec 2026 04:15:47 -0800 (PST)
Received: from LAPTOP-NTHRMJ1N (p13602176-ipxg46401marunouchi.tokyo.ocn.ne.jp. [153.189.178.176])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ab3f0sm24734570eec.11.2026.12.14.04.15.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:15:46 -0800 (PST)
From: JUCK-Kurohasu <rinkairinne2.28@gmail.com>
To: linux-unionfs@vger.kernel.org
Cc: miklos@szeredi.hu,
	amir73il@gmail.com,
	shuah@kernel.org,
	vgoyal@redhat.com,
	linux-kselftest@vger.kernel.org,
	"JUCK (Kohei Shimo)" <rinkairinne2.28@gmail.com>
Subject: [PATCH v3 2/3] ovl: rehash inode on metacopy data copy up
Date: Mon, 14 Dec 2026 21:15:28 +0900
Message-ID: <20261214121529.1640-3-rinkairinne2.28@gmail.com>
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

A metacopy file is hashed by its lower inode, because a lookup of its
upper finds the lower by name or by redirect.  When its data is copied
up, ovl_copy_up_meta_inode_data() removes the metacopy xattr, and from
then on a lookup of the upper finds the lower only by decoding the
origin file handle.  When the origin cannot be decoded, the lookup has
only the upper inode as the key, does not find the cached overlay inode
and creates a second one for the same upper inode, as on copy up of a
non-dir with a null origin.  This happens on a new hardlink and on the
same name after its dentry is evicted while the inode is pinned.

Factor the rehash out of ovl_inode_update() into ovl_inode_rehash() and
call it after the data copy up, with the lower that a lookup of the
upper finds from now on.  The origin xattr is read before the metacopy
xattr is removed.

Reproducer, as root:

  d=$(mktemp -d)
  mount -t tmpfs none "$d"
  mkdir "$d"/l "$d"/u "$d"/w "$d"/m
  mount -t ramfs none "$d"/l
  echo AAAA > "$d"/l/f
  mount -t overlay overlay -o lowerdir="$d"/l,upperdir="$d"/u \
        -o workdir="$d"/w,metacopy=on,redirect_dir=on "$d"/m
  chmod 600 "$d"/m/f
  echo BBBB >> "$d"/m/f
  ln "$d"/m/f "$d"/m/h
  test "$d"/m/f -ef "$d"/m/h; echo "test -ef rc=$?"

Before, test -ef returns 1.  After, it returns 0.

Fixes: 0c2888749363 ("ovl: A new xattr OVL_XATTR_METACOPY for file on upper")
Signed-off-by: JUCK (Kohei Shimo) <rinkairinne2.28@gmail.com>
---
 fs/overlayfs/copy_up.c   | 12 ++++++++++++
 fs/overlayfs/overlayfs.h |  2 ++
 fs/overlayfs/util.c      | 39 ++++++++++++++++++++++++---------------
 3 files changed, 38 insertions(+), 15 deletions(-)

diff --git a/fs/overlayfs/copy_up.c b/fs/overlayfs/copy_up.c
index 195015a..4ac9a2c 100644
--- a/fs/overlayfs/copy_up.c
+++ b/fs/overlayfs/copy_up.c
@@ -1126,6 +1126,7 @@ static int ovl_copy_up_meta_inode_data(struct ovl_copy_up_ctx *c)
 {
 	struct ovl_fs *ofs = OVL_FS(c->dentry->d_sb);
 	struct path upperpath;
+	bool has_origin_fh;
 	int err;
 	char *capability = NULL;
 	ssize_t cap_size = 0;
@@ -1134,6 +1135,14 @@ static int ovl_copy_up_meta_inode_data(struct ovl_copy_up_ctx *c)
 	if (WARN_ON(upperpath.dentry == NULL))
 		return -EIO;
 
+	/*
+	 * Without the metacopy xattr, a lookup of the upper finds the lower
+	 * only by decoding the origin file handle, so the inode may need to
+	 * be rehashed by its upper inode below.
+	 */
+	has_origin_fh = ovl_path_getxattr(ofs, &upperpath, OVL_XATTR_ORIGIN,
+					  NULL, 0) > 0;
+
 	if (c->stat.size) {
 		err = cap_size = ovl_getxattr_value(&upperpath, XATTR_NAME_CAPS,
 						    &capability, &cap_size);
@@ -1167,6 +1176,9 @@ static int ovl_copy_up_meta_inode_data(struct ovl_copy_up_ctx *c)
 	ovl_clear_flag(OVL_HAS_DIGEST, d_inode(c->dentry));
 	ovl_clear_flag(OVL_VERIFIED_DIGEST, d_inode(c->dentry));
 	ovl_set_upperdata(d_inode(c->dentry));
+	ovl_inode_rehash(d_inode(c->dentry), upperpath.dentry,
+			 ovl_copy_up_lookup_lower(c, has_origin_fh),
+			 ovl_test_flag(OVL_INDEX, d_inode(c->dentry)));
 out_free:
 	kvfree(capability);
 out:
diff --git a/fs/overlayfs/overlayfs.h b/fs/overlayfs/overlayfs.h
index ddddc84..131ae63 100644
--- a/fs/overlayfs/overlayfs.h
+++ b/fs/overlayfs/overlayfs.h
@@ -532,6 +532,8 @@ bool ovl_has_upperdata(struct inode *inode);
 void ovl_set_upperdata(struct inode *inode);
 const char *ovl_dentry_get_redirect(struct dentry *dentry);
 void ovl_dentry_set_redirect(struct dentry *dentry, const char *redirect);
+void ovl_inode_rehash(struct inode *inode, struct dentry *upperdentry,
+		      struct dentry *lowerdentry, bool index);
 void ovl_inode_update(struct inode *inode, struct dentry *upperdentry,
 		      struct dentry *lowerdentry, bool index);
 void ovl_dir_modified(struct dentry *dentry, bool impurity);
diff --git a/fs/overlayfs/util.c b/fs/overlayfs/util.c
index 8c76518..55b8ae5 100644
--- a/fs/overlayfs/util.c
+++ b/fs/overlayfs/util.c
@@ -589,6 +589,23 @@ void ovl_dentry_set_redirect(struct dentry *dentry, const char *redirect)
 	oi->redirect = redirect;
 }
 
+/*
+ * Hash @inode by the key that a lookup of @upperdentry would use.
+ * @lowerdentry is the lower dentry that such a lookup would find, if any.
+ */
+void ovl_inode_rehash(struct inode *inode, struct dentry *upperdentry,
+		      struct dentry *lowerdentry, bool index)
+{
+	struct inode *key;
+
+	key = ovl_hash_key(inode->i_sb, upperdentry, lowerdentry, index);
+	if (inode->i_private != key) {
+		remove_inode_hash(inode);
+		inode->i_private = key;
+		__insert_inode_hash(inode, (unsigned long) key);
+	}
+}
+
 /*
  * @lowerdentry is the lower dentry that a lookup of @upperdentry would find,
  * if any.
@@ -596,8 +613,6 @@ void ovl_dentry_set_redirect(struct dentry *dentry, const char *redirect)
 void ovl_inode_update(struct inode *inode, struct dentry *upperdentry,
 		      struct dentry *lowerdentry, bool index)
 {
-	struct inode *key;
-
 	WARN_ON(OVL_I(inode)->__upperdentry);
 
 	/*
@@ -615,20 +630,14 @@ void ovl_inode_update(struct inode *inode, struct dentry *upperdentry,
 	 * origin file handle cannot be decoded, which a lookup finds only by
 	 * its upper inode.
 	 *
-	 * The inode is not hashed between remove_inode_hash() and
-	 * __insert_inode_hash(), but no lookup looks for it in between.  The
-	 * key only changes for a non-dir whose lower is not a hardlink and is
-	 * not found by redirect, so only the dentry that is being copied up
-	 * leads to it, and that dentry is in use.  The upper inode can get
-	 * another name only by ovl_link(), which copies up first and so waits
-	 * for this copy up to finish.
+	 * The inode is not hashed for a moment while it is rehashed, but no
+	 * lookup looks for it in between.  The key only changes for a non-dir
+	 * whose lower is not a hardlink and is not found by redirect, so only
+	 * the dentry that is being copied up leads to it, and that dentry is
+	 * in use.  The upper inode can get another name only by ovl_link(),
+	 * which copies up first and so waits for this copy up to finish.
 	 */
-	key = ovl_hash_key(inode->i_sb, upperdentry, lowerdentry, index);
-	if (inode->i_private != key) {
-		remove_inode_hash(inode);
-		inode->i_private = key;
-		__insert_inode_hash(inode, (unsigned long) key);
-	}
+	ovl_inode_rehash(inode, upperdentry, lowerdentry, index);
 }
 
 static void ovl_dir_version_inc(struct dentry *dentry, bool impurity)
