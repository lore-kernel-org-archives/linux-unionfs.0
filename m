Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687545;
	b=LC4658C96/3ZgWm6dM34oImOkO4PheW/wbbdP8WHnG/a6V37Xp5OdZcB+JB2hBg+yS4w
	 FfGWccLAj1COJDROnERDmPBS/C7aTs/uqlSpIDqFavdTnHUsXOTXf8MB/owwGgL+9PNEy
	 vdk2QtMSum1fUaMnmDTdQdoORLcySG+KHmbD5uEYLh+joM5JaWOwguLOKL9B2Ug1kmSa6
	 XnJwZe034wiC2jQJNjtf8FGCkSR12f6+PNow7SZ/6ePdlN4XX6tw4yMmm0cbRSv2+JukC
	 TxxP7ci8T9LUKg/zHAwES1+iB3tX3nDAgImCAzZuWGPCFjqlhqSBzXVgURTovIcA2Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
	b=Nu0xafFAqUa9NO3pgDn5wKnGa4QsU/8ulhCkoAp9IHvwPSn3qMCUq3gp389s75lnJ5bc
	 3BMhg9kK3AFItpr5m6PNOM2Mkmng4cC1RDS1ob3acOCSODv0EXd99eYg41P7xZMBlMRz7
	 zUyW9JLlSpkODkUC90TdedQgwQu2xvSCjrTYDAjSBTSAVUxRG3Bm03q/BhB43YlkspHfc
	 n27gvtaxqcwwiFLocnw0K67uOgTJY4Rcm/g4jc9VxmfPZxJy53LDarVdIRmgfE1XolLfH
	 bntmKGF32C5fY8NIlPDOMhtt8ZnyixpHEdJgiffPrQOAQu7ir/qo6KMxUV0/5Cppjyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sZ2LuH0c;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 530B8606A697
	for <linux-unionfs@vger.kernel.org>; Mon,  7 Dec 2026 23:52:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 530B8606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sZ2LuH0c
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-49d05d51553so26805905e9.2
        for <linux-unionfs@vger.kernel.org>; Mon, 07 Dec 2026 15:52:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687543; x=1797292343; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=sZ2LuH0cdc3eTX2n2l50+9Pr5nX7rbVDmP5CUkOxpOv/2s3aor4lkWbhSeSPYp7QxL
         EXKy6CGDZSvMf6ZuS681o+yYhe+2T7jqhAUv1IwKO6+OqvKu5e5pHZzGCivmO1OU/LYn
         Um9ogZBePhS/1/Mb79x+pVmmkKqsaWCAH2JJFXIl7tdFv64Y646ZOyXaK0pAspLWsVDC
         gG2R1bveRpVXJrNOq1H/E0euaAbDGK++qRUsJsmIJwt4x1dhP2oz8uI8LOVHykhLaPX0
         cNIhSlOSsW3S+3p+REyg4F7uQnXNnjiEC0e02dwTTBrcTsLmCy5yjcJZ3W+/k855r6KU
         3sog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687543; x=1797292343;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=B2sgxoA9oEQpntg1FKUvBetieqQSeX/aOFf+nH/9WLqSzhvCYV3nlr94XzbGUkUAdk
         DXaYPK7eflwTb2t90Klx0E7yV2VgMwQ9c8GIwaCkPyIOYmy3cxn5VXNwcF4NuO0od3gK
         0lhweod0COSCBmHec7NM3sF6zUax+y0BHKc0XyPwkvMNRfm1rwjIqXYuH+Lhyc9bkAmV
         AIZpFQHMxKrD9TKFiLtor6xOguTARtqNjP36/eOq/ujQBuwV78oc6nf9cBfIu0LYG3LX
         anHH8KvuHN7rYnqWuYDDYfpCCZOUTMcZ0/6fhpZmhfNi4gD6wfr2Etn/B8vNjIQsAWVq
         9p0A==
X-Forwarded-Encrypted: i=1; AL+hErFIVuErS2Xm878UII8Irpa7RMj+6Q4uCZ3OMUtnVG+faoynRmatdk/qeJfigvxVMsuW2O2ThDlPuXtkfA8M@vger.kernel.org
X-Gm-Message-State: APuU4Z8+xaE1V36u+IspEoUyg11Ysxw09ASILqO08jDfNTBzhPKDGcpU
	VEHG1pFrYZvET9LvNYWrO7Br07qHn0hSzZr5WUpLOt4YiBkv6nQ7FD4t
X-Gm-Gg: AZFdTZcReYzvAHzywgkPzxDOVuaI6Rm+LLIH5uUNTe0qRDIydypguMKfL+BpjmVpJJN
	+SAxYZxhAM6X6INxQ67ovWZTZbwneL3h24Mh6BkB5JjzPwrWkOnHHpsVSbL3dAp0+NSW2e9Y3YU
	PA3SsaFNUetjVbbqPr/SxFWiEJNoSdyXc2t2skOzQS6dMjSHLwBBtoA9w8iZgkh7tDP1Ct0rcmB
	MVk7yDbN2gIRMNZdgz6nLdltPcWxzyZ/kUZKLcBD+f9nloqEALenwxXOHe6TzIZnCNKlQUgtYUQ
	qJZvdrIhiiVuLQxI3qOF7Q3SqGzWG/AsnbGPUdvaDV4cBMzOigPlLfg56nR6TidwXaqhTBnf70y
	BTJxXpyQrzc1xeQFN8i4vwd6z4fIOAhLl5s/ss/5eeoQfrEJNVaYJs03KGAMNMclBQQG2WtSkcu
	raV+qkW5i7+tfrPaH3HMUR+LpIQgTioXHcLZDw5UDgFAzS+Ijd6Mhvv8y/5L0HPk2xzpyQnUS26
	i8xQfQz+XL4yLtbtFn9+JsmjU6dBtdTEPpqWvyB7O/8brimoHNz+S5YKdwZ3oiNZlzavkG+7G2V
	947kA+Mmbu/AF3iTlKexEPMc
X-Received: by 2002:a05:600c:3510:b0:4a4:fc8c:cfd9 with SMTP id 5b1f17b1804b1-4bbeb8e0e88mr217844065e9.25.1796687542579;
        Mon, 07 Dec 2026 15:52:22 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm34475722f8f.9.2026.12.07.15.52.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:52:22 -0800 (PST)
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
Subject: [PATCH v6 01/12] fs: use goto out on error in vfs_fileattr_set()
Date: Tue,  8 Dec 2026 00:51:54 +0100
Message-ID: <20261207235205.2180813-2-koray.fra@gmail.com>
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

Switch from using if (!err) { ... } to the cleaner if (err) goto out;
in the main body of vfs_fileattr_set().

Reviewed-by: Andrey Albershteyn <aalbersh@kernel.org>
Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
 fs/file_attr.c | 45 +++++++++++++++++++++++----------------------
 1 file changed, 23 insertions(+), 22 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 3b249a0a6b36..0f2975c9b7bc 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -285,30 +285,31 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 
 	inode_lock(inode);
 	err = vfs_fileattr_get(dentry, &old_ma);
-	if (!err) {
-		/* initialize missing bits from old_ma */
-		if (fa->flags_valid) {
-			fa->fsx_xflags |= old_ma.fsx_xflags & ~FS_XFLAG_COMMON;
-			fa->fsx_extsize = old_ma.fsx_extsize;
-			fa->fsx_nextents = old_ma.fsx_nextents;
-			fa->fsx_projid = old_ma.fsx_projid;
-			fa->fsx_cowextsize = old_ma.fsx_cowextsize;
-		} else {
-			fa->flags |= old_ma.flags & ~FS_COMMON_FL;
-		}
-
-		err = fileattr_set_prepare(inode, &old_ma, fa);
-		if (err)
-			goto out;
-		err = security_inode_file_setattr(dentry, fa);
-		if (err)
-			goto out;
-		err = inode->i_op->fileattr_set(idmap, dentry, fa);
-		if (err)
-			goto out;
-		fsnotify_xattr(dentry);
+	if (err)
+		goto out;
+
+	/* initialize missing bits from old_ma */
+	if (fa->flags_valid) {
+		fa->fsx_xflags |= old_ma.fsx_xflags & ~FS_XFLAG_COMMON;
+		fa->fsx_extsize = old_ma.fsx_extsize;
+		fa->fsx_nextents = old_ma.fsx_nextents;
+		fa->fsx_projid = old_ma.fsx_projid;
+		fa->fsx_cowextsize = old_ma.fsx_cowextsize;
+	} else {
+		fa->flags |= old_ma.flags & ~FS_COMMON_FL;
 	}
 
+	err = fileattr_set_prepare(inode, &old_ma, fa);
+	if (err)
+		goto out;
+	err = security_inode_file_setattr(dentry, fa);
+	if (err)
+		goto out;
+	err = inode->i_op->fileattr_set(idmap, dentry, fa);
+	if (err)
+		goto out;
+	fsnotify_xattr(dentry);
+
 out:
 	inode_unlock(inode);
 	return err;
-- 
2.56.1.dirty

