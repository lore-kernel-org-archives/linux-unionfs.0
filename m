Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798181932;
	b=jS2KVi3X8DXcn6UFlx2VbVG2TDI127h8+q31Gl4jTHvgm/HLAfbwN6G53vnX76Qak790
	 G8SPLZEXnHGnJaAFd+Nw64S68rF8yJWVNIswBjXvMLJQbx9wTqD42WgwcTQl9dkIMiVA1
	 dUkLFmREvk9kUFUtNizLFMR2v1nJd/qjnXCVsEMpnEfoTm+SRNEsYtqSw6/MRrs6XgVdo
	 nSUqGWi2qNnq85yY6QmD+qNjDfRT/wlvTKbb4HMA36U+oNZhg8NPt8UinPCwT1hF/sm2I
	 VcBV/zq3XCB/MggRt4WjkMQf8k+EOa1R+nXEW+N8VpOYJrm+Yf55fWhTqffew/jzyVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798181932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YQditICdlNgF3WoDIzKNBMTFx8xo6U7f/4S0ZsC9XKs=;
	b=C0LzNn0yjRKTPDr6CHWirKT+JdXMYG+OF/WLGmthCFthiBvX1tnh83A4b9C9eqZ6wf9z
	 LtHVbnO9PUSc179cG+JM8hpS0Hi3d9Q+x7h+PLLajIo3OSC9KOk9w5wspnuYgL8j2fYQU
	 CAI/l5tNRtawinJzHxao276Vkqo58wwKDjSoiJL5jMrZ2i0wIGAlH8DEqYQgS2WtG3hY+
	 RVGz1rdwgoU+PkZm0NS1pX4GlvEyEPK4S83R/2mr7UY7SumU42na8ER55dL/6hojRSJ2K
	 bupBUht8a3AOXPwc6U1ixSjO8/ATaeyV14Ts6V5QXYHNwFsfRUwa/gyJrIgZcIbRjLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MQh0a662;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BF8D606A31F
	for <linux-unionfs@vger.kernel.org>; Fri, 25 Dec 2026 06:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BF8D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MQh0a662
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a2a394335so4531498eec.1
        for <linux-unionfs@vger.kernel.org>; Thu, 24 Dec 2026 22:58:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798181931; x=1798786731; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YQditICdlNgF3WoDIzKNBMTFx8xo6U7f/4S0ZsC9XKs=;
        b=MQh0a662uTZzEV0m0wtnvmI7uZYCxyAKQ1K3fPxJnT7JVa5Ts1dtF7D2VFpp1kmei3
         CXVCXvsAcRcJ3JVBcD+61HF7aAezgVBWdV32rafcdlnHWUHvXzqCd+X9JHn+KrdTCxZb
         rI+WJFI4gsDCc/ICB1DeiZCZY78ZGQ+TJ22OLElLCqTim8E6gwT/65QDPuR0in3aea/O
         SKm0b/EWsAtFRwEprBYsx9yZO/O2ZgERshu0QSCP5Axpj1jm2mUUrCEnLvV76hJAUsVn
         Cc7BlngqbTVY3IIbMJujrnh1LGz8Tq5dvahpG+kNqupeVObQ5R5lKw/SMbyDFzAGLP/W
         hgPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798181931; x=1798786731;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YQditICdlNgF3WoDIzKNBMTFx8xo6U7f/4S0ZsC9XKs=;
        b=JLNzBsRvOpE31ivRlSy1Hd2zTeLb2UEXmZaS7PUYVeOXceIMhHRjROckED6Nv1rVSw
         00oApLxL+yevFxg6S+NGxYAbldcjLK13txJaQZGhJzYPiKN8vzzJDqPqKlUxU06ZAo6T
         3V0bSNbxgOzvaRDvOUwjHGZcHHcW1IHi/SwfvaGQ5R1NBB9F65ykJ7KRGbZ/xgnGvx1M
         4vITZPSfBf5OeNL97Mr8QriteZiNiHXOANbUzoh0aqi/vyt66nImeNAwCWv1b7iszl7G
         2Huwj75r3Hl7VOlc/7tvxO1Rcg/E5vDi9GbmVajPzmWTNnsclAx9KHmOdUGcjVhg4Jnr
         dcTA==
X-Gm-Message-State: AB4q+uFG14ZWZF61eBsTJYrPx4Ho7cE9TzR35k+CZ4PmMKeusG1Ao7aN
	zIlyZYHAVvscW9FDDRhqJgejRDiOszTUbBt7CWy7hhggv+AEnx2n0F8DQd3xjjjtpYM=
X-Gm-Gg: AZFdTZdGYn8hknRDFI6j/8JjavyTNoEL/00jUS4jLFtUqu7OvrKsk6C2wgIl5mqu6qC
	0wPrpx+sUHv1q3BpRd3Vof8jZrjzuUXAcr25oEeK67xC9DDp5dghQMTG5aFzaQxbcw/wcCQhCqJ
	NXR5opPIlFUeeFta6qnjZ4R7Mg3VpQqmy6f9nwY/PERTZi24AHFV8Gg6FM+6+HkMcYgMVOviYbU
	X/TnfgGnJP1pY1ND+xP6BbusBocqufu4Y/tacWmjGxI3E6PAxh57Oa9yd6/WjS4KG8fl6+RqKY+
	jCes+RiFu9FaICSrlso+UVj7apsoL5IPZ7Ak3bBWcWDn/mJjAKE33uk6Zi26yI363s4ZPoUxGgS
	NFDBgMBPL9ps8+M6inyFgdtzs+F5CsgxEdOvcq1IyRAtK3X94CY1AJBO5TB4b9lH01CA+osSLMj
	ZU45oHhGIeAuERLlyWR7QlHEFF2Ha+P3J5njEXmcO7wceCI5EIZOYcTVGIMIlI3GyrAvCCngs8r
	jZ1Yj/EM1MnjVPYNezdBEiSZgsMK03Ky96D/KgZyqIcEglNoLhIfuIcnqo6gTrSWRfhm1vCvHHN
	rMTEf80aMJ2WYVaarPRU4It+RIasUnw39TZmvhszYedvWQIXwcrgvwOndBqtg68hPy7/tVNq8TE
	qWCgcafhwh28vMU7IJAzAx9pgKm7Klm3Tk2cwEGdnEApwSA==
X-Received: by 2002:a05:7300:3082:b0:38d:ee1:4198 with SMTP id 5a478bee46e88-38d0ee1461bmr11115436eec.22.1798181931130;
        Thu, 24 Dec 2026 22:58:51 -0800 (PST)
Received: from LAPTOP-NTHRMJ1N (dot1xs1355.14-192-19.wlan.ms.dendai.ac.jp. [133.14.197.75])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a363e7csm57222872eec.17.2026.12.24.22.58.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 22:58:50 -0800 (PST)
From: JUCK-Kurohasu <rinkairinne2.28@gmail.com>
To: linux-unionfs@vger.kernel.org
Cc: miklos@szeredi.hu,
	amir73il@gmail.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	"JUCK (Kohei Shimo)" <rinkairinne2.28@gmail.com>
Subject: [PATCH v4 2/2] selftests: add overlayfs copy up inode identity test
Date: Fri, 25 Dec 2026 15:58:31 +0900
Message-ID: <20261225065831.1110-3-rinkairinne2.28@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261225065831.1110-1-rinkairinne2.28@gmail.com>
References: <20261225065831.1110-1-rinkairinne2.28@gmail.com>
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
is evicted while the inode is pinned by an inotify watch, and that st_ino
does not change on copy up.

It covers the two common cases in which copy up stores a null origin file
handle: a mount made in a user namespace, and a ramfs lower, which has no
export operations, in the initial user namespace.  The ramfs tests run
with and without metacopy, and they also check a merge directory, which
is still found by its lower inode.

The user namespace tests also run without root.  The ramfs tests need
root and write /proc/sys/vm/drop_caches.
Signed-off-by: JUCK (Kohei Shimo) <rinkairinne2.28@gmail.com>
---
 .../filesystems/overlayfs/.gitignore          |   1 +
 .../selftests/filesystems/overlayfs/Makefile  |   2 +
 .../selftests/filesystems/overlayfs/config    |   5 +
 .../filesystems/overlayfs/copy_up_inode.c     | 319 ++++++++++++++++++
 4 files changed, 327 insertions(+)
 create mode 100644 tools/testing/selftests/filesystems/overlayfs/config
 create mode 100644 tools/testing/selftests/filesystems/overlayfs/copy_up_inode.c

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
index 382a59bda5..186bc76404 100644
--- a/tools/testing/selftests/filesystems/overlayfs/Makefile
+++ b/tools/testing/selftests/filesystems/overlayfs/Makefile
@@ -10,8 +10,10 @@ TEST_GEN_PROGS := dev_in_maps
 TEST_GEN_PROGS += set_layers_via_fds
 TEST_GEN_PROGS += idmapped_mounts
 TEST_GEN_PROGS += automount_in_layer
+TEST_GEN_PROGS += copy_up_inode
 
 include ../../lib.mk
 
 $(OUTPUT)/set_layers_via_fds: ../utils.c
 $(OUTPUT)/idmapped_mounts: ../utils.c
+$(OUTPUT)/copy_up_inode: ../utils.c
diff --git a/tools/testing/selftests/filesystems/overlayfs/config b/tools/testing/selftests/filesystems/overlayfs/config
new file mode 100644
index 0000000000..f83744b45a
--- /dev/null
+++ b/tools/testing/selftests/filesystems/overlayfs/config
@@ -0,0 +1,5 @@
+CONFIG_INOTIFY_USER=y
+CONFIG_OVERLAY_FS=y
+CONFIG_TMPFS=y
+CONFIG_TMPFS_XATTR=y
+CONFIG_USER_NS=y
diff --git a/tools/testing/selftests/filesystems/overlayfs/copy_up_inode.c b/tools/testing/selftests/filesystems/overlayfs/copy_up_inode.c
new file mode 100644
index 0000000000..68d76703b4
--- /dev/null
+++ b/tools/testing/selftests/filesystems/overlayfs/copy_up_inode.c
@@ -0,0 +1,319 @@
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
+ * operations (ramfs).  st_ino must not change on copy up in these mounts
+ * either.
+ *
+ * The tests that evict dentries write /proc/sys/vm/drop_caches.
+ */
+#define _GNU_SOURCE
+#include <errno.h>
+#include <fcntl.h>
+#include <sched.h>
+#include <stdio.h>
+#include <string.h>
+#include <unistd.h>
+#include <sys/file.h>
+#include <sys/inotify.h>
+#include <sys/mount.h>
+#include <sys/stat.h>
+#include <sys/xattr.h>
+
+#include "kselftest_harness.h"
+#include "../wrappers.h"
+#include "../utils.h"
+
+/* Each test mounts its own tmpfs here, in a private mount namespace */
+#define BASE	"/tmp"
+
+static bool ovl_supported(void)
+{
+	int fd = sys_fsopen("overlay", 0);
+
+	if (fd < 0)
+		return false;
+	close(fd);
+	return true;
+}
+
+static int create_file(const char *path)
+{
+	int fd = open(path, O_WRONLY | O_CREAT | O_EXCL | O_CLOEXEC, 0644);
+
+	if (fd < 0)
+		return -1;
+	if (write(fd, "lower", 5) != 5) {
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
+static bool same_ino(const char *a, const char *b)
+{
+	struct stat sa, sb;
+
+	return !lstat(a, &sa) && !lstat(b, &sb) &&
+	       sa.st_dev == sb.st_dev && sa.st_ino == sb.st_ino;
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
+/* Overlay mounted in a user namespace, so the origin fh is null */
+FIXTURE(userns) {
+};
+
+FIXTURE_SETUP(userns)
+{
+	if (enter_userns())
+		SKIP(return, "cannot create a user namespace");
+	ASSERT_EQ(unshare(CLONE_NEWNS), 0);
+	/* fsopen() needs the privileges that the user namespace gives */
+	if (!ovl_supported())
+		SKIP(return, "test requires overlayfs");
+	if (mount("tmpfs", BASE, "tmpfs", 0, "mode=0755"))
+		SKIP(return, "cannot mount tmpfs: %s", strerror(errno));
+	ASSERT_EQ(mkdir(BASE "/l", 0755), 0);
+	ASSERT_EQ(mkdir(BASE "/u", 0755), 0);
+	ASSERT_EQ(mkdir(BASE "/w", 0755), 0);
+	ASSERT_EQ(mkdir(BASE "/m", 0755), 0);
+	ASSERT_EQ(create_file(BASE "/l/f"), 0);
+	ASSERT_EQ(symlink("target", BASE "/l/s"), 0);
+
+	if (mount("overlay", BASE "/m", "overlay", 0,
+		  "lowerdir=" BASE "/l,upperdir=" BASE "/u,workdir=" BASE "/w,userxattr"))
+		SKIP(return, "cannot mount overlayfs in a user namespace: %s",
+		     strerror(errno));
+}
+
+FIXTURE_TEARDOWN(userns)
+{
+}
+
+TEST_F(userns, hardlink_of_copied_up_file)
+{
+	/* link() copies up f */
+	ASSERT_EQ(link(BASE "/m/f", BASE "/m/h"), 0);
+	EXPECT_TRUE(same_ino(BASE "/m/f", BASE "/m/h"));
+	EXPECT_TRUE(flock_conflicts(BASE "/m/f", BASE "/m/h"));
+}
+
+TEST_F(userns, hardlink_of_copied_up_symlink)
+{
+	/* a symlink is copied up through the workdir, not with O_TMPFILE */
+	ASSERT_EQ(link(BASE "/m/s", BASE "/m/s2"), 0);
+	EXPECT_TRUE(same_ino(BASE "/m/s", BASE "/m/s2"));
+}
+
+TEST_F(userns, const_ino_on_copy_up)
+{
+	struct stat before, after;
+	int fd;
+
+	fd = open(BASE "/m/f", O_RDONLY | O_CLOEXEC);
+	ASSERT_GE(fd, 0);
+	ASSERT_EQ(fstat(fd, &before), 0);
+	ASSERT_EQ(chmod(BASE "/m/f", 0600), 0);
+	ASSERT_EQ(access(BASE "/u/f", F_OK), 0);
+	ASSERT_EQ(fstat(fd, &after), 0);
+	EXPECT_EQ(before.st_dev, after.st_dev);
+	EXPECT_EQ(before.st_ino, after.st_ino);
+	close(fd);
+}
+
+/*
+ * Overlay mounted in the initial user namespace on a ramfs lower, which has
+ * no export operations, so the origin fh is null here too.
+ */
+FIXTURE(nofh) {
+	int in;
+};
+
+FIXTURE_VARIANT(nofh) {
+	const char *opts;
+	bool metacopy;
+};
+
+FIXTURE_VARIANT_ADD(nofh, full) {
+	.opts = "metacopy=off",
+};
+
+FIXTURE_VARIANT_ADD(nofh, metacopy) {
+	.opts = "metacopy=on,redirect_dir=on",
+	.metacopy = true,
+};
+
+FIXTURE_SETUP(nofh)
+{
+	char opts[256];
+
+	if (geteuid())
+		SKIP(return, "test requires root");
+	if (!ovl_supported())
+		SKIP(return, "test requires overlayfs");
+	self->in = inotify_init1(IN_CLOEXEC);
+	if (self->in < 0)
+		SKIP(return, "test requires inotify: %s", strerror(errno));
+
+	ASSERT_EQ(unshare(CLONE_NEWNS), 0);
+	ASSERT_EQ(mount("", "/", NULL, MS_REC | MS_PRIVATE, NULL), 0);
+	if (mount("tmpfs", BASE, "tmpfs", 0, "mode=0755"))
+		SKIP(return, "cannot mount tmpfs: %s", strerror(errno));
+	ASSERT_EQ(mkdir(BASE "/l", 0755), 0);
+	ASSERT_EQ(mkdir(BASE "/u", 0755), 0);
+	ASSERT_EQ(mkdir(BASE "/w", 0755), 0);
+	ASSERT_EQ(mkdir(BASE "/m", 0755), 0);
+	ASSERT_EQ(mount("ramfs", BASE "/l", "ramfs", 0, "mode=0755"), 0);
+	ASSERT_EQ(create_file(BASE "/l/f"), 0);
+	ASSERT_EQ(mkdir(BASE "/l/d", 0755), 0);
+	ASSERT_EQ(create_file(BASE "/l/d/inner"), 0);
+
+	snprintf(opts, sizeof(opts),
+		 "lowerdir=" BASE "/l,upperdir=" BASE "/u,workdir=" BASE "/w,%s",
+		 variant->opts);
+	ASSERT_EQ(mount("overlay", BASE "/m", "overlay", 0, opts), 0);
+
+	/* overlayfs falls back to metacopy=off if upper has no xattr support */
+	if (variant->metacopy) {
+		ASSERT_EQ(create_file(BASE "/l/probe"), 0);
+		ASSERT_EQ(chmod(BASE "/m/probe", 0600), 0);
+		if (getxattr(BASE "/u/probe", "trusted.overlay.metacopy",
+			     NULL, 0) < 0)
+			SKIP(return, "no metacopy: %s", strerror(errno));
+	}
+}
+
+FIXTURE_TEARDOWN(nofh)
+{
+	close(self->in);
+}
+
+TEST_F(nofh, hardlink_of_copied_up_file)
+{
+	int wd_f, wd_h;
+
+	wd_f = inotify_add_watch(self->in, BASE "/m/f", IN_ATTRIB);
+	ASSERT_GE(wd_f, 0);
+	/* link() copies up f */
+	ASSERT_EQ(link(BASE "/m/f", BASE "/m/h"), 0);
+	EXPECT_TRUE(same_ino(BASE "/m/f", BASE "/m/h"));
+	EXPECT_TRUE(flock_conflicts(BASE "/m/f", BASE "/m/h"));
+	wd_h = inotify_add_watch(self->in, BASE "/m/h", IN_ATTRIB);
+	EXPECT_EQ(wd_f, wd_h);
+}
+
+TEST_F(nofh, copied_up_file_after_dentry_eviction)
+{
+	int wd1, wd2;
+
+	wd1 = inotify_add_watch(self->in, BASE "/m/f", IN_ATTRIB);
+	ASSERT_GE(wd1, 0);
+	ASSERT_EQ(chmod(BASE "/m/f", 0600), 0);
+	ASSERT_EQ(drop_dentries(), 0);
+
+	wd2 = inotify_add_watch(self->in, BASE "/m/f", IN_ATTRIB);
+	EXPECT_EQ(wd1, wd2);
+}
+
+TEST_F(nofh, copied_up_dir_after_dentry_eviction)
+{
+	int wd1, wd2;
+
+	wd1 = inotify_add_watch(self->in, BASE "/m/d", IN_ATTRIB);
+	ASSERT_GE(wd1, 0);
+	ASSERT_EQ(chmod(BASE "/m/d", 0700), 0);
+	ASSERT_EQ(drop_dentries(), 0);
+
+	wd2 = inotify_add_watch(self->in, BASE "/m/d", IN_ATTRIB);
+	EXPECT_EQ(wd1, wd2);
+}
+
+/* With metacopy, the data is copied up after the inode was copied up */
+TEST_F(nofh, data_copy_up_after_dentry_eviction)
+{
+	int fd, wd1, wd2;
+
+	wd1 = inotify_add_watch(self->in, BASE "/m/f", IN_ATTRIB);
+	ASSERT_GE(wd1, 0);
+	ASSERT_EQ(link(BASE "/m/f", BASE "/m/h"), 0);
+	fd = open(BASE "/m/f", O_WRONLY | O_CLOEXEC);
+	ASSERT_GE(fd, 0);
+	close(fd);
+	ASSERT_LT(getxattr(BASE "/u/f", "trusted.overlay.metacopy", NULL, 0), 0);
+	ASSERT_EQ(drop_dentries(), 0);
+
+	wd2 = inotify_add_watch(self->in, BASE "/m/f", IN_ATTRIB);
+	EXPECT_EQ(wd1, wd2);
+	EXPECT_TRUE(same_ino(BASE "/m/f", BASE "/m/h"));
+}
+
+TEST_F(nofh, const_ino_on_copy_up)
+{
+	struct stat before, after;
+	int fd, wfd;
+
+	fd = open(BASE "/m/f", O_RDONLY | O_CLOEXEC);
+	ASSERT_GE(fd, 0);
+	ASSERT_EQ(fstat(fd, &before), 0);
+
+	ASSERT_EQ(chmod(BASE "/m/f", 0600), 0);
+	ASSERT_EQ(access(BASE "/u/f", F_OK), 0);
+	ASSERT_EQ(fstat(fd, &after), 0);
+	EXPECT_EQ(before.st_dev, after.st_dev);
+	EXPECT_EQ(before.st_ino, after.st_ino);
+
+	wfd = open(BASE "/m/f", O_WRONLY | O_CLOEXEC);
+	ASSERT_GE(wfd, 0);
+	close(wfd);
+	ASSERT_EQ(fstat(fd, &after), 0);
+	EXPECT_EQ(before.st_dev, after.st_dev);
+	EXPECT_EQ(before.st_ino, after.st_ino);
+	close(fd);
+}
+
+TEST_HARNESS_MAIN
