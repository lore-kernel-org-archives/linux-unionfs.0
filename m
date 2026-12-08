Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737375;
	b=B//jmGmY1vQ94i4dcGb5HWm3t+ZURMrjBi2pt9b2+I63t30uzjgGqTRy9/j66HGVC3C5
	 Qr1xXSWZUHFIgHklfCT7HlcuPr50W1yxgpxzOuW38xOSHDhJWOtuvxNgBCGQU2h38CsPp
	 AhojsNqdAPYZJuh1fPRznZ+Lr9qp0qsJjV2ZN7tYgyosJ2jGN48lvYwV7XadzpZeTUCcp
	 eX1FJTn4Ijk/+csQvb2PndTQZeW7VvcuuJ0OK3yMDulptpAOO6rx9YAkOPAwPn3oZmqyM
	 UQrXtKVttlcJtWb4h1d1TIxOWbzvdc0gZgACZv0LnDjRk9Ap30MQ8fr1Uv6KbjpV11A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6G+pO+u2U2yVUbQcNjntcrhvL0BIfEZU44rV1//kpdY=;
	b=QDpVi9ppxA3aRjKCTcUSUtzdsAlF3UMkan3XGNng+QQBn0s4JiaK4GoQ0bcP1HX7nHqk
	 bAzxNUX+ylvIKhEMDHBpy6zFgFiVoB3suACC0OQpUd8quAxHImPug5E//88TrFobF+ebt
	 8ESnNmA8R1FPe8ug6o+MofIfPi1KMNdH5XRgFB/RasWYqhWJhwqGpbtooxz2cD7Yg4TaN
	 KDzeEjpOoywP75cRzGx7oAAVXb/Fe1NLD/vxdlDIVb+8QD6nNJ9eZwvF5vCrUtvk3HKmA
	 T8eEMTmo3Mi2XTNQnHB/tPOlBmegrTMKMWLaMK3uyTYthmhJVqYdRRIiiYbEIO35eUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mocxromD;
	arc=none smtp.remote-ip=74.125.225.73
Received: from mail-wr2-f9.google.com (mail-wr2-f9.google.com [74.125.225.73])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C452606A330
	for <linux-unionfs@vger.kernel.org>; Tue,  8 Dec 2026 13:42:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C452606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mocxromD
Received: by mail-wr2-f9.google.com with SMTP id ffacd0b85a97d-4ae2ab86bd1so1042939f8f.0
        for <linux-unionfs@vger.kernel.org>; Tue, 08 Dec 2026 05:42:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796737374; x=1797342174; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6G+pO+u2U2yVUbQcNjntcrhvL0BIfEZU44rV1//kpdY=;
        b=mocxromDSXsxbHf5DEMSw+qLTGqDQgohtSUGXmY1JlNG40zglOzVwK39WjMj/XBdtm
         briQOJnOPmN73dCNFw/32soJK1232MK2lvChOcLcH2KjWqw+C5hYx13q694ymOopsBTG
         4AIcIgLhPb+2Km4e9J9LN8eTHJ/p/nsoXYA7wKlbycZZ4quZBJQx78FabaTun8kS9F1O
         CaAPEekgwdGvjop7bAGSeyfuFEbFEyib1j7JO58r751SSPGeTtcC5lf9DQYAXrkKEYWL
         yvy+npV+N/wyjDHa4pzJEfWv9GU8Q+hR34QfXMWrXj0GUrSBDEgCIDbTPhrK0uRp7iOL
         1tlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737374; x=1797342174;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6G+pO+u2U2yVUbQcNjntcrhvL0BIfEZU44rV1//kpdY=;
        b=dJFOG8dP6BI59Z55Yrc9K/DNs+ZNxpxEQf/+htRSFdpPzpZNNgoMKRyhyzVgjwQMrL
         r/nMRwsevcXVB6HFpSJMRkb8nrNydyLiOU9Ykuy6VYGteGe7k8ykGa7oC4DyaExe+Fvp
         YDItO4Vy3RpbmWQro5EB4vfzFfsp89bgO31MtQRgocRt1MFrkxluxbGq5d2yqKRSR5NJ
         EgbzyUorz96IrF76W0zpNq4IbnPg1o1o2dm1nA2A+eL6jlrbNVi61LIA1YwEtiI8bRwR
         iSyrQLSBIORgz33MBnNS7B73fJzjrUDkJs1rx3pC9ALET83uA43RdM/akW4Qe4xkMeCy
         Stvg==
X-Forwarded-Encrypted: i=1; AL+hErElP5jFzvW6/egLwn7e3I2xIo0qgxlfdJjMFaWHnnzbzhs9rCPvdLOp+ssq/0BK3iTX+m4pGZU8ubTLJ6LW@vger.kernel.org
X-Gm-Message-State: AB4q+uH/1qZbx426d7uPI0FkMf6ogeLi2S/RH9L/9HWX4UqCSlpXPGsp
	TgDqlG00ugl/Cy7g6uNLT1de5rgTP4nvsY3gOsr7UgoLmbORStGvyTIn
X-Gm-Gg: AZFdTZcT7F9fNhUnc7vCu7MT+udnCZFOhXoIGmEJqzJX2fRDkWp4bkMvGBSPFnPC0BN
	khmz+3XJAYJ/HBMIa9vQKUZLPBe+tfT9ncxipboekgmz4ydCkAZz2uq6BxyPsN/cGOfex26KIi2
	NiPPJUazsREqFJr+XfV7Tm7KLmDxVzP9axDz5HBeSJJMIytbgxVoCoCwl8XsUnA2dF6WDCRILm+
	U7mVdBF2KQU7127//TfEYFmvF6u60X+s0NKXWDhLB8150ojK1vSYICi3Dh4RbdB+HqHtB00sZdv
	W1HN2xI5/xygufEGlfFuYQ3/z5bD/Ck4+qu90lgCSDdNd9stHHdS38Ex2h++BeVbCvlLfn7IyVp
	wIu0CFq/E3A4xGUoUF8Jok308+kP1leGeLSMvGsmHwAV1ozgI+ECefzh7/s/9vlpjefBBT/m4+z
	hzpF+yWUpWG8nKUUHcha6CoZJMg+hKhprDXsSa4HE+BwGESlOVc56H7WQNPfFJe/zpy6rCfzqIW
	x6/xaRpxlU726x6vpeTLSuTIocL8+GYeBos9V1gBxtVe4DLD5chtMFQdt1QaZo5xiqVudB1Idpa
	9hIdqqx99sZ1oeT95iZnzqBCf96B75YKLquEC0n0AiDAshrMj44dtWfc
X-Received: by 2002:a5d:5f8e:0:b0:4a4:14db:233b with SMTP id ffacd0b85a97d-4d1e7b83b1cmr29110311f8f.12.1796737373844;
        Tue, 08 Dec 2026 05:42:53 -0800 (PST)
Received: from barros-lenovo-ideapadloq ([2001:818:ea89:7900:b672:72b5:959d:7309])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfa05sm32133011f8f.35.2026.12.08.05.42.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:42:53 -0800 (PST)
From: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
To: Christian Brauner <brauner@kernel.org>
Cc: Giuseppe Scrivano <giuseppe@scrivano.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Shuah Khan <shuah@kernel.org>,
	Chris Down <chris@chrisdown.name>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	linux-unionfs@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
Subject: [PATCH] selftests/filesystems: expect EIO for missing overlayfs lowerdata
Date: Tue,  8 Dec 2026 13:41:31 +0000
Message-ID: <20261208134131.381639-1-bxrrosbusiness@gmail.com>
X-Mailer: git-send-email 2.56.1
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

fuse_passthrough_overlayfs_metacopy_file sets up an overlayfs metacopy
file whose data in the data-only layer is missing, and expects the
lookup of the data to fail with ENOENT.

Since commit 0d5e729c515f ("ovl: return EIO if the lowerdata is
missing"), overlayfs returns EIO in this case, so that the file does
not look like it does not exist. Both fuse_backing_path() and open()
now fail with EIO, and the test fails on next-20261207:

  pseudo_backing_test.c:714:...:Expected fuse_backing_path(fuse_fd, "/tmp/merged/file", O_PATH) (-5) == -ENOENT (-2)
  pseudo_backing_test.c:717:...:Expected errno (5) == ENOENT (2)

Expect EIO instead.

Fixes: 8fe55494e59a ("selftests/filesystems: add backing file tests for pseudo files")
Signed-off-by: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
---
The two commits come from different trees (0d5e729c515f via overlayfs,
8fe55494e59a via vfs), so the test only fails where both are merged,
as in linux-next. I'm not sure which tree should take this.

Tested with virtme-ng on next-20261207: pseudo_backing_test passes
17/17 (6 skipped).

 tools/testing/selftests/filesystems/pseudo_backing_test.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/filesystems/pseudo_backing_test.c b/tools/testing/selftests/filesystems/pseudo_backing_test.c
index f45bb014a374..5e1ee773e5f5 100644
--- a/tools/testing/selftests/filesystems/pseudo_backing_test.c
+++ b/tools/testing/selftests/filesystems/pseudo_backing_test.c
@@ -712,9 +712,9 @@ TEST(fuse_passthrough_overlayfs_metacopy_file)
 
 	/* Nothing opened the O_PATH file so the data is looked up now. */
 	EXPECT_EQ(fuse_backing_path(fuse_fd, "/tmp/merged/file", O_PATH),
-		  -ENOENT);
+		  -EIO);
 	EXPECT_EQ(open("/tmp/merged/file", O_RDONLY | O_CLOEXEC), -1);
-	EXPECT_EQ(errno, ENOENT);
+	EXPECT_EQ(errno, EIO);
 	EXPECT_EQ(close(fuse_fd), 0);
 }
 
-- 
2.56.1

