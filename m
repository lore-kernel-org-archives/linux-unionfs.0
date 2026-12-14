Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797250554;
	b=Ya1PCNGrIt8C+ZfsYGOjEOVyiJMFgkTJlh4IdjHNA50DK/pdCcZjlaOBI13bYuwRd3hk
	 7xx429T0YbEcs6g+2gnsL7EAqBUzyf3irpC68C9xwhBMGnKGu/Ffu6TNs1T/nZnv02A0Y
	 IeifkNRqwoDtvcIRe7Coh57dzsSFODv5YtTrhOTz/lhWmJ5IrhIZ+VtKE1o/uW/37W2FZ
	 RIaMcdh47MQNWwrpu7R7Sggh40oX1WOWODPyfX7qeGq1TcRA/xAHr7CGGUwGLzN1y47rV
	 7nVjjMx+ml5BED+CbKv5P+Y0fnuyS1rlVYUmuQwk4lLTrUlQ63/5tfu8bRzpLg1qqZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797250554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0oa+4Jphcwfk/N8QPjYL8c2JBhtDzxc138HWvE3/7io=;
	b=CR96FUWSymgEdDy8ySObVopbNvDNiW4hTty0pztSPgncqKlVL9ZJbt4pmCFL6WP91Hif
	 YKRf+ypFuc8SW3FKw+cp7S3aTzUS0xRLDtYUqoM543vcVjeHQ7FSYeFcPoS2WgvdmrJpl
	 X0KTXnRdsprO6hLpeJaC4+7mJ/Zw+RUsg1o09ZKubELB5JnwsAct1zGVqY48XEzNg43tt
	 uBQcqqeWUFN8JHA5RdLtw63uhv8O7dIoJVG1H94o7O5ukNJrH2hfJIvJDa6dO/7VtwQU7
	 6L3kj1qllHfdtOqTyvOxxCsdr94agzSGllmZBxoWnf4smwu2KyT1QOagcb7SsfASbbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m1NgeqQI;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55EBF606A31D
	for <linux-unionfs@vger.kernel.org>; Mon, 14 Dec 2026 12:15:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55EBF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m1NgeqQI
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a1c3c51bfso1357891eec.1
        for <linux-unionfs@vger.kernel.org>; Mon, 14 Dec 2026 04:15:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797250552; x=1797855352; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0oa+4Jphcwfk/N8QPjYL8c2JBhtDzxc138HWvE3/7io=;
        b=m1NgeqQI83eHmnnFSLBqdLp+9eTI5eM2aN6p4vwtaj60e7k4WFhcmnJHoCiSXToEBr
         Yfbvy/NEchJfLtLD7ol4lTLH6MBLH8yttVYuTi3uV5iLWol/nsLZLglHk3tx7KMVhbDT
         RwTFBoX3Wps2UuXmXi5Kbv6N5RtfPeesM9urgmqQ5GvQsSXvDjSLDAwhPdj7Ix8Svt+X
         aAsllD1o9EE1YtHf45XOi2+3WNkkSo9ZTSZ6IwnaWCOWljXpU5uxCgk4DTctgZk4NR/7
         z6pFBs/CnyexRaGGoWpEPIwpVjens4FLcptcZeFB5pU4Qd30O1yZSm/vO/aD4Ix+evUZ
         bgKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797250552; x=1797855352;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0oa+4Jphcwfk/N8QPjYL8c2JBhtDzxc138HWvE3/7io=;
        b=WTK+bG7t8bUCvOSWuHQ5tSlQF2iapun4wVtjBgzCfNGgszO9JrD+GdNqGjq5yISzSR
         eETh6EaqYLdHUVxG6trq8len6mCAh7ylwYAjlaM/cTA0fo/h7XaJ4VVw0YTDueWBJ3V4
         aXrvHDXNqs7XjDfV4L32i6icGxCg1XiJKTOqNONBqzEggLJeM0ntzh4D0w3xq0ivqEee
         BtwX4udA9SDwRG1LORRjqUj9G7uoQZQLthea4AIkDn4dh8RxQDFsrjofDPtezx3dC/4E
         MToWp+z/HE+PknFhCHkmH0o/Fvm8BoZv22Om8Oh5yARWBdVZwDZH0H/7go0jTgD7r3mk
         qEfw==
X-Gm-Message-State: APuU4Z/CuAkcugvySqeyWoG/Z6Yl2MgRhN0x8o9PwEUrNuqiZWk7FMh5
	nzBKi7p8ZCH5+OONITyIFWL8Guaa2Tb4sk9Jter3kgujlXZwjc8+ZpVNB+k3zOacjFE=
X-Gm-Gg: AZFdTZeaLvJX1k9ZgyD6mdpqWzAAUPDzFhl5/+gQxipRqeeJdgRa1EdTtwo8UsbHXWw
	Z7NG/QkwdJ294scgIvTZ3yEQ/mgD0fhCluaDOGQiE/n4krJaTVFl2IfglwTjejPaNZgVNvnRCcF
	0tGH/f+62Wt2o1t3vOlXfoy3HzTOopKITmw5JISkiEXeh5fVxKXmFhCyu2KkWSPAPvr1T62YbU2
	ZqtA+bpCFDHG6uAyoouVgfL2hRVvgRwmw+ftS0AMPpAytDXSlYLMJLt27LQKWtm1uZqCiBw/oZG
	sHwE6v6QGa+JFqYjJqXL9hNqe7Amhr68UeOlL2rE/u4KWYeqbMqRmmUbqarp9ec/G+/hF//XF3e
	/j60lSYjtHbcR+1W/4eMgKX5lH4JXBM93igvEiVy56IDFoC5fxFmmmhW/rLHnhNt+O7twhxGGGO
	ROA/pchlad24dXTl6klnXTCd2khMYPbLXHVRbHa6bbbF693eyB62vn89XciuQ0oGTRl6DtSSaYb
	iuw8jRwz0vgvY+jvo7bIZnpsGCoqIGYVbVtFeyZi+vpThlKJTYr+JIzho51pNRoiA90IewbeIlB
	L9u3srwcs+ZY+mtY5T2sjWlkCnXntgXoa8OpK8ge4g+SUdR9LIQqZzDr2l3zTOTOPSfXubgzC1p
	T4nGPlX6fZinHMNBlpe86C0IBBX1+s/a7
X-Received: by 2002:a05:7300:6da1:b0:375:ed63:5f12 with SMTP id 5a478bee46e88-389fc9655d0mr7610516eec.22.1797250552216;
        Mon, 14 Dec 2026 04:15:52 -0800 (PST)
Received: from LAPTOP-NTHRMJ1N (p13602176-ipxg46401marunouchi.tokyo.ocn.ne.jp. [153.189.178.176])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ab3f0sm24734570eec.11.2026.12.14.04.15.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:15:51 -0800 (PST)
From: JUCK-Kurohasu <rinkairinne2.28@gmail.com>
To: linux-unionfs@vger.kernel.org
Cc: miklos@szeredi.hu,
	amir73il@gmail.com,
	shuah@kernel.org,
	vgoyal@redhat.com,
	linux-kselftest@vger.kernel.org,
	"JUCK (Kohei Shimo)" <rinkairinne2.28@gmail.com>
Subject: [PATCH v3 3/3] selftests: add overlayfs copy up inode identity test
Date: Mon, 14 Dec 2026 21:15:29 +0900
Message-ID: <20261214121529.1640-4-rinkairinne2.28@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261214121529.1640-1-rinkairinne2.28@gmail.com>
References: <20261214121529.1640-1-rinkairinne2.28@gmail.com>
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

From: "JUCK (Kohei Shimo)" <rinkairinne2.28@gmail.com>

Add a test that a file which was copied up is still one overlay inode,
both through a new hardlink and through the same name after its dentry
is evicted while the inode is pinned by an inotify watch.  The test
compares st_ino, flock() locks and inotify watch descriptors.

It covers the two cases in which copy up stores a null origin file
handle: a mount made in a user namespace, and a ramfs lower, which has
no export operations, in the initial user namespace.  It also checks
that a merge directory, a metacopy file and a metacopy file whose data
is copied up later keep their overlay inode after their dentry is
evicted.

The user namespace tests also run without root.  The ramfs tests need
root and write /proc/sys/vm/drop_caches.
Signed-off-by: JUCK (Kohei Shimo) <rinkairinne2.28@gmail.com>
---
 .../selftests/filesystems/overlayfs/.gitignore     |   1 +
 .../selftests/filesystems/overlayfs/Makefile       |   1 +
 .../filesystems/overlayfs/copy_up_inode.c          | 387 +++++++++++++++++++++
 3 files changed, 389 insertions(+)

diff --git a/tools/testing/selftests/filesystems/overlayfs/.gitignore b/tools/testing/selftests/filesystems/overlayfs/.gitignore
index b343cc4300..4b081ffc7b 100644
--- a/tools/testing/selftests/filesystems/overlayfs/.gitignore
+++ b/tools/testing/selftests/filesystems/overlayfs/.gitignore
@@ -3,3 +3,4 @@ dev_in_maps
 set_layers_via_fds
 idmapped_mounts
 automount_in_layer
+copy_up_inode
diff --git a/tools/testing/selftests/filesystems/overlayfs/Makefile b/tools/testing/selftests/filesystems/overlayfs/Makefile
index 382a59bda5..0d2827b162 100644
--- a/tools/testing/selftests/filesystems/overlayfs/Makefile
+++ b/tools/testing/selftests/filesystems/overlayfs/Makefile
@@ -10,6 +10,7 @@ TEST_GEN_PROGS := dev_in_maps
 TEST_GEN_PROGS += set_layers_via_fds
 TEST_GEN_PROGS += idmapped_mounts
 TEST_GEN_PROGS += automount_in_layer
+TEST_GEN_PROGS += copy_up_inode
 
 include ../../lib.mk
 
diff --git a/tools/testing/selftests/filesystems/overlayfs/copy_up_inode.c b/tools/testing/selftests/filesystems/overlayfs/copy_up_inode.c
new file mode 100644
index 0000000000..4736509786
--- /dev/null
+++ b/tools/testing/selftests/filesystems/overlayfs/copy_up_inode.c
@@ -0,0 +1,387 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * A file that was copied up must still be one overlay inode, whatever name
+ * it is reached by: a new hardlink, or the same name after its dentry was
+ * evicted while the inode stays pinned (here by an inotify watch).  Two
+ * overlay inodes for one upper inode give the names different st_ino and
+ * separate flock() locks and inotify watches.
+ *
+ * This is easy to get wrong when the origin of the copy up cannot be
+ * decoded, so that a lookup of the upper only knows the upper inode: in a
+ * mount made in a user namespace, and with a lower fs that has no export
+ * operations (ramfs).  A merge directory and a metacopy file are still found
+ * by their lower inode after copy up, so they must keep their overlay inode
+ * too, and so must a metacopy file whose data is copied up later.
+ *
+ * The tests that evict dentries write /proc/sys/vm/drop_caches.
+ */
+#define _GNU_SOURCE
+#include <errno.h>
+#include <fcntl.h>
+#include <sched.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+#include <sys/file.h>
+#include <sys/inotify.h>
+#include <sys/mount.h>
+#include <sys/stat.h>
+#include <sys/xattr.h>
+
+#include "../../kselftest_harness.h"
+
+#define BASE_LEN	64
+#define DIR_LEN		80
+#define PATH_LEN	192
+
+static bool have_fs(const char *name)
+{
+	char line[128];
+	bool found = false;
+	FILE *f;
+
+	f = fopen("/proc/filesystems", "re");
+	if (!f)
+		return false;
+	while (fgets(line, sizeof(line), f)) {
+		char *nl = strchr(line, '\n');
+		char *tab = strchr(line, '\t');
+
+		if (nl)
+			*nl = 0;
+		if (tab && !strcmp(tab + 1, name))
+			found = true;
+	}
+	fclose(f);
+	return found;
+}
+
+static int write_file(const char *path, const char *buf)
+{
+	ssize_t len = strlen(buf);
+	int fd;
+
+	fd = open(path, O_WRONLY | O_CREAT | O_TRUNC | O_CLOEXEC, 0644);
+	if (fd < 0)
+		return -1;
+	if (write(fd, buf, len) != len) {
+		close(fd);
+		return -1;
+	}
+	return close(fd);
+}
+
+/*
+ * One pass of drop_caches only clears DCACHE_REFERENCED on a dentry that was
+ * used recently, so do three passes to evict it.
+ */
+static int drop_dentries(void)
+{
+	int fd, i;
+
+	sync();
+	fd = open("/proc/sys/vm/drop_caches", O_WRONLY | O_CLOEXEC);
+	if (fd < 0)
+		return -1;
+	for (i = 0; i < 3; i++) {
+		if (pwrite(fd, "2", 1, 0) != 1) {
+			close(fd);
+			return -1;
+		}
+	}
+	return close(fd);
+}
+
+/* An exclusive flock() through one name must block one through the other */
+static bool flock_conflicts(const char *a, const char *b)
+{
+	bool blocked = false;
+	int fa, fb;
+
+	fa = open(a, O_RDONLY | O_CLOEXEC);
+	fb = open(b, O_RDONLY | O_CLOEXEC);
+	if (fa >= 0 && fb >= 0 && !flock(fa, LOCK_EX | LOCK_NB))
+		blocked = flock(fb, LOCK_EX | LOCK_NB) == -1 &&
+			  errno == EWOULDBLOCK;
+	if (fa >= 0)
+		close(fa);
+	if (fb >= 0)
+		close(fb);
+	return blocked;
+}
+
+static int write_id_map(const char *file, unsigned int id)
+{
+	char path[64], map[64];
+
+	snprintf(path, sizeof(path), "/proc/self/%s", file);
+	snprintf(map, sizeof(map), "0 %u 1", id);
+	return write_file(path, map);
+}
+
+/* Overlay mounted in a user namespace, so the origin fh is null */
+FIXTURE(userns) {
+	char base[BASE_LEN];
+	char m[DIR_LEN];
+	int in;
+};
+
+FIXTURE_SETUP(userns)
+{
+	char p[PATH_LEN], opts[4 * PATH_LEN];
+	uid_t uid = getuid();
+	gid_t gid = getgid();
+
+	self->in = -1;
+	if (!have_fs("overlay"))
+		SKIP(return, "test requires overlayfs");
+
+	snprintf(self->base, sizeof(self->base), "/tmp/ovl_copy_up.XXXXXX");
+	ASSERT_NE(mkdtemp(self->base), NULL);
+	if (unshare(CLONE_NEWUSER | CLONE_NEWNS))
+		SKIP(return, "cannot create a user namespace: %s", strerror(errno));
+	ASSERT_EQ(write_file("/proc/self/setgroups", "deny"), 0);
+	ASSERT_EQ(write_id_map("uid_map", uid), 0);
+	ASSERT_EQ(write_id_map("gid_map", gid), 0);
+
+	ASSERT_EQ(mount("tmpfs", self->base, "tmpfs", 0, "mode=0755"), 0);
+	snprintf(p, sizeof(p), "%s/l", self->base);
+	ASSERT_EQ(mkdir(p, 0755), 0);
+	snprintf(p, sizeof(p), "%s/u", self->base);
+	ASSERT_EQ(mkdir(p, 0755), 0);
+	snprintf(p, sizeof(p), "%s/w", self->base);
+	ASSERT_EQ(mkdir(p, 0755), 0);
+	snprintf(self->m, sizeof(self->m), "%s/m", self->base);
+	ASSERT_EQ(mkdir(self->m, 0755), 0);
+	snprintf(p, sizeof(p), "%s/l/f", self->base);
+	ASSERT_EQ(write_file(p, "lower"), 0);
+	snprintf(p, sizeof(p), "%s/l/s", self->base);
+	ASSERT_EQ(symlink("target", p), 0);
+
+	snprintf(opts, sizeof(opts),
+		 "lowerdir=%s/l,upperdir=%s/u,workdir=%s/w,userxattr",
+		 self->base, self->base, self->base);
+	if (mount("overlay", self->m, "overlay", 0, opts))
+		SKIP(return, "cannot mount overlayfs in a user namespace: %s",
+		     strerror(errno));
+
+	self->in = inotify_init1(IN_CLOEXEC);
+	ASSERT_GE(self->in, 0);
+}
+
+FIXTURE_TEARDOWN(userns)
+{
+	if (self->in >= 0)
+		close(self->in);
+	umount2(self->base, MNT_DETACH);
+	rmdir(self->base);
+}
+
+TEST_F(userns, hardlink_of_copied_up_file)
+{
+	char f[PATH_LEN], h[PATH_LEN];
+	struct stat sf, sh;
+	int wd_f, wd_h;
+
+	snprintf(f, sizeof(f), "%s/f", self->m);
+	snprintf(h, sizeof(h), "%s/h", self->m);
+	/* link() copies up f */
+	ASSERT_EQ(link(f, h), 0);
+
+	ASSERT_EQ(lstat(f, &sf), 0);
+	ASSERT_EQ(lstat(h, &sh), 0);
+	EXPECT_EQ(sf.st_dev, sh.st_dev);
+	EXPECT_EQ(sf.st_ino, sh.st_ino);
+	EXPECT_TRUE(flock_conflicts(f, h));
+	wd_f = inotify_add_watch(self->in, f, IN_ATTRIB);
+	wd_h = inotify_add_watch(self->in, h, IN_ATTRIB);
+	ASSERT_GE(wd_f, 0);
+	EXPECT_EQ(wd_f, wd_h);
+}
+
+TEST_F(userns, hardlink_of_copied_up_symlink)
+{
+	struct timespec ts[2] = { { 0, 0 }, { 0, 0 } };
+	char s[PATH_LEN], s2[PATH_LEN];
+	struct stat ss, ss2;
+
+	snprintf(s, sizeof(s), "%s/s", self->m);
+	snprintf(s2, sizeof(s2), "%s/s2", self->m);
+	/* a symlink is copied up through the workdir, not with O_TMPFILE */
+	ASSERT_EQ(utimensat(AT_FDCWD, s, ts, AT_SYMLINK_NOFOLLOW), 0);
+	ASSERT_EQ(link(s, s2), 0);
+
+	ASSERT_EQ(lstat(s, &ss), 0);
+	ASSERT_EQ(lstat(s2, &ss2), 0);
+	EXPECT_EQ(ss.st_dev, ss2.st_dev);
+	EXPECT_EQ(ss.st_ino, ss2.st_ino);
+}
+
+/*
+ * Overlay mounted in the initial user namespace on a ramfs lower, which has
+ * no export operations, so the origin fh is null here too.  The second mount
+ * has metacopy=on.
+ */
+FIXTURE(nofh) {
+	char base[BASE_LEN];
+	char m[DIR_LEN];
+	char mm[DIR_LEN];
+	bool metacopy;
+	int in;
+};
+
+FIXTURE_SETUP(nofh)
+{
+	char p[PATH_LEN], opts[4 * PATH_LEN];
+	static const char * const dirs[] = { "l", "u", "w", "m", "u2", "w2", "mm" };
+	unsigned int i;
+
+	self->in = -1;
+	if (geteuid())
+		SKIP(return, "test requires root");
+	if (!have_fs("overlay") || !have_fs("ramfs"))
+		SKIP(return, "test requires overlayfs and ramfs");
+
+	snprintf(self->base, sizeof(self->base), "/tmp/ovl_copy_up.XXXXXX");
+	ASSERT_NE(mkdtemp(self->base), NULL);
+	ASSERT_EQ(unshare(CLONE_NEWNS), 0);
+	ASSERT_EQ(mount("", "/", NULL, MS_REC | MS_PRIVATE, NULL), 0);
+	ASSERT_EQ(mount("tmpfs", self->base, "tmpfs", 0, "mode=0755"), 0);
+	for (i = 0; i < ARRAY_SIZE(dirs); i++) {
+		snprintf(p, sizeof(p), "%s/%s", self->base, dirs[i]);
+		ASSERT_EQ(mkdir(p, 0755), 0);
+	}
+	snprintf(p, sizeof(p), "%s/l", self->base);
+	ASSERT_EQ(mount("ramfs", p, "ramfs", 0, "mode=0755"), 0);
+	snprintf(p, sizeof(p), "%s/l/f", self->base);
+	ASSERT_EQ(write_file(p, "lower"), 0);
+	snprintf(p, sizeof(p), "%s/l/g", self->base);
+	ASSERT_EQ(write_file(p, "lower"), 0);
+	snprintf(p, sizeof(p), "%s/l/d", self->base);
+	ASSERT_EQ(mkdir(p, 0755), 0);
+	snprintf(p, sizeof(p), "%s/l/d/inner", self->base);
+	ASSERT_EQ(write_file(p, "lower"), 0);
+
+	snprintf(self->m, sizeof(self->m), "%s/m", self->base);
+	snprintf(opts, sizeof(opts), "lowerdir=%s/l,upperdir=%s/u,workdir=%s/w",
+		 self->base, self->base, self->base);
+	ASSERT_EQ(mount("overlay", self->m, "overlay", 0, opts), 0);
+
+	snprintf(self->mm, sizeof(self->mm), "%s/mm", self->base);
+	snprintf(opts, sizeof(opts),
+		 "lowerdir=%s/l,upperdir=%s/u2,workdir=%s/w2,metacopy=on,redirect_dir=on",
+		 self->base, self->base, self->base);
+	self->metacopy = !mount("overlay", self->mm, "overlay", 0, opts);
+
+	self->in = inotify_init1(IN_CLOEXEC);
+	ASSERT_GE(self->in, 0);
+}
+
+FIXTURE_TEARDOWN(nofh)
+{
+	if (self->in >= 0)
+		close(self->in);
+	umount2(self->base, MNT_DETACH);
+	rmdir(self->base);
+}
+
+TEST_F(nofh, hardlink_of_copied_up_file)
+{
+	char f[PATH_LEN], h[PATH_LEN];
+	struct stat sf, sh;
+	int wd_f, wd_h;
+
+	snprintf(f, sizeof(f), "%s/f", self->m);
+	snprintf(h, sizeof(h), "%s/h", self->m);
+	wd_f = inotify_add_watch(self->in, f, IN_ATTRIB);
+	ASSERT_GE(wd_f, 0);
+	/* link() copies up f */
+	ASSERT_EQ(link(f, h), 0);
+
+	ASSERT_EQ(lstat(f, &sf), 0);
+	ASSERT_EQ(lstat(h, &sh), 0);
+	EXPECT_EQ(sf.st_dev, sh.st_dev);
+	EXPECT_EQ(sf.st_ino, sh.st_ino);
+	EXPECT_TRUE(flock_conflicts(f, h));
+	wd_h = inotify_add_watch(self->in, h, IN_ATTRIB);
+	EXPECT_EQ(wd_f, wd_h);
+}
+
+TEST_F(nofh, copied_up_file_after_dentry_eviction)
+{
+	char g[PATH_LEN];
+	int wd1, wd2;
+
+	snprintf(g, sizeof(g), "%s/g", self->m);
+	wd1 = inotify_add_watch(self->in, g, IN_ATTRIB);
+	ASSERT_GE(wd1, 0);
+	ASSERT_EQ(chmod(g, 0600), 0);
+	ASSERT_EQ(drop_dentries(), 0);
+
+	wd2 = inotify_add_watch(self->in, g, IN_ATTRIB);
+	EXPECT_EQ(wd1, wd2);
+}
+
+TEST_F(nofh, copied_up_dir_after_dentry_eviction)
+{
+	char d[PATH_LEN];
+	int wd1, wd2;
+
+	snprintf(d, sizeof(d), "%s/d", self->m);
+	wd1 = inotify_add_watch(self->in, d, IN_ATTRIB);
+	ASSERT_GE(wd1, 0);
+	ASSERT_EQ(chmod(d, 0700), 0);
+	ASSERT_EQ(drop_dentries(), 0);
+
+	wd2 = inotify_add_watch(self->in, d, IN_ATTRIB);
+	EXPECT_EQ(wd1, wd2);
+}
+
+TEST_F(nofh, metacopy_after_dentry_eviction)
+{
+	char f[PATH_LEN], uf[PATH_LEN];
+	int wd1, wd2;
+
+	if (!self->metacopy)
+		SKIP(return, "cannot mount overlayfs with metacopy=on");
+
+	snprintf(f, sizeof(f), "%s/f", self->mm);
+	snprintf(uf, sizeof(uf), "%s/u2/f", self->base);
+	wd1 = inotify_add_watch(self->in, f, IN_ATTRIB);
+	ASSERT_GE(wd1, 0);
+	/* chmod() copies up only the metadata */
+	ASSERT_EQ(chmod(f, 0600), 0);
+	ASSERT_GE(getxattr(uf, "trusted.overlay.metacopy", NULL, 0), 0);
+	ASSERT_EQ(drop_dentries(), 0);
+
+	wd2 = inotify_add_watch(self->in, f, IN_ATTRIB);
+	EXPECT_EQ(wd1, wd2);
+}
+
+TEST_F(nofh, metacopy_data_copy_up_after_dentry_eviction)
+{
+	char g[PATH_LEN], ug[PATH_LEN];
+	int fd, wd1, wd2;
+
+	if (!self->metacopy)
+		SKIP(return, "cannot mount overlayfs with metacopy=on");
+
+	snprintf(g, sizeof(g), "%s/g", self->mm);
+	snprintf(ug, sizeof(ug), "%s/u2/g", self->base);
+	wd1 = inotify_add_watch(self->in, g, IN_ATTRIB);
+	ASSERT_GE(wd1, 0);
+	/* chmod() copies up only the metadata, open for write the data */
+	ASSERT_EQ(chmod(g, 0600), 0);
+	ASSERT_GE(getxattr(ug, "trusted.overlay.metacopy", NULL, 0), 0);
+	fd = open(g, O_WRONLY | O_CLOEXEC);
+	ASSERT_GE(fd, 0);
+	ASSERT_EQ(close(fd), 0);
+	ASSERT_EQ(getxattr(ug, "trusted.overlay.metacopy", NULL, 0), -1);
+	ASSERT_EQ(drop_dentries(), 0);
+
+	wd2 = inotify_add_watch(self->in, g, IN_ATTRIB);
+	EXPECT_EQ(wd1, wd2);
+}
+
+TEST_HARNESS_MAIN
