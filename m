Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751977;
	b=PODYZWU4yzMDg60JCmCxaLqkZkuYJ4s7xOX+mOstTuAMNeeZ7mfXenhCVjcoTRJdLS2t
	 fAnOPX+Qc1NEyZpUw35cebZUhbAf6iwKopDr6roFXuq1HjOquQgvjxVu3ZhDTBSnHG2mo
	 0k0tCIHQZk5GUp9QLiArWlOM+BFXaWr4aS4orkoPkWZjZq2a0QdDGAcEeM8c7iAkdh9/A
	 yU54W+rUIbwY7+2VWHeoERWQIuRGjsS4+IS00QsTgQacjVzYefJo+HnEPBFdn5woxIZgg
	 u9b4oMIDdFMyo9sVe7L5NLgB+lBkvuQ6ea6FmxWLBqbLW0P8ZRAlomhFegY/s6rtOxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
	b=jn20q0QBwwPIVl8DL+52eRNVPJ4yygHbRspCMc2Oc176NmUIvSW1dhVJEoqYlxyFLn3+
	 KG+WjOAc2ikLGJpuQltmTOGspnzTVw8xxEtZ0zZcrqskMYXR7F/f1ecmYAG4/C0J9pSpT
	 ZhXyHl65hlLz2yI/FWdetopqwiSYGScV51urmgezUyqkzTD620xewVp23YDmx3JTffXRK
	 EngdMzsNzN1a+UEVX7/DInIH7U1lVoYbK3KgzjdiwibIb0TyQEUr3g3NvNk6ElSGvtBWp
	 7RsUoBzqWNSxNW9uB3bNO1TFZtidzI64ZptRZTXS1b9dU5AEWVdWsYq9047Yr+WSNHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K8haDZj9;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA79C606A6B3
	for <linux-unionfs@vger.kernel.org>; Tue,  8 Dec 2026 17:46:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA79C606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K8haDZj9
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so72950f8f.3
        for <linux-unionfs@vger.kernel.org>; Tue, 08 Dec 2026 09:46:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751975; x=1797356775; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
        b=K8haDZj9PJVEwm/0YYNzGCqjfW9ChAznuDICbmx4lymZWCqQ7j1jAM/K8dCw6eWvuT
         vnmZIAOdBxCjv6s0ELcgTGZvk85r7iFD51SyrCYdDpUua9wxyfRCgUeDkrW9yLaFIVFA
         JQm5B8LwkLpwmSvfGdb2U5E6+L4IVLo4pFDj/STdt2aQxQebL+unmgUO6sP0cCEirGUU
         K3SoonkDhDHw8ImDKnJjDWEtxdqjTBb1tvSIyNTq39OcAciaMrW7qVQUa0SZVHv5NWi4
         0/0f3eNd6mwPu5/cbW3P1NCoiEUTyPwdsP7sz+M7OR0bCihrdA6oXW42KxT5SolNb5ue
         u4Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751975; x=1797356775;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
        b=Eo5sr0VC8gs+xlQH/9ciQI/4uL7UpZj0ml1MmuOFZ4hDiNAs0A3tufawI090HvZcGJ
         3whOL0DykhhLyXrvyDCDacOeGMbQXo5Nxf0pYrArgRCuE6PBrnF9dHg2mrQtlblyErZ3
         uLLB/e7tQu8jrBx3SlrMdDzT4vbkYDxJNk+SruMCnEXfzIo6Uh8sd8lhd//hZjomKjGY
         PV89BLqejpnf/d1exGnoDTKNNKBgucz4T0ogwy7LwTU+S+a9URxlJ8M6SCLnVUmWcO6L
         /UMwWV7FQ2eaWejVJweKEXWrELrU12eCE+80ekUHyA8l0Fmg8/c7xxsqq6pNJTsaNWcz
         iesw==
X-Forwarded-Encrypted: i=1; AL+hErEuKAcBBUEFu4O1TkS7rq7tQLYnw3vkQeh3lmBPkICoZ3IbEO8EviQPjGvp1U/fMQegRvTORM3De3epi3ZY@vger.kernel.org
X-Gm-Message-State: AB4q+uEcJGp8kgtjaXNl80W2Zhk0L/5RWCt27P76EqDmNiBSdRjzJ48U
	g6XqrKCxXvF7Gn+qB2SryRsEB9K/dAD8aCS13+bd3+AkfF4f/ATbhsn1
X-Gm-Gg: AZFdTZfEPYBIyr6dXTSyDjUclfo005T5HVeG1wrNtnKpEJ9rbcO7Y/9vjVuTurdLdWm
	J8Kb2xICjjMbFodRpTQlkpO/omkk75IJlx0snMhuXD2xVoiZBNchxBSs3Zed5jFhPsW2jvWxsgY
	OGz9FkCywJ3thqo9pGkpDJ07k5exyFCyDkHgi/ApcLYHJX86bnGzNj1vYqBsYZgEoIMM2QSPe2v
	dptX9/Ad601nPIdTNgs7DIa2r48tABSIDB1X+w/IFz+jENHUk+iNtWIFn7MxEB8UaarGq5qEJP/
	0P4A0cDfI67HpkuUAG7hcgUpZArCNDVr7UDLWGgkliTM97qp70cXh4gZHb4zGkPO19N60Ah+NDt
	FfWGZKS+8spb6SQayjeyv9eL8TmpvJJx47wA1sZZ77lyLtksKPAZndD7+Ncq+//i8IsuBknMX+l
	nGkRvjAoYMFRpA/rHT9CE1sXa1v4p+flBu6tyVR+9UrXA/wVilMElgrPn8B9UMDssNHGr+ASflv
	z7CCwOL4hx4DWs2xr8KJ4rUaPyAeufM5g6TQTAdbTWbSbdy9Vnt1yKkoa3aGUicIt2I/T/5s0QQ
	rdlilvXWA6ahkSRteN88PKKv
X-Received: by 2002:a5d:5f41:0:b0:4a7:1fca:e52d with SMTP id ffacd0b85a97d-4e04879836fmr128017f8f.9.1796751975059;
        Tue, 08 Dec 2026 09:46:15 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c54sm462977f8f.46.2026.12.08.09.46.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:46:14 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Paulo Alcantara <pc@manguebit.org>,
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
	linux-cifs@vger.kernel.org,
	koraynilay <koray.fra@gmail.com>
Subject: [PATCH v7 04/12] fs: factor out fileattr_set_preserve()
Date: Tue,  8 Dec 2026 18:45:49 +0100
Message-ID: <20261208174557.468649-5-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.1.dirty
In-Reply-To: <20261208174557.468649-1-koray.fra@gmail.com>
References: <20261208174557.468649-1-koray.fra@gmail.com>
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

Move old flags preservation from vfs_fileattr_set() to a dedicated
helper in preparation for the addition of masks to the fileattr API.

Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v6 changes:
- move size macros move to the UAPI masks patch and update subject;
- add explanatory comment above fileattr_set_preserve().

 fs/file_attr.c | 31 ++++++++++++++++++++++---------
 1 file changed, 22 insertions(+), 9 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index a9a9b1c0f1de..f814aed6668b 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -175,6 +175,27 @@ static int copy_fsxattr_from_user(struct file_kattr *fa,
 	return 0;
 }
 
+/*
+ * Preserve flag bits/xflags values already present on the inode that can't be
+ * set by each ioctl, thus they wouldn't be preserved during each ioctl's RMW
+ * cycle.
+ */
+static void fileattr_set_preserve(struct file_kattr *fa,
+				  const struct file_kattr *old_ma)
+{
+	if (fa->flags_valid) {
+		/* FS_IOC_SETFLAGS */
+		fa->fsx_xflags |= old_ma->fsx_xflags & ~FSX_COMMON;
+		fa->fsx_extsize = old_ma->fsx_extsize;
+		fa->fsx_nextents = old_ma->fsx_nextents;
+		fa->fsx_projid = old_ma->fsx_projid;
+		fa->fsx_cowextsize = old_ma->fsx_cowextsize;
+	} else {
+		/* FS_IOC_FSSETXATTR or file_setattr */
+		fa->flags |= old_ma->flags & ~FS_COMMON_FL;
+	}
+}
+
 /*
  * Generic function to check FS_IOC_FSSETXATTR/FS_IOC_SETFLAGS values and reject
  * any invalid configurations.
@@ -290,15 +311,7 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 		goto out;
 
 	/* initialize missing bits from old_ma */
-	if (fa->flags_valid) {
-		fa->fsx_xflags |= old_ma.fsx_xflags & ~FSX_COMMON;
-		fa->fsx_extsize = old_ma.fsx_extsize;
-		fa->fsx_nextents = old_ma.fsx_nextents;
-		fa->fsx_projid = old_ma.fsx_projid;
-		fa->fsx_cowextsize = old_ma.fsx_cowextsize;
-	} else {
-		fa->flags |= old_ma.flags & ~FS_COMMON_FL;
-	}
+	fileattr_set_preserve(fa, &old_ma);
 
 	err = fileattr_set_prepare(inode, &old_ma, fa);
 	if (err)
-- 
2.56.1.dirty

