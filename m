Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579776;
	b=ygyKebjBZjZaHqsPYZVx6bfpwGkMYwRCwn0uiXVKa00i3xUVFna4p21TlkCWNl/PjxpY
	 chIW46otoXqjJyaNJhhwzGAPq4U/677yMVusR8HPWWLaApkVdt95EwrB+cly1NfG6Wkz8
	 dyAqDLnmxUovFvwRD2nXBNZfRE3NT+2c3hcT3RuLXJqLUh5f8FWN2+Nf+t2MmtxeRxdrG
	 btRjz5Gl6KAPJlBi2hJbO0Y4p9rs9lHEu+xkAHHBZTRtwSqXdUUIOLTP+7q660JDXZIQv
	 qugjO4Vd8h9vahSs3zd9iYCD5S7oIZP+MJiudchdi+I6OPzLDL6+VBRruifRXHSthOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579776;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=zGbxBMUITFkLKO00dOsLlZkuZOmUmVmPpwAR7IbNhjU=;
	b=NCMxKUMEpN0p7JhbxveVmbDpnBXeZ75pX/6u0foDiotcHA0XLkaEkNjRMapZiL33FQif
	 zy4m83rU5YtEvJIfZLktrHQADlNYzEvbgPMpud+45YGy+iY0/gCyrM0MbNAEC4UXYxvc+
	 bhwiy6cXi+5R6PRHOpGr5S7+ABie46E+28SoLHzu9QGXHGiAR5jpUUI1R2ZbE16+JbVdE
	 3SXcBzsoLc+DbPoOj6ZcwNAZBb/gIYDqWLpT5dUP1OeCKm4gsBIMxEod3QGKx1DeNzvMX
	 6naq3C1ydOEZgaFEc4T7UpwPsTYJfCrGDQlcEoTI/Yp+/z47sb9dskIeXq7dR8YD2xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=L9DMTQ6C;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC471606A32D
	for <linux-unionfs@vger.kernel.org>; Fri, 18 Dec 2026 07:42:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC471606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=L9DMTQ6C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=zG
	bxBMUITFkLKO00dOsLlZkuZOmUmVmPpwAR7IbNhjU=; b=L9DMTQ6CLoCb5JX3uh
	v9oKE0p49KcR/7pIxbhgs1JXq3FIjnLE/5A1rveAeTvlG3APbsetJvu2D9hNiOLO
	6XI4gh1Kzv82rwVGs5RwcVgLNRW6BZ/Fv1jtz6KXcuZY/rtzCAjoKng2z8wvtJPw
	Rsck53Pm0G9rUnYOhP59NM52Q=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD3f7Pv4yRrx48rPA--.42085S2;
	Fri, 18 Dec 2026 15:42:40 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: linux-unionfs@vger.kernel.org
Cc: miklos@szeredi.hu,
	amir73il@gmail.com
Subject: [PATCH] ovl: enforce immutable on existing writers
Date: Fri, 18 Dec 2026 07:42:39 +0000
Message-Id: <20261218074239.141064-1-shawnq1@163.com>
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
X-CM-TRANSID:_____wD3f7Pv4yRrx48rPA--.42085S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3WF15ur1fWry8ZF43GF4Durg_yoW3urW7pF
	Waya4Yqrs5JasFgF1ftF4qv3WY93Z7JF4UZryUW34Fv3Wagr1ayFZ7KFyayF45JrWkGrW2
	qFW5KryUCr45ur7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UCsjbUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8hAZJ2sk4-DaTgAA3U

ovl: enforce immutable on existing writers

OverlayFS stores immutable state in the overlay inode while leaving the
upper inode mutable. Writes through an already-open overlay file are
dispatched to the backing file, and shared writable mappings use backing
VMA operations. After FS_IMMUTABLE_FL is set, these paths can still modify
the file through a descriptor or mapping acquired earlier.

Check the overlay inode flag in write and splice paths. Wrap writable shared
mapping callbacks so page_mkwrite and pfn_mkwrite reject writes while the
virtual immutable flag is set. Drain outstanding writes and unmap existing
writable PTEs when setting the flag.

Fixes: 096a218a588d ("ovl: consistent behavior for immutable/append-only inodes")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested: Full x86_64 QEMU baseline/candidate kernels with ext4 upper and
    tmpfs lower; unprivileged open-before-immutable pwrite, splice, and
    shared-mapping tests; ext4 control; scripts/checkpatch.pl --no-tree
    --strict (one documented warning for the mutable per-VMA
    vm_operations_struct copy).
Related prior art: the 2019 generic immutable/open-fd discussion
    and October 2026 backing-file discussion are described in the Gist; this
    report tests the OverlayFS virtual-flag path.
Reproduction material: https://gist.github.com/shaos26/c5adc37c5e16f0fc1ff900b2ae4a194e

fs/overlayfs/file.c  | 117 +++++++++++++++++++++++++++++++++++++++++++++++++-
 fs/overlayfs/inode.c | 23 +++++++++-
 2 files changed, 137 insertions(+), 3 deletions(-)

diff --git a/fs/overlayfs/file.c b/fs/overlayfs/file.c
index 7433220d4ad6c..e651602343e48 100644
--- a/fs/overlayfs/file.c
+++ b/fs/overlayfs/file.c
@@ -13,6 +13,8 @@
 #include <linux/security.h>
 #include <linux/fs.h>
 #include <linux/backing-file.h>
+#include <linux/mm.h>
+#include <linux/refcount.h>
 #include "overlayfs.h"
 
 static char ovl_whatisit(struct inode *inode, struct inode *realinode)
@@ -94,6 +96,80 @@ struct ovl_file {
 	struct file *upperfile;
 };
 
+struct ovl_vm_ops {
+	/* Per-VMA copy so page_mkwrite can enforce overlay inode flags. */
+	struct vm_operations_struct vm_ops;
+	const struct vm_operations_struct *real_vm_ops;
+	refcount_t refcount;
+};
+
+static void ovl_vm_open(struct vm_area_struct *vma)
+{
+	struct ovl_vm_ops *ops =
+		container_of(vma->vm_ops, struct ovl_vm_ops, vm_ops);
+
+	refcount_inc(&ops->refcount);
+	if (ops->real_vm_ops && ops->real_vm_ops->open)
+		ops->real_vm_ops->open(vma);
+}
+
+static void ovl_vm_close(struct vm_area_struct *vma)
+{
+	struct ovl_vm_ops *ops =
+		container_of(vma->vm_ops, struct ovl_vm_ops, vm_ops);
+
+	if (ops->real_vm_ops && ops->real_vm_ops->close)
+		ops->real_vm_ops->close(vma);
+	if (refcount_dec_and_test(&ops->refcount)) {
+		vma->vm_ops = ops->real_vm_ops;
+		kfree(ops);
+	}
+}
+
+static vm_fault_t ovl_vm_page_mkwrite(struct vm_fault *vmf)
+{
+	struct ovl_vm_ops *ops =
+		container_of(vmf->vma->vm_ops, struct ovl_vm_ops, vm_ops);
+	const struct inode *inode = file_user_inode(vmf->vma->vm_file);
+
+	if (IS_IMMUTABLE(inode))
+		return VM_FAULT_SIGBUS;
+
+	if (ops->real_vm_ops && ops->real_vm_ops->page_mkwrite)
+		return ops->real_vm_ops->page_mkwrite(vmf);
+
+	return filemap_page_mkwrite(vmf);
+}
+
+static vm_fault_t ovl_vm_pfn_mkwrite(struct vm_fault *vmf)
+{
+	struct ovl_vm_ops *ops =
+		container_of(vmf->vma->vm_ops, struct ovl_vm_ops, vm_ops);
+	const struct inode *inode = file_user_inode(vmf->vma->vm_file);
+
+	if (IS_IMMUTABLE(inode))
+		return VM_FAULT_SIGBUS;
+
+	if (ops->real_vm_ops && ops->real_vm_ops->pfn_mkwrite)
+		return ops->real_vm_ops->pfn_mkwrite(vmf);
+
+	return 0;
+}
+
+static void ovl_wrap_vm_ops(struct vm_area_struct *vma,
+			    struct ovl_vm_ops *ops)
+{
+	ops->real_vm_ops = vma->vm_ops;
+	if (vma->vm_ops)
+		ops->vm_ops = *vma->vm_ops;
+	ops->vm_ops.open = ovl_vm_open;
+	ops->vm_ops.close = ovl_vm_close;
+	ops->vm_ops.page_mkwrite = ovl_vm_page_mkwrite;
+	ops->vm_ops.pfn_mkwrite = ovl_vm_pfn_mkwrite;
+	refcount_set(&ops->refcount, 1);
+	vma->vm_ops = &ops->vm_ops;
+}
+
 struct ovl_file *ovl_file_alloc(struct file *realfile)
 {
 	struct ovl_file *of = kzalloc_obj(struct ovl_file);
@@ -287,6 +363,14 @@ static void ovl_file_modified(struct file *file)
 	ovl_copyattr(file_inode(file));
 }
 
+static int ovl_fileattr_check_write(struct inode *inode)
+{
+	if (IS_IMMUTABLE(inode))
+		return -EPERM;
+
+	return 0;
+}
+
 static void ovl_file_end_write(struct kiocb *iocb, ssize_t ret)
 {
 	ovl_file_modified(iocb->ki_filp);
@@ -356,6 +440,10 @@ static ssize_t ovl_write_iter(struct kiocb *iocb, struct iov_iter *iter)
 		return 0;
 
 	inode_lock(inode);
+	ret = ovl_fileattr_check_write(inode);
+	if (ret)
+		goto out_unlock;
+
 	/* Update mode */
 	ovl_copyattr(inode);
 
@@ -420,6 +508,10 @@ static ssize_t ovl_splice_write(struct pipe_inode_info *pipe, struct file *out,
 	struct kiocb iocb;
 
 	inode_lock(inode);
+	ret = ovl_fileattr_check_write(inode);
+	if (ret)
+		goto out_unlock;
+
 	/* Update mode */
 	ovl_copyattr(inode);
 
@@ -468,12 +560,33 @@ static int ovl_fsync(struct file *file, loff_t start, loff_t end, int datasync)
 static int ovl_mmap(struct file *file, struct vm_area_struct *vma)
 {
 	struct ovl_file *of = file->private_data;
+	struct inode *inode = file_inode(file);
+	struct ovl_vm_ops *ops = NULL;
+	bool writable = (vma->vm_flags & (VM_SHARED | VM_MAYWRITE)) ==
+			(VM_SHARED | VM_MAYWRITE);
+	int err;
 	struct backing_file_ctx ctx = {
-		.cred = ovl_creds(file_inode(file)->i_sb),
+		.cred = ovl_creds(inode->i_sb),
 		.accessed = ovl_file_accessed,
 	};
 
-	return backing_file_mmap(of->realfile, vma, &ctx);
+	/* Allocate before the backing filesystem installs VMA operations. */
+	if (writable) {
+		ops = kzalloc_obj(struct ovl_vm_ops);
+		if (!ops)
+			return -ENOMEM;
+	}
+
+	err = backing_file_mmap(of->realfile, vma, &ctx);
+	if (err) {
+		kfree(ops);
+		return err;
+	}
+
+	if (writable)
+		ovl_wrap_vm_ops(vma, ops);
+
+	return 0;
 }
 
 static long ovl_fallocate(struct file *file, int mode, loff_t offset, loff_t len)
diff --git a/fs/overlayfs/inode.c b/fs/overlayfs/inode.c
index f1c6df39d0ae4..61f6934972b21 100644
--- a/fs/overlayfs/inode.c
+++ b/fs/overlayfs/inode.c
@@ -5,6 +5,8 @@
  */
 
 #include <linux/fs.h>
+#include <linux/mm.h>
+#include <linux/pagemap.h>
 #include <linux/slab.h>
 #include <linux/cred.h>
 #include <linux/xattr.h>
@@ -655,7 +657,10 @@ int ovl_fileattr_set(const struct mnt_idmap *idmap,
 {
 	struct inode *inode = d_inode(dentry);
 	struct path upperpath;
+	struct inode *upperinode;
 	unsigned int flags;
+	bool protect = false;
+	bool protattr_set = false;
 	int err;
 
 	/*
@@ -669,12 +674,22 @@ int ovl_fileattr_set(const struct mnt_idmap *idmap,
 	err = ovl_copy_up(dentry);
 	if (!err) {
 		ovl_path_real(dentry, &upperpath);
+		upperinode = d_inode(upperpath.dentry);
 
 		err = ovl_want_write(dentry);
 		if (err)
 			goto out;
 
 		with_ovl_creds(inode->i_sb) {
+			protect = S_ISREG(inode->i_mode) &&
+				  (fa->flags & FS_IMMUTABLE_FL) &&
+				  !(inode->i_flags & S_IMMUTABLE);
+			if (protect) {
+				/* Drain and write back before adding immutable. */
+				inode_dio_wait(upperinode);
+				err = filemap_write_and_wait(upperinode->i_mapping);
+			}
+
 			/*
 			 * Store immutable/append-only flags in xattr and clear them
 			 * in upper fileattr (in case they were set by older kernel)
@@ -682,9 +697,15 @@ int ovl_fileattr_set(const struct mnt_idmap *idmap,
 			 * "ovl-immutable" hardlinks could be copied up.
 			 * Clear xattr when flags are cleared.
 			 */
-			err = ovl_set_protattr(inode, upperpath.dentry, fa);
+			if (!err) {
+				err = ovl_set_protattr(inode, upperpath.dentry, fa);
+				protattr_set = !err;
+			}
 			if (!err)
 				err = ovl_real_fileattr_set(&upperpath, fa);
+			/* Revoke writable PTEs established before the flag change. */
+			if (protect && protattr_set)
+				unmap_mapping_range(upperinode->i_mapping, 0, 0, 0);
 		}
 		ovl_drop_write(dentry);

