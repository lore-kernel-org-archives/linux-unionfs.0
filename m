Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797708098;
	b=juzEhVbeF4BEOAXYvphtOwzN0eABQlZl7TX6bog/JnrfugFyR84V+iE3PaqrXDXosAE9
	 jqC0yAvHQpDmPlVoDFTZyhLvFbyVDXDeRBKocCpJpgNeQW9738ntVjmlDLvN7e05PIMS9
	 bE0qArExMYHkCqjgq7shcX/UGA65y3fYBYzi64wl0LthsiMJbRxsfuhJO8u09xz6DuFTl
	 fbWy+w5JzDDhVoHskD5MNkKC+1xSxzTwTcNJkxoZUU83m7QWHt9OLJc3Wfm/vRLKKFbUQ
	 ikUvcRRZkzdHdD89RNV3ZywH65zwrI7xlTL5gQE9La6rzPwwzQggJytlLm6qZty+3tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797708098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RbXmhiuqD9+FudcHTTW4bkSxgWThCQypealDE99DeOg=;
	b=PbmAzQn50NMRHeb7Q8psK4nZKNLqR4R/lXNJx7hrCxxEILdhY2JKVBEpBVgxZo0cWhi7
	 BXKyyL4ibq0xAqD/lJtA4z3/zDy08TnuGu/blY6mxNjjB6rapbzpNTq4GXVTEIi6d0r+E
	 6A83D8jxdNcDEBuHSRyemgGbMCs+r38zM2rBhZzHp4f6fDhKaRgZnpULJBG59TMdXhYRj
	 3wn2ZLoS3E4hB4nYUfUpKCTtYJDe2SsGGWq5Fgpjmhs/zNN1IRrZwLD9zijNPxwOB3eRh
	 iCNwF125mhicdens92BdH5jb/IkqYUDQ2j4gsuMa7RQNzYZrQrQGGwZ9B/Mh+cUolJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MThTzRA2;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBBCA606A337
	for <linux-unionfs@vger.kernel.org>; Sat, 19 Dec 2026 19:21:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBBCA606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MThTzRA2
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso14353555e9.0
        for <linux-unionfs@vger.kernel.org>; Sat, 19 Dec 2026 11:21:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797708096; x=1798312896; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RbXmhiuqD9+FudcHTTW4bkSxgWThCQypealDE99DeOg=;
        b=MThTzRA2CLBspzL6EuF1TWtEdGLN7f93PPZ8/kutJfGonKSb0kKN6tCdEUjem/mRn3
         FwMDIPR94Pf10Vwv0lH0+O1yxPUdpJt83yS6jCCx3jbsdT6vNnDU9sETVhZ/CBuOTbDW
         6XdIJb00xPGdDqytdOboLUzFwuBSS/Dm4CKqZcKNDgEbJpYL9+JEVrlHnD8lG+tIeysB
         TB/CbvskURHC5eTEOaZZqMCDekatNeT3mSGoK88uJl8FBL0EcxD8PRzcy4kc8YCXJqNw
         ZFggAnjevW4gAZH0i9Lpl/4TI8Xc5Y19OyDmzBIPedYsOThRuZdCzdI6j7mni+mOqeI4
         zdZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797708096; x=1798312896;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RbXmhiuqD9+FudcHTTW4bkSxgWThCQypealDE99DeOg=;
        b=K4h9gMh2wNhklO7gAvQ3pryFMscj8jWbsJToww3D9aTNAzHc6mF1GoSiuG/g6sknXF
         5eCMu5FRHcOd7WcrJpqXoqJpdKcM/O3PerpAU3h00DalDBBF//mrZ+d8aLwaB+WlrSCz
         bCzPLS+Kc4h8cofHEUkkFHbpOYNJ9tuUV0PVGWg8TDfH/CWHvcMKmxHGjtKJvSLn/co0
         g6zGgJQRtsrkXIbLEPO9qszqxlTSPD88wxOsfTaG5bNvfYyxOKrJjIkL9GxLrWPkRloG
         JGkESNuoxRJBjp5b6Rqr+/XvDR5ic2FdD/+QEByjuuBCS9+TTDSOMyPUilFrCqC5f3ck
         9KvQ==
X-Forwarded-Encrypted: i=1; AL+hErHMfK972xBTAfBeXJGuW2ujpbBHlS26t0X7ZWiX3mMgNCNpLZK2N2InWTnlh3zO/hbrk52vlz0X+CmFOVAq@vger.kernel.org
X-Gm-Message-State: AB4q+uFag82IjMTSYhKjpCaU0S3ZTKUUo4Zs39x7NZ+gcJX6+zesRKux
	EcLZsPOVLhWt1s8nFG8Ty7P9ZQeK1+Gc2MK2ML/k70RvAqO+QLyIYbhU
X-Gm-Gg: AZFdTZcxKHx/tGRPnTbHjCbg1r/BO+XbSzukmtWravIVx8uvQzxqqvLJkedNGY4izaK
	B/3wLF3micVA0A+vaxSSjpDWElPYHcyuNIOTVbC64dl4G6b7NZX/AiWKhKQPLKalPxgClQBAlSZ
	zZt7nyizgAdVWNI7sFPYWfP+AMHQDbVuOEu/JkPMejW730AkBbrV4QF33efIWTGytYd1B1NdwEt
	VsoNEzzi2QHiSWnS9F6PaeU4x2B8WIe7Xp3psCW8ocG6XlmRT1WALFaljKpjE6ksGMwFRqkqcxs
	eR8LE6wPe0cobTVK94+GDeyk64nToauXgt5Bdedq6tuRIOt59H2ZumzjN20GrKhCanES2wcKY+L
	zpG7iqVf037qm6fSB/EEhFqLivLfhXB96Qdz29+X4RDttmnXwZRAJLi9JwpMLWvjSYU4NLYD4F/
	kN7mAiazwN2k0sJ9dysws6MEKiF5dl6AtlKkUGdOraDIJpDV271FMrUvNJ34+3SsBLAiFkMy93r
	CxmOdt4JaxPtNv33l8HK/Kh5U/8og//GBnfNZDrSaBwFXrdQr4PKZR3IsuJUIE3uL2mrRb4E6OR
	UjNZK3nje8TziU6ZD1CBsJ8gn0Sr5Jfxdf/whbtjN+tktsvohTGKj8K3eCRxwAd2JXDFcZH5he6
	fwOfcnunmkhGVuu1gFz4b964hBT3YGJ+ESQ==
X-Received: by 2002:a05:600c:a00e:b0:4bd:a1a5:4503 with SMTP id 5b1f17b1804b1-4bdb2482340mr45119135e9.0.1797708095824;
        Sat, 19 Dec 2026 11:21:35 -0800 (PST)
Received: from localhost (178-84-201-199.dynamic.upc.nl. [178.84.201.199])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056841sm62519825e9.13.2026.12.19.11.21.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 11:21:35 -0800 (PST)
From: Amir Goldstein <amir73il@gmail.com>
To: Josef Bacik <josef@toxicpanda.com>
Cc: Miklos Szeredi <miklos@szeredi.hu>,
	Christian Brauner <brauner@kernel.org>,
	linux-unionfs@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 2/4] ovl: refuse to create files owned by ids the stashed creds do not map
Date: Sat, 19 Dec 2026 20:21:30 +0100
Message-ID: <20261219192132.26827-3-amir73il@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219192132.26827-1-amir73il@gmail.com>
References: <20261219192132.26827-1-amir73il@gmail.com>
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

With the override_creds mount option, creating a file, directory, device
node, symlink or O_TMPFILE with an fsuid or fsgid that the mount's own
credentials don't map gives the new object that owner.  After that nobody
can chmod() or chown() it through the mount anymore.  For a regular file,
open(O_CREAT) then even fails with -EACCES, because those credentials can't
open the new file for write, but the file is left behind.

ovl_override_creator_creds() creates the upper object with the stashed
credentials, but with the caller's fsuid and fsgid.  With override_creds
the stashed credentials can come from a child user namespace, which maps
fewer ids.  But may_create_dentry() and vfs_tmpfile() only check the fsuid
and fsgid against the user namespace of the upper file system, and nothing
checks them against the credentials.

Fix by returning -EOVERFLOW for such an owner with
ovl_creds_has_mapping(), as for chown, before anything is created.

Fixes: 539a0879de47 ("ovl: allow to specify override credentials")
Closes: https://sashiko.dev/#/bug/linux-d948d237-c404-45ea-8a5e-c908c05aa625
Cc: stable@vger.kernel.org
Signed-off-by: Amir Goldstein <amir73il@gmail.com>
---
 fs/overlayfs/dir.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/overlayfs/dir.c b/fs/overlayfs/dir.c
index 8fec18dc5fc75..6a60961857f73 100644
--- a/fs/overlayfs/dir.c
+++ b/fs/overlayfs/dir.c
@@ -613,6 +613,10 @@ static const struct cred *ovl_override_creator_creds(const struct cred *original
 	if (WARN_ON_ONCE(current->cred != ovl_creds(dentry->d_sb)))
 		return ERR_PTR(-EINVAL);
 
+	if (!ovl_creds_has_mapping(dentry->d_sb, ATTR_UID | ATTR_GID,
+				   inode->i_uid, inode->i_gid))
+		return ERR_PTR(-EOVERFLOW);
+
 	CLASS(prepare_creds, override_cred)();
 	if (!override_cred)
 		return ERR_PTR(-ENOMEM);
-- 
2.56.1

