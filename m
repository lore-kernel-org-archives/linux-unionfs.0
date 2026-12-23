Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009399;
	b=pkJhBmDGG8w24n//JQBKmPJW9w6iB4YJkky0qe3cuh9AR0jCVfgz4vb17MRiXgC4rxsn
	 TsvKbN+/RroKcf+AZJuBiZ17dLVmcp/4vIlJ3Xlnf1pVTAEz913vVwagrdn1Tz54TGg7k
	 ssMgGNuAlK728gnal/lU+dyJMLXnyh/26kC2cNt6cVSzLeEAH6+JLYiN2u2cXM6ANgX8E
	 NgZbvRguKzSxrwFKBbHWtI/Hkfa+0j2NLiOOZ5cDKEMfC1aZFjYvLBDbjciuYUyMj+ia8
	 0JwJJYMu9KJZhQxm2B9Va8V3wyD7DJKXMb/Gd38uLy6wBRrnduBpTrpL0Vt0N4X2qcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009399;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=iR8bR3SddE4g7ddTHaKkVFGQbptz1Ei86P+Y4fFTodk=;
	b=o1a1omvDHxDik/ssl3LBVNJM1pVtI3z1HXSpOdVIcaeDXHML7zUgvdqs17hscc47HDSY
	 GzmTABxeRTiHj7qoKt5YI+9sJVO6DbK948qdrTfEXheniFieyyis91QGlgvlrbW/UsNm+
	 yrI4X76zG+J1wElbLWW/oaEDF7MyyXyNAr67JuVaJLcEAU+wjHvWmuroKIQKmRIrPLvOf
	 MqykbTCD7Ggo3F3chtUe9Y26RDqUBM1KBIOiAwcBuBd8vLPlW1q80YX3lc9yD7lWxc/Hy
	 YJPvZIbZzd+pylK8tNQrWUozZusFoWyxZi5iil8tWgSyT6U7sQuZ0AMk2UFJD7CdS0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AOasRmGs;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEEE2606A690;
	Wed, 23 Dec 2026 07:03:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEEE2606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=AOasRmGs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=iR
	8bR3SddE4g7ddTHaKkVFGQbptz1Ei86P+Y4fFTodk=; b=AOasRmGsLgcUSa6sy+
	XRjb28Xp+Y39QC5svqrAsMKxvuhZzdbsFWg2Y52/58oacTxSnuLpHub0CWC3gE7o
	neQZ8cUWbmhVWo4ZWRcSazjtQI4M9KcTQiOvzpeO83s94UQCTQpAUFk7phaV08WV
	MBnL5a7TyZDgOYCwyD4Y8IyIE=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wDnLyMrcitr8FdIRw--.56271S2;
	Wed, 23 Dec 2026 15:03:07 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: fstests@vger.kernel.org
Cc: amir73il@gmail.com,
	ebiggers@kernel.org,
	linux-unionfs@vger.kernel.org
Subject: [PATCH] overlay/118: test writes through open immutable files
Date: Wed, 23 Dec 2026 07:03:07 +0000
Message-Id: <20261223070307.727962-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wDnLyMrcitr8FdIRw--.56271S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7WFyxGrWDXFykXFyDtr4fKrg_yoW8Zw4kpa
	4rCa4Yqr4ft3WxZFZxG3WxX3WfCr4kuF13Zrn2qr98ZFW8Ga10yayagrW5J3Z7JF42gw1Y
	v3yvqFyDKr1UCwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07je-eOUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbCzwtMWmsrcisTpwAA3-

Add a regression test for an overlayfs file opened writable before
chattr +i. After setting the immutable flag through the overlay mount, the
test writes through the existing descriptor and checks that the operation is
rejected and the file contents are unchanged.
Signed-off-by: Shawn Shao <shawnq1@163.com>

---
Tested: bash -n tests/overlay/118 passed. The same pre-opened-descriptor
write path was exercised by the patched-kernel QEMU reproducer.

 tests/overlay/118     | 50 ++++++++++++++++++++++++++++++++++++++++++++++++++
 tests/overlay/118.out |  2 ++
 2 files changed, 52 insertions(+)

diff --git a/tests/overlay/118 b/tests/overlay/118
new file mode 100755
index 0000000..2065f47
--- /dev/null
+++ b/tests/overlay/118
@@ -0,0 +1,50 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# FS QA Test 118
+#
+# An overlayfs file opened before chattr +i must reject writes through that fd.
+#
+. ./common/preamble
+_begin_fstest auto quick perms
+
+_cleanup()
+{
+	cd /
+	exec 3>&- 2>/dev/null
+	if [ -n "$testfile" ]; then
+		$CHATTR_PROG -i "$testfile" > /dev/null 2>&1
+	fi
+	rm -f $tmp.*
+}
+
+. ./common/filter
+
+_require_scratch
+_require_chattr i
+
+_scratch_mkfs
+
+lowerdir=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
+mkdir -p "$lowerdir"
+printf 'original' > "$lowerdir/testfile"
+
+_scratch_mount
+testfile=$SCRATCH_MNT/testfile
+
+exec 3<> "$testfile" || _fail "cannot open test file for writing"
+$CHATTR_PROG +i "$testfile" || _fail "cannot set immutable flag"
+
+if printf X >&3 2>/dev/null; then
+	echo "write through an open file succeeded after chattr +i"
+fi
+exec 3>&-
+
+if [ "$(cat "$testfile")" != "original" ]; then
+	echo "write through an open file changed the immutable file"
+fi
+
+$CHATTR_PROG -i "$testfile"
+echo "Silence is golden"
+status=0
+exit
diff --git a/tests/overlay/118.out b/tests/overlay/118.out
new file mode 100644
index 0000000..3daed86
--- /dev/null
+++ b/tests/overlay/118.out
@@ -0,0 +1,2 @@
+QA output created by 118
+Silence is golden

