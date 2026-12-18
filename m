Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621844;
	b=AU1AqP8Hd4PcuGzE5bnDtBh0LMNKycOgKGETxbWWMLsHDT24EAQmwDo5XRbSAjzP12Sf
	 ivorUmDtuMHpEfJBmAk2qddWPyE65JlebK/0Nniw654xZJ9fYUc2ra6JO1arXQtFsvIzj
	 288wD0ED+LzUSEaRmSAuV4vOpihq6zt9k1CD36dI80Hx2yXzfyqAuwUWlitXrZKeBKOg7
	 zz+0Z34wweAglGaekY2bOcYneRsrFaGxJ9Yxqb1MSuFBSXyFH/O9NYMDTZiOkuXnTW6Rw
	 fyAK7fe5oZmrW5A8r/ZHaHy43r0ZZjhv3HWrYjsmenl95OG6cMUc1GXBFWjuAqzBL5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621844;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=1PNeTKEGawwhyxAYOnlRfgBJ10mYoeSFzUAbC9stqFY=;
	b=zRowcFxgtBnCrWzhmbgGV3tfojYVM06oi+VEl0fmIbjkvHr8ne0qP0CRQL+5o1cxoUF1
	 i7IiWoyYwy/RTQh1wvry/JhRI2Wb072PmWztnjo4zjqMq+RVR7fdljAp8g07Bhjyf69Xr
	 hawCRmJ4Xfa1aePlXMWnTrYuV8g/PK1SxRCxRforx4uaz44V+bs6VBKvhD6jkPiJflDLI
	 LQF13VI5v7arVZT6ZVm/xE770sAH0fnWEs0awr0NZiGQtzTkR6CdRuXqL6eRXQZzoFRTE
	 qG4Wwk0XCP9dPmwIENxmcLBIrzp4k5e+geJaif3cKLsrQZs0HaXK+HxdJZh7jVI7VMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="V/Sdikgl";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8918D606B26E;
	Fri, 18 Dec 2026 19:24:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V/Sdikgl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2F851F000D9;
	Fri, 18 Dec 2026 19:23:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621844;
	bh=1PNeTKEGawwhyxAYOnlRfgBJ10mYoeSFzUAbC9stqFY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=V/SdikglnYUR7vg6W9xOu8e8xIaNudLRcCLYLtjzjMa47dsdj0tK4Z2Tk67r4WlGB
	 BYuDaTyB70twVFTdutPDKrZBp/0zGQZJdpBmzlGPK1OVtNmjTD2o4Bg0b43GPVxDZo
	 opHBzy3oFvowTEYBSnX6K/rpl3upXbS4FIAd7tk0QdL8SFZr0fBZPzVwEwZtLmbMSR
	 UBiIDKQJlwRgRLh4lGHy6tuf0sId4k2ML1Wa6BRmbquJej1zjg0gvMPEguSW3uBLhQ
	 oZenv94feF5poA4HMyHq3J+TlVWnL56lTmtHO9RYOCo5bIP5CYu/XBcJmpdL8QS1d6
	 NXPm9v1KI55jw==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:59 +0100
Subject: [PATCH RFC 61/83] virtio_console: allocate before the pipe is
 locked in splice_write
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-61-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3166; i=brauner@kernel.org;
 h=from:subject:message-id; bh=vkYNwX57C8uW/49jMInBAuaqpW1ML1qC31/63zXLOdA=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYcAbT9rhjHe6Qec/ZSuNzcFL6jcPH5f3Xy/I
 KkHrfw9+kyJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWHAAAKCRCOsFbVPuyx
 LYZLEADI2d88x76dOQFbMd8FOonjNZyV7YWbB3yej/hT17ot2kAP0FKFDAjeJxUdIiNDOTHtdkb
 WJuGakb7KGiKeLIfII/93IiiH7mzy0MUcxnkzxl4qzLnKJuc5pJ5x6JP0cxBxuKKx4DmHnX/ep9
 mtz0M00kiYqEOl1hYPUaj7iJIndc7nPdhHQMANnBA02T9R1tZWhmjYVfjK08czfuiLYGvoGBLkV
 D/WQ/dnPzQrhxupRTfq6+ai8eTSjCrS5NMimbQQZW/hWN3141MtsEefxJ5tjJcm9cRo9fcoJnlk
 W4DXWfLqKFWgNGdhQIF4+5Ja/fsNILTTb6QrAGJkhAGa2UvqvYnDkHtrqkD2CQecn7lm3H2fAPE
 VBrShEXqpTkx+rkQ5rFTEl2inmfo8O9gStdCId3j49xUr1Gj8WXkfxY+taqq413VcM1Fi0mlB5U
 eR+LTRUhvfJ+1gACPVOnaoi19Y7LPBCHNkSTU5g1j9QFyuiwCIXWND/PweNQVLaMVg9+vlIS/QR
 +me1zJSz9XKjMkSUD/2nSeyzKjXIz5tRiEddXyzAXgSCm0//zDAHIStmDwUC5vxOZOebiIGW0NI
 oEO41joDB237UKSFGtjJeeX8GTTqR0LD/ZiLwjo90KNUkYqtj8X/nMQorqcUoeZ7g6zFuOiwwfm
 uFfo67vzEhcjGug==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

port_fops_splice_write() allocates its port_buffer and a page for each
pipe buffer with the pipe locked. The pages are allocated in
pipe_to_sg() which runs under __splice_from_pipe(). Allocate both
beforehand for the buffers that are in the pipe at that point and let
pipe_to_sg() use the pages that are already in the scatterlist. If more
buffers showed up in the meantime the splice doesn't take all of them
which it may do anyway. The pages that weren't used are freed once the
pipe lock is dropped.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 drivers/char/virtio_console.c | 58 ++++++++++++++++++++++++++-----------------
 1 file changed, 35 insertions(+), 23 deletions(-)

diff --git a/drivers/char/virtio_console.c b/drivers/char/virtio_console.c
index 36588f8cefd8..20a5d309d897 100644
--- a/drivers/char/virtio_console.c
+++ b/drivers/char/virtio_console.c
@@ -897,9 +897,8 @@ static int pipe_to_sg(struct pipe_inode_info *pipe, struct pipe_buffer *buf,
 	if (sgl->n == sgl->size)
 		return 0;
 
-	page = alloc_page(GFP_KERNEL);
-	if (!page)
-		return -ENOMEM;
+	/* Allocated before the pipe was locked. */
+	page = sg_page(&sgl->sg[sgl->n]);
 
 	offset = sd->pos & ~PAGE_MASK;
 
@@ -933,7 +932,7 @@ static ssize_t port_fops_splice_write(struct pipe_inode_info *pipe,
 		.pos = *ppos,
 		.u.data = &sgl,
 	};
-	unsigned int occupancy;
+	unsigned int occupancy, n;
 
 	/*
 	 * Rproc_serial does not yet support splice. To support splice
@@ -956,36 +955,49 @@ static ssize_t port_fops_splice_write(struct pipe_inode_info *pipe,
 	if (ret < 0)
 		return ret;
 
-	pipe_lock(pipe);
-	ret = 0;
-	if (pipe_is_empty(pipe))
-		goto error_out;
-
-	occupancy = pipe_buf_usage(pipe);
+	/*
+	 * Allocate a page for each buffer that is in the pipe now, without the
+	 * pipe lock.
+	 */
+	occupancy = pipe_buf_usage_lockless(pipe);
+	if (!occupancy)
+		return 0;
 	buf = alloc_buf(port->portdev->vdev, 0, occupancy, GFP_KERNEL);
+	if (!buf)
+		return -ENOMEM;
+	sg_init_table(buf->sg, occupancy);
+	for (n = 0; n < occupancy; n++) {
+		struct page *page = alloc_page(GFP_KERNEL);
 
-	if (!buf) {
+		if (!page)
+			break;
+		sg_set_page(&buf->sg[n], page, 0, 0);
+	}
+	if (!n) {
 		ret = -ENOMEM;
-		goto error_out;
+		goto out_free;
 	}
 
 	sgl.n = 0;
 	sgl.len = 0;
-	sgl.size = occupancy;
+	sgl.size = n;
 	sgl.sg = buf->sg;
-	sg_init_table(sgl.sg, sgl.size);
-	ret = __splice_from_pipe(pipe, &sd, pipe_to_sg);
-	pipe_unlock(pipe);
 
-	if (likely(ret > 0))
-		ret = __send_to_port(port, buf->sg, sgl.n, sgl.len, buf, true);
-	else
-		free_buf(buf, true);
+	pipe_lock(pipe);
+	if (!pipe_is_empty(pipe))
+		ret = __splice_from_pipe(pipe, &sd, pipe_to_sg);
+	pipe_unlock(pipe);
 
-	return ret;
+	/* The pages it didn't need. */
+	for (n = sgl.n; n < sgl.size; n++) {
+		put_page(sg_page(&buf->sg[n]));
+		sg_assign_page(&buf->sg[n], NULL);
+	}
 
-error_out:
-	pipe_unlock(pipe);
+	if (likely(ret > 0))
+		return __send_to_port(port, buf->sg, sgl.n, sgl.len, buf, true);
+out_free:
+	free_buf(buf, true);
 	return ret;
 }
 

-- 
2.53.0

