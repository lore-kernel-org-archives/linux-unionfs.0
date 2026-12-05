Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796480693;
	b=p6kriWjLethyznddIKs7XCiHkaHo5/Xw2X/CLSB//s2zPQ13GrjpKVuN4qjPdCajlXnC
	 Zhvtxv5hXVwLSByvRYjcNmIDU8dpNwpm4kGBdoRHwuSWLa+7OUVl+S2H/Ad0GR7HgUzRR
	 wI/wR0bSATa0iE2XvzDWqf6eDZUh6QjCvXf4foa3Yq+A+BctNSxEUwZR3K45t4pq+aRXb
	 G/3vMasN+UwgYA5juQYajs+vW8WGfL3z/WLBOAJQjVU4SIQ1W7JIRA5hd1ezvoNc2sLUS
	 R1neMWdK6Tkwp/Qe4TO/hFvdV49vR7qnLFE98cBHz+9//bZiuIkig5xrJ7SqQP58How==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796480693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
	b=lIp48fOUQDb2jF+21xpbJZ+8BU4/IokviTYfcAPy3eECRNwf/ZthZz6RCY52mJderbMw
	 +9nNnRPpy/HWsz4c1Gie2/4da7oF8kyN8yVtfy3a6KAp/w6CE1K+N6VuGwi3CwffJXmKs
	 mnkv8FNtPT38HG/+oEJDk+xK8p2MJf2Z/GLOiYePJ5cby9+HsidUA5zcUWcaMejid+4hQ
	 GBg5J6y5eXSA5KT/BEMNJ6f2c0aTflvpCeK6r50ywU2aTslCzeV/DJnkV0pexhqwQ2VAg
	 gBuNAUJdCc4S8PgS7/W7jH2q15yMgRzQaTLuXbPn5e4F9Ri5si8lwFg2BpuSz+0CE7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="y//Px3HH";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC7A0606A695
	for <linux-unionfs@vger.kernel.org>; Sat,  5 Dec 2026 14:24:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC7A0606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y//Px3HH
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a358881793so1005442f8f.0
        for <linux-unionfs@vger.kernel.org>; Sat, 05 Dec 2026 06:24:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796480691; x=1797085491; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=y//Px3HHdFWz3y7tZIO4/Oj/6ovrqwoOz+qO6XargpWcsRaai5WWsnU2aRohONFUB9
         4Y/5sWR3ztaYxxNl8gT/kHdqobWjWD17hdq6aIvQeTF3aEcVJhhaiPGAlkNUaNjCTrt1
         rLmkE+UHwzMSHQkav/SILivZAyMXtReUPBC+G2wvNhloud/dGiAjmtlSNA7z+zNhvPGI
         JKu+TEiDuo244Iz+ltwHD7XsESeX0O4H027JdoGCcNZlQ5s/5vnXA+7P4jePg5fcvt4Q
         vw2Q3AWbCgDF9phliB+9ked38smzPlk68DT1e3s+D3e6ACEgp11AXcNDEekgz6iO8UYM
         /l8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796480691; x=1797085491;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=qYyKnvO35liZbh2Q5gkI9J0DsBV5DRtcBLoqZduH8WdcmAwOM/hzp752z6dwSnu5B+
         dWA1PLrNmMRv+n9t2ieJy2psaGP+gXa22KaGslA9oVsjT2fbehstF6v+VTZgYRxgC7E0
         foiN0hiSqDCCWGFxtWhcQXDGYMPYzRnAyNFgwO54tMDN4ZEiPkevTZUmSR9K7MK4ZyxM
         0/uD8OHdNpK/5eyB0i6uPJITDVa9ZcdEO0S42pXxgbbvigtHl9lcgIPnjx6ePxeYXStb
         Ie04jJb/dvQ2PJoKV9bpLT00wCCprbyuSZSJ19u2rngJbmqPVm1a/tnNZnsWNzoE1Mc2
         35YA==
X-Forwarded-Encrypted: i=1; AL+hErFgZefzHZNOPLy5z6AzJ73/6boFJqZn6Fq7IVF42Db107qy5l30T96muI65psHBYmCBeAwaz0tp6oBrm32f@vger.kernel.org
X-Gm-Message-State: AB4q+uHW3HDjpGl3o2IfXtLBwY3UQFcyFyNFLdVh6Iea46S2KPiHkT+Y
	uGAYFUfO9lfOVZCgtALYVeK72a6Q86p4lZ3ckvBab1Vlg2iUZEpqSWwe
X-Gm-Gg: AZFdTZeubQTagUcwtyMs8d/n0YRPR1EycO832oi6J6Uj3leTkzYsVynVmI3nYqtccrn
	FqIVPVypmw547ONNgzUT/pum90HQEHjVsdJNKmNMo7G4gh0pyGMf9vXflM0ZxHf9dt9NAzsfmGe
	SKu1N44N8HLgWduSPMPHntltbB3Ff7NjF1H7T6jOrerSXxpQ6YoGx1ONhiGSYJEvN1QVvAKXcCi
	//oc6U1NlMEEvI5qX1TUAOvbOVm8hMgR44kigg0/yFmwxuc/5wNhgCfuAapqoNS3BESUHoxsOUI
	eS/F4r2MGdXebNPRZnIkx1KB168xkoa+djumdgYRMwgg0rSE3utfePt5xsIaDw7BLC2dP9vmaOC
	qmrqVhzePE/Tff+AaISyWKDPdCTNBhbppp+dKJxhmDSupWfwhdH6YgM8dixhir5W9su7Vt1MV17
	Mz61BInOiEMmyfpaP3ZSmtG/WrUq3GCLlCTmEMIfK+KxqpKjYmnRnDaA2wbRTtndE0pHBO7JUUJ
	T0Xmk8+22JatC97mfj1Zca4+ZTjUcVS/iLz+pRyLdx+nl/JGAqN/avEBsdc8unIhekFSnIdjvxO
	TCqP6mtqDcJ8zmb+IleNVF7b
X-Received: by 2002:a5d:63cd:0:b0:48e:7b12:ac9f with SMTP id ffacd0b85a97d-4d1eb7d825dmr7656366f8f.40.1796480691154;
        Sat, 05 Dec 2026 06:24:51 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm10776969f8f.55.2026.12.05.06.24.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:24:50 -0800 (PST)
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
Subject: [PATCH v5 01/12] fs: use goto out on error in vfs_fileattr_set()
Date: Sat,  5 Dec 2026 15:24:00 +0100
Message-ID: <20261205142411.164484-2-koray.fra@gmail.com>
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

