Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.42.203.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778150;
	b=tV4FA4o+dyXi4nlml6FUFAHkJrBLqaG8EzemvMwe4xiTOKc941L6fJ9sSo3YT0/WHwRx
	 P5tWs2mrE+rlh8bJhtv7G1Ap7Td8qxFmIpRpth/54r6PULSYt+8Hw26iNtYGlcEv2WAAU
	 LAx089PW0Yo+9E0aCcAP7jqfO47dQD520Gkusxc6yBpo3Ttkvl/HOsgQvlKX3/QXHmE17
	 VFM/x0VQqkmwVQgknVUOEkrMCY3GLspVakc1zdWttBUVHtoMbVbFhIWi3iL0Lt0rTAvbA
	 tCYFa0A/Mx3yBoA8HHFewJVUv/XcCK0cJ6Wy6IX4wFxmM8wfEN9yh4J2sBrBaLpzrzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778150;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=DKocfuX9wZXxA+SDeMEGw6CBP5OYuRLmnxHIs/is6IU=;
	b=hMZd+wrHCk2CgPRRhe1tNMT8sSXA3HJF9Um1CbtC4Y2FPLE0FqdR2wPFldXezJxa6yD8
	 ANc2ATCltDe0vxk1QAdR2znzcR+l06OtQFGLnwrEUHgUV5FThqsZOa0gIlRA6xc2OIIGp
	 VE90IDv9Ci0my/JS0Xpq0zBssfazM4YyggBRRy/64ovp6GJpsJ2dA511JcADDaUjDFfBG
	 acRkiYw4FSjOtNRz5ySF5wWgkulFaxXjxpGAd/dtOOWdEb+L3myjv6DiIhgwUqLrwRpoB
	 /1weNdqnTbLBehhVkdohfSgIlO95HMOiNQa8tb6LwwQzhyT2Bt8aL51JhD9/EohvXDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=QNknuANN;
	arc=none smtp.remote-ip=52.42.203.116
Received: from pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.42.203.116])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A84A1606A31A;
	Sun, 20 Dec 2026 14:49:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A84A1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=QNknuANN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797778149; x=1829314149;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=DKocfuX9wZXxA+SDeMEGw6CBP5OYuRLmnxHIs/is6IU=;
  b=QNknuANNsTRnZikafZgmwF82UtGbu3dyDhi9xugsuBY4siG7sn8i9S1l
   dLlz4WW5ABFYLeRuf4vCCjA4x0QOCon7z0ATYL7YqRmf0CkeU5bPiwap2
   xYJCTbqpViAdNhJPX3xOVg4Knw0wv+2WBeiUZCBW1IgMLrp2ewX2XpqgH
   v49muk1SxBUlHFLuLkJSqVLVTsm29DCQv4bMl9fdJPmB9xTxmGXyoTdUK
   bLnwRhbL2V9tJaXCg/tAVijK5aQbiANSiGO8PyMVyNGuPJvVq9FI00lB2
   Myqo3G0MxNFkQvBwuBFX0iIprZ0RugIXydvB0fru2EsFLJEVqq99PWqrA
   Q==;
X-CSE-ConnectionGUID: wryXiyqDT9eXVrwQjfdcJQ==
X-CSE-MsgGUID: bKr6zXbxRtSQZGONA9Hn8g==
X-IronPort-AV: E=Sophos;i="6.29,117,1794873600"; 
   d="scan'208";a="37536752"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 14:49:07 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:5836]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.28.70:2525] with esmtp (Farcaster)
 id 85d32ba5-6e14-4ac9-a12e-8756eadbf0bc; Sun, 20 Dec 2026 14:49:07 +0000 (UTC)
X-Farcaster-Flow-ID: 85d32ba5-6e14-4ac9-a12e-8756eadbf0bc
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 20 Dec 2026 14:49:06 +0000
Received: from dev-dsk-tnealt-1e-a142019b.us-east-1.amazon.com (10.96.136.176)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sun, 20 Dec 2026 14:49:06 +0000
From: Todd Neal <tnealt@amazon.com>
To: Zorro Lang <zlang@kernel.org>, <fstests@vger.kernel.org>
CC: Amir Goldstein <amir73il@gmail.com>, <linux-unionfs@vger.kernel.org>
Subject: [PATCH fstests v2] overlay: test ACL changes on files from a ramfs lower
Date: Sun, 20 Dec 2026 14:49:00 +0000
Message-ID: <20261220144900.4052319-1-tnealt@amazon.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <CAOQ4uxjdLphPPsm2zC24d-OACctuH5AiULkDiQWAM=6WuvDSxQ@mail.gmail.com>
References: <CAOQ4uxjdLphPPsm2zC24d-OACctuH5AiULkDiQWAM=6WuvDSxQ@mail.gmail.com>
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
X-ClientProxiedBy: EX19D031UWA002.ant.amazon.com (10.13.139.96) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

Set and remove POSIX ACLs on files that have not been copied up from a
ramfs lower layer, which has no ACL support, and from a tmpfs lower for
comparison.

Without the fix, setting an ACL on such a file fails with EOPNOTSUPP,
because overlayfs checks the lower inode for ->set_acl().  Removing an
ACL that is not set fails with ENODATA, or EOPNOTSUPP on a lower without
ACL support, although it succeeds after copy-up and without overlayfs.

On both lowers, cover setfacl -m, -d with inheritance, and removexattr
of access and default ACLs that are not set, before and after copy-up.
On tmpfs, also cover setfacl -b, -k and -x and removexattr of ACLs that
are set in the lower layer.

The fix is "ovl: fix ACL changes on files from lower fs that can't write
ACLs".

Signed-off-by: Todd Neal <tnealt@amazon.com>
---
Sure thing, thanks for the review Amir.

v2: use tmpfs and ramfs lowers instead of erofs, so the test needs no
mkfs.erofs (Amir).  ramfs cannot store ACLs, so changing ACLs that are
set in the lower layer is now tested on tmpfs only.  Drop
MKFS_EROFS_PROG from common/config.
v1: https://lore.kernel.org/fstests/20261219203443.625742-1-tnealt@amazon.com/

Kernel fix: "[PATCH v2] ovl: fix ACL changes on files from lower fs
that can't write ACLs", applied by Amir:
https://lore.kernel.org/linux-unionfs/20261219144355.3107633-1-tnealt@amazon.com/

Tested on v7.4-rc7+ with fstests for-next: fails on unpatched mainline
and on earlier versions of the fix, passes with it.

The test and the changelog were written with an AI coding assistant
(kiro-cli, claude-opus-5.5) and reviewed by me.

 tests/overlay/092     | 155 ++++++++++++++++++++++++++++++++++++++++++
 tests/overlay/092.out |  53 +++++++++++++++
 2 files changed, 208 insertions(+)
 create mode 100755 tests/overlay/092
 create mode 100644 tests/overlay/092.out

diff --git a/tests/overlay/092 b/tests/overlay/092
new file mode 100755
index 00000000..81362ad0
--- /dev/null
+++ b/tests/overlay/092
@@ -0,0 +1,155 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Amazon.com, Inc. or its affiliates. All Rights Reserved.
+#
+# FS QA Test 092
+#
+# Set and remove POSIX ACLs on files that have not been copied up from a
+# lower layer that cannot write ACLs.  The lower layer is a ramfs, which
+# has no ACL support, and, for comparison, a tmpfs, which also has ACLs to
+# change in the lower layer.  Setting an ACL must copy up the file, and
+# removing an ACL that is not set must succeed whether or not the file was
+# copied up.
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
+_require_extra_fs tmpfs
+_require_extra_fs ramfs
+
+# Upper and work dirs live on a tmpfs.
+mkdir -p $tmpfsdir
+_mount -t tmpfs tmpfs $tmpfsdir || _fail "tmpfs mount failed"
+touch $tmpfsdir/probe
+setfacl -m u:1001:rw $tmpfsdir/probe >> $seqres.full 2>&1 || \
+	_notrun "tmpfs does not support ACLs"
+rm -f $tmpfsdir/probe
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
+	local fs=$1 f
+
+	echo "== $fs lower"
+	mkdir -p $tmpfsdir/{lower,upper,work,mnt}
+	_mount -t $fs $fs $tmpfsdir/lower || _fail "$fs mount failed"
+	mkdir -p $tmpfsdir/lower/{dir,dir2}
+	for f in file noacl noacl2; do
+		echo $f > $tmpfsdir/lower/$f
+	done
+	# ramfs has no ACL support, so only the tmpfs lower has ACLs.
+	if [ $fs = tmpfs ]; then
+		mkdir $tmpfsdir/lower/dir3
+		for f in acl acl2 acl3; do
+			echo $f > $tmpfsdir/lower/$f
+		done
+		setfacl -m u:1001:rw $tmpfsdir/lower/{acl,acl3}
+		setfacl -m u:1001:rw,u:1002:r $tmpfsdir/lower/acl2
+		setfacl -d -m u:1001:rx $tmpfsdir/lower/dir3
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
+	# Only the tmpfs lower has ACLs to change.
+	if [ $fs = tmpfs ]; then
+		echo "-- setfacl -b on a file with an ACL in the lower layer"
+		show_acl $tmpfsdir/mnt/acl
+		run setfacl -b $tmpfsdir/mnt/acl
+		show_acl $tmpfsdir/mnt/acl
+
+		echo "-- setfacl -x of one entry of an ACL in the lower layer"
+		show_acl $tmpfsdir/mnt/acl2
+		run setfacl -x u:1001 $tmpfsdir/mnt/acl2
+		show_acl $tmpfsdir/mnt/acl2
+
+		echo "-- removexattr of an access ACL in the lower layer"
+		run $SETFATTR_PROG -x system.posix_acl_access $tmpfsdir/mnt/acl3
+		show_acl $tmpfsdir/mnt/acl3
+
+		echo "-- setfacl -k on a directory with a default ACL in the lower layer"
+		show_acl $tmpfsdir/mnt/dir3
+		run setfacl -k $tmpfsdir/mnt/dir3
+		show_acl $tmpfsdir/mnt/dir3
+	fi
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
+	_unmount $tmpfsdir/lower
+	rm -rf $tmpfsdir/{lower,upper,work,mnt}
+}
+
+test_lower tmpfs
+test_lower ramfs
+
+# success, all done
+_exit 0
diff --git a/tests/overlay/092.out b/tests/overlay/092.out
new file mode 100644
index 00000000..b3b51fa1
--- /dev/null
+++ b/tests/overlay/092.out
@@ -0,0 +1,53 @@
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
+== ramfs lower
+-- setfacl -m on a file
+exit 0
+copied up
+user:1000:r--
+-- setfacl -d -m on a directory, then create a file in it
+exit 0
+copied up
+user:1000:r--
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

