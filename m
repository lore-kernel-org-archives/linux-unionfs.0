Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593201;
	b=rAROPzm5Zx/H/GRzaDms7Rsr3qshmJJLeTSbBGMCrp2cTERF0ob4jHG4vhawOveCNkHe
	 Rbp1Il3zjojpVoherUAp9aTkTv8sYSjm356GcuHu8Kb5+hLeJ+9+82G/AnHGiVT0+aNNh
	 xZIIgjwc7bec/cfGOuT5aAif+Ny2Ge2r3G1eHfK5exhRE5pbOy4aelFE7P0c2O6IGXDhN
	 vXi/VZ7FgWd4Yy55RLmEFGO9l0i9a9f7QaTSHkoagRFGSjl4Vxun6n9DCfnGyyOC6QB42
	 /8eyMMW0h2J6mGJiZOGT3xRPCv7/4epDO94onjQosW8GwCkBD/UJrPZ376oWfljMtFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=B84RGMzsMSjFWkLbLdUpzNtkWDc5jsWegYBhE9Jh8BY=;
	b=LZqUmvfo7mjdzUMQZFedurthcBqtXJPCH+N1gjr3tTrGGdH3kAWP/hY/y4oTE5I6T5k3
	 GtuipkAp8JNAILQIuw8TC23DfPz0VEyBkySmS/Ydv4a3LuCcTvw1UTnnqfeIpYROKv8MN
	 +kLMNU5xB9r9XnwJzApjS5VIY9o0a7/uNCu7N1ENIL3plJd5OA60/AXKJpU+2sOhi8iBp
	 IJAiQAXml/rM2Fv89d3DxnNxxLRUN6/D/1TPSqYhjYHmdY6S/WWwnlro1fwB2cNtd5In8
	 EnWKYCQVg9YVzX6czUlALLK7zbdFScOdwMwusUZMg83mnL8WHUITMZBf+T431DSt9Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OitZAFHn;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB338606A32E
	for <linux-unionfs@vger.kernel.org>; Fri, 18 Dec 2026 11:26:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB338606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OitZAFHn
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so16438445e9.2
        for <linux-unionfs@vger.kernel.org>; Fri, 18 Dec 2026 03:26:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797593199; x=1798197999; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=B84RGMzsMSjFWkLbLdUpzNtkWDc5jsWegYBhE9Jh8BY=;
        b=OitZAFHnOzYJ83r0rhFvinbForjh5FMqqasR0oS8xDeU+g5ol4sqE+iJoAIUvS473S
         xpw5rfPx0pWEae0BzeFjnnKZGPKqc0x2fx877xxTGVUOJmvQNvc1pTYPERX6c+QY+pKm
         v3ebgfP9idCVlSOdBzXbKn1RXhqujpedmMv9tyz9Xn298G4GBtOmlRrkS7AfPClEfKXh
         XQKOnQ4B7KDTIBHtkfzhE1/JjMyQ7UNsDybzZy3j20ZEnZ/yy5Jh+fTmpbZyDPkFIL63
         kIILWYoWQ+oEGATupLjBrmft18XeRckZuT80tA0s+4nVOIBPFCamQnnW2Csg32GPot9q
         vKwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593199; x=1798197999;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B84RGMzsMSjFWkLbLdUpzNtkWDc5jsWegYBhE9Jh8BY=;
        b=VVgCKDz4j0cK8ZLDetyPjhj57q0hI/GHlWhNYm5bCtH+2ZOZI6Pny5wh8syiZr0bcP
         /SOUxnOJ/CT63jcqUI2HRuu39ZNom9JIRWD5tCnz3Nb5FAr+/2LoTruuzQQ017gymvMM
         QwRb4uxNC2sVw9tug1/zCOI+zGMzEh12Xn86IqEkGWOTu4/BIcmuETNgJn9uwm3gngb+
         rNcTLwLVrWtRRa2QopmTDnoQp4gVgnsCXhR4IYE9n+fploEMWASxxiy5la7ZI7R81zmr
         wCXN0C/mwbKMUT0KG/ntD3Lk+fikHpI5HbELyB5i16ucoY4TWsJCJNmMXcCEjv4FlkrC
         U1zw==
X-Gm-Message-State: AB4q+uHh7rR0oXAdqea3CWuxRWmwH0ooZdg+eFzgzAH2Qh2lMBLcE9Zz
	xPWOAABGYYj+4rhPVTF1lCXT20uX0S4tmCbJ+govb+parjexKISxqIfB
X-Gm-Gg: AZFdTZcx1rwrjDqJduACQvTgNmhYKd+HaTOtVIoIWRY92OnepQvvspS4YDqwpdEMGy0
	lICFy2+8wpKtZwk8CzLGLPQAqU6mdCTqOzFItpfjzeph5nMbr3QStnBwzBSzVMAsh1v2nT4IoUz
	dCwfhhPCj9yROtUk6HOWFXr394Xaspl664tVwIk2LqjInxZaJKPCNpSk1Sh5BtbhoW61k0MhPYR
	3C18roHxpo9QX+6MPMGuhnbH/RXAWXQDqAJ5qssRd+jYd8ralnAMHto+y3I5z0mEsjkmJAlbDs0
	StG/czGv63smnv2l5kzzBu2AzJ4F+jnJF+Ui13YxUvaldhia3ztdaONpTIlXV4TpSAONCGa0dp2
	lZ5fIS1cmqpCTIlay082Ws6Pb5EwTOeDTSwmoHI78Qczvo0qVznkvOifkbPnqoDRxiUhJl9FYQc
	rQXfCHXof123jE1HKBkv/4dIJS/DPMfAB0uqUdzI0ujoC2HtdF0LNhMv12G06yc8BZjLMAXEPkb
	1O9BtG8NAhzk5MtQ7XvN0WJgFhqH9LkjoGhIYsCIF1+7Wd0rPw/3R2B2NmmrWjCYUvnKrSZGh60
	iRs3q41Wx7+94wibMu3zIzbBfUZfEb9sYih2DFY0ASBl/+UTlrED0SHbWqoR5nyJosLy6HzhUm8
	ziO9Nr05KYSoWQnSuRekUEH1OGExEzU5KuA==
X-Received: by 2002:a05:600c:4f0b:b0:4bc:1bc5:6d72 with SMTP id 5b1f17b1804b1-4bd9e0b4076mr95540915e9.11.1797593198886;
        Fri, 18 Dec 2026 03:26:38 -0800 (PST)
Received: from localhost (178-84-201-199.dynamic.upc.nl. [178.84.201.199])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb891csm260730465e9.3.2026.12.18.03.26.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:26:38 -0800 (PST)
From: Amir Goldstein <amir73il@gmail.com>
To: Miklos Szeredi <miklos@szeredi.hu>
Cc: linux-unionfs@vger.kernel.org,
	Chris Mason <mason@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] ovl: reject file handles with len below the header size
Date: Fri, 18 Dec 2026 12:26:37 +0100
Message-ID: <20261218112637.4011064-1-amir73il@gmail.com>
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

From: Chris Mason <mason@kernel.org>

Decoding an overlay file handle whose len is smaller than its header
can cause out-of-bounds reads in ->fh_to_dentry() of the layer's fs.

fb->len is the size of the header plus the real fid, and it comes from
an exported file handle, an xattr or the name of an index entry.
ovl_decode_real_fh() subtracts the header from it, so it can't be
smaller than the header. But ovl_check_fb_len() only checks len against
the size of the buffer, and btrfs, ceph and nilfs2 compare the negative
fh_len that they get with a size_t:

    ovl_decode_real_fh()
      bytes = fb.len - offsetof(struct ovl_fb, fid)  = 20 - 21 = -1
      exportfs_decode_fh(.., bytes >> 2, ..)         fh_len    = -1
        ceph_fh_to_dentry()
          fh_len < sizeof(*fh) / BYTES_PER_U32       false
          __fh_to_dentry(sb, fh->ino)                past the buffer

The fix used here is to treat a len below the header size as an invalid
file handle.

An index entry now fails the mount if its name, or the origin xattr
that it is verified against, has such a len. It was kept or cleaned up
as stale before. overlayfs never writes such a len.

Fixes: a9d019573e88 ("ovl: lookup non-dir copy-up-origin by file handle")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Amir Goldstein <amir73il@gmail.com>
---
 fs/overlayfs/namei.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/overlayfs/namei.c b/fs/overlayfs/namei.c
index ddf60254888a0..ea406a47eafd3 100644
--- a/fs/overlayfs/namei.c
+++ b/fs/overlayfs/namei.c
@@ -96,7 +96,8 @@ static int ovl_acceptable(void *ctx, struct dentry *dentry)
  */
 int ovl_check_fb_len(struct ovl_fb *fb, int fb_len)
 {
-	if (fb_len < sizeof(struct ovl_fb) || fb_len < fb->len)
+	if (fb_len < sizeof(struct ovl_fb) || fb_len < fb->len ||
+	    fb->len < sizeof(struct ovl_fb))
 		return -EINVAL;
 
 	if (fb->magic != OVL_FH_MAGIC)
-- 
2.56.1

