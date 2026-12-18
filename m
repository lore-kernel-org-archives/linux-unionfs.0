Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621681;
	b=I6Vh7esB98XPnTQGghaNA3HpkvinhMpjBo7YWiKelSSk1gQ99iVfGW2DI8xPYr8i2i7i
	 2p/7xrq7yw80Cm5UpfFvjykryizoEjl0q42n477DEP8/mT9Tm70jnVIJlKYNub83WEBDU
	 UZOFkcXGqQo9rbu1ASzgW4R8vCtc6Ih/Tn4T8FSkcQGNzNK2c8gHDHwKcAaljzO7pYlO+
	 0v0+D+jMEDv4ycswa009VPCTwzRhyW1EpmmRK0oE2PHGr2Yb9p+zaLlpciRLocVclLmAK
	 hXi4YQUgIYa//+fDAlN41bei8PCkKDKNDCXCeHxLRTtweZ6Kxh/aySo+7RHzFSClpuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621681;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=fivIcGilDb9Oj1d+CUgPSWYQlGn1crsrYU3cEvotnEk=;
	b=0M33oCQ1DnrwhW9B/Ws9GAfUvSRnP6xFLZwP7SkFsDHOc+ws6r3exeAUfxJ5hvaWmQiC
	 qMLjzlVfsYh1isLtDEXkAb4Gjxlxp/WseNPdGcO5YGaoqOIq+7/FFu++tRxTz5cXV1+BS
	 B9+U5wkpwb1y0O6KpE2r0VutTvS2NOx3DEOweOXz2Wr2mcJtSF2fJoFpQ8tGM146x6fQF
	 VHR/WbEsU/x/SbUQkYJ1DBqS8hF9xSxTWXaKWJV6+ARBtM2HhXryBYS0z7q8OeMG9bXfz
	 epd59TgkY9OMEQqMeGsYp1fuDIutcM/Osjvz0193xOTCDl1WGaFm1eRpkYcJbJaMSgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Lj94qjI/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D74E5606B27A;
	Fri, 18 Dec 2026 19:21:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lj94qjI/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E09C1F000DB;
	Fri, 18 Dec 2026 19:21:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621681;
	bh=fivIcGilDb9Oj1d+CUgPSWYQlGn1crsrYU3cEvotnEk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Lj94qjI/exEp2h1XqiHbk+jB6uZjitoeCALLY0Qgz1EnaIamBzAFLzcIgOC/RwN/B
	 xCXY4BqsV+v6PhjCtIRZ/mTMk/wuICkmiYRKh2qpUBHeLtCWq+CHEB2EEhDg5aak+r
	 QosfF5+lg6yl1jTeGfwgePoMqxRkGafsamqLJ3RxMeAPj7vEq+yGlBelfshXF7bn7x
	 jzP+hlXSHCN0mQ825i+rKFDjX2/q8RGHpEM7xoC9NxtG7toeEX2HA+YBTFyDX1HpzE
	 S33I3YwhQaqXgiZSUVJOSzNUd5nuFKTBO2b0zB6fp2xNB/tRE4pONQxe21vwZnrne2
	 qbwchpS9lN7YA==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:25 +0100
Subject: [PATCH RFC 27/83] pipe: keep head and tail when the ring is
 resized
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-27-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2025; i=brauner@kernel.org;
 h=from:subject:message-id; bh=xBAb77Mhi2/8tVjKE5FsrW/cVqBuBxf2FjuCI379uoE=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYbJcGt/6gbhErlDLcQ8Wnb/8kPYjBwkinMbV
 oRMXou4EU+JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGyQAKCRCOsFbVPuyx
 Lc4eEADZwrliJkZ4WYEDPkhHVwtKE3WAa2xjd6GPXrhH2COs59fniVEfF/XqaSPaJVPlNNil3g1
 hcYcBZmn5jvtUUROyRupJqrGUYKZDo2pYwC2ca5dCKmYOOPtRl0FukgGP4F4Es3l2Cod3FtBrLa
 SMAHhsVazv6aMg+2p/hqiEtk6t/BsZDlLR/GURmaGqh5EGTdg+f01YJf7hByyLtM0p3lWoArGhw
 b0giKRYRlXMKV5jc4lS7E1ULchUBeZx8V5FxqSz6ZX/1POlID9fLKBRGWG+LHPG48kRXlFcCUyQ
 +Zv6NmGjZA8btMyufDxaf43KbenmrDkOPSr26oGwaTgEEvpn6eAnGGtcmIpIa90b1sJ+DOAh0sN
 OdOXDtErGtvobnHJmRUr1pka96JmtfflpBd22jg5QskwkReXhJ9JOqG658lwErwqtXDIKRs32x1
 ObGUnqtHKOuD0tTvBl0KdP4m98WrM23dOQ1OyLnLgvLZsqxvUQNfoZIVXgqt+p674QaxeblJjRb
 J4DXMd9nzwIw6hw5RZqaIH6hzJ4YmayPE3mhn0lLXPTUVndLhBv70EO3WqTZ7z2eldh/xQjOdkk
 VyqUsUdieHNeNNbP+yXsOG/kAOl8c1I6WTI0QCIcpvjBVQoPtlZPFgz260xpf/pDRoAZ8QxDyBN
 ZxwQYW/0h3pUWFA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

pipe_resize_ring() copies the buffers to the start of the new ring and
sets the tail to zero and the head to the number of buffers. So the
index of a buffer changes when the ring is resized.

Instead, give each buffer the slot that its index has in the new ring
and leave head and tail alone. They only count up now. So an index that
a task remembers while the pipe isn't locked still means the same place
in the pipe after a resize. This will allow a consumer that drops the
pipe lock to remember where the pipe ended when it started to take
buffers out of it.

Nothing changes for userspace.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c | 27 +++------------------------
 1 file changed, 3 insertions(+), 24 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index f6b5a4f820e3..9ca7fc233484 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -1412,36 +1412,15 @@ int pipe_resize_ring(struct pipe_inode_info *pipe, unsigned int nr_slots)
 		return -EBUSY;
 	}
 
-	/*
-	 * The pipe array wraps around, so just start the new one at zero
-	 * and adjust the indices.
-	 */
-	if (n > 0) {
-		unsigned int h = head & mask;
-		unsigned int t = tail & mask;
-		if (h > t) {
-			memcpy(bufs, pipe->bufs + t,
-			       n * sizeof(struct pipe_buffer));
-		} else {
-			unsigned int tsize = pipe->ring_size - t;
-			if (h > 0)
-				memcpy(bufs + tsize, pipe->bufs,
-				       h * sizeof(struct pipe_buffer));
-			memcpy(bufs, pipe->bufs + t,
-			       tsize * sizeof(struct pipe_buffer));
-		}
-	}
-
-	head = n;
-	tail = 0;
+	/* Every buffer keeps its index so head and tail stay as they are. */
+	for (; n; n--, tail++)
+		bufs[tail & (nr_slots - 1)] = pipe->bufs[tail & mask];
 
 	kfree(pipe->bufs);
 	pipe->bufs = bufs;
 	pipe->ring_size = nr_slots;
 	if (pipe->max_usage > nr_slots)
 		pipe->max_usage = nr_slots;
-	pipe->tail = tail;
-	pipe->head = head;
 
 	if (!pipe_has_watch_queue(pipe)) {
 		pipe->max_usage = nr_slots;

-- 
2.53.0

