Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621906;
	b=a2BenrYcs3DvraUFEgbw+ARINdwYaBkRYAZaJ0uQqRXTXKBV+9cpbwJBW703zcxHOqKZ
	 RsiSS6H6qoikeF6D+IK3SErOOm0Eziwi6qckND8iRrRc5UTMc8E8skQNenU2JEJmFTerM
	 Wlmk3HT1hy40nfRlaXhhYkxUoc6IrDYpdWqyKKk481E6bXK/VwDRAETdXGBzT94jGAZI3
	 slDrxhMcAEfTMXSsvolRDtllb9L+JsuV0LOFFZKS//WhLvPjJje6EyZxeVLqlsrplNcmj
	 32i/4wR1tN6F4OlGomb8DdUzzFQl8PwXchlrjCDUx1QshcsQaEEZpCuXT+pWatniXOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621906;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=uNNkv/uO3X1+tR/NTRCHx8xsreMbwZDY3J2jQoU7mOQ=;
	b=Qqz7a1phCBpDFG6pi37N/kAuFljxrS1B6OeMVaFeAdazwQ/dBfnv1YFEtmzTpmXWQ8oB
	 XFroeCHtBaQE+JA7M15iFEWRCmBg4blW0ask9vhyg1y84UUynOvbS9lDfXHw+sR5faodN
	 sjsICpzbTUm5A7LXRqnPMKZaOB6wQbn70NUK8A5zXwbeDaAeBH7eMTUW3iP1HH9YXxlyS
	 27yk7tyOFyO7mdWspOgySxyrETDP1Sz2nfg2jLLdOjJmU3YSm8C7ggU+GAfAEbHJ6oj/O
	 OYnNvLbzUkqGgX4hxJ+4hFwGJfRLzkUfMVS/DZyr7Op3aCWrL9Q0qNwHIr321IYJ+YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rgbtyegi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAABF606C6AB;
	Fri, 18 Dec 2026 19:25:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rgbtyegi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 311D41F000D9;
	Fri, 18 Dec 2026 19:25:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621906;
	bh=uNNkv/uO3X1+tR/NTRCHx8xsreMbwZDY3J2jQoU7mOQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=RgbtyegikOhabeMN92Dz87LB+Pdj9qB4M7vEF5L83CHmbauoZxmeQgmfYI4OF+qcq
	 9UzlllzJCejGHpE2sYBOcnPh8YI3IBbydnTn4V5BCPkMTUKLxjr00vCuAFfPXsTeC2
	 1T3h+RoMtvGM3ifW8BO/u6W4/aji9DgK+KYYXv5UGLokHfuHVmo0m1FOV8iXh1fiFh
	 9vFWQZwcolSDN7oQeL/ESi2tlgl0Mynaw27/0NtpN62wbwNApibGisJZYnGWHAOoLi
	 zQ/4IOKDjmaA1gQXcPoxdaOPjeUjJnN7xSqi/+UyGFZf1ZcrLxf10zhooDGwwrRNST
	 fq6cezjSSJ7Aw==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:17:12 +0100
Subject: [PATCH RFC 74/83] selftests/splice: test splice() from a file into
 a pipe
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-74-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
 Jeff Layton <jlayton@kernel.org>, Chris Mason <mason@kernel.org>, 
 Josef Bacik <josef@toxicpanda.com>, David Hildenbrand <david@kernel.org>, 
 linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
 netdev@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, 
 Jan Kara <jack@suse.cz>, fuse-devel@lists.linux.dev, 
 linux-kernel@vger.kernel.org, virtualization@lists.linux.dev, 
 linux-unionfs@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, bpf@vger.kernel.org, linux-mm@kvack.org, 
 Jens Axboe <axboe@kernel.dk>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=14773; i=brauner@kernel.org;
 h=from:subject:message-id; bh=JcYrlbYG9QGU1rPTZ8XblqQHbLrbGvgSHfXhJsfNb2Y=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYcW2CFXgzvCgv+unFPiFTG1CDHlqahtRpOV6
 pjP6DT7aG2JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWHFgAKCRCOsFbVPuyx
 LRK7EADl/t2MQ57dKzlrN26Ny0wCKtUC8s1EWIhIAl6cB6L3LjIKKAcmlYYD1MtU4aU541hW6AZ
 qlMJydEXDM6dZw9HbYjO/UZpGMbYKPRaBVEnl1zdj4rwuR/q/fzn29zmENnPYXnpn89RJRrOPep
 a2ZMhktx83lC8YLYRVgvXNsfPNzcIdUP4kE5j+n3ygpYImnirlhaqVdZkdY2KQVUbuzfj6P6LJr
 Lzln6wzLEYMEr0TzuGOp7+GmaDMuN4nONQoghq6zOv1R4LacOns/8R8FR/XR6tOJJQBuLcNGRHf
 LFvkeGZ3aEJey/8j3KYpAi+qJQqDJcRnyrbh+ZhIJYEMSddY2+ywArREa9XUWOuwWRU6FLwZ85Q
 9mGkhdma1BHcDNx3Z5B4MFmIvZZxUeUIXJIvY3HmkzDRQrNxWhYn8l1cbPpZyhDeong2zHT+fqV
 MprtBm2hyiqiWwvbV400DdAhZXYrOic+OTglp/Pb94gheA+7ai9kWtBKCtdAD76D9th3msq4fFo
 U+yAmlhET3NJzQ3ePMaOchMS/Hcw2GOOXRKmz06tlc5tLeb6qnpDFnDQbplMwtGXOb/xVAeL8ml
 3NCHCfG2lIqiRE6MaXkV5+x0F2gACRHt45MF2XfRPzw1sOJApJ0Jjb6CIO+ynWC1atbTOAFN6fZ
 Oz29+H19harE0Gg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Check what splice() and sendfile() from a file into a pipe do:

- the file position and an explicit offset
- filling a pipe of any size with a single call
- a pipe that is partially full, full or without readers
- EOF
- the pipe getting the pages of the file and not copies of them
- fsnotify events
- /dev/zero and a terminal as files that can't seek
- the kernel not getting the memory it wants during the call

All of it passes with and without the detour through the private pipe of
the task.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 tools/testing/selftests/splice/.gitignore    |   1 +
 tools/testing/selftests/splice/Makefile      |   2 +-
 tools/testing/selftests/splice/config        |   5 +
 tools/testing/selftests/splice/splice_file.c | 399 +++++++++++++++++++++++++++
 4 files changed, 406 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/splice/.gitignore b/tools/testing/selftests/splice/.gitignore
index fb117cf605d9..a519a72f8d00 100644
--- a/tools/testing/selftests/splice/.gitignore
+++ b/tools/testing/selftests/splice/.gitignore
@@ -1,4 +1,5 @@
 # SPDX-License-Identifier: GPL-2.0-only
 default_file_splice_read
+splice_file
 splice_read
 splice_socket
diff --git a/tools/testing/selftests/splice/Makefile b/tools/testing/selftests/splice/Makefile
index b835c9287922..5012a33030b2 100644
--- a/tools/testing/selftests/splice/Makefile
+++ b/tools/testing/selftests/splice/Makefile
@@ -2,7 +2,7 @@
 CFLAGS += -O2 -Wall -pthread $(KHDR_INCLUDES)
 
 TEST_PROGS := default_file_splice_read.sh short_splice_read.sh
-TEST_GEN_PROGS := splice_socket
+TEST_GEN_PROGS := splice_file splice_socket
 TEST_GEN_PROGS_EXTENDED := default_file_splice_read splice_read
 LOCAL_HDRS += ../pipe/pipe_util.h
 
diff --git a/tools/testing/selftests/splice/config b/tools/testing/selftests/splice/config
index b0d59ed19b35..f06bd918b82d 100644
--- a/tools/testing/selftests/splice/config
+++ b/tools/testing/selftests/splice/config
@@ -1,7 +1,11 @@
 CONFIG_AF_KCM=m
 CONFIG_BPF_SYSCALL=y
+CONFIG_DEBUG_FS=y
 CONFIG_DIBS=m
 CONFIG_DIBS_LO=y
+CONFIG_FAILSLAB=y
+CONFIG_FAULT_INJECTION=y
+CONFIG_FAULT_INJECTION_DEBUG_FS=y
 CONFIG_INET=y
 CONFIG_INFINIBAND=m
 CONFIG_MPTCP=y
@@ -9,4 +13,5 @@ CONFIG_SMC=m
 CONFIG_TEST_LKM=m
 CONFIG_TLS=m
 CONFIG_UNIX=y
+CONFIG_UNIX98_PTYS=y
 CONFIG_USERFAULTFD=y
diff --git a/tools/testing/selftests/splice/splice_file.c b/tools/testing/selftests/splice/splice_file.c
new file mode 100644
index 000000000000..d20e6c15ee22
--- /dev/null
+++ b/tools/testing/selftests/splice/splice_file.c
@@ -0,0 +1,399 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Test what splice() and sendfile() from a file into a pipe return, where they
+ * leave the file position and which pages end up in the pipe.
+ */
+#define _GNU_SOURCE
+#include <errno.h>
+#include <fcntl.h>
+#include <limits.h>
+#include <pty.h>
+#include <signal.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+#include <sys/inotify.h>
+#include <sys/ioctl.h>
+#include <sys/mman.h>
+#include <sys/sendfile.h>
+#include <sys/stat.h>
+#include <sys/time.h>
+#include <sys/types.h>
+
+#include "../kselftest_harness.h"
+#include "../pipe/pipe_util.h"
+
+#define FILE_SIZE	(4 << 20)
+
+static unsigned char file_byte(size_t off)
+{
+	return off % 253;
+}
+
+FIXTURE(file)
+{
+	char path[PATH_MAX];
+	int fd;
+	int pipe[2];
+	/* How much a new pipe holds and how much one of its buffers */
+	int pipe_size;
+	int page_size;
+	char *buf;
+	char *junk;
+};
+
+FIXTURE_SETUP(file)
+{
+	size_t i;
+
+	self->buf = malloc(FILE_SIZE);
+	ASSERT_NE(self->buf, NULL);
+	for (i = 0; i < FILE_SIZE; i++)
+		self->buf[i] = file_byte(i);
+
+	snprintf(self->path, sizeof(self->path), "/tmp/splice_file.%d", getpid());
+	self->fd = open(self->path, O_RDWR | O_CREAT | O_TRUNC, 0600);
+	ASSERT_GE(self->fd, 0);
+	ASSERT_EQ(write(self->fd, self->buf, FILE_SIZE), FILE_SIZE);
+	ASSERT_EQ(lseek(self->fd, 0, SEEK_SET), 0);
+	ASSERT_EQ(pipe(self->pipe), 0);
+	self->pipe_size = fcntl(self->pipe[1], F_GETPIPE_SZ);
+	ASSERT_GT(self->pipe_size, 0);
+	ASSERT_LT(self->pipe_size, FILE_SIZE);
+	self->page_size = sysconf(_SC_PAGESIZE);
+	self->junk = calloc(1, self->page_size);
+	ASSERT_NE(self->junk, NULL);
+	signal(SIGPIPE, SIG_IGN);
+}
+
+FIXTURE_TEARDOWN(file)
+{
+	close(self->fd);
+	close(self->pipe[0]);
+	close(self->pipe[1]);
+	unlink(self->path);
+	free(self->buf);
+	free(self->junk);
+}
+
+/* Read @len bytes from the pipe and compare them with the file at @off. */
+static int check_pipe(int fd, const char *want, size_t off, size_t len)
+{
+	char buf[4096];
+
+	while (len) {
+		size_t chunk = len < sizeof(buf) ? len : sizeof(buf);
+		ssize_t n = read(fd, buf, chunk);
+
+		if (n <= 0)
+			return -1;
+		if (memcmp(buf, want + off, n))
+			return -1;
+		off += n;
+		len -= n;
+	}
+	return 0;
+}
+
+/* Without an offset the file position moves by what was spliced. */
+TEST_F(file, position)
+{
+	ASSERT_EQ(splice(self->fd, NULL, self->pipe[1], NULL, 10000, 0), 10000);
+	ASSERT_EQ(lseek(self->fd, 0, SEEK_CUR), 10000);
+	ASSERT_EQ(check_pipe(self->pipe[0], self->buf, 0, 10000), 0);
+
+	ASSERT_EQ(splice(self->fd, NULL, self->pipe[1], NULL, 5000, 0), 5000);
+	ASSERT_EQ(lseek(self->fd, 0, SEEK_CUR), 15000);
+	ASSERT_EQ(check_pipe(self->pipe[0], self->buf, 10000, 5000), 0);
+}
+
+/* With an offset the offset moves and the file position doesn't. */
+TEST_F(file, offset)
+{
+	loff_t off = 12345;
+
+	ASSERT_EQ(splice(self->fd, &off, self->pipe[1], NULL, 10000, 0), 10000);
+	ASSERT_EQ(off, 22345);
+	ASSERT_EQ(lseek(self->fd, 0, SEEK_CUR), 0);
+	ASSERT_EQ(check_pipe(self->pipe[0], self->buf, 12345, 10000), 0);
+}
+
+/* One call fills the pipe independent of its size. */
+TEST_F(file, fill)
+{
+	int big = 4 * self->pipe_size;
+
+	ASSERT_EQ(splice(self->fd, NULL, self->pipe[1], NULL, FILE_SIZE, 0), self->pipe_size);
+	ASSERT_EQ(lseek(self->fd, 0, SEEK_CUR), self->pipe_size);
+	ASSERT_EQ(check_pipe(self->pipe[0], self->buf, 0, self->pipe_size), 0);
+
+	if (fcntl(self->pipe[1], F_SETPIPE_SZ, big) != big)
+		SKIP(return, "can't make the pipe bigger");
+	ASSERT_EQ(lseek(self->fd, 0, SEEK_SET), 0);
+	ASSERT_EQ(splice(self->fd, NULL, self->pipe[1], NULL, FILE_SIZE, 0), big);
+	ASSERT_EQ(lseek(self->fd, 0, SEEK_CUR), big);
+	ASSERT_EQ(check_pipe(self->pipe[0], self->buf, 0, big), 0);
+}
+
+/* What doesn't fit into a partially filled pipe stays in the file. */
+TEST_F(file, partial)
+{
+	int rest = self->pipe_size - self->page_size;
+
+	ASSERT_EQ(write(self->pipe[1], self->junk, self->page_size), self->page_size);
+	ASSERT_EQ(splice(self->fd, NULL, self->pipe[1], NULL, FILE_SIZE, 0), rest);
+	ASSERT_EQ(lseek(self->fd, 0, SEEK_CUR), rest);
+	ASSERT_EQ(read(self->pipe[0], self->junk, self->page_size), self->page_size);
+	ASSERT_EQ(check_pipe(self->pipe[0], self->buf, 0, rest), 0);
+}
+
+/* EOF is 0 and a short file gives a short splice. */
+TEST_F(file, eof)
+{
+	loff_t off = FILE_SIZE - 100;
+
+	ASSERT_EQ(splice(self->fd, &off, self->pipe[1], NULL, 10000, 0), 100);
+	ASSERT_EQ(off, FILE_SIZE);
+	ASSERT_EQ(splice(self->fd, &off, self->pipe[1], NULL, 10000, 0), 0);
+	ASSERT_EQ(off, FILE_SIZE);
+}
+
+/*
+ * A full pipe means -EAGAIN with SPLICE_F_NONBLOCK or O_NONBLOCK and
+ * nothing moves.
+ */
+TEST_F(file, pipe_full)
+{
+	int i;
+
+	for (i = 0; i < self->pipe_size / self->page_size; i++)
+		ASSERT_EQ(write(self->pipe[1], self->junk, self->page_size), self->page_size);
+
+	ASSERT_EQ(splice(self->fd, NULL, self->pipe[1], NULL, 10000, SPLICE_F_NONBLOCK), -1);
+	ASSERT_EQ(errno, EAGAIN);
+	ASSERT_EQ(lseek(self->fd, 0, SEEK_CUR), 0);
+
+	fcntl(self->pipe[1], F_SETFL, fcntl(self->pipe[1], F_GETFL) | O_NONBLOCK);
+	ASSERT_EQ(splice(self->fd, NULL, self->pipe[1], NULL, 10000, 0), -1);
+	ASSERT_EQ(errno, EAGAIN);
+	ASSERT_EQ(sendfile(self->pipe[1], self->fd, NULL, 10000), -1);
+	ASSERT_EQ(errno, EAGAIN);
+	ASSERT_EQ(lseek(self->fd, 0, SEEK_CUR), 0);
+}
+
+/* Without readers the splice() must fail with -EPIPE and nothing moves. */
+TEST_F(file, pipe_no_readers)
+{
+	close(self->pipe[0]);
+	self->pipe[0] = -1;
+	ASSERT_EQ(splice(self->fd, NULL, self->pipe[1], NULL, 10000, 0), -1);
+	ASSERT_EQ(errno, EPIPE);
+	ASSERT_EQ(lseek(self->fd, 0, SEEK_CUR), 0);
+}
+
+/* Test sendfile() into a pipe with and without an offset. */
+TEST_F(file, sendfile)
+{
+	off_t off = 4000;
+
+	ASSERT_EQ(sendfile(self->pipe[1], self->fd, &off, 10000), 10000);
+	ASSERT_EQ(off, 14000);
+	ASSERT_EQ(lseek(self->fd, 0, SEEK_CUR), 0);
+	ASSERT_EQ(check_pipe(self->pipe[0], self->buf, 4000, 10000), 0);
+
+	ASSERT_EQ(sendfile(self->pipe[1], self->fd, NULL, 10000), 10000);
+	ASSERT_EQ(lseek(self->fd, 0, SEEK_CUR), 10000);
+	ASSERT_EQ(check_pipe(self->pipe[0], self->buf, 0, 10000), 0);
+}
+
+/*
+ * The pipe gets the pages of the file and not copies. So what is written to
+ * the file after the splice shows up in the pipe.
+ */
+TEST_F(file, same_pages)
+{
+	char in[4096], out[4096];
+
+	memset(out, 0xaa, sizeof(out));
+	ASSERT_EQ(splice(self->fd, NULL, self->pipe[1], NULL, sizeof(in), 0), sizeof(in));
+	ASSERT_EQ(pwrite(self->fd, out, sizeof(out), 0), sizeof(out));
+	ASSERT_EQ(read(self->pipe[0], in, sizeof(in)), sizeof(in));
+	ASSERT_EQ(memcmp(in, out, sizeof(in)), 0);
+}
+
+/* The file is accessed and the fifo is modified. */
+TEST_F(file, fsnotify)
+{
+	char fifo[PATH_MAX], ev[4096];
+	struct inotify_event *event;
+	int ino, rd, wr, mask = 0;
+	ssize_t n, pos;
+
+	snprintf(fifo, sizeof(fifo), "/tmp/splice_file.fifo.%d", getpid());
+	ASSERT_EQ(mkfifo(fifo, 0600), 0);
+	rd = open(fifo, O_RDONLY | O_NONBLOCK);
+	wr = open(fifo, O_WRONLY);
+	ASSERT_GE(rd, 0);
+	ASSERT_GE(wr, 0);
+
+	ino = inotify_init1(IN_NONBLOCK);
+	ASSERT_GE(ino, 0);
+	ASSERT_GE(inotify_add_watch(ino, self->path, IN_ACCESS), 0);
+	ASSERT_GE(inotify_add_watch(ino, fifo, IN_MODIFY), 0);
+
+	ASSERT_EQ(splice(self->fd, NULL, wr, NULL, 4096, 0), 4096);
+	n = read(ino, ev, sizeof(ev));
+	ASSERT_GT(n, 0);
+	for (pos = 0; pos < n; pos += sizeof(*event) + event->len) {
+		event = (void *)(ev + pos);
+		mask |= event->mask;
+	}
+	ASSERT_EQ(mask & (IN_ACCESS | IN_MODIFY), IN_ACCESS | IN_MODIFY);
+
+	close(ino);
+	close(rd);
+	close(wr);
+	unlink(fifo);
+}
+
+/* /dev/zero never runs out. */
+TEST_F(file, dev_zero)
+{
+	char in[4096], zero[4096] = {};
+	int fd, i;
+
+	fd = open("/dev/zero", O_RDONLY);
+	ASSERT_GE(fd, 0);
+	ASSERT_EQ(splice(fd, NULL, self->pipe[1], NULL, FILE_SIZE, 0), self->pipe_size);
+	for (i = 0; i < self->pipe_size / (int)sizeof(in); i++) {
+		ASSERT_EQ(read(self->pipe[0], in, sizeof(in)), sizeof(in));
+		ASSERT_EQ(memcmp(in, zero, sizeof(in)), 0);
+	}
+	close(fd);
+}
+
+/*
+ * On a terminal a line that was typed is spliced and no line means -EAGAIN or
+ * a wait.
+ */
+TEST_F(file, tty)
+{
+	int master, slave;
+	char in[16];
+
+	ASSERT_EQ(openpty(&master, &slave, NULL, NULL, NULL), 0);
+	ASSERT_EQ(write(master, "hello\n", 6), 6);
+	ASSERT_EQ(splice(slave, NULL, self->pipe[1], NULL, 4096, 0), 6);
+	ASSERT_EQ(read(self->pipe[0], in, sizeof(in)), 6);
+	ASSERT_EQ(memcmp(in, "hello\n", 6), 0);
+
+	fcntl(slave, F_SETFL, fcntl(slave, F_GETFL) | O_NONBLOCK);
+	ASSERT_EQ(splice(slave, NULL, self->pipe[1], NULL, 4096, 0), -1);
+	ASSERT_EQ(errno, EAGAIN);
+	close(master);
+	close(slave);
+}
+
+/* A signal gets a splice() out of its wait for the terminal. */
+TEST_F(file, tty_signal)
+{
+	struct itimerval it = { .it_value.tv_usec = 100000 };
+	struct sigaction sa = { .sa_handler = sigalrm };
+	int master, slave;
+
+	ASSERT_EQ(openpty(&master, &slave, NULL, NULL, NULL), 0);
+	ASSERT_EQ(sigaction(SIGALRM, &sa, NULL), 0);
+	ASSERT_EQ(setitimer(ITIMER_REAL, &it, NULL), 0);
+	ASSERT_EQ(splice(slave, NULL, self->pipe[1], NULL, 4096, 0), -1);
+	ASSERT_EQ(errno, EINTR);
+	close(master);
+	close(slave);
+}
+
+/* Try to use a file that wasn't opened for reading and a pipe as source. */
+TEST_F(file, refused)
+{
+	int fd, other[2];
+
+	fd = open(self->path, O_WRONLY);
+	ASSERT_GE(fd, 0);
+	ASSERT_EQ(splice(fd, NULL, self->pipe[1], NULL, 4096, 0), -1);
+	ASSERT_EQ(errno, EBADF);
+	close(fd);
+
+	ASSERT_EQ(pipe(other), 0);
+	ASSERT_EQ(sendfile(self->pipe[1], other[0], NULL, 4096), -1);
+	ASSERT_EQ(errno, EINVAL);
+	close(other[0]);
+	close(other[1]);
+}
+
+#define FAIL_NTH		"/proc/thread-self/fail-nth"
+#define FAILSLAB_GFP_WAIT	"/sys/kernel/debug/failslab/ignore-gfp-wait"
+
+static int knob(const char *path, char *old, const char *new)
+{
+	int fd = open(path, O_RDWR);
+	ssize_t n = 1;
+
+	if (fd < 0)
+		return -1;
+	if (old)
+		n = read(fd, old, 1);
+	if (n == 1 && new)
+		n = pwrite(fd, new, 1, 0);
+	close(fd);
+	return n == 1 ? 0 : -1;
+}
+
+/*
+ * The kernel doesn't get the memory that it wants for a splice(). The call
+ * does all there is to do or it fails and leaves everything where it was,
+ * whatever the memory was wanted for. It doesn't come back with less than fits
+ * into the pipe as if the file had ended.
+ */
+TEST_F(file, no_memory)
+{
+	int page = self->page_size, big = 32 * page;
+	int nth, avail = -1, err;
+	char old = 0;
+	ssize_t n;
+
+	/* Fault injection ignores allocations that may sleep by default. */
+	if (knob(FAILSLAB_GFP_WAIT, &old, "N"))
+		SKIP(return, "no fault injection for allocations");
+	nth = open(FAIL_NTH, O_WRONLY);
+	if (nth < 0) {
+		knob(FAILSLAB_GFP_WAIT, NULL, &old);
+		SKIP(return, "no fault injection for a task");
+	}
+
+	/* The task has spliced before, into a pipe of the usual size. */
+	ASSERT_EQ(splice(self->fd, NULL, self->pipe[1], NULL, page, 0), page);
+	ASSERT_EQ(check_pipe(self->pipe[0], self->buf, 0, page), 0);
+	ASSERT_EQ(fcntl(self->pipe[1], F_SETPIPE_SZ, big), big);
+
+	/* The next allocation of this task fails. */
+	ASSERT_EQ(pwrite(nth, "1", 1, 0), 1);
+	n = splice(self->fd, NULL, self->pipe[1], NULL, big, 0);
+	err = errno;
+	/* Turning it off is what fails if nothing else did. */
+	if (pwrite(nth, "0", 1, 0) != 1)
+		pwrite(nth, "0", 1, 0);
+	close(nth);
+	knob(FAILSLAB_GFP_WAIT, NULL, &old);
+
+	ASSERT_EQ(ioctl(self->pipe[0], FIONREAD, &avail), 0);
+	if (n < 0) {
+		ASSERT_EQ(err, ENOMEM);
+		ASSERT_EQ(avail, 0);
+		ASSERT_EQ(lseek(self->fd, 0, SEEK_CUR), page);
+	} else {
+		ASSERT_EQ(n, big);
+		ASSERT_EQ(avail, big);
+		ASSERT_EQ(lseek(self->fd, 0, SEEK_CUR), page + big);
+	}
+}
+
+TEST_HARNESS_MAIN

-- 
2.53.0

