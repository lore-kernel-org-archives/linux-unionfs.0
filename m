Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985976;
	b=yaVnnQXspP38T0bOlpC6Gxa3CYP0MoFY41Ir830U4UpNt0QP2b9N+kQUbEnznkLNjDfQ
	 G16N9vCC4857+eDLubUNitv9vUM2mAqrYi8z7Wvt89NiWsHySQxT29lHT7TSSmtN+LK+O
	 xZlvvZaKDRKPEJyqYISzTYUVnvAambhb1XBYJRtCu6Muskb1I0bY4izvJXrAzDsAa6409
	 G7BVB63Yn6wfeLTHbfeasoXnvZ+qbAsRZ5uDN6yRtvwGOLJsGJ7qCvlqnAneD2tyQfgVC
	 cZwPT6w23hj8LfZhXtIRNPInT+f8g3qbQh7rXo8ngwDyu4ZVHY9qAypiq+vx5l2M5HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=yC9/omW+bPscto0SPyHScZIoXdnpMg3FHReshC91/7Y=;
	b=rY9INGDixhF3iva0JPR+BgVkJw8yfLEleM0Ru5lI6A0XG8x8pwEfOuuf7TCDFhyiBucq
	 92aiXjNo842GndW4KOxWvdDEqmnMLEvQf5DwGZy3nAmZ5emWo6Ayl3RwBjmFQdkBeFphv
	 0bGGzcfQYCF97HcPNZkYjXUJLKiL/kexJygiSq1gz2ZyFgY9HZVcRjftS8yKTfyu+61Tj
	 gCSzpjLNt2b/QIVt6LZSXfvl5EZHRdtEYLfEzCNZM5cVsDamq5SRu3fx9zM+GAbkoP/Me
	 lW2neXOfv0ZhVEo67Z6EbDHEPQQsfgpwAZjkKqydsNX3gXv53R08IZajlhAeMliWLzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lGgRQm6b;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F34DB606A339
	for <linux-unionfs@vger.kernel.org>; Wed, 23 Dec 2026 00:32:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F34DB606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lGgRQm6b
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38af265f23cso2462785eec.1
        for <linux-unionfs@vger.kernel.org>; Tue, 22 Dec 2026 16:32:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797985975; x=1798590775; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yC9/omW+bPscto0SPyHScZIoXdnpMg3FHReshC91/7Y=;
        b=lGgRQm6bS2tIX4IQ3ivCA1sk5KPzx3foDEIFW1aF3b97oTBPIRhUwn7pBcMa9nqRDo
         +I/OBwMuihoKuLduGo3ySKU+oTCtPVnnjWlObJG1RznBjNmguIc9ikTr5cvwNk37zmO0
         +vkEqxVjp6gfk0xZ2U6d9L2lg2xkfKBLE/mnP1YGeL134X9oL50MFmtFsGSij64Vh3pb
         qnSlS9xHyXokAbKyTAT10KDqE+t7oPpCB+Xlu9TEULVONUqVjTPy2U7/1WYivgYwFVsz
         pnnh0Uuv1LrakvEUN1WwRnpB2v5rYBeqYTMwkiU5yttxuWhVV3lAYdc9wJToDIOgzPXu
         Lolg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985975; x=1798590775;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yC9/omW+bPscto0SPyHScZIoXdnpMg3FHReshC91/7Y=;
        b=HKBehRu8HQCMM8+lFhafZxbUnlK7CYMXnvYS3bv3NkeI0Xj4cYxcHL7lHNWE0+DP4k
         DD3dsipQjNg5e0hS3R2/nzr5c/HHtZYe8xCJFl9vB4c32XJCItFd6DzUqgJ7s5MBTtHe
         7wqLmVKm6DvKJO+8cw5KlZQKvZd5bBR+HpTyE8xT8VOQ8IOs+xGqbIyLCl6QWZOr0snw
         ViHJ0mEZgyem8FmYVFUQWrWYZFPLPI9kTRr3kK845DpRCM6A9T7RNJZ1Wfr1nnsMEYoE
         YTwUSM4kkICW6BJG+5PSZSJXh4RHH/yERgota4gI4hgo+P/1iz4xtfM02a4EnfB2HLKi
         a2tw==
X-Forwarded-Encrypted: i=1; AL+hErEwrPcccHlLtT3wGnYGg2JUTh8YgSLVbQES0zE4fAO0xELAe7g2xl2LuDCe38aETSPqSql1J/iXvkS5Dxd4@vger.kernel.org
X-Gm-Message-State: AB4q+uETzY46bDUT5DAm25AKlQFV8/0Q5VlsMd+izUQRPSjlxKL77B0i
	+Y2k8rxp3lXPxx9kwhDQL3uDegUB7h1Kp9Ap6kMzLhgQBMTwPTajw7efcTrOxA==
X-Gm-Gg: AZFdTZey4P1aGRwoG82/efB74NNB2/HidwzrXfXWSARY2n28Wdaad79FkIgtt3qmoBi
	fzCsD74f4Ps0Ncy+0lBCZU9JUtOy2Ewm4e8LwEElLWhxKiNsYKJzhjm0sdavME8OR1rt67534Gu
	dt9S8XI5bIPrIXeCrwaJfVZ3niAWtl4KXC1+YwbiWWbQnwRtLY4vmCBjlNqhFp5UlTpSevh17JM
	Vak7J5QfyMfKblk1zdpjLAGadE+SPsiELIp2pcKL0B6ZAcZ4Snb4aiP9IqwmFDkRlyU9wMxgwWS
	rcP92KvELsZZZsSo3aQ4ytBdykHQ6LSNS1oQWCi2cqfFVOgF6ks7bmhsy7PZF7BSgsv4QI7VGNH
	cbTDBGXDcrVr+ke9IdLKFhEf5MfoZB+YNASsd1qkB2pDcL0o+i9KbxaffKBlLgndVt0QjM/1eMC
	uL5aBQ/rxZBzQ3JKtMgy3Y3k/gCaGZ+nE3jrul3+A2t3qe+W+7LFYHcIwrttPlodeNMwmoi3vcz
	ZI/pmZLtOnIUAReI3uzNUR0e5l/m+NLeZhBW7yp5sEb324WIcY5qXRYs0ifiNoxKzcrBrXEpyn7
	icee0PNkSd7rZVgtZm63jQK/7YepnazFgyPH++2+8OifLNkAjat8iQ==
X-Received: by 2002:a05:7300:80d6:b0:386:ad86:21a9 with SMTP id 5a478bee46e88-38b183470famr5382861eec.13.1797985974773;
        Tue, 22 Dec 2026 16:32:54 -0800 (PST)
Received: from [127.0.1.1] ([137.132.219.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm37049962eec.20.2026.12.22.16.32.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:32:54 -0800 (PST)
From: Yeqi Fu <tombox1337@gmail.com>
To: Miklos Szeredi <miklos@szeredi.hu>, Amir Goldstein <amir73il@gmail.com>,
 linux-unionfs@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] ovl: allow copy-up of open unlinked lower regular files
Date: Wed, 23 Dec 2026 08:32:50 +0800
Message-ID: <179798597023.477337.14322996942646631956@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

When a lower-layer regular file is opened O_RDONLY and then unlinked,
calling fchmod() or futimens() on the open descriptor triggers copy-up
through ovl_copy_up_one(). Because the overlay dentry no longer has an
upper alias, ovl_do_copy_up() attempts to rename or link the copied-up
temporary file back into the upper directory at its original name, where
a whiteout or a newly created replacement file already exists, failing
with -EEXIST and leaving the file mode and timestamps unchanged.

Detect unlinked regular files (d_is_reg(dentry) && !i_nlink) once the
overlay inode lock is held in ovl_copy_up_one(). For such files, copy up
into an unlinked upper inode--leaving the O_TMPFILE unlinked or
unlinking the workdir temp file while keeping the dentry positive--
without creating an upper name or index entry and without calling
ovl_link_up(). Update ovl_already_copied_up() and
ovl_already_copied_up_locked() to treat already-copied-up unlinked files
like disconnected dentries so repeated metadata updates reuse the
unlinked upper inode without disturbing any replacement file at the
original path.

Signed-off-by: Yeqi Fu <tombox1337@gmail.com>
---
diff --git a/fs/overlayfs/copy_up.c b/fs/overlayfs/copy_up.c
index c147ad1..81f75d9 100644
--- a/fs/overlayfs/copy_up.c
+++ b/fs/overlayfs/copy_up.c
@@ -589,6 +589,7 @@ struct ovl_copy_up_ctx {
 	const struct ovl_fh *origin_fh;
 	bool origin;
 	bool indexed;
+	bool unlinked;
 	bool metacopy;
 	bool metacopy_digest;
 	bool metadata_fsync;
@@ -806,24 +807,41 @@ static int ovl_copy_up_workdir(struct ovl_copy_up_ctx *c)
 	 * ovl_copy_up_data(), so lock workdir and destdir and make sure that
 	 * temp wasn't moved before copy up completion or cleanup.
 	 */
-	rd.mnt_idmap = ovl_upper_mnt_idmap(ofs);
-	rd.old_parent = c->workdir;
-	rd.new_parent = c->destdir;
-	rd.flags = 0;
-	/* The name may have been taken since lookup, never replace it */
-	err = start_renaming_dentry(&rd, LOOKUP_EXCL, temp,
-				    &QSTR_LEN(c->destname.name, c->destname.len));
-	if (err && err != -EEXIST) {
-		/* temp or workdir moved underneath us? map to -EIO */
-		err = -EIO;
-	}
-	if (err)
-		goto cleanup_unlocked;
+	if (c->unlinked) {
+		inode_lock_nested(d_inode(c->workdir), I_MUTEX_PARENT);
+		if (temp->d_parent == c->workdir) {
+			err = ovl_copy_up_metadata(c, temp);
+			if (!err) {
+				/* Keep the dentry positive across vfs_unlink(). */
+				dget(temp);
+				err = ovl_do_unlink(ofs, d_inode(c->workdir), temp);
+				dput(temp);
+			}
+		} else {
+			err = -EIO;
+		}
+		inode_unlock(d_inode(c->workdir));
+	} else {
+		rd.mnt_idmap = ovl_upper_mnt_idmap(ofs);
+		rd.old_parent = c->workdir;
+		rd.new_parent = c->destdir;
+		rd.flags = 0;
+		/* The name may have been taken since lookup, never replace it */
+		err = start_renaming_dentry(&rd, LOOKUP_EXCL, temp,
+					    &QSTR_LEN(c->destname.name,
+						      c->destname.len));
+		if (err && err != -EEXIST) {
+			/* temp or workdir moved underneath us? map to -EIO */
+			err = -EIO;
+		}
+		if (err)
+			goto cleanup_unlocked;
 
-	err = ovl_copy_up_metadata(c, temp);
-	if (!err)
-		err = ovl_do_rename_rd(&rd);
-	end_renaming(&rd);
+		err = ovl_copy_up_metadata(c, temp);
+		if (!err)
+			err = ovl_do_rename_rd(&rd);
+		end_renaming(&rd);
+	}
 
 	if (err)
 		goto cleanup_unlocked;
@@ -885,6 +903,10 @@ static int ovl_copy_up_tmpfile(struct ovl_copy_up_ctx *c)
 	err = ovl_copy_up_metadata(c, temp);
 	if (err)
 		goto out;
+	if (c->unlinked) {
+		newdentry = dget(temp);
+		goto install;
+	}
 
 	upper = ovl_start_creating_upper(ofs, c->destdir,
 					 &QSTR_LEN(c->destname.name,
@@ -906,6 +928,7 @@ static int ovl_copy_up_tmpfile(struct ovl_copy_up_ctx *c)
 	if (err)
 		goto out;
 
+install:
 	if (c->metacopy_digest)
 		ovl_set_flag(OVL_HAS_DIGEST, d_inode(c->dentry));
 	else
@@ -941,6 +964,12 @@ static int ovl_do_copy_up(struct ovl_copy_up_ctx *c)
 	struct name_snapshot name;
 	bool to_index = false;
 
+	/* An unlinked file has no upper name or index entry to install. */
+	if (c->unlinked) {
+		c->destdir = c->workdir;
+		goto copy_up;
+	}
+
 	/*
 	 * Indexed non-dir is copied up directly to the index entry and then
 	 * hardlinked to upper dir. Indexed dir is copied up to indexdir,
@@ -996,11 +1025,18 @@ static int ovl_do_copy_up(struct ovl_copy_up_ctx *c)
 			goto out;
 	}
 
+copy_up:
 	/* Should we copyup with O_TMPFILE or with workdir? */
 	if (S_ISREG(c->stat.mode) && ofs->tmpfile)
 		err = ovl_copy_up_tmpfile(c);
 	else
 		err = ovl_copy_up_workdir(c);
+	if (c->unlinked) {
+		if (!err)
+			ovl_dentry_update_reval(c->dentry,
+						ovl_dentry_upper(c->dentry));
+		return err;
+	}
 	if (err)
 		goto out;
 
@@ -1217,9 +1253,12 @@ static int ovl_copy_up_one(struct dentry *parent, struct dentry *dentry,
 		if (err > 0)
 			err = 0;
 	} else {
+		/* Unlink serializes with copy-up on the overlay inode lock. */
+		ctx.unlinked = ovl_is_unlinked(dentry);
 		if (!ovl_dentry_upper(dentry))
 			err = ovl_do_copy_up(&ctx);
-		if (!err && parent && !ovl_dentry_has_upper_alias(dentry))
+		if (!err && parent && !ctx.unlinked &&
+		    !ovl_dentry_has_upper_alias(dentry))
 			err = ovl_link_up(&ctx);
 		if (!err && ovl_dentry_needs_data_copy_up_locked(dentry, flags))
 			err = ovl_copy_up_meta_inode_data(&ctx);
diff --git a/fs/overlayfs/overlayfs.h b/fs/overlayfs/overlayfs.h
index 943291d..f339286 100644
--- a/fs/overlayfs/overlayfs.h
+++ b/fs/overlayfs/overlayfs.h
@@ -547,6 +547,11 @@ static inline struct file *ovl_path_open(const struct path *path, int flags)
 
 int ovl_copy_up_start(struct dentry *dentry, int flags);
 void ovl_copy_up_end(struct dentry *dentry);
+static inline bool ovl_is_unlinked(struct dentry *dentry)
+{
+	return d_is_reg(dentry) && !READ_ONCE(d_inode(dentry)->i_nlink);
+}
+
 bool ovl_already_copied_up(struct dentry *dentry, int flags);
 char ovl_get_dir_xattr_val(struct ovl_fs *ofs, const struct path *path,
 			   enum ovl_xattr ox);
diff --git a/fs/overlayfs/util.c b/fs/overlayfs/util.c
index da70487..99f3b72 100644
--- a/fs/overlayfs/util.c
+++ b/fs/overlayfs/util.c
@@ -697,10 +697,11 @@ struct file *ovl_path_open_realfile(const struct file *user_file,
 /* Caller should hold ovl_inode->lock */
 static bool ovl_already_copied_up_locked(struct dentry *dentry, int flags)
 {
-	bool disconnected = dentry->d_flags & DCACHE_DISCONNECTED;
+	bool no_alias = (dentry->d_flags & DCACHE_DISCONNECTED) ||
+			ovl_is_unlinked(dentry);
 
 	if (ovl_dentry_upper(dentry) &&
-	    (ovl_dentry_has_upper_alias(dentry) || disconnected) &&
+	    (ovl_dentry_has_upper_alias(dentry) || no_alias) &&
 	    !ovl_dentry_needs_data_copy_up_locked(dentry, flags))
 		return true;
 
@@ -709,7 +710,8 @@ static bool ovl_already_copied_up_locked(struct dentry *dentry, int flags)
 
 bool ovl_already_copied_up(struct dentry *dentry, int flags)
 {
-	bool disconnected = dentry->d_flags & DCACHE_DISCONNECTED;
+	bool no_alias = (dentry->d_flags & DCACHE_DISCONNECTED) ||
+			ovl_is_unlinked(dentry);
 
 	/*
 	 * Check if copy-up has happened as well as for upper alias (in
@@ -725,7 +727,7 @@ bool ovl_already_copied_up(struct dentry *dentry, int flags)
 	 *      with rename.
 	 */
 	if (ovl_dentry_upper(dentry) &&
-	    (ovl_dentry_has_upper_alias(dentry) || disconnected) &&
+	    (ovl_dentry_has_upper_alias(dentry) || no_alias) &&
 	    !ovl_dentry_needs_data_copy_up(dentry, flags))
 		return true;
 

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
