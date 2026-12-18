Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621624;
	b=nwBBcwoee6dC46F+bZmqZkD05GD0jCdXTJ7GJmRtxqV+828yOKbcWZkIEOE6v+VexoPs
	 bGjQDguPbVD8drbM8AKk83sDyB9OWdc8puhk38aAYS7ORRr4NW7MBZ7uH5iCg1B4uRxT/
	 KMzanS4Txnbya+RcOvzP4px7PEN6htNTXitTip1cKM5caN0jfrOsjBUoBlS3reWdtL6Qv
	 n+imNSdkUapXvsLPszARHJX10Jqm/0A3mW8XcDNI7rRYSx9wifgECdK8LW5oxv2B5kTh2
	 hIdu0OhjUIWC1HGLlf5/dJC6WKiU+wk6EEdH+oIzGeZChavFXhopdI78cmSNFDfXvBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621624;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=CfWyknUkhXpiiP+ghQ/LYEulZwYI75st95NsWok44uc=;
	b=vXrxvGHOwnPpdI5fboAlO+valsP/dilw7baYDsetj5XVhIJ10RoZnlKs+gQs4LYfX8Di
	 8T8D6M0X6nKeMbEk7QFwXgl2xDBMTay4/GzrfQsciF+2l7Fna4BMzXanlrQZ4TXq2wxDB
	 jTPsk/9/g+iSpEHrlfT34zg3dX3uIe/DsbNdAEY3XRxlCOlijdJZRMrFEWQG9oUfBjn7a
	 xHgqHDPYkZ3H9Q4PU1o9+rIOGCp2fnYxHjRoXPcpmjoro1zpmrK5eB3rD9+0VJnQojoJj
	 C1HoL3s+j8qBPUKGoX6HxWiOlG4zPOlwxjq3j02TBMn+Kkcp+EQ4so7JnKLBDod+wGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UdQlnXQk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D370C60A2615;
	Fri, 18 Dec 2026 19:20:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UdQlnXQk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DCE51F000D9;
	Fri, 18 Dec 2026 19:20:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621624;
	bh=CfWyknUkhXpiiP+ghQ/LYEulZwYI75st95NsWok44uc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=UdQlnXQkGQzDQkbGciiyQFmA5mB2V+3NZS4X7kiHHQo3Cwt7FJC08gtUr3ZQRIEgx
	 zIuVsszXFr2nt9julTv2XlBJBrapbyOqMwZl3r3R5SOxBDXAFrgYRNnLe1/fMPs6Fm
	 FOK6XcQ2BPwZljIzLpkaHvJoWJ8NFxTbD1ujsfGR3ClPB0hEhcfxbueNNnFP1bAdfx
	 PlDJsF+lILrsIC3d3+VG51CnXKwkONzkaSKxSvFrvYonDUTy/77CWepNIwVPykg2jb
	 7dqbm+gsi1sfUDZaZHYnziM2Hcx4M760Ba/bYgSIMIeXxWVk5QZR6gA46PW6TrfClG
	 qZBcRV0oZKhqg==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:13 +0100
Subject: [PATCH RFC 15/83] pipe: add fs/pipe.h header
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-15-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2032; i=brauner@kernel.org;
 h=from:subject:message-id; bh=p/C30fOuiT/yLzt2Dkj26yvhNtoMyY6NdxniK4wamb4=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYa2CO6Wr3v+bf1XlxqDcDvXedQ425UEZlE5o
 EvtL2m+hQqJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGtgAKCRCOsFbVPuyx
 LefTD/oCAs4dhLTs7c8B2VdsiXYxbWo4GUhnM93Xt2b7nIpsk2k3yJF8sBaeLGHYCEnFl4hGcA1
 l6FCCJGrlHGWF9cPqSRb7/AGH3W5zvCOpgJM2ptctUW6MUFXFYQAnKwq5etpKLytn13RndJTgrR
 UQmxTl/26LICUePLQGiLhWd6j/lxztEkqdF3Hyy/iCfmlCesxp6uh54qpoUCH3EgYvhULMbxx1Q
 4QJNZOpwKZYHVW8CuM/Rik1lvf+GZVYdD4zbzf9XWcszMcUGzUcVbHMZ2uffFJnTK0dxCBBNDFl
 hBBfvj8571qUS7wHQT60wR70cDslQdWVjLTwZrBbTJfUf/xDf5dABtWSA3yxZVfjXQuM5vMMHXI
 k9GCs8HeR3w8t5csrfN9/5/jvESGZTb0hJ36PRctqZrIbVIH4FuEW2EFqnDbgwgyKd2e6kvwem1
 32E8wnIG6kkLeS6HvMQ3AQWWHKdBVTzgyiQFtRmHqy1vaMJtDr0p4loP0hgKsM4uG4c8ksxqG8w
 7B7eUtiOAjTBZVO26C8Iu5fQTC+WVqZ7cEH8G7u3FZUWbTSYc2jBrNBv82LEsZuee/pEwkhOaXs
 gSVEbXDvOOers/yCfLJj2f7LV9DD0qY98f28Di4lbJcBkDjkLeXX7MVUAQ3mQQ4P/HMuiJXLE9f
 +sxsXEoe/2TEX1Q==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Add a private header for the things that only fs/pipe.c and fs/splice.c
share and move pipe_double_lock() there. It has no callers outside of
fs/splice.c.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c                 | 1 +
 fs/pipe.h                 | 9 +++++++++
 fs/splice.c               | 1 +
 include/linux/pipe_fs_i.h | 1 -
 4 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index ab00d4d822c7..87eb1bc4dd19 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -32,6 +32,7 @@
 #include <asm/ioctls.h>
 
 #include "internal.h"
+#include "pipe.h"
 
 /*
  * New pipe buffers will be restricted to this size while the user is exceeding
diff --git a/fs/pipe.h b/fs/pipe.h
new file mode 100644
index 000000000000..3035206c703f
--- /dev/null
+++ b/fs/pipe.h
@@ -0,0 +1,9 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _FS_PIPE_H
+#define _FS_PIPE_H
+
+#include <linux/pipe_fs_i.h>
+
+void pipe_double_lock(struct pipe_inode_info *, struct pipe_inode_info *);
+
+#endif /* _FS_PIPE_H */
diff --git a/fs/splice.c b/fs/splice.c
index fd21231193f1..455c4e33ae82 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -38,6 +38,7 @@
 #include <linux/sched/signal.h>
 
 #include "internal.h"
+#include "pipe.h"
 
 /*
  * Splice doesn't support FMODE_NOWAIT. Since pipes may set this flag to
diff --git a/include/linux/pipe_fs_i.h b/include/linux/pipe_fs_i.h
index e56d8f264c15..3619f650d1b9 100644
--- a/include/linux/pipe_fs_i.h
+++ b/include/linux/pipe_fs_i.h
@@ -315,7 +315,6 @@ static inline int pipe_buf_confirm(struct pipe_inode_info *pipe,
 /* Pipe lock and unlock operations */
 void pipe_lock(struct pipe_inode_info *);
 void pipe_unlock(struct pipe_inode_info *);
-void pipe_double_lock(struct pipe_inode_info *, struct pipe_inode_info *);
 
 /* Wait for a pipe to be readable/writable while dropping the pipe lock */
 void pipe_wait_readable(struct pipe_inode_info *);

-- 
2.53.0

