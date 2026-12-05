Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796480698;
	b=H5UTHGhiILcRwtWgduktIpii2iv5rwGPWophty+nMkyQkmV2UPU1w5hsri08D89ZcfNA
	 aGo+xeCleFHpfa92d0DO2zz8nUeXzOJIdyWwFmynAKAIsoFjPJ39MCHzglDe156sqmnLC
	 xfGIYLVYsJpuMms4II9XwUanpuqrgsth8gUEczDoTW5oXyzMuEbPYEhppXN6YJ27KdTBg
	 S4EP7Fb1Ck6D0lJnvtMcG1SCTTuuUMtWamyxw2Xf+K8hbIT8fJu5nuZiTFfkRuaRTGMWY
	 kOI51OvIr+5qt7TgOQMkFum3o1Ez/zjqC7tPYLKOnovOqHt1UqHyDx+SmVwmwI5CoZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796480698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ju3jgvOXIOAk6aNQQhNV1BrLLJIPCWwDNrBFLfPwvG8=;
	b=ETXrzzAIeeSUmnxMc7RteQOTViro0krF/WSkfzlmT1VEK7Mh9eXhk7jQRF/0HlusCBD6
	 GtuJDNfcKlOUpbsg0i40PO0HIuO6xF48BdLlUqrFiWx2PC6Scdb8pNTjqgv6i+SIvCEpi
	 hi78jB4RVdP9I7hpLh673r474qfkUhw4WOz2SJ8coHL04hXhnmh6eIi65q5t9lAGWk5WM
	 jUvWfZd+3TFqoKFnE9CCIb6O4+gbM5ewNEkJKvrK7MPOd1vE/hXFnQc6y7XN8kknBZHbs
	 EltGPvf3UfmR6l2ey09TjQPqtXscpJw7sTMjsT8+/0aUwy7X9VNubB4IToMbPlURjmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bP3rHRdr;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8DE060A2637
	for <linux-unionfs@vger.kernel.org>; Sat,  5 Dec 2026 14:24:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8DE060A2637
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bP3rHRdr
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso1596001f8f.3
        for <linux-unionfs@vger.kernel.org>; Sat, 05 Dec 2026 06:24:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796480696; x=1797085496; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ju3jgvOXIOAk6aNQQhNV1BrLLJIPCWwDNrBFLfPwvG8=;
        b=bP3rHRdrNSoAWJXWdYpNEb1fGWuz348S21P9E7gO1C7GazgeSNm6ieBoKEhKkxBknq
         L6eGsoME5fZa+WfmRcKTFSPwi+jWsa+vmpfrQ4VIlMy1rlOEzv8xGIXUbRQcmlomIhAU
         MPfxZgxew5E+3mNo4G3V+U5UlKHBoIETy07OMFt3lbm7H/XX7evG3vK7SfgM8pbffLiB
         5E+YU8rNJx7bCYRF/ITESOHK5KSSru2mO7tii1VvpL+EZKuLJAHEo5OlTa5592NtD7yU
         2+Yz9lNU2X2LmzUtSAVTTpTtlaoXkmDjJneBKYc6Pma0XgmX7sIIHG23zgP+eNbwWpFS
         a8+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796480696; x=1797085496;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ju3jgvOXIOAk6aNQQhNV1BrLLJIPCWwDNrBFLfPwvG8=;
        b=a+fsD2yiBDpumqIH3AIPzAKPfQEuLCBcV0sKGf1pnCIDesPcCKdfRyrtNdqlb9kqr2
         YzKzKqydXo/QJ8rCKduUfag5su7l7mi5IeYIqfDEnXNDh+xQTSk9I7T/3qrC1r3XBPE8
         /KHs1XnRDVqzowmT6Fw8X7AUlevdTmNUFNPUtHzMdk8h1g+1+O0yYXzbADeSqlBGAnZz
         hx9kmsJfcVTanRdaOdgqShG17WfmokTyvF10mUYZb1Cn4TLwRqz97y4bXz60dSdwPGSy
         5T7Wt6iiaTsh2cd+Fl5Ym+qoP5s5aT0hbVdvEEA22dLUWVvjsfc9XtmfXrp1x/2/QZq0
         mp3A==
X-Forwarded-Encrypted: i=1; AL+hErGtKnCNPQyI2g70NwKNOUmyEhBAzVW5GPfYHf1QhE4MkvhOgC+ckz5YlLS+yGXAzilcrWAPFADxpofaTdIB@vger.kernel.org
X-Gm-Message-State: AB4q+uHE0iJugxa9+eUFy2FP7IOyH7qeaeAGBwG7X6ZZKKLGXUyTNMKZ
	fNxOJF5OKhOFEK+r2f4/Y+dbCozVHa/yKZP3SyqLNnCp+2LagOyrxVME
X-Gm-Gg: AZFdTZcK3CriLb9yFExsEJnI3mpsByhtEoP3H6DZfM3JpMQ0LJcLyhnncPOGXoBOjyX
	76z1WZQ3EEqpXs/68gFEnuCjshvdj2BISIB25Ejf0Awmt1oxCTbYisxnAWOOVY5ZUrU+E4MeOcK
	vCUjdk/5w73kk/b3rJbxR0gmRmU04DO7ZTCoYsa8/XhiLnYbl5RcBLXEp7t9uCiUcOPgxn6HA1A
	Sonw1aX+yRSAh8rVWCjwjaaeFfGoYInq+0zq6AWVcmcP963jrn8Kd/bihoB5YXz0KbNKxUVvPCV
	At3knIUyyU+E7DgTz2Buv+10Jd3YjOmIcDIMeuPjUWiwc9KvqRpmzW/zcOESHdsHSXGorQ4CREd
	axwI4pzajVwQiHEgcNDwtSyVuEQ34YFLaYdyhUPQajFGKw2Vgj3Sq+RHMWbH/qTLFt5sw8h6dEE
	zs4/5oepABlPG+wBRM5Jzdigxj6JC+6E2lNIZntP752kpR2fKruh8rev+azMz3QDF4FFAiZBkof
	RERaIUTQjc8c5WC++uXTEavqdhYZB7opQhVbR8yQQKeZW6QdqiqZNpKZsQImhMEIfjAh2zBo6HY
	G7W7qV92LSf8AnvY+Y8m+TnS
X-Received: by 2002:a05:6000:2507:b0:4a8:647c:f963 with SMTP id ffacd0b85a97d-4d1ec355a2dmr11461085f8f.51.1796480696234;
        Sat, 05 Dec 2026 06:24:56 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm10776969f8f.55.2026.12.05.06.24.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:24:56 -0800 (PST)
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
Subject: [PATCH v5 04/12] fs: switch fileattr_set_prepare() to xflags and refactor projid check
Date: Sat,  5 Dec 2026 15:24:03 +0100
Message-ID: <20261205142411.164484-5-koray.fra@gmail.com>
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

In preparation for the addition of masks to the fileattr API, switch
fileattr_set_prepare() checks from using FS_*_FL flags to FS_XFLAG_*
xflags and refactor project ID value check to be cleaner.

Signed-off-by: koraynilay <koray.fra@gmail.com>
---
 fs/file_attr.c | 30 ++++++++++++++++++++----------
 1 file changed, 20 insertions(+), 10 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 77e2f1bc22ad..c1a0272f1a83 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -74,6 +74,14 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 flags)
 }
 EXPORT_SYMBOL(fileattr_fill_flags);
 
+static u32 xflags_to_flags(u32 xflags)
+{
+	struct file_kattr tmp = {};
+
+	fileattr_fill_xflags(&tmp, xflags);
+	return tmp.flags;
+}
+
 /**
  * vfs_fileattr_get - retrieve miscellaneous file attributes
  * @dentry:	the object to retrieve from
@@ -201,17 +209,20 @@ static int fileattr_set_prepare(struct inode *inode,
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
 
-	err = fscrypt_prepare_setflags(inode, old_ma->flags, fa->flags);
+	err = fscrypt_prepare_setflags(inode,
+				       xflags_to_flags(old_ma->fsx_xflags),
+				       xflags_to_flags(fa->fsx_xflags));
 	if (err)
 		return err;
 
@@ -220,21 +231,20 @@ static int fileattr_set_prepare(struct inode *inode,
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

