Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621639;
	b=SPg1QBkdgF0L/OYLuUjDH8x3p75tIWJu8ng4798HSYwbMCS/PO/vn8kTcw4W3fKjdHCs
	 /jdJupKLLK+XZTmTThT6qq/eX2fnwBJYpiuG90C5AgfpncJL3t4ka0VglUFcrW9jvWuq6
	 k4BHELGrdjxvr/sVsVvvhd71oNnaVZpu0ri2+u5z913KvA2F29Wwj8h3m+duBgcxX8dDN
	 jsrEkg0eN5CD48TksK0ExxJ1IxMYbsuBRqxxYZSiuGqENHTmCCaY/amiHKFHRdhDSde51
	 gCNed55h4xXktijqSZmcNYeDz2es++WKEPQqngzsm4LkSGrV+ZWs3S/vuviaoY1UvYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621639;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=H1a9n2P5mO+0v8Tztk7oKzHwMSL4hLS4YK8tiAq2ISo=;
	b=KJFNMAKCSxCCzVGAVRaO5+Q7d3oxD3Fo5Ljv4Xx2FLqL1LFhgNAue1OYvwAPBUzeKwWB
	 6X5+5fhsVeNTSqbofhhBN73HGT1Z9aRvRNeMuM7n/6HBn/DQRKWl3ViXSbguQIT6M3W1J
	 hWDXJrwXijiuuk9+r1AHC+zwAVcMrvb7Bec3tuXijfgvNGKuwYxBekV1yVC8r5o6x+YXa
	 07DWJz+gutDNDEPhgw7R5iPT+tPmQn3m9E2xEQzSSosh5by7Mme6xPPvba3Jq5Iqf36Oj
	 1QbMBy1jJZIaJfLp1+1KMSodsDV9yBAqhSvHnJvI9IdUum24J6pK9obZuib1tf1cLpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WrPGvDlI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 489A3606A69D;
	Fri, 18 Dec 2026 19:20:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WrPGvDlI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3BDE1F000DA;
	Fri, 18 Dec 2026 19:20:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621638;
	bh=H1a9n2P5mO+0v8Tztk7oKzHwMSL4hLS4YK8tiAq2ISo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=WrPGvDlIQWuvv+IB2A/t7A6gY3OdRqTEvhzfcn581YIZKl1Tu8BQCbX/F+tsslapB
	 mn2SqK1IUo6fKZx3Pp9XFkOt4i59ympEAam4KJ1u2gxvUxBfCLURTgmBxQ2lGF2LSh
	 r/BPwU+zkrOnFgNHonJTCRxY45UvQbsd/0rEjcjq7G8sMM7yoJSoNjWqW0eExZH/T1
	 xeTSGJSVofoPuEJZWE/5WxF1/x2XmZIxQ6D7/TDlDF3k2QcK5xSc6K832fFO31K5Do
	 PVlAS613nXqX47lOINXnj85vKrA2SzRyEeRovQEQeey8iPUwZy2z9zKJH8R7x3DVb7
	 NRZ3lpBkWTpjQ==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:16 +0100
Subject: [PATCH RFC 18/83] splice: add helpers for the private pipe of a
 task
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-18-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3243; i=brauner@kernel.org;
 h=from:subject:message-id; bh=tv1KZRW7d66XhGwoJA+lNCvFW+u4LwU2GJLreUc9az8=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYa6Us9SXmMzv3U3VQ+thFR9E9NqPRF3wc4s2
 /CMU0vFgd6JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGugAKCRCOsFbVPuyx
 LZ7xD/9JzRFcs8JrNKpYMu0OWhPjMUkkAs2+Kjk7hFy6fxFlGluky9q1zj5Ev450CkEoNzjPXbM
 8SdkNad9VLuaTn1jaV98Yb/8ZgnIERp+xf9JojAxAHxdpVAqBH7txZK1RJwfodcgnnl99njSnLD
 4ulhGxN1YKaw4bGN/SsvT9BvARL/DrUnK/+Lqdla0cB2vCWIIHDO3IshjGz9MQCrqJ6swwAJvXJ
 0ozKq7nqdtYUOjooAFR8qMSDvKdaNAlIpRPh9UYYki4bv/UNFFqfJHjFlSDm6uVUixqWEfq7DJf
 vVAyeLUesDjSiZzl3af+eYbxVJIX0RttycULSPZ6557V2Fti5Z2DH0aK8G95TQajeRckeAAs2au
 ZaKiIEGuzyqFhhbvWbrsbLa61uT24q1bxmnlL4P1AWWospPwUAaG0GbhmR8hd4nlfg5wr67VApC
 U61RJhpKQkQXxp1AjrUly+1i7yfcGDFaTv3c2+VY2LQj9AD+S/2xn8xXJcetEgljUmsmgPbYt9s
 ChxdgP7u77gh9dqxtC/JHy+XsNiy+7p0jaNJuAw3mhhvv/NKUlo4NwotwSfNrc2DyVixNp4Smzo
 v+rs/Iasglhc/7HpFYHjoICm/M/YqOdk/OxYwQ9H/8aS12CVONGUfgpgzJ3TlPX2yTf2CYMjgxv
 GRg3AEoRS4oUyEw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Split out getting the private pipe of a task and dropping what an
incomplete transfer left in it from splice_direct_to_actor() so we can
use both for splice() into a pipe in later patches.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/splice.c | 66 ++++++++++++++++++++++++++++++++++++++++---------------------
 1 file changed, 44 insertions(+), 22 deletions(-)

diff --git a/fs/splice.c b/fs/splice.c
index 104573339537..4acca4516b95 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -910,6 +910,45 @@ ssize_t vfs_splice_read(struct file *in, loff_t *ppos,
 }
 EXPORT_SYMBOL_GPL(vfs_splice_read);
 
+/*
+ * The pipe that is cached in the process for splicing without an explicit
+ * pipe. It is allocated on first use and lives as long as the process.
+ */
+static struct pipe_inode_info *splice_private_pipe(void)
+{
+	struct pipe_inode_info *pipe = current->splice_pipe;
+
+	if (likely(pipe))
+		return pipe;
+
+	pipe = alloc_pipe_info();
+	if (!pipe)
+		return NULL;
+
+	/*
+	 * We don't have an immediate reader, but we'll read the stuff
+	 * out of the pipe right after the splice_to_pipe(). So set
+	 * PIPE_READERS appropriately.
+	 */
+	pipe->readers = 1;
+
+	current->splice_pipe = pipe;
+	return pipe;
+}
+
+/* Release whatever an incomplete transfer left in the private pipe. */
+static void splice_private_pipe_reset(struct pipe_inode_info *pipe)
+{
+	unsigned int i;
+
+	for (i = 0; i < pipe->ring_size; i++) {
+		struct pipe_buffer *buf = &pipe->bufs[i];
+
+		if (buf->ops)
+			pipe_buf_release(pipe, buf);
+	}
+}
+
 /*
  * This is a special case helper to splice directly between two
  * points, without requiring an explicit pipe. Internally an allocated
@@ -922,7 +961,7 @@ static ssize_t splice_direct_to_actor(struct file *in, struct splice_desc *sd,
 	struct pipe_inode_info *pipe;
 	ssize_t ret, bytes;
 	size_t len;
-	int i, flags, more;
+	int flags, more;
 
 	/*
 	 * We require the input to be seekable, as we don't want to randomly
@@ -936,21 +975,9 @@ static ssize_t splice_direct_to_actor(struct file *in, struct splice_desc *sd,
 	 * neither in nor out is a pipe, setup an internal pipe attached to
 	 * 'out' and transfer the wanted data from 'in' to 'out' through that
 	 */
-	pipe = current->splice_pipe;
-	if (unlikely(!pipe)) {
-		pipe = alloc_pipe_info();
-		if (!pipe)
-			return -ENOMEM;
-
-		/*
-		 * We don't have an immediate reader, but we'll read the stuff
-		 * out of the pipe right after the splice_to_pipe(). So set
-		 * PIPE_READERS appropriately.
-		 */
-		pipe->readers = 1;
-
-		current->splice_pipe = pipe;
-	}
+	pipe = splice_private_pipe();
+	if (unlikely(!pipe))
+		return -ENOMEM;
 
 	/*
 	 * Do the splice.
@@ -1029,12 +1056,7 @@ static ssize_t splice_direct_to_actor(struct file *in, struct splice_desc *sd,
 	 * If we did an incomplete transfer we must release
 	 * the pipe buffers in question:
 	 */
-	for (i = 0; i < pipe->ring_size; i++) {
-		struct pipe_buffer *buf = &pipe->bufs[i];
-
-		if (buf->ops)
-			pipe_buf_release(pipe, buf);
-	}
+	splice_private_pipe_reset(pipe);
 
 	if (!bytes)
 		bytes = ret;

-- 
2.53.0

