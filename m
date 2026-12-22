Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938214;
	b=PwziE36QZhbzjEke2Pdv2sWxbh1GoRoX3COWkW3Hy6I79cGmEQZnNF3wZQoGVf7eu5Vt
	 BbD+AmnyWg7iPHFbLvcGOHKfk0a89uFZ4YeJDSv97paAVJHkwEVKGAolMoiF/cw28u42n
	 8BtJfIyvdQnLU4/J5nGz71Ddgi+f/wQsxYY/GxiOgHoHyqW0K0U6MsbEh+4yrH+ilkG4L
	 SvntULIIYF8wB5n7gKVo5uzVOJ6CT/jDjFIFf9Ew64ifCKtdsQnUi9HsE3AOsWSIZaIWm
	 SY98cOlCnraj9W5RTVMMK6UcCNSxbi7V8dmReGJj3FJhia88aiHj/wsuWjR6BRebdrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938214;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=1Leg8SuOoL+Yok+m7tCqLnRs34LsFekg4RY/iHeWI98=;
	b=e2nE1qBqmJIs9RW6+5n5hc5RbSAfrYYhzuyxDzAF1T48NULPzUr0HvJ1KZvEyX5WFNFF
	 G9B69INWbwK1kleohTjG0Ebrhz/rUn2IFnEknhhHHudlvYD4q3KE+2UbHTip+LvLWmf+b
	 PoJaRTMNrVAEedhz3yhMwpfNXW7gy/GpzJOuzJc4yDA8/qnHIEEiLv7eVxIB/nDiUNsPf
	 Zo4NBjVohOJCUBfQu1IiFjQeyVfLj5VDiFW7OFgOkxcmboe9IllYq/CD/fkWQ52EhD+x+
	 YrQVvJWhltSeAj7QTLBvsXfrBWvzbxKf4V2zH334XKXKdwYO+WGbuiWe9q3dw+sBVhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kFUMCsJh;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55DF8606A33D
	for <linux-unionfs@vger.kernel.org>; Tue, 22 Dec 2026 11:16:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55DF8606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kFUMCsJh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=1L
	eg8SuOoL+Yok+m7tCqLnRs34LsFekg4RY/iHeWI98=; b=kFUMCsJh5tHdqN2+fZ
	PvSx3A4nu6ztCY8oGnBh/SBlIxZcBeR04y02+yN842AdNEtbI+0wCnGmPOcaNNRD
	HNDqvkfpP/N3h35qD5zYGOLFXxv2830uQ61zhCRwjHtMCCBQjTYs19vr5OWumXlq
	lCnIWubzcbP5iGVd2RPGngtZA=
Received: from shaos.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgCHjZkZXCprXKAENQ--.39044S2;
	Tue, 22 Dec 2026 19:16:42 +0800 (CST)
From: shaos <shawnq1@163.com>
To: linux-unionfs@vger.kernel.org
Cc: Shawn Shao <shawnq1@163.com>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Amir Goldstein <amir73il@gmail.com>
Subject: [PATCH v2] ovl: reject direct writes on immutable files
Date: Tue, 22 Dec 2026 11:16:41 +0000
Message-Id: <20261222111641.216769-1-shawnq1@163.com>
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
X-CM-TRANSID:QCgvCgCHjZkZXCprXKAENQ--.39044S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxWF18Xw4DKr4Uur48GFWUCFg_yoWrJFy3pa
	n0ya4YgrWrWry7Wrna9F4qva4Y9Fs7KFW7u340g3s7ZF9rWw17KFWrKa47tF45JryxXrWj
	qF4qkrW7uF47CaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pR20P-UUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC0BqCkGsqXBrM+AAA3r

From: Shawn Shao <shawnq1@163.com>

OverlayFS keeps immutable state on the overlay inode while the upper
inode remains mutable. Write operations through an already-open overlay
file are dispatched to the upper file, so the upper filesystem does not
see the overlay inode's immutable flag. Direct writes and other
inode-changing operations can therefore succeed after the flag is set.

Check the overlay inode's immutable flag under its inode lock in the
write, splice, fallocate, and copy/remap paths. Reject size changes in
ovl_setattr() as well, covering truncate and ftruncate.

Shared writable mappings remain outside this change. Neither mappings
created before the flag is set nor new mappings through a pre-opened
descriptor are revoked or checked here.

Fixes: 096a218a588d ("ovl: consistent behavior for immutable/append-only inodes")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Changes in v2:
- Remove the VMA operations wrapper and the drain/unmap logic.
- Add narrow checks to direct write, splice, fallocate, copy/remap, and
  truncate paths.
- State explicitly that shared writable mappings are not covered.

Tested: Full x86_64 KUnit-enabled bzImage build. On an ext4 upper, writes
through a pre-opened FD, splice, fallocate, copy_file_range, and ftruncate
returned EPERM after the overlay immutable flag was set. Existing and new
shared writable mappings remained writable. Clearing the flag restored
direct writes. An ext4 immutable-file control denied pwrite().

 fs/overlayfs/file.c  |   21 +++++++++++++++++++++
 fs/overlayfs/inode.c |    3 +++
 2 files changed, 24 insertions(+)

diff --git a/fs/overlayfs/file.c b/fs/overlayfs/file.c
index 41a3daf3e0663..27159c8090792 100644
--- a/fs/overlayfs/file.c
+++ b/fs/overlayfs/file.c
@@ -303,6 +303,11 @@ static void ovl_file_modified(struct file *file)
 	ovl_copyattr(file_inode(file));
 }
 
+static int ovl_fileattr_check_write(struct inode *inode)
+{
+	return IS_IMMUTABLE(inode) ? -EPERM : 0;
+}
+
 static void ovl_file_end_write(struct kiocb *iocb, ssize_t ret)
 {
 	ovl_file_modified(iocb->ki_filp);
@@ -372,6 +377,10 @@ static ssize_t ovl_write_iter(struct kiocb *iocb, struct iov_iter *iter)
 		return 0;
 
 	inode_lock(inode);
+	ret = ovl_fileattr_check_write(inode);
+	if (ret)
+		goto out_unlock;
+
 	/* Update mode */
 	ovl_copyattr(inode);
 
@@ -436,6 +445,10 @@ static ssize_t ovl_splice_write(struct pipe_inode_info *pipe, struct file *out,
 	struct kiocb iocb;
 
 	inode_lock(inode);
+	ret = ovl_fileattr_check_write(inode);
+	if (ret)
+		goto out_unlock;
+
 	/* Update mode */
 	ovl_copyattr(inode);
 
@@ -499,6 +512,10 @@ static long ovl_fallocate(struct file *file, int mode, loff_t offset, loff_t len
 	int ret;
 
 	inode_lock(inode);
+	ret = ovl_fileattr_check_write(inode);
+	if (ret)
+		goto out_unlock;
+
 	/* Update mode */
 	ovl_copyattr(inode);
 	ret = file_remove_privs(file);
@@ -550,6 +567,10 @@ static loff_t ovl_copyfile(struct file *file_in, loff_t pos_in,
 	loff_t ret;
 
 	inode_lock(inode_out);
+	ret = ovl_fileattr_check_write(inode_out);
+	if (ret)
+		goto out_unlock;
+
 	if (op != OVL_DEDUPE) {
 		/* Update mode */
 		ovl_copyattr(inode_out);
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

