Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621946;
	b=Q2SBEb4I9Y/VP+q7GEers6KQm72g3NSx3bfMQuYBAPhnQhq0MWpgINvdp9pUnoOttUTT
	 FnLDCWi5F/ADHy/HaPDkQjrY0NNc2PYv4KjCMiVyDs/pc9LJcTWFGhZh8dfQvBsI3Ybda
	 hqugnmxLJxS06aEImUxx0KOCkRf9Y3eLWrzCxqsgqULeJMZPS5C8lRYhdQp4zeYn6nt7u
	 FrI5KY8dOMvVu31oNN/dAzEtaU4crmi2KbpUB0gaTeoG04kcM+iDVzP7N58lHLYkC0k/B
	 olpXrvXyUakxL5SPgUKZL1z4V6/czZybvv1rohQulhzxM11oU6H+q2yAYNFniUnyKmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621946;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=vssdZV8yp4nWkIHgujmLY2f2iVPOZ1rZ2B9X4LT6K0E=;
	b=kX17A4MgRUQpJVAsx696rjaoP1aQL6bd9LzAGHBx0lk0fRMvMOMOfDlEP7JX9LzsRDp2
	 2k8YwruPUmhZ/dGQpFQ8vVY45qRHOGYAhrZSMHk5L8WmxmUqvnSek1+sjtreltnSJbAL6
	 xI9kvoZ1Mjaru3D6gh7/MACNN5B+lCB+iVZylIpTQdTOVIiJMwnpk1rJzSvf3TGTmlUQc
	 D1jVwajB1gB+j8oIOjfkLYGUR8oZv/zJDXuZ7C3yu02qzxoEp+YCqE/Gw3WthYeeRAZAV
	 GInkGfF+PFpKEzGQGhHUvv3u4nA3m++OiKD+pvuan4ND/W4LKltqK9l4OWU8ykBbNwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mvoYk+tT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5F0C606C688;
	Fri, 18 Dec 2026 19:25:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mvoYk+tT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86A931F000DB;
	Fri, 18 Dec 2026 19:25:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621945;
	bh=vssdZV8yp4nWkIHgujmLY2f2iVPOZ1rZ2B9X4LT6K0E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=mvoYk+tT/7IbVw2c/B6vaoAVq8TMx/tfX+sLXPd0jkj5V14T7glknePbPVSplR4E/
	 HcIGBJ+Ea3DnK1MstcaT3R7MFq/roGqxMjH/OPNGOldPKf5UMs/8gP2N5r2rAvHfxu
	 +N3Js/fO72jl+NVIMjL0UfG3T9nEe+fn0b7C6hhvJQbO57wu1faEXIOo/YGUcy3EjQ
	 s8pZMU803DF7G7GejESlFCWZrezcMVZN6YapylLKWHXeezG/FEO9cHXjkxXwm1Df1V
	 kbKE7QmkuMXQUuayxBXziV4aWBJzstfkaCIQRIme34vZnbGBsAKQ37IrnsF1lxqa/f
	 Uq0hD+g4IulDA==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:17:20 +0100
Subject: [PATCH RFC 82/83] selftests/pipe: test splicing big replies into
 /dev/fuse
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-82-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=12219; i=brauner@kernel.org;
 h=from:subject:message-id; bh=8EiZWcrz5kJYbhs+Cxz0FCs1yt1AouR+eX5PYp++qOU=;
 b=kA0DAAoBjrBW1T7ssS0ByyZiAGslhyOhOppug5g6ALvB8pcvi5JK9hBT/T4qLry92A42y7lio
 4kCMwQAAQoAHRYhBO27a3LjkS29V1IRMI6wVtU+7LEtBQJrJYcjAAoJEI6wVtU+7LEtaRcQAJoj
 OVRCTEe0/jzTKBFyiw6vr+nzec63M35Q3EVB1+zd6v/qDtYBCc1/MY57dwt+XEiZZrATGm3GUv6
 awZAibsHonKqDb1ETg1pSeHVjdRAu665WNjcUr6S3l9+609xg63R1cwRYxCdfOdpc6Xc8ywIPNI
 OuGTw/orkmq6GultniEP5BEsWHYrJfR2dydis5r/M6FshLIbYe76gbgAk0H8uNF4NoDXDCgC36e
 +xL8zDGvoL+ZN7nQYZqPTre01GR2gAP7SjZJoL654DReQU1w0qO2qmaLtmOZIzWtY+KeAXXCrUZ
 /2B+sjSmDovQElU96cxo5MbyMh9p148LGHNv/1vsfepiYCzJaFpVE5gebctMi+ye9L57SqBw9HC
 3wqqMCHBLzS3sjf405t72xCai8cmVAbxPU+Pn942U6+z5TnJ4bx8jgbwutQhUZxrk7BbAV1ih3G
 gdLDERihNKBuXbRfeLHloMzibKTXXVbaSmy8p9hpsldHROfjPwzVQ28rZmR+D7UmcaH2FJL8L8G
 1PLbbPEECknv6O23OKyVWswONZ5D0RE8fjamN/d+Kpl3Qykmi/GQHgk+hVBvDQfajVTGCRNVxzA
 ub4bLmrFgjQ/2h6b0lMOb1ELeZEBN3kl2Hb6L7oaOwgaesgW/pa6Yt+vgwxNuH7oSy9MrZUnTOk
 tQyMq
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Verify that a reply with more buffers than one lock hold looks at (more
than 256) is received as a whole and that a reader that waits behind the
splice only gets what follows it. A pipe that holds less fails with
EINVAL and keeps its data and a writer that waits on a full pipe is
woken.

Also verify that a splice() to a file that writes more buffers than one
lock hold releases keeps the rest of them to itself.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 tools/testing/selftests/pipe/pipe_fuse.c | 362 ++++++++++++++++++++++++++++++-
 1 file changed, 361 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/pipe/pipe_fuse.c b/tools/testing/selftests/pipe/pipe_fuse.c
index ce460c40c049..c3027aea9450 100644
--- a/tools/testing/selftests/pipe/pipe_fuse.c
+++ b/tools/testing/selftests/pipe/pipe_fuse.c
@@ -2,7 +2,9 @@
 /*
  * Test that a FUSE server that doesn't answer can't keep a pipe to itself
  * as the source or the sink of a splice() or as what backs the memory that
- * a read() or a write() uses.
+ * a read() or a write() uses. Also test that a reply that is spliced into
+ * /dev/fuse is taken out of the pipe as a whole no matter how many buffers
+ * it has.
  */
 #include "fuse_stall.h"
 
@@ -13,6 +15,7 @@
 #include <sys/ioctl.h>
 #include <sys/mman.h>
 #include <sys/syscall.h>
+#include <sys/xattr.h>
 
 #include "../kselftest_harness.h"
 #include "pipe_util.h"
@@ -1832,4 +1835,361 @@ TEST_F(fuse, dev_splice_uring)
 		SKIP(return, "no io_uring");
 }
 
+/* Buffer that we read requests into when we serve a FUSE device ourselves. */
+static char dev_buf[2 * FUSE_MIN_READ_BUFFER];
+
+/*
+ * Serve @dev until a request with @opcode comes in and return its unique id,
+ * or 0 if none came in time. FUSE_INIT is answered, everything else fails
+ * with ENOSYS.
+ */
+static uint64_t dev_wait_request(int dev, uint32_t opcode)
+{
+	struct fuse_in_header *ih = (void *)dev_buf;
+
+	for (;;) {
+		struct pollfd pfd = { .fd = dev, .events = POLLIN };
+
+		if (poll(&pfd, 1, OP_TIMEOUT_MS) != 1 ||
+		    read(dev, dev_buf, sizeof(dev_buf)) < (ssize_t)sizeof(*ih))
+			return 0;
+		if (ih->opcode == opcode)
+			return ih->unique;
+		if (ih->opcode == FUSE_INIT) {
+			struct fuse_init_in *ii = (void *)(ih + 1);
+			struct fuse_init_out io = {
+				.major = FUSE_KERNEL_VERSION,
+				.minor = ii->minor < FUSE_KERNEL_MINOR_VERSION ?
+					 ii->minor : FUSE_KERNEL_MINOR_VERSION,
+				.max_write = 4096,
+			};
+
+			fuse_stall_reply(dev, ih->unique, 0, &io, sizeof(io));
+			continue;
+		}
+		fuse_stall_reply(dev, ih->unique, -ENOSYS, NULL, 0);
+	}
+}
+
+/* More buffers than one lock hold looks at. */
+#define REPLY_BUFS	300
+
+/* Word @i of the data of a reply. */
+static uint64_t reply_word(int i)
+{
+	return 0x7069706500000000ULL | i;
+}
+
+/*
+ * Put a reply to @unique into the pipe @wr: the header and then @nr words,
+ * each with its own vmsplice() so that it gets its own buffer. The memory
+ * stays as it is, the pipe refers to it. Returns the length.
+ */
+static ssize_t queue_reply(int wr, uint64_t unique, int nr)
+{
+	static struct fuse_out_header oh;
+	static uint64_t data[REPLY_BUFS];
+	struct iovec iov = { .iov_base = &oh, .iov_len = sizeof(oh) };
+	int i;
+
+	oh.len = sizeof(oh) + nr * sizeof(data[0]);
+	oh.unique = unique;
+	if (vmsplice(wr, &iov, 1, 0) != sizeof(oh))
+		return -1;
+	for (i = 0; i < nr; i++) {
+		data[i] = reply_word(i);
+		iov.iov_base = &data[i];
+		iov.iov_len = sizeof(data[i]);
+		if (vmsplice(wr, &iov, 1, 0) != sizeof(data[i]))
+			return -1;
+	}
+	return oh.len;
+}
+
+/*
+ * getxattr() on the root of the FUSE mount at @dir in a child which closes
+ * @dev. It exits with 0 if it got the @nr words of a reply.
+ */
+static pid_t start_getxattr(const char *dir, int dev, int nr)
+{
+	static uint64_t got[REPLY_BUFS + 1];
+	pid_t pid = fork();
+	ssize_t n;
+	int i;
+
+	if (pid)
+		return pid;
+	close(dev);
+	n = getxattr(dir, "user.pipe", got, sizeof(got));
+	if (n != nr * (ssize_t)sizeof(got[0]))
+		_exit(1);
+	for (i = 0; i < nr; i++) {
+		if (got[i] != reply_word(i))
+			_exit(2);
+	}
+	_exit(0);
+}
+
+/* Splice @len bytes of the pipe at @path into @dev in a child. */
+static pid_t start_reply_splicer(const char *path, int dev, size_t len)
+{
+	pid_t pid = fork();
+	int in;
+
+	if (pid)
+		return pid;
+	in = open(path, O_RDONLY);
+	if (in < 0)
+		_exit(3);
+	_exit(splice(in, NULL, dev, NULL, len, 0) == (ssize_t)len ? 0 : 1);
+}
+
+/*
+ * Read the pipe at @path in a child which closes @wr and @dev. It exits with
+ * 0 if it got a page of 't' and nothing else.
+ */
+static pid_t start_page_reader(const char *path, int wr, int dev)
+{
+	char buf[2 * CHUNK];
+	pid_t pid = fork();
+	int in, i;
+
+	if (pid)
+		return pid;
+	close(wr);
+	close(dev);
+	in = open(path, O_RDONLY);
+	if (in < 0)
+		_exit(3);
+	if (read(in, buf, sizeof(buf)) != CHUNK)
+		_exit(1);
+	for (i = 0; i < CHUNK; i++) {
+		if (buf[i] != 't')
+			_exit(2);
+	}
+	_exit(0);
+}
+
+/*
+ * A splice() into /dev/fuse takes a reply as a whole. One lock hold looks at
+ * up to 256 buffers. So a reply with more is claimed and taken out of the
+ * pipe in pieces. No other task gets any of it in the meantime so a reader
+ * that waits behind the splice only gets what follows the reply.
+ */
+TEST_F(fuse, dev_splice_whole)
+{
+	char dir[] = "/tmp/pipe-fuse-dev-XXXXXX", page[CHUNK];
+	pid_t getter, splicer, reader;
+	int dev, status, avail = -1;
+	uint64_t unique;
+	ssize_t len;
+
+	if (!self->mounted)
+		SKIP(return, "no FUSE mount");
+	if (variant->kind != HOLDER_SPLICE_TO_FILE)
+		SKIP(return, "only for a splice() that writes the pipe out");
+	if (fcntl(self->wr, F_SETPIPE_SZ, 1024 * CHUNK) != 1024 * CHUNK)
+		SKIP(return, "no pipe of 1024 pages: needs CAP_SYS_RESOURCE");
+
+	dev = mount_fuse_dev(dir);
+	ASSERT_GE(dev, 0);
+	getter = start_getxattr(dir, dev, REPLY_BUFS);
+	ASSERT_GT(getter, 0);
+	unique = dev_wait_request(dev, FUSE_GETXATTR);
+	ASSERT_NE(unique, 0);
+
+	/* Behind the page that the holder works on: the reply and a page. */
+	len = queue_reply(self->wr, unique, REPLY_BUFS);
+	ASSERT_GT(len, 0);
+	memset(page, 't', sizeof(page));
+	ASSERT_EQ(write(self->wr, page, sizeof(page)), sizeof(page));
+
+	/* Behind the holder: first the splice, then a reader. */
+	splicer = start_reply_splicer(self->rd_path, dev, len);
+	ASSERT_GT(splicer, 0);
+	ASSERT_EQ(wait_asleep(splicer), 0);
+	reader = start_page_reader(self->rd_path, self->wr, dev);
+	ASSERT_GT(reader, 0);
+	ASSERT_EQ(wait_asleep(reader), 0);
+
+	fuse_stall_release(&self->fs, 1);
+	ASSERT_EQ(waitpid(self->holder, &status, 0), self->holder);
+	ASSERT_EQ(wait_exit(splicer), 0);
+	ASSERT_EQ(wait_exit(getter), 0);
+	ASSERT_EQ(wait_exit(reader), 0);
+	ASSERT_EQ(ioctl(self->rd, FIONREAD, &avail), 0);
+	ASSERT_EQ(avail, 0);
+
+	umount2(dir, MNT_DETACH);
+	close(dev);
+	rmdir(dir);
+}
+
+/* Mount a FUSE device that we serve ourselves, see mount_fuse_dev(). */
+static int mount_own_fuse_dev(char *dir)
+{
+	if (become_mounter())
+		return -1;
+	/* Keep the mount to ourselves. */
+	mount(NULL, "/", NULL, MS_REC | MS_PRIVATE, NULL);
+	return mount_fuse_dev(dir);
+}
+
+/*
+ * Test that a splice() into /dev/fuse of more than the pipe holds fails with
+ * EINVAL and leaves the pipe as it was even if it had to claim what it looked
+ * at to find that out. The reply can be spliced afterwards.
+ */
+TEST(dev_splice_short)
+{
+	char dir[] = "/tmp/pipe-fuse-dev-XXXXXX";
+	int p[2], dev, avail = -1;
+	struct pollfd pfd;
+	uint64_t unique;
+	pid_t getter;
+	ssize_t len;
+
+	ASSERT_EQ(pipe(p), 0);
+	/* Before a user namespace takes CAP_SYS_RESOURCE away. */
+	if (fcntl(p[1], F_SETPIPE_SZ, 1024 * CHUNK) != 1024 * CHUNK)
+		SKIP(return, "no pipe of 1024 pages: needs CAP_SYS_RESOURCE");
+	dev = mount_own_fuse_dev(dir);
+	if (dev < 0)
+		SKIP(return, "can't mount a FUSE filesystem");
+
+	getter = start_getxattr(dir, dev, REPLY_BUFS);
+	ASSERT_GT(getter, 0);
+	unique = dev_wait_request(dev, FUSE_GETXATTR);
+	ASSERT_NE(unique, 0);
+	len = queue_reply(p[1], unique, REPLY_BUFS);
+	ASSERT_GT(len, 0);
+
+	ASSERT_EQ(splice(p[0], NULL, dev, NULL, len + 1, 0), -1);
+	ASSERT_EQ(errno, EINVAL);
+	ASSERT_EQ(ioctl(p[0], FIONREAD, &avail), 0);
+	ASSERT_EQ(avail, len);
+	/* Nothing is claimed anymore, a claimed tail wouldn't be readable. */
+	pfd = (struct pollfd){ .fd = p[0], .events = POLLIN };
+	ASSERT_EQ(poll(&pfd, 1, 0), 1);
+
+	ASSERT_EQ(splice(p[0], NULL, dev, NULL, len, 0), len);
+	ASSERT_EQ(wait_exit(getter), 0);
+
+	umount2(dir, MNT_DETACH);
+	close(dev);
+	rmdir(dir);
+	close(p[0]);
+	close(p[1]);
+}
+
+/*
+ * A splice() into /dev/fuse that takes a reply out of a full pipe makes
+ * space. Make sure that the writer that waits for it is woken.
+ */
+TEST(dev_splice_wakes_writer)
+{
+	char dir[] = "/tmp/pipe-fuse-dev-XXXXXX";
+	pid_t getter, writer;
+	uint64_t unique;
+	int p[2], dev, nr;
+	ssize_t len;
+
+	dev = mount_own_fuse_dev(dir);
+	if (dev < 0)
+		SKIP(return, "can't mount a FUSE filesystem");
+	ASSERT_EQ(pipe(p), 0);
+	/* The header and the words of the reply fill the pipe. */
+	nr = fcntl(p[1], F_GETPIPE_SZ) / CHUNK - 1;
+	if (nr < 1)
+		SKIP(return, "pipe too small");
+
+	getter = start_getxattr(dir, dev, nr);
+	ASSERT_GT(getter, 0);
+	unique = dev_wait_request(dev, FUSE_GETXATTR);
+	ASSERT_NE(unique, 0);
+	len = queue_reply(p[1], unique, nr);
+	ASSERT_GT(len, 0);
+
+	writer = fork();
+	ASSERT_GE(writer, 0);
+	if (!writer) {
+		/* Without readers the write fails once we are gone. */
+		close(p[0]);
+		close(dev);
+		_exit(write(p[1], "w", 1) == 1 ? 0 : 1);
+	}
+	ASSERT_EQ(wait_asleep(writer), 0);
+
+	ASSERT_EQ(splice(p[0], NULL, dev, NULL, len, 0), len);
+	ASSERT_EQ(wait_exit(writer), 0);
+	ASSERT_EQ(wait_exit(getter), 0);
+
+	umount2(dir, MNT_DETACH);
+	close(dev);
+	rmdir(dir);
+	close(p[0]);
+	close(p[1]);
+}
+
+/* Splice @len bytes of the pipe at @path to the file at @file in a child. */
+static pid_t start_file_splicer(const char *path, const char *file, size_t len)
+{
+	pid_t pid = fork();
+	int in, out;
+
+	if (pid)
+		return pid;
+	in = open(path, O_RDONLY);
+	out = open(file, O_WRONLY);
+	if (in < 0 || out < 0)
+		_exit(3);
+	_exit(splice(in, NULL, out, NULL, len, 0) == (ssize_t)len ? 0 : 1);
+}
+
+/*
+ * A splice() to a file writes a batch of more buffers than one lock hold
+ * releases. It takes them out of the pipe in rounds and keeps the rest of the
+ * batch claimed in between. Make sure that a reader that waits behind it
+ * while the server stalls the write only gets what follows the batch.
+ */
+TEST_F(fuse, splice_to_file_rounds)
+{
+	const int nr = 64;
+	char page[CHUNK], path[64];
+	pid_t splicer, reader;
+	int p[2], i, avail = -1;
+
+	if (!self->mounted)
+		SKIP(return, "no FUSE mount");
+	if (variant->kind != HOLDER_SPLICE_TO_FILE)
+		SKIP(return, "only when the server sits on writes");
+
+	ASSERT_EQ(pipe(p), 0);
+	if (fcntl(p[1], F_SETPIPE_SZ, 256 * CHUNK) != 256 * CHUNK)
+		SKIP(return, "no pipe of 256 pages");
+	/* A buffer for each page, then a page that isn't part of the batch. */
+	memset(page, 'b', sizeof(page));
+	for (i = 0; i < nr; i++)
+		ASSERT_EQ(write(p[1], page, sizeof(page)), sizeof(page));
+	memset(page, 't', sizeof(page));
+	ASSERT_EQ(write(p[1], page, sizeof(page)), sizeof(page));
+	snprintf(path, sizeof(path), "/proc/self/fd/%d", p[0]);
+
+	splicer = start_file_splicer(path, self->fs.file, nr * CHUNK);
+	ASSERT_GT(splicer, 0);
+	ASSERT_EQ(wait_asleep(splicer), 0);
+	reader = start_page_reader(path, p[1], -1);
+	ASSERT_GT(reader, 0);
+	ASSERT_EQ(wait_asleep(reader), 0);
+
+	fuse_stall_release(&self->fs, 1);
+	ASSERT_EQ(wait_exit(splicer), 0);
+	ASSERT_EQ(wait_exit(reader), 0);
+	ASSERT_EQ(ioctl(p[0], FIONREAD, &avail), 0);
+	ASSERT_EQ(avail, 0);
+
+	close(p[0]);
+	close(p[1]);
+}
+
 TEST_HARNESS_MAIN

-- 
2.53.0

