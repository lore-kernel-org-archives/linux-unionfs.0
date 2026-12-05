Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796480705;
	b=yMG2CfgMMU8m4h6/HDNTr/oyoOO7KFPmi8XB0A+pS6/9BIehVif9Twjv+KRAiUIf3xWY
	 HR3saQ6n62O9k5JAy7Wx2W78IHM97BBPIb6dVxEX22xBCu3pQuB/ux1+yHM1PttdO8Vx4
	 Wx7n5NWYyhxf2UBUfw0VU61S5wysfi+iOnRvW5GouIe5Lm4tFGWdHg01MB8Qj1eD0rYlL
	 LPb2CaVpy1Gpd76pFkwaKerI5sKcUf8xP1EWyL6oMscsnX9RQOQ+BsMXKoPacuu1YuGXM
	 wG8OkAZDGuN2PqeWVYOoGpBl9OQFWssm+/UGdle267stjNvFa/wG4+WXoLyiZpLhvpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796480705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4nF5ALb5e67C1DcnGnG+4sXZI7QJswFHbhlEz1lQm3Q=;
	b=fMTKjTNQouIQdQruHhnmIf2cXNpTTvCFoqjx73+HepnNUHFyLYUTlZ3oNyQPEcnPa1uV
	 iOp6RAjDFw8Iw2q6hAxETbhbqlv/dVSScbh9BLmhTRsoLu1cVes/y4ljhaWJ3Jfih4Y3E
	 BIj47jIn9oZaQB5LMar3uXIdpj5tFtG6mCzuXzxL7Pat/LBuSMremQeIy40Q0JsWmQwVx
	 nPIgwc78QPut7I6Z3JmmeN9sQ5ta5aXv6y+zREBgb3UXmJTtlMiWA36MEQxQ9pmYGW6R0
	 CnWtB4BWAESfIDAq0NcUGmJQ6flp/NRIusXC84WdFkt25a0dhWQzPZfRcpm2dl77EFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NIARjmCX;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12DDC60A6F60
	for <linux-unionfs@vger.kernel.org>; Sat,  5 Dec 2026 14:25:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12DDC60A6F60
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NIARjmCX
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so1588019f8f.3
        for <linux-unionfs@vger.kernel.org>; Sat, 05 Dec 2026 06:25:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796480703; x=1797085503; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4nF5ALb5e67C1DcnGnG+4sXZI7QJswFHbhlEz1lQm3Q=;
        b=NIARjmCXy1kgkULZV7vTo10aNSpuYANoyNEBZpAhCGqqeTIWoO2J1d+4KGhTN3ixhz
         YWXPiRjVLCR1Lba1gi3tAE4wLuXCrQhbCbjyJ9n3PYcs9r0LPn30p+QMxfRr4+jkdcKk
         0jX1d/tS/a+r4KyWsu7LA28KiHxH4oWyykQsjApFPkUZ3HkaTgSkZybl3BkKuBnvq7Bq
         q6fGbenbpMvTGi3+nlWHNQ7aNPsuNcOazPinPO0xcIpao9WEkDmXfdiL+5qZo3kCaHo8
         ZhKQjMogXi2HCHFaS9vizzQp2pf6H9MMovG2st5F7+2Mkp3l+1VumIy1CN9rYrPihrvB
         tpSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796480703; x=1797085503;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4nF5ALb5e67C1DcnGnG+4sXZI7QJswFHbhlEz1lQm3Q=;
        b=Gf41KJ7YyW7px2h2ICl2JJt+0JwLR1OxBDKutNMf5Er5/rdZaC5WyV75K8OlhoPHIN
         mZ4jHgDTbfm0wi0POfUPh5RTHzL+x+EeGoGnK2S81Hto+opUpRv5X5h77zAjg5YkHXWS
         VxPQIfmvjoeOYZ44TIeG2oMbOUxOoufpWCL7mFSkSB7R+s4rTsEtE5bezNNpt4FC8evQ
         8OxPjKLAK1a/YW+mNMhlmuVT5ZXlqe2BnCCOseh7fJY5kJW2Wjh69HaWf5D1oJ2AQ+eV
         GKDV0iB32G84i5YNtGhvnnSsd343tWf+TrDV8dSyMtLCXbVelqq02QSdDk82yIHkAsNT
         hRBA==
X-Forwarded-Encrypted: i=1; AL+hErFSyL8YTcy01jy5PI7jBYhBTgARP0/giNItBLIDhZnJpBHMx3MAnii0UNSVVbtUJJcCQxALHLee3Ol4oKcR@vger.kernel.org
X-Gm-Message-State: AB4q+uFb7Vn+Xko4ZlqTi/mKeSO9iRNihRCQFCgyhoW7Ae2oNqfcjY10
	7Fi+zq+kWYmuGZhXPNwgtx1ajYazrR1yRCaEm/VSJxuyFJ9SFl1p1MPj
X-Gm-Gg: AZFdTZeIXHEz0zBUcglwEFPzcAlAnjQsZRK/aLC+XTNBSb86ZpZY8xHk4Zq6WBK3kJF
	pABMSey+LAWCXVCxHk6B3zgITUXAqD6887rAlYfIG2FDZkHnjdhlZKyNOpBnZ6x29zNAxuuXlYZ
	qAGU1m3vESXGRBu+EsM6gtNNiNnxHQF6C1loXE89p/BrFO09POsTUB1hXLgkiuu7HedboDJFmgb
	SsbMch4Uu9MjSZ3Df+Mv9kgOkLwG0FrFEUedaKXSVinQoxnhxGWxuAnsijprPtLYo4PFr55jw+K
	i211EuAEsBfB3M0ldqomMARcgsVGdyTnFEy7kfxeWmxNXL/utyvn6+KOW9EOHdAlNPhgM3GqmsF
	m+rVbmArYbarLU71fv1fwfkiC7zwn5JsuhSqB7XDFA7OT8gZFWfNandMtdysfNevVii/WpZiG7j
	a+7cqVoy9qsdrYYg1PSnjCnMbqPKGOM7L5TdMzu3QF+ny3+A4hQOxe+ZV5oVy5muC1LHhe5f9QI
	VNxMlvIqL7gT/5cJR+kcWCaEnFZiK8IoglE3J1xSyFhz1gPN4P4NaHbslx7/Wc1TuCj198FZt7D
	EboMyXN5bqgH+BxDhVFtbKDr
X-Received: by 2002:a05:6000:4a13:b0:48e:3ebc:d242 with SMTP id ffacd0b85a97d-4d1eb7d7142mr9650701f8f.37.1796480703347;
        Sat, 05 Dec 2026 06:25:03 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm10776969f8f.55.2026.12.05.06.25.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:25:03 -0800 (PST)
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
Subject: [PATCH v5 08/12] fs,overlayfs: add fileattr masks support on get
Date: Sat,  5 Dec 2026 15:24:07 +0100
Message-ID: <20261205142411.164484-9-koray.fra@gmail.com>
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

Add transitional get_only_masks selector in file_kattr for filesystems
that want to advertise their read-only mask on GET but don't want to
receive masked requests on SET.

Use it in ovl_fileattr_get() to ask the VFS for unmasked SET if the
underlying filesystem returns masks on GET, otherwise ovl_set_protattr()
treats fa->flags as the full set of flags and clears IMMUTABLE/APPEND.

Signed-off-by: koraynilay <koray.fra@gmail.com>
---

Amir, is this commit message correct?
This is what I understood, but I'm not 100% sure.

I wanted to mention the actual bugs fixed, but since I haven't
understood them that much I didn't want to just leave the robot's
explanation in the commit message :D

Thanks.

 fs/file_attr.c           | 2 +-
 fs/overlayfs/inode.c     | 3 +++
 include/linux/fileattr.h | 2 ++
 3 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 7bfd7651d1d8..7ca19364d8c9 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -401,7 +401,7 @@ static int fileattr_set_from_masks(struct file_kattr *fa,
 static int fileattr_set_convert(struct file_kattr *fa,
 				const struct file_kattr *old_ma)
 {
-	bool fs_has_masks = old_ma->has_masks;
+	bool fs_has_masks = old_ma->has_masks && !old_ma->get_only_masks;
 
 	if (fa->has_masks) {
 		if (!fs_has_masks)
diff --git a/fs/overlayfs/inode.c b/fs/overlayfs/inode.c
index 92df4f5c071e..8d4753fd2d92 100644
--- a/fs/overlayfs/inode.c
+++ b/fs/overlayfs/inode.c
@@ -747,6 +747,9 @@ int ovl_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
 		err = ovl_real_fileattr_get(&realpath, fa);
 	ovl_fileattr_prot_flags(inode, fa);
 
+	if (!err && fa->has_masks)
+		fa->get_only_masks = true;
+
 	return err;
 }
 
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index 8dcabbb294fa..3a8a00545686 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -89,6 +89,8 @@ struct file_kattr {
 	bool	has_masks:1;	/* struct has valid masks (get/set) */
 	bool	use_masks:1;	/* in-kernel callers need to set this to use
 				   masks (set) */
+	bool	get_only_masks:1;/* Transitional: filesystem doesn't support
+				    rw_mask for set, but supports ro_mask on get */
 };
 
 int copy_fsxattr_to_user(const struct file_kattr *fa, struct fsxattr __user *ufa);
-- 
2.56.1.dirty

