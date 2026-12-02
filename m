Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248491;
	b=ef5WoBxWqeTQ1nkrt+d543CHNuoC/C1aESEhDPfd3uhnbnh06setI/woIBq3DOSRz6pp
	 RUm0H4oSr6pBggpdYljSkW5fLcIJprDkeI5QwYNEp7mhfclDEgFA1nGnakYdL6M+7AGWf
	 HPMO9nxdY1Ps/uk9CTCFEmR5BkckPZ4q6e1CJ8ZrjpeCmTiJy1gIm/jncANxUcg7HD9yG
	 jJm7WN8xfO6zGa1Nt3STrut78PDZxRH68ZrA794UdgqaMf1rY/F5rp5A0K0symy8FWE8j
	 M5C51W79izPVdSRKciZqFjlLRnvfKXs/gtro2dT+2BYH8pnPaFPH24PYUbF9O438kIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dWuKQPn0h/uBdpYiH/peSDhg4F12Eh8ulCpLExrxc+o=;
	b=OsWuN5Wo+JMyS3fO5FSalCA71tvs/UFxkak6SFJ2z9f7IVfY5xIsDx/JmJ4DuhNMDj0q
	 K277o+CUZKCL+dlRsNDzWrvUsoxYxtn1cHI9dcublUtR1RfCaoUp02gbPJKrvp6T4hVBz
	 ciXtvpKm7+uP+wRvhf7VheMwok52SL8476ZNsaiVPLBl0sl2fBGRcS9r6qc/o+i/omBnR
	 MICBxvLSuG0iremSUZAU3Zn+/3M6jQu+TVqw9HCFrdbMWSt2VjUsTfxsviC1/oaVPi1vo
	 MM4KfBygvouJZKXNX2AD9HRA2wNtjzearIvORtz2Y7L3pzGNhWCDk95vkYbM3x0zPgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DJMcsRaC;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3082A60A260D
	for <linux-unionfs@vger.kernel.org>; Wed,  2 Dec 2026 21:54:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3082A60A260D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DJMcsRaC
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-48e47347279so8380290f8f.1
        for <linux-unionfs@vger.kernel.org>; Wed, 02 Dec 2026 13:54:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796248489; x=1796853289; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dWuKQPn0h/uBdpYiH/peSDhg4F12Eh8ulCpLExrxc+o=;
        b=DJMcsRaC6h08J3rv4Oy93wIc/4P+gNki6EV6J1CFkfF4q+czhBj+vKXViy/IGbLES1
         KwuGz5fW9yef1bC90/5Km4pv5UmXEJp2avG3FpJMwVztuXE88XIkFjXoxGqxJh9KmIp4
         CNXH0fDRDW1JZYUwSh4JOlSnYYAACPbiqyFQgGu0X3cts6VCMFRn7f9UnL1mIARMTJNB
         8xdic+ByMGdHGi6DeN1g3KLW4raktFuQDfLWUTWFN6DWpoDYl42aD+/Gv8QDv+84mY3j
         w0Ymf7QWrH40xkbRXjdFkwRgFbmrdPywnktpu6kU3h5gHlKcfXbHDVLxPSXXRXSlDJ2f
         7Kzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796248489; x=1796853289;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dWuKQPn0h/uBdpYiH/peSDhg4F12Eh8ulCpLExrxc+o=;
        b=g9Tv8xuSRdVcHWy2SiyXnF2VIFSCJIfF3oEyzzM6QhnPhd7J2oVujt0GtRe3yn8y1c
         tBa6200tk1ru11sYKiW2eKstAssCmXUDSvaZ/QAuP0DK+/TkzjKmIK9yK/OH36OO2JkN
         bPNQFI+F83H807Sl7cFwfFosHqV0hs/J+39fMvBgcp9AXceD8nJy2p9Tx7jcMvMHjYvi
         wyNXMMFuq5m47xfnG85UWSomKuDa+76j3tXwrtVhHDm7wL/yeP8GBoLBETdMXFeJQgub
         ricALyFPGjuyygUwaTNGA0mKXYfocVqJzm1H/NGzDqy43iDNntmNSet2ayAGeHA/9BD/
         eGEg==
X-Forwarded-Encrypted: i=1; AL+hErF7hFtVI9wJ0VI5M7LRcekga20YBF8w/Ve9q1vtSu1JwfEwlVWGCCQtjK2IkV0QKfcKTm5Ru+bUWIjnzP5B@vger.kernel.org
X-Gm-Message-State: APuU4Z/Y11YA3p+YY1xSplo7P7P4nV9nMvS+1tJqioI96y4uObGHzW/l
	MFWT3S26vmf1YHPBw8zb9966YlC/zf/LldDTXgw+9dN6o8EEYsm07VLa
X-Gm-Gg: AZFdTZelvWekaIm+WcPJYSxS7EeW3TNWvIZm9AIZvoNpv/kn3O7L3/GB/71JE3ZdT/v
	COM5tBdJcIXbw7rDOpE6F0l7zMx/ml86op/hQx172K0PoxZlYRjkFEM6REn9+iy29lXMTjbZKVJ
	FAlIQ/gMjhVCi9u/Xs4tgJ8d/R3LEijyckK/ZccPN2uhKVzT5hge9gzd2e6ubnrBrepvyvUC2Fl
	gjCFgRtd2Bflb4kMEPWP1w23BOYil+BNjAV8ZtJsH+vFqc7sYRc6mL1aJpyPiLonROMoOIVaWES
	Q/hbefIf5OateHfNffpSlxHkp+eHljubiFJELgHeaupzygfjUthAI5ObLxr8meymtEu78UvehaQ
	FUF4m7OAwa8dx0BT8rTT+GRdRdmQwFtbGV0qof8AfyKuJ091UkwfKWVFvb/9EB9pBrOJs/2irGG
	QNxA0VT6fvTQJD9KA8dbsrtTC2FlKzpzVcbB/gYQfY47/ljAZNu14sZ7L1uWGhD1ZQTz7UYzxHF
	1TCzrIdbu4Wo+fFGGHQsv34GXyMOCpCTmoCxSIXA8Mi4weUdQwGwHBn+pzc8s2l+faxDbFpuzb5
	ey9WwGhnnFRdOoj0zL0mC9Mv
X-Received: by 2002:a05:6000:1865:b0:4b8:75e5:301d with SMTP id ffacd0b85a97d-4b875e5306amr60224358f8f.0.1796248488608;
        Wed, 02 Dec 2026 13:54:48 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm78560708f8f.1.2026.12.02.13.54.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:54:48 -0800 (PST)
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
Subject: [PATCH v4 4/7] fs: advertise COMPR/ENCRYPT xflags in file_getattr()
Date: Wed,  2 Dec 2026 22:54:24 +0100
Message-ID: <20261202215427.798262-5-koray.fra@gmail.com>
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

Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT and update
fileattr_fill_*() helpers so file_getattr() and FS_IOC_FSGETXATTR
advertise them too, in preparation for upgrading fs/ntfs to the masks
API ([1] and newer versions).

Since FS_COMPR_FL is read-write only with FS_IOC_SETFLAGS for some
filesystems, put it in FSX_RDONLY_MASK but not in FSX_COMMON,
following the FS_XFLAG_CASEFOLD example.

Since FS_ENCRYPT_FL is read-only with both FS_IOC_SETFLAGS and
FS_IOC_FSSETXATTR/file_setattr(), put it in both FSX_RDONLY_MASK and
FSX_COMMON, following the FS_XFLAG_VERITY example.

Link: https://lore.kernel.org/20261122000856.536902-1-koray.fra@gmail.com/ [1]
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
 fs/file_attr.c           |  8 ++++++++
 include/linux/fileattr.h | 18 +++++++++++++-----
 include/uapi/linux/fs.h  |  2 ++
 3 files changed, 23 insertions(+), 5 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 3b3e84226f71..5e8979e2bb44 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -39,6 +39,10 @@ void fileattr_fill_xflags(struct file_kattr *fa, u32 xflags)
 		fa->flags |= FS_VERITY_FL;
 	if (fa->fsx_xflags & FS_XFLAG_CASEFOLD)
 		fa->flags |= FS_CASEFOLD_FL;
+	if (fa->fsx_xflags & FS_XFLAG_COMPR)
+		fa->flags |= FS_COMPR_FL;
+	if (fa->fsx_xflags & FS_XFLAG_ENCRYPT)
+		fa->flags |= FS_ENCRYPT_FL;
 }
 EXPORT_SYMBOL(fileattr_fill_xflags);
 
@@ -71,6 +75,10 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 flags)
 		fa->fsx_xflags |= FS_XFLAG_VERITY;
 	if (fa->flags & FS_CASEFOLD_FL)
 		fa->fsx_xflags |= FS_XFLAG_CASEFOLD;
+	if (fa->flags & FS_COMPR_FL)
+		fa->fsx_xflags |= FS_XFLAG_COMPR;
+	if (fa->flags & FS_ENCRYPT_FL)
+		fa->fsx_xflags |= FS_XFLAG_ENCRYPT;
 }
 EXPORT_SYMBOL(fileattr_fill_flags);
 
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index 4db19556981a..898511c04f3f 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -8,21 +8,29 @@
 #define FILE_ATTR_SIZE_VER1 40
 #define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER1
 
-/* Flags shared betwen flags/xflags */
+/*
+ * FS_COMMON_FL/FSX_COMMON are preserved through an RMW cycle via either UAPI
+ * flavor. They must NOT include flags that are read-write via one API flavor
+ * and read-only in another (e.g. CASEFOLD, COMPR).
+ */
 #define FS_COMMON_FL \
 	(FS_SYNC_FL | FS_IMMUTABLE_FL | FS_APPEND_FL | \
 	 FS_NODUMP_FL |	FS_NOATIME_FL | FS_DAX_FL | \
-	 FS_PROJINHERIT_FL | FS_VERITY_FL)
+	 FS_PROJINHERIT_FL | FS_VERITY_FL | FS_ENCRYPT_FL)
 
 #define FSX_COMMON \
 	(FS_XFLAG_SYNC | FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
 	 FS_XFLAG_NODUMP | FS_XFLAG_NOATIME | FS_XFLAG_DAX | \
-	 FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY)
+	 FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY | FS_XFLAG_ENCRYPT)
 
-/* Read-only inode flags */
+/*
+ * Read-only xflags via FS_IOC_FS[GS]ETXATTR and file_[gs]etattr().
+ * The respective flags may still be read-write via FS_IOC_SETFLAGS.
+ */
 #define FSX_RDONLY_MASK \
 	(FS_XFLAG_PREALLOC | FS_XFLAG_HASATTR | FS_XFLAG_VERITY | \
-	 FS_XFLAG_CASEFOLD | FS_XFLAG_CASENONPRESERVING)
+	 FS_XFLAG_CASEFOLD | FS_XFLAG_CASENONPRESERVING | FS_XFLAG_ENCRYPT | \
+	 FS_XFLAG_COMPR)
 
 /* Flags to indicate valid value of fsx_ fields */
 #define FSX_VALUES_MASK \
diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
index 337bb00b0e64..54d970dd30dc 100644
--- a/include/uapi/linux/fs.h
+++ b/include/uapi/linux/fs.h
@@ -295,6 +295,8 @@ struct file_attr {
 #define FS_XFLAG_CASEFOLD	0x00040000	/* case-insensitive lookups */
 #define FS_XFLAG_CASENONPRESERVING 0x00080000	/* case not preserved */
 #define FS_XFLAG_PROJID		0x00100000	/* project ID */
+#define FS_XFLAG_COMPR		0x00200000	/* Compress file */
+#define FS_XFLAG_ENCRYPT	0x00400000	/* Encrypted file */
 
 #define FS_XFLAG_HASATTR	0x80000000	/* no DIFLAG for this	*/
 
-- 
2.56.0

