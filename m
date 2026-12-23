Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009397;
	b=2kvm+VsAYhNdB2p3qaujS7VFElLX3TkE/7KexgrBXxqIgyhrcHtd3UKuSB1ia3OPYiMX
	 x2n+NjQ/CrhQEj4pvY4RSERA4ECfjBS8HBTCjzNo/t77QfBVunyBsFHMXiiB7iYI59omQ
	 ZwgAP42APIhZWGm6IAhd2V2FZAIAl4qM06daXJg5+1NGg++w+DpNqlAYqZAznez4puVKn
	 X/a58vac7ZQI3hL2kgs8tnyRPqIZTqloKbsn0rgnqZYREIQqlQFSWMHiypFDxGP69w8BX
	 6B+WC+ptg6LTxBQ3pC9P5jDt/Ie1W9cvypkOh7Yd2AszMzqtkv6iKwO2+7G9NVBnM4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009397;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=+rCo3qxa2VXMqVdgNDXXWvIXMfVpDo6/H9sQBByJPf8=;
	b=lXgs2nCNDN4rP4WvrKQmCzMqgonYdFoPc4R2nbGp3c6P603mz8zytTPJvveBCjrEwl8t
	 P3gNuwgKcidXlLwQ29GXv+/YoP5rOMfyNl5aouJd5bpmxcalzd9lXx4fA44nLiIhy7Kj7
	 tktmiyiRgs+X6nt5L+oS/3yx7CpZM70Q4yk2umIPlSyvsDIYyL0eEWwXAZe6v8cgxo1PY
	 1OZYl29PAdZXcutu3X1s7N2AIfgfDc42tttapI8EENlmm0u0zLtsB39+WCJjd0p7hq9+0
	 xUvvEfgdgqTHViCjGEZKyXlJMtFjzqNbSVvl0SvY9Sy4dlilZhfRnGzfLMZa0YXpfgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ndwvBrR1;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62280606A690
	for <linux-unionfs@vger.kernel.org>; Wed, 23 Dec 2026 07:03:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62280606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ndwvBrR1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=+r
	Co3qxa2VXMqVdgNDXXWvIXMfVpDo6/H9sQBByJPf8=; b=ndwvBrR1FtJhiw2bHk
	fX35HPRrv0bKS+mGbL204UamFdQr1ATTHhcYeII5a05lwRr/aGQ14nI6j7WC4I5e
	ZUWBISYcCDt9Mu6+R3HhaPFOHIQasf0j+Cn3faW9qYY46VzjCtz2HgjOIzLR2vEh
	LOObvXbF5OOYfHXgS1TU/O+MY=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wDnr88kcitr3KDUQQ--.18207S2;
	Wed, 23 Dec 2026 15:03:01 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: linux-unionfs@vger.kernel.org
Cc: amir73il@gmail.com,
	miklos@szeredi.hu
Subject: [PATCH v3] ovl: enforce immutable on open-file modifications
Date: Wed, 23 Dec 2026 07:03:00 +0000
Message-Id: <20261223070300.727942-1-shawnq1@163.com>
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
X-CM-TRANSID:_____wDnr88kcitr3KDUQQ--.18207S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXr4fZF43Xr1kArW5ur43trb_yoWrXF1fpF
	Z8tayYgrWrGry7Wr1SqF4DZ3WYganrKFWUu34Iga48ZFnrKwnrtFW5KFy3KrW5JFy8uryY
	qF4DtrZrCF1UuF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UXjjgUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbCzwVLWWsrciUS2QAA3E

The immutable flag is stored on the overlayfs inode, while the upper
filesystem inode can remain mutable. A write-capable file opened before the
flag is set is dispatched to the upper file, bypassing the upper filesystem's
immutable check.

Use one locked helper before file operations that can modify data or size.
The helper rejects an immutable overlay inode, refreshes copied attributes,
and removes privilege bits for operations that modify file contents. Keep the
size-change check in ovl_setattr() for truncate and ftruncate.

Shared writable mappings are not mediated by this change.

Fixes: 096a218a588d ("ovl: consistent behavior for immutable/append-only inodes")
Signed-off-by: Shawn Shao <shawnq1@163.com>

---
Changes in v3:
- Replace per-operation checks with ovl_file_modify_prepare() and use it in write, splice, fallocate, and copy/remap paths.
- Keep the size-change check in ovl_setattr().

Tested: Full x86_64 bzImage build. Patched-kernel QEMU denied pwrite, ftruncate, fallocate, copy_file_range, and splice through pre-opened descriptors with EPERM; clearing the flag restored direct writes.

 fs/overlayfs/file.c  | 37 +++++++++++++++++++++++--------------
 fs/overlayfs/inode.c |  3 +++
 2 files changed, 26 insertions(+), 14 deletions(-)

diff --git a/fs/overlayfs/file.c b/fs/overlayfs/file.c
index 41a3daf3e0663..89e1178270f3a 100644
--- a/fs/overlayfs/file.c
+++ b/fs/overlayfs/file.c
@@ -303,6 +303,19 @@ static void ovl_file_modified(struct file *file)
 	ovl_copyattr(file_inode(file));
 }
 
+/* Called with inode lock held before modifying file data or size. */
+static int ovl_file_modify_prepare(struct file *file, bool killpriv)
+{
+	struct inode *inode = file_inode(file);
+
+	if (IS_IMMUTABLE(inode))
+		return -EPERM;
+
+	/* Update mode before checking suid/sgid bits. */
+	ovl_copyattr(inode);
+	return killpriv ? file_remove_privs(file) : 0;
+}
+
 static void ovl_file_end_write(struct kiocb *iocb, ssize_t ret)
 {
 	ovl_file_modified(iocb->ki_filp);
@@ -372,8 +385,9 @@ static ssize_t ovl_write_iter(struct kiocb *iocb, struct iov_iter *iter)
 		return 0;
 
 	inode_lock(inode);
-	/* Update mode */
-	ovl_copyattr(inode);
+	ret = ovl_file_modify_prepare(file, true);
+	if (ret)
+		goto out_unlock;
 
 	realfile = ovl_real_file(file);
 	ret = PTR_ERR(realfile);
@@ -436,8 +450,9 @@ static ssize_t ovl_splice_write(struct pipe_inode_info *pipe, struct file *out,
 	struct kiocb iocb;
 
 	inode_lock(inode);
-	/* Update mode */
-	ovl_copyattr(inode);
+	ret = ovl_file_modify_prepare(out, true);
+	if (ret)
+		goto out_unlock;
 
 	realfile = ovl_real_file(out);
 	ret = PTR_ERR(realfile);
@@ -499,9 +514,7 @@ static long ovl_fallocate(struct file *file, int mode, loff_t offset, loff_t len
 	int ret;
 
 	inode_lock(inode);
-	/* Update mode */
-	ovl_copyattr(inode);
-	ret = file_remove_privs(file);
+	ret = ovl_file_modify_prepare(file, true);
 	if (ret)
 		goto out_unlock;
 
@@ -550,13 +563,9 @@ static loff_t ovl_copyfile(struct file *file_in, loff_t pos_in,
 	loff_t ret;
 
 	inode_lock(inode_out);
-	if (op != OVL_DEDUPE) {
-		/* Update mode */
-		ovl_copyattr(inode_out);
-		ret = file_remove_privs(file_out);
-		if (ret)
-			goto out_unlock;
-	}
+	ret = ovl_file_modify_prepare(file_out, op != OVL_DEDUPE);
+	if (ret)
+		goto out_unlock;
 
 	realfile_out = ovl_real_file(file_out);
 	ret = PTR_ERR(realfile_out);
diff --git a/fs/overlayfs/inode.c b/fs/overlayfs/inode.c
index b2cf151b10886..bebaf23a1547a 100644
--- a/fs/overlayfs/inode.c
+++ b/fs/overlayfs/inode.c
@@ -26,6 +26,9 @@ int ovl_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 	bool full_copy_up = false;
 	struct dentry *upperdentry;
 
+	if ((attr->ia_valid & ATTR_SIZE) && IS_IMMUTABLE(d_inode(dentry)))
+		return -EPERM;
+
 	err = setattr_prepare(idmap, dentry, attr);
 	if (err)
 		return err;

