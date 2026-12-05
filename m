Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796480703;
	b=vCCmELQUKPy/f1ztwQ+u6bX+rdFn1dwHBDlDlxs7ZB5bXhDZQz+JZFB1mWi6WCxqtob+
	 qxlymUhJ7zS+EWHkm/XuuLQhDy2P+NcODIq6xKbwLjizDaKYrNpjZI48NxW6bJoZZ2y7m
	 EciHP6BuWVgzoYfHx/KLNIDucS+zQmcoig4vvdkEZmDPKLdGcq6P6EanS1cjOdwPFxE88
	 KaPsiSzG28HVnA/PaEUCD79Qf6hmcozoXlFrVfCzyl1VAXZzDHELnjmLDTYLCKYLtjELW
	 cWnWs1h+aLJSS8i6RGPnlY49PEGhw7QYA/L8MmsjCYBEgAi4ilmwqiEtfqz1rT5ZX2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796480703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AUdwKZdcLzur6iTmvh/gblhEwTYwPtC7g3d45T5/J3k=;
	b=fUdH33DRoJsXl64t2gcZNE9doM2Hq3Wv+AHmcfGLG0UyhoOqCPMw3DzMBb0fdinNhM0g
	 QPR3p5+gfquiymwJw47TaRwzJN+IyQ3M1naBn7F6selKPhzZgLxF4Fn8zzWbEPY6i3QNy
	 xE4QZ9rJxVv5SFyBeTmvCTlGC5V6dib5Z5hXj35G02Iy6Xe76nHM0NEus6aDLHAWDZo42
	 iIcnPZsSWP01OOoNKFnTClGrpbO4Me3YsXENvWLQPqy+KHhubDQwM7JfiRsfK05A7oXdS
	 QXP9Kfljkc8ckrL9+6bn2KJu3EvEKWYMr3f/Dfo3DVpnMOu4LzbI9R9iXTL3IkGTasw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p6dWMqQO;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A7E860A5BE5
	for <linux-unionfs@vger.kernel.org>; Sat,  5 Dec 2026 14:25:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A7E860A5BE5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p6dWMqQO
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb55cda775so11284015e9.0
        for <linux-unionfs@vger.kernel.org>; Sat, 05 Dec 2026 06:25:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796480702; x=1797085502; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AUdwKZdcLzur6iTmvh/gblhEwTYwPtC7g3d45T5/J3k=;
        b=p6dWMqQOAB8T1nkrGpvsLMWCY5kgBqc5NDjPZb/6jo2CxnoygoEO/Z1590DTEWcx95
         8m6XkG+5dQz+PC3l0/NBmgKMSvGnnMWE/0IPBESq3nY1yVVqx0DknJOLHxvLPuk2pzj6
         u4xIED8N5qSv+pSL49GIWKP3Q+YXWtvOXNMJCiAfIXl/bLDNrxoHw8N15ebZRoAx+PlB
         RYz2HLidvo1fqci85So94SqnmdAl3zob2lSVW8nyKyDSGsyKCXnpWWwyNmG7QprFe4S0
         AMCO7vVTHdvPgQFwfUSqtGTEXldrCddNlHgnFpzsJ/yHlpFGy9AsRb8ZzypCc9v45fto
         +/+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796480702; x=1797085502;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AUdwKZdcLzur6iTmvh/gblhEwTYwPtC7g3d45T5/J3k=;
        b=pPxMv+4ZYHzmCCYOuvUTFeGmS2JA/bjN18crhUUmoQ/ZlMFuSAX0Xv3qqCx1Dk9tLU
         NIY1tP//eC/6c7dh6IfWuGC2NQRrwhM4MSEr9iYcYaIXbYw24VtvFWto7Uh0MAua4XY3
         A8aiNzteK/9Q2GlvIvuDb72EtvphRKg8GtVxirQHh0n0axpMG/ESMti6tAH80jsSnY05
         EgmhhUHVZimLpg2w4vXcpHIi1Qfuj/Vj/Sr4ZSJzbsdVcig4Aksq1v7ilFvzJqlUaSL9
         MZKCDnIZ9ik6JMzq5aj3xX9HdLHmILLhiToQ+czRo2Tj0Hney6cn+4ob9c2bEC+ZlPqO
         AlOA==
X-Forwarded-Encrypted: i=1; AL+hErHXuvT5u/SJnkp3Wffdon9p3ZCYjtGeTcwjdzfqMQmT7i8pgf+Sq8CDlkWLq4oJAkGU4Ap4PDMwo0ODmTfq@vger.kernel.org
X-Gm-Message-State: APuU4Z9fKoDzWN4qiQOhj3+R6ho/C0OFWRTwUdgY+hLsGf86MptwamW+
	R5coW/Rhxedp0SY2mRax1MMuQ2sYyKG6Bkzb7YNebKLfwZWsCAPw+LpQ
X-Gm-Gg: AZFdTZcAzuC6AunGehWL0U1CR7JdkrB4xN6smsHFnYnoFQg/4tSuoc3yHYuSviFpsxu
	htKfzdBV1+/MsZdasYsdA4JUfonNLCdLk1TqXRBd9OMoOcAf0pxwv3KGyft/wWB32BLwd/Ub38n
	DutSvknyBAtzFqhfYK6KBuOMWzMth0gT46SPuekL9wO3N7Wkxp90YvECe8jNUyyOrSE001qb3bM
	eqzwNfnFORDxF21qK4eIOaok3VhE+BhnXhswdwVjhbRMroh1bQrUes3aLJrWXvSQEfxAq5kK/Q7
	n3HdzLV3VpUH9hCbe9J3R+ZSXBXsCfty6KLD9hUirx4P/abIaxJVDhbXf0F5BrqWWvxUlx4+XXz
	OTn4E3N1+wDj0Jq4Yx0CBG7DKcCa/DiOEcm6KtKSMjhAW0EHyeHpRUqSHDUmgyJ+7fV/7xl7hJ6
	xo4jxDgNc+pB+GGNBg4Kffcav9HgKV8mzn7zm+bhC6mcAQFBVouc001LinV53BDYeXHj/Q/z22o
	3SipSD3Iv334zbolki7CbCfWWgo8USTiUS2XU5iaGYDWWNGlbqo+64xlEvP5Fltu6YHvWhIZjNE
	uGpHbCoyBlAzqSkiLtD31irj
X-Received: by 2002:a05:600c:c09a:b0:4b9:f90b:1c4d with SMTP id 5b1f17b1804b1-4bbe19bb032mr134809455e9.5.1796480701577;
        Sat, 05 Dec 2026 06:25:01 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm10776969f8f.55.2026.12.05.06.24.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:25:01 -0800 (PST)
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
Subject: [PATCH v5 07/12] fs: add missing FS_XFLAG_PROJID xflag
Date: Sat,  5 Dec 2026 15:24:06 +0100
Message-ID: <20261205142411.164484-8-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.1.dirty
In-Reply-To: <20261205142411.164484-1-koray.fra@gmail.com>
References: <20261205142411.164484-1-koray.fra@gmail.com>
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

Add FS_XFLAG_PROJID to the UAPI header and include it in
FSX_FILEATTR_MASK so file_[gs]etattr() with AT_FILEATTR_MASKS can
advertise, set and clear the project ID using masks, while keeping it
out of FS_IOC_FS[GS]ETXATTR and non-AT_FILEATTR_MASKS callers.

Add FSX_FSXATTR_SET_MASK to specify xflags that are settable by
file_setattr with masks on non-masks filesystems. This macro is then
used to validate input xflags in fileattr_set_from_masks().

Signed-off-by: koraynilay <koray.fra@gmail.com>
---
 fs/file_attr.c           | 32 ++++++++++++++++++++++++++------
 include/linux/fileattr.h | 12 +++++++++++-
 include/uapi/linux/fs.h  |  6 ++++--
 3 files changed, 41 insertions(+), 9 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 8b9785447e72..7bfd7651d1d8 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -138,6 +138,8 @@ static void fileattr_to_file_attr(const struct file_kattr *fa,
 	fattr->fa_extsize = fa->fsx_extsize;
 	fattr->fa_nextents = fa->fsx_nextents;
 	fattr->fa_projid = fa->fsx_projid;
+	if (fa->fsx_projid)
+		fattr->fa_xflags |= FS_XFLAG_PROJID;
 	fattr->fa_cowextsize = fa->fsx_cowextsize;
 }
 
@@ -208,6 +210,13 @@ static int file_attr_to_fileattr(const struct file_attr *fattr,
 	else
 		fa->fsx_extsize = 0;
 
+	if (fa->fsx_xflags & FS_XFLAG_PROJID)
+		fa->fsx_projid = fattr->fa_projid;
+	else if ((rw_user_mask & FS_XFLAG_PROJID) && fattr->fa_projid)
+		return -EINVAL;
+	else
+		fa->fsx_projid = 0;
+
 	if (fa->fsx_xflags & FS_XFLAG_COWEXTSIZE)
 		fa->fsx_cowextsize = fattr->fa_cowextsize;
 	else if ((rw_user_mask & FS_XFLAG_COWEXTSIZE) && fattr->fa_cowextsize)
@@ -290,8 +299,11 @@ static int fileattr_set_to_masks(struct file_kattr *fa,
 		if (fa->fsx_extsize != old_ma->fsx_extsize)
 			new_rw_mask |= new_xflags & FSX_EXTSIZE_MASK;
 
-		if (fa->fsx_projid != old_ma->fsx_projid)
-			return -EOPNOTSUPP;
+		if (fa->fsx_projid != old_ma->fsx_projid) {
+			new_rw_mask |= FS_XFLAG_PROJID;
+			if (fa->fsx_projid > 0)
+				new_xflags |= FS_XFLAG_PROJID;
+		}
 
 		if ((new_xflags & FS_XFLAG_COWEXTSIZE) &&
 		    fa->fsx_cowextsize != old_ma->fsx_cowextsize)
@@ -326,14 +338,14 @@ static int fileattr_set_from_masks(struct file_kattr *fa,
 	u32 new_xflags = fa->fsx_xflags;
 	u32 new_flags = 0;
 
-	if (rw_user_mask & ~(FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK))
+	if (rw_user_mask & ~FSX_FSXATTR_SET_MASK)
 		return -EOPNOTSUPP;
 
 	/* Do RMW. */
 	new_xflags |= old_ma->fsx_xflags & ~rw_user_mask;
 
 	/* RMW filesystems only expect writable fsxattr xflags. */
-	new_xflags &= FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK;
+	new_xflags &= FSX_FSXATTR_SET_MASK;
 
 	new_flags = xflags_to_flags(new_xflags);
 	new_flags |= old_ma->flags & ~FS_COMMON_FL;
@@ -357,7 +369,12 @@ static int fileattr_set_from_masks(struct file_kattr *fa,
 		}
 	}
 
-	fa->fsx_projid = old_ma->fsx_projid;
+	if (!(rw_user_mask & FS_XFLAG_PROJID))
+		fa->fsx_projid = old_ma->fsx_projid;
+	else if (!(fa->fsx_xflags & FS_XFLAG_PROJID))
+		fa->fsx_projid = 0;
+	/* Strip PROJID now that we've used it, old format doesn't have it. */
+	new_xflags &= ~FS_XFLAG_PROJID;
 
 	if (!(rw_user_mask & FS_XFLAG_COWEXTSIZE))
 		fa->fsx_cowextsize = old_ma->fsx_cowextsize;
@@ -443,7 +460,8 @@ static int fileattr_set_prepare(struct inode *inode,
 	 * namespace. Enforce that restriction only if we are trying to change
 	 * the quota ID state. Everything else is allowed in user namespaces.
 	 */
-	if (!fa->has_masks && old_ma->fsx_projid != fa->fsx_projid) {
+	if ((rw_user_mask & FS_XFLAG_PROJID) &&
+	    old_ma->fsx_projid != fa->fsx_projid) {
 		/* Caller is not allowed to change the project ID. */
 		if (current_user_ns() != &init_user_ns)
 			return -EINVAL;
@@ -488,6 +506,8 @@ static int fileattr_set_prepare(struct inode *inode,
 		fa->fsx_xflags &= ~FSX_EXTSIZE_MASK;
 	if (fa->fsx_cowextsize == 0)
 		fa->fsx_xflags &= ~FS_XFLAG_COWEXTSIZE;
+	if (fa->fsx_projid == 0)
+		fa->fsx_xflags &= ~FS_XFLAG_PROJID;
 
 	return 0;
 }
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index adb586e21fd5..8dcabbb294fa 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -52,9 +52,19 @@
 	(FSX_COMMON | FSX_RDONLY_MASK | FSX_VALUES_MASK | \
 	 FSX_DIRONLY_MASK | FSX_MISC_MASK)
 
+/*
+ * Writable xflags for filesystems that don't support masks.
+ * The VFS converts masked requests to FS_IOC_FSSETXATTR format, which lacks
+ * FS_XFLAG_PROJID and uses only file_kattr.fsx_projid instead.
+ * Include FS_XFLAG_PROJID here so masked callers can use it to select project
+ * ID changes on unmasked filesystems.
+ */
+#define FSX_FSXATTR_SET_MASK \
+	((FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK) | FS_XFLAG_PROJID)
+
 /* All xflags supported by VER1+ file_[gs]etattr() with AT_FILEATTR_MASKS */
 #define FSX_FILEATTR_MASK \
-	(FSX_FSXATTR_MASK)
+	(FSX_FSXATTR_MASK | FS_XFLAG_PROJID)
 
 /*
  * Merged interface for miscellaneous file attributes.  'flags' originates from
diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
index d402db1a2254..337bb00b0e64 100644
--- a/include/uapi/linux/fs.h
+++ b/include/uapi/linux/fs.h
@@ -236,8 +236,8 @@ struct fsxattr {
  *              suggests a preferred extent size for new allocations. (in/out)
  * @fa_nextents: Number of data extents in the file, read-only. Filled in by
  *               file_getattr(2) and ignored by file_setattr(2). (out)
- * @fa_projid: Project identifier. Used by quota systems quotactl(2) to group
- *             related files. (in/out)
+ * @fa_projid: Project identifier, value of FS_XFLAG_PROJID. Used by quota
+ *             systems quotactl(2) to group related files. (in/out)
  * @fa_cowextsize: Copy-on-Write (CoW) extent size hint in bytes, value of
  *                 FS_XFLAG_COWEXTSIZE. This value suggests a preferred extent
  *                 size for CoW operations. (in/out)
@@ -294,6 +294,8 @@ struct file_attr {
  */
 #define FS_XFLAG_CASEFOLD	0x00040000	/* case-insensitive lookups */
 #define FS_XFLAG_CASENONPRESERVING 0x00080000	/* case not preserved */
+#define FS_XFLAG_PROJID		0x00100000	/* project ID */
+
 #define FS_XFLAG_HASATTR	0x80000000	/* no DIFLAG for this	*/
 
 /* the read-only stuff doesn't really belong here, but any other place is
-- 
2.56.1.dirty

