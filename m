Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798195138;
	b=bnR6BHS/F7yUs0Y+Hq5oQJ2MUDECjLOVVTf65DFvRYWCFYT1sNKgyP3X0kicIfjGVOG2
	 lnbq9y8R8bVQZTlqi8TAs2aEQYRKRddNYEitvFFchUoYobgbiOVRTQKlnbkTXjC2pSoZy
	 iEqgqykEYMkdvbRTUfstT7MzchGfdCWYd1Jgcolju4R1gVji1EsMLJImdUHiQFCrQdT17
	 y1P1hfN42MNCZgvCBZVh5YlebwOTxXvGOrFaZpNrKo1ZElWlGvJwJVQcEdlvuIXgYMFYa
	 6r4kIk8ESUV6yF0nYKMtxO7WR+TGT8SCTYCzJZ8+xHbeoxc/Kh0b6liZOTJQeKxwycA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798195138;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=sp/sWQez6I2fXCEos/FEsbky8iIMTHODQRye8Y1SVXo=;
	b=SC5RKvOWq4P77sEedPj5Br/TUxudc11oIKuSXZaxFbUd/vd4wPfPycB9N215p0w7uZyu
	 JOCrrlhWe1e/tOJRLOK0SA3X+VY4S+s2xyC6oUwDDDa9ywuwZEFwE20wNPCrTX3dhHH6V
	 UsSnSI+gK7L39yW1YyukMmNGvyz3at20EKckjpSYCikOpUS7iP1UYYDYaWgrfgZJK9xJn
	 YrCVIichiXKi5YT7TMrfx7eftoTI1me8W08fY5Us1kUxGTCU3e4XkfIf5Sg0R6fY8+TkU
	 m2YyJ/cECcTZq+OINsTn+oYagxZTmRaRprR7HkSBNqhKHPzSj/JwCjCbhg0iZBb/ZMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WC3qfG+r;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB27D606A31A;
	Fri, 25 Dec 2026 10:38:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB27D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WC3qfG+r
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=sp
	/sWQez6I2fXCEos/FEsbky8iIMTHODQRye8Y1SVXo=; b=WC3qfG+rCr5VzmduNl
	CliZUlO9Tp92R2GwEfAjGaRXEQ3os39FQCmQavO98E9lPjjoBBnr1V7HYFmH6vWv
	grVDlU4FjdWPDX5WUajVn6ig47o2OOYrO4FWqL3vaXIWgYVFik1MeDnhuzCwXhrR
	li0AX4vRrONf+5uY5d7WxERVw=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD33zG5Ry5rF2TCQw--.35146S2;
	Fri, 25 Dec 2026 18:38:50 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: fstests@vger.kernel.org
Cc: amir73il@gmail.com,
	linux-unionfs@vger.kernel.org
Subject: [PATCH v2] overlay/093: test immutable operations through open files
Date: Fri, 25 Dec 2026 10:38:49 +0000
Message-Id: <20261225103849.2552667-1-shawnq1@163.com>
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
X-CM-TRANSID:_____wD33zG5Ry5rF2TCQw--.35146S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxAF1DtF4DJw1DJr4xWF17ZFb_yoWrGr1fp3
	yFg3s0gwnxW3WIqwnxKFZ2vFy5uw4kCF1UZrs2vry3XryUWw4Syay8K34aqa48JF97Xw1Y
	v390qr9rCw1UC3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jeE_NUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8RpmdGsuR7pRLAAA38

Test write, truncate, and fallocate through a writable overlayfs file opened
before the immutable flag is set.

Run each operation on the same xfs_io file descriptor used to set the flag.
Cover an upper-origin file and a lower file copied up by the initial
writable open. Clear the flag on the backing upper inode so the test also
cleans up after kernels that do not enforce it through the overlay inode.
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Changes in v2:
- Match the xfs_io operation names in expected failure output.
- Exercise the test against the v3 overlayfs patch on an ext4 upper layer.

Tested: xfstests overlay/093 on x86_64 QEMU with the v3 overlayfs patch
applied; passed all 1 tests.

tests/overlay/093     | 92 +++++++++++++++++++++++++++++++++++++++++++++++++++
 tests/overlay/093.out |  2 ++
 2 files changed, 94 insertions(+)

diff --git a/tests/overlay/093 b/tests/overlay/093
new file mode 100755
index 0000000..dc1fd9c
--- /dev/null
+++ b/tests/overlay/093
@@ -0,0 +1,92 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# FS QA Test 093
+#
+# Writes, truncates, and fallocates through an open overlayfs file must fail
+# after the immutable flag is set, for upper and copied-up files.
+#
+. ./common/preamble
+_begin_fstest auto quick perms
+
+# Import common functions.
+. ./common/attr
+. ./common/filter
+
+_require_test
+_require_scratch
+_require_chattr i
+_require_xfs_io_command "chattr"
+_require_xfs_io_command "falloc"
+
+_scratch_mkfs
+
+lowerdir=$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
+upperdir=$OVL_BASE_SCRATCH_MNT/$OVL_UPPER
+mkdir -p "$lowerdir" "$upperdir"
+
+for layer in upper copyup; do
+	for operation in write truncate fallocate; do
+		name="ovl-immutable-$layer-$operation"
+		if [ "$layer" = upper ]; then
+			printf original > "$upperdir/$name"
+		else
+			printf original > "$lowerdir/$name"
+		fi
+	done
+done
+
+_scratch_mount
+
+clear_immutable_flags()
+{
+	local file
+
+	for file in "$upperdir"/ovl-immutable-*; do
+		[ -e "$file" ] || continue
+		$CHATTR_PROG -i "$file" > /dev/null 2>&1
+	done
+}
+_register_cleanup clear_immutable_flags
+
+check_open_file_operation()
+{
+	local layer=$1
+	local operation=$2
+	local command=$3
+	local name="ovl-immutable-$layer-$operation"
+	local file="$SCRATCH_MNT/$name"
+	local upperfile="$upperdir/$name"
+	local output="$tmp.$name"
+	local command_name=$4
+
+	# xfs_io opens the file before running these commands.  Keep that fd
+	# open while setting the flag and attempting the operation.
+	$XFS_IO_PROG -x -c "chattr +i" -c "$command" "$file" > "$output" 2>&1
+	if ! grep -Eq "^$command_name:.*(Operation not permitted|Permission denied)" \
+		"$output"; then
+		echo "$layer $operation did not fail on the immutable file"
+		cat "$output"
+	fi
+
+	# On older kernels, clean up through the backing upper inode in case
+	# the immutable flag was copied to the upper filesystem.
+	$CHATTR_PROG -i "$upperfile" > /dev/null 2>&1
+
+	if [ ! -e "$upperfile" ]; then
+		echo "$layer $operation did not create an upper file"
+	elif [ "$(stat -c %s "$file")" != 8 ] ||
+	     [ "$(cat "$file")" != original ]; then
+		echo "$layer $operation changed the immutable file"
+	fi
+}
+
+for layer in upper copyup; do
+	check_open_file_operation "$layer" write "pwrite 0 1" pwrite
+	check_open_file_operation "$layer" truncate "truncate 0" ftruncate
+	check_open_file_operation "$layer" fallocate "falloc 0 4096" fallocate
+done
+
+echo "Silence is golden"
+status=0
+exit
diff --git a/tests/overlay/093.out b/tests/overlay/093.out
new file mode 100644
index 0000000..f1c4027
--- /dev/null
+++ b/tests/overlay/093.out
@@ -0,0 +1,2 @@
+QA output created by 093
+Silence is golden

