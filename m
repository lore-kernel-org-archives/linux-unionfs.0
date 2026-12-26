Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798260987;
	b=SNRh3P/tz5S1sez6Q6zQimzgMa638Zvg1chHiG+iLkq5vMJ6AEb8i5kgb2eTqNxDe6Du
	 pkPfZf5IM1MhcBkhpgSr5xbrnAd6evUPOysU7CdcbKw/LaPmcs2Q8VOrmpfkayYxTxVd8
	 mpftFFIS+I7sNY7a3t5fleDRmQpPxZjDTtwB7qU913NBshzsukLJQB6wqSQuAewj0Ljcl
	 B1+T8pp6BLfZvh2QzeJ3sVlPaV4+FLvAHnxLTqHXuKVeto0bqMKU1G5SDnoEYKpObX6Zr
	 Vq6Cb/fqFtW9uYrYDv8dW+7w5WJB8luKHFlbwKFCA2PkBlHtgFV2GAooBhdAPzBWDvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798260987;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gkEE5NjjZs1T2AkN/IiARpqHkEEIghFG65plUIhxNUY=;
	b=Df9PlKxM1Pxoi9TSKtY05sNB64r5bIYvPavt5iikRSmJqpZ5xQ8554Njp4vgJphcdeus
	 u7FlE/j+0sXB2LdScrFpQaWd6v8FyR2nISNf71SrPs4DEbEwo8oApfOEetfJYPOOCUs0j
	 hFiZAGGnE8+XFPXCHTgsy4Xfvhco3kzUo/NWJJ19N2BVXHPAt0UqWCgxvaMejwbhmiZD+
	 aRVf1p1GlZNOUMRBXhYYZIgY6K1Xowo+mNDrZ0EaW47rLljmvkpOMGMWjvEL6PYjr6YA/
	 +zbHiRLGHMBCF484+nF+VHbNQVS/tnd6KIIuUeOqd/g1wO3trc5h0JL/jx2OY3OZEag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v4inhX0H;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27F7A606A32A
	for <linux-unionfs@vger.kernel.org>; Sat, 26 Dec 2026 04:56:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27F7A606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v4inhX0H
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1aefd1bf74aso3686321c88.1
        for <linux-unionfs@vger.kernel.org>; Fri, 25 Dec 2026 20:56:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798260986; x=1798865786; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gkEE5NjjZs1T2AkN/IiARpqHkEEIghFG65plUIhxNUY=;
        b=v4inhX0H/sMH+Z3MmstmfkowXZGlS6QwPK3rEdBA3r7wpwlYoWVyfZC7Pwp4TVyvYo
         wlLuFH9QN9jtMVaobP9+br2Eqg3oVcJPh4SDFGtYsDxm/sZJO79wTr1nDcutdgsp7XJ7
         ASZka/Y7scHgU0T5sml8eM4w5ZTHqzpmxR/TFeewH+sOrYaZdL5uyVGou7v9et6Ap4im
         ELDehzSjVd+dKzcK1mfZKG0KokhGhLNUSkFvjVxbI3H721vqL3ZNkK1BMhmzvynmb5c8
         L+4sw27OdJaJvbjvtsGuqZCTgCP5f4OOneB61mzBJDhafKoY1wb7UorrXFfrucpW8Ztb
         FjBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798260986; x=1798865786;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gkEE5NjjZs1T2AkN/IiARpqHkEEIghFG65plUIhxNUY=;
        b=I1NIHj3AoMioin4pTuNzBmDoBKRpBMXCTk0B5UkcQJ7vLSDZ0PbyacLcZMpFuWFug3
         i+R1MedK+HP9F5vyo/+QMRNcev9GERc0CnhUuonSupEuzH3z+r6EVNToqHrGJHz/QxKC
         0KCtwWb+hBC4YmavqIa+Ncp5jKpzf7GXKwp3iaJG5G3DEwrLu57HahUapuZsMneauYFP
         pCyavSgufMpXqekz3BUAnIF9dj3Sl8dXoLhrfmdAdcdUzC+KfrhKUc1uN0zil1vvYYM9
         VExw3oDuB1ZOoX5FXDWNXABAPV7RF+1zVYOULxv3uABJflCZdSbTI6IiqajPCNQUWNs7
         92oQ==
X-Forwarded-Encrypted: i=1; AL+hErHPPi90VVu/PeSUI35v8j19OUnVHkAu7BRnvTlL3x7Fy/AfJ4k53nAgQnC8b0u/Gq2zgyVTtopdTwUdVrIY@vger.kernel.org
X-Gm-Message-State: AB4q+uFd/Q1Ji4+daWvEU0/5llZYb/+ZJHMgZ/lpjM+rndpFoYRY2cTK
	o+9ufPtscsMt1IG3sMVW9izL/nAgfT641YORvDrF9wzbK5i2+/Ekanxe
X-Gm-Gg: AZFdTZdSikZEIzlUdKsyN77iWWCCNK0Cku+WFz+WbRsjJQLa2rd8BgDdQgMiqG8Lxi1
	tIgZCxZ6EVjh2QVbHxdQuPE0Igh6+FE84d1bQpGrmjUM/RHEKSvWLWkhWMHc2+68GyscidI4DcI
	4SZEQoG3hRDtUmrvqF+/WRX/ziKcOJuqajfx/K8XBoeSp3KYMIedrYt+JSebuGJjrTO27zSXA9J
	xy7G1ChKUkBbS1X3zBShwtlI6bu0qltRvnC89nEfUZDwr8xSJJszebMwGYEwyayhvuffJ5CRcB3
	g/0Gvxgkk35uRqAJ1u7Q6BNombcFBWoqjth4JcaN7hLFiCLcjGnKHhnFCIDGZY4Kc5e7xIyhcn3
	kuFiqxQcrafsIbr85aAeMcmmIe+qWoDvrYYDIgMGd42rC36NjL1zIWA2T4r8D0LwscxxpkeghgF
	a4dpz1iZFx2iF1uwla56W2Cm6xGaHxORoietfIDPTw3RkuIk6hsFisWCNnJ+vm67YMGKL2ZuZIF
	0QD9pLW0jBPkGw/IRIESEqan+bd9acs0PndLnZL6nR6ZQ263ukQL4+qqCat8yyhZkaJi7un+3Zb
	AvjPu+3hkaKlY80JK6hrn3aZdl7tQ4GrpI2fHCubywclZyqeE2EQi+PlHwVO0QRWgSIM5ambf+Y
	p1+aX5TyPuf8=
X-Received: by 2002:a05:701a:cc17:20b0:1b6:161f:b010 with SMTP id a92af1059eb24-1c8b7525622mr14879206c88.12.1798260986010;
        Fri, 25 Dec 2026 20:56:26 -0800 (PST)
Received: from localhost.localdomain (104.194.92.52.16clouds.com. [104.194.92.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm63681904c88.1.2026.12.25.20.56.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 20:56:25 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: linux-kselftest@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	shuah@kernel.org,
	miklos@szeredi.hu,
	amir73il@gmail.com
Cc: brauner@kernel.org
Subject: [PATCH] selftests/ovl: reopen a file handle across idmapped mounts
Date: Sat, 26 Dec 2026 04:56:22 +0000
Message-ID: <20261226045622.122904-1-xqjun0315@gmail.com>
X-Mailer: git-send-email 2.47.3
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

The lookup in name_to_handle_at() can leave a cached overlay dentry
for open_by_handle_at() to find. In that case the test never exercises
ovl_obtain_alias().

Unmount the overlay after the first open and mount it again with the
same layers and idmapping. Reopen the original handle before looking
up the file by name and check that the uid and gid are still mapped
correctly.

Made with an AI coding assistant, reviewed by the submitter.

Link: https://lore.kernel.org/r/CAOQ4uxjPmHrfkHx55dDcFTkfoCD3s=AvBjg2b-4hOCd26g-bjQ@mail.gmail.com
Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
All eight idmapped_mounts tests passed on x86-64 under QEMU on mainline
(19ccdec18fd3) and linux-next (742bc5bf1c12).

On mainline, a QEMU execution trace showed the first open taking the
d_find_any_alias() path and the second reaching d_obtain_alias() via
the inlined ovl_obtain_alias().

 .../filesystems/overlayfs/idmapped_mounts.c   | 53 ++++++++++---------
 1 file changed, 29 insertions(+), 24 deletions(-)

diff --git a/tools/testing/selftests/filesystems/overlayfs/idmapped_mounts.c b/tools/testing/selftests/filesystems/overlayfs/idmapped_mounts.c
index bff3bc474..3dcae5c2f 100644
--- a/tools/testing/selftests/filesystems/overlayfs/idmapped_mounts.c
+++ b/tools/testing/selftests/filesystems/overlayfs/idmapped_mounts.c
@@ -7,4 +7,5 @@
 #include <stdio.h>
 #include <unistd.h>
+#include <sys/mount.h>
 #include <sys/stat.h>
 #include <sys/syscall.h>
@@ -469,32 +470,36 @@ TEST_F(idmapped_overlay, nfs_export_handles)
 	ASSERT_EQ(chown(path, ID_HOST + 7, ID_HOST + 7), 0);
 
-	/* nfs_export=on gives decodable overlay file handles. */
-	ovl = ovl_mount(self->base, true);
-	if (ovl < 0)
-		SKIP(return, "overlayfs nfs_export not supported");
-	ASSERT_EQ(ovl_idmap(ovl), 0);
-
-	/* Attach the idmapped mount so handles can be resolved against it. */
 	snprintf(mnt, sizeof(mnt), "%s/mnt", self->base);
 	ASSERT_EQ(mkdir(mnt, 0755), 0);
-	ASSERT_EQ(sys_move_mount(ovl, "", AT_FDCWD, mnt,
-				 MOVE_MOUNT_F_EMPTY_PATH), 0);
-
 	snprintf(path, sizeof(path), "%s/file", mnt);
-	fh->handle_bytes = MAX_HANDLE_SZ;
-	ASSERT_EQ(name_to_handle_at(AT_FDCWD, path, fh, &mount_id, 0), 0);
-
-	mfd = open(mnt, O_RDONLY | O_DIRECTORY);
-	ASSERT_GE(mfd, 0);
-	fd = open_by_handle_at(mfd, fh, O_RDONLY);
-	EXPECT_EQ(close(mfd), 0);
-	ASSERT_GE(fd, 0);
 
-	ASSERT_EQ(fstat(fd, &st), 0);
-	EXPECT_EQ(st.st_uid, ID_NS + 7);
-	EXPECT_EQ(st.st_gid, ID_NS + 7);
-
-	EXPECT_EQ(close(fd), 0);
-	EXPECT_EQ(close(ovl), 0);
+	/* On the second mount, decode the handle without a cached alias. */
+	for (int i = 0; i < 2; i++) {
+		ovl = ovl_mount(self->base, true);
+		if (!i && ovl < 0)
+			SKIP(return, "overlayfs nfs_export not supported");
+		ASSERT_GE(ovl, 0);
+		ASSERT_EQ(ovl_idmap(ovl), 0);
+		ASSERT_EQ(sys_move_mount(ovl, "", AT_FDCWD, mnt,
+					 MOVE_MOUNT_F_EMPTY_PATH), 0);
+		ASSERT_EQ(close(ovl), 0);
+
+		if (!i) {
+			fh->handle_bytes = MAX_HANDLE_SZ;
+			ASSERT_EQ(name_to_handle_at(AT_FDCWD, path, fh,
+						    &mount_id, 0), 0);
+		}
+
+		mfd = open(mnt, O_RDONLY | O_DIRECTORY);
+		ASSERT_GE(mfd, 0);
+		fd = open_by_handle_at(mfd, fh, O_RDONLY);
+		EXPECT_EQ(close(mfd), 0);
+		ASSERT_GE(fd, 0);
+		ASSERT_EQ(fstat(fd, &st), 0);
+		EXPECT_EQ(st.st_uid, ID_NS + 7);
+		EXPECT_EQ(st.st_gid, ID_NS + 7);
+		EXPECT_EQ(close(fd), 0);
+		ASSERT_EQ(umount(mnt), 0);
+	}
 }
 
-- 
2.47.3

