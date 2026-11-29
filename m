Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795920217;
	b=jJC2b9vTl0+L8XlVSlIWiqEv7gb9af6IBrergyQPchUxgZxRA5+WOIwFt6d1VimPGxdc
	 gGEAIUGwL05iwR4DtwEVsRC/drs8rRs7vONrD1Rg7ET96IrHyUYexqSuMhtXP9XApcnLO
	 mjNIAZw4U8WhcdOZ8u0/3I/8IBl07H3/nbqg/xuX+qDbhjq49gXI+0Ej9jnTPYPn2zkq4
	 rZaYGcBxx3AxR39oyiaWby1OxF/ky03GL2ngnuvDCkCvG2rl3VGzo+EaAGOuEF6J4zCMr
	 aQl8WxPubqLwa5/0AhuUBzGy0X3wteuYjoEHvn8+B8xea5/IaF/9kxW8NVYvBrH8jNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795920217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5kl5bC8qG2W6SxexiE16PHqkDIQvFIVbMQVd/gTABXw=;
	b=5kBmtAVlVMbD+p8MByLqxYpiuWzp3iHSVDrgIfjeH/emD6DnVhaxLSM8JVjJmZB85/HB
	 k5RucCi1H8ax1FurWqSeN5zc5/NorZ9O4eGywHM/ML8pslWb4g/jMtdH6+y1C03jhrCqu
	 WqOeZbiVsRmsT/9W7br3uIGIwdyKGik8MEfYGJ5quK7jFPSduHcwGd8Q/0+RtqnubgTF2
	 q45Xh66+dD1Uyui0v7SWHYkKxVfuBWfwQ684EXBxYgPjq/hlc2G2iz0PLYjMUIBZPBhUf
	 rV1leqJxYr9kyqkbzMT0G8V4th0HvkZiZqmQXHD/QnNv/wBTP0TKWwdRy9R9nUAqePQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wfM9DuzK;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18C5060A261F
	for <linux-unionfs@vger.kernel.org>; Sun, 29 Nov 2026 02:43:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18C5060A261F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wfM9DuzK
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso8325483f8f.0
        for <linux-unionfs@vger.kernel.org>; Sat, 28 Nov 2026 18:43:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795920215; x=1796525015; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5kl5bC8qG2W6SxexiE16PHqkDIQvFIVbMQVd/gTABXw=;
        b=wfM9DuzKALJrt6ttk7JvIn/NLi6Re4cA1skJnF2idECKdEhcJp18AfAkN6WcuKOEFz
         ALAdQq9LMnQktrywjGt5gAMKGWDL5MAIwoSDDtIjY5n9Vw04BygNdOdITums/WWCWQWT
         AgdKuqe+5UlxpcVuBcWhCdaML431LytGwI/hAxogXA9a1n2cku0MUidpSgO+xzXVIHfN
         YFAOSWHqeAa+OPCuimuSBCh3dPBkOSBDStlh5IJK6ogp9rgsKp8QJyA3mhqOvryatlae
         VGedvqp4HmgI31kUXUMyD38P/Q26x6M2cdJaTpP5spScvLTLsU3skOdQ6ZohdFeKsP3v
         zZGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795920215; x=1796525015;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5kl5bC8qG2W6SxexiE16PHqkDIQvFIVbMQVd/gTABXw=;
        b=kMjQ1bzLEJyniS02HVHJ6uMTWU34JjA2/fIcnmR5n2RmSJWA75BydhRXwxotQv71Yz
         Yh8ZACqkuvbX+ntMIK4Q6WJyHZOBxe1YdtwhR8KaSxhoETITroZm83KgxIo7/19iWNz/
         nRNuiF4n70uxKjNzlDWHrTlFuOsci8VJ56OjmIdrwRsQRIlSc3V62vC7RWtHWCbI2H+O
         QbQbKijyPuLYvuzw0faLNh7imXOneqXvzl6xfED2FwRfDxNd3OJRkZ/iXAOb/4DyOT+U
         eET8uo8e94CF5gisHMf0xO70pkBE7sR4Vac/iZCdl2obB4bne8YWCVsvx6HFsXx417rT
         QPQA==
X-Forwarded-Encrypted: i=1; AL+hErEcTeHQfUjHGprS7h/EvK73x8qiIhsy5N2wPFj+BcSs7KiGk9srCoGuIgelMfKdjFJYsb4Rk55jZGl2lOFM@vger.kernel.org
X-Gm-Message-State: APuU4Z8kQDCeDRea8nR4FZcMcxK8SV1gMCDkLUgWKhrZGTmYdLyH2STr
	HBbUZFOFZ0JyVrftT9XEHmdzTM61Kt9+YUl711aqjJRbk6UEjIwEh4aH
X-Gm-Gg: AZFdTZeEsh0yQTnoblNZUs0NWT+rxQ4vWVKhgnLdk1ud1Th0+cEaYToH0YqrOP2Lc7N
	t7rwuaJV1siErpv0wFyUeYONlFAWxlMTn0QY9QIoOnmJWpA6v3P52KmU2u2ZPEHCOjP4VvydEB6
	KbVTrVMKgjgUirQVEcEX163rcndVtsJ0pSmj0V80T7/T7fOM2jxEa1pfWgyTjyUwIuZmdnCJ8Ai
	76y+y3fNgBbFgf5A3xgQHLgHfyb5FK/snaZXIGXGPIHM2Y3KeiFzkc7iycNO7Vs797S37Iao7cL
	BHm7LviE8OAvuHjuR/wPxJXJk4jGh66XUV3HcHiqV0jboGHwk8/Yk+M9AeUJzPumWqyPLaSG6d0
	iRZDH1BOmT7kxxS66qsI8vFJ1rcG+SkBllH7aH07xyhjTo8q0eJLKJRpwevGF3B959r335hN0od
	iWitDnNmBqvJa7MjtL/Vb0WEHhpKiCKnDZihoDkKFS5rg8TbIN72cceaV+o43HzLsql6kxl9HCY
	PfGenHvtFcM0gl2W0avZK0FssFMxc8gXYhHNWVpmIpnSbEzG7HXCIjDNCR6BoOYXwhbwBVsN9vQ
	cyqPpTOrIWY90RgTpZ79hA3T
X-Received: by 2002:a05:6000:18a6:b0:48d:fd4d:7fbf with SMTP id ffacd0b85a97d-4abab5ea3a8mr60234091f8f.4.1795920215430;
        Sat, 28 Nov 2026 18:43:35 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110ba3sm46551960f8f.35.2026.11.28.18.43.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 18:43:35 -0800 (PST)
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
Subject: [PATCH v3 4/5] ntfs: switch to the new xflags fileattr API
Date: Sun, 29 Nov 2026 03:42:32 +0100
Message-ID: <20261129024233.2361718-5-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129024233.2361718-1-koray.fra@gmail.com>
References: <20261129024233.2361718-1-koray.fra@gmail.com>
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

Switch ntfs_fileattr_[gs]et() from the legacy FS_*_FL flags to the
modern xflags (FS_XFLAG_*) fileattr API with masks.

Assisted-by: Gemini:3.8-flash-high antigravity-cli-1.5.11
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
 fs/ntfs/file.c | 109 ++++++++++++++++++++++++++-----------------------
 1 file changed, 58 insertions(+), 51 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 50be49f4c913..34acf9333c41 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -155,31 +155,38 @@ int ntfs_file_release(struct inode *vi, struct file *filp)
  * @dentry: dentry to report the flags of
  * @fa: filled in with the flags of @dentry
  */
+#define NTFS_RO_XFLAGS (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT | \
+			FS_XFLAG_CASEFOLD)
+#define NTFS_RW_XFLAGS (FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
+			FS_XFLAG_NOATIME | FS_XFLAG_NODUMP)
 int ntfs_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
 {
 	struct inode *vi = d_inode(dentry);
 	struct ntfs_inode *ni = NTFS_I(vi);
-	u32 flags = 0;
+	u32 xflags = 0;
 
 	if (NVolShutdown(ni->vol))
 		return -EIO;
 
 	if (NInoCompressed(ni) || NInoWofCompressed(ni))
-		flags |= FS_COMPR_FL;
+		xflags |= FS_XFLAG_COMPR;
 	if (NInoEncrypted(ni))
-		flags |= FS_ENCRYPT_FL;
+		xflags |= FS_XFLAG_ENCRYPT;
 	if (vi->i_flags & S_IMMUTABLE)
-		flags |= FS_IMMUTABLE_FL;
+		xflags |= FS_XFLAG_IMMUTABLE;
 	if (vi->i_flags & S_APPEND)
-		flags |= FS_APPEND_FL;
+		xflags |= FS_XFLAG_APPEND;
 	if (vi->i_flags & S_NOATIME)
-		flags |= FS_NOATIME_FL;
+		xflags |= FS_XFLAG_NOATIME;
 	if (ni->linuxflags & NTFS_LINUXFLAGS_NODUMP)
-		flags |= FS_NODUMP_FL;
+		xflags |= FS_XFLAG_NODUMP;
 	if (!NVolCaseSensitive(ni->vol))
-		flags |= FS_CASEFOLD_FL;
+		xflags |= FS_XFLAG_CASEFOLD;
 
-	fileattr_fill_flags(fa, flags);
+	fileattr_fill_xflags(fa, xflags);
+	fa->fsx_xflags_ro_mask = NTFS_RO_XFLAGS;
+	fa->fsx_xflags_rw_mask = NTFS_RW_XFLAGS;
+	fa->has_masks = true;
 	return 0;
 }
 
@@ -207,11 +214,9 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 {
 	struct inode *vi = d_inode(dentry);
 	struct ntfs_inode *ni = NTFS_I(vi);
-	u32 allowed = FS_IMMUTABLE_FL | FS_APPEND_FL | FS_NODUMP_FL |
-		      FS_NOATIME_FL;
-	u32 readonly = 0;
-	u32 linuxflags = ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
-	unsigned int new_fl = 0;
+	u32 linuxflags = ni->linuxflags;
+	u32 rw_user_mask = fa->fsx_xflags_rw_mask;
+	unsigned int new_fl = 0, mask_fl = 0;
 	bool forced_immutable;
 	int err;
 
@@ -219,44 +224,46 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 	if (err)
 		return err;
 
-	if (fileattr_has_fsx(fa))
-		return -EOPNOTSUPP;
-
-	/* chattr passes the unchanged read-only flags back to us too. */
-	if (NInoCompressed(ni) || NInoWofCompressed(ni))
-		readonly |= FS_COMPR_FL;
-	if (NInoEncrypted(ni))
-		readonly |= FS_ENCRYPT_FL;
-	if ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL))
-		return -EOPNOTSUPP;
-	allowed |= readonly;
-
-	/* Case folding is a read-only, mount-wide property. */
-	if (!NVolCaseSensitive(ni->vol))
-		allowed |= FS_CASEFOLD_FL;
-	if (fa->flags & ~allowed)
-		return -EOPNOTSUPP;
-
-	forced_immutable = ntfs_is_forced_immutable(vi);
-	if (!(fa->flags & FS_IMMUTABLE_FL) && forced_immutable)
-		return -EPERM;
-
-	if (fa->flags & FS_IMMUTABLE_FL) {
-		new_fl |= S_IMMUTABLE;
-		/* Do not persist an immutable bit derived from the mount. */
-		if (!forced_immutable ||
-		    (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABLE))
-			linuxflags |= NTFS_LINUXFLAGS_IMMUTABLE;
+	if (rw_user_mask & FS_XFLAG_IMMUTABLE) {
+		forced_immutable = ntfs_is_forced_immutable(vi);
+		if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_immutable)
+			return -EPERM;
+
+		mask_fl |= S_IMMUTABLE;
+		if (fa->fsx_xflags & FS_XFLAG_IMMUTABLE) {
+			new_fl |= S_IMMUTABLE;
+			/* Do not persist an immutable bit derived from the mount. */
+			if (!forced_immutable ||
+			    (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABLE))
+				linuxflags |= NTFS_LINUXFLAGS_IMMUTABLE;
+		} else {
+			if (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABLE)
+				linuxflags &= ~NTFS_LINUXFLAGS_IMMUTABLE;
+		}
 	}
-	if (fa->flags & FS_APPEND_FL) {
-		new_fl |= S_APPEND;
-		linuxflags |= NTFS_LINUXFLAGS_APPEND;
+	if (rw_user_mask & FS_XFLAG_APPEND) {
+		mask_fl |= S_APPEND;
+		if (fa->fsx_xflags & FS_XFLAG_APPEND) {
+			new_fl |= S_APPEND;
+			linuxflags |= NTFS_LINUXFLAGS_APPEND;
+		} else {
+			linuxflags &= ~NTFS_LINUXFLAGS_APPEND;
+		}
+	}
+	if (rw_user_mask & FS_XFLAG_NODUMP) {
+		if (fa->fsx_xflags & FS_XFLAG_NODUMP)
+			linuxflags |= NTFS_LINUXFLAGS_NODUMP;
+		else
+			linuxflags &= ~NTFS_LINUXFLAGS_NODUMP;
 	}
-	if (fa->flags & FS_NODUMP_FL)
-		linuxflags |= NTFS_LINUXFLAGS_NODUMP;
-	if (fa->flags & FS_NOATIME_FL) {
-		new_fl |= S_NOATIME;
-		linuxflags |= NTFS_LINUXFLAGS_NOATIME;
+	if (rw_user_mask & FS_XFLAG_NOATIME) {
+		mask_fl |= S_NOATIME;
+		if (fa->fsx_xflags & FS_XFLAG_NOATIME) {
+			new_fl |= S_NOATIME;
+			linuxflags |= NTFS_LINUXFLAGS_NOATIME;
+		} else {
+			linuxflags &= ~NTFS_LINUXFLAGS_NOATIME;
+		}
 	}
 
 	mutex_lock(&ni->mrec_lock);
@@ -265,7 +272,7 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 	if (err)
 		return err;
 
-	inode_set_flags(vi, new_fl, S_IMMUTABLE | S_APPEND | S_NOATIME);
+	inode_set_flags(vi, new_fl, mask_fl);
 	inode_set_ctime_current(vi);
 	mark_inode_dirty(vi);
 	return 0;
-- 
2.56.0

