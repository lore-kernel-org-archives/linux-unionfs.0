Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079457;
	b=lNAZO93f7dxL5ARCORGZFDD5Ct215o/MvL0obgcPwS1BnE01+HgjxqeofKEpOf3NRLJW
	 dgkHK1FMEhFOWGycV/JTsasTkG/uuIjnvdwaeyPH1N83dZg7NUWzIO6rUXnXF9I13go2e
	 RamJ+Ld/tVjPEClfrzdvxRktX6+lwtNlQ1lfbVnFuiQjGX5efvYpmrBGH03FBmZ1iZGlu
	 XjxKMQrM4fBmb3SzZnm8Hb1sfNywzkoGnNXQMn5pFvowaNEZWUuW4bsx7K5d9RCrhSwOi
	 yY9miXTIG7DIUBLaWU/yVIylOEoxodkXNbL9YfaMU9o3cpclkHIL7fSloLi7gNQbtFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079457;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=JIh3lp3/uevUVmH8N+A+EkWGOXn/iPAN4WZ1NHfnMSY=;
	b=4vuerdGBUOHBhZMDAsTl5KANFAZSewOLyl2QP1O31nZefLBc9A9fAgkGm4Sefyi22khb
	 7tr0sHW7/pF5kFMyTb0+SJULMlzFPNAZF9fwAsmFsGGCqGOGUAjAfvVb20k68jtoEXJ5H
	 wInWL9OjH2AEWGNHAMvTp6Ddlaaweiosz03qjUtAGKJZqJIV2fvEE4T7DNBUilB0ag3C0
	 ZXZba8mZWHMHXtjqfRbDPjj5itPQ7Gf21lyNfWxw/YERN0NFOzovR5yuJz8PnNuWSmVu5
	 K5UDEcgIc/5zj/oo18JP5iEuMsDBaYN7EAHJxpZR57X2hp7ZncjWsqNjzjjxWsE9F3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=P+U2+RL4;
	arc=none smtp.remote-ip=117.135.210.6
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E05CA606A31A;
	Sat, 12 Dec 2026 12:44:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E05CA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=P+U2+RL4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=JI
	h3lp3/uevUVmH8N+A+EkWGOXn/iPAN4WZ1NHfnMSY=; b=P+U2+RL4lE5m2nyS8S
	bDHepqRm4bVHY25Wrfe36kDNQqkcmPdE5WitZHWZ6x9vmLf8hTontfoVwaTt3iqT
	zgq1WWOSS6n986yPz42sEVu2D3UnvP9teXKQ8YreIL2uxbwykr208hPRvk7J8nVv
	vwIgwUZb+oGCIMCryrpSEVAuQ=
Received: from pbo.. (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3N7yBQR1rjHl9FA--.8239S2;
	Sat, 12 Dec 2026 20:43:46 +0800 (CST)
From: Zizhen Liu <pointerliu@126.com>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Amir Goldstein <amir73il@gmail.com>
Cc: Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zizhen Liu <pointerliu@126.com>
Subject: [PATCH] backing-file: don't use the kiocb after a read was queued
Date: Sat, 12 Dec 2026 20:43:42 +0800
Message-Id: <20261212124342.1477113-1-pointerliu@126.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3N7yBQR1rjHl9FA--.8239S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJrWkKr45WF4kKF1rWr18Grg_yoW8ur47pr
	sxCFyfKr48AFs7Gw17JFWDZa4fC3yDJFWUWa48Wa1rAr15Wr1vyryfKF4YyF45ArWkC34x
	XwsIyas8A3yUCrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zEuc_gUUUUU=
X-CM-SenderInfo: hsrl035huox3a6rslhhfrp/xtbBlwOSGmsdQYO1MAAA3t

backing_file_read_iter() should not dereference iocb after
do_backing_file_read_iter() has submitted an asynchronous read to the
backing file.

Currently, commit 48b50624aec4 ("backing-file: clean up the API") replaced
the saved user file pointer with iocb->ki_filp in the post-submission
ctx->accessed(iocb->ki_filp) call. Once do_backing_file_read_iter() queues
asynchronous I/O (-EIOCBQUEUED), backing_aio_rw_complete() can invoke
orig_iocb->ki_complete() before do_backing_file_read_iter() returns.
In-kernel callers such as the LIO fileio backend (fd_async_io=1) free the
structure embedding iocb inside ->ki_complete(), causing
backing_file_read_iter() to read iocb->ki_filp from freed slab memory,
which is the same bug class fixed in commit a63f17c4caca ("ext4:
don't use the kiocb after a direct read was queued").

Save iocb->ki_filp in a local variable before submitting the read and pass
the saved pointer to ctx->accessed().

Discovered by an LLM-driven Linux kernel vulnerability discovery tool
developed for academic research, and verified in QEMU on mainline v7.4-rc6.

Fixes: 48b50624aec4 ("backing-file: clean up the API")
Cc: stable@vger.kernel.org
Signed-off-by: Zizhen Liu <pointerliu@126.com>
---
 fs/backing-file.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/backing-file.c b/fs/backing-file.c
index c601b27f0fd3..2f4b635629db 100644
--- a/fs/backing-file.c
+++ b/fs/backing-file.c
@@ -222,6 +222,7 @@ ssize_t backing_file_read_iter(struct file *file, struct iov_iter *iter,
 			       struct kiocb *iocb, int flags,
 			       struct backing_file_ctx *ctx)
 {
+	struct file *user_file = iocb->ki_filp;
 	ssize_t ret;
 
 	if (WARN_ON_ONCE(!(file->f_mode & FMODE_BACKING)))
@@ -238,7 +239,7 @@ ssize_t backing_file_read_iter(struct file *file, struct iov_iter *iter,
 		ret = do_backing_file_read_iter(file, iter, iocb, flags);
 
 	if (ctx->accessed)
-		ctx->accessed(iocb->ki_filp);
+		ctx->accessed(user_file);
 
 	return ret;
 }
-- 
2.43.0

