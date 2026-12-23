Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797987329;
	b=BmaWUz8ySORGD63FTMtKDSs4PZp0DfsLVP8+grIw9Hxh18fNxbJnRq8YqBIsaK9qBOFf
	 UudXfBwxQl3WCZCq3ufGnbMb5Gfv37JGwSl9ezvgZrHOdpn+zTdRUTgDt4LGaPQ9CgBWA
	 WYf/tjdipYw1mJu2YCIsfBRi8fBIBBnQivN2OqlLjN0ymHSpP0rTOeO+MuTLpEYUzGW0+
	 +vWFs7T+dlmDMXEqj+kViq8+seWGQCdkOh5JlRu37ka6OWmk7TvXb/uMFE+xi+MkJG6RT
	 huN8so8Iafo2269RnWXHfM6m7lLatrbMnJH+hVyMihtVITnfIycsEbolwXV28Gi1MHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797987329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=nSwZcHPVgJZoB7hA8ONcfgHGle36DdLcRus7/kfNtfM=;
	b=ldB9sfKLgjTZEImoHa96+jhqAVwE0hXTJiALNjudbzAo/WjFk96LaR+Bv5xwA7Zzak0o
	 w2mCUXBbhnTeipMUzc+OBHLNwZh5KjpU+2kvNL51YDZk1OySfZzDcU3CdNDdf2uO6n/3N
	 1BXg8QmG63tjo0WPbYJv1S1brzbAbfYBB0v3asFxC07uPb/SAVOvttLUbOjq7Q0bXPzOb
	 84V+rz2oa4++wXBec+r07IcKhy1I0FoCwsMysoLbjVsnqR94pf3trIBhF66p2/+gcf+hJ
	 dsXv9D9MV3Tb/bsjOCF8WcdtxyJOX0d3juqzmWqpdlLIK51EXfm5cJjCwDn8A/DZRGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dcrBmTlY;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13E84606A333
	for <linux-unionfs@vger.kernel.org>; Wed, 23 Dec 2026 00:55:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13E84606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dcrBmTlY
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8f2384e6587so613535b3a.1
        for <linux-unionfs@vger.kernel.org>; Tue, 22 Dec 2026 16:55:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797987327; x=1798592127; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nSwZcHPVgJZoB7hA8ONcfgHGle36DdLcRus7/kfNtfM=;
        b=dcrBmTlYoxoE6J+Q8DijupGWC7fS6ZEOtaI/alRyQbrbu8gFMNh3SDa+SKiriGSIC1
         SE6mX/WUNEI6n/PTOJEaEsjcJYDFRI6bdkuNf0vcCxWyt/uEfMO6PMlK81BVHCt7SlPP
         Ur9WOL25Ugjn2Gy8ASeSlvicxexZ468tRcV3Ok6N85bvp5tTWB2cMatKO1mK665FvJ41
         eymxC9VBnvmxJMd3z2Zgi0bYPACV+gSALWyvCfZSJDMYv06aU1+EA4k20Zj2Jl7Lyaj9
         57jU9eBCs96XtPsdgi+z9Xyr+pb+zODwnk8OEjvkR68tQVMHIkeFwYrAeNFYBIi/8zC0
         4LWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797987327; x=1798592127;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nSwZcHPVgJZoB7hA8ONcfgHGle36DdLcRus7/kfNtfM=;
        b=FHQmJUs0r38BweqBIK+bfsZ5f7vzhR9ZM5AdEqgULxj5rrZmrcreVFq6IKZDcX+oLA
         mYvYTthVEH8RCjn+MvKCTKWQMK14IlZxdnzCv/y7EOowEXaD1bR2Yk/GnRncv4dx+c+E
         Xve1uZ8upL+Vj2WzYfb36G9VN0Rv+U6bLS+mZ2K9qpgxDEoCtH9Fc5BvHGT6M+cXVq7R
         HS8wuFJ9Sw7oWTtN/mcli3RV7X+rS+x39dYjAaSj6SIcHLV9wmM4d8+UOcP1vy/wFNYQ
         1WqQcTOb8I3+C7kEAtkzaOGt9MGrQhp9QNTBRAyMyArYhWVE759AcwkGFaeAZEjPtVom
         F79A==
X-Forwarded-Encrypted: i=1; AL+hErHvNnnxtcwSLNtGMwGnMPjhSodzTnbwzIjH3NAp3SKQFdEyQEn6jNmhJ5ALmGhRxcG8ccwHgMOP4D69XvbS@vger.kernel.org
X-Gm-Message-State: AB4q+uHMcTQIyP2Bq3mDXBT7+pyNrKsLW9Ng9aeFe/wNzE6qwX91IY0Q
	ZtW4CjRPQA6PRVp87rl2KNs/Zr0HpbV+z1ArMLpW8gAsgB0K6ega73k6
X-Gm-Gg: AZFdTZd9UcyGhrC8ak5m1aXBeHW/tN7oOpErDV9ygR8N8hWyr53GOqTVxOUkcoNQCx4
	T/iTg592uM+zZ7SwGOdCSSGMiszI/Ny82L8jqqwlQnjs+3AXmeegCW4eYIPuTvCyoBp6ahZVgq2
	MmT8XXq7KCChk4IgaAYqsLt2PlRaO71/bWXJvAUhZ6sviJg2YIr97kuNTUYszRC4/yhwJZ3FIIU
	jDsVRT964+8rdI0nxlhEjFcmT4pGK1682qxLyaaKDgLJC8cFjUUcQGgpouX5SxdYIpSSS2uzCT4
	tf1EdDuowkj/18QnJFcHqcPdjUK1EXPfbmH1YBozCch1TvSwTr8qzelM6sSDfuAyOqu3gVdzcVs
	hqlY+ZPFfOTv/1uNaU8aX4eQtZaD6AkqCKSI8T65yEQHUR6SwX/5mZYGMlKVMRlr73OMgf1LU+i
	7oInm2tG9jlk4gofobV9VhxBKQsmGoTrEc7ZzGtXhv3uWoRYd3s4XeKaGkdNqAfsUy+Ria1Nd6l
	q7KxpwxuSYbkLfySgW7y8b8CYhoZsuoPF+5/KULeruulx1/60jQf8wrqwQ06BDJPyy+/RU1Pqrd
	fEKc/F+9i21txk0+n6HF60cKV+3aZR19KDuPEVt3ca4rLRjTu5VHbVc=
X-Received: by 2002:aa7:8883:0:b0:8f2:2cb8:2f8e with SMTP id d2e1a72fcca58-8f274c1076fmr2971422b3a.1.1797987327254;
        Tue, 22 Dec 2026 16:55:27 -0800 (PST)
Received: from [127.0.1.1] ([137.132.214.135])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246264551sm9361411b3a.30.2026.12.22.16.55.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:55:26 -0800 (PST)
From: Yeqi Fu <tombox1337@gmail.com>
To: Miklos Szeredi <miklos@szeredi.hu>, Amir Goldstein <amir73il@gmail.com>,
 linux-unionfs@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] ovl: avoid unnecessary copy-up on failed setxattr
Date: Wed, 23 Dec 2026 08:55:23 +0800
Message-ID: <179798732325.516773.5336241394289926312@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Calling setxattr() or fsetxattr() on a lower-layer file with XATTR_CREATE
when a user.* attribute already exists, or with XATTR_REPLACE when it
does not exist, fails with -EEXIST or -ENODATA as expected, yet
ovl_xattr_set() triggers a full copy-up before discovering the error. On
a failing call, the file is copied to the upper layer, st_ctime changes,
and under default index=off a multi-hard-link lower file is silently
split into two separate inodes (st_nlink drops from 2 to 1 on the target
path while the sibling link keeps st_nlink=2), diverging from ext4, XFS,
Btrfs, and overlayfs's own removexattr() path.

Before calling ovl_copy_up() for an upper-absent inode when exactly one
of XATTR_CREATE or XATTR_REPLACE is specified for a non-private user.*
attribute, probe the lower inode with __vfs_getxattr() under
with_ovl_creds() so the existence check does not introduce a MAY_READ or
LSM getxattr permission check on a write path. Limiting this pre-check
to non-private user.* attributes avoids altering semantics for namespaces
such as security.* where LSM hooks (e.g. security_inode_copy_up_xattr())
may discard lower attributes or create new ones during copy-up.

Return -EEXIST immediately if the attribute already exists for
XATTR_CREATE, or -ENODATA if it is missing for XATTR_REPLACE. If the
lower filesystem returns -EOPNOTSUPP (for example, a lower filesystem
without xattr support under an xattr-capable upper filesystem), fall
through to copy-up so the upper layer returns its expected result instead
of turning XATTR_REPLACE -ENODATA into -EOPNOTSUPP. The existing !value
removexattr() path and post-operation ovl_copyattr() call remain
unchanged.

Signed-off-by: Yeqi Fu <tombox1337@gmail.com>
---
diff --git a/fs/overlayfs/xattrs.c b/fs/overlayfs/xattrs.c
index 8f3d3f5..dd59611 100644
--- a/fs/overlayfs/xattrs.c
+++ b/fs/overlayfs/xattrs.c
@@ -42,12 +42,31 @@ static int ovl_xattr_set(struct dentry *dentry, struct inode *inode, const char
 	struct dentry *realdentry = upperdentry ?: ovl_dentry_lower(dentry);
 	struct path realpath;
 
-	if (!value && !upperdentry) {
-		ovl_path_lower(dentry, &realpath);
-		with_ovl_creds(dentry->d_sb)
-			err = vfs_getxattr(mnt_idmap(realpath.mnt), realdentry, name, NULL, 0);
-		if (err < 0)
-			goto out;
+	if (!upperdentry) {
+		int mode = flags & (XATTR_CREATE | XATTR_REPLACE);
+
+		if (!value) {
+			ovl_path_lower(dentry, &realpath);
+			with_ovl_creds(dentry->d_sb)
+				err = vfs_getxattr(mnt_idmap(realpath.mnt),
+						   realdentry, name, NULL, 0);
+			if (err < 0)
+				goto out;
+		} else if ((mode == XATTR_CREATE || mode == XATTR_REPLACE) &&
+			   strncmp(name, XATTR_USER_PREFIX,
+				   XATTR_USER_PREFIX_LEN) == 0 &&
+			   !ovl_is_private_xattr(dentry->d_sb, name)) {
+			with_ovl_creds(dentry->d_sb)
+				err = __vfs_getxattr(realdentry,
+						     d_inode(realdentry),
+						     name, NULL, 0);
+			if (err >= 0 && mode == XATTR_CREATE) {
+				err = -EEXIST;
+				goto out;
+			}
+			if (err == -ENODATA && mode == XATTR_REPLACE)
+				goto out;
+		}
 	}
 
 	if (!upperdentry) {

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
