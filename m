Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687554;
	b=dbW6upocCO/iYV35DWBZRV5GfuBYcpEwSz5fMPrDgO46kjEPPHEbcYPGYael/5j6LoFT
	 77BHi62P0R4plGJfUOm1uUdHdeRWV1m2NvcddKzsooRo1IT7iLrVJ+VIVa4h8z0ip2Mxz
	 k7rhnHUMurcjr+CjJ1wN8NZVAPaVYGruRF5TwYHRk7bsc0dr3f89S7qxbD8oaaiFU316k
	 RrJOK4nW2+wE7o3/4sLO2iZSvTcRgVNswa0dAriuzIDlVg+yqxxnPESl0K6sGunAmLGOt
	 V1sHQiVgBzzIienQnffhYYcsrr42C1oaKDNuPDlSac4f0KDzxm3SG2+dfVxxF+EXbcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
	b=r+LvkQDNm2i5ebSa89ZyfUgABHVDUrXEB66pncLPOG/x4Z+8qqIvHdA6KerBAWwia+iH
	 Svs7hL7TqX7ce4jhXg2oEQuKOJ+EVL1RqEx2HxtQDIZBh5G1JwhiMVaMX/uMOJyPVkF8y
	 BamRenFRTeAdRAUZGUauDEfijuRAzVRzs4XY0K0QwyIxPq5c8vAqGYmTJWwmOfyKmCmfP
	 D1aaMvLH4Zij0UNQrWusK9ogcZUTjnpy26AQBB5w6GubFbEZxf3g9s/x4m+xS9OWj49ni
	 VX19fAL1xGGlBCK+vZSjgU/73wFpYjND73foci95O24eEu0vOIfiuL0BZ38ZVBJ4fgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ua2sIWeq;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BADCB60A5BD5
	for <linux-unionfs@vger.kernel.org>; Mon,  7 Dec 2026 23:52:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BADCB60A5BD5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ua2sIWeq
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-49412eb1474so2194678f8f.3
        for <linux-unionfs@vger.kernel.org>; Mon, 07 Dec 2026 15:52:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687552; x=1797292352; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
        b=Ua2sIWeqDb3rDvEmkHqWMtL1DtxZ21HFXwX0I4WALiDZG9wbRq1pyZbznOf4bM8Ye9
         oQK2nKF4ZMqgw7jsAk0sbhE8ElbYwJvahaj1kIgMnCtCNQrLbmnuG3dBnbHxeJ08qtRF
         juGiQKUjc1SCaYXH/hht/67SqxxHGOoRCr6J/Q6gxK3IYFngsltmju2R+vhhMhUKgvYI
         Q/3pCKZaaj34Zw09+7dNADSgAgjvnQR6zqBk+ELD950pbE7fMiV48EdfKbiPqOSkyGU8
         tuNzYzTzbp+D7qylqxm6hXhaf4xH18Pn/SaiAZQlUh9upMOiSnY0COgamjuzRgs3pidP
         mumA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687552; x=1797292352;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
        b=C4jBhX2Q6uvBMQSqEu1p7u3PYjRtZjWg3eGRpVB6J5NidvdFsTitYQLka8A+b2/Y7q
         Zsu+VyK0Cyk53XJOzRSASkM07oBMq4phvbC+ZnH4SFVRHMYQE2Ut3TrdhmnCg/iUSAur
         Hyprkt6ggHQlDnHYktyPheVLng5tDwWt+zcUELq0eFXLaTDquskn8pkigUkAL60n7Y/D
         1WhL6ciHSvdL3AaaAko+5ovtopb8WXP4WnDbHiMwUtlkmjSMqNrqYwr1Ri3YloNZE1Cd
         NBnkmkhs7zoqo8AvE72bgQoDtGaaryu/xbWn8Cxh+P+Dzhesux1RhMcY/tuRqcR4uf4N
         Yt7w==
X-Forwarded-Encrypted: i=1; AL+hErEte+HX8e3nChiHk1Fw1pfDIw5T2v8wVP0aV3MwXa8aDeehHTQohKRcLZJWLYSFfYawvKOy/tKX+tSMF23t@vger.kernel.org
X-Gm-Message-State: AB4q+uHA5AKUFeavbhOLWn5sPQEsMz+IpVXqjsTsUxqEY5MBEJdgZfy4
	gD3eKK8IrKznS7fVPGb5yetT/POm4jkLttyJjgQk8MgRk0h73OMCVrgy
X-Gm-Gg: AZFdTZcsM9gmOmE9YjBWEWSMXy8axx0KG5rJcHRmA5tnm3z5VfasZYdobLL3w+XNZsz
	gx3vWXf9SJ+VJMi4HUxRUUfBDi5u+Nd2oJgeRmKF/f6V+OGGNpFLaw5V7XLU54bgRZGVjYFRV7P
	IoW1jZAFm0weTZzTlKM5Vse2PbTEniRZFsVe4iUFAsQ6vDuahcLWIRob9QQZP4LPaXaxCjgvIRr
	FK/vXatRyv07LDlfwnZy/R7uiH4W3iKRH4GzjTMW932rsP89Z4FGWmSmeUUKk8jd6MOt0ZQjUh2
	DaNsBZafTDpNujSckieoIEJiQ6mwlM7MKyh/jmyrdiuLtSUGVkf4S5+VR9jWJcFh2Xy9CS6BskV
	z/Sy7iGQsUYB3JMA3uw/13onm0MevJF6MfQ9ylrMRc+x9M2PQVukc8rI6lmF1Y/CwqfVieyorRj
	LQVKcbi2KqDYWLz0NAcqXI/6nGsIQB5r990oqGttZ5xBW8g4MsETVi/HgCW55rU2rSXGEXY4jJt
	xIogPLJ6RGMybxper4FEYFHzVcbY/c5D81mwfkw/xvPimYDT07h76Hwac4lzRwCcFH4CL1DNiql
	BQWVmxAihMu+pZ7KNBLgA96q
X-Received: by 2002:a05:6000:455a:b0:4c8:802e:4300 with SMTP id ffacd0b85a97d-4d1eab661fdmr16544403f8f.33.1796687547583;
        Mon, 07 Dec 2026 15:52:27 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm34475722f8f.9.2026.12.07.15.52.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:52:27 -0800 (PST)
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
Subject: [PATCH v6 04/12] fs: factor out fileattr_set_preserve()
Date: Tue,  8 Dec 2026 00:51:57 +0100
Message-ID: <20261207235205.2180813-5-koray.fra@gmail.com>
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

