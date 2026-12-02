Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248494;
	b=vM2ye+EDBRzc7Ry+fv9kUARS3/fnh6itBrGH+aIimLkEMtMnuBn3yWDepHqBwRsKmkgv
	 HgQOH4gq8D7XdVmeQEcttY4mu+EmLuK4NEBuCRqjzGGkbOtG0NuDFeQ9UZeUITeiAF2Ny
	 F3tqdsFC+UZMF6glcbjNQIA0TW1gja2C8iR6rjrJ4HjsC6kTNBlB8Kp4KVj5wq1wzRBcd
	 rqbb7U3lxxe5ShU9DaorHdEd9G2XJShMmjUDwcLuHEdsKRjOBdpy8+97tojSCy44lEMj/
	 CF0PSwX0EFCHKPHQ2e7eLaEJ7WtcAjJz33b3eEKWy13xuedozZMQsfLetOKvEkbqPQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=htSsJB8Z7V4uKKXNAPT4sDueOvngG4eIpBs+PRNVrJs=;
	b=deKr34nVEe0IBSXZh9CnAEcN/zv61PcHvVYpyBU+sW5YT85kniLdTArt++PddJSDqlA9
	 Q6EYXiq5lE2KW5QgYzI4SoawctPimvqa0BrX4e3DYFFHgKfoTAGHQ4hKbdQ6yXb5bAZXF
	 Cl/9K37WgX3643ol0BWZu//Pf/aeLxaTxp3ABNfnOPa0HHQtr5Pb7hF0mBINbUaaDVT5i
	 Z5vhfvFWPDjRo3Vu3FA9VNdzTa9KZB9hFDCYtNRJDCi+AD6cSY/WuokIFzTXvzPgvOual
	 z0d+McRmQSIUpAP1DspJx8oflE46iJJwAG2IQ1uZ1QNCibCK6Jz+LlcYHXbxNZnjVyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ArGjeZPF;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F4B560A3808
	for <linux-unionfs@vger.kernel.org>; Wed,  2 Dec 2026 21:54:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F4B560A3808
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ArGjeZPF
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo200366f8f.0
        for <linux-unionfs@vger.kernel.org>; Wed, 02 Dec 2026 13:54:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796248492; x=1796853292; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=htSsJB8Z7V4uKKXNAPT4sDueOvngG4eIpBs+PRNVrJs=;
        b=ArGjeZPFAIsDcHA5HVtoWrCpy26PETIXsguaPExrkX0564vivwI64+E9yUsckI/Uwb
         Snt9292fyiG3U0JFBwCK77FSJEH0QYWuXzi+qelQ+DloWelRfMuHlSILYlKdz4PfoVtA
         Mq3LEIXC45vUPOnp2XeaqIPQCwb8/3sAy9Ekziek7YTGs6h4h0jRa/h/kjQ1bz5ytR+0
         yTYSOBkA9/SRyScx42DBHq3bt5FnKMYkKARCbFcNlpgzmlaJL4lZXgrH8cDI8PzVH1Y+
         2WD12rnEG65DE6w4eVeIAmkL9iAMeHzwqfAhqiOSz/Q8Gtm8KxuEvPa4yyLSqMVPAGW5
         Gd6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796248492; x=1796853292;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=htSsJB8Z7V4uKKXNAPT4sDueOvngG4eIpBs+PRNVrJs=;
        b=MVwfSMjqZuFNaXMVO5Zmhg79EoHQFucflX9p7/GiGKuweXAi5wt2e8GlCtvvlPyL0l
         DG6m/4qccDSLylh9k0pxqwK0+2u9Qf7FDaxvyUlLdvYlJUz3OvQ9dm7xBwV44suQCNad
         aXtU9kHKk8FAn2T7Mo8p0S36anYjzQF48a+c8D47JbzwNoGaoq7b4RKzxdLrYQoZ66W5
         ayVYm6QSngAdGSud5B/EcJck2cQMSm3vUnnCHFLG6J3fjeldcus7GcPfIaWr2Zn+PC56
         Fdu/d5iXFI35j8KFJmBredTynm3gqr9v+Q1nGqZkwFcpS54gpowwYjX3eWLZ9MmhZZCu
         0g0Q==
X-Forwarded-Encrypted: i=1; AL+hErEWkyuebGpxpUVTtP9IVHruSLO/o8Jcx8Qr4oMfTlzoW1Qd4BAS1+e9z9HQ4Y5nPm4azIw+01P+gBt0zWGo@vger.kernel.org
X-Gm-Message-State: APuU4Z9Tq+s4/9akxkSa8Kh063C9/YfwPHjlLJuVOkUv/KsjsY9X1Vd5
	h5Xj6nDOwRtU/ch+PqGnDttCZqVZ1cCy7F+xHIuzlok1tPvLCxvpJgKQ
X-Gm-Gg: AZFdTZedAz3ZaZo9qvktbMeGbXgJnnf+rGOK6xCLcCtmywpETSnuqeFRAhtjNsNVL5L
	8jcb6YJrXAV92A+Opzxr1H/O3Ob9N8hlQzrNH818O1WLGPP6br/jinDNk7uIs3OoMElEmvNBf4C
	rf45Mdh69YXm9FTTUbw44rfwjVBwLM+q79bocH456SGEl5zP609PBUv53Ti3lmTUgV2oYLgC5x6
	cmJl70svAOwjttq4u0H+HvSZV1xzpgtqrRmUqFTLr2Cyuz20tQW/QjH0TdAPHJ65Rf2R+itSgho
	OeJmkQn8NUTtdG5yCEhRFr6DcAkCTfgmR5bFSGYMg+EqoEHYuRCk3UjtI/TyjhwT/UJRtNNY55i
	oAv8OJkBEpukX5lKHMsNqOO6iIiPAh/rGYn7Ni4rGun85GqYIu6s9QPT2IjpJwB87YL/wlWjTzu
	/fGZfHMXRS3uFTdg2a6XFCx8CdFIQNIR3Y14P43VI6FeqQgqRBDBgDkiDyToykokmHchZneWl5C
	sfklTnVglSleYhFsE9FIVIlcpyTBhkD6P0s63Dm6uqOWtDmkgzqFvpOfCi2mGHytd6Ld815FcsU
	P1VqbG9qZ1gyREc4pQjFSqyl
X-Received: by 2002:a05:6000:29ce:b0:4c8:135e:b43c with SMTP id ffacd0b85a97d-4cf48b3d19bmr97052f8f.6.1796248492364;
        Wed, 02 Dec 2026 13:54:52 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm78560708f8f.1.2026.12.02.13.54.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:54:52 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Eric Biggers <ebiggers@kernel.org>,
	"Theodore Y . Ts'o" <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Alexander Aring <alex.aring@gmail.com>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Lauri Gates <lauri.gates@gmail.com>,
	Christoph Hellwig <hch@infradead.org>,
	Dave Chinner <dgc@kernel.org>,
	linux-btrfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	ntfs@lists.linux.dev,
	linux-nfs@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	koraynilay <koray.fra@gmail.com>
Subject: [PATCH v4 6/7] ntfs: support the fileattr API masks in ntfs_fileattr_get/set()
Date: Wed,  2 Dec 2026 22:54:26 +0100
Message-ID: <20261202215427.798262-7-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261202215427.798262-1-koray.fra@gmail.com>
References: <20261202215427.798262-1-koray.fra@gmail.com>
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

Add support for the new fileattr API with masks in ntfs_fileattr_get()
and ntfs_fileattr_set().

To check for unsupported xflags, add fileattr_has_invalid_fsx_masks()
helper and use it in place of the previous checks in ntfs_fileattr_set().

Signed-off-by: koraynilay <koray.fra@gmail.com>
---
 fs/ntfs/file.c           | 72 +++++++++++++++++++++++-----------------
 include/linux/fileattr.h | 31 +++++++++++++++++
 2 files changed, 72 insertions(+), 31 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index ca088e7d636b..44c025c7280a 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -150,6 +150,11 @@ int ntfs_file_release(struct inode *vi, struct file *filp)
 	return 0;
 }
 
+#define NTFS_RO_XFLAGS (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT | \
+			FS_XFLAG_CASEFOLD)
+#define NTFS_RW_XFLAGS (FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
+			FS_XFLAG_NOATIME | FS_XFLAG_NODUMP)
+
 /*
  * ntfs_fileattr_get - inode_operations::fileattr_get
  * @dentry: dentry to report the flags of
@@ -180,6 +185,9 @@ int ntfs_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
 		xflags |= FS_XFLAG_CASEFOLD;
 
 	fileattr_fill_xflags(fa, xflags);
+	fa->fsx_xflags_ro_mask = NTFS_RO_XFLAGS;
+	fa->fsx_xflags_rw_mask = NTFS_RW_XFLAGS;
+	fa->has_masks = true;
 	return 0;
 }
 
@@ -207,65 +215,67 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 {
 	struct inode *vi = d_inode(dentry);
 	struct ntfs_inode *ni = NTFS_I(vi);
-	u32 allowed = FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | FS_XFLAG_NODUMP |
-		      FS_XFLAG_NOATIME;
-	u32 readonly = 0;
-	u32 linuxflags = ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
-	unsigned int new_fl = 0;
-	bool forced_immutable;
+	u32 linuxflags = ni->linuxflags;
+	u32 rw_user_mask = fa->fsx_xflags_rw_mask;
+	unsigned int new_fl = 0, mask_fl = 0;
+	unsigned int new_linuxflags = 0, mask_linuxflags = 0;
+	bool forced_immutable = false;
 	int err;
 
 	err = ntfs_emergency_state(ni->vol);
 	if (err)
 		return err;
 
-	if (fa->fsx_extsize || fa->fsx_cowextsize || fa->fsx_projid)
-		return -EOPNOTSUPP;
-
-	/* chattr passes the unchanged read-only flags back to us too. */
-	if (NInoCompressed(ni) || NInoWofCompressed(ni))
-		readonly |= FS_XFLAG_COMPR;
-	if (NInoEncrypted(ni))
-		readonly |= FS_XFLAG_ENCRYPT;
-	if ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT))
+	if (fileattr_has_invalid_fsx_masks(fa, NTFS_RW_XFLAGS, NTFS_RO_XFLAGS))
 		return -EOPNOTSUPP;
-	allowed |= readonly;
 
-	/* Case folding is a read-only, mount-wide property. */
-	if (!NVolCaseSensitive(ni->vol))
-		allowed |= FS_XFLAG_CASEFOLD;
-	if (fa->fsx_xflags & ~allowed)
-		return -EOPNOTSUPP;
-
-	forced_immutable = ntfs_is_forced_immutable(vi);
-	if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_immutable)
-		return -EPERM;
+	if (rw_user_mask & FS_XFLAG_IMMUTABLE) {
+		forced_immutable = ntfs_is_forced_immutable(vi);
+		if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_immutable)
+			return -EPERM;
 
+		mask_fl |= S_IMMUTABLE;
+		mask_linuxflags |= NTFS_LINUXFLAGS_IMMUTABLE;
+	}
 	if (fa->fsx_xflags & FS_XFLAG_IMMUTABLE) {
 		new_fl |= S_IMMUTABLE;
 		/* Do not persist an immutable bit derived from the mount. */
 		if (!forced_immutable ||
 		    (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABLE))
-			linuxflags |= NTFS_LINUXFLAGS_IMMUTABLE;
+			new_linuxflags |= NTFS_LINUXFLAGS_IMMUTABLE;
+	}
+
+	if (rw_user_mask & FS_XFLAG_APPEND) {
+		mask_fl |= S_APPEND;
+		mask_linuxflags |= NTFS_LINUXFLAGS_APPEND;
 	}
 	if (fa->fsx_xflags & FS_XFLAG_APPEND) {
 		new_fl |= S_APPEND;
-		linuxflags |= NTFS_LINUXFLAGS_APPEND;
+		new_linuxflags |= NTFS_LINUXFLAGS_APPEND;
 	}
+
+	if (rw_user_mask & FS_XFLAG_NODUMP)
+		mask_linuxflags |= NTFS_LINUXFLAGS_NODUMP;
 	if (fa->fsx_xflags & FS_XFLAG_NODUMP)
-		linuxflags |= NTFS_LINUXFLAGS_NODUMP;
+		new_linuxflags |= NTFS_LINUXFLAGS_NODUMP;
+
+	if (rw_user_mask & FS_XFLAG_NOATIME) {
+		mask_fl |= S_NOATIME;
+		mask_linuxflags |= NTFS_LINUXFLAGS_NOATIME;
+	}
 	if (fa->fsx_xflags & FS_XFLAG_NOATIME) {
 		new_fl |= S_NOATIME;
-		linuxflags |= NTFS_LINUXFLAGS_NOATIME;
+		new_linuxflags |= NTFS_LINUXFLAGS_NOATIME;
 	}
 
 	mutex_lock(&ni->mrec_lock);
-	err = ntfs_ea_set_linuxflags(vi, linuxflags);
+	new_linuxflags |= linuxflags & ~mask_linuxflags;
+	err = ntfs_ea_set_linuxflags(vi, new_linuxflags);
 	mutex_unlock(&ni->mrec_lock);
 	if (err)
 		return err;
 
-	inode_set_flags(vi, new_fl, S_IMMUTABLE | S_APPEND | S_NOATIME);
+	inode_set_flags(vi, new_fl, mask_fl);
 	inode_set_ctime_current(vi);
 	mark_inode_dirty(vi);
 	return 0;
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index 898511c04f3f..2f9b9fed1600 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -95,6 +95,37 @@ int copy_fsxattr_to_user(const struct file_kattr *fa, struct fsxattr __user *ufa
 void fileattr_fill_xflags(struct file_kattr *fa, u32 xflags);
 void fileattr_fill_flags(struct file_kattr *fa, u32 flags);
 
+static inline bool fileattr_has_invalid_fsx_masks(const struct file_kattr *fa,
+						  const u32 allowed_rw,
+						  const u32 allowed_ro)
+{
+	const u32 allowed_all = allowed_rw | allowed_ro;
+
+	if (WARN_ON_ONCE(!fa->fsx_valid || !fa->has_masks))
+		return true;
+
+	if (WARN_ON_ONCE((fa->fsx_xflags & allowed_rw) & ~fa->fsx_xflags_rw_mask))
+		return true;
+
+	if (fa->fsx_xflags_rw_mask & ~allowed_rw)
+		return true;
+
+	if (fa->fsx_xflags & ~allowed_all)
+		return true;
+
+	if (!(allowed_all & (FS_XFLAG_EXTSIZE | FS_XFLAG_EXTSZINHERIT)) &&
+	    fa->fsx_extsize)
+		return true;
+
+	if (!(allowed_all & FS_XFLAG_PROJID) && fa->fsx_projid)
+		return true;
+
+	if (!(allowed_all & FS_XFLAG_COWEXTSIZE) && fa->fsx_cowextsize)
+		return true;
+
+	return false;
+}
+
 /**
  * fileattr_has_fsx - check for extended flags/attributes
  * @fa:		fileattr pointer
-- 
2.56.0

