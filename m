Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798262637;
	b=ohgeWszW7Q6U+oyRa2sOQN7KhdJIFyQrSUT31Rhrrwd2Nw8axXjPbctmFDTbaVoWu0/s
	 WP4r3U8Xo4VZAIcc2CgrE5Ci2jW57eiSuTkZJ0744iEOgzr63B+JzsdPcq+lKZBh29aSN
	 Jz6xRUby9inXIgkzfqIRtJ/caLc+DAN8wDhE0Kl5w4ygpPqP33V9icumOaCq2SS4DK36S
	 NO4hE6700hTtGNiERP32o9BUsYaHY23CvGdb5G5lC+cm837pmzx9D4sZNEC++qPC7dkgg
	 BweT1/sgqvN+BNBT7tchy9iEvxMT/9IoYAI1JeReiC1myNFZP85peuSpd1B7/kandiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798262637;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dz2DcDKDg91khpYkgGfQnBO7ByTHyabTWnC904sVQKU=;
	b=M52v1U+oEbMu49fE0FR6cmBo9/J23zW7xbFX6fXI0esgLF3vaj66x4tpM6BpSjqgLCdF
	 sv6+th0+KNQFgzJXgJ/MOrvgjmslxJUuXbLyNJRxgaTDveBJHJawxMCFYPIgByIO131zu
	 lw5H02iwYZgIxPrgVrhwDoh66KvnQMymN/E0EGuLR4sN+ZeogkuraA5SvXVi+wT5MsxD+
	 MicfQuqawlIu70ihNXiE4QCtWHRIb0opUyOdQamUQEqmMOP6yrJSqmb1CYCPce5Qyx+i7
	 5gCGNF8EVpKciHGB0O0t6bQI7q4fV5wTp8p2dKSwimlYAhrx+ShzRUdCzyRFrpAdJKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eh1Hgfu8;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 073D8606A31F
	for <linux-unionfs@vger.kernel.org>; Sat, 26 Dec 2026 05:23:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 073D8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eh1Hgfu8
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38aa699ce1cso6552557eec.1
        for <linux-unionfs@vger.kernel.org>; Fri, 25 Dec 2026 21:23:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798262636; x=1798867436; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dz2DcDKDg91khpYkgGfQnBO7ByTHyabTWnC904sVQKU=;
        b=Eh1Hgfu8RlyqfiJYGB24P7Fec3UetOztNVqMypeKKpSHoMSyos+aYItsCAwZvWzlzL
         PkHLD/sARXqbh7DnK8e008OMWmGUcEw3mW4Com7Fxd3DUg0VXSu/VAW8dvRwr9cBUeKB
         UVbP/FeWAqimKXDAl2jVAt/67WisP9KB0HyBztr39pvOO6R253wXTAB4x6jqOaBbtzBm
         lNnpWIIHSwhyBIIsN3p715NtYkT2/RsNyHfaTY2tEkQVKwjAbbVg1PEPDBGRlUroRm2N
         Ky3WhZJm6sJ2Oaoio6ccaYqisPfeVV3YRnbOReONhCp4LjYDYXvWcxRiR1KCZ6bdXlrC
         YEsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798262636; x=1798867436;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dz2DcDKDg91khpYkgGfQnBO7ByTHyabTWnC904sVQKU=;
        b=yHxwDrTG/1iYnOdE2eCcLpMv0qEGK/TfS+k3Om44Fta/e58Xeb46j+HUYCJkmt3Gxb
         AHAFSQYZozWJ8O/xbKtvb4n3xl9V9+0C+Gt7TDqq1qiVaMw+4vAh9XObZAc4arZVzij3
         aAuh0Chbv01yNwzLnkJ3dLdwdTZh1LKqWso7Yq6NeU+osWNAmui7cCtsPzwfl5P1scez
         dLEJCWOVnjJPRx6IA7aYBCZzMftXaSo3axhwzRMalNHSZ+E16lL+uTnVXHqH/xlEWkb6
         qbJofmAnsOSJRpOvAfYYxKKLQ/mpUREorxFRktYb3p3gOm/B60YmysJgc55VdrrbLxKl
         XMKA==
X-Forwarded-Encrypted: i=1; AL+hErFXe9xIwYeyhuygTDBeOqL68XkR84pZ+aIo0tGg5ewlQD5inuRKMLdSJNScrBF7VlajO/SvnT5RmKPSZi6K@vger.kernel.org
X-Gm-Message-State: AB4q+uFHLAB/TxE5og59ICmgBhGpOzXYpLSFRb18bkGOEc6Xkn3CgWfl
	SuLHNZcjguxR9YtMe4rGKcO5jDUUxycVyYTeHVzTsgwPvwYMhUemyC1HD4SOnyA6K/MlvA==
X-Gm-Gg: AZFdTZeMOHgtdGEqIb/n5nQ0XYOok695gTfjIhpCSsKDVIPLvSbeNPTeQ0zI1toJjbn
	M3djxmldoJ617aImAx1X7rNPbvnyjN53YKK0nAHcQJMh8i5p6nhj4w676yB8uzLRdfqwGgtqRbV
	od3IHdqMfyIiGP6QPS/LcrgcnmZwlDK0mMXktqm8M1+ll/xbcXVisoxnzSBR5uRCCycGzvo4dgk
	k4UT6FB/2um1evKrs+VFzY3rulneS8LgujEt2o7OwF6tNGt8ccNrFf/NdU5tNsPL1ODrut6AnRW
	EUHdYNSP9nofy7H4eyaJpTgeeWixTcl1vMJb27mCLq+gL6NpIw0gU8K7r1aGwtqgbfd55B6AJLu
	bzTkHVLpon7Dfdt/2vpnnrDs7jj2Qb7W6VUDF3evmT7LgwDQlPhkrpPCyxVIxB44i7Il3C7YuN4
	P3JEyptPMzD4FBeWdgFmBA7bj3Ns1d7LnFksEhQ1SZE2ifsi/H260VqtUHV5z3b9UkZNCl9riEw
	bkFmdQTDwSEATGMcoMXOQ0gMFaruGYwlRbIHuN4MwiGJMf3LKl+F3rXDHkbIhVgTFfmMq8wANy6
	yrtVl5vCoXnM5S23/IjtWXObFOunPTpnH0RAjkA1tiaWpPp3rU/eHxQNSdJVi1nZToe6/ml2WRH
	7zygiXl++05A=
X-Received: by 2002:a05:693c:41cb:20b0:38d:2963:b845 with SMTP id 5a478bee46e88-38d2963bdafmr4850755eec.31.1798262635926;
        Fri, 25 Dec 2026 21:23:55 -0800 (PST)
Received: from localhost.localdomain (104.194.92.52.16clouds.com. [104.194.92.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm53643896c88.2.2026.12.25.21.23.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 21:23:55 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: linux-kselftest@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	shuah@kernel.org,
	miklos@szeredi.hu,
	amir73il@gmail.com
Cc: josef@bacik.io
Subject: [PATCH] selftests/ovl: test readdir on an idmapped overlay
Date: Sat, 26 Dec 2026 05:23:52 +0000
Message-ID: <20261226052352.212691-1-xqjun0315@gmail.com>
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

Reading a directory does not require search permission.  On an
idmapped overlay, however, readdir could silently omit a copied-up
file from a merged directory.  The internal lookup to get the inode
number checked search permission using the reader's mount idmap and
failed when the directory owner was unmapped.

Copy up a file before applying the idmap, then check that readdir
lists it even though the reader cannot search the directory.

Made with an AI coding assistant, reviewed by the submitter.

Link: https://lore.kernel.org/r/20261217-b4-ovl-fixes-v1-3-96b0ddbee4fc@bacik.io
Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
Tested idmapped_mounts on x86-64 under QEMU:

  mainline (19ccdec18fd3):             8/9 passed
  mainline + 99034f3aaca5 alone:       9/9 passed
  linux-next (742bc5bf1c12):           9/9 passed

Only idmapped_overlay.readdir failed on mainline.  The kernel logged:
  overlayfs: failed to look up (file) for ino (-13)

 .../filesystems/overlayfs/idmapped_mounts.c   | 47 +++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/tools/testing/selftests/filesystems/overlayfs/idmapped_mounts.c b/tools/testing/selftests/filesystems/overlayfs/idmapped_mounts.c
index bff3bc474..e0b9301fa 100644
--- a/tools/testing/selftests/filesystems/overlayfs/idmapped_mounts.c
+++ b/tools/testing/selftests/filesystems/overlayfs/idmapped_mounts.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0
 #define _GNU_SOURCE
 
+#include <dirent.h>
 #include <fcntl.h>
 #include <limits.h>
 #include <sched.h>
@@ -283,6 +284,52 @@ TEST_F(idmapped_overlay, getattr)
 	EXPECT_EQ(close(ovl), 0);
 }
 
+TEST_F(idmapped_overlay, readdir)
+{
+	char path[PATH_MAX];
+	struct dirent *de;
+	bool found = false;
+	DIR *dir;
+	int ovl;
+
+	if (!ovl_supported())
+		SKIP(return, "overlayfs not supported");
+
+	/*
+	 * Leave the upper directory owner outside the idmap so the reader
+	 * can read the directory but cannot search it.
+	 */
+	snprintf(path, sizeof(path), "%s/u", self->base);
+	ASSERT_EQ(chown(path, 0, 0), 0);
+	ASSERT_EQ(chmod(path, 0744), 0);
+	snprintf(path, sizeof(path), "%s/l/file", self->base);
+	ASSERT_EQ(mknod(path, S_IFREG | 0644, 0), 0);
+
+	ovl = ovl_mount(self->base, false);
+	ASSERT_GE(ovl, 0);
+	/*
+	 * Change the mode while we can still look up the file.  Copy-up
+	 * makes the directory impure, so readdir looks up the copied-up
+	 * file to get its inode number.
+	 */
+	ASSERT_EQ(fchmodat(ovl, "file", 0600, 0), 0);
+	ASSERT_EQ(ovl_idmap(ovl), 0);
+
+	/* Reopen the mount fd, as even looking up "." needs search permission. */
+	snprintf(path, sizeof(path), "/proc/self/fd/%d", ovl);
+	dir = opendir(path);
+	ASSERT_NE(dir, NULL);
+	errno = 0;
+	while ((de = readdir(dir))) {
+		if (!strcmp(de->d_name, "file"))
+			found = true;
+	}
+	EXPECT_EQ(errno, 0);
+	EXPECT_TRUE(found);
+	EXPECT_EQ(closedir(dir), 0);
+	EXPECT_EQ(close(ovl), 0);
+}
+
 /*
  * Every creation path initializes the new owner through the mount idmap:
  * created as caller id ID_NS, stored on the upper layer as overlay-final
-- 
2.47.3

