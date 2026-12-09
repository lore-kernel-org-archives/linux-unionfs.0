Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827206;
	b=tcDZSWhTmeNS+JXdkOQcOGevkYTVRB1KoVn1hgisA4kscbyhvpYgyF1kHiYzsfoyeeE+
	 18wEYj6U0ZHb+cvV4jFuPLAsORlnKqMI6pEfQi8wueWG5NP0OLPXw2/5no7Wp4MekKfPw
	 76v3wjYnbaCwqs8gJqR8ZubdJIl68u20KLeawQ9cIGySW0Gkc0wmhsVHt5chzlKIlY6S0
	 fDc9oQHUMaCTP34OPSPbH4jlA2I6DHzC4OiVvIHo+/3kBcXkbYfnBTdQ6N1+AjuqpxXVC
	 kKXi5XDn4N46MjKbYWQSbvHNhMg5JgvsJWVcKG96dZBak0GJazyj2saJXoZXcqea1VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
	b=Akl5INs2eZ0qYbITy7SBkJayhnRdu3H8gqtxxyxs5bjG+IN49DM7xIkMVth3yOvbPWFu
	 S8C2baMxtuQR1V7oGjKs0fBYsU+YUMQimstMjWp4tdDKDd5MxWx0IFSP7QuGugF8+S1d7
	 54ZiYdhmzd5odTkFeU4w314o00DJBf61Dew5MiWNtVOE+mBs3+sW3SfJqmlMZTrZBaIR5
	 ctaKYKIDKyb5LnZVX9kahk6tfVrTYg8jCibaCcUhId0HoFga5vObUsLDDhX58+DB4Ix6O
	 VzvuDnUR27Su/QAJ22UtwbsR6PnSCV5ggGevqi+x3ejpjWBDPySYmdoSskjjikDr85g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qgveiqCC;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0EA0606A68A
	for <linux-unionfs@vger.kernel.org>; Wed,  9 Dec 2026 14:40:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0EA0606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qgveiqCC
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso19149385e9.0
        for <linux-unionfs@vger.kernel.org>; Wed, 09 Dec 2026 06:40:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827204; x=1797432004; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=qgveiqCC9y8wloi7sZCkLN7wmIgVt5O4TilhdUei4+ujMzMVygtrQLs149HXEIMdza
         tJEFfPDc56WC6t9OXAZp4IMBNj6M48nrA7fFv1us/cHU5I7OSydQoCHE24DUxnYglg2p
         /tRzLWUJpYZgGno5/9yt90KuIa5pbnE3PUzChy7+hpw8qOd7oZpeEUEkNqt8R/MEP2qW
         L13VSfqNKVWpasEVd1mdLM+Qjn74XmeO9TFtheTUaScYclXfEeHCWL5uX/B7PLn1RwhB
         /xlH8JgonH2hyIiB6Zt3t+74ttowg0ybH5EHs4c0zGKgSC3gkv4t4e74/CEHjtUOmJVH
         brIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827204; x=1797432004;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=amFbq0zGmw0//ZE2hycEzS4w+DWV/n9xW862/ERyK6Km5oDrgrz6TIs5cqWuqpcR3/
         AXmJ71WA1FryyRSdht/O2re/rou/kl/tuSnbTf/UhW64K6QuLLVzvf3xIK2v6WjIgIHK
         TvjiUak1GTW3pUYRQk7R0YkX5ojLAL0v/Fn3sIzkLsafYOknyyi7bwggSK3yG5aRkWtH
         tL5gyeEBJWG/ahqhzb07HxgjHQCqQwoi4wo13kcA35VgM4xRWRdyVtfG5XVeeO3D0g8k
         X82BEmfc5Vo5ZTu566yxQDXJxxe4P/NfaY5l9sa1qj6zFpOD9AUL6KjIFChpE51lTz90
         wy3A==
X-Forwarded-Encrypted: i=1; AL+hErHQjThb8jBWzJfNG1TDu82llgOSvLLCeY+DlVEGxnmGQD1vX46cQ/S5Y9pJO7UbgmO5ePP3/jT/ts+1pCiz@vger.kernel.org
X-Gm-Message-State: AB4q+uGf7uxZzO7qaPEJ5NADLEGrkXfYQYJXqpvLl9QxRXarEtp5LCpn
	0FNnAtA0xy1/n7oepFRoIlWSxqKvKEYea4COXKdhLVVyurZJzak/P+j9
X-Gm-Gg: AZFdTZdoTefVlGCN98VthF+BwQ/OUm+tlWWSDZrQOdw32fJOIZNHY3J/RWgUmesNKou
	BoNXbzXN3l90mUK22nolidoDY1n9Lvx1nSNOywtqbwPT+p4x7SdHBGBpI5yq+XmPzTa+M0sK19i
	18eKgvug2Uk612IYkBgY6nU/cCrwnFYvrW+oSJ5P6MAUebI59VQLLZQ0EIttGqqnivyi6/CRwi8
	cd3ftSNSuV4uGhmf1XO8BON0Cp+SSRg+bRs6e64XX1V9DBbf6vzQ/NfHvjnYYN+1Exd4YNF05oZ
	P+iqgVq5Q++gBGxovfIh4VMG+Xvw4TaZYRv6vJH4Bl2NsO9d1GihgAVoplMbjDcP2Ne2mKsDzvL
	6xB4dMPM4OFrIvL0sctyvR25L2UeX7Ur1aogZ/2bGBfdfz/ADUz2h+5ExOnQgxYEVlxPCjQAptc
	qGwWLfPNgC9tz4uu4gapJQI1ZyDH5jnl6L29mEnsvQWx/7GdCy5vfZo6cD1sAPHZkGT+46QbwfT
	r/mIt5W3Qz7myleprA9HqJ+m8gP0SXwVX00qGjUJXIKyJinEcfvkC577Xs2hZfLGdUJr+if1XJQ
	Ycq6f9rmjNQ6Wi0firokRIRF
X-Received: by 2002:a05:6000:2601:b0:4e1:7594:a89a with SMTP id ffacd0b85a97d-4e17594a8eamr883866f8f.2.1796827204242;
        Wed, 09 Dec 2026 06:40:04 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be57c3sm6256065f8f.20.2026.12.09.06.40.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:40:04 -0800 (PST)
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
Subject: [PATCH v8 01/12] fs: use goto out on error in vfs_fileattr_set()
Date: Wed,  9 Dec 2026 15:39:40 +0100
Message-ID: <20261209143951.211723-2-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.1.dirty
In-Reply-To: <20261209143951.211723-1-koray.fra@gmail.com>
References: <20261209143951.211723-1-koray.fra@gmail.com>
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

