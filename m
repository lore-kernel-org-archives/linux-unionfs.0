Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=50.112.246.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797691446;
	b=XubUHUjNDHBvXzisG2bm4KPrEjlUfF78/t2DVuJ+1DGF41cbbPjdWcDraP5ypobTHdWB
	 Wu4og8Q0cDMDzzVOroiInNsPlMhikOLGrHMhdRF2WsfXpvNUplV/1iiR+RWVXQuhEvI8x
	 Xzogt4FLprBc1XjshSPxM9ngHPLHlcv3wRpEWBo52xtXtcT3z5pBiDOVEMnUDxGL7UoV0
	 ygu+d6dU/ywSXD3hOEpigliyFzMnXhbB/DnM8jtOOV6Zxgznc0Uwxv2oUpNgtDnTLoUjN
	 MhZuNvFhHwrzT6Qw7K/1D9xQGHjNaOkWbAN/9JF8ftXgQ9L81vFgfV5OOS0unvSAgMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797691446;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=NUAkNSRDZRIk5k2MyZy4xeZjJjEZyp+ZrU5GawVPwWc=;
	b=5gawO/3ngkNADh4LbvcnZ3am1MELFWFG16jbg20iFe0tS570vKQogdWYb0ycpXjhnjDq
	 Ow+EX4Y0nS9EaAtrYxpSVxvZ33SDul5csFZbLVHLL5pHfasFQAlaM5z5ctFm/f2mMXWsi
	 F0XbNnOJe8cV6vVec8xam/lJyD5uTDrPtu7wAjcJWDbTVF1YnYPf3nPPNXeolHih8SDVL
	 tOoNLeUVX/hmEVpQ22pPHA2n1kcTdEZtkDZF5SbSdU1msQ26yB+A5je6Yx1s+u55qILe9
	 QEpTidLMKxUBWjPRBznxp4hNqEKokg+U5xPAnDFOReNv7hfX71dh8v4aK/elE6Bwd8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=i1VQII9Y;
	arc=none smtp.remote-ip=50.112.246.219
Received: from pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com [50.112.246.219])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9397E606A32F;
	Sat, 19 Dec 2026 14:44:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9397E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=i1VQII9Y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797691445; x=1829227445;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=NUAkNSRDZRIk5k2MyZy4xeZjJjEZyp+ZrU5GawVPwWc=;
  b=i1VQII9YIsepLfuTd/gigIj9VaaYLXeRqFav3Cd98wAU/ARiHMReAXba
   RYjRXUzJKIdY6QHxVmqCGvFrjthVymWH6iPLeuDGLN54f56FdrcIjnlmI
   CD1kSIx7Y4vCes2dikBY7qzqsQ8+WbCFzw3Ococ3aj8qqEwb3a4CwXc59
   28DRzGqHf1ZKUseNtew39LPt3Ku+x4ivCetEQcKOR5XAjHDSrH9Qkq3pl
   4EqtGzjHxjCOO7/+ZDF8kor+eG9wmFn+vu1LhPr15aC0BXZf7+fFfKOYf
   cgNzf1E3mNAbTwT4JZEA+R0pw9OXOe1ncsNIdvuOQWs9U6svsxdOmx9rw
   w==;
X-CSE-ConnectionGUID: 9BX7PjkJRJ6NyhfBILIFkg==
X-CSE-MsgGUID: POS5L7CPT3i8xIF+8Yu7hg==
X-IronPort-AV: E=Sophos;i="6.29,115,1794873600"; 
   d="scan'208";a="37258966"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-015.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 14:44:03 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.53:28219]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.51.75:2525] with esmtp (Farcaster)
 id 3f5b44f9-5fac-4c14-90f9-b075fc5f80dc; Sat, 19 Dec 2026 14:44:02 +0000 (UTC)
X-Farcaster-Flow-ID: 3f5b44f9-5fac-4c14-90f9-b075fc5f80dc
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 19 Dec 2026 14:44:02 +0000
Received: from dev-dsk-tnealt-1e-a142019b.us-east-1.amazon.com (10.96.136.176)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Sat, 19 Dec 2026 14:44:01 +0000
From: Todd Neal <tnealt@amazon.com>
To: Miklos Szeredi <miklos@szeredi.hu>, Amir Goldstein <amir73il@gmail.com>
CC: <linux-unionfs@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: [PATCH v2] ovl: fix ACL changes on files from lower fs that can't write ACLs
Date: Sat, 19 Dec 2026 14:43:55 +0000
Message-ID: <20261219144355.3107633-1-tnealt@amazon.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261216152119.638223-1-tnealt@amazon.com>
References: <20261216152119.638223-1-tnealt@amazon.com>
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
X-ClientProxiedBy: EX19D031UWC003.ant.amazon.com (10.13.139.252) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

ovl_set_acl() returns -EOPNOTSUPP if the real inode has no
->set_acl(), but ACL changes are made on the upper inode, after
copying the file up if needed.  If the file has not been copied up,
the real inode is the lower inode, so setting an ACL fails with
-EOPNOTSUPP when the lower fs is read-only, such as erofs or squashfs,
even though copy-up would make it succeed.

Removing an ACL from a file that has not been copied up first reads
the lower ACL, so that the file is not copied up for nothing.  If the
file has no ACL, the removal fails with the error of that read,
-ENODATA, or -EOPNOTSUPP if the lower fs doesn't support ACLs.  It
should succeed, as removing a missing ACL does without overlayfs and
after copy-up.

Only check ->set_acl() on the upper inode, if there is one, and return
success when there is no lower ACL to remove, so ACL changes behave as
they do without overlayfs.

Fixes: d837a49bd57f ("ovl: fix POSIX ACL setting")
Fixes: 1d88f183734c ("ovl: fix xattr get and set with selinux")
Signed-off-by: Todd Neal <tnealt@amazon.com>
---
v2:
- Also fix removing an ACL from a file that has not been copied up when
  it has no ACL: return success without copy-up, as the upper fs and
  xfs, ext4, btrfs and tmpfs do, instead of -ENODATA, or -EOPNOTSUPP on
  a lower fs without ACL support (squashfs, erofs -o noacl).  Pointed
  out by Amir and Sashiko.
- Retitled from "ovl: don't require ->set_acl() on the lower inode".
- Added an fstests test, sent separately to fstests.
v1: https://lore.kernel.org/linux-unionfs/20261216152119.638223-1-tnealt@amazon.com/

This shows up with container image layers mounted as erofs lowers.

Tested on v7.4-rc7+: setfacl -m/-d/-b/-k/-x and setxattr/removexattr
of the ACL xattrs give the same results on plain xfs and on overlays
with xfs, erofs, erofs -o noacl and squashfs lowers.  The new fstests
test fails without this patch and passes with it.  xfstests -overlay
-g quick -g acl (fstests for-next, xfs base) shows no new failures.

The fix and the changelog were written with an AI coding assistant
(kiro-cli, claude-opus-5.5) and reviewed by me.

 fs/overlayfs/inode.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/fs/overlayfs/inode.c b/fs/overlayfs/inode.c
index b2cf151b1088..849b548f5e9c 100644
--- a/fs/overlayfs/inode.c
+++ b/fs/overlayfs/inode.c
@@ -517,6 +517,12 @@ static int ovl_set_or_remove_acl(struct dentry *dentry, struct inode *inode,
 			real_acl = vfs_get_acl(mnt_idmap(realpath.mnt), realdentry, acl_name);
 		if (IS_ERR(real_acl)) {
 			err = PTR_ERR(real_acl);
+			/*
+			 * No ACL to remove: succeed, as the upper fs does, and
+			 * don't copy up.
+			 */
+			if (err == -ENODATA || err == -EOPNOTSUPP)
+				err = 0;
 			goto out;
 		}
 		posix_acl_release(real_acl);
@@ -554,11 +560,15 @@ int ovl_set_acl(const struct mnt_idmap *idmap, struct dentry *dentry,
 	int err;
 	struct inode *inode = d_inode(dentry);
 	struct dentry *workdir = ovl_workdir(dentry);
-	struct inode *realinode = ovl_inode_real(inode);
+	struct inode *upperinode = ovl_inode_upper(inode);
 
 	if (!IS_POSIXACL(d_inode(workdir)))
 		return -EOPNOTSUPP;
-	if (!realinode->i_op->set_acl)
+	/*
+	 * ACL changes are applied to the upper inode, so a lower inode
+	 * without ->set_acl() (e.g. erofs) must not fail the operation.
+	 */
+	if (upperinode && !upperinode->i_op->set_acl)
 		return -EOPNOTSUPP;
 	if (type == ACL_TYPE_DEFAULT && !S_ISDIR(inode->i_mode))
 		return acl ? -EACCES : 0;
-- 
2.50.1

