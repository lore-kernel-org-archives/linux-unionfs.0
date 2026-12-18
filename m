Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621720;
	b=4ppoeFN74ANN1iKIus/vPAHnIPNSzGeJ7XFkSGegdXH/sP/scMS82OA/DvZXQMVgSZd4
	 rTgqxl/gXpWjjccrXbw5+eHT2NlkW5YQyn4xMxoCj4yHK9ZnatrZA3JDnddIFmWsiT+Et
	 VLGOVgyud8qYlOLPJ6I+23MZo46j8dYmXZ3sGdaQVcH7INUN2bcF68htxVPB++kStcuqu
	 PL7EMrYang+1KwRFP8tZ0K4w2YNj2qq1mVh6QSbMZsmeq7voe3E2l+e9mg4dqrIflfxF9
	 04QzxG9LfsliVSBH+pa2V/a3mml8UCnddKsZ45RwxqhGuMinMZKoZw+skOlERACyG2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621720;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=+gTABzGYwSHVxAXX52ksMzcgmeCBlTexKP3eIWhIfDE=;
	b=ndB//fli9cGOpyw27c2QWG4ZdrBpy8fY/La3DTBRCzb91HGgGHuZXBkPY0/SmubmCONj
	 l2L45iNkMjYt6ALX+ZIbuMwZZxrZN/Sz3yrX2DaGj9KChCSM4HjdYlUKR1e5ZX/ndNjNo
	 GMk5UHIU/qdYS9W0f96+LFmwTsMp6jrPOxK1MtlvL15jFrsUMso4rTWEiJSRttVxQ31n0
	 iF/AUI3SJJzWLnkml5MtbdIwJ064qykDH9FeWeEnkC8u57nhfRbc0sVxyYO0jJ7elOKgA
	 pujuz7cms2iok/lHjyoMnGb42+WDj42QmgP88DDDMXti5JZ87R//RjCMN9x348Rs4dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jwUserj7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22C26606A689;
	Fri, 18 Dec 2026 19:22:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jwUserj7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C12451F000DB;
	Fri, 18 Dec 2026 19:21:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621720;
	bh=+gTABzGYwSHVxAXX52ksMzcgmeCBlTexKP3eIWhIfDE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=jwUserj7szw6j+vZarYBiqoey22k4AWHINhd5+ddMVx1H7OqGnCGGreKIKBQA7rX3
	 ZMSnCRetLeaDRMbMrVpibCzWn1TjaDkFJnHO0wUfS3sdRk3tjc3Yw8Mz7sPGPnC2EC
	 wgRP9yILlyASe3xvpBWJF7DFhAbqkdkL3DT0EJH0iEV38QBR1+9FSvCb1zD6ABPFfj
	 FnPPNlgSytYJ0WItUxWUTU4xRmPsb7BkIzM6TaYoaA6Ae7yhTf8zasbw90Z1U/nJo9
	 DwOOTaCWOdDdqVK2BluO6EzXVliVtrdRu2VUzTDAS0wLeSQ4Y89vKfSd5qz0b1P3kM
	 yvBAXHPiU5G0g==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:33 +0100
Subject: [PATCH RFC 35/83] pipe: add pipe_has_data()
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-35-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2213; i=brauner@kernel.org;
 h=from:subject:message-id; bh=SS3W0/chSCwNbxDTZyio57IVZLvzwDUeDkKNxRegfXw=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYbWf9ks2BdHX01gvFgfx1z5HXlQlzwMMGqSI
 lRvgyVSytuJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWG1gAKCRCOsFbVPuyx
 LejJEACchJZNb3DM5LKIVnL2vhaqWZYcv/uftkadB5suCm6Qn9AJfJGeVAj2LvvUhXqjztm5nIX
 /9+xyR2xNZbrsqNzxjKj+zsg6usfg6ISOXmX7t2iZEuwPuD/j/GauSF2EqiPNBGqwKcXYP1wRY8
 Hc092/8xsdDUScf9l8y7ENW+IGhp0iYjNcnjcWTmYrRlDr75LY2x1iCLHQ/nmXEmRyWL1Lnq24d
 VdHEoWkZMuqOv7G4WRLGvi2b/FkNlZw8xtPWo4LhIcaEBnzhrHBLnrkZKCuCUtU+weuAtAfjlRV
 HZsggq3ds4s7LA8zIbA40bZTMqmQbRwAJ3naO6eFC6aDRTO3cg4Oo4wTCUrimzQeDs8Y3cx5A96
 IkPCdsFR6SVSave7coRA6WDfgGKSRBHFQLVv9mj6hwT5DR73c2OXQxzfFDmyKFTRMbt1Ly83hKn
 JwbC/spsg6KqoNuSkRAjUoTHgu9jlhSZyfHIde+3ZGldDYkYIKOewQ10yIjaqy1D/SMBZ5Gvkfr
 B3zYXaYF52tThJKwNlBhJ2wAzMDefMtbkS3vdRHt3q9TyiW32pbcdhDfAPhuPai5oe9AKD8vpUA
 s6As7r6OzsTVtve54D6i115SAeF6hcw6Gb+GPh/7qD1/xbiiYxE+pK8kYfNpDmpj7Iyp78tziFV
 phgYdC0W5oYhe+A==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Consumers check !pipe_is_empty() to find out whether a pipe has data for
them. Add pipe_has_data() for that, for fs/ only, and use it where a
consumer waits for data. tee() and splice() between two pipes only wait
for an empty pipe to fill. They look at the data once they hold the
locks of both pipes. EOF is still an empty pipe without writers.

This will be used in later patches for buffers that are in the pipe but
that only one consumer may use.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c   | 2 +-
 fs/pipe.h   | 9 +++++++++
 fs/splice.c | 4 ++--
 3 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index 5c17d8c96a00..390af8dd2c1c 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -590,7 +590,7 @@ anon_pipe_read(struct kiocb *iocb, struct iov_iter *to)
 		wake_next_reader = true;
 		__pipe_lock(pipe);
 	}
-	if (pipe_is_empty(pipe))
+	if (!pipe_has_data(pipe))
 		wake_next_reader = false;
 	/* Consumed buffers may have refilled the pool; trim it and unlock. */
 	anon_pipe_trim_and_unlock(pipe);
diff --git a/fs/pipe.h b/fs/pipe.h
index f82fa9e8737d..bede63ee631c 100644
--- a/fs/pipe.h
+++ b/fs/pipe.h
@@ -23,6 +23,15 @@ void pipe_unreserve(struct pipe_inode_info *pipe, unsigned int nr);
 void pipe_end_reserve(struct pipe_inode_info *pipe);
 void pipe_set_nospace(struct pipe_inode_info *pipe);
 
+/*
+ * Does @pipe have data that can be taken out? Without the pipe lock that's only
+ * a hint.
+ */
+static inline bool pipe_has_data(struct pipe_inode_info *pipe)
+{
+	return !pipe_is_empty_lockless(pipe);
+}
+
 /* The maximum number of slots that a reservation takes. */
 #define PIPE_HOLD_BUFS		256
 
diff --git a/fs/splice.c b/fs/splice.c
index de5ae4e3813f..f147b49c7cf9 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -447,8 +447,8 @@ static int splice_from_pipe_next(struct pipe_inode_info *pipe, struct splice_des
 		return -ERESTARTSYS;
 
 repeat:
-	while (pipe_is_empty(pipe)) {
-		if (!pipe->writers)
+	while (!pipe_has_data(pipe)) {
+		if (pipe_is_empty(pipe) && !pipe->writers)
 			return 0;
 
 		if (sd->num_spliced)

-- 
2.53.0

