Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687554;
	b=L+qzzawLrVY3gt+jM2hoGUWRmS72gVviJL4PXb8PCs6Rlm1YnivfVbVgitaYA0u+GGYn
	 6gQWHir4VKRwuvgeuFplZP8Dw1NoZz8Vcy/BmqvabRWJaqIqLYAcgsmOJW6Mf7MlPm6t0
	 pA6+lTXEOJYRhux6EyIzR9lHqY6ym5KWT7RrLkBh5eejTuAM1gK3W0dgLvmMO/3I71jeJ
	 1wTWXd9BsSerZMyuQZjid2C/jTH+G/Sxt6qgAc7c4N/ELdjv8Uk+Qxk3o99JSlmv1EXRm
	 1MQdN4W0/o3sa16tFTz/6pVTUdlsY0SAJj/3WX2x0MjaA7dJT9bYt+a80MA8EdSWmpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+xrrHXF67jXl/35X4dFaGFLBspODVbTYoYTwEotPo2E=;
	b=nVAznhefWOF++7jaCHigfy09r1dtMazuwtIMZ2aZJY2Ds/jBdlUjML38+PrQESa5TqwE
	 Ku2wdOt3WKnGei5srGufv1yacyJZQo7sdQVuowrni0NYYjofPBvOs2QWtIRkCTWBXgC/U
	 wtu2wGgTzD8kO4QIxeQLEZp+ywOOsNvDRNb8TECGv7ipXwd6QzF68eS6ep3Z0w1fGWxfw
	 h+oFHmPTM4qkNPbqIsSOp+IwZjxGNOc8xMQ+XCxWslCENds/S9pN4gQ6i6bBpAHh0eDTl
	 /szGg45WYJ/T8jGYrWdAmJtxD6EGf2xXpe1emYm0BAFpF59QEG2tEzQP7jN8/M0M2Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oyumh8Y0;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81A2E60A5BD5
	for <linux-unionfs@vger.kernel.org>; Mon,  7 Dec 2026 23:52:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81A2E60A5BD5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oyumh8Y0
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso1774210f8f.1
        for <linux-unionfs@vger.kernel.org>; Mon, 07 Dec 2026 15:52:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687553; x=1797292353; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+xrrHXF67jXl/35X4dFaGFLBspODVbTYoYTwEotPo2E=;
        b=oyumh8Y0pIlyA6DgPEEbLbeBVKyP8+j5CY6f9zrfJORRMy+BypmTSEa8NSRQOB069F
         ccUcmuja4Z7dW0pwblzhz8l8gfMYJF0HHGcFBavoEKevK7gejg8sMxZ7MWa0ig2DHBYQ
         +CzdwkDzWzL8FmHAJEKZxxlJYWHLtfVgsYMdUa5My138umnTx57vPi+6myW9/f2xsBr+
         /kCBIY0lbJZnzLEPFT4/e7FxYM6msWss/I4/NEcyHDKadZuxvc8vcTku3i0zDfjLrlvk
         6ZvYeoGCxw3xuM1sa2tyRmesVRMo2ynf7DfxP27Q2Csr7ksHQZzVtjgrFXCO1/RXwZbe
         6t2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687553; x=1797292353;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+xrrHXF67jXl/35X4dFaGFLBspODVbTYoYTwEotPo2E=;
        b=qJQgMVpdpMF9pBuB/7Y0nxOmj3OyoySf5Flqd+Wi052+wTvCZMBEs7iSIzJfsHcQcg
         ZVROC0XddNaQZTuhx20j2WiZc5p7lIN0AC5NZuZUKnkDU2VgMK9x+kZQEbROTokEOoMu
         HMIIifHBBbd+mwESxWb6LVlOLE5f7NrjAkiwjiOHfdXEUJFvvdu1tvUGp3Ldeb609trn
         PzOGNmlhuutO1+nuz+cGWg+66a/LRDy0prfvYIy+0/WuNAdbg6soyemV8SXaGXU6eas7
         NTEVjOFZePmO0bQFAj4e8oJUzEkRodQ6BVfVfz73cZgPFp3dGb6lV9ey/4PS5xcJywaT
         xLaw==
X-Forwarded-Encrypted: i=1; AL+hErFtVT2tZbwhOZRvB93fkFBeY6ZKwnlxbA30kSJxNYQh0LEyVdoIuhdhCp9cZEcgKRoI7BDnaRHnlg5x5DoO@vger.kernel.org
X-Gm-Message-State: AB4q+uEOK81Xi8dYZ99q9SQ/ehzHMch5xLv7RcsiB/GiJ/n0aBXrsrTc
	oq8G5KeVcQ9aftpTsSK7KNTlcaSuKsZZ6Qjpe7IpObGEVq6h7kH5oq1z
X-Gm-Gg: AZFdTZeR/e/KClN3lwamHwoppymM7tzTzNQSOk+GNgCJjRG2eyygzei70Q7ARS7/Tb0
	OqZqoYaHsa3ebVwmUPREVaCUUy2mBXkBzUkL3ZlrY5hFinV74SaesLTsAm+4oozSECRsNaCCAck
	xk3QuoIf1nqjytvuXGMB0gFVAqmFLnVQJBnParj/cjBneKc2oeB6SHyp0huNrXQKybrfxVhtWNy
	mBHXXDoWZ9fI+aAq3TcpjaYsAHgcBuIm48Lc871IQEojdbkoXP2j8Kd+vZny4ZgeCCJx6q3HXF5
	woTCiYq+dgAJGoV2Xc7XDtApJEEVXFjTxAuDB/ckDyeycV7C8oLcoJURcns07Oset7dSmyz4uqy
	7T9M9nW0q4CkhWEAV36hu4E8Uk/74WrtVGi0As0iNt1hZ/PcU37Nh1qjioSp0SoJfZoLNNv898P
	+Mi9cSIh98LTNYnUgomwYtfpoiuX+GnZwCSyZLSr9/xwqkqaJjI9WxRDjhEwtJvyr6R1YkindM1
	OatuK3R64bNgGKgkkqL6jhhFKWN52ugTJTeTtGo6Doh2Drkl5fUOycSQPJ/Eep8Fp+Mns9HrdJg
	TAsbvEJW/dfQ/3kU9PrYEY+l
X-Received: by 2002:a05:6000:2b89:b0:4a7:593a:f421 with SMTP id ffacd0b85a97d-4d1ec0764d1mr16314821f8f.47.1796687552913;
        Mon, 07 Dec 2026 15:52:32 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm34475722f8f.9.2026.12.07.15.52.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:52:32 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>
Cc: Eric Biggers <ebiggers@kernel.org>,
	"Theodore Y . Ts'o" <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Alexander Aring <alex.aring@gmail.com>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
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
Subject: [PATCH v6 07/12] fs: add missing FS_XFLAG_PROJID xflag
Date: Tue,  8 Dec 2026 00:52:00 +0100
Message-ID: <20261207235205.2180813-8-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.1.dirty
In-Reply-To: <20261207235205.2180813-1-koray.fra@gmail.com>
References: <20261207235205.2180813-1-koray.fra@gmail.com>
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
FSX_FILEATTR_MASK and FSX_FSXATTR_SET_MASK so file_[gs]etattr() with
AT_FILEATTR_MASKS can advertise, set and clear the project ID using
masks, while keeping it out of FS_IOC_FS[GS]ETXATTR and
non-AT_FILEATTR_MASKS callers.

Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v6 changes:
- move FSX_FSXATTR_SET_MASK initial definition to the VFS masks patch;
- change `fa->fsx_projid > 0` to `fa->fsx_projid`.

 fs/file_attr.c           | 28 ++++++++++++++++++++++++----
 include/linux/fileattr.h | 12 +++++++++---
 include/uapi/linux/fs.h  |  6 ++++--
 3 files changed, 37 insertions(+), 9 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 54e8eed4a10a..0294ce4c5bab 100644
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
 
@@ -207,6 +209,13 @@ static int file_attr_to_fileattr(const struct file_attr *fattr,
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
@@ -294,8 +303,11 @@ static int fileattr_set_to_masks(struct file_kattr *fa,
 		if (fa->fsx_extsize != old_ma->fsx_extsize)
 			new_rw_mask |= new_xflags & FSX_EXTSIZE_MASK;
 
-		if (fa->fsx_projid != old_ma->fsx_projid)
-			return -EOPNOTSUPP;
+		if (fa->fsx_projid != old_ma->fsx_projid) {
+			new_rw_mask |= FS_XFLAG_PROJID;
+			if (fa->fsx_projid)
+				new_xflags |= FS_XFLAG_PROJID;
+		}
 
 		if ((new_xflags & FS_XFLAG_COWEXTSIZE) &&
 		    fa->fsx_cowextsize != old_ma->fsx_cowextsize)
@@ -361,7 +373,12 @@ static int fileattr_set_from_masks(struct file_kattr *fa,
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
@@ -445,7 +462,8 @@ static int fileattr_set_prepare(struct inode *inode,
 	 * namespace. Enforce that restriction only if we are trying to change
 	 * the quota ID state. Everything else is allowed in user namespaces.
 	 */
-	if (!fa->has_masks && old_ma->fsx_projid != fa->fsx_projid) {
+	if ((rw_user_mask & FS_XFLAG_PROJID) &&
+	    old_ma->fsx_projid != fa->fsx_projid) {
 		/* Caller is not allowed to change the project ID. */
 		if (current_user_ns() != &init_user_ns)
 			return -EINVAL;
@@ -490,6 +508,8 @@ static int fileattr_set_prepare(struct inode *inode,
 		fa->fsx_xflags &= ~FSX_EXTSIZE_MASK;
 	if (fa->fsx_cowextsize == 0)
 		fa->fsx_xflags &= ~FS_XFLAG_COWEXTSIZE;
+	if (fa->fsx_projid == 0)
+		fa->fsx_xflags &= ~FS_XFLAG_PROJID;
 
 	return 0;
 }
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index 164d8273d5a5..8dcabbb294fa 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -52,13 +52,19 @@
 	(FSX_COMMON | FSX_RDONLY_MASK | FSX_VALUES_MASK | \
 	 FSX_DIRONLY_MASK | FSX_MISC_MASK)
 
-/* Writable xflags for filesystems that don't support masks. */
+/*
+ * Writable xflags for filesystems that don't support masks.
+ * The VFS converts masked requests to FS_IOC_FSSETXATTR format, which lacks
+ * FS_XFLAG_PROJID and uses only file_kattr.fsx_projid instead.
+ * Include FS_XFLAG_PROJID here so masked callers can use it to select project
+ * ID changes on unmasked filesystems.
+ */
 #define FSX_FSXATTR_SET_MASK \
-	(FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK)
+	((FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK) | FS_XFLAG_PROJID)
 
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

