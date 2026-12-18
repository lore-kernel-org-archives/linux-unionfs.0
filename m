Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621901;
	b=UNEOrwof+foGYYRfwxtjCVTIzJ8lriu+S1sz/EN/tGH4Zr+VO3BPtyLun5sqsFmPV8EB
	 9iZf/+wtukBSLC5t8Rwig4qQX53E4TkV55EJ4mmMd7OA54HzYhjhxNq6Qek2vEjzKXNv7
	 FfF2LEgQldkHmG2vM9QUcP51pk90ERNAfIXajNh6cFO8P4zvrftH4CRwZTpO+LUDw9tXc
	 Ra7lOarJRU4mTJfyPgyue3drAfY2uVmnsrzzgR2g73FmHQfAP1Xf6QzqUiFyTbeWcUJFt
	 xpBp3Mes+42N4cxtvuckPjUZnrOxDsDPY/da9/tdm76owb9SyHgu0OtRZ0vhethrNhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621901;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=nK3kqHpgKxaUPbM+KQJug92LxZcNarA7uAwx8XV5QTg=;
	b=UGmOIV7B38HyhksNOQIAQk+XWVMBB8sMjSHK+Ox+Mpv/mCw6y4uPZUkb50m8TiaZsvGX
	 qosAEdodH+sssQ3E3VpC/3ECQ6+VwvUAG6H0GuYO0Fyvhila5tOlEIKH/WcA3mHnEDu5O
	 ML1jv+5ivrcBVT7Gilav4nclq4c9QvjfVe1bOK63NMF2Iv/L5BA/jLW2DnVjOXkTK6+/l
	 5CDkU8Tm/YRRQjDEhAbB4zxn1z1xOj0PSY+gD06f9AHKjbo3t4K546DgpApF097wdfHLN
	 i/pHa8GWOncBxtL+miTVy1jgKwKuHoxk1/pHaS6y6/Ct1dXTtCyzxGa6UdF8fHHONWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KAxuP7S7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE985606A32E;
	Fri, 18 Dec 2026 19:25:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KAxuP7S7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB8681F008B4;
	Fri, 18 Dec 2026 19:24:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621901;
	bh=nK3kqHpgKxaUPbM+KQJug92LxZcNarA7uAwx8XV5QTg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=KAxuP7S7yQaGyPXjEy2aOvmqFq+PdoOKTMHj17b6dsj/MNGs+cTDTe/O0qGdE3Ob9
	 dmJROgRLQLvsg0LtKCCEIMc0BB9PaliCNQK8s7AhTvWFDNXFAQGxuufi/hN8vpz5gT
	 LH82IbsdB8w7hH0HTYCTlFuF47IDy4fRslwtlus9ySvajOesgmQlbyOFfnwOTJYlJs
	 ca5kSMMedmWe+L0zPc6P1fQ8B29owqXbvWfpKCYUmEndMCR8rMg9PHE0wmCn/Oflp7
	 rMwaznE/agoASd9HujXWyWn0VO6GufIdkz2/qeFntktPkRZytF6oao/32PQvgmC5fq
	 3sKBbY6adyG7A==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:17:11 +0100
Subject: [PATCH RFC 73/83] selftests/splice: test splice() from a socket
 into a pipe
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-73-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=52159; i=brauner@kernel.org;
 h=from:subject:message-id; bh=BwIs9Hcnn3PkgGt1x4oYUzhj5F0p565uwwrWK4FjNoc=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYcUxv8rt+3o/QCFVCKrB5prqRpWhRuPsciQ1
 ETptoUQOqeJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWHFAAKCRCOsFbVPuyx
 LYZhEACwI9Z2jEoaHonaYF4MJzrP/5qUbCkZ7PplsaDSBHbw0KynQ2djtQ+AhrvAkkI96UpBg09
 KKUzq1vmq3PD3trwooqyJT0IYsyCmSMXRZnNsnXEy7AH5Ekfv5toURJfT3hn2DfRX3fvedglepQ
 zZQ2u4h0+VdJf9b+Mj812YS/eeOO+UPSEw/bmsPgziiYrtmBDhbN56/9DXeM5MtLf8huJGiWzvB
 nbyKH3WEzN13aSNEjFwL6JjvDP52F9MmzrKHk5XWsjkEZqscd/j+r3oTk5Iu118itqJhn3SIkGk
 6jXufFnDn6KKi9F13yClWNzhbD6S/nMrkDHKQ7RvrSk7258xYpZgh+QIndkqsjE3Uq+2iNhjRQU
 i1qayX0/sOmgvXGggJplHH6oq0BxWU473ouTpLrDTIASHkv35vkId5MFKj7VqTf0PNNW5GNCepM
 +/qV6fY8Q2i/KNIOk1Bb1X33425ywgy7RcA0JsCi/uB41R0E2SAeAplaNUL0xiCEjAGXzNCAZ7R
 TIK8bO5CvPvHT9Vh2muN7rkav7N8mwndQQRrsyVLwBuPwq6izGxdI5qTJih6Y/M1b5WfSYBP6ov
 35wBtZDKWchEJXM7msly0gAeIND4RyCv70T3c9XHICOfM/2IgnEbegSprHQoWE6oWyi7j51dYsv
 paezfxp10IaXHTg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Every kind of socket decides for itself when a splice() or a sendfile()
into a pipe blocks and what it returns. Test this for unix stream,
seqpacket and datagram sockets, TCP, UDP, MPTCP, TLS, KCM and for SMC
both over its loopback device and falling back to TCP:

- data, partial reads and EOF
- O_NONBLOCK on the socket and SPLICE_F_NONBLOCK
- SO_RCVTIMEO and SO_RCVLOWAT
- waiting for data, waiting for EOF and a signal ending the wait
- SO_PEEK_OFF not getting in the way
- a full pipe and a pipe without readers
- the last reader of the pipe leaving while the splice waits
- a second reader of the socket that is faster
- both ends of the connection being closed before the pipe is read
- new connections sending other data after that
- the second of two pipes being read before the connection is closed and
  the first one after it
- a receiver that only splices getting all of a stream of 4 MiB
- the same with a second task reading the pipe while the first one
  splices
- the same into two pipes in turn, with one reader for both and with a
  reader for each
- a pipe with space for one buffer taking a stream piece by piece
- a send() on the socket waiting for a page fault while the pipe is read
- an urgent byte on a TCP connection
- a unix stream socket waiting for its low-water mark
- a pipe of a megabyte taking as many small pieces from a unix stream
  socket as it has slots

All of it passes with and without splice() waiting for the socket with
the pipe locked, except that with the pipe locked a splice() from SMC
hangs until SO_RCVTIMEO ends it when a second task reads the pipe. For
SMC the tests that close the connection first, the ones with the second
task, the two pipes and the single buffer and the one with the send()
need the SMC fixes from earlier in the series.

The tests take longer than the 5 seconds a test in this directory gets
so raise that. The helpers that watch other tasks go into
pipe/pipe_util.h. The pipe and splice tests that follow share them.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 tools/testing/selftests/pipe/pipe_util.h       |   87 ++
 tools/testing/selftests/splice/.gitignore      |    1 +
 tools/testing/selftests/splice/Makefile        |    4 +
 tools/testing/selftests/splice/config          |   11 +
 tools/testing/selftests/splice/settings        |    2 +-
 tools/testing/selftests/splice/splice_socket.c | 1576 ++++++++++++++++++++++++
 6 files changed, 1680 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/pipe/pipe_util.h b/tools/testing/selftests/pipe/pipe_util.h
new file mode 100644
index 000000000000..a0f437e030f0
--- /dev/null
+++ b/tools/testing/selftests/pipe/pipe_util.h
@@ -0,0 +1,87 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/*
+ * Helpers that the pipe and splice selftests share: watching other tasks
+ * sleep, stop, freeze and exit, counting signals and filling file descriptors.
+ */
+#ifndef PIPE_UTIL_H
+#define PIPE_UTIL_H
+
+#ifndef _GNU_SOURCE
+#define _GNU_SOURCE
+#endif
+#include <fcntl.h>
+#include <signal.h>
+#include <stdbool.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <time.h>
+#include <unistd.h>
+#include <sys/mount.h>
+#include <sys/stat.h>
+#include <sys/types.h>
+#include <sys/wait.h>
+
+/* How long to wait for another task to get somewhere. */
+#define TASK_WAIT_MS	3000
+
+static inline long long now_ms(void)
+{
+	struct timespec ts;
+
+	clock_gettime(CLOCK_MONOTONIC, &ts);
+	return ts.tv_sec * 1000LL + ts.tv_nsec / 1000000;
+}
+
+/* The state of @pid as /proc/@pid/stat has it, '?' if that can't be read. */
+static inline char task_state(pid_t pid)
+{
+	char path[64], buf[512], *p;
+	ssize_t n;
+	int fd;
+
+	snprintf(path, sizeof(path), "/proc/%d/stat", pid);
+	fd = open(path, O_RDONLY);
+	if (fd < 0)
+		return '?';
+	n = read(fd, buf, sizeof(buf) - 1);
+	close(fd);
+	if (n <= 0)
+		return '?';
+	buf[n] = 0;
+	p = strrchr(buf, ')');
+	return p && p[1] == ' ' ? p[2] : '?';
+}
+
+/* Wait until @pid sleeps and stays asleep. */
+static inline int wait_asleep(pid_t pid)
+{
+	long long end = now_ms() + TASK_WAIT_MS;
+
+	while (now_ms() < end) {
+		char st = task_state(pid);
+
+		if (st == 'S' || st == 'D') {
+			usleep(50000);
+			st = task_state(pid);
+			if (st == 'S' || st == 'D')
+				return 0;
+		}
+		if (st == 'Z' || st == '?')
+			return -1;
+		usleep(1000);
+	}
+	return -1;
+}
+
+static inline void set_nonblock(int fd)
+{
+	fcntl(fd, F_SETFL, fcntl(fd, F_GETFL) | O_NONBLOCK);
+}
+
+/* A handler that does nothing so that SIGALRM only interrupts. */
+static inline void sigalrm(int sig)
+{
+}
+
+#endif /* PIPE_UTIL_H */
diff --git a/tools/testing/selftests/splice/.gitignore b/tools/testing/selftests/splice/.gitignore
index be8266f5d04c..fb117cf605d9 100644
--- a/tools/testing/selftests/splice/.gitignore
+++ b/tools/testing/selftests/splice/.gitignore
@@ -1,3 +1,4 @@
 # SPDX-License-Identifier: GPL-2.0-only
 default_file_splice_read
 splice_read
+splice_socket
diff --git a/tools/testing/selftests/splice/Makefile b/tools/testing/selftests/splice/Makefile
index 541cd826d5a5..b835c9287922 100644
--- a/tools/testing/selftests/splice/Makefile
+++ b/tools/testing/selftests/splice/Makefile
@@ -1,5 +1,9 @@
 # SPDX-License-Identifier: GPL-2.0
+CFLAGS += -O2 -Wall -pthread $(KHDR_INCLUDES)
+
 TEST_PROGS := default_file_splice_read.sh short_splice_read.sh
+TEST_GEN_PROGS := splice_socket
 TEST_GEN_PROGS_EXTENDED := default_file_splice_read splice_read
+LOCAL_HDRS += ../pipe/pipe_util.h
 
 include ../lib.mk
diff --git a/tools/testing/selftests/splice/config b/tools/testing/selftests/splice/config
index 058c928368b8..b0d59ed19b35 100644
--- a/tools/testing/selftests/splice/config
+++ b/tools/testing/selftests/splice/config
@@ -1 +1,12 @@
+CONFIG_AF_KCM=m
+CONFIG_BPF_SYSCALL=y
+CONFIG_DIBS=m
+CONFIG_DIBS_LO=y
+CONFIG_INET=y
+CONFIG_INFINIBAND=m
+CONFIG_MPTCP=y
+CONFIG_SMC=m
 CONFIG_TEST_LKM=m
+CONFIG_TLS=m
+CONFIG_UNIX=y
+CONFIG_USERFAULTFD=y
diff --git a/tools/testing/selftests/splice/settings b/tools/testing/selftests/splice/settings
index 89cedfc0d12b..867e118223cd 100644
--- a/tools/testing/selftests/splice/settings
+++ b/tools/testing/selftests/splice/settings
@@ -1 +1 @@
-timeout=5
+timeout=60
diff --git a/tools/testing/selftests/splice/splice_socket.c b/tools/testing/selftests/splice/splice_socket.c
new file mode 100644
index 000000000000..200f0d2a5fe2
--- /dev/null
+++ b/tools/testing/selftests/splice/splice_socket.c
@@ -0,0 +1,1576 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Test what splice() and sendfile() from a socket into a pipe return and when
+ * they block, for every kind of socket that implements it differently.
+ */
+#define _GNU_SOURCE
+#include <errno.h>
+#include <fcntl.h>
+#include <poll.h>
+#include <pthread.h>
+#include <semaphore.h>
+#include <signal.h>
+#include <stdbool.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <time.h>
+#include <unistd.h>
+#include <arpa/inet.h>
+#include <linux/bpf.h>
+#include <linux/genetlink.h>
+#include <linux/kcm.h>
+#include <linux/netlink.h>
+#include <linux/smc.h>
+#include <linux/tcp.h>
+#include <linux/tls.h>
+#include <linux/userfaultfd.h>
+#include <netinet/in.h>
+#include <sys/ioctl.h>
+#include <sys/mman.h>
+#include <sys/sendfile.h>
+#include <sys/socket.h>
+#include <sys/syscall.h>
+#include <sys/time.h>
+#include <sys/types.h>
+#include <sys/un.h>
+#include <sys/wait.h>
+
+#include "../kselftest_harness.h"
+#include "../pipe/pipe_util.h"
+
+#ifndef IPPROTO_MPTCP
+#define IPPROTO_MPTCP 262
+#endif
+#ifndef AF_SMC
+#define AF_SMC 43
+#endif
+#ifndef AF_KCM
+#define AF_KCM 41
+#endif
+#ifndef SOL_TLS
+#define SOL_TLS 282
+#endif
+#ifndef TCP_ULP
+#define TCP_ULP 31
+#endif
+
+#define RCVTIMEO_MS	200
+#define QUICK_MS	100
+#define SPLICE_LEN	(1 << 16)
+/* More than a socket and a pipe hold together. */
+#define STREAM_LEN	(4 << 20)
+
+enum sock_kind {
+	SOCK_KIND_UNIX_STREAM,
+	SOCK_KIND_UNIX_SEQPACKET,
+	SOCK_KIND_UNIX_DGRAM,
+	SOCK_KIND_TCP,
+	SOCK_KIND_UDP,
+	SOCK_KIND_MPTCP,
+	SOCK_KIND_SMC,
+	SOCK_KIND_TLS,
+	SOCK_KIND_KCM,
+};
+
+static void set_rcvtimeo(int fd, int ms)
+{
+	struct timeval tv = { .tv_sec = ms / 1000, .tv_usec = (ms % 1000) * 1000 };
+
+	setsockopt(fd, SOL_SOCKET, SO_RCVTIMEO, &tv, sizeof(tv));
+}
+
+static void set_sndtimeo(int fd, int ms)
+{
+	struct timeval tv = { .tv_sec = ms / 1000, .tv_usec = (ms % 1000) * 1000 };
+
+	setsockopt(fd, SOL_SOCKET, SO_SNDTIMEO, &tv, sizeof(tv));
+}
+
+/* Create a connected pair over loopback. sv[0] receives and sv[1] sends. */
+static int inet_pair(int family, int type, int proto, int sv[2])
+{
+	struct sockaddr_in addr = {
+		.sin_family = AF_INET,
+		.sin_addr.s_addr = htonl(INADDR_LOOPBACK),
+	};
+	socklen_t len = sizeof(addr);
+	int ls;
+
+	ls = socket(family, type, proto);
+	if (ls < 0)
+		return -errno;
+	if (bind(ls, (struct sockaddr *)&addr, sizeof(addr)) ||
+	    getsockname(ls, (struct sockaddr *)&addr, &len))
+		goto err;
+	if (type == SOCK_DGRAM) {
+		sv[0] = ls;
+		sv[1] = socket(family, type, proto);
+		if (sv[1] < 0 || connect(sv[1], (struct sockaddr *)&addr, sizeof(addr)))
+			goto err;
+		return 0;
+	}
+	if (listen(ls, 1))
+		goto err;
+	sv[1] = socket(family, type, proto);
+	if (sv[1] < 0 || connect(sv[1], (struct sockaddr *)&addr, sizeof(addr)))
+		goto err;
+	sv[0] = accept(ls, NULL, NULL);
+	if (sv[0] < 0)
+		goto err;
+	close(ls);
+	return 0;
+err:
+	len = errno;
+	close(ls);
+	return -len;
+}
+
+static int tls_pair(int sv[2])
+{
+	struct tls12_crypto_info_aes_gcm_128 ci = {
+		.info.version = TLS_1_2_VERSION,
+		.info.cipher_type = TLS_CIPHER_AES_GCM_128,
+	};
+	int ret;
+
+	ret = inet_pair(AF_INET, SOCK_STREAM, 0, sv);
+	if (ret)
+		return ret;
+	if (setsockopt(sv[0], IPPROTO_TCP, TCP_ULP, "tls", sizeof("tls")) ||
+	    setsockopt(sv[1], IPPROTO_TCP, TCP_ULP, "tls", sizeof("tls")))
+		return -errno;
+	if (setsockopt(sv[0], SOL_TLS, TLS_RX, &ci, sizeof(ci)) ||
+	    setsockopt(sv[1], SOL_TLS, TLS_TX, &ci, sizeof(ci)))
+		return -errno;
+	return 0;
+}
+
+/* KCM on top of TCP. Every TCP segment is one message. */
+static int kcm_pair(int sv[2], int *tcp_rx)
+{
+	struct bpf_insn prog[] = {
+		/* r0 = skb->len */
+		{ .code = BPF_LDX | BPF_MEM | BPF_W, .dst_reg = BPF_REG_0,
+		  .src_reg = BPF_REG_1, .off = offsetof(struct __sk_buff, len) },
+		{ .code = BPF_JMP | BPF_EXIT },
+	};
+	union bpf_attr attr = {
+		.prog_type = BPF_PROG_TYPE_SOCKET_FILTER,
+		.insns = (unsigned long)prog,
+		.insn_cnt = ARRAY_SIZE(prog),
+		.license = (unsigned long)"GPL",
+	};
+	struct kcm_attach attach;
+	int tcp[2], kcm, bpf, ret;
+
+	kcm = socket(AF_KCM, SOCK_SEQPACKET, KCMPROTO_CONNECTED);
+	if (kcm < 0)
+		return -errno;
+	bpf = syscall(SYS_bpf, BPF_PROG_LOAD, &attr, sizeof(attr));
+	if (bpf < 0)
+		return -errno;
+	ret = inet_pair(AF_INET, SOCK_STREAM, 0, tcp);
+	if (ret)
+		return ret;
+	attach.fd = tcp[0];
+	attach.bpf_fd = bpf;
+	if (ioctl(kcm, SIOCKCMATTACH, &attach))
+		return -errno;
+	close(bpf);
+	*tcp_rx = tcp[0];
+	sv[0] = kcm;
+	sv[1] = tcp[1];
+	return 0;
+}
+
+struct genl_req {
+	struct nlmsghdr nh;
+	struct genlmsghdr gh;
+	char attrs[128];
+};
+
+static void genl_attr(struct genl_req *req, int type, const void *data, int len)
+{
+	struct nlattr *na = (void *)req + NLMSG_ALIGN(req->nh.nlmsg_len);
+
+	na->nla_type = type;
+	na->nla_len = NLA_HDRLEN + len;
+	memcpy((char *)na + NLA_HDRLEN, data, len);
+	req->nh.nlmsg_len = NLMSG_ALIGN(req->nh.nlmsg_len) + NLA_ALIGN(na->nla_len);
+}
+
+static int genl_talk(int fd, struct genl_req *req, char *reply, int size)
+{
+	struct sockaddr_nl sa = { .nl_family = AF_NETLINK };
+	struct nlmsghdr *nh = (void *)reply;
+	int n;
+
+	if (sendto(fd, req, req->nh.nlmsg_len, 0, (void *)&sa, sizeof(sa)) < 0)
+		return -errno;
+	n = recv(fd, reply, size, 0);
+	if (n < 0)
+		return -errno;
+	if (nh->nlmsg_type == NLMSG_ERROR)
+		return ((struct nlmsgerr *)NLMSG_DATA(nh))->error;
+	return n;
+}
+
+/*
+ * Add or remove an SMC user EID. SMC only uses its loopback device if there
+ * is one. Without it every connection falls back to TCP.
+ */
+static int smc_ueid(bool add)
+{
+	char eid[SMC_MAX_EID_LEN + 1], reply[4096];
+	struct genl_req req = {};
+	int fd, n, len, family = -1;
+	struct nlattr *na;
+
+	memset(eid, ' ', SMC_MAX_EID_LEN);
+	memcpy(eid, "KSELFTEST", strlen("KSELFTEST"));
+	eid[SMC_MAX_EID_LEN] = 0;
+
+	fd = socket(AF_NETLINK, SOCK_RAW, NETLINK_GENERIC);
+	if (fd < 0)
+		return -errno;
+
+	req.nh.nlmsg_len = NLMSG_LENGTH(GENL_HDRLEN);
+	req.nh.nlmsg_type = GENL_ID_CTRL;
+	req.nh.nlmsg_flags = NLM_F_REQUEST;
+	req.gh.cmd = CTRL_CMD_GETFAMILY;
+	req.gh.version = 1;
+	genl_attr(&req, CTRL_ATTR_FAMILY_NAME, SMC_GENL_FAMILY_NAME,
+		  sizeof(SMC_GENL_FAMILY_NAME));
+	n = genl_talk(fd, &req, reply, sizeof(reply));
+	if (n < 0) {
+		close(fd);
+		return n;
+	}
+	na = (void *)reply + NLMSG_LENGTH(GENL_HDRLEN);
+	len = n - NLMSG_LENGTH(GENL_HDRLEN);
+	while (len >= NLA_HDRLEN && na->nla_len >= NLA_HDRLEN && na->nla_len <= len) {
+		if (na->nla_type == CTRL_ATTR_FAMILY_ID)
+			family = *(__u16 *)((char *)na + NLA_HDRLEN);
+		len -= NLA_ALIGN(na->nla_len);
+		na = (void *)na + NLA_ALIGN(na->nla_len);
+	}
+	if (family < 0) {
+		close(fd);
+		return -ENOENT;
+	}
+
+	memset(&req, 0, sizeof(req));
+	req.nh.nlmsg_len = NLMSG_LENGTH(GENL_HDRLEN);
+	req.nh.nlmsg_type = family;
+	req.nh.nlmsg_flags = NLM_F_REQUEST | NLM_F_ACK;
+	req.gh.cmd = add ? SMC_NETLINK_ADD_UEID : SMC_NETLINK_REMOVE_UEID;
+	req.gh.version = SMC_GENL_FAMILY_VERSION;
+	genl_attr(&req, SMC_NLA_EID_TABLE_ENTRY, eid, sizeof(eid));
+	n = genl_talk(fd, &req, reply, sizeof(reply));
+	close(fd);
+	return n < 0 ? n : 0;
+}
+
+static long long tcp_bytes_received(int fd)
+{
+	struct tcp_info info = {};
+	socklen_t len = sizeof(info);
+
+	if (getsockopt(fd, IPPROTO_TCP, TCP_INFO, &info, &len))
+		return -1;
+	return info.tcpi_bytes_received;
+}
+
+/*
+ * Did the SMC connection fall back to TCP? Then data shows up in the
+ * counters of the TCP connection that every SMC connection has.
+ */
+static bool smc_fell_back(int rx, int tx)
+{
+	long long before = tcp_bytes_received(rx);
+	char c = 0;
+
+	if (send(tx, &c, 1, 0) != 1 || recv(rx, &c, 1, 0) != 1)
+		return true;
+	return tcp_bytes_received(rx) != before;
+}
+
+FIXTURE(sock)
+{
+	int rx, tx, aux;
+	int pipe[2];
+	/* O_NONBLOCK on the socket keeps a splice from waiting for data. */
+	bool o_nonblock;
+	/* SPLICE_F_NONBLOCK alone keeps a splice from waiting for data. */
+	bool splice_nonblock;
+	bool ueid_added;
+};
+
+FIXTURE_VARIANT(sock)
+{
+	enum sock_kind kind;
+	/* A read from the stream ends at EOF when the sender shuts down. */
+	bool stream;
+	/* SPLICE_F_NONBLOCK alone keeps the socket from waiting for data. */
+	bool splice_nonblock;
+	/* SMC must not fall back to TCP. */
+	bool smc_native;
+};
+
+FIXTURE_VARIANT_ADD(sock, unix_stream)
+{
+	.kind = SOCK_KIND_UNIX_STREAM,
+	.stream = true,
+	.splice_nonblock = true,
+};
+
+FIXTURE_VARIANT_ADD(sock, unix_seqpacket)
+{
+	.kind = SOCK_KIND_UNIX_SEQPACKET,
+};
+
+FIXTURE_VARIANT_ADD(sock, unix_dgram)
+{
+	.kind = SOCK_KIND_UNIX_DGRAM,
+};
+
+FIXTURE_VARIANT_ADD(sock, tcp)
+{
+	.kind = SOCK_KIND_TCP,
+	.stream = true,
+};
+
+FIXTURE_VARIANT_ADD(sock, udp)
+{
+	.kind = SOCK_KIND_UDP,
+};
+
+FIXTURE_VARIANT_ADD(sock, mptcp)
+{
+	.kind = SOCK_KIND_MPTCP,
+	.stream = true,
+};
+
+/* Whatever SMC does on this system. Without setup that is the TCP fallback. */
+FIXTURE_VARIANT_ADD(sock, smc)
+{
+	.kind = SOCK_KIND_SMC,
+	.stream = true,
+};
+
+/* SMC over its loopback device. */
+FIXTURE_VARIANT_ADD(sock, smc_native)
+{
+	.kind = SOCK_KIND_SMC,
+	.stream = true,
+	.smc_native = true,
+};
+
+FIXTURE_VARIANT_ADD(sock, tls)
+{
+	.kind = SOCK_KIND_TLS,
+	.stream = true,
+	.splice_nonblock = true,
+};
+
+FIXTURE_VARIANT_ADD(sock, kcm)
+{
+	.kind = SOCK_KIND_KCM,
+	.splice_nonblock = true,
+};
+
+/* Create a connected pair of @kind. sv[0] receives and sv[1] sends. */
+static int sock_pair(enum sock_kind kind, int sv[2], int *aux)
+{
+	switch (kind) {
+	case SOCK_KIND_UNIX_STREAM:
+		return socketpair(AF_UNIX, SOCK_STREAM, 0, sv) ? -errno : 0;
+	case SOCK_KIND_UNIX_SEQPACKET:
+		return socketpair(AF_UNIX, SOCK_SEQPACKET, 0, sv) ? -errno : 0;
+	case SOCK_KIND_UNIX_DGRAM:
+		return socketpair(AF_UNIX, SOCK_DGRAM, 0, sv) ? -errno : 0;
+	case SOCK_KIND_TCP:
+		return inet_pair(AF_INET, SOCK_STREAM, 0, sv);
+	case SOCK_KIND_UDP:
+		return inet_pair(AF_INET, SOCK_DGRAM, 0, sv);
+	case SOCK_KIND_MPTCP:
+		return inet_pair(AF_INET, SOCK_STREAM, IPPROTO_MPTCP, sv);
+	case SOCK_KIND_SMC:
+		return inet_pair(AF_SMC, SOCK_STREAM, 0, sv);
+	case SOCK_KIND_TLS:
+		return tls_pair(sv);
+	case SOCK_KIND_KCM:
+		return kcm_pair(sv, aux);
+	}
+	return -EINVAL;
+}
+
+FIXTURE_SETUP(sock)
+{
+	int sv[2], ret;
+
+	self->aux = -1;
+	self->o_nonblock = true;
+	self->splice_nonblock = variant->splice_nonblock;
+	if (variant->smc_native)
+		self->ueid_added = !smc_ueid(true);
+
+	ret = sock_pair(variant->kind, sv, &self->aux);
+	if (ret == -EAFNOSUPPORT || ret == -EPROTONOSUPPORT || ret == -ENOPROTOOPT ||
+	    ret == -ENOENT || ret == -EPERM || ret == -EINVAL || ret == -ESOCKTNOSUPPORT)
+		SKIP(return, "socket type not available: %s", strerror(-ret));
+	ASSERT_EQ(ret, 0);
+	self->rx = sv[0];
+	self->tx = sv[1];
+	ASSERT_EQ(pipe(self->pipe), 0);
+	signal(SIGPIPE, SIG_IGN);
+
+	if (variant->kind == SOCK_KIND_SMC) {
+		bool fallback = smc_fell_back(self->rx, self->tx);
+
+		if (variant->smc_native && fallback)
+			SKIP(return, "SMC falls back to TCP");
+		/* SMC itself only looks at SPLICE_F_NONBLOCK. */
+		if (!fallback) {
+			self->o_nonblock = false;
+			self->splice_nonblock = true;
+		}
+	}
+}
+
+FIXTURE_TEARDOWN(sock)
+{
+	close(self->rx);
+	close(self->tx);
+	close(self->pipe[0]);
+	close(self->pipe[1]);
+	if (self->aux >= 0)
+		close(self->aux);
+	if (self->ueid_added)
+		smc_ueid(false);
+}
+
+static void fill(char *buf, size_t len, unsigned char seed)
+{
+	size_t i;
+
+	for (i = 0; i < len; i++)
+		buf[i] = seed + i;
+}
+
+/* Data that is there is spliced and the pipe returns it unchanged. */
+TEST_F(sock, basic)
+{
+	char out[1000], in[1000];
+
+	fill(out, sizeof(out), 1);
+	ASSERT_EQ(send(self->tx, out, sizeof(out), 0), sizeof(out));
+	ASSERT_EQ(splice(self->rx, NULL, self->pipe[1], NULL, SPLICE_LEN, 0), sizeof(out));
+	ASSERT_EQ(read(self->pipe[0], in, sizeof(in)), sizeof(in));
+	ASSERT_EQ(memcmp(out, in, sizeof(in)), 0);
+}
+
+/* sendfile() into a pipe takes the same path. */
+TEST_F(sock, sendfile)
+{
+	char out[1000], in[1000];
+
+	fill(out, sizeof(out), 2);
+	ASSERT_EQ(send(self->tx, out, sizeof(out), 0), sizeof(out));
+	ASSERT_EQ(sendfile(self->pipe[1], self->rx, NULL, SPLICE_LEN), sizeof(out));
+	ASSERT_EQ(read(self->pipe[0], in, sizeof(in)), sizeof(in));
+	ASSERT_EQ(memcmp(out, in, sizeof(in)), 0);
+
+	set_nonblock(self->rx);
+	/* The way out for a socket that doesn't care about O_NONBLOCK. */
+	if (!self->o_nonblock)
+		set_rcvtimeo(self->rx, RCVTIMEO_MS);
+	ASSERT_EQ(sendfile(self->pipe[1], self->rx, NULL, SPLICE_LEN), -1);
+	ASSERT_EQ(errno, EAGAIN);
+}
+
+/* A stream hands out what was requested and keeps the rest. */
+TEST_F(sock, partial)
+{
+	char out[3000], in[3000];
+
+	fill(out, sizeof(out), 3);
+	ASSERT_EQ(send(self->tx, out, sizeof(out), 0), sizeof(out));
+	ASSERT_EQ(splice(self->rx, NULL, self->pipe[1], NULL, 1000, 0), 1000);
+	if (variant->stream) {
+		ASSERT_EQ(splice(self->rx, NULL, self->pipe[1], NULL, SPLICE_LEN, 0), 2000);
+		ASSERT_EQ(read(self->pipe[0], in, sizeof(in)), sizeof(in));
+		ASSERT_EQ(memcmp(out, in, sizeof(in)), 0);
+	} else {
+		ASSERT_EQ(read(self->pipe[0], in, sizeof(in)), 1000);
+		ASSERT_EQ(memcmp(out, in, 1000), 0);
+	}
+}
+
+/*
+ * With O_NONBLOCK on the socket no data means -EAGAIN immediately for nearly
+ * every kind of socket.
+ */
+TEST_F(sock, nonblock)
+{
+	long long t0 = now_ms();
+
+	set_nonblock(self->rx);
+	if (!self->o_nonblock)
+		set_rcvtimeo(self->rx, RCVTIMEO_MS);
+	ASSERT_EQ(splice(self->rx, NULL, self->pipe[1], NULL, SPLICE_LEN, 0), -1);
+	ASSERT_EQ(errno, EAGAIN);
+	/* The braces are needed as an ASSERT is more than one statement. */
+	if (self->o_nonblock) {
+		ASSERT_LT(now_ms() - t0, QUICK_MS);
+	} else {
+		ASSERT_GE(now_ms() - t0, RCVTIMEO_MS - 10);
+	}
+}
+
+/* SO_RCVTIMEO limits the wait for data and ends it with -EAGAIN. */
+TEST_F(sock, rcvtimeo)
+{
+	long long t0 = now_ms();
+
+	set_rcvtimeo(self->rx, RCVTIMEO_MS);
+	ASSERT_EQ(splice(self->rx, NULL, self->pipe[1], NULL, SPLICE_LEN, 0), -1);
+	ASSERT_EQ(errno, EAGAIN);
+	/* SO_RCVTIMEO is counted in ticks and can end up to one tick early. */
+	ASSERT_GE(now_ms() - t0, RCVTIMEO_MS - 10);
+}
+
+/* Whether SPLICE_F_NONBLOCK applies to the socket depends on the protocol. */
+TEST_F(sock, splice_f_nonblock)
+{
+	long long t0 = now_ms();
+
+	set_rcvtimeo(self->rx, RCVTIMEO_MS);
+	ASSERT_EQ(splice(self->rx, NULL, self->pipe[1], NULL, SPLICE_LEN,
+			 SPLICE_F_NONBLOCK), -1);
+	ASSERT_EQ(errno, EAGAIN);
+	/* The braces are needed as an ASSERT is more than one statement. */
+	if (self->splice_nonblock) {
+		ASSERT_LT(now_ms() - t0, QUICK_MS);
+	} else {
+		ASSERT_GE(now_ms() - t0, RCVTIMEO_MS - 10);
+	}
+}
+
+/* The sender is done so this is EOF. */
+TEST_F(sock, eof)
+{
+	if (!variant->stream)
+		SKIP(return, "not a stream");
+
+	ASSERT_EQ(shutdown(self->tx, SHUT_WR), 0);
+	ASSERT_EQ(splice(self->rx, NULL, self->pipe[1], NULL, SPLICE_LEN, 0), 0);
+}
+
+static void *send_later(void *arg)
+{
+	int fd = (long)arg;
+	char out[500];
+
+	fill(out, sizeof(out), 4);
+	usleep(QUICK_MS * 1000);
+	if (send(fd, out, sizeof(out), 0) != sizeof(out))
+		perror("send");
+	return NULL;
+}
+
+/* A blocking splice() sleeps until there is data and returns it. */
+TEST_F(sock, wait_for_data)
+{
+	char out[500], in[500];
+	long long t0 = now_ms();
+	pthread_t thread;
+
+	fill(out, sizeof(out), 4);
+	ASSERT_EQ(pthread_create(&thread, NULL, send_later, (void *)(long)self->tx), 0);
+	ASSERT_EQ(splice(self->rx, NULL, self->pipe[1], NULL, SPLICE_LEN, 0), sizeof(out));
+	ASSERT_GE(now_ms() - t0, QUICK_MS - 10);
+	pthread_join(thread, NULL);
+	ASSERT_EQ(read(self->pipe[0], in, sizeof(in)), sizeof(in));
+	ASSERT_EQ(memcmp(out, in, sizeof(in)), 0);
+}
+
+/*
+ * The last reader of the pipe leaves while a splice() waits for data. What
+ * is sent then still goes into the pipe and the splice() returns it. Nothing
+ * that a socket has handed out is lost. The next splice() is told that the
+ * pipe has no readers and leaves its data in the socket.
+ */
+TEST_F(sock, reader_leaves)
+{
+	char out[500], in[500], path[64], c;
+	pthread_t thread;
+	int status, fd;
+	pid_t pid;
+
+	snprintf(path, sizeof(path), "/proc/self/fd/%d", self->pipe[1]);
+	if (access(path, F_OK))
+		SKIP(return, "no /proc");
+
+	fill(out, sizeof(out), 4);
+	pid = fork();
+	ASSERT_GE(pid, 0);
+	if (!pid) {
+		close(self->pipe[0]);
+		_exit(splice(self->rx, NULL, self->pipe[1], NULL, SPLICE_LEN, 0) != sizeof(out));
+	}
+	ASSERT_EQ(wait_asleep(pid), 0);
+
+	/* The close may have to wait for the splice(). The sender doesn't. */
+	ASSERT_EQ(pthread_create(&thread, NULL, send_later, (void *)(long)self->tx), 0);
+	close(self->pipe[0]);
+	self->pipe[0] = -1;
+	pthread_join(thread, NULL);
+	ASSERT_EQ(waitpid(pid, &status, 0), pid);
+	ASSERT_TRUE(WIFEXITED(status));
+	ASSERT_EQ(WEXITSTATUS(status), 0);
+
+	ASSERT_EQ(send(self->tx, "x", 1, 0), 1);
+	ASSERT_EQ(splice(self->rx, NULL, self->pipe[1], NULL, SPLICE_LEN, 0), -1);
+	ASSERT_EQ(errno, EPIPE);
+
+	fd = open(path, O_RDONLY | O_NONBLOCK);
+	ASSERT_GE(fd, 0);
+	ASSERT_EQ(read(fd, in, sizeof(in)), sizeof(in));
+	ASSERT_EQ(memcmp(out, in, sizeof(in)), 0);
+	close(fd);
+
+	/* SMC only releases the rest once the pipe has been read. */
+	ASSERT_EQ(recv(self->rx, &c, 1, 0), 1);
+	ASSERT_EQ(c, 'x');
+}
+
+struct second_reader {
+	int fd;
+	bool stop;
+};
+
+static void *read_all(void *arg)
+{
+	struct second_reader *sr = arg;
+	char buf[64];
+
+	while (!__atomic_load_n(&sr->stop, __ATOMIC_RELAXED))
+		recv(sr->fd, buf, sizeof(buf), 0);
+	return NULL;
+}
+
+static void *send_often(void *arg)
+{
+	long long end = now_ms() + 8 * RCVTIMEO_MS;
+	int fd = (long)arg;
+
+	while (now_ms() < end) {
+		send(fd, "s", 1, 0);
+		usleep(10 * 1000);
+	}
+	return NULL;
+}
+
+/*
+ * SO_RCVTIMEO limits one call even when a second reader of the socket is faster
+ * whenever there is data. The splice() gets data or -EAGAIN. It doesn't start
+ * to wait all over every time it comes up empty.
+ */
+TEST_F(sock, rcvtimeo_second_reader)
+{
+	struct second_reader sr = { .fd = self->rx };
+	pthread_t reader, sender;
+	long long t0;
+	ssize_t n;
+
+	set_rcvtimeo(self->rx, RCVTIMEO_MS);
+	ASSERT_EQ(pthread_create(&reader, NULL, read_all, &sr), 0);
+	ASSERT_EQ(pthread_create(&sender, NULL, send_often, (void *)(long)self->tx), 0);
+	t0 = now_ms();
+	n = splice(self->rx, NULL, self->pipe[1], NULL, SPLICE_LEN, 0);
+	/* The braces are needed as an ASSERT is more than one statement. */
+	if (n < 0) {
+		ASSERT_EQ(errno, EAGAIN);
+	}
+	ASSERT_LT(now_ms() - t0, 4 * RCVTIMEO_MS);
+	pthread_join(sender, NULL);
+	__atomic_store_n(&sr.stop, true, __ATOMIC_RELAXED);
+	pthread_join(reader, NULL);
+}
+
+/*
+ * Data below SO_RCVLOWAT still gets spliced, at the latest when SO_RCVTIMEO
+ * ends the wait.
+ */
+TEST_F(sock, wait_rcvlowat)
+{
+	int lowat = 2000;
+	char in[500];
+	pthread_t thread;
+
+	if (setsockopt(self->rx, SOL_SOCKET, SO_RCVLOWAT, &lowat, sizeof(lowat)))
+		SKIP(return, "no SO_RCVLOWAT");
+	set_rcvtimeo(self->rx, 3 * QUICK_MS);
+	ASSERT_EQ(pthread_create(&thread, NULL, send_later, (void *)(long)self->tx), 0);
+	ASSERT_EQ(splice(self->rx, NULL, self->pipe[1], NULL, SPLICE_LEN, 0), sizeof(in));
+	pthread_join(thread, NULL);
+	ASSERT_EQ(read(self->pipe[0], in, sizeof(in)), sizeof(in));
+}
+
+static void *shutdown_later(void *arg)
+{
+	usleep(QUICK_MS * 1000);
+	shutdown((long)arg, SHUT_WR);
+	return NULL;
+}
+
+/* A blocking splice() notices when the sender shuts down. */
+TEST_F(sock, wait_for_eof)
+{
+	long long t0 = now_ms();
+	pthread_t thread;
+
+	if (!variant->stream)
+		SKIP(return, "not a stream");
+
+	ASSERT_EQ(pthread_create(&thread, NULL, shutdown_later, (void *)(long)self->tx), 0);
+	ASSERT_EQ(splice(self->rx, NULL, self->pipe[1], NULL, SPLICE_LEN, 0), 0);
+	ASSERT_GE(now_ms() - t0, QUICK_MS - 10);
+	pthread_join(thread, NULL);
+}
+
+/* A signal ends the wait for data with -EINTR. */
+TEST_F(sock, signal)
+{
+	struct itimerval it = { .it_value.tv_usec = QUICK_MS * 1000 };
+	struct sigaction sa = { .sa_handler = sigalrm };
+
+	ASSERT_EQ(sigaction(SIGALRM, &sa, NULL), 0);
+	ASSERT_EQ(setitimer(ITIMER_REAL, &it, NULL), 0);
+	ASSERT_EQ(splice(self->rx, NULL, self->pipe[1], NULL, SPLICE_LEN, 0), -1);
+	ASSERT_EQ(errno, EINTR);
+
+	/* The same if SO_RCVTIMEO is set but not over yet. */
+	set_rcvtimeo(self->rx, 10000);
+	ASSERT_EQ(setitimer(ITIMER_REAL, &it, NULL), 0);
+	ASSERT_EQ(splice(self->rx, NULL, self->pipe[1], NULL, SPLICE_LEN, 0), -1);
+	ASSERT_EQ(errno, EINTR);
+}
+
+/*
+ * With SPLICE_F_NONBLOCK a splice() into a full pipe must fail with -EAGAIN
+ * and the data stays in the socket.
+ */
+TEST_F(sock, pipe_full)
+{
+	char out[1000], in[1000], junk[4096];
+	int i, size;
+
+	size = fcntl(self->pipe[1], F_GETPIPE_SZ);
+	ASSERT_GT(size, 0);
+	memset(junk, 0, sizeof(junk));
+	for (i = 0; i < size / (int)sizeof(junk); i++)
+		ASSERT_EQ(write(self->pipe[1], junk, sizeof(junk)), sizeof(junk));
+
+	fill(out, sizeof(out), 5);
+	ASSERT_EQ(send(self->tx, out, sizeof(out), 0), sizeof(out));
+	ASSERT_EQ(splice(self->rx, NULL, self->pipe[1], NULL, SPLICE_LEN,
+			 SPLICE_F_NONBLOCK), -1);
+	ASSERT_EQ(errno, EAGAIN);
+
+	for (i = 0; i < size / (int)sizeof(junk); i++)
+		ASSERT_EQ(read(self->pipe[0], junk, sizeof(junk)), sizeof(junk));
+	ASSERT_EQ(splice(self->rx, NULL, self->pipe[1], NULL, SPLICE_LEN, 0), sizeof(out));
+	ASSERT_EQ(read(self->pipe[0], in, sizeof(in)), sizeof(in));
+	ASSERT_EQ(memcmp(out, in, sizeof(in)), 0);
+}
+
+/* A pipe without readers means -EPIPE and the data stays in the socket. */
+TEST_F(sock, pipe_no_readers)
+{
+	char out[1000], in[1000];
+
+	fill(out, sizeof(out), 6);
+	ASSERT_EQ(send(self->tx, out, sizeof(out), 0), sizeof(out));
+	close(self->pipe[0]);
+	self->pipe[0] = -1;
+	ASSERT_EQ(splice(self->rx, NULL, self->pipe[1], NULL, SPLICE_LEN, 0), -1);
+	ASSERT_EQ(errno, EPIPE);
+	ASSERT_EQ(recv(self->rx, in, sizeof(in), 0), sizeof(in));
+	ASSERT_EQ(memcmp(out, in, sizeof(in)), 0);
+}
+
+/* If there is no data and no readers -EPIPE comes first. */
+TEST_F(sock, pipe_no_readers_no_data)
+{
+	close(self->pipe[0]);
+	self->pipe[0] = -1;
+	ASSERT_EQ(splice(self->rx, NULL, self->pipe[1], NULL, SPLICE_LEN, 0), -1);
+	ASSERT_EQ(errno, EPIPE);
+}
+
+/* A socket has no position. */
+TEST_F(sock, offset)
+{
+	loff_t off = 0;
+
+	ASSERT_EQ(send(self->tx, "x", 1, 0), 1);
+	ASSERT_EQ(splice(self->rx, &off, self->pipe[1], NULL, SPLICE_LEN, 0), -1);
+	ASSERT_EQ(errno, EINVAL);
+}
+
+/* SO_PEEK_OFF is about MSG_PEEK. A splice() gets what is sent. */
+TEST_F(sock, peek_off)
+{
+	char out[500], in[500];
+	pthread_t thread;
+	int off = 1000;
+
+	if (setsockopt(self->rx, SOL_SOCKET, SO_PEEK_OFF, &off, sizeof(off)))
+		SKIP(return, "no SO_PEEK_OFF");
+
+	fill(out, sizeof(out), 4);
+	ASSERT_EQ(pthread_create(&thread, NULL, send_later, (void *)(long)self->tx), 0);
+	ASSERT_EQ(splice(self->rx, NULL, self->pipe[1], NULL, SPLICE_LEN, 0), sizeof(out));
+	pthread_join(thread, NULL);
+	ASSERT_EQ(read(self->pipe[0], in, sizeof(in)), sizeof(in));
+	ASSERT_EQ(memcmp(out, in, sizeof(in)), 0);
+}
+
+/*
+ * Both ends of the connection are closed before the pipe is read. The pipe
+ * still gives out what was spliced into it.
+ */
+TEST_F(sock, close_before_read)
+{
+	char out[1000], in[1000];
+
+	fill(out, sizeof(out), 7);
+	ASSERT_EQ(send(self->tx, out, sizeof(out), 0), sizeof(out));
+	ASSERT_EQ(splice(self->rx, NULL, self->pipe[1], NULL, SPLICE_LEN, 0), sizeof(out));
+	close(self->rx);
+	close(self->tx);
+	self->rx = -1;
+	self->tx = -1;
+	/* A connection is torn down a moment after its last close. */
+	usleep(QUICK_MS * 1000);
+	ASSERT_EQ(read(self->pipe[0], in, sizeof(in)), sizeof(in));
+	ASSERT_EQ(memcmp(out, in, sizeof(in)), 0);
+}
+
+/*
+ * Two pieces go into two pipes and the pipe with the second one is read first.
+ * Then both ends of the connection are closed. The other pipe still gives out
+ * the first piece.
+ */
+TEST_F(sock, close_out_of_order)
+{
+	char out[2][1000], in[1000];
+	int second[2];
+
+	ASSERT_EQ(pipe(second), 0);
+	fill(out[0], sizeof(out[0]), 8);
+	fill(out[1], sizeof(out[1]), 9);
+	ASSERT_EQ(send(self->tx, out[0], sizeof(out[0]), 0), sizeof(out[0]));
+	ASSERT_EQ(splice(self->rx, NULL, self->pipe[1], NULL, sizeof(out[0]), 0),
+		  sizeof(out[0]));
+	ASSERT_EQ(send(self->tx, out[1], sizeof(out[1]), 0), sizeof(out[1]));
+	ASSERT_EQ(splice(self->rx, NULL, second[1], NULL, sizeof(out[1]), 0),
+		  sizeof(out[1]));
+	ASSERT_EQ(read(second[0], in, sizeof(in)), sizeof(in));
+	ASSERT_EQ(memcmp(out[1], in, sizeof(in)), 0);
+	close(self->rx);
+	close(self->tx);
+	self->rx = -1;
+	self->tx = -1;
+	/* A connection is torn down a moment after its last close. */
+	usleep(QUICK_MS * 1000);
+	ASSERT_EQ(read(self->pipe[0], in, sizeof(in)), sizeof(in));
+	ASSERT_EQ(memcmp(out[0], in, sizeof(in)), 0);
+	close(second[0]);
+	close(second[1]);
+}
+
+/* How many connections close_then_reuse opens after the first one is gone. */
+#define NR_REUSE	8
+
+/*
+ * The connection is closed with its data still in the pipe and new connections
+ * of the same kind carry other data. The pipe gives out what was spliced into
+ * it. SMC lends the pipe its receive buffer and must not hand that buffer to
+ * the next connection while the pipe points into it.
+ */
+TEST_F(sock, close_then_reuse)
+{
+	int sv[NR_REUSE][2], aux[NR_REUSE], i;
+	char out[1000], in[1000], other[1000];
+
+	fill(out, sizeof(out), 9);
+	ASSERT_EQ(send(self->tx, out, sizeof(out), 0), sizeof(out));
+	ASSERT_EQ(splice(self->rx, NULL, self->pipe[1], NULL, SPLICE_LEN, 0), sizeof(out));
+	close(self->rx);
+	close(self->tx);
+	self->rx = -1;
+	self->tx = -1;
+	/* A connection is torn down a moment after its last close. */
+	usleep(QUICK_MS * 1000);
+
+	memset(other, 'o', sizeof(other));
+	for (i = 0; i < NR_REUSE; i++) {
+		aux[i] = -1;
+		ASSERT_EQ(sock_pair(variant->kind, sv[i], &aux[i]), 0);
+		ASSERT_EQ(send(sv[i][1], other, sizeof(other), 0), sizeof(other));
+		/*
+		 * Either end may get the old buffer but not every kind
+		 * sends back.
+		 */
+		send(sv[i][0], other, sizeof(other), MSG_DONTWAIT);
+	}
+
+	ASSERT_EQ(read(self->pipe[0], in, sizeof(in)), sizeof(in));
+	ASSERT_EQ(memcmp(out, in, sizeof(in)), 0);
+
+	for (i = 0; i < NR_REUSE; i++) {
+		close(sv[i][0]);
+		close(sv[i][1]);
+		if (aux[i] >= 0)
+			close(aux[i]);
+	}
+}
+
+/* A byte that depends on where in the stream it is. */
+static unsigned char stream_byte(size_t off)
+{
+	return ((unsigned int)off * 2654435761u) >> 24;
+}
+
+static void *send_stream(void *arg)
+{
+	int fd = (long)arg;
+	size_t off = 0, len, i;
+	char out[16384];
+	ssize_t n;
+
+	while (off < STREAM_LEN) {
+		/*
+		 * A send can come up short so the next one starts where
+		 * it ended.
+		 */
+		len = STREAM_LEN - off;
+		if (len > sizeof(out))
+			len = sizeof(out);
+		for (i = 0; i < len; i++)
+			out[i] = stream_byte(off + i);
+		n = send(fd, out, len, 0);
+		if (n <= 0)
+			break;
+		off += n;
+	}
+	return (void *)off;
+}
+
+/*
+ * A receiver that only splices gets all of a stream that is much bigger than
+ * what the socket and the pipe hold, in order. The sender gets its space back
+ * whenever the pipe has been read. A socket that lends the pipe its receive
+ * buffer, like SMC, only knows then that the space is free.
+ */
+TEST_F(sock, stream)
+{
+	size_t off = 0, bad = 0, want, i;
+	char in[SPLICE_LEN];
+	ssize_t n, got, ret;
+	pthread_t thread;
+	void *sent;
+
+	if (!variant->stream)
+		SKIP(return, "not a stream");
+
+	/* The way out if one side stalls. */
+	set_rcvtimeo(self->rx, TASK_WAIT_MS);
+	set_sndtimeo(self->tx, TASK_WAIT_MS);
+	ASSERT_EQ(pthread_create(&thread, NULL, send_stream, (void *)(long)self->tx), 0);
+	while (off < STREAM_LEN && !bad) {
+		want = STREAM_LEN - off;
+		if (want > SPLICE_LEN)
+			want = SPLICE_LEN;
+		n = splice(self->rx, NULL, self->pipe[1], NULL, want, 0);
+		if (n <= 0)
+			break;
+		for (got = 0; got < n; got += ret) {
+			ret = read(self->pipe[0], in + got, n - got);
+			if (ret <= 0)
+				break;
+		}
+		if (got < n)
+			break;
+		for (i = 0; i < (size_t)n; i++)
+			bad += (unsigned char)in[i] != stream_byte(off + i);
+		off += n;
+	}
+	pthread_join(thread, &sent);
+	ASSERT_EQ(bad, 0);
+	ASSERT_EQ(off, STREAM_LEN);
+	ASSERT_EQ((size_t)sent, STREAM_LEN);
+}
+
+struct stream_reader {
+	int fd;
+	size_t off;
+	size_t bad;
+};
+
+static void *read_stream(void *arg)
+{
+	struct stream_reader *sr = arg;
+	char in[SPLICE_LEN];
+	ssize_t n, i;
+
+	while (sr->off < STREAM_LEN) {
+		n = read(sr->fd, in, sizeof(in));
+		if (n <= 0)
+			break;
+		for (i = 0; i < n; i++)
+			sr->bad += (unsigned char)in[i] != stream_byte(sr->off + i);
+		sr->off += n;
+	}
+	return NULL;
+}
+
+/*
+ * One task keeps splicing the stream into the pipe while another one reads the
+ * pipe. The reader still gets all of it in order. A socket that lends the pipe
+ * its receive buffer, like SMC, gets a piece back from the reader while the
+ * next splice works out where it starts.
+ */
+TEST_F(sock, stream_two_tasks)
+{
+	struct stream_reader sr = { .fd = self->pipe[0] };
+	pthread_t sender, reader;
+	size_t off = 0, want;
+	void *sent;
+	ssize_t n;
+
+	if (!variant->stream)
+		SKIP(return, "not a stream");
+
+	/* The way out if one side stalls. */
+	set_rcvtimeo(self->rx, TASK_WAIT_MS);
+	set_sndtimeo(self->tx, TASK_WAIT_MS);
+	ASSERT_EQ(pthread_create(&sender, NULL, send_stream, (void *)(long)self->tx), 0);
+	ASSERT_EQ(pthread_create(&reader, NULL, read_stream, &sr), 0);
+	/* Use small pieces so many of them are released while this runs. */
+	while (off < STREAM_LEN) {
+		want = STREAM_LEN - off;
+		if (want > SPLICE_LEN / 16)
+			want = SPLICE_LEN / 16;
+		n = splice(self->rx, NULL, self->pipe[1], NULL, want, 0);
+		if (n <= 0)
+			break;
+		off += n;
+	}
+	/* The reader sees the end of the pipe if the splice gave up. */
+	close(self->pipe[1]);
+	self->pipe[1] = -1;
+	pthread_join(reader, NULL);
+	pthread_join(sender, &sent);
+	ASSERT_EQ(sr.bad, 0);
+	ASSERT_EQ(off, STREAM_LEN);
+	ASSERT_EQ(sr.off, STREAM_LEN);
+	ASSERT_EQ((size_t)sent, STREAM_LEN);
+}
+
+/*
+ * The pipe has space for one buffer. A socket that has a piece of the stream
+ * in two parts, like SMC where its receive buffer wraps, only gets the first
+ * part in. The next splice goes on with the second part and nothing that
+ * wasn't sent comes out of the socket.
+ */
+TEST_F(sock, pipe_one_slot)
+{
+	char out[SPLICE_LEN / 16], in[SPLICE_LEN];
+	long page_size = sysconf(_SC_PAGESIZE);
+	size_t off, got, bad = 0, i;
+	ssize_t sent, n, have, ret;
+
+	if (!variant->stream)
+		SKIP(return, "not a stream");
+
+	ASSERT_EQ(fcntl(self->pipe[1], F_SETPIPE_SZ, page_size), page_size);
+	/* The way out if one side stalls. */
+	set_rcvtimeo(self->rx, TASK_WAIT_MS);
+	set_sndtimeo(self->tx, TASK_WAIT_MS);
+	/* Send a piece and take all of it out again before the next one. */
+	for (off = 0; off < STREAM_LEN / 4 && !bad; off += sent) {
+		for (i = 0; i < sizeof(out); i++)
+			out[i] = stream_byte(off + i);
+		sent = send(self->tx, out, sizeof(out), 0);
+		ASSERT_GT(sent, 0);
+		for (got = 0; got < (size_t)sent; got += n) {
+			/* Request more than there is. */
+			n = splice(self->rx, NULL, self->pipe[1], NULL, SPLICE_LEN, 0);
+			ASSERT_GT(n, 0);
+			ASSERT_LE((size_t)n, sent - got);
+			for (have = 0; have < n; have += ret) {
+				ret = read(self->pipe[0], in + have, n - have);
+				ASSERT_GT(ret, 0);
+			}
+			for (i = 0; i < (size_t)n; i++)
+				bad += (unsigned char)in[i] != stream_byte(off + got + i);
+		}
+	}
+	ASSERT_EQ(bad, 0);
+}
+
+/* The most pieces that stream_two_pipes keeps track of. */
+#define NR_PIECES	(1 << 20)
+
+struct piece_reader {
+	int fd[2];
+	/* How long each piece is. Piece i went into pipe i & 1. */
+	unsigned int *piece;
+	unsigned int nr;
+	/* One post for each piece and one more at the end. */
+	sem_t sem;
+	size_t off;
+	size_t bad;
+};
+
+/* Reads the pieces out of the two pipes in the order in which they went in. */
+static void *read_pieces(void *arg)
+{
+	struct piece_reader *pr = arg;
+	char in[SPLICE_LEN / 16];
+	unsigned int done = 0, i;
+	ssize_t got, ret;
+
+	for (;;) {
+		sem_wait(&pr->sem);
+		if (done == __atomic_load_n(&pr->nr, __ATOMIC_ACQUIRE))
+			break;
+		for (got = 0; got < pr->piece[done]; got += ret) {
+			ret = read(pr->fd[done & 1], in + got, pr->piece[done] - got);
+			if (ret <= 0)
+				return NULL;
+		}
+		for (i = 0; i < pr->piece[done]; i++)
+			pr->bad += (unsigned char)in[i] != stream_byte(pr->off + i);
+		pr->off += pr->piece[done++];
+	}
+	return NULL;
+}
+
+/*
+ * Splice without waiting in the kernel. Instead, we wait for data in the
+ * socket and for space in the pipe here.
+ */
+static ssize_t splice_poll(int rx, int pipe_wr, size_t len)
+{
+	struct pollfd data = { .fd = rx, .events = POLLIN };
+	struct pollfd room = { .fd = pipe_wr, .events = POLLOUT };
+	ssize_t n;
+
+	for (;;) {
+		n = splice(rx, NULL, pipe_wr, NULL, len, SPLICE_F_NONBLOCK);
+		if (n >= 0 || errno != EAGAIN)
+			return n;
+		if (poll(&data, 1, TASK_WAIT_MS) != 1 ||
+		    poll(&room, 1, TASK_WAIT_MS) != 1)
+			return -1;
+	}
+}
+
+/*
+ * One task splices the stream into two pipes in turn while another one reads
+ * the pieces in the same order. A piece that leaves one pipe while the next
+ * splice goes into the other pipe doesn't change where that splice starts.
+ */
+TEST_F(sock, stream_two_pipes)
+{
+	struct piece_reader pr = {};
+	pthread_t sender, reader;
+	int second[2], wr[2], i;
+	size_t off = 0, want;
+	void *sent;
+	ssize_t n;
+
+	if (!variant->stream)
+		SKIP(return, "not a stream");
+
+	ASSERT_EQ(pipe(second), 0);
+	pr.fd[0] = self->pipe[0];
+	pr.fd[1] = second[0];
+	wr[0] = self->pipe[1];
+	wr[1] = second[1];
+	/* Neither pipe gets full as the socket holds less than this. */
+	for (i = 0; i < 2; i++)
+		ASSERT_EQ(fcntl(wr[i], F_SETPIPE_SZ, 1 << 20), 1 << 20);
+	pr.piece = calloc(NR_PIECES, sizeof(*pr.piece));
+	ASSERT_NE(pr.piece, NULL);
+	ASSERT_EQ(sem_init(&pr.sem, 0, 0), 0);
+
+	/* The way out if one side stalls. */
+	set_nonblock(self->rx);
+	set_sndtimeo(self->tx, TASK_WAIT_MS);
+	ASSERT_EQ(pthread_create(&sender, NULL, send_stream, (void *)(long)self->tx), 0);
+	ASSERT_EQ(pthread_create(&reader, NULL, read_pieces, &pr), 0);
+	while (off < STREAM_LEN && pr.nr < NR_PIECES) {
+		want = STREAM_LEN - off;
+		if (want > SPLICE_LEN / 16)
+			want = SPLICE_LEN / 16;
+		n = splice_poll(self->rx, wr[pr.nr & 1], want);
+		if (n <= 0)
+			break;
+		pr.piece[pr.nr] = n;
+		__atomic_store_n(&pr.nr, pr.nr + 1, __ATOMIC_RELEASE);
+		sem_post(&pr.sem);
+		off += n;
+	}
+	sem_post(&pr.sem);
+	pthread_join(reader, NULL);
+	pthread_join(sender, &sent);
+	close(second[0]);
+	close(second[1]);
+	free(pr.piece);
+	ASSERT_EQ(pr.bad, 0);
+	ASSERT_EQ(off, STREAM_LEN);
+	ASSERT_EQ(pr.off, STREAM_LEN);
+	ASSERT_EQ((size_t)sent, STREAM_LEN);
+}
+
+struct pipe_reader {
+	int fd;
+	char *buf;
+	size_t len;
+};
+
+static void *read_to_end(void *arg)
+{
+	struct pipe_reader *pr = arg;
+	ssize_t n;
+
+	while (pr->len < STREAM_LEN) {
+		n = read(pr->fd, pr->buf + pr->len, STREAM_LEN - pr->len);
+		if (n <= 0)
+			break;
+		pr->len += n;
+	}
+	return NULL;
+}
+
+/*
+ * The same with a reader for each pipe. Each one reads what its pipe has so
+ * the pieces leave the two pipes in any order. Put back together in the order
+ * of the splices they are still the stream. A socket that lends the pipes its
+ * receive buffer, like SMC, doesn't reuse the space of a piece while an older
+ * one is still in the other pipe.
+ */
+TEST_F(sock, stream_two_readers)
+{
+	struct pipe_reader pr[2] = {};
+	size_t off = 0, bad = 0, pos[2] = {}, want, i, j;
+	pthread_t sender, reader[2];
+	unsigned int *piece, nr = 0;
+	int second[2], wr[2];
+	void *sent;
+	ssize_t n;
+
+	if (!variant->stream)
+		SKIP(return, "not a stream");
+
+	ASSERT_EQ(pipe(second), 0);
+	pr[0].fd = self->pipe[0];
+	pr[1].fd = second[0];
+	wr[0] = self->pipe[1];
+	wr[1] = second[1];
+	piece = calloc(NR_PIECES, sizeof(*piece));
+	ASSERT_NE(piece, NULL);
+	for (i = 0; i < 2; i++) {
+		/* Neither pipe gets full as the socket holds less than this. */
+		ASSERT_EQ(fcntl(wr[i], F_SETPIPE_SZ, 1 << 20), 1 << 20);
+		pr[i].buf = malloc(STREAM_LEN);
+		ASSERT_NE(pr[i].buf, NULL);
+		/* We don't want page faults while a reader has its pipe. */
+		memset(pr[i].buf, 0, STREAM_LEN);
+	}
+
+	/* The way out if one side stalls. */
+	set_nonblock(self->rx);
+	set_sndtimeo(self->tx, TASK_WAIT_MS);
+	ASSERT_EQ(pthread_create(&sender, NULL, send_stream, (void *)(long)self->tx), 0);
+	for (i = 0; i < 2; i++)
+		ASSERT_EQ(pthread_create(&reader[i], NULL, read_to_end, &pr[i]), 0);
+	while (off < STREAM_LEN && nr < NR_PIECES) {
+		want = STREAM_LEN - off;
+		if (want > SPLICE_LEN / 16)
+			want = SPLICE_LEN / 16;
+		n = splice_poll(self->rx, wr[nr & 1], want);
+		if (n <= 0)
+			break;
+		piece[nr++] = n;
+		off += n;
+	}
+	/* The readers see the end of their pipe. */
+	close(second[1]);
+	close(self->pipe[1]);
+	self->pipe[1] = -1;
+	for (i = 0; i < 2; i++)
+		pthread_join(reader[i], NULL);
+	pthread_join(sender, &sent);
+
+	for (i = 0, want = 0; i < nr && !bad; want += piece[i++]) {
+		struct pipe_reader *from = &pr[i & 1];
+
+		if (pos[i & 1] + piece[i] > from->len) {
+			bad = piece[i];
+			break;
+		}
+		for (j = 0; j < piece[i]; j++)
+			bad += (unsigned char)from->buf[pos[i & 1] + j] !=
+			       stream_byte(want + j);
+		pos[i & 1] += piece[i];
+	}
+	close(second[0]);
+	free(pr[0].buf);
+	free(pr[1].buf);
+	free(piece);
+	ASSERT_EQ(bad, 0);
+	ASSERT_EQ(off, STREAM_LEN);
+	ASSERT_EQ(pr[0].len + pr[1].len, STREAM_LEN);
+	ASSERT_EQ((size_t)sent, STREAM_LEN);
+}
+
+/*
+ * Map a page that isn't there yet. A task that touches it waits for
+ * end_fault().
+ */
+static char *stalled_page(int *uffd)
+{
+	struct uffdio_register reg = { .mode = UFFDIO_REGISTER_MODE_MISSING };
+	struct uffdio_api api = { .api = UFFD_API };
+	char *page;
+
+	page = mmap(NULL, sysconf(_SC_PAGESIZE), PROT_READ | PROT_WRITE,
+		    MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+	if (page == MAP_FAILED)
+		return NULL;
+	/* poll() only waits for a fault if the descriptor doesn't block. */
+	*uffd = syscall(SYS_userfaultfd, O_CLOEXEC | O_NONBLOCK);
+	if (*uffd < 0 || ioctl(*uffd, UFFDIO_API, &api))
+		return NULL;
+	reg.range.start = (unsigned long)page;
+	reg.range.len = sysconf(_SC_PAGESIZE);
+	if (ioctl(*uffd, UFFDIO_REGISTER, &reg))
+		return NULL;
+	return page;
+}
+
+/* Wait until a task sleeps in a page fault on the page of @uffd. */
+static int wait_fault(int uffd)
+{
+	struct pollfd pfd = { .fd = uffd, .events = POLLIN };
+	struct uffd_msg msg;
+
+	if (poll(&pfd, 1, TASK_WAIT_MS) != 1 ||
+	    read(uffd, &msg, sizeof(msg)) != sizeof(msg) ||
+	    msg.event != UFFD_EVENT_PAGEFAULT)
+		return -1;
+	return 0;
+}
+
+static int end_fault(int uffd, char *page)
+{
+	struct uffdio_zeropage zero = {
+		.range.start = (unsigned long)page,
+		.range.len = sysconf(_SC_PAGESIZE),
+	};
+
+	return ioctl(uffd, UFFDIO_ZEROPAGE, &zero);
+}
+
+struct stalled_send {
+	int fd;
+	char *from;
+	ssize_t ret;
+};
+
+static void *send_stalled(void *arg)
+{
+	struct stalled_send *ss = arg;
+
+	ss->ret = send(ss->fd, ss->from, 100, 0);
+	return NULL;
+}
+
+struct pipe_read {
+	int fd;
+	char *to;
+	size_t len;
+	ssize_t ret;
+	bool done;
+};
+
+static void *read_pipe(void *arg)
+{
+	struct pipe_read *pr = arg;
+
+	pr->ret = read(pr->fd, pr->to, pr->len);
+	__atomic_store_n(&pr->done, true, __ATOMIC_RELEASE);
+	return NULL;
+}
+
+/*
+ * A send() on the socket sleeps in a page fault. The pipe that the socket
+ * spliced into is read in the meantime. Nothing that a reader of the pipe
+ * needs waits for the socket. SMC used to take the socket lock when one of its
+ * buffers left the pipe.
+ */
+TEST_F(sock, send_fault)
+{
+	struct pipe_read pr = { .fd = self->pipe[0] };
+	struct stalled_send ss = { .fd = self->rx };
+	char out[1000], in[1000];
+	pthread_t sender, reader;
+	long long end;
+	bool in_time;
+	int uffd;
+
+	if (!variant->stream)
+		SKIP(return, "not a stream");
+	ss.from = stalled_page(&uffd);
+	if (!ss.from)
+		SKIP(return, "no userfaultfd");
+
+	fill(out, sizeof(out), 8);
+	ASSERT_EQ(send(self->tx, out, sizeof(out), 0), sizeof(out));
+	ASSERT_EQ(splice(self->rx, NULL, self->pipe[1], NULL, SPLICE_LEN, 0), sizeof(out));
+
+	ASSERT_EQ(pthread_create(&sender, NULL, send_stalled, &ss), 0);
+	ASSERT_EQ(wait_fault(uffd), 0);
+
+	pr.to = in;
+	pr.len = sizeof(in);
+	ASSERT_EQ(pthread_create(&reader, NULL, read_pipe, &pr), 0);
+	end = now_ms() + 5 * QUICK_MS;
+	while (!__atomic_load_n(&pr.done, __ATOMIC_ACQUIRE) && now_ms() < end)
+		usleep(1000);
+	in_time = __atomic_load_n(&pr.done, __ATOMIC_ACQUIRE);
+
+	/* Whatever the read did, the send() goes on now. */
+	ASSERT_EQ(end_fault(uffd, ss.from), 0);
+	pthread_join(sender, NULL);
+	pthread_join(reader, NULL);
+	ASSERT_TRUE(in_time);
+	ASSERT_EQ(pr.ret, sizeof(in));
+	ASSERT_EQ(memcmp(out, in, sizeof(in)), 0);
+	ASSERT_EQ(ss.ret, 100);
+
+	close(uffd);
+	munmap(ss.from, sysconf(_SC_PAGESIZE));
+}
+
+/*
+ * TCP doesn't splice an urgent byte. With nothing else in the queue a
+ * blocking socket returns 0 and a non-blocking one -EAGAIN. Neither waits.
+ */
+TEST(tcp_urgent)
+{
+	struct pollfd pfd = { .events = POLLPRI };
+	int sv[2], p[2];
+	long long t0;
+
+	ASSERT_EQ(inet_pair(AF_INET, SOCK_STREAM, 0, sv), 0);
+	ASSERT_EQ(pipe(p), 0);
+	ASSERT_EQ(send(sv[1], "!", 1, MSG_OOB), 1);
+	pfd.fd = sv[0];
+	ASSERT_EQ(poll(&pfd, 1, 10 * QUICK_MS), 1);
+
+	t0 = now_ms();
+	ASSERT_EQ(splice(sv[0], NULL, p[1], NULL, SPLICE_LEN, 0), 0);
+	ASSERT_LT(now_ms() - t0, QUICK_MS);
+
+	set_nonblock(sv[0]);
+	ASSERT_EQ(splice(sv[0], NULL, p[1], NULL, SPLICE_LEN, 0), -1);
+	ASSERT_EQ(errno, EAGAIN);
+	ASSERT_LT(now_ms() - t0, QUICK_MS);
+
+	close(sv[0]);
+	close(sv[1]);
+	close(p[0]);
+	close(p[1]);
+}
+
+static void *send_twice(void *arg)
+{
+	int fd = (long)arg;
+	char out[1500];
+
+	memset(out, 'l', sizeof(out));
+	usleep(QUICK_MS * 1000);
+	if (send(fd, out, 500, 0) != 500)
+		perror("send");
+	usleep(QUICK_MS * 1000);
+	if (send(fd, out, 1500, 0) != 1500)
+		perror("send");
+	return NULL;
+}
+
+/*
+ * A unix stream socket keeps waiting until it has spliced as much as
+ * SO_RCVLOWAT requests, here across two sends.
+ */
+TEST(unix_rcvlowat)
+{
+	int sv[2], p[2], lowat = 2000;
+	long long t0 = now_ms();
+	pthread_t thread;
+
+	ASSERT_EQ(socketpair(AF_UNIX, SOCK_STREAM, 0, sv), 0);
+	ASSERT_EQ(pipe(p), 0);
+	ASSERT_EQ(setsockopt(sv[0], SOL_SOCKET, SO_RCVLOWAT, &lowat, sizeof(lowat)), 0);
+	ASSERT_EQ(pthread_create(&thread, NULL, send_twice, (void *)(long)sv[1]), 0);
+	ASSERT_EQ(splice(sv[0], NULL, p[1], NULL, SPLICE_LEN, 0), lowat);
+	ASSERT_GE(now_ms() - t0, 2 * QUICK_MS - 10);
+	pthread_join(thread, NULL);
+
+	close(sv[0]);
+	close(sv[1]);
+	close(p[0]);
+	close(p[1]);
+}
+
+/*
+ * A unix stream socket puts every chunk that was sent into its own buffer.
+ * Independent of how little is in them a pipe takes as many as it has slots for
+ * in one call, even when that is a megabyte's worth, and the rest stays in the
+ * socket.
+ */
+TEST(unix_big_pipe)
+{
+	int sv[2], p[2], size = 1 << 20, sndbuf = 1 << 20, slots, i;
+	char buf[4096];
+
+	ASSERT_EQ(socketpair(AF_UNIX, SOCK_STREAM, 0, sv), 0);
+	ASSERT_EQ(pipe(p), 0);
+	if (fcntl(p[1], F_SETPIPE_SZ, size) != size)
+		SKIP(return, "no pipe of a megabyte");
+	slots = size / sysconf(_SC_PAGESIZE);
+	setsockopt(sv[1], SOL_SOCKET, SO_SNDBUF, &sndbuf, sizeof(sndbuf));
+
+	for (i = 0; i < slots + 20; i++)
+		ASSERT_EQ(send(sv[1], "f", 1, MSG_DONTWAIT), 1);
+	ASSERT_EQ(splice(sv[0], NULL, p[1], NULL, size, SPLICE_F_NONBLOCK), slots);
+	ASSERT_EQ(read(p[0], buf, sizeof(buf)), slots);
+	for (i = 0; i < slots; i++)
+		ASSERT_EQ(buf[i], 'f');
+	ASSERT_EQ(recv(sv[0], buf, sizeof(buf), MSG_DONTWAIT), 20);
+
+	close(sv[0]);
+	close(sv[1]);
+	close(p[0]);
+	close(p[1]);
+}
+
+TEST_HARNESS_MAIN

-- 
2.53.0

