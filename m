Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.245.243.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434491;
	b=kLrl6l2XazF5mnH6edK0OsNL1QocdWvhjAvL/uCZXyFaKL1Xw3K/UJoBGbExgKkfZR1q
	 GI8Vl6KFTefELx3WrNxL6WiN15xDRsr9XIPuTW7uhFB5QDeajraYIjpuLXFMsF9ZMujkX
	 pQC5744+ARtQQ/zMDWv9GW3vq63BX+U2DSp9XOu4zmUCyGU1Swst32zF6dZuPF9RHBr6v
	 E3anZCjO9bwSGDzPeUfOFKjvWNuEcYksVpjLoNvgnvzXgjtEjLppSzX8AE9CkNcJQMMar
	 ecvPHwMFkHagMo20zobd++mmolEOTgZueYvA6PrAoa5coqRAg1WgwFX/35vm0Z8PAow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434491;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=JDu/BP57qHZwZvboKwGI0RmEuZz++rDiLuHRvWnhsGg=;
	b=v6JUWb6fqc972Rtar33/iUaj3doRS4cEKVBKjCGcu75cSDw9454AnjjIUCTdSZG8twlU
	 GIN062me+sLi00qNsHxuJcFj56WqK/igaDy27vm/RN2GaE4Q85vCTQHwlJpXnEPa15LVP
	 twQYyBFnJAsQZJgSWD6OY2KXuirONmnIT1iq8ZkRPiRFnq5YIJ2MpKVnIjWz5M7y8bPoJ
	 vqExBDf3TfARSg4xGjyYudl2g42Ysn/1Asd2yc4ivP0yztBD0TQxtDGnCfnaX0VwRAWDX
	 OwV2pWVufIGe60CvfPUVMWBJOSlBBa2IJ4MKcYiVGZFgu4Ex6tgLE3kIvlnV5UTYxUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=ZXFFRIao;
	arc=none smtp.remote-ip=44.245.243.92
Received: from pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.245.243.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0C9E606A31D;
	Wed, 16 Dec 2026 15:21:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0C9E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=ZXFFRIao
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797434490; x=1828970490;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=JDu/BP57qHZwZvboKwGI0RmEuZz++rDiLuHRvWnhsGg=;
  b=ZXFFRIaocqLkiVBhZaz8E2cO27Fsdnu7WngGo9vazi5MP27F/Ui6tTuJ
   1PtKaDxzacXAQCtOdda8Dj0jVB7vMzjRFo8OxxoVJgPLowOYsdXhBmIJr
   TpVEpWF7RtQ5J/uTkEmAKum5LQ6AaeGOcBH39d8XS+EeOvcvbt99Sb0Ls
   nm4TbDkU/80UW9dZRbHPs8x14xtUaSBnnncolFgdQi+xJxBQAlMB5G9KT
   oNIk73rr8c4D7/jTujwCWGq5ICrM6epiw/tGQ1se3C9dWE75YTgFFiNsp
   tD33dtJc8s/geJ8gPm98en6UThnXzbtobqYQLyouMiJMC0lQpnbO7ecyV
   A==;
X-CSE-ConnectionGUID: 5Vs/bZdFRmmxLWz+qh4j/g==
X-CSE-MsgGUID: 0yMldmz7Szu6mS8Vm5qZFA==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="36678139"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 15:21:27 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.53:25141]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.33.65:2525] with esmtp (Farcaster)
 id a3efe4c1-ab82-4e68-a693-17cd6aca9a46; Wed, 16 Dec 2026 15:21:27 +0000 (UTC)
X-Farcaster-Flow-ID: a3efe4c1-ab82-4e68-a693-17cd6aca9a46
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 15:21:26 +0000
Received: from dev-dsk-tnealt-1e-a142019b.us-east-1.amazon.com (10.96.136.176)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 15:21:25 +0000
From: Todd Neal <tnealt@amazon.com>
To: Miklos Szeredi <miklos@szeredi.hu>, Amir Goldstein <amir73il@gmail.com>
CC: <linux-unionfs@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: [PATCH] ovl: don't require ->set_acl() on the lower inode
Date: Wed, 16 Dec 2026 15:21:19 +0000
Message-ID: <20261216152119.638223-1-tnealt@amazon.com>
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
X-ClientProxiedBy: EX19D031UWC002.ant.amazon.com (10.13.139.212) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

ovl_set_acl() checks the real inode for ->set_acl(), but ACL changes
are applied to the upper inode, after copy-up if needed.  If the file
has not been copied up, the real inode is the lower inode, so setting
an ACL fails with -EOPNOTSUPP on lower fs that can't write ACLs, such
as erofs or squashfs, even though the same call succeeds once the file
has been copied up for any other reason.

Only check the upper inode, if there is one.  Upper fs ACL support is
still checked through IS_POSIXACL() on the workdir, and by
set_posix_acl() on the upper inode.

Fixes: d837a49bd57f ("ovl: fix POSIX ACL setting")
Signed-off-by: Todd Neal <tnealt@amazon.com>
---
This shows up with container image layers mounted as erofs lowers.

Reproducer, with the upper on xfs:

  mkfs.erofs lower.img src
  mount -t erofs -o loop lower.img l
  mount -t overlay ovl -o lowerdir=l,upperdir=u,workdir=w m
  setfacl -m u:1000:r m/f    # Operation not supported

setfacl -b also falls back to chmod() on -EOPNOTSUPP and exits 0,
leaving the ACL in place.

Tested on v7.4-rc6+ with erofs and squashfs lowers: setfacl -m/-d/-b
now succeed as with an xfs lower.  xfstests -overlay -g quick -g acl
(xfs lowers) shows no new failures.

The fix and the changelog were written with an AI coding assistant
(kiro-cli, claude-opus-5.5) and reviewed by me.

 fs/overlayfs/inode.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/overlayfs/inode.c b/fs/overlayfs/inode.c
index f1c6df39d0ae..1121a7a4a53b 100644
--- a/fs/overlayfs/inode.c
+++ b/fs/overlayfs/inode.c
@@ -542,11 +542,15 @@ int ovl_set_acl(const struct mnt_idmap *idmap, struct dentry *dentry,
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

