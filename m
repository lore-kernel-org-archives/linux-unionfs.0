Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248484;
	b=C0X2OYVzEvcITb1dX76mmy8Q70X1bdwYm+32HzWXKjF2SlEIp+uQxRKUWsOAqKNYVkpY
	 FUOd71Ylp0Oxq/gBKpF7kPsFBjWIuu8JrFpA4rl/SvVZK+26dwLKXQSeqp3rHQGpt4pkz
	 wVfGauHstaYSDvWbdqCBAriH18C++6wJ4n5tWnGaVt5+Ehccq0TdMKdUEuNWeDxNWjH4v
	 OHMMAz/iz5YBYfzM0NVKt9IEgltxCLUhqDnaFPl5P44c2OMYvuwM2mL32HgY9t5N7KuLb
	 ZXWcZfJ4PFylgr+SvBX3PAI8yGC32ysmsktUbfqI4DrCrv5W/lbDD8PlpxMdEeNw0Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lTjGM8oX8Yax9DAxdQE2clWkcZSx/WgrtTlGxS/ILgI=;
	b=oaocXTHAluGQefGsSUDpkXyHA8gpa+iLF8ch7Ufg9+2e50QJJUo5roq0V5uQnUd8QWdy
	 vpJTzDlGmi4CYh51+OfsUoC9BGGB9a6rfb1ZGfKRa4pRuePFVvRORzi1GLB9U8MVbk6cJ
	 X2cRT85TmMID+UOveyt8K4yvWrs6X+oX4d8pZu4sofEfwNzcsUfc26nLCEsl8hxdFuxlm
	 w4S6zH+vN/qfqxBaBeE7oX2xr8rXYPrcDFW3SwST8lzVFS9qdY8igVI4WvlA4+AhNZQKi
	 6e5mO3RUaJy3oTl486OBe/R8el17cNmgECyhjgpTiCw55EWPXry5GxcP84RCpuN0mEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HkPelISg;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64D38606A330
	for <linux-unionfs@vger.kernel.org>; Wed,  2 Dec 2026 21:54:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64D38606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HkPelISg
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a32576da88so7894431f8f.3
        for <linux-unionfs@vger.kernel.org>; Wed, 02 Dec 2026 13:54:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796248483; x=1796853283; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lTjGM8oX8Yax9DAxdQE2clWkcZSx/WgrtTlGxS/ILgI=;
        b=HkPelISgKBAp0VItIYb3vpViniUpCMPmKtFUkw8eeES8S+vGqLjiVGUjArQbwDtfQK
         HIQTm8MC5G0E2m+aBCkKmo3KGhx0lNwxeBPOZE6rWQx0TFtY2c1kjIsNOA84S0jHd7rJ
         CcoQYFKRmXo3R8Bfz58HuPW1NxHFuuRVHPe7o6LFe1PpJs56ZKdr1XVKF3yeDMI2hJkL
         cvxhXqRYkQbATF74oInkgVB5eIMNI3Sy+ul0lz/9poe+aNKawcnWM/TZqPT1AvkgVKtA
         1Lua68TPNc0+4UvmNZArwOtlQC457zztQx/PBQUWNU1iI1L/5HRya3DDhUSBhGXDHtH6
         HHAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796248483; x=1796853283;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lTjGM8oX8Yax9DAxdQE2clWkcZSx/WgrtTlGxS/ILgI=;
        b=YKbgEY1G0DhW7QApiCJFO+mam5ATiVbwozTNTmUvNsDCSylxKVB83pVHXVbe5gFOD1
         /26wahB91NTMaI63h/CqVMlO0ZEAtGJ/H5X//Sx1/0hLWdcJVgVfrbd+DEfw0/vWVbLq
         iOHqQ3JsMInDUM0m0oexHLX6cWIODzbYZY2qyGEqBy9q9MIcc81/Tvf4cI3NNI8fTFM/
         NWfDUuTge2Yp5OD7YURNW0hdxMyJNmjj8rInZ9aGUlZNOdO6RLfZjoxYA7OLj2ToL9rW
         M7IVGlKKFYdUOtPl+NI0nzjmtH1uG3gF7KAZqLBcaEOdQBKVIx7CgE49nrI9YUUZ+8pz
         i+2Q==
X-Forwarded-Encrypted: i=1; AL+hErF6GjBfMsVzl/j25EVPgC8NhFU9o7Fm4k+p/o0cyoocpF6939i6jF/RL/hX/3oyj40qoOHgHiktu3dUQ4Hu@vger.kernel.org
X-Gm-Message-State: APuU4Z/bVrsw8CaWkKas1/1Lzh+MqIwXeBMvLOucx5tpcch9+mABHVDl
	LQrlW4YDIRJ4CJ9946GjKay4/xd/M4HV5q9i2uHj1jM2n51G8T1luTWa
X-Gm-Gg: AZFdTZdmVvR+nE655F/bEYopQ6V4MwBNtVABNTQiHPOF/P92NOh906K+cohp6LJops1
	Da+GuSzXpwu+gh4Qv/cwDhI4w1CrNWl2or002gGiWKFUGPAWOaTmt+wY/6wGI1Pgyy6c7CiRjIH
	bj1OjW0mqOqdr89Q12pQlI82vF02tDj9ywagvEXU1PXBPVHsDkrAX0uA1cGsOJ96XHBb915bAqZ
	U/fHdTO02tqdw3s+XgDtmCLVvKD/JS03by3pgN2gKJW8555v8ouN/9o0cMpnzC8E4Q8/wZWOmJW
	8phIj8j9Y3hDOw6eegc8Mu5AgF6bti8zUSzsEaUJQ/Rl1iqoSeYbUmbyUkSk24Jg/Lz0x/2cXcP
	6XCfcGjid9xcMMILGbVB3l/ihGYAbjVBeVhAhDUXkOkYNYhHLuzC10vXzsMCDNc1ZvaSiO8dnnM
	/mfhYm4jAY6hL5yHHCwNvCVVe7t05newtXpQWjABWX1jFPTmnWq+NV5LzutPJtEHSdB65xQUoEC
	AX4CO/K4kQ9oUGW4ERQVQXvkUAa4lDKiIP/j+dxcemTHp0y1gZ+yUEnqGBL/wWRgk2IXURBTUGU
	m59Kswvoa49AexUGb6lmirli
X-Received: by 2002:a05:6000:2f85:b0:4a7:557:fcc with SMTP id ffacd0b85a97d-4abb8ac1227mr71116094f8f.53.1796248482749;
        Wed, 02 Dec 2026 13:54:42 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm78560708f8f.1.2026.12.02.13.54.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:54:42 -0800 (PST)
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
Subject: [PATCH v4 1/7] fs: use goto out on error in vfs_fileattr_set()
Date: Wed,  2 Dec 2026 22:54:21 +0100
Message-ID: <20261202215427.798262-2-koray.fra@gmail.com>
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
2.56.0

