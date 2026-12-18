Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621606;
	b=YgFsotQbt9FMYV/DmeGAZNapxsxdBQ47I93d1gQ5TeQUDcfdc1uk7oaaTb/5bGSZibWT
	 HXTWSXyulRtRLCga3ZhScWSACJ8l8TqjaCPtnmCzzjP/KMvJdV4tk6GEvKBNzKtsL52iw
	 fy4hFQzHM7Y+ER/Z3Jykebxdc7P2oYz5022aTd/pSiogO8/Pth0SflJ92JesHhPzZgPxZ
	 jpmjdBizMtFSMlZnc1aj5hICBnyifDTeir5e3I3k1Bfm1jxhjNjVyZL1vayVZhLNqVchs
	 m6O1IDtbk4qmCmVIkoad3B9n046m/x0FK+tn30135Qi68rVExTMFt2ykIDGykrQIdYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621606;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Z7D/kBs5obctzmXpYbykLFAc+4a0HFCwyQJVE2tD1xA=;
	b=jl5ViYcdoSQ1S7nt5Zl56aydQPJk4K1WfVdPtilQzAb20+KknckMqCafbfcNzWPh/FX6
	 Y4WdCPSBriaFX3rHdjnccpCvlmDw2G10WJh0/OWjW1HNrdUNgq5hl5IasH4fHk0kFiIFh
	 TC+p6fJ1R7tnm0rw/F5vuMdDvtE0Wy+KIN+WrdR8iHxynaqFaI4BDfBqdlLAjlh/UuV3R
	 JkRUhcKdBnMCutC0Xt+VXbC/uQPnXH3RvOqQA5WZPpEjr+jHcj5dLGnPmzIDC1RmGkaIi
	 CWRFdxDKWJ3mLo9d3vYWdgNbDoH8vzL2obOqEzO+JpC4pfENNuqvpo1lMTZjOo0CaTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KWWaqjOG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27BED606A6BD;
	Fri, 18 Dec 2026 19:20:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KWWaqjOG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A01B1F000D9;
	Fri, 18 Dec 2026 19:20:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621605;
	bh=Z7D/kBs5obctzmXpYbykLFAc+4a0HFCwyQJVE2tD1xA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=KWWaqjOG+a/2I6FebSK6FWQMdS9B/KOb94FQDTudTCmOysF+Y76stw66I3uHmrfxP
	 NoRySRFcUaEEdBJwNX7aZnxHY9OA/xS8bljTdHBd71bpQffiYWVAyvPWdjGuIFIIjQ
	 QZMTBiKvRqu1BKLyr4bMQd5dcyyaO0LDQJm042vr88b7S/qdNqksdck10DUeeL5gJr
	 /T00Zp8QZysoV22DN3GDvkQBWsTY+fZW+lOSLRGNofOgprcUFVoGWxz4vBWswtuvt4
	 Xqsfj12+aKUX6PdJ3A/e5600jT3Dky1LIkLRJSusaO2jS2oO9Oq4MjGgM/jLf9evpt
	 RvaAByQkkp/aA==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:09 +0100
Subject: [PATCH RFC 11/83] splice: use splice_from_pipe_next() in
 splice_to_socket()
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-11-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3442; i=brauner@kernel.org;
 h=from:subject:message-id; bh=5f48E+qz3LViV5HBObBq8MlmcACAnyu5A7+svQXcczM=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYavpVcpFJoV6BN8x8HgMNE9lhQj+z9odePM8
 OrzYy4uE2GJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGrwAKCRCOsFbVPuyx
 LX7eD/0czWD28H6zAarUIjPoCrEOPSpXRSTkhfC6WzuR0pTGrdd9lTuL+/lFw0n1hM6vJ361p22
 vIxzyjNb1jLJMbqXekaOtYau47EWGfgVQaSBY/eGEGxo+R1Fw9Pe2KzH40vO2RECWyE9SbogoE9
 YpGttk/jL/TuTqIfnBkPd3B8rl0u4edVUgIZBYp84X9WbFJRxFHl67lxmlcUuh035CC5BsGD0ad
 Di2QTfXjuN6vhFbtyPhojsx7rVfGe0IAUJnQ0LFVWvfH+aRrBLafwHo7+wqaK7KnCsPCVu+StTZ
 l7Y5lwWie6kEqcFxYGUaAyBWyZT6Il2JyGCP8S8Yq3J8DnT7HjKSgoGs0aQ8l9McbLxIngcm17p
 NC2RNFZTCiQPFiUta3wnfpE3W84ILGHDZGmUkeGyCLpMONKV6MDXP3Vq2k2JKrVLkbqvQPmVq3x
 CuesQqnyjM0/yTyrYZh18WQJPXogFVWqECNMWQvsLFLDFKrnLqScv9QTw+XrJo35myd5xY7d4OP
 lgfmXbO2CmStVSEZJvh+cNvobWufhe7nHEfewnDwubWSHg0UJkbz0uuJQK0UloLw6E6zfmJUniP
 MmKj75FvA/kSJNJ2uHOHlhG16YNA26IZPmJHV7Y2E+f95fhWervb/ZQQyzRcqHNNY3YoqnAarXj
 Ih0GAjNnRB8UJnw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

splice_to_socket() has its own copy of the loop that waits for data in
the pipe. Both check the same things in the same order: a signal,
whether the pipe still has writers, whether something was spliced
already, SPLICE_F_NONBLOCK and whether the writers need to be woken. So
let splice_to_socket() call splice_from_pipe_next() and keep its state
in a struct splice_desc like iter_file_splice_write() does. Later
patches change how a splice waits for data and where it ends. This way
we only have to do that in one place.

Note that splice_from_pipe_next() releases a buffer at the tail that has
no data in it while splice_to_socket() skipped it. Nothing puts such a
buffer into a pipe anymore. If a pipe held nothing else
splice_to_socket() returned -ERESTARTSYS without a signal pending.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/splice.c | 57 +++++++++++++++------------------------------------------
 1 file changed, 15 insertions(+), 42 deletions(-)

diff --git a/fs/splice.c b/fs/splice.c
index 23cee9545e28..fd21231193f1 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -722,51 +722,26 @@ EXPORT_SYMBOL(iter_file_splice_write);
 ssize_t splice_to_socket(struct pipe_inode_info *pipe, struct file *out,
 			 loff_t *ppos, size_t len, unsigned int flags)
 {
+	struct splice_desc sd = {
+		.total_len = len,
+		.flags = flags,
+	};
 	struct socket *sock = sock_from_file(out);
 	struct bio_vec bvec[16];
 	struct msghdr msg = {};
 	ssize_t ret = 0;
-	size_t spliced = 0;
-	bool need_wakeup = false;
 
 	pipe_lock(pipe);
 
-	while (len > 0) {
+	splice_from_pipe_begin(&sd);
+	while (sd.total_len) {
 		unsigned int head, tail, bc = 0;
-		size_t remain = len;
+		size_t remain = sd.total_len;
 
-		/*
-		 * Check for signal early to make process killable when there
-		 * are always buffers available
-		 */
-		ret = -ERESTARTSYS;
-		if (signal_pending(current))
+		ret = splice_from_pipe_next(pipe, &sd);
+		if (ret <= 0)
 			break;
 
-		while (pipe_is_empty(pipe)) {
-			ret = 0;
-			if (!pipe->writers)
-				goto out;
-
-			if (spliced)
-				goto out;
-
-			ret = -EAGAIN;
-			if (flags & SPLICE_F_NONBLOCK)
-				goto out;
-
-			ret = -ERESTARTSYS;
-			if (signal_pending(current))
-				goto out;
-
-			if (need_wakeup) {
-				wakeup_pipe_writers(pipe);
-				need_wakeup = false;
-			}
-
-			pipe_wait_readable(pipe);
-		}
-
 		head = pipe->head;
 		tail = pipe->tail;
 
@@ -807,13 +782,13 @@ ssize_t splice_to_socket(struct pipe_inode_info *pipe, struct file *out,
 			msg.msg_flags |= MSG_DONTWAIT;
 
 		iov_iter_bvec(&msg.msg_iter, ITER_SOURCE, bvec, bc,
-			      len - remain);
+			      sd.total_len - remain);
 		ret = sock_sendmsg(sock, &msg);
 		if (ret <= 0)
 			break;
 
-		spliced += ret;
-		len -= ret;
+		sd.num_spliced += ret;
+		sd.total_len -= ret;
 		tail = pipe->tail;
 		while (ret > 0) {
 			struct pipe_buffer *buf = pipe_buf(pipe, tail);
@@ -832,15 +807,13 @@ ssize_t splice_to_socket(struct pipe_inode_info *pipe, struct file *out,
 		if (tail != pipe->tail) {
 			pipe->tail = tail;
 			if (pipe->files)
-				need_wakeup = true;
+				sd.need_wakeup = true;
 		}
 	}
 
-out:
 	pipe_unlock(pipe);
-	if (need_wakeup)
-		wakeup_pipe_writers(pipe);
-	return spliced ?: ret;
+	splice_from_pipe_end(pipe, &sd);
+	return sd.num_spliced ?: ret;
 }
 #endif
 

-- 
2.53.0

