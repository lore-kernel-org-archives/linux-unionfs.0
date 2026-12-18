Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621591;
	b=oOSY/sLJA6IpNRQJI6oyZ0SapCG+9ZspqNww1U7bzcc5Hoo9zFXcp/yyabd9/VwbVxPC
	 LzwauTPeORIGtU70ChIVvbVSDvjflgsVv+w852jRk8vW/8tQlsTO9K4YuEwCLca+PntdU
	 R+6VGZ8DzKtulTln2k5rU7Pag6GfBAStHV2tdVvm/PUpchQOm6q6w5adnmpRxet1kOb8v
	 sD1c5P1dkipwN5FURQUDJc9nM9EmUBVc15hw68HsFIt9SDRPd4EsNPmqnAOS0fj3Zh+U3
	 AsCJ2xAup+gLXlthpl/8yuUYItE9fH/638gHQofQKWvTlATw4cVOUGy/2UAKctnCQ9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621591;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=EcB7C6GBUtPhAVfGpjInK98qQuCVJ19TAZg0ltgUGvo=;
	b=1zD54QiRGOa03mqJ2LwLFDNfE8bbYhb3aVtZ0YoHmH7zddzP104BIuNrS/fbTgcxy6Xc
	 k0zwwa/9DI4I3F1qVbge4hFcsJKFwB5/vK0AKnvJbHCpDdYJ/pvwiG3VKSH/3LY6C6pnY
	 kHTE7Hdkk0K2yP5Vnx7EfOQ87uRqkAkOD/dJYAbPTDkD6yI1TUCHumObL6i1CPdsFB0GI
	 v00wC8wXHsTGgXvOKgoTCd+dvpNHELWjoSzxNUx+nMHFpdCck1qiKhFRdRJ354pW/jT6P
	 H7x3rHuOHUSb5av53ZziEDKjOuQUZVaqSJGV4XIWhDPvhjRpJHh6VrkpvIOE9cTISdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NggIkbvH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04C0D606A68B;
	Fri, 18 Dec 2026 19:19:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NggIkbvH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EC8D1F000DB;
	Fri, 18 Dec 2026 19:19:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621590;
	bh=EcB7C6GBUtPhAVfGpjInK98qQuCVJ19TAZg0ltgUGvo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=NggIkbvHXlXG16HnjapUvnThSKp/hZkGm1w2/To9ujW7qB0N3BvpGvw5F6euiF6il
	 QEOYGLQ5sNDOgBuCkupifV3H4AJ+DGp+epaJdSjWcWPtXLBH43F+oDdw2o2Ne8BaMS
	 RynGLzDoMuNRgIK57PleTOyjOIid2fWn9hMI/Yyz0pA9ybi9dFgyhuf8HBhCI0d6W4
	 wNNDINsAkHSkZsegHOc4LUJKVIXnUC72S+jxu855LOE3igEAQiICc2Fepy5bQH+0XX
	 YGZCCzbpD/egxlXhRc0lEVTTg37tjQv/oMe0UhIiP1sh00EbgK416Ge+2COhsy6L/U
	 rXzDwqrZ7B3tQ==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:06 +0100
Subject: [PATCH RFC 08/83] pipe: add pipe_is_{empty,full}_lockless()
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-8-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2801; i=brauner@kernel.org;
 h=from:subject:message-id; bh=6itLQgrLQML15213dxj0Yaf9uOV6OnKNT1QuWJzDipM=;
 b=kA0DAAoBjrBW1T7ssS0ByyZiAGslhqqh1sNIRB+bJZsTzulgJTc2uFf/iL0m7rXaNTddW86H/
 IkCMwQAAQoAHRYhBO27a3LjkS29V1IRMI6wVtU+7LEtBQJrJYaqAAoJEI6wVtU+7LEtUbUQAIl9
 n7+XSWcZb8sjxZ+Yl6PmtHWBe30qugqzOJzpS116/Uk1D1DKWcHs3lfJs3J2Gyi9UjXunkPUGB0
 Nc+HTgYSEcVi8AOTItJwMicfBUSSZw+Hv70B1dOJnp+0BtjZXn1P7682r5ZjEF0P7fwlIgcjZ29
 92ajo5b7OATQYqyRnOEBajN0erZJ4Dr2Gkkp+3QNdtZGz5dCIorVTiXgk0MY19+QnPo7bG+rRp7
 0ZYbJ0fUb5B8Wi3Ww4Tci0cdAi6ThMqH0QH2rVcqd4XEp76EDkqlj7wgL2uYyYF/WIfCyQj9eOL
 ZpuEIquuRheeVkPA05GTnaOUqxLwjy4f5cXMiwgcguqSmRs7L3VArPGH2rEE50O0q9IttPTpgKn
 znQKvYyFs896kvPsAb07fN6+zN2Q7x9BCYod6wayQxuRlzb/XB4UAnFvLeWoO43h0poOXaFTtAH
 RXEWZGMfaqNHGPRX3tT7uqKT3zRVst9Vj1HyKZkjaJ2jdgtzuHZj/V1GZ6xhY05sAHYZdQpS7eQ
 2j+XLwzn2FK+BEmUz4OxU4zyAFCDFaGwvO2C4RAzfi0DgyV2nA5LlunAbBTH/W5cyeM6VI2Gnt7
 ya21NO8fKqdkWdc1ENoNOgcKJDLkZphrVXuagVCISBZpQVdzdQkTdf5wKIzZ9gicJyNHVNOUvbS
 511DS
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

ipipe_prep() and opipe_prep() look at the pipe without holding the pipe
lock first. They use pipe_is_empty() and pipe_is_full() for that which
read head and tail separately. So the two values can come from
different points in time and add up to a state that the pipe was never
in. Both check again with the pipe locked so that's fine here. But it's
the same problem that commit 3d252160b818 ("fs/pipe: Read
pipe->{head,tail} atomically outside pipe->mutex") fixed for
pipe_readable() and pipe_writable().

Add pipe_is_{empty,full}_lockless() which read head and tail in one go
and use them for these checks.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/splice.c               |  4 ++--
 include/linux/pipe_fs_i.h | 26 ++++++++++++++++++++++++++
 2 files changed, 28 insertions(+), 2 deletions(-)

diff --git a/fs/splice.c b/fs/splice.c
index 5397ded643a7..23cee9545e28 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -1596,7 +1596,7 @@ static int ipipe_prep(struct pipe_inode_info *pipe, unsigned int flags)
 	 * Check the pipe occupancy without the inode lock first. This function
 	 * is speculative anyways, so missing one is ok.
 	 */
-	if (!pipe_is_empty(pipe))
+	if (!pipe_is_empty_lockless(pipe))
 		return 0;
 
 	ret = 0;
@@ -1632,7 +1632,7 @@ static int opipe_prep(struct pipe_inode_info *pipe, unsigned int flags)
 	 * Check pipe occupancy without the inode lock first. This function
 	 * is speculative anyways, so missing one is ok.
 	 */
-	if (!pipe_is_full(pipe))
+	if (!pipe_is_full_lockless(pipe))
 		return 0;
 
 	ret = 0;
diff --git a/include/linux/pipe_fs_i.h b/include/linux/pipe_fs_i.h
index 95f6236c5c5b..e56d8f264c15 100644
--- a/include/linux/pipe_fs_i.h
+++ b/include/linux/pipe_fs_i.h
@@ -213,6 +213,32 @@ static inline bool pipe_is_empty(const struct pipe_inode_info *pipe)
 	return pipe_empty(pipe->head, pipe->tail);
 }
 
+/**
+ * pipe_is_empty_lockless - Check if the pipe is empty without the pipe lock
+ * @pipe: the pipe
+ *
+ * Head and tail are read in one go. The answer may be stale.
+ */
+static inline bool pipe_is_empty_lockless(const struct pipe_inode_info *pipe)
+{
+	union pipe_index idx = { .head_tail = READ_ONCE(pipe->head_tail) };
+
+	return pipe_empty(idx.head, idx.tail);
+}
+
+/**
+ * pipe_is_full_lockless - Check if the pipe is full without the pipe lock
+ * @pipe: the pipe
+ *
+ * See pipe_is_empty_lockless().
+ */
+static inline bool pipe_is_full_lockless(const struct pipe_inode_info *pipe)
+{
+	union pipe_index idx = { .head_tail = READ_ONCE(pipe->head_tail) };
+
+	return pipe_full(idx.head, idx.tail, READ_ONCE(pipe->max_usage));
+}
+
 /**
  * pipe_buf_usage - Return how many pipe buffers are in use
  * @pipe: the pipe

-- 
2.53.0

