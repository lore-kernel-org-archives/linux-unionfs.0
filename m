Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621829;
	b=RMzi8A5GKC6ns1OEzK2PL2M4B6R7AC0Y7Y80LaUjCX0vOFlxBwQsrOgNjCFgk/qzSS4O
	 flv/oTxj8BIs2k5bo9bG8XptieXckXZmyfe49zh+B46GcrC+l9WOXiuSQ5ufEVAkbUva/
	 4RrUklxvG8l9iQDxzqOZqGj68wXVBICvAEud0nQyeb59JU6d1cxWhfE9xQPk4ODblAf4Y
	 yWjTbG9RwGAWn8bh6iEqQSEjO9mU/3QQzXOfzeUJivwWss0iZSxEZxl8qtNs2fJhXGU+O
	 9un4T8YqjSGyFI6qOYvtZ4CRAH6DQd7kbLBPpYfCLFWOtA/HqLLSELMZ5TIYu4ZJiHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621829;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=DY4PJFKhI2rYVT1qzfZMMDRwKVPKiMm0tV7m4i5FiVE=;
	b=rkDdaXVsVwRSo1Z5HBNqYuk6cHfUzrYtdRSV35DIkqyzl/T4fof8ougpgZYgZsPt+1gK
	 Z7wLixwxAaw9UwPA5WY3r0Vhff31vqyeEOxtERa0soYqfRSG3rEwbjmqV2CKyHpvbdsTf
	 oP4PR4LKp2uUZCxTcMQUQv0Luxh2MfUA2Jrw4BwvlK9gqYfDvWhsmEwbzexAcBEURVBJf
	 fyrj+ok8m0JCtzqJYTYhlLKpHogd6+E/WRcoj1jdaFe9up7ylv+CAE1B8UC8uM0ndrqpR
	 lYmMDw8AsYQEE/0G/qo+rb2zUC1qyKPBjGTC4NbV2n6T+hjQbwbY4QPOUBDGR1wyYAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PV9t0LGV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8C4F606B9C4;
	Fri, 18 Dec 2026 19:23:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PV9t0LGV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 876601F000D9;
	Fri, 18 Dec 2026 19:23:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621829;
	bh=DY4PJFKhI2rYVT1qzfZMMDRwKVPKiMm0tV7m4i5FiVE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=PV9t0LGVugwlrpLG3Rk9nigL/7oX7obZXPUX2Owj+F0SPF1exPmM68bpSU0PBvpo3
	 ItvQU5ZLwxhOaaAQiGklyVrJ0yPqojreMhJ/iD2A8GJzOX1JkX58XAYPz+Bv8ZNlil
	 2eLkFDRsypWL6W8HipDljTYsO6RIXBT3Hns1vZl0kTV1zAz4lgQY/BUUGHbGFK/pM3
	 S7dWxdevsNzXzFgooS8/kv5dHoYM6knY+Si7WEXFEVrApQYvmTpT09zjhS54q4AK+n
	 h8P7/GqPRdySEYF8V68RDf1G9cVtpaeFWpQfBvbIkwzZA3N2Ww8NEhFZYY9TVbsb+T
	 BysNGDlp6gUlg==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:56 +0100
Subject: [PATCH RFC 58/83] pipe: serialize pipe_fasync() with the inode
 lock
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-58-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1466; i=brauner@kernel.org;
 h=from:subject:message-id; bh=At1N4Aw9iEybbXKmpOhpMd4beur1TXdiJ/6L+sP6VQA=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYb84/e5QqP9OQm6nv1qmQ5+oocy9Ir9YcFjU
 7ZE1Y0FLWeJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWG/AAKCRCOsFbVPuyx
 LcXbEADajGOR3zlpdi7qOqd363GxEfUv+RaZIk1TUn+yeOoopoTBADySOGzfCogTIMcvP1xlnIb
 OWzcwPgphaGp2/46soPDxFwbjBHjQI14lRuiqTt3JPpyWGTwLwZYLOrIG+LYOPxKw4mWAeIbPBJ
 t/8e+JPlxKRwIMmfk/DowCk8DOIsHoldwyo2xZSZNz1BlRZOHmTVIxBr4pj5xFiFBYuecVeaw9F
 8m0gmkJlh6fwkLGqwfXJSF8O/ntMGnJJ5LpiKoecNEC+pwquAJzKe8oGFUWVki+wklAG/nEZNrh
 Ll13zLoQQ0ZuPLiEO5ikvDUhMxMBsJAgne4qJsuRyUqmx6MJyeZ2/1sVL3LntqzXHGnEI4wKHKf
 tBFRWn+00/XJWwzAbjBVYi+xxZxfIBfF5eYvl9xpvxaDX6fh6fBYKwDDEJyWxaSRCawSc7OqrSb
 liWKYRVx6q6pTb1YXWLSdnb1dFyV8q3X7qQeOjs57xrlm7oT3WnwZkBumdTY5z7ke3rn+hpI71+
 a4aOilK14sT4SzZJ27mW6OBnfGW2MfzoIVs+YGGiZud2Iiyzdmxjkqwp5FgHnm8rxctYaDbgTqo
 1rdu5HSnbnkNsImsyLFLHzkV33PZHa+3yjjOlCbaPOUxqDswIyHBZPlNAaY2w+gxXn4TPc9Opqe
 iZNdtejNoKb5qMw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

pipe_fasync() calls fasync_helper() with the pipe locked and that
allocates. We don't need the pipe lock there. fasync_helper() has its
own locks and kill_fasync() walks the lists under RCU. All the pipe lock
does is keep two calls from mixing up the entries of both lists of a
file that is open for reading and writing.

The inode lock does that just as well and tasks that read from or write
to the pipe don't wait for it. Use it.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index b0dc3e2360e6..8d60b0af080d 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -1781,9 +1781,14 @@ static int
 pipe_fasync(int fd, struct file *filp, int on)
 {
 	struct pipe_inode_info *pipe = filp->private_data;
+	struct inode *inode = file_inode(filp);
 	int retval = 0;
 
-	__pipe_lock(pipe);
+	/*
+	 * fasync_helper() allocates so we use the inode lock to keep both lists
+	 * in sync.
+	 */
+	inode_lock(inode);
 	if (filp->f_mode & FMODE_READ)
 		retval = fasync_helper(fd, filp, on, &pipe->fasync_readers);
 	if ((filp->f_mode & FMODE_WRITE) && retval >= 0) {
@@ -1794,7 +1799,7 @@ pipe_fasync(int fd, struct file *filp, int on)
 		if (retval < 0 && read_ret > 0)
 			fasync_helper(-1, filp, 0, &pipe->fasync_readers);
 	}
-	__pipe_unlock(pipe);
+	inode_unlock(inode);
 	return retval;
 }
 

-- 
2.53.0

