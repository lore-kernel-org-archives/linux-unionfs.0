Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796426070;
	b=18ysbq8vcxpbY08PRScbxqLwJgqYx4EZ+IriL5PjzuKJsiYX2bk8hObtK9v8Rp27GYnB
	 3ABAelQE/w8e/XM8irE23+wg8egNODfDcsTQLDMItXxi+OkrbQqKscWWn/nXKSKGeOO+W
	 iU+9UvENq/7zj/kcRQLmrl77mYjQ+DmxkDrt46mwoRl9n+1/UqXaYUYyHbWM8oNSYv0M/
	 BsxwxUp9fPeC/Mw9fEye5SMPql2PBdSGRpPx1ZDzEiSzHpAOCgtmQVcwZLqbmglQ+YVDY
	 HBM9wORxnB5/Q9VvDYroPNskq2R9FY6D565iTDY6tTZEBzDYT/DXcvQqFSP4u6s+Rqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796426070;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=laeChyiFgHJ7TDzKPHr2496UtTgEL20Bq1IL7RuZN4o=;
	b=gPRoJx0N1PB84LBUN5XuCb1Xf2Eqt8aQejhCFsvQVCsdqnu3X4oqdw2avVaLs0SEQ2RS
	 n8O7VzDuanw/CyPE6oEEYBx0WKuOVeB8nEumE9rCD1BzHymmKVXDGhcApIQWw18y8TKkm
	 7kyzkoAOuiecfrRXFCu51tc3B9MIk3LwqIeZeDIbJ7Ol1IGpP3J9Jp/2CjwHl/RxDK4cr
	 7BcOrEWEFnpNj+jl04gkf3vkeKyk0vNdwhc8p0UcmjFxyB8Pk1InTTNoRK4vArkumwEAS
	 AVkTr0tw3ynvYlmUAhZcG2oU88cEbpyylST41oZWHT54Ph9+k2brIjJlDO7U+DMO2jg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oDziOjbS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6089606A333;
	Fri,  4 Dec 2026 23:14:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oDziOjbS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796426069;
	b=yDUaxjprdaBS/YXLlzHlu8RITTy2Bwti3O4WCR3OwJJz8nl0I2BayspRIwijhwABBBDf
	 MLB6KNdhNI6jvwDh9kzaklpAqVeAk1EGGcrMsluq10qlEJIdI29t4Rjss93coYh8vEnLw
	 4hH0WplkqrqTN89zJkcNJguGxc8Jqrg5VVFoFcZr0YRHT38gf0XlUgaWB6jAfbdQPOI7J
	 Y41pyUobAmi3lB5N1EAEMYp2o/2pn79yzIAJ19o49rBBC7EMZfDHZybGriHW5kPlE1pqi
	 JlUss+5pNuu+wT0wKylPWIp+4fMCkH0REm4BHLRBdZgzftyXIMUcPd7wYm4s1Q8IrSA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796426069;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=laeChyiFgHJ7TDzKPHr2496UtTgEL20Bq1IL7RuZN4o=;
	b=LCbbIz34rz7Lr86ZqMUYamVQ9xnTxV2nVfPaOveyanTFjasyseADKEEHfCWaHyEp+8WS
	 EbtJRr3LPbdZi7StcBBMiQ8+9T4VbUf6Txr3W8QVpShVCs/9t/q9enR1jeBclROyYEWQe
	 h3Dpa3Sl1ZdsFkeQ+6fauGns2oMQR1JoeP6mr5t+dENxs4TrsqNGjci1FlcS4E7z9Y189
	 N0pQ73xyYSxwQhft2w7E6cYYpu2EpHML3i2TxsAMIVjbWs6ynfjlEeRCFRVXM1LvE3nou
	 XcSOIjEmi/gWb2FHtHNM/Bc7326n2h4kl6pYK42/HazeSctCCLWL3c5ciBNLgGeIGeA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E00371F00A10;
	Fri,  4 Dec 2026 23:14:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796426069;
	bh=laeChyiFgHJ7TDzKPHr2496UtTgEL20Bq1IL7RuZN4o=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=oDziOjbSUE60ghB+nks2rZ91qfsiPTTiKLao2xI3T56Vhm3R3s9PGm4eFe4chedlj
	 StakBqCGE4cquN4aQb1fLeosPl/FSJYetEXx7aLn155YfcNMHA4K7YdtnrRjugcy9L
	 Ip1kvvL2QhK5Yx67p7sGvfGgrA9nmi4+vh0tDEkbTAXtXwGMoNp1A994JpHai0E+an
	 kOcVvJiWhtxUF2N+Qs5FWtYYrOB1BDEw1IF4YZb29jVyHmE252AgZIKEIvuhHHF1nS
	 tIDnibvZfrDEEI1apT5G77iiPW3ohuatFq5HCsJ3ZOo5bNOfwaXUzIR50/UnDEuvgT
	 UG25SkiT5+FzA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4528F4DB4C;
	Fri,  4 Dec 2026 23:14:28 +0000 (UTC)
From: Song Yan via B4 Relay <devnull+imeoer.gmail.com@kernel.org>
Date: Sat, 05 Dec 2026 07:14:28 +0800
Subject: [PATCH v2] ovl: do not revalidate disconnected real dentries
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
Message-Id: <20261205-b4-ovl-disconnected-revalidate-v2-1-29c6dbd484c6@gmail.com>
X-B4-Tracking: v=1; b=H4sIAFNJE2sC/42OTQ6CMBSEr0K69hlaKqgr72FY9OcBz0BrWmw0h
 Ltb8AIuv2Tmm1lYxEAY2bVYWMBEkbzLIA4FM4NyPQLZzEyUouailKAl+DSCpWi8c2hmtJCLaiS
 rZoTTuZIVal1zgyxLngE7eu8D9/bH8aUfubdZt8RAcfbhsz9IfMv9PZY4cOguuhNNY7mS1a2fF
 I1H4yfWruv6BeJQ8dDeAAAA
X-Change-ID: 20261204-b4-ovl-disconnected-revalidate-58343ebb61ce
To: Miklos Szeredi <miklos@szeredi.hu>, Amir Goldstein <amir73il@gmail.com>
Cc: linux-unionfs@vger.kernel.org, fuse-devel@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Song Yan <imeoer@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796426067; l=3204;
 i=imeoer@gmail.com; s=20261204; h=from:subject:message-id;
 bh=OS4g8VE5HDtb7I5DyI/KG6LXlcQ3drFbZ2361SJ5ZhA=;
 b=Fa4OMiMZ68S8d3gIood+a1p5lxvbHiBv1Yz1mQEqaRsRuAK3hcwrX9x/nyVB+7ZdNwWsbmJm1
 6h0fR3b8zwkAMxzHow4ngml1VLT9/5XTCqJmAtIqd/3tQD9frG42hXr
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
lowerdir this fails persistently with -ESTALE: since v7.1 (commits
2396356a945b and 5a6baf204610) the d_obtain_alias() dentry has epoch 0
while fc->epoch starts at 1, so fuse_dentry_revalidate() returns 0
immediately; on older kernels fuse_get_dentry() invalidates the entry
timeout and fuse_dentry_revalidate() sends FUSE_LOOKUP(file_ino, "/"),
which fails with -ENOTDIR.  Because ovl_revalidate_real() turns 0 into
-ESTALE without dropping the overlay dentry, subsequent accesses keep
failing until the overlay dentry is evicted.

Reproducer with a FUSE lowerdir (index=on ensures origin decoding is
enabled for FUSE's null s_uuid even when redirect_dir/xino are off):

  mount -t overlay ovl \
    -o lowerdir=lower,upperdir=upper,workdir=work,index=on merged
  echo copied >> merged/f
  sync && echo 2 > /proc/sys/vm/drop_caches
  stat merged/f   # ok
  cat merged/f    # ESTALE

Check IS_ROOT(d) before fetching the parent in ovl_revalidate_real()
and return 1, matching VFS behavior.  The upper dentry is still
revalidated as usual, and a root or disconnected lower origin dentry
has no parent-child name binding to revalidate.

Fixes: a9d019573e88 ("ovl: lookup non-dir copy-up-origin by file handle")
Cc: stable@vger.kernel.org
Signed-off-by: Song Yan <imeoer@gmail.com>
---
Changes in v2:
- Check IS_ROOT(d) before fetching the parent in ovl_revalidate_real()
  as suggested by Amir Goldstein.
- Update Fixes tag to a9d019573e88 ("ovl: lookup non-dir copy-up-origin
  by file handle").
- Update the FUSE epoch regression version from 6.16 to v7.1.
- Keep index=on in the reproducer (FUSE leaves sb->s_uuid null, so
  ovl_lower_uuid_ok() disables origin decoding when
  ovl_allow_offline_changes() is true).
- Link to v1: https://patch.msgid.link/20261204-b4-ovl-disconnected-revalidate-v1-1-f9bf277d1a43@gmail.com
---
 fs/overlayfs/super.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/overlayfs/super.c b/fs/overlayfs/super.c
index e61aab199..94e1d00ce 100644
--- a/fs/overlayfs/super.c
+++ b/fs/overlayfs/super.c
@@ -95,6 +95,10 @@ static int ovl_revalidate_real(struct dentry *d, unsigned int flags, bool weak)
 		struct inode *dir;
 		struct name_snapshot n;
 
+		/* Like the VFS, do not revalidate a root or disconnected dentry */
+		if (IS_ROOT(d))
+			return 1;
+
 		if (flags & LOOKUP_RCU) {
 			parent = READ_ONCE(d->d_parent);
 			dir = d_inode_rcu(parent);

---
base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
change-id: 20261204-b4-ovl-disconnected-revalidate-58343ebb61ce

Best regards,
--  
Song Yan <imeoer@gmail.com>


