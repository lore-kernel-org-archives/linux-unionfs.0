Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687547;
	b=QHkNu7QFxx2zQcFRbM5XNo2930RLeQXzr3B/Glb+s0wkC6604pbzwEzsM8QmksA/3pwG
	 SoEHFhwQUnnPkH65JMLs0ZZRqTbdQy/RBUB3NH9u+NeCKQhPqG13b+Hg7kmAMAmTQNr3z
	 WIR/cMHE2F/WjsZrL3JzsS4e8mQVAzs1aus9xEzF3aLouwdk/sAwQQ62mSKEn0rEr7FpF
	 WC3nWyLGUz8EeWtBFmQkNc6Jcj3UOI1XdtFmKP/8VEBdi0OqMxhpkpgezm1AwbTggNsEx
	 Qjnmo8RATo3vK3JgGW+qU1IvmQfkcfv+dm1VmwoUDY9fk8tJ1GS4hIoMAy70tngEk4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OqL5hHi6hLVGFT6Aacr7KUBhC39/yvl2ReiuHuJJAwE=;
	b=blsPFWEMz/sfA+whhAD3m9sAlobAUi4D4vbV/bmJFDSHQtubN782rMSx+WoxYfobB9/H
	 pTMaBh+VNmqlNVaDZ5+fqItT4eqX9Wr7S0YZI+EKA47I3wdCxJ4g6AJ0Kit4+ll0JLuxv
	 RW4emmkwkUnEa/Gm1YJvdI/1wmLwVJtsSJP6jD9g2ZORPXCYUe1T4xBk3rzBADURlRLFI
	 Y5I+iSRut361M2pHk3n32wmstOnCmofES8SB7p/Ei53xa0PYPPcpNXYE5ya6QZccbsU3U
	 p06WgXnaybG9qjfSGmbcXCP5TFVElJ/TK4BngzolT95FJEWBgZH7fP8xFYtPBKY4K4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mTWrggDi;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D05360A260B
	for <linux-unionfs@vger.kernel.org>; Mon,  7 Dec 2026 23:52:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D05360A260B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mTWrggDi
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo272847f8f.0
        for <linux-unionfs@vger.kernel.org>; Mon, 07 Dec 2026 15:52:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687546; x=1797292346; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OqL5hHi6hLVGFT6Aacr7KUBhC39/yvl2ReiuHuJJAwE=;
        b=mTWrggDisZSw5cbOz1wsaXIQSq2h67tmEN8ND43V6KnMHd6jTROpe/5X1kpmtpXjUn
         gxXFZB9QUdYQr52R07ZVPPEvVbi6yqfkdGT9cStAS+IAVnYPEGGGe+QpeX3Xc3hCL+DL
         OjBrrD1mHQua0/VW3dd7pukdDv9Cu8PZxYwS9+inxCGxe2e+Qwvfl3+ITxYIrGHyhHuz
         TALJaYMR9NI5k4nSydNx1hPH97cV7aGYdbr4MksodNzzdvsGXBRzdOmugtX8sr6QhQYD
         he1DGVwnINmgyn+N7vwvMOJ0y0w6ybhFwYONmdjGJVxIGe3zDa6/UzT2RejhMuvogcAC
         sBUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687546; x=1797292346;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OqL5hHi6hLVGFT6Aacr7KUBhC39/yvl2ReiuHuJJAwE=;
        b=LI58kQu3VO9vfpUL2ivwBDlZYHeieN24eMJXgmCtaaTn8EIuUrUrx40wOPRUBkM3ty
         zhNRztSnjxTOeXJD+gRQuYCDuAZVg1ob3sSE7R5tJNrk/Cj18ENuURkmmDgmI2XA2lzQ
         wG8JiSZ7RA6vfiJj6CbWrcbVQAy75rd/nrXbfXqufh5gvRSl1AIky3aIRRAPW/ev8JWA
         wWbpXQwwLwn5dDtyzta0tkp+Soxsu998c1+PzRsljEhsBw0rFYaP8EB6kMHArYqBoI/N
         DloDczQTaKd9bwxn+wKFkI16R6SQf+Xo9nVcCkZgU/0Y4Up17GJqUYOQcyq2CZ8hd6b6
         +iYA==
X-Forwarded-Encrypted: i=1; AL+hErEZY65eqe8PsZ41oQqtk51HubrCi5hWqRWPck5arPUWisBr08/Oq7ncd8rPm/+OoPHv9QvwJVJL+ejCg6Zv@vger.kernel.org
X-Gm-Message-State: AB4q+uFq5yz111VpLAbqHMZ6hWqX0PMT3Bh1saQTtfpPfm8I/RzDTlGW
	b5HAh35fbkpMP1jnz0+dd6yEH1sz6oFX/UtvwuUaXNrai1hzEX6LV24B
X-Gm-Gg: AZFdTZcOloTCByCkyAcfP2YcNjAKADZ7JZyWogOINqn4KYuwY4u9/nzUIMRo/9MHA19
	tjzgujtEASbV3+qVXy0yDwLZyFrYVxtjbIutKeR79fcpGhA3VGED0b9PZ2e8Onu4Cod16iR1Yhc
	9Kfg9e5LetTilAghabQzDiGvdj3S/XsSH0ZSR9u4pR7y0+6FCXj4bIkHA4xadmORXIrlDBqrYfS
	wWwgaPhbEXI63zhIksqNVVC2J1BE/50bF2jpZMIV7U1tMVud29u+vSRknHQOE1PKfGAQTTgdEV2
	DmGv3U2NxZm/ImeC7Ly7LoOakXtDhjVYi71QIDzflJKO3K+LuCEM0WjfF47Tm/oBXh1ebAlQCzL
	Wqb6near70D/J4fcUjd5mEfHKiIAFCER7/FBeHzsoDF3rdSff8EYYOTu5bBd/nzVRd6mjPbztkr
	jTyzsgUw6S/CXI3Dic8JS65a5v4rvAJzVbhO0yfRz8worSn2WGdLjguT8x1pT+9SQAqzbnV17An
	DOxf1aqmGOTyYzgFVLP7/Qk+GlU5jkMEI9mEgN+EtlApCFaAioGIWzxySKG+zwxv134oDgS3vvK
	udJRiwldp4vlVt6DtGS2DolD
X-Received: by 2002:a05:6000:40e1:b0:4bf:2fa1:3c44 with SMTP id ffacd0b85a97d-4dd81a5c860mr1916072f8f.14.1796687545929;
        Mon, 07 Dec 2026 15:52:25 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm34475722f8f.9.2026.12.07.15.52.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:52:25 -0800 (PST)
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
Subject: [PATCH v6 03/12] fs: switch fileattr_set_prepare() to xflags and refactor projid check
Date: Tue,  8 Dec 2026 00:51:56 +0100
Message-ID: <20261207235205.2180813-4-koray.fra@gmail.com>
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

In preparation for the addition of masks to the fileattr API, switch
fileattr_set_prepare() checks from using FS_*_FL flags to FS_XFLAG_*
xflags and refactor project ID value check to be cleaner.

Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v6 changes:
- reorder before fileattr_set_preserve() patch;
- restore fscrypt_prepare_setflags() flags usage and add TODO comment;
- move xflags_to_flags() addition to the VFS masks patch.

 fs/file_attr.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index cc1621d3b710..a9a9b1c0f1de 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -185,16 +185,18 @@ static int fileattr_set_prepare(struct inode *inode,
 			      const struct file_kattr *old_ma,
 			      struct file_kattr *fa)
 {
+	u32 changed = (fa->fsx_xflags ^ old_ma->fsx_xflags) & FSX_FSXATTR_MASK;
 	int err;
 
 	/*
 	 * The IMMUTABLE and APPEND_ONLY flags can only be changed by
 	 * the relevant capability.
 	 */
-	if ((fa->flags ^ old_ma->flags) & (FS_APPEND_FL | FS_IMMUTABLE_FL) &&
+	if (changed & (FS_XFLAG_APPEND | FS_XFLAG_IMMUTABLE) &&
 	    !capable(CAP_LINUX_IMMUTABLE))
 		return -EPERM;
 
+	/* TODO: change this function and its signature to xflags */
 	err = fscrypt_prepare_setflags(inode, old_ma->flags, fa->flags);
 	if (err)
 		return err;
@@ -204,21 +206,20 @@ static int fileattr_set_prepare(struct inode *inode,
 	 * namespace. Enforce that restriction only if we are trying to change
 	 * the quota ID state. Everything else is allowed in user namespaces.
 	 */
-	if (current_user_ns() != &init_user_ns) {
-		if (old_ma->fsx_projid != fa->fsx_projid)
+	if (old_ma->fsx_projid != fa->fsx_projid) {
+		/* Caller is not allowed to change the project ID. */
+		if (current_user_ns() != &init_user_ns)
 			return -EINVAL;
-		if ((old_ma->fsx_xflags ^ fa->fsx_xflags) &
-				FS_XFLAG_PROJINHERIT)
-			return -EINVAL;
-	} else {
 		/*
 		 * Caller is allowed to change the project ID. If it is being
 		 * changed, make sure that the new value is valid.
 		 */
-		if (old_ma->fsx_projid != fa->fsx_projid &&
-		    !projid_valid(make_kprojid(&init_user_ns, fa->fsx_projid)))
+		if (!projid_valid(make_kprojid(&init_user_ns, fa->fsx_projid)))
 			return -EINVAL;
 	}
+	if ((changed & FS_XFLAG_PROJINHERIT) &&
+	    current_user_ns() != &init_user_ns)
+		return -EINVAL;
 
 	/* Check extent size hints. */
 	if ((fa->fsx_xflags & FS_XFLAG_EXTSIZE) && !S_ISREG(inode->i_mode))
-- 
2.56.1.dirty

