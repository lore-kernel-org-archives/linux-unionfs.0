Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796724494;
	b=tjN7A+GGDcokrVvDdhVtQT4ZmYeI7Mv56P0Oskr/VfVBT1qcqsa3o5Yp9CEmXKk1mTeo
	 nG/BCbXXIlIuBiSV4qM+dRlUWkxf2V6vWCz6GVu3LLyxklohjEAcG0Fh7f4H3En5dRf3T
	 iXom1zGHALZrm6Wb0DFMDrtCvs6b674o3fFST77FNf8bGLvq3EPy8wUgYbjdOEPnG4B9l
	 GpNK5fe8zP+q3nXwrWw0ykEsTwTV4/SeQXUvVwmysGws0ZRckoV37Kb1lHwoybKvQndbU
	 k615XSmlQu6S7+wXejUJ7xgMLDOHrgTysby7s4/U5BVEjcibtdV9CHEI2ez66CuMUbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=j7ngcJwzpleg6b0ysPbHJbq6hWlrRZYAIRZfki6NJEQ=;
	b=4lO2/YyPq60ymZIwQlMSuHSLaFtoQafhT3DNal6fOTtV4ZRpsDQhsfyZEVnjL+kRh/Ii
	 JNwiwJOHad3r3GAOBGoAepPY/Dr36at4x878SaZCGJIh5AU5r1rVmJV0M2P7NRhh++szc
	 otM6ueAp66vqJ15eNE7SpF0HDzHoPGYo1pgAUft6S2HZLLalPk0Ukjfr9+rGCxNBIX4MY
	 fvmBsWGWx9Fr1AsCqGURMM1qaFvU2C/lLC06xBxPY0PW7NVxbnoUhnb4ZOnppDhxB9Lyw
	 +fGW/kKkTu8zI8HYGyPF4VzCNT90HIgyGEjoi4ArG0iAKuuB6+8ydsQ+l0AK7E1oIGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ttCCuCx9;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 326F9606A338
	for <linux-unionfs@vger.kernel.org>; Tue,  8 Dec 2026 10:08:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 326F9606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ttCCuCx9
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so35483555e9.2
        for <linux-unionfs@vger.kernel.org>; Tue, 08 Dec 2026 02:08:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796724492; x=1797329292; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=j7ngcJwzpleg6b0ysPbHJbq6hWlrRZYAIRZfki6NJEQ=;
        b=ttCCuCx9EYB4Yv5oL4vLd/pq0ciPj3vWhIZ9dgZpe0girSBTYc72xiTDw7tAzNL/Ra
         g9/7+mWrtkZPATaIo3dV9gY+oXOBNPtbZdfC6eL3LD+ZqBue345a6TaRJFC8YO4/tB/l
         iLAXLLmiI3inKR3DKz1n4HWyVDneRTdiy0v98dltW38LN1BEws5x7oCGtqqerHur+Qws
         echPjGnOv+kPrP3Us4L6NqI+qXwUJGYwYx/x5xSAuYAmigMsgcRjdmQlofF+LNMLm5d7
         tsIKFKoTIISkUTop66p6ubfVwrVBoVikjcMrwiuYd0hi0FUJtox8qfMlSlgbvZUp5KUl
         Sj9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796724492; x=1797329292;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j7ngcJwzpleg6b0ysPbHJbq6hWlrRZYAIRZfki6NJEQ=;
        b=KGhglC+lKMUV4Df+iOYQ0KUswOyVe6FLQNQEycgnM3ke1o0wSpj2Md47VlVG4sHIj3
         B5PrRWqxVoWQPHv7SvzbETKsyUy4Jj+AzI6xX8umdRno+iAgICofK7oPIkcsNOOJl3oS
         tXymJdUVpLEYGcjNFS961WWZVamrRrL/A4BjrD3cFn87tc3gBFcu+3g2X92M+obLOAdc
         5MRftKT/5Z9DC9eP6gUcWNI5Phgm5sFkbzIeCbkSRUwaWCWAXISSDIuONmoFrJk9MgRQ
         c1QFqChuT8NYr1Gy/aeFn2VzbqhgghUlGeU4nUe2x97y3eVVwk27tODRMtDZe+s/L1mN
         X+iA==
X-Forwarded-Encrypted: i=1; AL+hErGn1qktXCph36MEe8k1wOkhQgTEhGiCjbCgol+GeZxxTs0ETyVAyr+WwBwq8UHEhbHu8ROJjkY8UMf8FEiF@vger.kernel.org
X-Gm-Message-State: APuU4Z8ILTKx7BcOn6F8QSgGrxCgczU7TrID8Me6tIJnVZeIf26X/DKK
	u7vCalgNFb5W9Y+J6tdTe++cXtlisL0a3hRXrVCAV7Wn3LBP0HdmcQ9S
X-Gm-Gg: AZFdTZetXt9sYkFuN7H+z7BMhnQM5CeedZfKLvEWna3ZqhiQHVqZtRYfwiaTeHvnkSD
	VJ9JS9tpMZUWJ0Ft80luHlVTU8UcZxVXKj67xH0NGr1/xhG5aNa/j4El2fPbAtmgQ5Ze+sLFEZ5
	wQ3nz1aFE/WIp0q4MCi+4gVt4hDNrE/+Ak7u3zILbR39om4Ii8MitmiSRctdC9nfe8Roa/AL0Bq
	qb5DXS6USYYJWuPrPlJweolyDeD3p+fNBRGdZI1oZ0dQ0++4lfkCcp39oUcYTshoOqxNl50SgLZ
	EjzbC7qa7ttmyItUzrzsbDA1VEdrzwStVVu6AZEUp6gh5f2jlECC0vYPPKZ9yBUmQ2EL6c9H6+a
	xtpo+rcndYi6rZZHKreAO24a22aX/d/1KWbcmCaTrM1Yu6S2e2A6mWr72kgZDfB9TPvx8kBun6s
	GHxGtgnBOwtD5P08Wmey8dL++OugrpINggIIgEcVcnD6PDPFadQlEPnXYByugpxyz79BN6WrUpG
	iqiNPDf5YnFY5crTxrKOn+SbR/gldwxwUcptFxwsftVPfyhTIvZBSqzWsbnWD992aoY8ls+ebYu
	5byGmHRvvxKmzagfyCEeVdWCBcvMHB09FhGLep/X5/AS0QFmiN3BhNf23FJl6qMOfzWbZO6Q1fQ
	tOQ00fn9Ukd/NZUm5fhkQFsBI6R8E3yFB
X-Received: by 2002:a05:600c:1d15:b0:4bb:7581:2bb9 with SMTP id 5b1f17b1804b1-4bbeb8dd644mr283882205e9.22.1796724492445;
        Tue, 08 Dec 2026 02:08:12 -0800 (PST)
Received: from localhost (178-84-201-199.dynamic.upc.nl. [178.84.201.199])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07c03ab9sm74392895e9.2.2026.12.08.02.08.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:08:11 -0800 (PST)
From: Amir Goldstein <amir73il@gmail.com>
To: Christian Brauner <brauner@kernel.org>
Cc: Miklos Szeredi <miklos@szeredi.hu>,
	Giuseppe Scrivano <giuseppe@scrivano.org>,
	linux-unionfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	=?UTF-8?q?J=C3=A9r=C3=A9my=20Jean?= <Jeremy.Jean@oss.cyber.gouv.fr>
Subject: [PATCH 2/2] selftests: overlayfs: accept equal lower idmaps on same fs
Date: Tue,  8 Dec 2026 11:08:07 +0100
Message-ID: <20261208100808.1221072-3-amir73il@gmail.com>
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

Two lower layers on the same filesystem, which were idmapped by separate
mount_setattr() calls with the same user namespace, have equal idmaps.
Verify that overlayfs accepts them with index=on, as container runtimes
like podman with --userns=auto set up their layers this way.

Cc: Jérémy Jean <Jeremy.Jean@oss.cyber.gouv.fr>
Signed-off-by: Amir Goldstein <amir73il@gmail.com>
---
 .../filesystems/overlayfs/idmapped_mounts.c   | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/tools/testing/selftests/filesystems/overlayfs/idmapped_mounts.c b/tools/testing/selftests/filesystems/overlayfs/idmapped_mounts.c
index 5df42cf3e6883..bff3bc47451d0 100644
--- a/tools/testing/selftests/filesystems/overlayfs/idmapped_mounts.c
+++ b/tools/testing/selftests/filesystems/overlayfs/idmapped_mounts.c
@@ -543,4 +543,52 @@ TEST_F(idmapped_overlay, reject_same_sb_mixed_idmaps)
 	EXPECT_EQ(close(fsfd), 0);
 }
 
+/*
+ * With index=on, same-superblock lower layers may use idmaps with the same
+ * mapping, even if each layer was idmapped by its own mount_setattr() call.
+ */
+TEST_F(idmapped_overlay, same_sb_equal_idmaps)
+{
+	char lower1[PATH_MAX], lower2[PATH_MAX];
+	char upper[PATH_MAX], work[PATH_MAX];
+	int fd_lower1, fd_lower2, fsfd, mfd;
+
+	if (!ovl_supported())
+		SKIP(return, "overlayfs not supported");
+
+	snprintf(lower1, sizeof(lower1), "%s/l", self->base);
+	snprintf(lower2, sizeof(lower2), "%s/l2", self->base);
+	snprintf(upper, sizeof(upper), "%s/u", self->base);
+	snprintf(work, sizeof(work), "%s/w", self->base);
+	ASSERT_EQ(mkdir(lower2, 0755), 0);
+	ASSERT_EQ(chown(lower2, ID_HOST, ID_HOST), 0);
+
+	fd_lower1 = idmapped_layer_fd(lower1, ID_HOST, ID_NS, ID_RANGE);
+	ASSERT_GE(fd_lower1, 0);
+	fd_lower2 = idmapped_layer_fd(lower2, ID_HOST, ID_NS, ID_RANGE);
+	ASSERT_GE(fd_lower2, 0);
+	fsfd = sys_fsopen("overlay", 0);
+	ASSERT_GE(fsfd, 0);
+	ASSERT_EQ(sys_fsconfig(fsfd, FSCONFIG_SET_STRING,
+			       "source", "test", 0), 0);
+	ASSERT_EQ(sys_fsconfig(fsfd, FSCONFIG_SET_STRING,
+			       "upperdir", upper, 0), 0);
+	ASSERT_EQ(sys_fsconfig(fsfd, FSCONFIG_SET_STRING,
+			       "workdir", work, 0), 0);
+	ASSERT_EQ(sys_fsconfig(fsfd, FSCONFIG_SET_STRING,
+			       "index", "on", 0), 0);
+	ASSERT_EQ(sys_fsconfig(fsfd, FSCONFIG_SET_FD,
+			       "lowerdir+", NULL, fd_lower1), 0);
+	ASSERT_EQ(sys_fsconfig(fsfd, FSCONFIG_SET_FD,
+			       "lowerdir+", NULL, fd_lower2), 0);
+
+	ASSERT_EQ(sys_fsconfig(fsfd, FSCONFIG_CMD_CREATE, NULL, NULL, 0), 0);
+	mfd = sys_fsmount(fsfd, FSMOUNT_CLOEXEC, 0);
+	ASSERT_GE(mfd, 0);
+	EXPECT_EQ(close(mfd), 0);
+	EXPECT_EQ(close(fd_lower1), 0);
+	EXPECT_EQ(close(fd_lower2), 0);
+	EXPECT_EQ(close(fsfd), 0);
+}
+
 TEST_HARNESS_MAIN
-- 
2.56.1

