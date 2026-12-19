Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.1.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797712493;
	b=UUW5vTlRZx2NNnPQy8n3LcTQ5V2+0EXeMsUGAuJF+GmucklESPer+nijI8ht2aZiJ7Qt
	 +Z7s8YnChNSsam99PeoQUte1VQm624EGKZ5lw6o8ZBoOk8CqYfhXChMYt83l8y92cnj6r
	 J1cS+1L8s/LjnTK9nThtlwQmKbfwCCE3XXvDN+0K9LzKvhmY+IzDwW6UQgZgFKFmKaZ8L
	 hYoICDVcHFSkfF9y9wk7ILBEFeF3qb/tODLm3YIneUC3ShzVnHdfvs6SN0xCuXZ2bRqtZ
	 N8CUrcDpwmPQPaQQYAf9Ac2xBNfp0tI2nN5VDTOiz7l67d60HQSsA/dZcB0cOUeJfsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797712493;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=4LKoaa2wDNbuk6oNbOR0W1t5Fs8ZP/8EVjYDTIrLdF0=;
	b=E0wTkH3U0VM9AKrIe5Bmszs3hAdS4jCJ/tZFrsYSfY1cE/h0DFke1mL50VKeYjKkSFnw
	 NWUFyRe6+6O/7KbL2M47tvsbnWJK3A86Dauwb/WIsY1hXqrM60gnQSFwlJaAWIbG5Ud1g
	 hkvm3RF3yrmNUtokLzq3qYOwKj474GMpi7hMnAOPyjbf+ZS4jiL7CsPcte7C5TeZr76XI
	 oCDGyjqQC+r6Nn/8pcq+BGh8x4riboZwWnBpbp5S6KkNW00awwFZXhgO0Jx9KdqAzcjnv
	 csn3BVVcOvyHRMKDhYNn11c0DGVBqLGo4fC9TcWgW5fDSe6AJNYRx51hbADvjCqXzsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b="IKoawQo/";
	arc=none smtp.remote-ip=44.246.1.125
Received: from pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.1.125])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE928606A32F;
	Sat, 19 Dec 2026 20:34:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE928606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=IKoawQo/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797712492; x=1829248492;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=4LKoaa2wDNbuk6oNbOR0W1t5Fs8ZP/8EVjYDTIrLdF0=;
  b=IKoawQo/sZ7WgW9FdVQfEHO5nXldzxgltdGQoH0UNWLfX1m5hi9KbVeu
   USoc6Dpljy6cDDKownSM7MjSt1YozAzo2aXAYRFNXuJ/ZOYwVpHcLsjaM
   MaHb2JED/lw51wdLqYLIItau6sd2WxMIa37g9oLSVYeV4cpS4EomUKGKk
   5oKpTdfQ/pwNOYiT735vXthWXrQoPafASDee+RmIoGQ8w9NcWYrRa9DsG
   K1a29CVNjvhNEcOFMHd46dIqWdr+mhLMN4AB3Ktmt6HVdROj6E8mFW4xC
   AAoGvldF66ou5nawN3ggAQ11E0u9+GY+ZE60VH9ekCPl+9kgg9DZVl8nA
   Q==;
X-CSE-ConnectionGUID: UXGKf7EhSD6xOctsBGza3g==
X-CSE-MsgGUID: NEm9jQNKSFOTAuMTny4p5w==
X-IronPort-AV: E=Sophos;i="6.29,115,1794873600"; 
   d="scan'208";a="37451083"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 20:34:50 +0000
Received: from EX19MTAUWA002.ant.amazon.com [205.251.233.234:12860]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.62.218:2525] with esmtp (Farcaster)
 id 5997a081-69a5-4c1f-8bf2-2c9ed0634dcb; Sat, 19 Dec 2026 20:34:50 +0000 (UTC)
X-Farcaster-Flow-ID: 5997a081-69a5-4c1f-8bf2-2c9ed0634dcb
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA002.ant.amazon.com (10.250.64.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 19 Dec 2026 20:34:50 +0000
Received: from dev-dsk-tnealt-1e-a142019b.us-east-1.amazon.com (10.96.136.176)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 19 Dec 2026 20:34:49 +0000
From: Todd Neal <tnealt@amazon.com>
To: Zorro Lang <zlang@kernel.org>, <fstests@vger.kernel.org>
CC: Amir Goldstein <amir73il@gmail.com>, <linux-unionfs@vger.kernel.org>
Subject: [PATCH fstests] overlay: test ACL changes on files from an erofs lower
Date: Sat, 19 Dec 2026 20:34:43 +0000
Message-ID: <20261219203443.625742-1-tnealt@amazon.com>
X-Mailer: git-send-email 2.50.1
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC001.ant.amazon.com (10.13.139.241) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

Set and remove POSIX ACLs on files that have not been copied up from an
erofs lower layer, mounted with and without ACL support, and check that
they behave as with a writable tmpfs lower.

Without the fix, setting an ACL on such a file fails with EOPNOTSUPP,
because overlayfs checks the lower inode for ->set_acl().  Removing an
ACL that is not set fails with ENODATA, or EOPNOTSUPP on a lower without
ACL support, although it succeeds after copy-up and without overlayfs.

Cover setfacl -m, -d with inheritance, -b, -k and -x, and removexattr
of an access ACL that is set and of access and default ACLs that are
not, before and after copy-up.

Add MKFS_EROFS_PROG to common/config, as this is the first test that
uses erofs.

The fix is "ovl: fix ACL changes on files from lower fs that can't write
ACLs".  The hash in _fixed_by_kernel_commit is a placeholder until it is
merged.

Signed-off-by: Todd Neal <tnealt@amazon.com>
---
Kernel fix: "[PATCH v2] ovl: fix ACL changes on files from lower fs
that can't write ACLs", applied by Amir:
https://lore.kernel.org/linux-unionfs/20261219144355.3107633-1-tnealt@amazon.com/

Tested on v7.4-rc7+ with fstests for-next: fails on unpatched mainline
and on earlier versions of the fix, passes with it.  Skips cleanly when
mkfs.erofs is missing.

The test and the changelog were written with an AI coding assistant
(kiro-cli, claude-opus-5.5) and reviewed by me.

 common/config         |   1 +
 tests/overlay/092     | 167 ++++++++++++++++++++++++++++++++++++++++++
 tests/overlay/092.out | 102 ++++++++++++++++++++++++++
 3 files changed, 270 insertions(+)
 create mode 100755 tests/overlay/092
 create mode 100644 tests/overlay/092.out

diff --git a/common/config b/common/config
index 69e5d833..0bffc907 100644
--- a/common/config
+++ b/common/config
@@ -317,6 +317,7 @@ export MODPROBE_REMOVE_PATIENT
 export MKFS_XFS_PROG=$(type -P mkfs.xfs)
 export MKFS_EXT4_PROG=$(type -P mkfs.ext4)
 export MKFS_UDF_PROG=$(type -P mkudffs)
+export MKFS_EROFS_PROG=$(type -P mkfs.erofs)
 export MKFS_BTRFS_PROG=$(set_mkfs_prog_path_with_opts btrfs)
 export MKFS_F2FS_PROG=$(set_mkfs_prog_path_with_opts f2fs)
 export DUMP_F2FS_PROG=$(type -P dump.f2fs)
diff --git a/tests/overlay/092 b/tests/overlay/092
new file mode 100755
index 00000000..39b4593d
--- /dev/null
+++ b/tests/overlay/092
@@ -0,0 +1,167 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Amazon.com, Inc. or its affiliates. All Rights Reserved.
+#
+# FS QA Test 092
+#
+# Set and remove POSIX ACLs on files that have not been copied up from a
+# lower layer that cannot write ACLs.  The lower layer is an erofs image,
+# mounted with and without ACL support, and, for comparison, a writable
+# tmpfs directory.  erofs must behave as the tmpfs lower (with noacl, the
+# lower ACLs are not visible), and removing an ACL that is not set must
+# succeed whether or not the file was copied up.
+#
+. ./common/preamble
+_begin_fstest auto quick acl attr copyup
+
+# Set before any _notrun, so that _cleanup never works on an empty path.
+tmpfsdir=$TEST_DIR/$seq
+
+# Override the default cleanup function.
+_cleanup()
+{
+	cd /
+	local m
+
+	for m in $tmpfsdir/mnt $tmpfsdir/lower $tmpfsdir; do
+		mountpoint -q $m && _unmount $m
+	done
+	rm -rf $tmpfsdir
+	rm -f $tmp.*
+}
+
+# Import common functions.
+. ./common/attr
+
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	"ovl: fix ACL changes on files from lower fs that can't write ACLs"
+
+_require_test
+_require_acls
+_require_attrs
+_require_loop
+_require_extra_fs tmpfs
+_require_extra_fs erofs
+_require_command "$MKFS_EROFS_PROG" mkfs.erofs
+
+# Layers and the erofs image live on a tmpfs.
+mkdir -p $tmpfsdir
+_mount -t tmpfs tmpfs $tmpfsdir || _fail "tmpfs mount failed"
+
+src=$tmpfsdir/src
+mkdir -p $src/dir $src/dir2 $src/dir3
+for f in file acl acl2 acl3 noacl noacl2; do
+	echo $f > $src/$f
+done
+setfacl -m u:1001:rw $src/acl $src/acl3 >> $seqres.full 2>&1 || \
+	_notrun "tmpfs does not support ACLs"
+setfacl -m u:1001:rw,u:1002:r $src/acl2
+setfacl -d -m u:1001:rx $src/dir3
+$MKFS_EROFS_PROG $tmpfsdir/lower.img $src >> $seqres.full 2>&1 || \
+	_fail "mkfs.erofs failed"
+
+# Check that erofs stores and shows the ACLs, and accepts -o noacl.
+mkdir -p $tmpfsdir/lower
+_mount -t erofs -o loop,ro,acl $tmpfsdir/lower.img $tmpfsdir/lower || \
+	_notrun "erofs -o acl mount failed"
+getfacl -cpn $tmpfsdir/lower/acl 2>> $seqres.full | grep -q '^user:1001:' || \
+	_notrun "erofs does not support ACLs"
+_unmount $tmpfsdir/lower
+_mount -t erofs -o loop,ro,noacl $tmpfsdir/lower.img $tmpfsdir/lower || \
+	_notrun "erofs -o noacl mount failed"
+_unmount $tmpfsdir/lower
+
+# Print the named entries of the ACL of $1, or "no ACL".
+show_acl()
+{
+	local out
+
+	out=$(getfacl -cpn "$1" 2>> $seqres.full) || { echo "getfacl failed"; return; }
+	out=$(echo "$out" | grep -E '^(default:)?(user|group):[0-9]+:')
+	echo "${out:-no ACL}"
+}
+
+# Print whether $1 has been copied up.
+show_upper()
+{
+	[ -e "$tmpfsdir/upper/$1" ] && echo "copied up" || echo "not copied up"
+}
+
+# Run a command and print its result without paths.
+run()
+{
+	"$@" 2>&1 | sed -e "s|$tmpfsdir/mnt/||g" -e 's|^[a-z]*: ||'
+	echo "exit ${PIPESTATUS[0]}"
+}
+
+test_lower()
+{
+	local name=$1 opts=$2
+
+	echo "== $name lower"
+	mkdir -p $tmpfsdir/{lower,upper,work,mnt}
+	if [ -n "$opts" ]; then
+		_mount -t erofs -o loop,ro,$opts $tmpfsdir/lower.img \
+			$tmpfsdir/lower || _fail "erofs mount failed"
+		grep -q " $tmpfsdir/lower erofs .*,$opts[, ]" /proc/mounts || \
+			_fail "erofs -o $opts not in effect"
+	else
+		cp -a $src/. $tmpfsdir/lower/
+	fi
+	_overlay_mount_dirs $tmpfsdir/{lower,upper,work} overlay $tmpfsdir/mnt || \
+		_fail "overlay mount failed"
+
+	echo "-- setfacl -m on a file"
+	run setfacl -m u:1000:r $tmpfsdir/mnt/file
+	show_upper file
+	show_acl $tmpfsdir/mnt/file
+
+	echo "-- setfacl -d -m on a directory, then create a file in it"
+	run setfacl -d -m u:1000:r $tmpfsdir/mnt/dir
+	show_upper dir
+	touch $tmpfsdir/mnt/dir/new
+	show_acl $tmpfsdir/mnt/dir/new
+
+	echo "-- setfacl -b on a file with an ACL in the lower layer"
+	show_acl $tmpfsdir/mnt/acl
+	run setfacl -b $tmpfsdir/mnt/acl
+	show_acl $tmpfsdir/mnt/acl
+
+	echo "-- setfacl -x of one entry of an ACL in the lower layer"
+	show_acl $tmpfsdir/mnt/acl2
+	run setfacl -x u:1001 $tmpfsdir/mnt/acl2
+	show_acl $tmpfsdir/mnt/acl2
+
+	echo "-- removexattr of an access ACL in the lower layer"
+	run $SETFATTR_PROG -x system.posix_acl_access $tmpfsdir/mnt/acl3
+	show_acl $tmpfsdir/mnt/acl3
+
+	echo "-- setfacl -k on a directory with a default ACL in the lower layer"
+	show_acl $tmpfsdir/mnt/dir3
+	run setfacl -k $tmpfsdir/mnt/dir3
+	show_acl $tmpfsdir/mnt/dir3
+
+	echo "-- removexattr of an access ACL that is not set"
+	run $SETFATTR_PROG -x system.posix_acl_access $tmpfsdir/mnt/noacl
+	show_upper noacl
+
+	echo "-- removexattr of a default ACL that is not set"
+	run $SETFATTR_PROG -x system.posix_acl_default $tmpfsdir/mnt/dir2
+	show_upper dir2
+
+	echo "-- removexattr of an access ACL that is not set, after copy-up"
+	touch $tmpfsdir/mnt/noacl2
+	show_upper noacl2
+	run $SETFATTR_PROG -x system.posix_acl_access $tmpfsdir/mnt/noacl2
+
+	_unmount $tmpfsdir/mnt
+	[ -n "$opts" ] && _unmount $tmpfsdir/lower
+	rm -rf $tmpfsdir/{lower,upper,work,mnt}
+}
+
+test_lower tmpfs
+test_lower "erofs -o acl" acl
+test_lower "erofs -o noacl" noacl
+
+# success, all done
+_exit 0
diff --git a/tests/overlay/092.out b/tests/overlay/092.out
new file mode 100644
index 00000000..38852108
--- /dev/null
+++ b/tests/overlay/092.out
@@ -0,0 +1,102 @@
+QA output created by 092
+== tmpfs lower
+-- setfacl -m on a file
+exit 0
+copied up
+user:1000:r--
+-- setfacl -d -m on a directory, then create a file in it
+exit 0
+copied up
+user:1000:r--
+-- setfacl -b on a file with an ACL in the lower layer
+user:1001:rw-
+exit 0
+no ACL
+-- setfacl -x of one entry of an ACL in the lower layer
+user:1001:rw-
+user:1002:r--
+exit 0
+user:1002:r--
+-- removexattr of an access ACL in the lower layer
+exit 0
+no ACL
+-- setfacl -k on a directory with a default ACL in the lower layer
+default:user:1001:r-x
+exit 0
+no ACL
+-- removexattr of an access ACL that is not set
+exit 0
+not copied up
+-- removexattr of a default ACL that is not set
+exit 0
+not copied up
+-- removexattr of an access ACL that is not set, after copy-up
+copied up
+exit 0
+== erofs -o acl lower
+-- setfacl -m on a file
+exit 0
+copied up
+user:1000:r--
+-- setfacl -d -m on a directory, then create a file in it
+exit 0
+copied up
+user:1000:r--
+-- setfacl -b on a file with an ACL in the lower layer
+user:1001:rw-
+exit 0
+no ACL
+-- setfacl -x of one entry of an ACL in the lower layer
+user:1001:rw-
+user:1002:r--
+exit 0
+user:1002:r--
+-- removexattr of an access ACL in the lower layer
+exit 0
+no ACL
+-- setfacl -k on a directory with a default ACL in the lower layer
+default:user:1001:r-x
+exit 0
+no ACL
+-- removexattr of an access ACL that is not set
+exit 0
+not copied up
+-- removexattr of a default ACL that is not set
+exit 0
+not copied up
+-- removexattr of an access ACL that is not set, after copy-up
+copied up
+exit 0
+== erofs -o noacl lower
+-- setfacl -m on a file
+exit 0
+copied up
+user:1000:r--
+-- setfacl -d -m on a directory, then create a file in it
+exit 0
+copied up
+user:1000:r--
+-- setfacl -b on a file with an ACL in the lower layer
+no ACL
+exit 0
+no ACL
+-- setfacl -x of one entry of an ACL in the lower layer
+no ACL
+exit 0
+no ACL
+-- removexattr of an access ACL in the lower layer
+exit 0
+no ACL
+-- setfacl -k on a directory with a default ACL in the lower layer
+no ACL
+exit 0
+no ACL
+-- removexattr of an access ACL that is not set
+exit 0
+not copied up
+-- removexattr of a default ACL that is not set
+exit 0
+not copied up
+-- removexattr of an access ACL that is not set, after copy-up
+copied up
+exit 0
-- 
2.50.1

