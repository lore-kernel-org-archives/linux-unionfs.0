Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621951;
	b=RyFIyobiTY6w9BfSKqtlkzLZHnRvGIZ65PPkjekqDyUCqX6QO1zpx804o9qxuR5G/yoE
	 QvRBsymzw2l3QVsGHsUmWnVO5x8qF/0Tm3JmLnM+AsidhgKdUqv6+ilI8z1YrJ/EtbBP3
	 yE+sxHig5LxNfSv2vb3fKNHtQfBziBS882tJvMcpxyX9Jhxv7/wQoG43XShtIcrKra2st
	 YqIIxjYSLFv7IblFRvOGld0XIipd9iJZUenrjq/z27rI1nYuUN9BWVLRvReZABMxwXUp+
	 ecnLo146O6zuaEB7k3w1VMYtmM8ljNL3Ca8thQSRYSElNmwXzdNxlnxayZlAO9dp3nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621951;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=9QWACOTxQpX68AGud+jF2MAS2iJW0Bobq6ocFjrz+Yk=;
	b=yPMS8ifuYr5IGmOcnr6yJf4lDnaCT9swvldk+Ju6lOD8uldHwBchQIBiHc3wWt4+fCdO
	 fPPZfK2lrFzAYuvOdGZW2txxqDYIfF9OR8g40+8ajK2NrHWxVdgKMSBPwV9hVRBnKGYaJ
	 YrOFiyElog5afk7AIVPDDcuPWbMtYjgBGZKogq8j9avMIghxyVGH2RjwUUY+SDT94zwou
	 ZqB6Fhte0eLWKxgxQ8YZ4PsUymhubJdGfAbkgDAYKyKuTTSFYFmSDI3Ootr5X26McR691
	 2JoVbH+8nMhWjVZKRekFlndxrrh3q+hO9kmqAK5HQIuddENZJ/itRx0rBNsZYhklIjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QyfIOxWd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 051F2606D056;
	Fri, 18 Dec 2026 19:25:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QyfIOxWd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49ADE1F000DB;
	Fri, 18 Dec 2026 19:25:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621950;
	bh=9QWACOTxQpX68AGud+jF2MAS2iJW0Bobq6ocFjrz+Yk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=QyfIOxWdUGVgdh6BavmvkBj1s7G5M9VkoR/Cp5IaRZ73wUAmlp/n17SUe5RwXAx2u
	 Ag2Uia1nmZaV4ClSgs1cnk/HL6+7Ljg0W02YWGXTnqgThJ3MMouJbNjXsYZGEEK8Iz
	 7u5LshsRkDoVLBn/YUYHd2lXOhLCIvn2h+R7RATKOGF+dv2VpeO4iwuOg/0gguRIVb
	 +Ldmdht5uM4UsC/Q7zMdzJC5EjruivaWeGvBN2K7gwtD4tLPkLd0c9ARjd11SwlN30
	 JzVWK30UPRYRcr6XXGxl6D8709IjLa+xr3D9DLyEIqtmsakeABOaOU2z3DbyhEbw6r
	 nUUsnnJha984g==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:17:21 +0100
Subject: [PATCH RFC 83/83] selftests/pipe: test a write() whose page
 allocations fail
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-83-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=13862; i=brauner@kernel.org;
 h=from:subject:message-id; bh=FUHfTPE2krhWjPnrP0yyUSt8G0V8CkubzE4BSanm9hQ=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYcknG4+UuD8qTsE1B2N8E/JEh5lJ9x8Socf9
 k4ZVbipzxOJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWHJAAKCRCOsFbVPuyx
 Lc+5EAC7J29N9wUu53ni08+WLGQ4wn/Grhb2zORNPQPu9pVY5w3DX3zfrEjA4xVO/pzkcE7/PxB
 oUyVJ3eg9Gn20qRR521UIS0uj5LTZ2A+jvxUKpkuBi3PJZr/VDATWdMStAkXSuBnvBaz65Y+hh/
 u/w/ylU+uKXa9Jjqnfah+OvZCMcfSVaNoDTx/3Nrp8KYGpEkmJrf0l6gFxG7fmmt+4c5LsoQ1NB
 FecC23mTDJrCB/wBlD5mubmt770p2GKgiMT5C8cD5iP0ZOmNg8D+ZvwByYSL1maRJg02WLUGpv+
 56/+qpkUHEoBtmjy92czTWPgZOsHykY+myF+ijx5EKcf7YZNJ45ky6ukRqrgaq5KCtONyttouff
 aB34YtLFqNZLJZovbuxud4Holrn4x6MWR4HQNBM51/0sbTSrKeMVlMoQF3lCMPtgMCnakF4tBjp
 TzOXTc8vkcUyIYaQWb7evDZqQivyeUtjsOqVKEO+tepaM2174HGyBpVROvHCZRy/71y4Nme5NCK
 MSBJV6EALARx1jvU1JxrEjWJMgZXOdzf+rcse1KJhSv7kW/nrayvOi6q2jdq3ui8NmxFsKs/oLz
 YKU85DZ8iXy3rWqaU4Q6r16/0LcNO3LqxywIG7IRtFfLT1/c1dTVv4fMAjE528SlZKngnxCitbW
 y1k8MY43uAnpAHQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

With the pipe locked a write() takes its pages from the pool of the pipe
and allocates what the pool lacks without sleeping. If that fails it
goes on by reservation where it may sleep for the pages. That doesn't
happen unless memory is tight. So let's make it happen.

Use fail_page_alloc to fail the page allocations of the writer that must
not sleep, all of them or half of them. The pages of a pipe are single
highmem pages. fail_page_alloc leaves both alone by default so set
min-order to 0 and ignore-gfp-highmem to N. With task-filter only the
task that writes is made to fail. Check that:

- streams of writes of 1, 8 and 16 pages are still received in order and
  completely
- a write() that fits still shows up as a whole
- its first bytes still go behind the data in the last buffer

The test needs root, debugfs, CONFIG_FAIL_PAGE_ALLOC and
CONFIG_FAULT_INJECTION_DEBUG_FS and is skipped without them. It is also
skipped if the pages are bigger than 4 KiB. The pool then has all of the
pages that a write() needs with the pipe locked.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 tools/testing/selftests/pipe/.gitignore        |   1 +
 tools/testing/selftests/pipe/Makefile          |   4 +-
 tools/testing/selftests/pipe/config            |   4 +
 tools/testing/selftests/pipe/pipe_alloc_fail.c | 397 +++++++++++++++++++++++++
 4 files changed, 404 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/pipe/.gitignore b/tools/testing/selftests/pipe/.gitignore
index a4241fa6c916..665e43685074 100644
--- a/tools/testing/selftests/pipe/.gitignore
+++ b/tools/testing/selftests/pipe/.gitignore
@@ -1,3 +1,4 @@
+pipe_alloc_fail
 pipe_bench
 pipe_fault
 pipe_fuse
diff --git a/tools/testing/selftests/pipe/Makefile b/tools/testing/selftests/pipe/Makefile
index dac3793030e4..a1a3cc8da3a1 100644
--- a/tools/testing/selftests/pipe/Makefile
+++ b/tools/testing/selftests/pipe/Makefile
@@ -4,8 +4,8 @@
 
 CFLAGS += -O2 -Wall -pthread $(KHDR_INCLUDES)
 
-TEST_GEN_PROGS := pipe_bench pipe_fault pipe_fuse pipe_hold pipe_integrity
-TEST_GEN_PROGS += pipe_splice_users pipe_user_limits
+TEST_GEN_PROGS := pipe_alloc_fail pipe_bench pipe_fault pipe_fuse pipe_hold
+TEST_GEN_PROGS += pipe_integrity pipe_splice_users pipe_user_limits
 LOCAL_HDRS += pipe_util.h
 LOCAL_HDRS += fuse_stall.h
 
diff --git a/tools/testing/selftests/pipe/config b/tools/testing/selftests/pipe/config
index bdd8066422d1..846a790a7faf 100644
--- a/tools/testing/selftests/pipe/config
+++ b/tools/testing/selftests/pipe/config
@@ -1,4 +1,8 @@
 CONFIG_CGROUPS=y
+CONFIG_DEBUG_FS=y
+CONFIG_FAIL_PAGE_ALLOC=y
+CONFIG_FAULT_INJECTION=y
+CONFIG_FAULT_INJECTION_DEBUG_FS=y
 CONFIG_FUSE_FS=y
 CONFIG_IO_URING=y
 CONFIG_KEYS=y
diff --git a/tools/testing/selftests/pipe/pipe_alloc_fail.c b/tools/testing/selftests/pipe/pipe_alloc_fail.c
new file mode 100644
index 000000000000..0960acb7adca
--- /dev/null
+++ b/tools/testing/selftests/pipe/pipe_alloc_fail.c
@@ -0,0 +1,397 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * With the pipe locked a write() takes its pages from the pool of the pipe and
+ * allocates what the pool lacks without sleeping. If such an allocation fails
+ * the write() goes on by reservation and allocates where it may sleep. That
+ * doesn't happen unless memory is tight so make it happen. Use fail_page_alloc
+ * to fail the page allocations of the writer that must not sleep, all of them
+ * or half of them. Check that:
+ *
+ * - the stream is still received in order and in full
+ * - a write() that fits still shows up as a whole
+ * - its first bytes still go behind the data in the last buffer
+ *
+ * This needs CONFIG_FAIL_PAGE_ALLOC, CONFIG_FAULT_INJECTION_DEBUG_FS, debugfs
+ * and root. The tests are skipped without them.
+ */
+#define _GNU_SOURCE
+#include <errno.h>
+#include <fcntl.h>
+#include <pthread.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+#include <sys/ioctl.h>
+#include <sys/types.h>
+
+#include "../kselftest_harness.h"
+#include "pipe_util.h"
+
+/* A pipe of the default size */
+#define PIPE_BYTES	(16 * page_size)
+
+#define KNOBS		"/sys/kernel/debug/fail_page_alloc/"
+/* Enough for any run and what is left of it tells us how often we failed. */
+#define FAIL_TIMES	1000000000L
+
+static const char * const knobs[] = {
+	"task-filter", "ignore-gfp-wait", "ignore-gfp-highmem", "min-order",
+	"interval", "probability", "times", "space", "verbose",
+};
+#define NR_KNOBS	(sizeof(knobs) / sizeof(knobs[0]))
+
+static int knob_read(const char *name, char *val, size_t size)
+{
+	char path[128];
+	ssize_t n;
+	int fd;
+
+	snprintf(path, sizeof(path), KNOBS "%s", name);
+	fd = open(path, O_RDONLY);
+	if (fd < 0)
+		return -1;
+	n = read(fd, val, size - 1);
+	close(fd);
+	if (n <= 0)
+		return -1;
+	val[n] = 0;
+	val[strcspn(val, "\n")] = 0;
+	return 0;
+}
+
+static int knob_write(const char *name, const char *val)
+{
+	char path[128];
+	ssize_t n;
+	int fd;
+
+	snprintf(path, sizeof(path), KNOBS "%s", name);
+	fd = open(path, O_WRONLY);
+	if (fd < 0)
+		return -1;
+	n = write(fd, val, strlen(val));
+	close(fd);
+	return n == (ssize_t)strlen(val) ? 0 : -1;
+}
+
+/* How many allocations were made to fail since the knobs were set. */
+static long failed_allocs(void)
+{
+	char val[32];
+
+	if (knob_read("times", val, sizeof(val)))
+		return -1;
+	return FAIL_TIMES - atol(val);
+}
+
+/* Only the calling thread is made to fail, and what it creates from now on. */
+static int make_me_fail(int on)
+{
+	int fd, ret;
+
+	fd = open("/proc/thread-self/make-it-fail", O_WRONLY);
+	if (fd < 0)
+		return -1;
+	ret = write(fd, on ? "1" : "0", 1) == 1 ? 0 : -1;
+	close(fd);
+	return ret;
+}
+
+FIXTURE(alloc_fail)
+{
+	char old[NR_KNOBS][32];
+	int armed;
+};
+
+FIXTURE_VARIANT(alloc_fail)
+{
+	const char *probability;
+};
+
+/*
+ * Each allocation that must not sleep fails so each write() that needs one
+ * falls back.
+ */
+FIXTURE_VARIANT_ADD(alloc_fail, always)
+{
+	.probability = "100",
+};
+
+/* Half of them fail so both ways are taken and holds end in the middle. */
+FIXTURE_VARIANT_ADD(alloc_fail, half)
+{
+	.probability = "50",
+};
+
+FIXTURE_SETUP(alloc_fail)
+{
+	char times[32];
+	unsigned int i;
+
+	/*
+	 * A write() copies up to 64 KiB with the pipe locked. The pool has
+	 * enough pages for that, unless they are small.
+	 */
+	if (page_size > 4096)
+		SKIP(return, "the pool has every page that is needed with the pipe locked");
+	for (i = 0; i < NR_KNOBS; i++) {
+		if (knob_read(knobs[i], self->old[i], sizeof(self->old[i])))
+			SKIP(return, "no " KNOBS "%s", knobs[i]);
+	}
+	if (make_me_fail(0))
+		SKIP(return, "no /proc/thread-self/make-it-fail");
+
+	snprintf(times, sizeof(times), "%ld", FAIL_TIMES);
+	self->armed = 1;
+	/*
+	 * Only fail allocations of tasks that request it and only allocations
+	 * that must not sleep. The pages of a pipe are single highmem pages.
+	 * Both are left alone by default.
+	 */
+	ASSERT_EQ(knob_write("task-filter", "Y"), 0);
+	ASSERT_EQ(knob_write("ignore-gfp-wait", "Y"), 0);
+	ASSERT_EQ(knob_write("ignore-gfp-highmem", "N"), 0);
+	ASSERT_EQ(knob_write("min-order", "0"), 0);
+	ASSERT_EQ(knob_write("interval", "1"), 0);
+	ASSERT_EQ(knob_write("space", "0"), 0);
+	ASSERT_EQ(knob_write("verbose", "0"), 0);
+	ASSERT_EQ(knob_write("times", times), 0);
+	ASSERT_EQ(knob_write("probability", variant->probability), 0);
+}
+
+FIXTURE_TEARDOWN(alloc_fail)
+{
+	unsigned int i;
+
+	if (!self->armed)
+		return;
+	make_me_fail(0);
+	/* The probability first so nothing fails while the rest is put back. */
+	knob_write("probability", "0");
+	for (i = 0; i < NR_KNOBS; i++)
+		knob_write(knobs[i], self->old[i]);
+}
+
+/* Word @i of the stream is @i. */
+static void stream_fill(uint64_t *buf, size_t words, uint64_t first)
+{
+	size_t i;
+
+	for (i = 0; i < words; i++)
+		buf[i] = first + i;
+}
+
+struct reader {
+	int fd;
+	uint64_t next;
+	uint64_t bytes;
+	int torn;
+};
+
+/* Read until EOF. The words need to come in order across reads as well. */
+static void *stream_reader(void *arg)
+{
+	struct reader *r = arg;
+	uint64_t *buf = malloc(PIPE_BYTES);
+	ssize_t n;
+	size_t i;
+
+	if (!buf) {
+		r->torn = -1;
+		return NULL;
+	}
+	while ((n = read(r->fd, buf, PIPE_BYTES)) > 0) {
+		if (n % sizeof(*buf)) {
+			r->torn++;
+			break;
+		}
+		for (i = 0; i < n / sizeof(*buf); i++) {
+			if (buf[i] != r->next++) {
+				r->torn++;
+				break;
+			}
+		}
+		r->bytes += n;
+	}
+	free(buf);
+	return NULL;
+}
+
+/*
+ * Test streams of writes of 1, 8 and 16 pages through a pipe of 16 pages with
+ * a reader that takes them out as they come. A write() of 16 pages needs more
+ * than the pool of the pipe has so it has to allocate with the pipe locked.
+ */
+TEST_F(alloc_fail, stream_in_order)
+{
+	const size_t sizes[] = { page_size, 8 * page_size, 16 * page_size };
+	const size_t total = 8192 * page_size;
+	unsigned int i;
+	uint64_t *buf;
+
+	buf = malloc(PIPE_BYTES);
+	ASSERT_NE(buf, NULL);
+
+	for (i = 0; i < sizeof(sizes) / sizeof(sizes[0]); i++) {
+		struct reader r = {};
+		long failed;
+		pthread_t th;
+		size_t done;
+		int p[2];
+
+		ASSERT_EQ(pipe(p), 0);
+		ASSERT_EQ(fcntl(p[1], F_SETPIPE_SZ, PIPE_BYTES), PIPE_BYTES);
+		r.fd = p[0];
+		/* The reader is created first so it isn't made to fail. */
+		ASSERT_EQ(pthread_create(&th, NULL, stream_reader, &r), 0);
+		failed = failed_allocs();
+		ASSERT_EQ(make_me_fail(1), 0);
+		for (done = 0; done < total; done += sizes[i]) {
+			stream_fill(buf, sizes[i] / sizeof(*buf), done / sizeof(*buf));
+			if (write(p[1], buf, sizes[i]) != (ssize_t)sizes[i])
+				break;
+		}
+		ASSERT_EQ(make_me_fail(0), 0);
+		failed = failed_allocs() - failed;
+		close(p[1]);
+		pthread_join(th, NULL);
+
+		EXPECT_EQ(done, total);
+		EXPECT_EQ(r.torn, 0);
+		EXPECT_EQ(r.bytes, total);
+		/* Without a failure the writes of 16 pages tested nothing. */
+		if (sizes[i] == 16 * page_size)
+			EXPECT_GT(failed, 0);
+		TH_LOG("writes of %zu pages: %ld allocations failed",
+		       sizes[i] / page_size, failed);
+		close(p[0]);
+	}
+	free(buf);
+}
+
+struct sampler {
+	int fd;
+	int stop;
+	unsigned int seq;	/* odd while a write() into the empty pipe runs */
+	unsigned long step;
+	unsigned long odd;
+	unsigned long seen;
+};
+
+/*
+ * Call FIONREAD over and over while a write() runs. Only multiples of @step
+ * may be in the pipe then.
+ */
+static void *fionread_sampler(void *arg)
+{
+	struct sampler *s = arg;
+	unsigned int seq;
+	int count;
+
+	while (!__atomic_load_n(&s->stop, __ATOMIC_RELAXED)) {
+		seq = __atomic_load_n(&s->seq, __ATOMIC_ACQUIRE);
+		if (!(seq & 1) || ioctl(s->fd, FIONREAD, &count))
+			continue;
+		if (__atomic_load_n(&s->seq, __ATOMIC_ACQUIRE) != seq)
+			continue;
+		s->seen++;
+		if (count % s->step)
+			s->odd++;
+	}
+	return NULL;
+}
+
+/*
+ * Writes of 9 and 16 pages into an empty pipe of 16 pages fit. Make sure
+ * that we see either all or nothing of each write in the pipe even if it
+ * falls back in the middle.
+ */
+TEST_F(alloc_fail, write_whole)
+{
+	const size_t sizes[] = { 9 * page_size, 16 * page_size };
+	unsigned int i;
+	char *buf;
+	int p[2];
+
+	ASSERT_EQ(pipe(p), 0);
+	ASSERT_EQ(fcntl(p[1], F_SETPIPE_SZ, PIPE_BYTES), PIPE_BYTES);
+	buf = malloc(PIPE_BYTES);
+	ASSERT_NE(buf, NULL);
+	memset(buf, 'w', PIPE_BYTES);
+
+	for (i = 0; i < sizeof(sizes) / sizeof(sizes[0]); i++) {
+		struct sampler s = { .fd = p[0], .step = sizes[i] };
+		int rounds = page_rounds(10000), bad = 0;
+		pthread_t th;
+		size_t left;
+		ssize_t n;
+
+		ASSERT_EQ(pthread_create(&th, NULL, fionread_sampler, &s), 0);
+		ASSERT_EQ(make_me_fail(1), 0);
+		while (rounds-- && !bad) {
+			__atomic_add_fetch(&s.seq, 1, __ATOMIC_RELEASE);
+			n = write(p[1], buf, sizes[i]);
+			__atomic_add_fetch(&s.seq, 1, __ATOMIC_RELEASE);
+			if (n != (ssize_t)sizes[i])
+				bad = 1;
+			for (left = sizes[i]; left && !bad; left -= n) {
+				n = read(p[0], buf, left);
+				if (n <= 0)
+					bad = 1;
+			}
+		}
+		ASSERT_EQ(make_me_fail(0), 0);
+		__atomic_store_n(&s.stop, 1, __ATOMIC_RELAXED);
+		pthread_join(th, NULL);
+
+		EXPECT_EQ(bad, 0);
+		EXPECT_GT(s.seen, 0);
+		EXPECT_EQ(s.odd, 0);
+	}
+	free(buf);
+	close(p[0]);
+	close(p[1]);
+}
+
+/*
+ * A write() of 15 pages and 100 bytes behind 100 bytes in a pipe of 16 pages
+ * only fits if its first bytes go to the last buffer. Make sure that they
+ * still do when it falls back.
+ */
+TEST_F(alloc_fail, write_merges)
+{
+	const size_t len = 15 * page_size + 100;
+	uint64_t *buf, *in;
+	int p[2], count, i;
+
+	ASSERT_EQ(pipe(p), 0);
+	ASSERT_EQ(fcntl(p[1], F_SETPIPE_SZ, PIPE_BYTES), PIPE_BYTES);
+	ASSERT_EQ(fcntl(p[1], F_SETFL, O_NONBLOCK), 0);
+	buf = malloc(PIPE_BYTES);
+	in = malloc(PIPE_BYTES);
+	ASSERT_NE(buf, NULL);
+	ASSERT_NE(in, NULL);
+	stream_fill(buf, PIPE_BYTES / sizeof(*buf), 0);
+
+	ASSERT_EQ(make_me_fail(1), 0);
+	for (i = 0; i < 1000; i++) {
+		ASSERT_EQ(write(p[1], buf, 100), 100);
+		ASSERT_EQ(write(p[1], (char *)buf + 100, len), len);
+		ASSERT_EQ(ioctl(p[0], FIONREAD, &count), 0);
+		ASSERT_EQ(count, len + 100);
+		ASSERT_EQ(write(p[1], buf, page_size), -1);
+		ASSERT_EQ(errno, EAGAIN);
+
+		ASSERT_EQ(read(p[0], in, len + 100), len + 100);
+		ASSERT_EQ(memcmp(in, buf, len + 100), 0);
+	}
+	ASSERT_EQ(make_me_fail(0), 0);
+	free(in);
+	free(buf);
+	close(p[0]);
+	close(p[1]);
+}
+
+TEST_HARNESS_MAIN

-- 
2.53.0

