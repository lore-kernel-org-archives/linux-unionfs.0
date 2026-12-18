Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621596;
	b=d5upjjcKfNhX+2PMTGs4aKE15nzhCmsJeQYEo/A0C3NnbK4G4WfQth27wFxOs5q5qk6T
	 XA2jmtFiHwGmmlBdx73E3z12CJU2Ko1ib9BiR/fipFTKb4qedobbQaBMWlEcJj3MOEQ3n
	 XwqMxcK4Citigt1FXtoeeVjd8ddgUE7WJY1+/6jZgDF73S5tWiOICGkn41q84Y7lHs62V
	 JY79cRcZjpVO8Mlm5m6n438Snwc1d0nfHZjTnS2gQNZLOyiuOgO2Wdgl1bGnISFZtLYaE
	 b8O4RAcsSUEYTXFT8H1J34M04mKMp27aBuvXF8QrUJ32W3vPVcyc6T0pGC4baZoQLfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621596;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=jtISghKPy6dErKL5rKAK4PctBKiI1TiZUVHSNxtzc9s=;
	b=FEhhmrh5yIh7XOnX2AEfqwdw9W1tMJ5W+tRaWLGxuzfwOv2Gcn5u5zZXd8HgpAG+MMWa
	 GF3tuYbpUOTRtMDO9OXml6TFygEF4ODWPRSaMCsNeED99XLpfhCFCNUWADG+Sg39IOQh1
	 tEC69eqw7PsANl9EGY694gpQ5VqMHw+O7EPgufnNR5pIyHU9mHCo4JrhitF9pnwY8dZdz
	 +MDLJrG0vHt80JZcKFiBtHD7mO4N1JHlnq+8kkqThhuaOd7tq1odIURxzsc3996kvufWf
	 XLSVMwtYcqKVCTNUym/4W0khYb9DbQJD7h3NrT0SqeOqIDzDAnbk9z0lNRG7Cuw1qUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jZHsRoiZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 231C8606A33A;
	Fri, 18 Dec 2026 19:19:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jZHsRoiZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A9A21F000DB;
	Fri, 18 Dec 2026 19:19:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621596;
	bh=jtISghKPy6dErKL5rKAK4PctBKiI1TiZUVHSNxtzc9s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=jZHsRoiZQg19otfAwaZweJkB/JofqhJa3Qal+07RlWXJ1IP0WEaiw0LLZA4hZVMR9
	 59oDOXXSeZghvWJKmVvV0fXS06q/dIbvc4DTLcP+Mx8y9zvk/Q2/WYX21VSHZyW7YP
	 r5YmwwqZFggc9bp0bkZvSSzjccTBdrFlMDqDN8wWBazItGKMHhpP+u8Pugk33Fubid
	 t5JtHWC4UUsSczFE/yBFaxsersYynhkxURc6Htsl4YbTjJYXi+3gT0Md924HknN7+H
	 o/kEtbKgBbcPskqKP+69YpfzgLNn9KD6BmBXzItYUGq1pUUIvRr/p9cmH+U2GkGJ6g
	 pc0EW3YKpQHUw==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:07 +0100
Subject: [PATCH RFC 09/83] virtio_console: don't wait for the host with the
 pipe locked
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-9-363587629cf2@kernel.org>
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
 "Christian Brauner (Amutable)" <brauner@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=1692; i=brauner@kernel.org;
 h=from:subject:message-id; bh=dOaHQeYxQmkXcQQ+T9TIYS6I1SQkNQBi0PHVQHqU2RE=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYasQilM6OpnnItlU1KgnIBOKEeSL3O7OiihU
 BNuM6HS2oGJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGrAAKCRCOsFbVPuyx
 LbHKD/kBWyEjMe/+qhOOA37DHi7m8hAFMN5c2TuXpLEIOh6PgGrY6VTf+H4DkKDtd5SPbejMDLZ
 eBw0dSlBsW/bjVd9cmGb1icQN42Z+SqDB2u9Nv+OdkTKpqbAsvJ97PqE0tdz16VM5BPCxncKKMe
 F/6HjMZgITPBir0eRTkIV4DoeD+/CZWBuniM2sGhvieYBTTVoDXtU+o+zIN79oFZ3cJ94mxhi0U
 4TV1K1fMzN9bP4uOCP/nanuV+bADg9g2GMoTRts9fG5VlmcAk9jdSXXk0UGkaewpO7+07mJjoK9
 fzll5Qr9qePCauCf8E80r5F1dq8wBALTYc2R/w0ErkTU8kw0abUBwdpxBqqKqCOu6qbGmRmI5FN
 YJ997/zE2J3D4tr7f2EnPphOUmOSWmrP6u4HpztYMfdCkzYS0Vun5Xty/ZkCS4KmXS8GEOhJdEs
 Y7Pj4BWz+u1V0fWmwkIaaHjfHWI4cftlBR4q9p8VYfydvGlmBM2igoJnNsQ2oT2hQUq42xnSw43
 G2ufeHU6Joyee3W3I2ekkfJHRW+3KovW31QN11p6wrw6wXPi10FpfdLVqQMEa4u0gwmdua5ktNJ
 37Hp9SbNdulcbwV0b9weMlOn8QghYipcr6O5H89Q6vRVk3/SQ6egQzXUBbHEE2LJav8EDL+xg+9
 on72hF61rq7mOMg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

port_fops_splice_write() takes the pipe lock and then waits for the port
to become writable. If the host doesn't read from the port that takes
forever and so does everything else that wants the pipe. Reads, writes,
opens of a fifo and even close() all sleep on the pipe lock and none of
them can be killed.

Wait for the port first and only then take the pipe lock. The pipe may
have been emptied in the meantime so check again. Other writers could
always fill the port between the wait and the write so nothing changes
there.

Fixes: eb5e89fc70bb ("virtio/console: Add splice_write support")
Cc: stable@vger.kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 drivers/char/virtio_console.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/char/virtio_console.c b/drivers/char/virtio_console.c
index 69046ae583ba..36588f8cefd8 100644
--- a/drivers/char/virtio_console.c
+++ b/drivers/char/virtio_console.c
@@ -944,13 +944,21 @@ static ssize_t port_fops_splice_write(struct pipe_inode_info *pipe,
 	if (is_rproc_serial(port->out_vq->vdev))
 		return -EINVAL;
 
-	pipe_lock(pipe);
-	ret = 0;
-	if (pipe_is_empty(pipe))
-		goto error_out;
+	/* This is speculative and checked again with the pipe locked. */
+	if (pipe_is_empty_lockless(pipe))
+		return 0;
 
+	/*
+	 * The host may never make space. Don't wait for it with the pipe
+	 * locked.
+	 */
 	ret = wait_port_writable(port, filp->f_flags & O_NONBLOCK);
 	if (ret < 0)
+		return ret;
+
+	pipe_lock(pipe);
+	ret = 0;
+	if (pipe_is_empty(pipe))
 		goto error_out;
 
 	occupancy = pipe_buf_usage(pipe);

-- 
2.53.0

