Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796724493;
	b=wJB0Ovswv+Xvg8ZCuQW9JyBthUIpZEfiUB+LWtNnqe7qx1+SNZ39io1idZOCmMbyigHw
	 XApSZuOYl3a+K4HChSrikhCTQP4VlNPE+0VMSX4l2Dp5uIeX7vRmgEMmrZFUBRNs2c+wB
	 TU1w73N80+p1HIFVvlmhdRILi70Vj5y4Zkj+BRkwiH4ecANRaDLqsLH4cmVgKWZ5/Nyfi
	 eoaLEXA+M6fWqOx+ckSLTKoKLTr+JMK8DSsvJLpFMZgCKLKGTYVYqtl7FtnaddMeqmc8d
	 zAWDWhzmxHXbZkBiMl2RJUyDDPfCsT3iu4OioVH36UtSQKHnkPdFcZ7i6G8urekNWDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=g9aSzqNZpzaylmq94kdO4YRu4iieG+8aZBl3mXbMmxs=;
	b=zsMzh7Bp2l1hbLEIqBb8RRGwdCfuSAu8fU61AMYpH7KEXEnI/Uhg+22U+sijtPuf/ERv
	 Fh2Xzfdf1vP1dfW+ZadWljXP+fbOyS++k/JCPTa78Vb4kGTRSWMj+na73W9wCkgd843fv
	 XhRoQH4P9rQi+edNbNo/UlReLt/BvDKyWgfGERsl6UzvJn++feJYD6wwSTfXL96Uj80vy
	 YjVoFtU4MeozTj9xVV+ZxFMRlrDNR7/ilgw6sjr8LgEcw2AxvpZAsgil57c7wL2Z+0VfO
	 kaH91e5aT0s1sFoSjXP9Ye7SQH5NJ05h8YwiIf04THjH/hPwuBF+SQ27+3wTLifenPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uUpigQxM;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F077E606A334
	for <linux-unionfs@vger.kernel.org>; Tue,  8 Dec 2026 10:08:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F077E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uUpigQxM
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-48e09aa5264so2681677f8f.2
        for <linux-unionfs@vger.kernel.org>; Tue, 08 Dec 2026 02:08:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796724491; x=1797329291; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g9aSzqNZpzaylmq94kdO4YRu4iieG+8aZBl3mXbMmxs=;
        b=uUpigQxMurp8mBqbs2mvZxx2cG9+BEINls6uhKRrWeScAgspL22YWh7sSe318jo8Dh
         AGve/3EIS4YqN+FPBSqk05iTpIIvPCpOcokJJug/xTL/GYPvT+qUi7cl3+NJ/PzwOVNq
         8HVLPrjpdsoigM1CS2h30t3U7ke373ZATMtDV2WOBhekPToG4PxGymLKei7wIlMjvIP3
         FV3u6v6NWZxxCwZCEd9GbHsOd88JdkhdL2i+T9wOkbSUAOr2UiW3qbKtnLlkKxHI9bFt
         D8ukKQ1AKSHB+xZ/Q3wH2C7xH4ybz8HcIBdWmzk0qkHK0H6Pw0ZqS2VRYHUAoLd4N9eZ
         BKAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796724491; x=1797329291;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g9aSzqNZpzaylmq94kdO4YRu4iieG+8aZBl3mXbMmxs=;
        b=zEvt5aaZrfOt8YvAXN6S03gFpc7MnoNgmOxwBaAAMGd5T2MNPVzvIwSmVEtBmPlYmy
         y1nfOKAvBDqnSXJt54QxHEiJeHyEPThC3Y7jGGAbkeyWz5jJpSkXq6hEqvffE0IS2raR
         z6+lHS1mt39RWXMVZqraOqTIL75yIQD1nzrUz69LsUaqgpaNB6wrjphUDYW/ptD5dGif
         sD82pVGWgFk3eCIP7fAy+mbxOz4InGjbRhHFR5PFjE+WbHLDbyNBZVE/jYYfUiGVGgD2
         Ydv8BjNK7YlgyrQIWYxjN1XtE1YkRB5DBkoMdD50GgR8ukm9WmSmr7zmDU0+0wTQphY9
         dSaw==
X-Forwarded-Encrypted: i=1; AL+hErEF0l5z7+OT5lgAcuQYxy4xbJ1NBR9lDQeWdRa9cEDGaKIH1YTOA7SjfzQHcjz/u0eTHlnHfWGxGSiiE/c5@vger.kernel.org
X-Gm-Message-State: AB4q+uGpktAsjx1GFtaCdspjd9DnoCbDPGQ8VaZjHMT26ydJMSIUDv53
	5C+3DGlNXrTFfG1jPWA16+/2vcBMKqUsQhpWCSN/PcN9+DTnCgbJEWDZ
X-Gm-Gg: AZFdTZc9Vl+n3Xr6KDuaAIgKif8Kt3ZNxbyQp834IWvvR1Lz9kpfvxJauVhMSGYwbnz
	7usRVx1dvecg4TCKzX+CHteyjPUvRasMGYn3nGJE63frxap4Z7SlE3uEVXwuFadt8gWe+7oumGv
	n5I3pAmmAjCqloT86sWmqEsKc6KKzkWwPp5CH4yFoMe7+YdU5wgfklLmjOqX9ywbCdFt2oNhU86
	rK58FPO3PT0EYXsVAe60pJqV/asMxvQNi+5VzToODVVsgecSEmXlombyGokjkfzw0CMn4GWdR7S
	2+DA/BhKTEA62OqKd6Bil76wK/Eew7eJjo4aJm3HLiVhPFZcc6lsWOslct1xVgqHEwrihSuR209
	QoqsVG92Ur3zuekZOjuRKohCH6tJULtDferzTBxnBC2AM7Qsf8efxn3sGY13T6FR4zDVj0p2r10
	3e3Lod9gx+nUDF/vcME8mFKFAhVoB23QPRTLy9Iv/J8BYlSeoHyyqcLmkYwgHpt8wUUXmm02QHk
	yys5htOCNHLCg8nRW3wDovgzkDv5IhTLCVH2U77R6tyWSUzwaPa5wiGt+s4UsWb/Jkd3ieAoV8u
	xEM0+Yzm3vPvS/50CGih3ROgt/E6OoN3x9V8BVlMPc16HUyod9Q5etK53K28/UzcR4xqYIdtpvg
	3xFsym0cwBmU=
X-Received: by 2002:a05:6000:491e:b0:4ac:a772:6485 with SMTP id ffacd0b85a97d-4d1eb0300fcmr27927669f8f.31.1796724491080;
        Tue, 08 Dec 2026 02:08:11 -0800 (PST)
Received: from localhost (178-84-201-199.dynamic.upc.nl. [178.84.201.199])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dbf82ff3adsm9629980f8f.19.2026.12.08.02.08.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:08:10 -0800 (PST)
From: Amir Goldstein <amir73il@gmail.com>
To: Christian Brauner <brauner@kernel.org>
Cc: Miklos Szeredi <miklos@szeredi.hu>,
	Giuseppe Scrivano <giuseppe@scrivano.org>,
	linux-unionfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	=?UTF-8?q?J=C3=A9r=C3=A9my=20Jean?= <Jeremy.Jean@oss.cyber.gouv.fr>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] ovl: compare lower idmaps by their mappings
Date: Tue,  8 Dec 2026 11:08:06 +0100
Message-ID: <20261208100808.1221072-2-amir73il@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208100808.1221072-1-amir73il@gmail.com>
References: <20261208100808.1221072-1-amir73il@gmail.com>
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With index=on or nfs_export=on, overlayfs fails the mount if two lower
layers on the same filesystem have different idmaps.  It compares the
idmap objects, but every mount_setattr(MOUNT_ATTR_IDMAP) call allocates
a new idmap object, even for the same user namespace.  Container
runtimes, such as podman with --userns=auto, idmap each lower layer
with its own mount_setattr() call, using the same user namespace, so
their mount now fails, although all the layers map the same ids.

Add mnt_idmap_equal(), which compares the uid and gid mappings of two
idmaps, and use it to compare the lower idmaps.

Fixes: 720f40c05b27 ("ovl: reject different lower idmaps on the same fs")
Closes: https://github.com/podman-container-tools/podman/issues/30442
Cc: Jérémy Jean <Jeremy.Jean@oss.cyber.gouv.fr>
Cc: stable@vger.kernel.org
Signed-off-by: Amir Goldstein <amir73il@gmail.com>
---
 fs/mnt_idmapping.c            | 37 +++++++++++++++++++++++++++++++++++
 fs/overlayfs/super.c          |  2 +-
 include/linux/mnt_idmapping.h |  1 +
 3 files changed, 39 insertions(+), 1 deletion(-)

diff --git a/fs/mnt_idmapping.c b/fs/mnt_idmapping.c
index bed57094cef00..70c3ff74933f7 100644
--- a/fs/mnt_idmapping.c
+++ b/fs/mnt_idmapping.c
@@ -340,6 +340,43 @@ void mnt_idmap_put(const struct mnt_idmap *idmap)
 }
 EXPORT_SYMBOL_GPL(mnt_idmap_put);
 
+static bool uid_gid_map_equal(const struct uid_gid_map *a,
+			      const struct uid_gid_map *b)
+{
+	u32 nr_extents = a->nr_extents;
+
+	if (nr_extents != b->nr_extents)
+		return false;
+	if (nr_extents <= UID_GID_MAP_MAX_BASE_EXTENTS)
+		return !memcmp(a->extent, b->extent,
+			       nr_extents * sizeof(a->extent[0]));
+	return !memcmp(a->forward, b->forward,
+		       nr_extents * sizeof(a->forward[0]));
+}
+
+/**
+ * mnt_idmap_equal - check whether two idmappings map the same ids
+ * @a: the first idmapping
+ * @b: the second idmapping
+ *
+ * Each idmapped mount created by mount_setattr() gets its own copy of the
+ * idmapping, so two mounts idmapped with the same user namespace have
+ * different idmapping objects.  Compare the mappings themselves.
+ *
+ * Return: true if @a and @b map the same ids, false otherwise.
+ */
+bool mnt_idmap_equal(const struct mnt_idmap *a, const struct mnt_idmap *b)
+{
+	if (a == b)
+		return true;
+	/* The nop and invalid idmappings have empty maps */
+	if (!is_valid_mnt_idmap(a) || !is_valid_mnt_idmap(b))
+		return false;
+	return uid_gid_map_equal(&a->uid_map, &b->uid_map) &&
+	       uid_gid_map_equal(&a->gid_map, &b->gid_map);
+}
+EXPORT_SYMBOL_GPL(mnt_idmap_equal);
+
 int statmount_mnt_idmap(const struct mnt_idmap *idmap, struct seq_file *seq, bool uid_map)
 {
 	const struct uid_gid_map *map;
diff --git a/fs/overlayfs/super.c b/fs/overlayfs/super.c
index e61aab1999d36..36a9d7e1372b9 100644
--- a/fs/overlayfs/super.c
+++ b/fs/overlayfs/super.c
@@ -1157,7 +1157,7 @@ static int ovl_get_layers(struct super_block *sb, struct ovl_fs *ofs,
 
 			if (!fs->lower_idmap) {
 				fs->lower_idmap = idmap;
-			} else if (fs->lower_idmap != idmap) {
+			} else if (!mnt_idmap_equal(fs->lower_idmap, idmap)) {
 				pr_err("lower layer '%pd2' conflicts with idmap of another lower layer on the same fs, mount with '-o index=off,nfs_export=off' to override.\n",
 				       l->path.dentry);
 				iput(trap);
diff --git a/include/linux/mnt_idmapping.h b/include/linux/mnt_idmapping.h
index 78eeef4c29965..79f159ae20e34 100644
--- a/include/linux/mnt_idmapping.h
+++ b/include/linux/mnt_idmapping.h
@@ -123,6 +123,7 @@ int vfsgid_in_group_p(vfsgid_t vfsgid);
 
 const struct mnt_idmap *mnt_idmap_get(const struct mnt_idmap *idmap);
 void mnt_idmap_put(const struct mnt_idmap *idmap);
+bool mnt_idmap_equal(const struct mnt_idmap *a, const struct mnt_idmap *b);
 
 vfsuid_t make_vfsuid(const struct mnt_idmap *idmap,
 		     struct user_namespace *fs_userns, kuid_t kuid);
-- 
2.56.1

