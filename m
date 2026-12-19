Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797708097;
	b=3BqlvbKyhSoUJPDpK4ENwwaKpEGbvsPAM2D/9D8A7VxYuZvcUXtGwI1gHWcH+GqFseDE
	 CadEdFx1vRmJlcU8givZKbRaHJtbtBmUQavgJfqnC6c/so1ZLGikkdzHwGa0gfbHzS55b
	 IQCt6A22y9RF7ThBAyQRawpUALH3u0scxcxBpHEw6sHJGaOYKWI8H76St132y/C5dEAIL
	 KqgMefT4liQB8wrYsGrHmL8qJqWjJ3XcsjKVLKszkwfdK11i1QZGoOw14KPwmOgg65nxA
	 qygGb8H29pS3+dOPd/0Hv2r5cO8xZY4ivkDOS7yrVP3E5SykzcLluufs/NFbl2yUwsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797708097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x0F3QsUYjMkKkFHxfeVu18cPrDUW5Ivm2mQdOB+FRwk=;
	b=xdZxIRJHQ1g3tU9ELC5mYU051IWA9w1PFIEQOQewJARZxYDdlQZyWPBkSLI1ZDfxDD5l
	 uOpn8Gqm12b2788IevQW3fg4s9mGUmqW7Tgln3tu2+0rzarCPi/rzE4/nTd5oXGC3p042
	 TUgPhoVzQgKbOCoa63MO7WocXU6XwvnnZfAE7L6I0CNvSXXIWIQEe7yDFKPxBEUFC+PUk
	 elSTcp6fzCcGGxZKo5PtCBFgj0sIvBn+bThFMCCJjLEANngFCbjehHNKtA48jQ/yxKDvu
	 e3Zb8GRXvAULCgk4Vmoc0BZ7Xgh5XZPzfvDXTba7bzN9b3348FCsm0z9K2LydA3hrPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kpYvPEKf;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABA66606A333
	for <linux-unionfs@vger.kernel.org>; Sat, 19 Dec 2026 19:21:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABA66606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kpYvPEKf
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ef5a425c76so217240f8f.1
        for <linux-unionfs@vger.kernel.org>; Sat, 19 Dec 2026 11:21:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797708095; x=1798312895; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x0F3QsUYjMkKkFHxfeVu18cPrDUW5Ivm2mQdOB+FRwk=;
        b=kpYvPEKfleoj+z0RnWKo+MCWe0YwbX5IMilarOmvTW9sjiAG2KxONWC+7/ofzsIH3o
         N6Q4/UJGfsia27yyr6V3DRZ2bRf77Ad8M2Ml0YUEXDMYbiwXOrAvaTED9jLym+ezeOaO
         0Czaz8iCZQQib23F4RFXRl2uCRLiDatpZLz8SBVRcVZQpurtB+V3FRFxQvfjMJtXqXGe
         /xPM4gkD61cWrOEHKkWF4Kc28bPALBes1hWbUFqVhhu4cDvJeuBVtl/8ya8jKYwQ1fhF
         x0PCtbruOgRlVsdCfAYSOhWc7IZ1UqE4SxDDqEHMhhjxdnpovWvP4gYg8tl6qqqXkpzq
         yjSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797708095; x=1798312895;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x0F3QsUYjMkKkFHxfeVu18cPrDUW5Ivm2mQdOB+FRwk=;
        b=WjExD1UxTcptL7WMavjEOBi/F6wYoTFByw/exLCneXqqOxvzqGRHQngioTwvpBF1Qk
         DvxmTanX+Vzi2yAELThHP15nJtPhsKbNxRLaG1NFMaAUqRJ2B7RNexD/q/6Wp2w7ncgk
         NQo/uzPIAw7pugYi9Sl0UubELxBbC/SHTw5tiFmkRRdOn/eg7Wu29gWsIUuME/F/osVn
         ik2sQEwsngSq83iJo43ib15BFvGgksFIwCfVjYPSQHCN/5PThAbCMVgXSrKWhoOb7jMI
         NPH+5ZHls/9dAsWLkYAH/0jIpJfGdsWtzCJM8vaAvQCytUV7IAeyGf9IduvxOPMSEnzp
         7RDw==
X-Forwarded-Encrypted: i=1; AL+hErEh7m2y2vHcnHw37L78lw4blvTywBamLOdzL7t8cfEaFgfQGiwjYdxd7LTQel1sReeRxsKg9Tu83UmivI2u@vger.kernel.org
X-Gm-Message-State: AB4q+uGqJ1x5Um7QTLHuNW/b4sesVuMC0ojlKTib8FLSwIv8wGT4ZoAJ
	QtRR8UtwjbsfVNJkdUZ8lWm2R+2YJRQP0ieFMSuGOXaETcnYhNHdvC2I
X-Gm-Gg: AZFdTZczfB2gD7z3NHkebeKRxd2V+uTT5AbEPESlxKYAUFturLM7D+raoWCItrjGiGL
	4Xf3f49wwfPB+tVykRVkXzNJbpJPX1D0usWVfxtoUmU3Jm7/y1U2v4YPJ04cAdeLaj2qw0xMqRz
	h7Q0PEKpHySo/BZNDMk04xa2CWEBsgmAEa6plLBAh1MQf6syKukHqXVnnPNGNIA9EyLzpAFsX/1
	rLd1q7UGVupi5s+FhjOlxO3jOYrkyQPHy+HAEdyFOJRlhneDrE2m5igb6w8kDHC3bSeVrOgYT2d
	2GGJ17nAiKSV+48BqFdfBR9UB3GgV4PKz/GbBbcEh3f4NgaNGkoma7KeTEbTVAzKKzsR8wEUovI
	hz7n9yP/eKZh6orJYq2/ly8bvxupwMDLZaaKctnKm4HO2g6svAoCi5DuCbRFuwwNNQjeZuxnjF/
	l26E7ZrZ9QkmcjoMyPLLpRMsAiuv9Zbc+IO9Lrkj80xAjBFqBUl1UcuMNISXBmA1lzPojDDNNMq
	nTpmFhBTSQJ+It8Fhhyv+XhNTJKM4fLguoB00Pr59G2kqzT8E0Ps79k2fufayBo0jhWqfCgAHc6
	A6/Dgh04wqveJ0ZchEwMZ94GzCGOUKBXzwt9g/8NrbzBamz+YdE2eD6NxmiSUpMptTC4Ny5WsFV
	+K5CiX3ZvVmQD2W60xWBLC7n4WwwHUwlQ
X-Received: by 2002:a05:600c:8519:b0:4bb:6b6b:fbaa with SMTP id 5b1f17b1804b1-4bdb28b7e3cmr39909505e9.16.1797708094777;
        Sat, 19 Dec 2026 11:21:34 -0800 (PST)
Received: from localhost (178-84-201-199.dynamic.upc.nl. [178.84.201.199])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb734a072sm18637115e9.8.2026.12.19.11.21.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 11:21:34 -0800 (PST)
From: Amir Goldstein <amir73il@gmail.com>
To: Josef Bacik <josef@toxicpanda.com>
Cc: Miklos Szeredi <miklos@szeredi.hu>,
	Christian Brauner <brauner@kernel.org>,
	linux-unionfs@vger.kernel.org,
	Josef Bacik <josef@bacik.io>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/4] ovl: refuse chown to ids the stashed creds do not map
Date: Sat, 19 Dec 2026 20:21:29 +0100
Message-ID: <20261219192132.26827-2-amir73il@gmail.com>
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

From: Josef Bacik <josef@bacik.io>

With the override_creds mount option, chown() can give a file an owner that
the mount's own credentials don't map.  After that nobody can chmod() or
chown() the file through the mount anymore.

Overlayfs uses its stashed credentials to change files in the upper layer.
With override_creds they can come from a child user namespace, which maps
fewer ids.  But notify_change() only checks the new owner against the user
namespaces of the file systems, and nothing checks it against the
credentials.

Fix by returning -EOVERFLOW for such a uid or gid, like copy up does for a
file that already has one, with a new helper ovl_creds_has_mapping().
Check it before setattr_prepare(), because that can remove the file's
capabilities, and they'd be gone although the chown fails.

Fixes: 539a0879de47 ("ovl: allow to specify override credentials")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Bacik <josef@bacik.io>
Signed-off-by: Amir Goldstein <amir73il@gmail.com>
---
 fs/overlayfs/inode.c     |  6 ++++++
 fs/overlayfs/overlayfs.h | 20 ++++++++++++++++++++
 2 files changed, 26 insertions(+)

diff --git a/fs/overlayfs/inode.c b/fs/overlayfs/inode.c
index 5ebd5fdbaf923..6aede807a5133 100644
--- a/fs/overlayfs/inode.c
+++ b/fs/overlayfs/inode.c
@@ -23,9 +23,15 @@ int ovl_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 {
 	int err;
 	struct ovl_fs *ofs = OVL_FS(dentry->d_sb);
+	struct user_namespace *fs_userns = i_user_ns(d_inode(dentry));
 	bool full_copy_up = false;
 	struct dentry *upperdentry;
 
+	if (!ovl_creds_has_mapping(dentry->d_sb, attr->ia_valid,
+				   from_vfsuid(idmap, fs_userns, attr->ia_vfsuid),
+				   from_vfsgid(idmap, fs_userns, attr->ia_vfsgid)))
+		return -EOVERFLOW;
+
 	err = setattr_prepare(idmap, dentry, attr);
 	if (err)
 		return err;
diff --git a/fs/overlayfs/overlayfs.h b/fs/overlayfs/overlayfs.h
index 646f8ffc40aef..b85be9a7e1adf 100644
--- a/fs/overlayfs/overlayfs.h
+++ b/fs/overlayfs/overlayfs.h
@@ -468,6 +468,26 @@ static inline const struct cred *ovl_creds(struct super_block *sb)
 	return OVL_FS(sb)->creator_cred;
 }
 
+/*
+ * With "override_creds", ovl_creds() may come from a child user namespace
+ * that maps fewer ids than the overlay.  An object given an id that those
+ * creds don't map can't be changed through the overlay afterwards, so refuse
+ * such an id, as copy up does for an existing object.  @ia_valid says which
+ * of @uid (ATTR_UID) and @gid (ATTR_GID) are set.
+ */
+static inline bool ovl_creds_has_mapping(struct super_block *sb,
+					 unsigned int ia_valid,
+					 kuid_t uid, kgid_t gid)
+{
+	struct user_namespace *ns = ovl_creds(sb)->user_ns;
+
+	if ((ia_valid & ATTR_UID) && !kuid_has_mapping(ns, uid))
+		return false;
+	if ((ia_valid & ATTR_GID) && !kgid_has_mapping(ns, gid))
+		return false;
+	return true;
+}
+
 int ovl_can_decode_fh(struct super_block *sb);
 struct dentry *ovl_indexdir(struct super_block *sb);
 bool ovl_index_all(struct super_block *sb);
-- 
2.56.1

