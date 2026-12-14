Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252843;
	b=Z0Bohq/UlQTPpWWP/giwhe9ho26y9wvGBpNfzOkNQw0KVfweklTTFxB4+pPfJmvMdhA0
	 hO+J6faCHzR4Al4JqqXUTsSJk3IaOuddIff+lyyVOUq8nEbUQ6/Jh/AV7Zai57YobYTEU
	 9s/HPmT0X1hGE1wb4BhhbZcgsFTLc5gNjZmxy4gaNBXXW0xk1dLnBCotM4NNrL/O4QjFw
	 8jvmhxeNEctY9msT8be2PDdZ2bm2b4FVec+E2M1KWAhpo5j3sKriqmeumgwT317ZZq9I7
	 aJaMIWd5gkzQV9diLAuv0dyz0Tkam3uezTAT9CLRmwDI7vBxMDdq+BKsrdNaOfRiIAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5o+IdakjnU5sj3OzIQeMqpa5jEYoP7L5lx31B5NaKE4=;
	b=0BI7/Rq8tqAlyn8rSesKlhgm9RqMFNNQAdM6AKEbamalXlzbR1/F8UzEBOXknDWsnFrV
	 CFbC+FlU8zOyXG+9vIyzWTChi5xXZK4WTJfENo848134VN+p1T9X65vgwjVReBu58Enn/
	 GfKlStoAwPMuPl/oCCcQ2TU9f/kqGCkAV89dqAOQsxkW5gGQC0V8/Ke20clW/Y6XIGn/G
	 eNHrL4wjopAzSrDxRuFjVJud+m+714iE3c74CtK44vKLb5y4yqmxg5oA91h793w+pCnZB
	 kIGahhmcNXhqiU0fz2A6szOzx9OIx2mK7guK50r/atVB/oapQv8zL7YFwGzlF5Qkb8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S8xU4cW9;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41755606A327
	for <linux-unionfs@vger.kernel.org>; Mon, 14 Dec 2026 12:54:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41755606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S8xU4cW9
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so27990075e9.1
        for <linux-unionfs@vger.kernel.org>; Mon, 14 Dec 2026 04:54:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797252842; x=1797857642; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5o+IdakjnU5sj3OzIQeMqpa5jEYoP7L5lx31B5NaKE4=;
        b=S8xU4cW9Kc8Q55CKGGkj5g2eWxYJGGtB4BPHSp5Nl+yuFURX96ra6mfGI21lBC2U1G
         BwkIShQan/MUSamgG2Vz2Df/GOMPSWFKZHn8tqnxS0o/mV6YlGrU+7ZbMRlsVID4yMJo
         Y7inWqGY1r0vvkCUA7JefyLdp7fmw1dkeQcRaAxR9j5eJ8PPF9BY1gjIK48RIrxycvvp
         5lE8bGvo6JAOdPMr+pcYz0mr3NhAdjOrV5w94SjxgA/tif4e4cAoT4MqX/u7WUVrBK0r
         eM4HkTBjRLRJ+ZF6MXrGvPgrkoQBW0KteT7hgVSYIF5mlcikUF1dCdJUoNquVdKQwKG3
         4iJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252842; x=1797857642;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5o+IdakjnU5sj3OzIQeMqpa5jEYoP7L5lx31B5NaKE4=;
        b=fTu/RdMGeEfc4gNJZ2G9q3+OV6oj9IQUFxdafnEbAUBcIQWj+YdB5v9flslXKviCCB
         NFuGhT0VS/rZsiB44JJbZD2k2Q+7z2Uyxj7UGOrpf8x/jirE+K4ulY0fGVZYT+7MnmMv
         Y3GCvh8bYUWIuvYJxyvBZynvJNAT3FP2udyuJ777hFuIe0k6D5s2Arwk7GKi/k+zIQnN
         jC/QIkXccf/+hAoFbRBxAkqvAw24XL0ZYXl4cUiseqRj+VFchOWfIEXLoU7Rg5u9aPoA
         3Wh0DNQuoi5zxJkFNirOQrD6AqHXtmaq0MzybecbpRvTtBs+xj2evC5oI2rVFxMPnuNd
         74JA==
X-Forwarded-Encrypted: i=1; AL+hErERrm4p5oFYtyGLHerhaTqvNnBZ9I9IFq/YDabd1hORTZk5dkFiSaNrPKpo/fS60Nwm3o/B5p5uZvAzf1a8@vger.kernel.org
X-Gm-Message-State: APuU4Z+yvSD4DNxA1XqzLnzAli7V6BJ3WtQDlzBumOykxBODtN81Yhbx
	TJO/i7lODWaTAaFfzSG475j1ATLgepPkjxq1BVF/mtCp3NUvHlM/FG0K
X-Gm-Gg: AZFdTZeFZ8faLeOoxz5Wjunb0FfkoL3MA+wMgoT9rwQKvzwZDctySmBQxecpIrnAwFc
	pGyKq03DZk4o/kSv0ss7PgsZyCuHoNMtY9q3t0UNkH2bX1l2vFYDHIDkOHSDToBm7LgXZif3v84
	kzklDF151E8O8uM0DA2651HvLQy3Sy1VeCkrE9xo0WXkS0bYuy03MuRxNPSVnaoVoI98uMebH/g
	5ggxzeMIZX+6BGa1O7LwpvdGtdeTDW33FpghOq9OND4Fy8gePy4rRVHeA0F5y2DyG7ifcmMB4OS
	GN4Ja1q/VdMgsrenmtU3zz6GJP8igsvaTKcf0YZC7YcBx87vP/XyaJhUXmdqArQ+jVnZAUPGTOh
	dAadLszoMXp01n8ZgZwvpQT8ZiRIXD0tf+p2FeH6f3Nw2Tg04O8yDz1D8oULm2CNDjZeuXaDWek
	naoLyuAMaHATkbYUB7YjIhA22yTNEFBGlM4jd0c+zAH+hxWUM+ncMmele3I/9QPfAS8mthCz1CE
	B5UcxOkrHfGjHRNMmbrFp5WOZhaV6pYsX3zf0aHhd1bIOtKI4hKrPb8fIkolifl3yYHF17ddbyB
	Sj2XKKlJBC3JiQG2ZODz0pKnMSajU5jQTRgP36UCfu2JdcXVmAUu77Vy19Ks83rmlPYQsnLDYA4
	ZonnjGtn5tvpF
X-Received: by 2002:a05:600c:620a:b0:4bc:549a:d50 with SMTP id 5b1f17b1804b1-4bc549a0ec0mr76611235e9.17.1797252841409;
        Mon, 14 Dec 2026 04:54:01 -0800 (PST)
Received: from localhost (178-84-201-199.dynamic.upc.nl. [178.84.201.199])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4d8dacsm237631965e9.15.2026.12.14.04.54.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:54:00 -0800 (PST)
From: Amir Goldstein <amir73il@gmail.com>
To: Christian Brauner <brauner@kernel.org>
Cc: Miklos Szeredi <miklos@szeredi.hu>,
	linux-unionfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ovl: do not report atomic write limits in statx
Date: Mon, 14 Dec 2026 13:54:00 +0100
Message-ID: <20261214125400.2751010-1-amir73il@gmail.com>
X-Mailer: git-send-email 2.56.1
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

ovl_getattr() returns the statx of the real file, including the atomic
write limits and STATX_ATTR_WRITE_ATOMIC.  But overlayfs files do not
set FMODE_CAN_ATOMIC_WRITE, so a write with RWF_ATOMIC to an overlayfs
file fails with EOPNOTSUPP.

fsx enables atomic writes when statx reports atomic write limits, so
generic/091, generic/263 and generic/760 fail on overlayfs over xfs
with "dowrite: write: Operation not supported".

Keep STATX_WRITE_ATOMIC in the result mask, but clear
STATX_ATTR_WRITE_ATOMIC and the limits, which tells the caller that
atomic writes are not supported.

Fixes: 0f9ca80fa4f9 ("fs: Add initial atomic write support info to statx")
Cc: stable@vger.kernel.org
Signed-off-by: Amir Goldstein <amir73il@gmail.com>
---

Christian,

We could probably support RWF_ATOMIC on overlayfs later, by passing it
on to the backing file, but I have no time to look into that now and
anyway, for stable backports it is safer to stop advertising atomic
write support from overlayfs.

Could you take this via vfs.fixes?

Thanks,
Amir.

 fs/overlayfs/inode.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/fs/overlayfs/inode.c b/fs/overlayfs/inode.c
index f1c6df39d0ae4..b2cf151b10886 100644
--- a/fs/overlayfs/inode.c
+++ b/fs/overlayfs/inode.c
@@ -193,6 +193,18 @@ int ovl_getattr(const struct mnt_idmap *idmap, const struct path *path,
 	/* Report the effective immutable/append-only STATX flags */
 	generic_fill_statx_attr(inode, stat);
 
+	/*
+	 * Overlayfs files do not support RWF_ATOMIC, so do not report the
+	 * atomic write limits of the real file.
+	 */
+	if (stat->result_mask & STATX_WRITE_ATOMIC) {
+		stat->attributes &= ~STATX_ATTR_WRITE_ATOMIC;
+		stat->atomic_write_unit_min = 0;
+		stat->atomic_write_unit_max = 0;
+		stat->atomic_write_unit_max_opt = 0;
+		stat->atomic_write_segments_max = 0;
+	}
+
 	/*
 	 * For non-dir or same fs, we use st_ino of the copy up origin.
 	 * This guaranties constant st_dev/st_ino across copy up.
-- 
2.56.1

