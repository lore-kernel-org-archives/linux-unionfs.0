Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797987134;
	b=DjExA1looiY4gZ/0qNlNRLCY/zAvFzjE6zuwCHwvEg4ninRCFpa1zN8CIZ7gf6OSQJPu
	 KrSlHRqJrUme4p0CfmMnxr1uH//wlGJ7RFMxfuvIiWhDPNl6Y9CDW8+slx+1Zl3WVOX1O
	 /mbLrKpZC/PFJZfJj6kg6gIvwy8hhAalrn0uhqU032yDUItF63OSh7vcrGTh6nLJvvJ4K
	 1NeNt9hp/trT1HreYf4NWANqlH6m4vB9PJrmCqBoGfxw7c8k7YOnAjAMRSIHsTNFuoxOL
	 PTegFSahnMkozMNoJP4k/w8+RenzWOGYT2QTAa3W/Pk24YtdRnOgba92HaHXRARG7Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797987134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=srY25bxbNZggmpZN0pUnSBgD3Z3Yj8EOGrS2ZslzADs=;
	b=RAEJSTaDBkmwnehLsvw+GmdIpaHfawNI4S+rOogwWBp+xcVnVUTTzxav2feagBh9LLiQ
	 0hMEIY3n3MrjCxXQV8wM3lXlxYKE2klXoOW+2Y0BS3kP2D18E8ocMKdHInFHJpd9BVGap
	 07REHZEsfLDZa8kJpe+HfHZWmAJZqzU3gCHlCT2fw1fehVAOYKQ8mwDZ0dtzidIoY5YZ8
	 fxNfiMk/LW4RBoRJzVibTgFZRThm+XbSH9jUETDJqhMzNcNFTXfogeaBNdr3gtOZc4e9F
	 zuJ5nfJKA6VPjg2SN7VKuHLyt1fqVYU4PW6q7bo5BKUKGSSOQuf2SEnpBSDE4/Rj4fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DHE55UXb;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F3BE606A333
	for <linux-unionfs@vger.kernel.org>; Wed, 23 Dec 2026 00:52:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F3BE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DHE55UXb
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f76f7542edso9289655ad.1
        for <linux-unionfs@vger.kernel.org>; Tue, 22 Dec 2026 16:52:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797987134; x=1798591934; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=srY25bxbNZggmpZN0pUnSBgD3Z3Yj8EOGrS2ZslzADs=;
        b=DHE55UXbcyoE3e4dyGmmLgIR4Fn44JXlAA1acsi32gJHewFez1W3KmHhtXrNALhmLt
         1Dxjs24odGaFvx3hUVdWnHm7I/w3VY5kKMLf3AIrWYsk97u+9vRogNnMpSx9zSua8Qeq
         9zv6wPmPfKsP3HvQWjz/nxAGCYYUr6vZocIdHexVAdnvrUt2cD5duoUcN6Ekj4ZP84M3
         NDB0C1v/Br9ZAhCd3wKBOzOphBt85caSXtFZ7Y3vNnzcCXBWeFwjSEzZDwaxtclukweb
         GWGbAKRuJ7Mpudtuerm1TsoMjbuPlSSn9xtQjklNYyuGo07Nc9vpg1oVLxdwAiLtLRiN
         nNgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797987134; x=1798591934;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=srY25bxbNZggmpZN0pUnSBgD3Z3Yj8EOGrS2ZslzADs=;
        b=rQVswnXFMi0GJjSDEodzomBLZQbI3xFl/dPj5cuP9LheySpgKnBfw47zHioAAbLg6c
         DruWcxMLF+G81NN1t+/lYdf5xaCHXuaF/KyBgtmuVSkYjoLG87tp8CO3LiazA1XfWmLg
         qntbokIbo/DasId8Y9+BZpbbF7MNQQncnJEHt/+dG+/oVknWEYi+WzxnwhdY/N3DWZW2
         dW7vtBYtdC++MWST40UubBDePspz4z8qbzKnllY9JfYI8ODlZJMx04h10rJZWL6sAvsH
         XCipCr4tbMw3Uoi38CnmZDKtdIPyaFVje7S2oMcqt8NQEFOLKcAwEhKrWd9rlbt5KDkz
         hUlw==
X-Forwarded-Encrypted: i=1; AL+hErEItyktLL32OmBk+iKmb0YWauKDXaDTM89B+71EFTQCNUItuUfdwQbGNgjCSs3LUBC5dHkopRtDEyRuT1pC@vger.kernel.org
X-Gm-Message-State: AB4q+uFpZjpZtU+PrtFfjg6fAk44ersat4B98HsaDqyiyQ+ZGKZsFwWt
	LRfHhoXsrtAJMbbbK29woWV3pZ3icmeK0h6ZwKA67b17bdcM58iY9DPc
X-Gm-Gg: AZFdTZe162MzD9oYQxHJN4IJp0p30ca5YYShejrfdKWmEQZY0to2J714i3Wd3gyQhC1
	b+Pi1BuQDYt1kmV6AEwuyZCcM42mWnoaPrEHeE+LR5NNvb7rhQtkh3HJQiQIgdx9TO1f+oqPZ64
	odQbcKA9ucxj0V8Urcym7SOckZnAjuO6N3juJnWh6TGxeyGkRxrrGrCNmZwQEnDqnrY9mR4ssQo
	A4oezBCsVrSVRN0DTs5PSz+5Xvspo6pE93NN5k9rFhCrRtUrrLKRGs0TiOeb6kOfSLd2NWEiFhF
	3Gvw0jbdv+HZXmwshE+VpoWvmC4vY7Ud2YvCYqykgwEClEM4lG0a6fKJwYih+u9Q2fIa2tUlFiF
	efLLrz4Yz9YkZcOeVnPeQu5yOSK6bE/cjc712Ys8lb9W60fkpzvho07CAMcCw49u0gUbuuZaOpS
	c/AUdrRY+B4j8bt4ytJpq8UE+h3FCMZQcyA/tsNB3B7+U7f4qcLfGH0pDFa//n2DG0+wXQPLpdO
	sfpjaTB4myJHBaDndz0XuV0P9d5Dkgkg2vpZ4+aya0/nKVEjScv2FppfCQRuDl6KjNAJeVccg7j
	kDu0vmYwDuxc8R3xdlovtpmTLxSQ2MUzAA/Z1oYMuO21jP3O2OSnXQ==
X-Received: by 2002:a17:903:32c8:b0:2f0:d976:651d with SMTP id d9443c01a7336-2f7722f8c85mr33937545ad.14.1797987133690;
        Tue, 22 Dec 2026 16:52:13 -0800 (PST)
Received: from [127.0.1.1] ([137.132.214.135])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212744sm79445885ad.22.2026.12.22.16.52.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:52:13 -0800 (PST)
From: Yeqi Fu <tombox1337@gmail.com>
To: Miklos Szeredi <miklos@szeredi.hu>, Amir Goldstein <amir73il@gmail.com>,
 linux-unionfs@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] ovl: report st_nlink=0 for unlinked lower regular files
Date: Wed, 23 Dec 2026 08:52:09 +0800
Message-ID: <179798712955.512892.16764216913369399855@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

When a single-link lower-layer regular file is opened (O_RDONLY or
O_PATH) and then unlinked or replaced by rename(), ovl_drop_nlink()
decrements the overlay inode's i_nlink to 0. However, ovl_getattr()
reads stat->nlink from the immutable lower inode (still 1) and only
overrides it with the overlay inode's i_nlink when OVL_INDEX is set.
Because a single-link lower file is not indexed on unlink() or rename()
even when mounted with index=on, fstat() on the open descriptor
continues reporting st_nlink=1 instead of 0, unlike upper files and
plain ext4, XFS, and Btrfs.

In ovl_getattr(), also report inode->i_nlink for non-directories when
inode->i_nlink has dropped to 0 and the underlying stat->nlink is 1,
using the existing inode local variable. Checking stat->nlink == 1
avoids erroneously reporting 0 when one link of a multi-hard-link lower
file is unlinked under default index=off (where each lower link has its
own unindexed overlay inode whose i_nlink drops from 1 to 0 even though
sibling links still exist).

Signed-off-by: Yeqi Fu <tombox1337@gmail.com>
---
diff --git a/fs/overlayfs/inode.c b/fs/overlayfs/inode.c
index b2cf151..eb2384b 100644
--- a/fs/overlayfs/inode.c
+++ b/fs/overlayfs/inode.c
@@ -303,8 +303,9 @@ int ovl_getattr(const struct mnt_idmap *idmap, const struct path *path,
 	 * and non-covered lower hardlinks. It does not include the upper
 	 * index hardlink.
 	 */
-	if (!is_dir && ovl_test_flag(OVL_INDEX, d_inode(dentry)))
-		stat->nlink = dentry->d_inode->i_nlink;
+	if (!is_dir && (ovl_test_flag(OVL_INDEX, inode) ||
+			(!inode->i_nlink && stat->nlink == 1)))
+		stat->nlink = inode->i_nlink;
 
 	/* Map ownership of the real inode through the overlay mount idmap. */
 	vfsuid = make_vfsuid(idmap, i_user_ns(inode), stat->uid);

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
