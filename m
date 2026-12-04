Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796354361;
	b=Tae33LGjpo4KEdAE0l8jN5UMsEPKKeNFkPoscVLh9iJnlLnr2k06d/90G5f2SKntB/5F
	 buyu7/NmGKSOYpCENrpJ9MpoYFDCsC04Hfw607AXHStWrIV3slZ9GPfEdNAk0w3015YrK
	 u74lrPrazHL4BFnshPXNBVk1xoWBd2atx9WW4qmNj0XmYytfj6D81n/YIgKzkh7cmKIRr
	 oFu0M/90jR4mohLo7wBIh7wUau9iPuYQQFf1aqXlsGO81TViL+pmz2f63ZPwR3LJ3VW93
	 4td1HcrxgwoI2dM8KXSpzpDOA93OOmlMi8hgNtRn8q79EI3/x2eMzKC/TbtTpMIO89g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354361;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jyWzOk9UksVCj1waz3KfzXPSx3zAppfk5mLDa/+T28M=;
	b=Ep5j8JmtnLGf/PkZOEO6x77okl8sqmTusR+F21ZxJ5/ZM9IMWhO6JFHw6gSVPe4miYS6
	 q6Ch76CMaTbbsipIx12DSOlacKCx/clGkGjNzm+gY6geAe1JhKGlgbPVU0sFEo9vaD/6F
	 oNgzLQFJ+0WWalEPILpS3oZA0bLAHrs1dZgdwcaUXj8HAP92rT69n8j0OCh3IuOcbLuN9
	 QcRRA+kbnVJ42q5NBXshJcoOYBc5EHOPFtX4Boeu7qEYjftPgsGiJTohRabwS+Fov9JP4
	 31CTBvPxhVLE7O48TCK8I/BquPS0e/fUU0rT9UB/fqPgI4gkwZy9cLiftQRl4V2BCOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="a/Ebnwg6";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6E26606A337;
	Fri,  4 Dec 2026 03:19:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a/Ebnwg6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796354361;
	b=f7sM8nqWAnHrukUh4sThsGTVw541wZE+oJcuR77bmAcyrwkjlgxsHKZHGCqTIp6JtugS
	 ItxCGhxZpE6tSSXbNqmww7+yyml+xB/8ASs+dkdfwlmz5ThKvN/jRLWSpFmXs+5XEqQte
	 RUH5+sTEc9AnVcPqxLqBoj6jI4UDYIbNMnhoUoGlcy8WsVyEYAidvrvQ7gc88lYnboJAT
	 4+9ZL9WQqr6QnirhKKAhcDtOdBXK1nNS/2JtSm//hA84firxHhMPcKDsqSqcxxyrW77vW
	 qQfitg9xGtQWQBvZ/BtvvpB+JS3gpNQIcdRvSIUYZNsReuCjYVgT2Xioz3qdVn18OxQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796354361;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jyWzOk9UksVCj1waz3KfzXPSx3zAppfk5mLDa/+T28M=;
	b=RbkjLsUY0ZBUkWKClxfxML6SEBRQRHy8DsLuH0/cdrEP93a5flx52fxsuzR7tXsthtQA
	 huh+AUqofms6p7d6ZcMogQuJosWC0JLXazlUsqoZ/4vHOtrrR0xFmj/cvTn4QIlWsp32N
	 /Z3hOExakYBcMnXENOPQIXn+VjtzCQAoeHOlqyGebP1pET8yi/mrrDlz11KnUsmzOjcDo
	 6R8HghLi0r9ccNVwy0KUksY4Ia1N+3MTlYSW3aCKgluIQX9Njp9eiGjWKOsxTtyBIhoHh
	 EawtP0n3Jw8TV5ABxsZOkWG8yI3inpow4VCNatK1C/GzgHsCCF2kfM2ba1Ygfci6UDA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2A1741F000CE;
	Fri,  4 Dec 2026 03:19:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796354361;
	bh=jyWzOk9UksVCj1waz3KfzXPSx3zAppfk5mLDa/+T28M=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=a/Ebnwg6/KrgQhzBI4pyolzRXWKHsjqIe1JHaWe8D0NmK/66KkekZY47a9OP2F9TP
	 80ud2bQ147OPp90ObMtCCnoH/z7ZJ4ZupBWhheC24RK45ERfkCB4BoMHOTXCWPpZvW
	 FzukrYwvgFe5aqEfOA2RQZqeQ0Lhbd+vk+Yhl8LvLXvOfvM7F0Qsm4JwVnVtUXcswV
	 Rheun7ECYdAajurl4EihdgK6z4tsq9OKQ0wbdEEwr7dPTVkNDJBHXSTXozfTdZEEIp
	 gMwkZ1kFzoMqePI3g7WuIagKNR3eIHUJ/pq+SnIjjpmRmUvzBVMVZ69Bu5Lz9zRZFp
	 xVQ2kKllO5GuA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7D5744D8B0;
	Fri,  4 Dec 2026 03:19:20 +0000 (UTC)
From: Song Yan via B4 Relay <devnull+imeoer.gmail.com@kernel.org>
Date: Fri, 04 Dec 2026 11:19:19 +0800
Subject: [PATCH] ovl: do not revalidate disconnected real dentries
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261204-b4-ovl-disconnected-revalidate-v1-1-f9bf277d1a43@gmail.com>
X-B4-Tracking: v=1; b=H4sIADYxEmsC/yWNzQrCMBAGX6Xs2YUmjUV8FfGQn09dKYlk2yKUv
 rtRj3OYmY0UVaB07jaqWEWl5Abm0FF8+HwHS2pMtrejsb3j4LisEyfRWHJGnJG4iX6S5Gfw8TS
 4ASGMJoJa5FVxk/dvcLn+WZfwbN63Svv+AdcocKOCAAAA
X-Change-ID: 20261204-b4-ovl-disconnected-revalidate-58343ebb61ce
To: Miklos Szeredi <miklos@szeredi.hu>, Amir Goldstein <amir73il@gmail.com>
Cc: linux-unionfs@vger.kernel.org, fuse-devel@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Song Yan <imeoer@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796354358; l=2687;
 i=imeoer@gmail.com; s=20261204; h=from:subject:message-id;
 bh=xDICKJOiZq9t5vo9OxkPVFFHTyrwXGyf2paYlLCkvhs=;
 b=6Q0jT4yTKX+U2lK0lgiB1HThNCf4NK5w/tvWpz3ehjmMdVvkxwrWpVjSiOZjC8wkhSx9SoUl2
 H+vkgwKNTvADTnNP0rDRJEo3pB6mXhSHrjC4mw7HRTIUT+Bk9g+QOyV
X-Developer-Key: i=imeoer@gmail.com; a=ed25519;
 pk=5RgsvI1vnl2kzcLzb8lP5SsJnzoa+D6+3MfSpqRukEY=
X-Endpoint-Received: by B4 Relay for imeoer@gmail.com/20261204 with
 auth_id=1736
X-Original-From: Song Yan <imeoer@gmail.com>
Reply-To: imeoer@gmail.com
Content-Transfer-Encoding: 7bit

From: Song Yan <imeoer@gmail.com>

When looking up a copied-up non-directory file with a lower origin
after dcache eviction (e.g. drop_caches=2), ovl_lookup() decodes
trusted.overlay.origin via exportfs_decode_fh() -> d_obtain_alias() and
stores the resulting disconnected dentry (d_parent == d, d_name == "/")
in oe->lowerstack[0].dentry.

On the next cached lookup, ovl_revalidate_real() invokes
d->d_op->d_revalidate(dir, &n.name, d, flags) on that disconnected
dentry, passing d's own non-directory inode as dir and "/" as name.
VFS never calls ->d_revalidate() on IS_ROOT() dentries, and on a FUSE
lowerdir this fails persistently with -ESTALE: since 6.16 (commits
2396356a945b and 5a6baf204610) the d_obtain_alias() dentry has epoch 0
while fc->epoch starts at 1, so fuse_dentry_revalidate() returns 0
immediately; on older kernels fuse_get_dentry() invalidates the entry
timeout and fuse_dentry_revalidate() sends FUSE_LOOKUP(file_ino, "/"),
which fails with -ENOTDIR.  Because ovl_revalidate_real() turns 0 into
-ESTALE without dropping the overlay dentry, subsequent accesses keep
failing until the overlay dentry is evicted.

Reproducer with a FUSE lowerdir:

  mount -t overlay ovl \
    -o lowerdir=lower,upperdir=upper,workdir=work,index=on merged
  echo copied >> merged/f
  sync && echo 2 > /proc/sys/vm/drop_caches
  stat merged/f   # ok
  cat merged/f    # ESTALE

Skip ->d_revalidate() in ovl_revalidate_real() when parent == d.  The
upper dentry is still revalidated as usual, and a disconnected lower
origin (or mount root) has no parent-child name binding to revalidate.

Fixes: 5be1fa8abd7b ("Pass parent directory inode and expected name to ->d_revalidate()")
Cc: stable@vger.kernel.org
Signed-off-by: Song Yan <imeoer@gmail.com>
---
 fs/overlayfs/super.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/fs/overlayfs/super.c b/fs/overlayfs/super.c
index e61aab199..51150b4e8 100644
--- a/fs/overlayfs/super.c
+++ b/fs/overlayfs/super.c
@@ -104,6 +104,15 @@ static int ovl_revalidate_real(struct dentry *d, unsigned int flags, bool weak)
 			parent = dget_parent(d);
 			dir = d_inode(parent);
 		}
+		/*
+		 * A disconnected lower origin dentry or mount root has no
+		 * parent directory or real component name to revalidate.
+		 */
+		if (parent == d) {
+			if (!(flags & LOOKUP_RCU))
+				dput(parent);
+			return 1;
+		}
 		/* In RCU walk the dentry name may go away at any time */
 		if (!take_dentry_name_snapshot(&n, d))
 			return -ECHILD;

---
base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
change-id: 20261204-b4-ovl-disconnected-revalidate-58343ebb61ce

Best regards,
--  
Song Yan <imeoer@gmail.com>


