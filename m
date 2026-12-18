Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621806;
	b=oAbvyhpu8qRLob7IP3aYVIZtgqQB4r/7MdMOGEPN7xEbnh2aClTPIfwYu2Yk56646OuH
	 7k/dgYlOskDqJFH+PL93InY66qQLntBF0jyHz5tAMPyouo5sQeHhtbscr6XayFHSV9lpY
	 D+hdEgpqdl0vP/9e8kiiwZqyod5ssacfXCliu1M1Vv8/yidRpzUnO565sh4ixb8VAF8uJ
	 M1jWHa2vmzz/rmuPV5xqWr99xwcvVu0Om/HhJKDSmrSzrkjljz7qghS34f7QiCb37tSFp
	 YQdTRo3RLpI8omotXkKmzx5wl9GczKUzlRMomUnhHfwtLJ0nj3ps4UnYsH65763Fpvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621806;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=YwGFEI+hxDfV34NAwnFjhrrhsbCFR8K4m/fg0T209Hw=;
	b=MO2yW1I6ytKFpXbLZ0BWQvLImoTCaMxbe4QK0+07LQCJHEJ6/MV2BqGAG3pVjpm/h22Y
	 jXt2Wuzi6o9YHDzkwfQTH7LUrlaxCABL9wUg0cb7k0ztZireZrah68u/oIFoTQUTmNKX2
	 POomkm1CZtHqQEZNx/qQ3zuNQN/HRBBpb/QJuwSvldhuW4ZaGtKqb7lYjVTm5S/4YKeq3
	 s2hEaD5r/ph12j8qWpSurGnNNHcosWIZfF6CiBFmE7J8EXvRDQfihtKjTdtGvzIyk1BiP
	 tJisZeCwErcdpXtehhvNiFQyKpKuUfxipsbBm1EOQz3VUCS5iixk/Cqti9S0kgzEf3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nlMvesZP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64774606B256;
	Fri, 18 Dec 2026 19:23:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nlMvesZP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADF461F000D9;
	Fri, 18 Dec 2026 19:23:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621806;
	bh=YwGFEI+hxDfV34NAwnFjhrrhsbCFR8K4m/fg0T209Hw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=nlMvesZPn53kEgncUnNnIfYzZA9jdJ5MasDKW0JdqUUFkWDGr/HyzFyBQ+G3mEph0
	 xYU0EH70g4DjFgnXVCPa7ttMntqbJ57pt0U9PeWVFSpHbHWqXnhEKLva/5PVyF9uz6
	 +Af5TpLK7+t/duIj5QPo0V2faYuh5aesthudKVS6jnrcX5hSxmA34X7KDZsLtmWGO0
	 meVTO2kzd/ofcYv4YpeQG5WChbgADQAKEjePrHZY25kMt7KlESl0mCksKLYmhckjrm
	 RM9FIhiuVdxTXow3nrzZgUw/EQQkC6/ATswziiCDKx984shjjFut7UoyNHZMNcG8Kx
	 rEl2dlwtKk8lA==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:51 +0100
Subject: [PATCH RFC 53/83] pipe: add pipe_buf_try_confirm()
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-53-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2810; i=brauner@kernel.org;
 h=from:subject:message-id; bh=IMpSTjRC7iXYuPw8jAeOxyXVak9XgZtrHrKLvrYmvgs=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYbz8Bc7/alg1u1SmUcQ2XvZR8SFbL25Hl5OK
 MgbU9hRcaSJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWG8wAKCRCOsFbVPuyx
 LbKsD/4ovDVCskCI+ku1ZgWTt+hVad4THe6BuO7w9IMjnBz5CO/FevhrwM7KMGHN9ABXW7jjQFc
 oFexhqRynSIkP+LpQZYJjzzNSyjPMFMm0idEb6crvxiQ8XnM0zf7dJkGwHr+mwdRZvuc6HBqm7q
 D8v/LNZqrEU63gEmFxFY3+s8wkNP/RFachU8Hnh2sAqzeegXr1I5bKuujurjAvKApstcfc9YoCT
 oJBlHuE7SD/xFkXm7za9XpCGoJDKb1hB8b8uLXPOMdmIzX1If7NX1vZ4eoxUyoEy/q0nC4K2/oq
 W+o7EbwELN9F1ByPn58e3eiv2xhqcHOqfs3KxSp3zOEDZwtakuKwIeXrbElu4M6AtonH6xc1zCE
 BvE3HFBc8FDs7tmGzyLz0VOLudNUVJ/u1GnDhdJqRsHBtf8JDab8lffjJgeZM3FSbtw6MBG8L/J
 RfnQPv7RNrqL7+uZDixne+M6kXgTNbXNdHNE1jZemQjQHDMFZ4kLP/pAxEU3iuuv5A2BvZPFoPL
 FS/UJCPNkrYy6D+zmunijd4rd5Hw9IJuuJjIvUGc38Lz7T5sa7jIzvu/CKfnQRKd5soiL7TsUmX
 y7YXGwB80s0uC1fcgZ5H7y0kPg2VSkRqh3R7JgsPDaz2ynywCC/YFCR5y0bgQJvchfhrhS/OOWN
 y7lc3C8IUApfnBw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

pipe_buf_confirm() on a page cache buffer whose folio isn't uptodate
waits for the folio lock for as long as the task that holds it takes.
Callers that hold the pipe lock shouldn't wait for that.

Pass a nonblock argument to ->confirm() and add pipe_buf_try_confirm()
which returns -EAGAIN where pipe_buf_confirm() would wait.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/splice.c               |  4 +++-
 include/linux/pipe_fs_i.h | 23 ++++++++++++++++++++---
 2 files changed, 23 insertions(+), 4 deletions(-)

diff --git a/fs/splice.c b/fs/splice.c
index 90455a090d34..a385e6756cde 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -61,12 +61,14 @@ static noinline void pipe_clear_nowait(struct file *file)
  * is a page cache page, IO may be in flight.
  */
 static int page_cache_pipe_buf_confirm(struct pipe_inode_info *pipe,
-				       struct pipe_buffer *buf)
+				       struct pipe_buffer *buf, bool nonblock)
 {
 	struct folio *folio = page_folio(buf->page);
 	int err;
 
 	if (!folio_test_uptodate(folio)) {
+		if (nonblock)
+			return -EAGAIN;
 		folio_lock(folio);
 
 		/*
diff --git a/include/linux/pipe_fs_i.h b/include/linux/pipe_fs_i.h
index f0dcd89d32f8..269efb73a831 100644
--- a/include/linux/pipe_fs_i.h
+++ b/include/linux/pipe_fs_i.h
@@ -160,9 +160,11 @@ struct pipe_buf_operations {
 	 * and that the contents are good. If the pages in the pipe belong
 	 * to a file system, we may need to wait for IO completion in this
 	 * hook. Returns 0 for good, or a negative error value in case of
-	 * error.  If not present all pages are considered good.
+	 * error.  If not present all pages are considered good.  With
+	 * @nonblock it returns -EAGAIN instead of waiting.
 	 */
-	int (*confirm)(struct pipe_inode_info *, struct pipe_buffer *);
+	int (*confirm)(struct pipe_inode_info *pipe, struct pipe_buffer *buf,
+		       bool nonblock);
 
 	/*
 	 * When the contents of this pipe buffer has been completely
@@ -340,7 +342,22 @@ static inline int pipe_buf_confirm(struct pipe_inode_info *pipe,
 {
 	if (!buf->ops->confirm)
 		return 0;
-	return buf->ops->confirm(pipe, buf);
+	return buf->ops->confirm(pipe, buf, false);
+}
+
+/**
+ * pipe_buf_try_confirm - verify contents of the pipe buffer without waiting
+ * @pipe:	the pipe that the buffer belongs to
+ * @buf:	the buffer to confirm
+ *
+ * Return: what pipe_buf_confirm() returns, or -EAGAIN if that would wait.
+ */
+static inline int pipe_buf_try_confirm(struct pipe_inode_info *pipe,
+				       struct pipe_buffer *buf)
+{
+	if (!buf->ops->confirm)
+		return 0;
+	return buf->ops->confirm(pipe, buf, true);
 }
 
 /* Differs from PIPE_BUF in that PIPE_SIZE is the length of the actual

-- 
2.53.0

