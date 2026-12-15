Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349212;
	b=HUdkXh+gY15eSabPS6bnVztplwABkJ5duZEpipzYUsKCoQOt6BRaY9PE48/Y5Uq1H2zf
	 9NYBKRZ67jHsWUDopI0d8jjdc9kvd8+AHPQeVufUvwLHXZX6MwP9Sd34A8lWCxYajfG/z
	 QD+/OHs0BDuSQv56+ozhA/nQ1ibDMbGiIIfD7AWiHHp2TiC7vECI8Jql1EfcCRzJh1UJB
	 TzJdmeHQ0bcMddwTKUapJQNHCZN1walihNZFrE/yQ3UIWfKNVxGj9QvEZp0iOe4YLx2eA
	 JmPe1M6MQiUBpHwAI6YNaB3jUzx6VNAxhbfEzqNlNbpJtZhty3Rlh0feIlQvFRVSOXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349212;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=FhEnUWUQyycrgHFKjyZBRnViDa7jXXD8O+JBQRLEm90=;
	b=uBncdvOTQIZ/xvTJTj0nT4KHiNTH8q1fK1O6eG+aCt0Vib7RHWwqj3pJHyF8+qS5NOY8
	 iW+JSHmm28WcMUROUwRMzlUJP8IMgisC32XQgMCHrcGYk1G6izf9RWqRV+sXCwugvSw4u
	 E6to8dJrWFff4Xkv+4v3zDsZCKdqhOQn3h/7KGFGs6VyvXVwmwzgnoH6z4Ir7A3R3y4pU
	 b7yu3A9ABHzRAHhez84CIwKGhCxA65dsyDz6c7LaI2an/dmtlm7A/Ile77bqrrXO1kaXO
	 dni0ejEu2rXJlpXMJe8rc7C3c9Ol4eIGaP20d15LgvTCSAjS+ALW3QwJRuDCBzUvGbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KZBcf1Ev;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CAAB606A31D;
	Tue, 15 Dec 2026 15:40:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CAAB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=KZBcf1Ev
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Fh
	EnUWUQyycrgHFKjyZBRnViDa7jXXD8O+JBQRLEm90=; b=KZBcf1EvYaSF4Hkkjb
	5Ic0VNQvw47jo6Ap71jizu9tklaAFASTzKLvNlZBpT39A4+Fx3NtRAB/a6InjftQ
	+o+U96i5xgIqz5a3ArahEF6N0PND1G+sxJ1MImLsufQ3oia6B0cKyyi0PlNJQ23h
	ts3FdU1Pj1Uxmyn0KvOzL7RGM=
Received: from user-ThinkStation-P920.. (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgA3maAmXyFrbD3ULw--.63457S2;
	Tue, 15 Dec 2026 23:39:18 +0800 (CST)
From: Forest Huang <foresthhys@163.com>
To: Miklos Szeredi <miklos@szeredi.hu>
Cc: Forest Huang <foresthhys@163.com>,
	Christian Brauner <brauner@kernel.org>,
	Al Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	linux-fsdevel@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net
Subject: [PATCH] xattr: separate authorization from handler execution
Date: Tue, 15 Dec 2026 23:39:17 +0800
Message-ID: <20261215153917.4084179-1-foresthhys@163.com>
X-Mailer: git-send-email 2.45.2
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
X-CM-TRANSID:QCgvCgA3maAmXyFrbD3ULw--.63457S2
X-Coremail-Antispam: 1Uf129KBjvAXoWfZw4UGw1xWw17Ww1UWr1Utrb_yoW5XryDto
	WfKwnxJa18u34UXay5G3WxJFyDuayUJrWkJFs5t39xu3Z2y3s0kw1fuwsxJFyrZF1rGr45
	t3yxt34jgF1DZr95n29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUU3kuDUUUU
X-CM-SenderInfo: 5iruv25wkk52i6rwjhhfrp/xtbC8QcEC2shXyfVfgAA3g

xattr: separate authorization from handler execution

Overlayfs changes to the mounter's credentials before calling upper
filesystem xattr handlers.  F2FS's system.advise owner check therefore
sees the mounter rather than the caller.  An unprivileged user can
change root-owned system.advise metadata through overlayfs even though
direct access is denied.

Add an optional xattr authorization stage which receives the original
requestor's credentials separately from the credentials used for
backing filesystem access.  Stacked filesystems can forward this
identity without changing current_cred().

Move the F2FS system.advise owner check into the new stage.  Get
authorization and migration of other filesystem handlers are left for
follow-up.

Fixes: af48b85b8cd3 ("f2fs: add xattr and acl functionalities")
Signed-off-by: Forest Huang <foresthhys@163.com>

---

Design note and concerns:
A local F2FS callback could fix the current owner check without making
so many changes. I did not take that approach because the handler would
still combine requestor policy and backing filesystem work under one
current_cred(), making later LSM, accounting, or nested operations
ambiguous.
Introducing a separate authorization stage makes the two identities
visible at the interface and avoids making future operations inside the
handler see an unintended identity.  I am less certain that this amount
of VFS interface is the right starting point for one handler migration.
Guidance on whether the first step should be narrower, or should use a
different handler interface, would be welcome.

The patch was prepared with assistance from DeepSeek.

Environment:
- Base commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
- Kernel: Linux 7.4.0-rc7, x86-64.
- Compiler: GCC 14.2.0.

Testing:
- Unpatched: system.advise succeeded through overlay but not F2FS
  directly.
- Patched: both paths returned -EPERM and the stored value remained 0.
- A complete bzImage was built and checkpatch --strict reported no
  problems.

Reproducer and logs:
https://gist.github.com/ForestHYS/d532bce2ff4cc9393914ddb2a941f10f
https://gist.githubusercontent.com/ForestHYS/d532bce2ff4cc9393914ddb2a941f10f/raw/a1b2f9ee1e564e7fbb30f16850c37223fe23ea89/console-output.txt
https://gist.githubusercontent.com/ForestHYS/d532bce2ff4cc9393914ddb2a941f10f/raw/a1b2f9ee1e564e7fbb30f16850c37223fe23ea89/kernel-config.txt
https://gist.githubusercontent.com/ForestHYS/d532bce2ff4cc9393914ddb2a941f10f/raw/a1b2f9ee1e564e7fbb30f16850c37223fe23ea89/poc.c

diff --git a/fs/f2fs/xattr.c b/fs/f2fs/xattr.c
index 0ed879fc3076..88de95e6e7ce 100644
--- a/fs/f2fs/xattr.c
+++ b/fs/f2fs/xattr.c
@@ -119,8 +119,6 @@ static int f2fs_xattr_advise_set(const struct xattr_handler *handler,
 	unsigned char old_advise = F2FS_I(inode)->i_advise;
 	unsigned char new_advise;
 
-	if (!inode_owner_or_capable(idmap, inode))
-		return -EPERM;
 	if (value == NULL)
 		return -EINVAL;
 
@@ -136,6 +134,19 @@ static int f2fs_xattr_advise_set(const struct xattr_handler *handler,
 	return 0;
 }
 
+static int
+f2fs_xattr_advise_authorize(const struct xattr_handler *handler,
+			    const struct xattr_request *request,
+			    const struct mnt_idmap *idmap,
+			    struct dentry *unused, struct inode *inode,
+			    const char *name, const void *value,
+			    size_t size, int flags)
+{
+	if (!inode_owner_or_capable_cred(idmap, inode, request->cred))
+		return -EPERM;
+	return 0;
+}
+
 #ifdef CONFIG_F2FS_FS_SECURITY
 static int f2fs_initxattrs(struct inode *inode, const struct xattr *xattr_array,
 		void *fs_data)
@@ -182,6 +193,7 @@ const struct xattr_handler f2fs_xattr_advise_handler = {
 	.flags	= F2FS_XATTR_INDEX_ADVISE,
 	.get	= f2fs_xattr_advise_get,
 	.set	= f2fs_xattr_advise_set,
+	.authorize = f2fs_xattr_advise_authorize,
 };
 
 const struct xattr_handler f2fs_xattr_security_handler = {
diff --git a/fs/inode.c b/fs/inode.c
index de207f2f95a9..147b03322aff 100644
--- a/fs/inode.c
+++ b/fs/inode.c
@@ -2784,6 +2784,36 @@ bool inode_owner_or_capable(const struct mnt_idmap *idmap,
 }
 EXPORT_SYMBOL(inode_owner_or_capable);
 
+/**
+ * inode_owner_or_capable_cred - check explicit creds against an inode
+ * @idmap: idmap of the mount the inode was found from
+ * @inode: inode whose owner is checked
+ * @cred: credentials representing the actor
+ *
+ * Unlike inode_owner_or_capable(), this does not use current_cred().  It is
+ * intended for authorization stages where a stacked filesystem must retain
+ * the original requestor separately from the credentials used to access the
+ * backing filesystem.
+ */
+bool inode_owner_or_capable_cred(const struct mnt_idmap *idmap,
+				 const struct inode *inode,
+				 const struct cred *cred)
+{
+	vfsuid_t vfsuid;
+	struct user_namespace *ns;
+
+	vfsuid = i_uid_into_vfsuid(idmap, inode);
+	if (vfsuid_eq_kuid(vfsuid, cred->fsuid))
+		return true;
+
+	ns = cred->user_ns;
+	if (vfsuid_has_mapping(ns, vfsuid) &&
+	    security_capable(cred, ns, CAP_FOWNER, CAP_OPT_NONE) == 0)
+		return true;
+	return false;
+}
+EXPORT_SYMBOL_GPL(inode_owner_or_capable_cred);
+
 /*
  * Direct i/o helper functions
  */
diff --git a/fs/overlayfs/overlayfs.h b/fs/overlayfs/overlayfs.h
index 646f8ffc40ae..c35b9bdb6c9e 100644
--- a/fs/overlayfs/overlayfs.h
+++ b/fs/overlayfs/overlayfs.h
@@ -339,6 +339,22 @@ static inline int ovl_do_setxattr(struct ovl_fs *ofs, struct dentry *dentry,
 	return err;
 }
 
+static inline int
+ovl_do_setxattr_with_request_cred(struct ovl_fs *ofs, struct dentry *dentry,
+				  const char *name, const void *value,
+				  size_t size, int flags,
+				  const struct cred *request_cred)
+{
+	/* Use the VFS helper to idmap security.capability's rootid. */
+	int err = vfs_setxattr_with_request_cred(ovl_upper_mnt_idmap(ofs),
+						 dentry, name, value, size,
+						 flags, request_cred);
+
+	pr_debug("setxattr(%pd2, \"%s\", \"%*pE\", %zu, %d) = %i\n",
+		 dentry, name, min((int)size, 48), value, size, flags, err);
+	return err;
+}
+
 static inline int ovl_setxattr(struct ovl_fs *ofs, struct dentry *dentry,
 			       enum ovl_xattr ox, const void *value,
 			       size_t size)
@@ -354,6 +370,20 @@ static inline int ovl_do_removexattr(struct ovl_fs *ofs, struct dentry *dentry,
 	return err;
 }
 
+static inline int
+ovl_do_removexattr_with_request_cred(struct ovl_fs *ofs, struct dentry *dentry,
+				     const char *name,
+				     const struct cred *request_cred)
+{
+	int err;
+
+	err = vfs_removexattr_with_request_cred(ovl_upper_mnt_idmap(ofs),
+						dentry, name, request_cred);
+
+	pr_debug("removexattr(%pd2, \"%s\") = %i\n", dentry, name, err);
+	return err;
+}
+
 static inline int ovl_removexattr(struct ovl_fs *ofs, struct dentry *dentry,
 				  enum ovl_xattr ox)
 {
diff --git a/fs/overlayfs/xattrs.c b/fs/overlayfs/xattrs.c
index acc54f6138ef..28b93520c55e 100644
--- a/fs/overlayfs/xattrs.c
+++ b/fs/overlayfs/xattrs.c
@@ -34,7 +34,8 @@ bool ovl_is_private_xattr(struct super_block *sb, const char *name)
 }
 
 static int ovl_xattr_set(struct dentry *dentry, struct inode *inode, const char *name,
-			 const void *value, size_t size, int flags)
+			 const void *value, size_t size, int flags,
+			 const struct cred *request_cred)
 {
 	int err;
 	struct ovl_fs *ofs = OVL_FS(dentry->d_sb);
@@ -64,10 +65,16 @@ static int ovl_xattr_set(struct dentry *dentry, struct inode *inode, const char
 
 	with_ovl_creds(dentry->d_sb) {
 		if (value) {
-			err = ovl_do_setxattr(ofs, realdentry, name, value, size, flags);
+			err = ovl_do_setxattr_with_request_cred(ofs, realdentry,
+								name, value,
+								size, flags,
+								request_cred);
 		} else {
 			WARN_ON(flags != XATTR_REPLACE);
-			err = ovl_do_removexattr(ofs, realdentry, name);
+			err = ovl_do_removexattr_with_request_cred(ofs,
+								   realdentry,
+								   name,
+								   request_cred);
 		}
 	}
 	ovl_drop_write(dentry);
@@ -189,11 +196,11 @@ static int ovl_own_xattr_get(const struct xattr_handler *handler,
 	return r;
 }
 
-static int ovl_own_xattr_set(const struct xattr_handler *handler,
-			     const struct mnt_idmap *idmap,
-			     struct dentry *dentry, struct inode *inode,
-			     const char *name, const void *value,
-			     size_t size, int flags)
+static int ovl_own_xattr_set_common(const struct xattr_handler *handler,
+				    struct dentry *dentry, struct inode *inode,
+				    const char *name, const void *value,
+				    size_t size, int flags,
+				    const struct cred *request_cred)
 {
 	char *escaped;
 	int r;
@@ -202,13 +209,35 @@ static int ovl_own_xattr_set(const struct xattr_handler *handler,
 	if (IS_ERR(escaped))
 		return PTR_ERR(escaped);
 
-	r = ovl_xattr_set(dentry, inode, escaped, value, size, flags);
+	r = ovl_xattr_set(dentry, inode, escaped, value, size, flags,
+			  request_cred);
 
 	kfree(escaped);
 
 	return r;
 }
 
+static int ovl_own_xattr_set(const struct xattr_handler *handler,
+			     const struct mnt_idmap *idmap,
+			     struct dentry *dentry, struct inode *inode,
+			     const char *name, const void *value,
+			     size_t size, int flags)
+{
+	return ovl_own_xattr_set_common(handler, dentry, inode, name, value,
+					size, flags, current_cred());
+}
+
+static int ovl_own_xattr_set_request(const struct xattr_handler *handler,
+				     const struct xattr_request *request,
+				     const struct mnt_idmap *idmap,
+				     struct dentry *dentry, struct inode *inode,
+				     const char *name, const void *value,
+				     size_t size, int flags)
+{
+	return ovl_own_xattr_set_common(handler, dentry, inode, name, value,
+					size, flags, request->cred);
+}
+
 static int ovl_other_xattr_get(const struct xattr_handler *handler,
 			       struct dentry *dentry, struct inode *inode,
 			       const char *name, void *buffer, size_t size)
@@ -222,25 +251,40 @@ static int ovl_other_xattr_set(const struct xattr_handler *handler,
 			       const char *name, const void *value,
 			       size_t size, int flags)
 {
-	return ovl_xattr_set(dentry, inode, name, value, size, flags);
+	return ovl_xattr_set(dentry, inode, name, value, size, flags,
+			     current_cred());
+}
+
+static int ovl_other_xattr_set_request(const struct xattr_handler *handler,
+				       const struct xattr_request *request,
+				       const struct mnt_idmap *idmap,
+				       struct dentry *dentry, struct inode *inode,
+				       const char *name, const void *value,
+				       size_t size, int flags)
+{
+	return ovl_xattr_set(dentry, inode, name, value, size, flags,
+			     request->cred);
 }
 
 static const struct xattr_handler ovl_own_trusted_xattr_handler = {
 	.prefix	= OVL_XATTR_TRUSTED_PREFIX,
 	.get = ovl_own_xattr_get,
 	.set = ovl_own_xattr_set,
+	.set_request = ovl_own_xattr_set_request,
 };
 
 static const struct xattr_handler ovl_own_user_xattr_handler = {
 	.prefix	= OVL_XATTR_USER_PREFIX,
 	.get = ovl_own_xattr_get,
 	.set = ovl_own_xattr_set,
+	.set_request = ovl_own_xattr_set_request,
 };
 
 static const struct xattr_handler ovl_other_xattr_handler = {
 	.prefix	= "", /* catch all */
 	.get = ovl_other_xattr_get,
 	.set = ovl_other_xattr_set,
+	.set_request = ovl_other_xattr_set_request,
 };
 
 static const struct xattr_handler * const ovl_trusted_xattr_handlers[] = {
diff --git a/fs/xattr.c b/fs/xattr.c
index 0acea1ad77a9..0d026a9786ca 100644
--- a/fs/xattr.c
+++ b/fs/xattr.c
@@ -203,12 +203,40 @@ xattr_supports_user_prefix(struct inode *inode)
 }
 EXPORT_SYMBOL(xattr_supports_user_prefix);
 
-int
-__vfs_setxattr(const struct mnt_idmap *idmap, struct dentry *dentry,
-	       struct inode *inode, const char *name, const void *value,
-	       size_t size, int flags)
+static int xattr_invoke_set(const struct xattr_handler *handler,
+			    const struct xattr_request *request,
+			    const struct mnt_idmap *idmap,
+			    struct dentry *dentry, struct inode *inode,
+			    const char *name, const void *value, size_t size,
+			    int flags)
+{
+	int error;
+
+	if (handler->authorize) {
+		error = handler->authorize(handler, request, idmap, dentry,
+					   inode, name, value, size, flags);
+		if (error)
+			return error;
+	}
+
+	if (handler->set_request)
+		return handler->set_request(handler, request, idmap, dentry,
+					    inode, name, value, size, flags);
+
+	return handler->set(handler, idmap, dentry, inode, name, value,
+			    size, flags);
+}
+
+static int
+__vfs_setxattr_ctx(const struct mnt_idmap *idmap, struct dentry *dentry,
+		   struct inode *inode, const char *name, const void *value,
+		   size_t size, int flags, const struct cred *request_cred)
 {
 	const struct xattr_handler *handler;
+	struct xattr_request request = {
+		.cred = request_cred ?: current_cred(),
+		.op = XATTR_MUTATE_SET,
+	};
 
 	if (is_posix_acl_xattr(name))
 		return -EOPNOTSUPP;
@@ -216,12 +244,21 @@ __vfs_setxattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 	handler = xattr_resolve_name(inode, &name);
 	if (IS_ERR(handler))
 		return PTR_ERR(handler);
-	if (!handler->set)
+	if (!handler->set && !handler->set_request)
 		return -EOPNOTSUPP;
 	if (size == 0)
 		value = "";  /* empty EA, do not remove */
-	return handler->set(handler, idmap, dentry, inode, name, value,
-			    size, flags);
+	return xattr_invoke_set(handler, &request, idmap, dentry, inode, name,
+				value, size, flags);
+}
+
+int
+__vfs_setxattr(const struct mnt_idmap *idmap, struct dentry *dentry,
+	       struct inode *inode, const char *name, const void *value,
+	       size_t size, int flags)
+{
+	return __vfs_setxattr_ctx(idmap, dentry, inode, name, value, size,
+				  flags, NULL);
 }
 EXPORT_SYMBOL(__vfs_setxattr);
 
@@ -242,9 +279,10 @@ EXPORT_SYMBOL(__vfs_setxattr);
  *  is executed. It also assumes that the caller will make the appropriate
  *  permission checks.
  */
-int __vfs_setxattr_noperm(const struct mnt_idmap *idmap,
-			  struct dentry *dentry, const char *name,
-			  const void *value, size_t size, int flags)
+static int __vfs_setxattr_noperm_ctx(const struct mnt_idmap *idmap,
+				     struct dentry *dentry, const char *name,
+				     const void *value, size_t size, int flags,
+				     const struct cred *request_cred)
 {
 	struct inode *inode = dentry->d_inode;
 	int error = -EAGAIN;
@@ -254,8 +292,8 @@ int __vfs_setxattr_noperm(const struct mnt_idmap *idmap,
 	if (issec)
 		inode->i_flags &= ~S_NOSEC;
 	if (inode->i_opflags & IOP_XATTR) {
-		error = __vfs_setxattr(idmap, dentry, inode, name, value,
-				       size, flags);
+		error = __vfs_setxattr_ctx(idmap, dentry, inode, name, value,
+					   size, flags, request_cred);
 		if (!error) {
 			fsnotify_xattr(dentry);
 			security_inode_post_setxattr(dentry, name, value,
@@ -281,6 +319,14 @@ int __vfs_setxattr_noperm(const struct mnt_idmap *idmap,
 	return error;
 }
 
+int __vfs_setxattr_noperm(const struct mnt_idmap *idmap,
+			  struct dentry *dentry, const char *name,
+			  const void *value, size_t size, int flags)
+{
+	return __vfs_setxattr_noperm_ctx(idmap, dentry, name, value, size,
+					 flags, NULL);
+}
+
 /**
  * __vfs_setxattr_locked - set an extended attribute while holding the inode
  * lock
@@ -294,10 +340,12 @@ int __vfs_setxattr_noperm(const struct mnt_idmap *idmap,
  *  @delegated_inode: on return, will contain an inode pointer that
  *  a delegation was broken on, NULL if none.
  */
-int
-__vfs_setxattr_locked(const struct mnt_idmap *idmap, struct dentry *dentry,
-		      const char *name, const void *value, size_t size,
-		      int flags, struct delegated_inode *delegated_inode)
+static int
+__vfs_setxattr_locked_ctx(const struct mnt_idmap *idmap,
+			  struct dentry *dentry, const char *name,
+			  const void *value, size_t size, int flags,
+			  struct delegated_inode *delegated_inode,
+			  const struct cred *request_cred)
 {
 	struct inode *inode = dentry->d_inode;
 	int error;
@@ -315,17 +363,27 @@ __vfs_setxattr_locked(const struct mnt_idmap *idmap, struct dentry *dentry,
 	if (error)
 		goto out;
 
-	error = __vfs_setxattr_noperm(idmap, dentry, name, value,
-				      size, flags);
+	error = __vfs_setxattr_noperm_ctx(idmap, dentry, name, value, size,
+					  flags, request_cred);
 
 out:
 	return error;
 }
-EXPORT_SYMBOL_GPL(__vfs_setxattr_locked);
 
 int
-vfs_setxattr(const struct mnt_idmap *idmap, struct dentry *dentry,
-	     const char *name, const void *value, size_t size, int flags)
+__vfs_setxattr_locked(const struct mnt_idmap *idmap, struct dentry *dentry,
+		      const char *name, const void *value, size_t size,
+		      int flags, struct delegated_inode *delegated_inode)
+{
+	return __vfs_setxattr_locked_ctx(idmap, dentry, name, value, size,
+					 flags, delegated_inode, NULL);
+}
+EXPORT_SYMBOL_GPL(__vfs_setxattr_locked);
+
+static int
+vfs_setxattr_ctx(const struct mnt_idmap *idmap, struct dentry *dentry,
+		 const char *name, const void *value, size_t size, int flags,
+		 const struct cred *request_cred)
 {
 	struct inode *inode = dentry->d_inode;
 	struct delegated_inode delegated_inode = { };
@@ -341,8 +399,9 @@ vfs_setxattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 
 retry_deleg:
 	inode_lock(inode);
-	error = __vfs_setxattr_locked(idmap, dentry, name, value, size,
-				      flags, &delegated_inode);
+	error = __vfs_setxattr_locked_ctx(idmap, dentry, name, value, size,
+					  flags, &delegated_inode,
+					  request_cred);
 	inode_unlock(inode);
 
 	if (is_delegated(&delegated_inode)) {
@@ -355,8 +414,41 @@ vfs_setxattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 
 	return error;
 }
+
+int
+vfs_setxattr(const struct mnt_idmap *idmap, struct dentry *dentry,
+	     const char *name, const void *value, size_t size, int flags)
+{
+	return vfs_setxattr_ctx(idmap, dentry, name, value, size, flags, NULL);
+}
 EXPORT_SYMBOL_GPL(vfs_setxattr);
 
+/**
+ * vfs_setxattr_with_request_cred - set an xattr for a stacked filesystem
+ * @idmap: idmap of the mount the inode was found from
+ * @dentry: object to perform setxattr on
+ * @name: xattr name to set
+ * @value: value to set @name to
+ * @size: size of @value
+ * @flags: flags to pass into filesystem operations
+ * @request_cred: credentials of the original requestor
+ *
+ * The caller must keep @request_cred alive for the duration of the call.
+ * Generic VFS checks and backing filesystem access continue to use
+ * current_cred().  @request_cred is made available only to the optional
+ * filesystem authorization stage.
+ */
+int
+vfs_setxattr_with_request_cred(const struct mnt_idmap *idmap,
+			       struct dentry *dentry, const char *name,
+			       const void *value, size_t size, int flags,
+			       const struct cred *request_cred)
+{
+	return vfs_setxattr_ctx(idmap, dentry, name, value, size, flags,
+				request_cred);
+}
+EXPORT_SYMBOL_GPL(vfs_setxattr_with_request_cred);
+
 static ssize_t
 xattr_getsecurity(const struct mnt_idmap *idmap, struct inode *inode,
 		  const char *name, void *value, size_t size)
@@ -526,12 +618,16 @@ vfs_listxattr(struct dentry *dentry, char *list, size_t size)
 }
 EXPORT_SYMBOL_GPL(vfs_listxattr);
 
-int
-__vfs_removexattr(const struct mnt_idmap *idmap, struct dentry *dentry,
-		  const char *name)
+static int
+__vfs_removexattr_ctx(const struct mnt_idmap *idmap, struct dentry *dentry,
+		      const char *name, const struct cred *request_cred)
 {
 	struct inode *inode = d_inode(dentry);
 	const struct xattr_handler *handler;
+	struct xattr_request request = {
+		.cred = request_cred ?: current_cred(),
+		.op = XATTR_MUTATE_REMOVE,
+	};
 
 	if (is_posix_acl_xattr(name))
 		return -EOPNOTSUPP;
@@ -539,10 +635,17 @@ __vfs_removexattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 	handler = xattr_resolve_name(inode, &name);
 	if (IS_ERR(handler))
 		return PTR_ERR(handler);
-	if (!handler->set)
+	if (!handler->set && !handler->set_request)
 		return -EOPNOTSUPP;
-	return handler->set(handler, idmap, dentry, inode, name, NULL, 0,
-			    XATTR_REPLACE);
+	return xattr_invoke_set(handler, &request, idmap, dentry, inode, name,
+				NULL, 0, XATTR_REPLACE);
+}
+
+int
+__vfs_removexattr(const struct mnt_idmap *idmap, struct dentry *dentry,
+		  const char *name)
+{
+	return __vfs_removexattr_ctx(idmap, dentry, name, NULL);
 }
 EXPORT_SYMBOL(__vfs_removexattr);
 
@@ -556,10 +659,11 @@ EXPORT_SYMBOL(__vfs_removexattr);
  *  @delegated_inode: on return, will contain an inode pointer that
  *  a delegation was broken on, NULL if none.
  */
-int
-__vfs_removexattr_locked(const struct mnt_idmap *idmap,
-			 struct dentry *dentry, const char *name,
-			 struct delegated_inode *delegated_inode)
+static int
+__vfs_removexattr_locked_ctx(const struct mnt_idmap *idmap,
+			     struct dentry *dentry, const char *name,
+			     struct delegated_inode *delegated_inode,
+			     const struct cred *request_cred)
 {
 	struct inode *inode = dentry->d_inode;
 	int error;
@@ -576,7 +680,7 @@ __vfs_removexattr_locked(const struct mnt_idmap *idmap,
 	if (error)
 		goto out;
 
-	error = __vfs_removexattr(idmap, dentry, name);
+	error = __vfs_removexattr_ctx(idmap, dentry, name, request_cred);
 	if (error)
 		return error;
 
@@ -586,11 +690,20 @@ __vfs_removexattr_locked(const struct mnt_idmap *idmap,
 out:
 	return error;
 }
-EXPORT_SYMBOL_GPL(__vfs_removexattr_locked);
 
 int
-vfs_removexattr(const struct mnt_idmap *idmap, struct dentry *dentry,
-		const char *name)
+__vfs_removexattr_locked(const struct mnt_idmap *idmap,
+			 struct dentry *dentry, const char *name,
+			 struct delegated_inode *delegated_inode)
+{
+	return __vfs_removexattr_locked_ctx(idmap, dentry, name,
+					    delegated_inode, NULL);
+}
+EXPORT_SYMBOL_GPL(__vfs_removexattr_locked);
+
+static int
+vfs_removexattr_ctx(const struct mnt_idmap *idmap, struct dentry *dentry,
+		    const char *name, const struct cred *request_cred)
 {
 	struct inode *inode = dentry->d_inode;
 	struct delegated_inode delegated_inode = { };
@@ -598,8 +711,9 @@ vfs_removexattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 
 retry_deleg:
 	inode_lock(inode);
-	error = __vfs_removexattr_locked(idmap, dentry,
-					 name, &delegated_inode);
+	error = __vfs_removexattr_locked_ctx(idmap, dentry, name,
+					     &delegated_inode,
+					     request_cred);
 	inode_unlock(inode);
 
 	if (is_delegated(&delegated_inode)) {
@@ -610,8 +724,36 @@ vfs_removexattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 
 	return error;
 }
+
+int
+vfs_removexattr(const struct mnt_idmap *idmap, struct dentry *dentry,
+		const char *name)
+{
+	return vfs_removexattr_ctx(idmap, dentry, name, NULL);
+}
 EXPORT_SYMBOL_GPL(vfs_removexattr);
 
+/**
+ * vfs_removexattr_with_request_cred - remove an xattr for a stacked filesystem
+ * @idmap: idmap of the mount the inode was found from
+ * @dentry: object to perform removexattr on
+ * @name: xattr name to remove
+ * @request_cred: credentials of the original requestor
+ *
+ * The caller must keep @request_cred alive for the duration of the call.
+ * Generic VFS checks and backing filesystem access continue to use
+ * current_cred().  @request_cred is made available only to the optional
+ * filesystem authorization stage.
+ */
+int
+vfs_removexattr_with_request_cred(const struct mnt_idmap *idmap,
+				  struct dentry *dentry, const char *name,
+				  const struct cred *request_cred)
+{
+	return vfs_removexattr_ctx(idmap, dentry, name, request_cred);
+}
+EXPORT_SYMBOL_GPL(vfs_removexattr_with_request_cred);
+
 int import_xattr_name(struct xattr_name *kname, const char __user *name)
 {
 	int error = strncpy_from_user(kname->name, name,
diff --git a/include/linux/fs.h b/include/linux/fs.h
index 016eeea5da5b..41659f405f1f 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -1762,6 +1762,9 @@ static inline bool file_write_not_started(const struct file *file)
 
 bool inode_owner_or_capable(const struct mnt_idmap *idmap,
 			    const struct inode *inode);
+bool inode_owner_or_capable_cred(const struct mnt_idmap *idmap,
+				 const struct inode *inode,
+				 const struct cred *cred);
 
 /*
  * VFS helper functions..
diff --git a/include/linux/xattr.h b/include/linux/xattr.h
index 4cc4257de084..fb01c9d7313c 100644
--- a/include/linux/xattr.h
+++ b/include/linux/xattr.h
@@ -26,6 +26,27 @@
 
 struct inode;
 struct dentry;
+struct cred;
+
+enum xattr_mutation {
+	XATTR_MUTATE_SET,
+	XATTR_MUTATE_REMOVE,
+};
+
+/**
+ * struct xattr_request - identity on whose behalf an xattr is modified
+ * @cred: credentials of the original requestor
+ * @op: the requested mutation
+ *
+ * Filesystem xattr handlers run with the credentials used to access the
+ * backing filesystem.  Stacked filesystems can delegate an operation after
+ * switching to mounter credentials, so that execution context is not
+ * necessarily the identity that requested the change.
+ */
+struct xattr_request {
+	const struct cred *cred;
+	enum xattr_mutation op;
+};
 
 static inline bool is_posix_acl_xattr(const char *name)
 {
@@ -50,6 +71,28 @@ struct xattr_handler {
 		   const struct mnt_idmap *idmap, struct dentry *dentry,
 		   struct inode *inode, const char *name, const void *buffer,
 		   size_t size, int flags);
+
+	/*
+	 * Optional read-only authorization.  This must use request->cred for
+	 * policy decisions and must not rely on current_cred() for the
+	 * requesting identity.  @buffer is NULL for removals.
+	 */
+	int (*authorize)(const struct xattr_handler *handler,
+			 const struct xattr_request *request,
+			 const struct mnt_idmap *idmap, struct dentry *dentry,
+			 struct inode *inode, const char *name,
+			 const void *buffer, size_t size, int flags);
+
+	/*
+	 * Optional mutation callback for stacked filesystems.  Like ->set(), it
+	 * runs with backing filesystem credentials, but preserves @request for
+	 * forwarding.  @buffer is NULL for removals.
+	 */
+	int (*set_request)(const struct xattr_handler *handler,
+			   const struct xattr_request *request,
+			   const struct mnt_idmap *idmap, struct dentry *dentry,
+			   struct inode *inode, const char *name,
+			   const void *buffer, size_t size, int flags);
 };
 
 /**
@@ -89,10 +132,17 @@ int __vfs_setxattr_locked(const struct mnt_idmap *, struct dentry *,
 			  struct delegated_inode *);
 int vfs_setxattr(const struct mnt_idmap *, struct dentry *, const char *,
 		 const void *, size_t, int);
+int vfs_setxattr_with_request_cred(const struct mnt_idmap *idmap,
+				   struct dentry *dentry, const char *name,
+				   const void *value, size_t size, int flags,
+				   const struct cred *request_cred);
 int __vfs_removexattr(const struct mnt_idmap *, struct dentry *, const char *);
 int __vfs_removexattr_locked(const struct mnt_idmap *, struct dentry *,
 			     const char *, struct delegated_inode *);
 int vfs_removexattr(const struct mnt_idmap *, struct dentry *, const char *);
+int vfs_removexattr_with_request_cred(const struct mnt_idmap *idmap,
+				      struct dentry *dentry, const char *name,
+				      const struct cred *request_cred);
 
 ssize_t generic_listxattr(struct dentry *dentry, char *buffer, size_t buffer_size);
 int vfs_getxattr_alloc(const struct mnt_idmap *idmap,

