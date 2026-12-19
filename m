Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797708099;
	b=zTQFMq91TCWCwvua5M1brRe3cKZhTUF12Mn0eH4JYSD7QWqg1o+UY78nBZw8hmFXrIRQ
	 KqRV6df6ke5X7iMwRtzH7v7cjOgkfxePUI5pmyNYJKQbAPN58tHRib6a4k1IX7TWMXdH/
	 DgEgdA+/6Z1MwANcROqZwSsacrxSqroa/ABYeDkSzIWWt+Ioj5ATBZejIgXrXkXtze0vU
	 2mMam697BVX1DQmWvWpHs0PvqAze1hCXNN+NVCr5TVCMcZMTDkHdSWZFNGVptqcRDV0CZ
	 vwg4jWgBDHD0GSWwa10tmhqn1N+rElr4rvw3OC3weCUl69kvgqIItIPWqkSP7cjm2Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797708099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ve4t4zY7AhTjiwYDyJJJrFpUbtN+dY454ugdKFef0Cg=;
	b=Wizrx2xvEI6x6EOkhDus1dwEe5iUWzQqPqAaInF4+7pfuHeD5Z8QZsVhvm1MDwBawQtE
	 jpNjnrcG1qLUvdaY4awCybuDI8ZvquG0mjBVubHgqaoa2Mw+EZEzcj9Y9xqzrgKri6ipM
	 sZUplM/t2AgTmQqfub+4I32t2KBe0WhPdv2HBsOP4iRy3DZpNbgtZ4kpMdcsgkAak/2eI
	 A3zLKYGkrpA9y0JSg1qrZDgxHy/Fori2Wbh9mEnulJhyHhGo6j1XFirEY3gZ6lyXKhgDy
	 Nsac50rRNU3CUmxQZ3e35Yc5LUasKX/bhiUQrCv7ly/o2e+eskbanJBPyhlPA3wX/5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=STM1Gz1k;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75648606A32F
	for <linux-unionfs@vger.kernel.org>; Sat, 19 Dec 2026 19:21:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75648606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=STM1Gz1k
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so26266655e9.2
        for <linux-unionfs@vger.kernel.org>; Sat, 19 Dec 2026 11:21:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797708098; x=1798312898; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ve4t4zY7AhTjiwYDyJJJrFpUbtN+dY454ugdKFef0Cg=;
        b=STM1Gz1kZ4N+ctMVFG1ng4slfdKZOemLFDJgiUnJPfUWD9AoW/U8nT+xw/wBn4+7b7
         7My3BFHiklZZxY7h7LXIR/+LGVA0C+Y+CNq7IUqxPtQ1wlD3jkJd5QMlMMxsS4E4z/ur
         9CwiAdRChZ2qrd6Yq73C9oTY+9oHcQhjUH4XhF/NoPc+5Z7MPCBaywNwP8sD9yBVQ4+E
         bERlUSEU4fXw0IePhU39S0KAfThAue9IOM5PEhwoqYTT2mtrRvLqTo9UqXyah1gdGKpc
         Hw+m1TO4Eo/F8EBLJjLs0P0fDaEGmRohDCv3pPuTvgVtP/32psBQS+0zwL6VIeAlIs2v
         nqWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797708098; x=1798312898;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ve4t4zY7AhTjiwYDyJJJrFpUbtN+dY454ugdKFef0Cg=;
        b=jk0vUxIP9cacdJWGv12IQjlUKopIVLq75NnpDL4V1Fp/Ku406O9za9S9r+hN2Ym+J9
         X8Yc0CBl1jrh7xHDVp9U1oG4zQ4f3ljKrmnLVWEIgIytHsqhiqSHcCsnYAUft2iFpzxw
         eYifYJe4tvoIOQA0wfaAPnMIt9xcWlUepz3FRvjA3oPmU238pkR1Q4Pi3J9RVc4R6QQb
         7cG5refLep2gfrXTPlIOkEPba6jhft8VWR/NIwVsgdO5M73QGAtVDRRNI/nLB5r3Xs/B
         0b3xR9ODGNzfGtLUOJuLhnlz6Z74c9GwgoBcmVQgmrVPd749DEooOBjg+2qAzUTawgLU
         KuhA==
X-Forwarded-Encrypted: i=1; AL+hErFsceW+97Cc/RKRDphw4CcZVidMyy9SURseypmQ88oIbd4gJQ3Ev3XQix1l0vTYNVzOrI0AFt2zokBvMZrL@vger.kernel.org
X-Gm-Message-State: AB4q+uHclgIoD2sJ2YtCREkISAMhPxTSlQYlv4gdakUdH9sqYGgXmaH8
	mjFwxz8S3A/UiXfuqDr8TzsdCoqgYuuevw9uP5O7Z6nc4VdhNoeZAaae
X-Gm-Gg: AZFdTZfJAlL3mxHqtipXGVU3SKOyEMKU6P8cV7xYNktV9E2T1IIh+ytx3yDKFB55FlG
	U29xNrjveFAn9JlCDi7suxX6yL2QJISFfOQT88q0XIr2yexwxQeU4He2oUpXPI54i20sOsgd0bx
	BWJijWhstRYIhMEYC394AHZEDfYJuonYw5dTkDiJj+Dp4+w49aSSJaATf+JoSdfP+uERRdTlVfF
	rv3Spw4awUkl5H/TBfyjmyoeO9gK6SsjPfT68ZQuoVkiSAY404vEuhy6UWR2ujG1rSQDpsIJIy1
	LQu5hU4Soe4E+KjZJwu/ZkJzlFrwedw3bJwy5bPZM1q4zRQXknlo5h/iLlcwNYYlyp7PqDbAm1/
	76sB//3IaSdr7mqjHzBn5j/KElGopAwDXt+yzVXuBMZQL9V1p/zxXj1yWJQxzGHWh9pKtpNI/bZ
	6j9hkTwjoulTuZZrKOv7RVbCyIGwN5leL5hOrc9L7wNOyRCZTW8Vd4g3EdqYp8APXpty467OfHT
	Ig1AKt5s2cyotRI7bGrA6j3QOseyou2phyP1WMx3Bs41d7Kl6B356/5/HxecIl2wVx61j0PkDai
	fShk5ENcyV1ScIr7Jqs5f9mALi8kMgXzITqScOZP1byPmUpGfEwTdA7n9f6YmHex+wyNocTfg+9
	qlmIiKvRlevO8/tzBSrZARjllZO6yCoav
X-Received: by 2002:a05:600c:4708:b0:4b8:d17e:da27 with SMTP id 5b1f17b1804b1-4bdb28d3046mr41751175e9.27.1797708097806;
        Sat, 19 Dec 2026 11:21:37 -0800 (PST)
Received: from localhost (178-84-201-199.dynamic.upc.nl. [178.84.201.199])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eedde09e25sm5312976f8f.7.2026.12.19.11.21.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 11:21:37 -0800 (PST)
From: Amir Goldstein <amir73il@gmail.com>
To: Josef Bacik <josef@toxicpanda.com>
Cc: Miklos Szeredi <miklos@szeredi.hu>,
	Christian Brauner <brauner@kernel.org>,
	linux-unionfs@vger.kernel.org
Subject: [PATCH v2 4/4] selftests: overlayfs: test override_creds with ids the stashed creds do not map
Date: Sat, 19 Dec 2026 20:21:32 +0100
Message-ID: <20261219192132.26827-5-amir73il@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219192132.26827-1-amir73il@gmail.com>
References: <20261219192132.26827-1-amir73il@gmail.com>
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

With override_creds, the stashed credentials can come from a child user
namespace that maps fewer ids than the overlay.  Check that chown, every
way to create an object (create, mkdir, mknod, symlink, O_TMPFILE and a
create over a whiteout) and setting a POSIX ACL refuse an id that those
credentials don't map with EOVERFLOW and change nothing, and that they
still work for an id that they map.

Signed-off-by: Amir Goldstein <amir73il@gmail.com>
---
 .../overlayfs/set_layers_via_fds.c            | 227 ++++++++++++++++++
 1 file changed, 227 insertions(+)

diff --git a/tools/testing/selftests/filesystems/overlayfs/set_layers_via_fds.c b/tools/testing/selftests/filesystems/overlayfs/set_layers_via_fds.c
index 83bbacb2550f2..5156e2aef5894 100644
--- a/tools/testing/selftests/filesystems/overlayfs/set_layers_via_fds.c
+++ b/tools/testing/selftests/filesystems/overlayfs/set_layers_via_fds.c
@@ -6,10 +6,14 @@
 #include <sched.h>
 #include <stdio.h>
 #include <string.h>
+#include <endian.h>
+#include <sys/fsuid.h>
 #include <sys/socket.h>
 #include <sys/stat.h>
 #include <sys/sysmacros.h>
 #include <sys/mount.h>
+#include <sys/wait.h>
+#include <sys/xattr.h>
 #include <unistd.h>
 
 #include "kselftest_harness.h"
@@ -717,4 +721,227 @@ TEST_F(set_layers_via_fds, set_layers_via_detached_mount_fds)
 	ASSERT_EQ(fclose(f_mountinfo), 0);
 }
 
+/* The stashed creds map ids 0-99, so ID_MAPPED is valid and ID_UNMAPPED isn't */
+#define ID_MAPPED	50
+#define ID_UNMAPPED	5000
+
+/* system.posix_acl_access value: owner rw, @uid rwx, group r, mask rwx, other r */
+static ssize_t acl_with_user(void *buf, uid_t uid)
+{
+	struct {
+		__le32 version;
+		struct {
+			__le16 tag;
+			__le16 perm;
+			__le32 id;
+		} e[5];
+	} __attribute__((packed)) *acl = buf;
+
+	acl->version = htole32(2);			/* POSIX_ACL_XATTR_VERSION */
+	acl->e[0].tag = htole16(0x01);			/* ACL_USER_OBJ */
+	acl->e[0].perm = htole16(6);
+	acl->e[0].id = htole32(-1);
+	acl->e[1].tag = htole16(0x02);			/* ACL_USER */
+	acl->e[1].perm = htole16(7);
+	acl->e[1].id = htole32(uid);
+	acl->e[2].tag = htole16(0x04);			/* ACL_GROUP_OBJ */
+	acl->e[2].perm = htole16(4);
+	acl->e[2].id = htole32(-1);
+	acl->e[3].tag = htole16(0x10);			/* ACL_MASK */
+	acl->e[3].perm = htole16(7);
+	acl->e[3].id = htole32(-1);
+	acl->e[4].tag = htole16(0x20);			/* ACL_OTHER */
+	acl->e[4].perm = htole16(4);
+	acl->e[4].id = htole32(-1);
+	return sizeof(*acl);
+}
+
+/*
+ * Create @name in @dfd with fsuid and fsgid @id; return 0 or the errno.
+ * @type is S_IFREG, S_IFDIR, S_IFIFO or S_IFLNK, or 0 for an O_TMPFILE
+ * in @dfd.
+ */
+static int create_as(int dfd, const char *name, mode_t type, unsigned int id)
+{
+	pid_t pid;
+	int status;
+
+	pid = fork();
+	if (pid < 0)
+		return errno;
+	if (pid == 0) {
+		int fd;
+
+		setfsgid(id);
+		setfsuid(id);
+		if (setfsuid(-1) != id || setfsgid(-1) != id)
+			_exit(EINVAL);
+		switch (type) {
+		case S_IFREG:
+			fd = openat(dfd, name, O_CREAT | O_EXCL | O_WRONLY, 0644);
+			break;
+		case S_IFDIR:
+			fd = mkdirat(dfd, name, 0755);
+			break;
+		case S_IFIFO:
+			fd = mknodat(dfd, name, S_IFIFO | 0644, 0);
+			break;
+		case S_IFLNK:
+			fd = symlinkat("target", dfd, name);
+			break;
+		default:
+			fd = openat(dfd, ".", O_TMPFILE | O_WRONLY, 0644);
+			break;
+		}
+		_exit(fd < 0 ? errno : 0);
+	}
+	if (waitpid(pid, &status, 0) != pid || !WIFEXITED(status))
+		return ECHILD;
+	return WEXITSTATUS(status);
+}
+
+/*
+ * With "override_creds", the stashed creds can come from a child user
+ * namespace that maps fewer ids than the overlay.  Chown, create and ACLs
+ * must not give an object an id that those creds don't map, or the object
+ * can't be changed through the overlay afterwards.
+ */
+TEST_F(set_layers_via_fds, set_override_creds_unmapped_ids)
+{
+	int fd_context, fd_tmpfs, fd_overlay, fd_userns, fd;
+	int layer_fds[] = { [0 ... 2] = -EBADF };
+	char acl[64];
+	struct stat st;
+	ssize_t len;
+	pid_t pid;
+	int pidfd;
+
+	ASSERT_EQ(unshare(CLONE_NEWNS), 0);
+	ASSERT_EQ(sys_mount(NULL, "/", NULL, MS_SLAVE | MS_REC, NULL), 0);
+
+	fd_context = sys_fsopen("tmpfs", 0);
+	ASSERT_GE(fd_context, 0);
+
+	ASSERT_EQ(sys_fsconfig(fd_context, FSCONFIG_CMD_CREATE, NULL, NULL, 0), 0);
+	fd_tmpfs = sys_fsmount(fd_context, 0, 0);
+	ASSERT_GE(fd_tmpfs, 0);
+	ASSERT_EQ(close(fd_context), 0);
+
+	ASSERT_EQ(mkdirat(fd_tmpfs, "w", 0755), 0);
+	ASSERT_EQ(mkdirat(fd_tmpfs, "u", 01777), 0);
+	ASSERT_EQ(fchmodat(fd_tmpfs, "u", 01777, 0), 0);
+	ASSERT_EQ(mkdirat(fd_tmpfs, "l", 0755), 0);
+	fd = openat(fd_tmpfs, "l/lower", O_CREAT | O_EXCL | O_WRONLY, 0644);
+	ASSERT_GE(fd, 0);
+	ASSERT_EQ(close(fd), 0);
+
+	layer_fds[0] = openat(fd_tmpfs, "w", O_DIRECTORY);
+	ASSERT_GE(layer_fds[0], 0);
+	layer_fds[1] = openat(fd_tmpfs, "u", O_DIRECTORY);
+	ASSERT_GE(layer_fds[1], 0);
+	layer_fds[2] = openat(fd_tmpfs, "l", O_DIRECTORY);
+	ASSERT_GE(layer_fds[2], 0);
+
+	ASSERT_EQ(sys_move_mount(fd_tmpfs, "", -EBADF, "/tmp", MOVE_MOUNT_F_EMPTY_PATH), 0);
+	ASSERT_EQ(close(fd_tmpfs), 0);
+
+	fd_context = sys_fsopen("overlay", 0);
+	ASSERT_GE(fd_context, 0);
+
+	ASSERT_EQ(sys_fsconfig(fd_context, FSCONFIG_SET_FD, "workdir",   NULL, layer_fds[0]), 0);
+	ASSERT_EQ(sys_fsconfig(fd_context, FSCONFIG_SET_FD, "upperdir",  NULL, layer_fds[1]), 0);
+	ASSERT_EQ(sys_fsconfig(fd_context, FSCONFIG_SET_FD, "lowerdir+", NULL, layer_fds[2]), 0);
+	ASSERT_EQ(sys_fsconfig(fd_context, FSCONFIG_SET_FLAG, "userxattr", NULL, 0), 0);
+
+	for (int i = 0; i < ARRAY_SIZE(layer_fds); i++)
+		ASSERT_EQ(close(layer_fds[i]), 0);
+
+	/* Stash the creds of root in a user namespace that maps ids 0-99 */
+	fd_userns = get_userns_fd(0, 0, 100);
+	ASSERT_GE(fd_userns, 0);
+
+	pid = create_child(&pidfd, 0);
+	ASSERT_GE(pid, 0);
+	if (pid == 0) {
+		if (!switch_userns(fd_userns, 0, 0, false))
+			_exit(EXIT_FAILURE);
+
+		if (sys_fsconfig(fd_context, FSCONFIG_SET_FLAG, "override_creds", NULL, 0))
+			_exit(EXIT_FAILURE);
+
+		_exit(EXIT_SUCCESS);
+	}
+	ASSERT_EQ(sys_waitid(P_PID, pid, NULL, WEXITED), 0);
+	ASSERT_GE(close(pidfd), 0);
+	ASSERT_EQ(close(fd_userns), 0);
+
+	ASSERT_EQ(sys_fsconfig(fd_context, FSCONFIG_CMD_CREATE, NULL, NULL, 0), 0);
+	fd_overlay = sys_fsmount(fd_context, 0, 0);
+	ASSERT_GE(fd_overlay, 0);
+	ASSERT_EQ(close(fd_context), 0);
+
+	ASSERT_EQ(sys_move_mount(fd_overlay, "", -EBADF, "/set_layers_via_fds", MOVE_MOUNT_F_EMPTY_PATH), 0);
+
+	/* chown */
+	fd = openat(fd_overlay, "f", O_CREAT | O_EXCL | O_WRONLY, 0644);
+	ASSERT_GE(fd, 0);
+	ASSERT_EQ(close(fd), 0);
+
+	ASSERT_EQ(fchownat(fd_overlay, "f", ID_UNMAPPED, -1, 0), -1);
+	ASSERT_EQ(errno, EOVERFLOW);
+	ASSERT_EQ(fchownat(fd_overlay, "f", -1, ID_UNMAPPED, 0), -1);
+	ASSERT_EQ(errno, EOVERFLOW);
+	ASSERT_EQ(fstatat(fd_overlay, "f", &st, 0), 0);
+	ASSERT_EQ(st.st_uid, 0);
+	ASSERT_EQ(st.st_gid, 0);
+
+	ASSERT_EQ(fchownat(fd_overlay, "f", ID_MAPPED, ID_MAPPED, 0), 0);
+	ASSERT_EQ(fchmodat(fd_overlay, "f", 0600, 0), 0);
+	ASSERT_EQ(fchownat(fd_overlay, "f", 0, 0, 0), 0);
+
+	/* create, mkdir, mknod and symlink, and an O_TMPFILE */
+	ASSERT_EQ(create_as(fd_overlay, "unmapped-file", S_IFREG, ID_UNMAPPED), EOVERFLOW);
+	ASSERT_EQ(create_as(fd_overlay, "unmapped-dir", S_IFDIR, ID_UNMAPPED), EOVERFLOW);
+	ASSERT_EQ(create_as(fd_overlay, "unmapped-fifo", S_IFIFO, ID_UNMAPPED), EOVERFLOW);
+	ASSERT_EQ(create_as(fd_overlay, "unmapped-symlink", S_IFLNK, ID_UNMAPPED), EOVERFLOW);
+	ASSERT_EQ(create_as(fd_overlay, NULL, 0, ID_UNMAPPED), EOVERFLOW);
+	ASSERT_EQ(faccessat(fd_overlay, "unmapped-file", F_OK, AT_SYMLINK_NOFOLLOW), -1);
+	ASSERT_EQ(errno, ENOENT);
+	ASSERT_EQ(faccessat(fd_overlay, "unmapped-dir", F_OK, AT_SYMLINK_NOFOLLOW), -1);
+	ASSERT_EQ(errno, ENOENT);
+	ASSERT_EQ(faccessat(fd_overlay, "unmapped-fifo", F_OK, AT_SYMLINK_NOFOLLOW), -1);
+	ASSERT_EQ(errno, ENOENT);
+	ASSERT_EQ(faccessat(fd_overlay, "unmapped-symlink", F_OK, AT_SYMLINK_NOFOLLOW), -1);
+	ASSERT_EQ(errno, ENOENT);
+
+	/* create over the whiteout of a lower file */
+	ASSERT_EQ(unlinkat(fd_overlay, "lower", 0), 0);
+	ASSERT_EQ(create_as(fd_overlay, "lower", S_IFREG, ID_UNMAPPED), EOVERFLOW);
+	ASSERT_EQ(faccessat(fd_overlay, "lower", F_OK, AT_SYMLINK_NOFOLLOW), -1);
+	ASSERT_EQ(errno, ENOENT);
+
+	ASSERT_EQ(create_as(fd_overlay, "mapped-file", S_IFREG, ID_MAPPED), 0);
+	ASSERT_EQ(fstatat(fd_overlay, "mapped-file", &st, 0), 0);
+	ASSERT_EQ(st.st_uid, ID_MAPPED);
+	ASSERT_EQ(create_as(fd_overlay, "lower", S_IFREG, ID_MAPPED), 0);
+	ASSERT_EQ(fstatat(fd_overlay, "lower", &st, 0), 0);
+	ASSERT_EQ(st.st_uid, ID_MAPPED);
+	ASSERT_EQ(create_as(fd_overlay, NULL, 0, ID_MAPPED), 0);
+
+	/* ACL */
+	len = acl_with_user(acl, ID_MAPPED);
+	if (setxattr("/set_layers_via_fds/f", "system.posix_acl_access", acl, len, 0) &&
+	    errno == EOPNOTSUPP) {
+		ASSERT_EQ(close(fd_overlay), 0);
+		SKIP(return, "upper fs without POSIX ACLs");
+	}
+	ASSERT_EQ(setxattr("/set_layers_via_fds/f", "system.posix_acl_access", acl, len, 0), 0);
+
+	len = acl_with_user(acl, ID_UNMAPPED);
+	ASSERT_EQ(setxattr("/set_layers_via_fds/f", "system.posix_acl_access", acl, len, 0), -1);
+	ASSERT_EQ(errno, EOVERFLOW);
+
+	ASSERT_EQ(close(fd_overlay), 0);
+}
+
 TEST_HARNESS_MAIN
-- 
2.56.1

