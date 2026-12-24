Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798114907;
	b=rTCx9P+p471w8jp+oOy3OtqJ1JffL+wh9aPsSR4vRLoR7p+z19iV2T0sSwuBeNSrXVqN
	 b3VnOCyn+ZA9fmQeqexSL+EN3DsoSWjJNXieHekeqS65iXMeKX9WkGERczpai8NhG1d8i
	 PlPlJzZgMiva9N3YBZWdPnLvAoTa9ybpdh7jpiq8rkFUspi0NbIxLYfc3xuLrdGoKxVJt
	 8S1dtyGpTUnl22c5q0YjNIQkKD7g5HibFvhD7xljoCNzrjR4jQbsyUPaax8NpIEaiL5un
	 6QBFuJbGCfeMHJNuOmyAbyCKw1AJ+YMuP/12Aue6IwmP3iZGESYxALHRscZtb39G2lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798114907;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sRVXByB+onutpz53JdBqQgGdsCHQNm6Ki+DsA1VJVWs=;
	b=sl1DVSXsdhQ4FCDIm+G9XcZDAYd3Sdcrd1x2sNBvSO1YU/3gist4UKXtyNFFGpgGyWHk
	 y+Zlk0xPlMf6+FbWc0/G23EihBJNGIAcUFNh/MF0ARHQPMnCWK6oXeBenbZ9kFhnId30V
	 eX7S54L376bAZlRtIwkVdwmX1LIaiglTewrMbdJ/ez/Y8ZOkfQKTb2ESPxSFENdrr+SI3
	 Mz2cYZmsqY86FeXFR65lL2mUfjHclPZNfj1Qtqy94zw8lvk+64XVElIm7K9VU1EozP8p5
	 0/fQsDaU9iYjZXpjlMEJu3m1YaV4pENmK4zldSvGy+0rKtSi1eO2jW7HPCYz1KNJvtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x2wa8Z9a;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DF2E606A320
	for <linux-unionfs@vger.kernel.org>; Thu, 24 Dec 2026 12:21:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DF2E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x2wa8Z9a
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a456f1491so527077eec.1
        for <linux-unionfs@vger.kernel.org>; Thu, 24 Dec 2026 04:21:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798114907; x=1798719707; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sRVXByB+onutpz53JdBqQgGdsCHQNm6Ki+DsA1VJVWs=;
        b=x2wa8Z9atdJu3/C3WKA/Gvqs6wHPGJ5BEJ7Fm2Lcrn1rOMR49mZpoxRiW4KgEfGgPq
         JkgDZLpYVS8IbcHOhqlGRuwwb8MH/dgzP421PeUbB+bkY1dXhNKQVcwQD/J/qZHTYu2E
         lnzysu0N5bq9YrzKli8Kzx221nKy9ECg3TIC6YatZwwydkjj4cg+DoK3xJCvuxySxV+A
         29z4t1c31bmjFfn1JIPiQsNam8rbmrENYtW9j1W0E1y4ifn9Bbm6QnFMLWgzD5500pN0
         aJUh0YSKMxFv2nw9P3ROQBR7ntRn5CDYC45v7jcbdxBiUKBWokiDHYe7KERZ5rcA40B7
         HBdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798114907; x=1798719707;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=sRVXByB+onutpz53JdBqQgGdsCHQNm6Ki+DsA1VJVWs=;
        b=PNUcedB92OzFjVqaqeZRf1fLWrR+F+Ps7tokj+LVrAf4GiZgRxOfeGIujFDlrB14Gd
         hwy6A8xrDTeprIGlr3MxfpTKR4dmfbspDkEjhq58Mod2BTRI4FwEmUICjUVs5fn9EuCl
         wffOexzE4+GKQqk2CmCgLzmB146p4scoMCTw3RI+amQWoEelJMQpq5jXig6wR6MwMdbw
         WhCHIQHOb4YlCW2qoK7eJugCIr5645QOn/B0TGJeKex4eMg7sbJ/cl1ZVcgpa2V0CSb1
         HNkWQ/bF3Mtx7cK1CUSZENNL+1NklRA9dN8AvFpupiJQHB0zulFSk+TJXuaMRHO3gFKH
         AFrg==
X-Forwarded-Encrypted: i=1; AL+hErHbkUzb0kDVoaeE1hx7jR6DYxZcUBpfTbSFsgTQE8LlefdnIWDsxnUsCYuUg5RoPu6xErxh6Q2pgVcFKeO3@vger.kernel.org
X-Gm-Message-State: AB4q+uHrpZXtCos+NQxUQDIrqBv32Csrnt5G3wXRaHgAsbAqr34FHV3t
	9J1uTLFFB03fEu8rkdj/cv+trcH+yS72zO8eWgda1W6JQp1oZy15Rx6W
X-Gm-Gg: AZFdTZddwRERhlPN0/zB9MNQUeVS1cWHhHeTb1WojQ0lC1Afpodk9fENtfLeUUPOe8r
	xpvbv+UmC2GWxo6OcXlh3BU+45v5tP3WvXqSigUN9qTVxOv3CVvLW+AO5+hCgkS7VLRdLkUFFjV
	X3UxB32kfTojAk2g5FdKKP/HrBCd0cYCV3OSFwleEXfrkPNPvKWrynKBTVOFTlVjOgjHGlk7g10
	pmemyySBudtHVY449sjAeXkDSTVpB0rJp9goA8cwQRr1hixP1uynEG89AJY8uI4epM5veGvKW6/
	N2BSDXBBrQPsZhoscK9n9fR3xx/bd1bGbIuH6VkG1kfXoZDgJESUKluxY1x6o+/twUKuUQOaAxF
	TLImGzKoeD2ixcBtyOiMaEVE6mZlKFRbi+K2ifLs+SgUZ9EMEP1YkLeHaY/sMnQtX/mjbpQzlcl
	oXs+TLEXAbwYbvxbiUT6D2a+pqxGFIWxxgYyqI0kpOWaiB8Kfq50GdzPB3YwqtUgZw3lsw+jR3S
	bWOvX7rRIIzvAdIsTREVme38lfhqMbnyLhb6B7C2L8zC5vRtnqVd+X1svT+jIwYk5s2JtuligwO
	jA6wOXd9ZxMwc5/L91tgjjeko7mwasHdICm1sQo4m8TKWvDNzxsDK5YarEvVHe1Zl7sQCRTErhB
	SsGofbg6b4L4=
X-Received: by 2002:a05:7300:507:b0:38a:cbdb:3693 with SMTP id 5a478bee46e88-38b277f5350mr12831258eec.27.1798114906377;
        Thu, 24 Dec 2026 04:21:46 -0800 (PST)
Received: from localhost.localdomain (104.194.92.52.16clouds.com. [104.194.92.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm6719538eec.12.2026.12.24.04.21.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 04:21:46 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: linux-kselftest@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	shuah@kernel.org,
	miklos@szeredi.hu,
	amir73il@gmail.com
Subject: [PATCH] selftests/ovl: test RWF_NOAPPEND on an O_APPEND file
Date: Thu, 24 Dec 2026 12:21:42 +0000
Message-ID: <20261224122142.969434-1-xqjun0315@gmail.com>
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

Before commit afa735786a89 ("backing-file: pass RWF_NOAPPEND to
synchronous writes"), overlayfs could append data even though
pwritev2() returned success. The synchronous write to the backing
file lost RWF_NOAPPEND, so O_APPEND took effect again.

Check that a write with RWF_NOAPPEND overwrites the middle byte of a
three-byte file without extending it. A second positional write on the
same descriptor without RWF_NOAPPEND should still append.

Probe RWF_NOAPPEND on tmpfs when creating the upper file so that a
failure on overlayfs does not turn into a skip.

Made with an AI coding assistant, reviewed by the submitter.

Link: https://lore.kernel.org/r/20261101123440.3184069-1-amir73il@gmail.com
Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
Tested on x86-64 under QEMU on mainline (19ccdec18fd3) and linux-next
(742bc5bf1c12). The test also passed on mainline with redirect_dir
and metacopy enabled by default.

With afa735786a89 reverted on mainline, pwritev2() returned 1 but
pread() returned four bytes instead of three, as expected.

 .../filesystems/overlayfs/.gitignore          |  1 +
 .../selftests/filesystems/overlayfs/Makefile  |  1 +
 .../filesystems/overlayfs/noappend.c          | 68 +++++++++++++++++++
 3 files changed, 70 insertions(+)
 create mode 100644 tools/testing/selftests/filesystems/overlayfs/noappend.c

diff --git a/tools/testing/selftests/filesystems/overlayfs/.gitignore b/tools/testing/selftests/filesystems/overlayfs/.gitignore
index e1410fee2..9f589f50c 100644
--- a/tools/testing/selftests/filesystems/overlayfs/.gitignore
+++ b/tools/testing/selftests/filesystems/overlayfs/.gitignore
@@ -1,5 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0-only
 dev_in_maps
+noappend
 set_layers_via_fds
 idmapped_mounts
 automount_in_layer
diff --git a/tools/testing/selftests/filesystems/overlayfs/Makefile b/tools/testing/selftests/filesystems/overlayfs/Makefile
index ace75f562..77597d195 100644
--- a/tools/testing/selftests/filesystems/overlayfs/Makefile
+++ b/tools/testing/selftests/filesystems/overlayfs/Makefile
@@ -7,6 +7,7 @@ LDLIBS += -lcap
 LOCAL_HDRS += ../wrappers.h log.h
 
 TEST_GEN_PROGS := dev_in_maps
+TEST_GEN_PROGS += noappend
 TEST_GEN_PROGS += set_layers_via_fds
 TEST_GEN_PROGS += idmapped_mounts
 TEST_GEN_PROGS += automount_in_layer
diff --git a/tools/testing/selftests/filesystems/overlayfs/noappend.c b/tools/testing/selftests/filesystems/overlayfs/noappend.c
new file mode 100644
index 000000000..cad03627d
--- /dev/null
+++ b/tools/testing/selftests/filesystems/overlayfs/noappend.c
@@ -0,0 +1,68 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#define _GNU_SOURCE
+
+#include <errno.h>
+#include <fcntl.h>
+#include <linux/fs.h>
+#include <sched.h>
+#include <sys/mount.h>
+#include <sys/stat.h>
+#include <sys/uio.h>
+#include <unistd.h>
+
+#include "kselftest_harness.h"
+
+TEST(overlay_noappend)
+{
+	struct iovec iov = { .iov_base = "abc", .iov_len = 3 };
+	char buf[5] = {};
+	int fd, ret;
+
+	ret = unshare(CLONE_NEWNS);
+	if (ret && (errno == EPERM || errno == EINVAL))
+		SKIP(return, "Cannot create a mount namespace");
+	ASSERT_EQ(0, ret);
+	ASSERT_EQ(0, mount(NULL, "/", NULL, MS_REC | MS_PRIVATE, NULL));
+	ret = mount("tmpfs", "/tmp", "tmpfs", 0, NULL);
+	if (ret && errno == ENODEV)
+		SKIP(return, "tmpfs is not available");
+	ASSERT_EQ(0, ret);
+	ASSERT_EQ(0, chdir("/tmp"));
+	ASSERT_EQ(0, mkdir("lower", 0755));
+	ASSERT_EQ(0, mkdir("upper", 0755));
+	ASSERT_EQ(0, mkdir("work", 0755));
+	ASSERT_EQ(0, mkdir("merged", 0755));
+
+	/* Probe flag support on tmpfs, not on the overlay under test. */
+	fd = open("upper/file", O_CREAT | O_WRONLY, 0600);
+	ASSERT_GE(fd, 0);
+	ret = pwritev2(fd, &iov, 1, 0, RWF_NOAPPEND);
+	if (ret < 0 && (errno == EOPNOTSUPP || errno == ENOSYS))
+		SKIP(return, "RWF_NOAPPEND is not supported");
+	ASSERT_EQ(3, ret);
+	ASSERT_EQ(0, close(fd));
+
+	ret = mount("overlay", "merged", "overlay", 0,
+		    "lowerdir=lower,upperdir=upper,workdir=work");
+	if (ret && errno == ENODEV)
+		SKIP(return, "overlayfs is not available");
+	ASSERT_EQ(0, ret);
+
+	fd = open("merged/file", O_RDWR | O_APPEND);
+	ASSERT_GE(fd, 0);
+
+	/* Only the first positional write should override O_APPEND. */
+	iov.iov_base = "X";
+	iov.iov_len = 1;
+	ASSERT_EQ(1, pwritev2(fd, &iov, 1, 1, RWF_NOAPPEND));
+	ASSERT_EQ(3, pread(fd, buf, sizeof(buf), 0));
+	ASSERT_STREQ("aXc", buf);
+
+	iov.iov_base = "Y";
+	ASSERT_EQ(1, pwritev2(fd, &iov, 1, 0, 0));
+	ASSERT_EQ(4, pread(fd, buf, sizeof(buf), 0));
+	EXPECT_STREQ("aXcY", buf);
+	close(fd);
+}
+
+TEST_HARNESS_MAIN
-- 
2.47.3

