Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985980;
	b=rttT+v7l2cXEij3a9lG1emDy0tYq/dz675oyMsQq0giaK9OqtNqkdca1zTinGJGHNc+4
	 iGi6GP1xNfwhp4NIohHc3210qxVFpH2nDzWiljvd7fstm/hacdIhDJ0gUYaRoDj97RRfq
	 WbtXrcyqIozgzj7LSM1NGj8cvA/byjqx+juKfdSfbxX3+JwxX6CxxrMD5ylQWpClII4If
	 E6smYXOugODzBZz0WedbZIBSfwuFne7cwG8Fw11w5rPhHd6VcdryPDzuGZYRHjJc9XIf9
	 rpf5Blx3iWX7nqbpD5Zj5qgibxNrqfXTeRCYFsHsdGn6H8oIDS5ipN+gCjfygf+hOag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=E+tfQnLule5holu0GUOd3myAXKIL8huFFFtePLIhhxg=;
	b=N+1KigucCjNEGjoeDfk7EpikPTZ6wyN/zpuhuxGAE53csWFyrQ3kUSald2TKk3pWUwmV
	 170CU4lCXGF1PBqYSVhQ0ucTIL9Xjfgj04BS2HWYn5albMgesRVs0gz1oUF6x+zBPR1b9
	 jQXWP4HLce25d0EBS1xPKjbpgrDOrwOlKR5KofzWPNNv8LDtdXfcLVufW3fK9IMpT7kmO
	 c4B0UoQ1eYiR9g/pLimiN7047RUNfsCO6KAtniKJDZ6xXr4ALTAQdSLsLMcE29WA0u7lL
	 TmsdrLxXI+2i8bPNN58WKRiZa9Ht6UlgY6z7qSlkHM39pJACtzoz9d2wyXUiRPrkbkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c1uej66r;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24E52606A337
	for <linux-unionfs@vger.kernel.org>; Wed, 23 Dec 2026 00:32:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24E52606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c1uej66r
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3869f03af6aso1534291eec.1
        for <linux-unionfs@vger.kernel.org>; Tue, 22 Dec 2026 16:32:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797985979; x=1798590779; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E+tfQnLule5holu0GUOd3myAXKIL8huFFFtePLIhhxg=;
        b=c1uej66rPf4SFxw8nOYitEy/ASjiTnSTse0ag3rqQ10ZXSFBhJfk+88axegkzAG4+s
         6saOGoinkjtNzfTEKiWFTXTlJJW4kvPN1FZDoX7WbNJXqG301zfIzb7I3yANXYRsQ5Kv
         SeRP5zetWVZmTM/ir94s7mJJxGHJgmc1mRhpKqZ590LKDqY7vIQBxpNpm73EpM4niQkn
         IMnp5rPLACjR32R7rvsy+gRboR8/YKe6E4ZYed8m6NDACFnfONxVQEaiAqIW0+h+hV1c
         wpJVX56Gqk23a+N9mtqWvo0ljfgLfCCU7q6Wyb0YM+TwN+jOFkVsGsnR4XpSeNJYhoPm
         R9PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985979; x=1798590779;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E+tfQnLule5holu0GUOd3myAXKIL8huFFFtePLIhhxg=;
        b=z4xNtwYI/bGvtmuWd2ngo/QTIUqRN7ECUxRB9a6obil5ef+NmLmO0AeAE83UzSn/Le
         UFeCv2WVwZbSizyhaiGn7AAj08Jqsdd9lSDldhYKIKIIk7Wb5B0e7b4EKrgra15sIhZG
         GQR9ZboIUOZ7Hl7+iK653jIXf+bO1Ch2zNOpbj3dCJ4u2PgO3ONLTAhG7Igr/l/wxXjs
         MXh1WYFv//SFomYdAlbz+6rc6lLBZv+OKHWgNslJJd+cg83ijqgyRJcgngk4pxlJ7HsN
         PCVyr//jZOJ/haQjX3NnR5ahDfNwpIr9UtToEdNT97HZocqD9TCuvRWQkukryGfdBPZ3
         cCoQ==
X-Forwarded-Encrypted: i=1; AL+hErH4sKWnBK87a5DC+557NrU1dgRVNlockcIgxM59cl7SvNmDH6APc78YFd1n7rr4qYiuvfE4qNwJCasn8qFm@vger.kernel.org
X-Gm-Message-State: AB4q+uF0w5Ffswex15jI3DlIoIFvuDI7MoCNDnWAix3uzq8T5D6NemP1
	oAkDUCIdg8q6iPzE14pERsiPLkjqWDhynMJurYC14EQUmHyXcIHxr5xp
X-Gm-Gg: AZFdTZcOJhzItO0lb1zmx/ygwKGz/gYPOZhe99Xv2DsuPCF4Ax8Z9o7TATMCWspkZXr
	OlejrYIPj0ozWKictAT50TgSZ+rUoOzRGoCKii7lJuRcIUSqBYlpJsOPNSIR0pHej3TKsj8OSdO
	Rfmo2IG8PhFWk0cgCFyXtJPjCxkimdoSLqlbUcGtCJkzDPUKEQJ4z4Xj3IFi/g9zVIV8V50PtWJ
	DU4a+hLx0ht9kfLhWViPt8qY1vucaNODOTjgVUC632FsDsZE2buX9sP6mePoWoL8XClyRZBe+qO
	gRlrYqb+ECT47ImBkUfzs8xFV11tbU43f6OZSXVeJCrblRFANLSjN5U/g4j3m+r3sRPZwyvr23j
	XATpth7jtOPPloeX7yqCnIsqMYBweCU30YmwMp3uZ6I5UYrnuSYYG9mM1LXmMc6R6jooJb2iity
	/KHZRIul6Jyw5QyFr3ViFWrmZkSWQxQpqe0YgeT+uOkxmUORkzMmWkAlCITDHc02WmhMgzoz4D5
	TPcVsDeLNNzvQwqDGW/R0nvupwAxIrAzGRkoW7Qujd6USmCDebM4WcQrSDHJgZA9KHzzzD2qfcK
	S2m2ZMCxDZSRw6SIjmragXUxHPpuESbO+ZUKW7Z/mizxFmWM8DUvZL0=
X-Received: by 2002:a05:7300:5b83:b0:386:9ff1:7f7d with SMTP id 5a478bee46e88-38b278ae184mr5563227eec.4.1797985979245;
        Tue, 22 Dec 2026 16:32:59 -0800 (PST)
Received: from [127.0.1.1] ([137.132.219.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm5117160eec.0.2026.12.22.16.32.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:32:58 -0800 (PST)
From: Yeqi Fu <tombox1337@gmail.com>
To: Miklos Szeredi <miklos@szeredi.hu>, Amir Goldstein <amir73il@gmail.com>,
 linux-unionfs@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] ovl: report st_nlink=0 for removed merged directories
Date: Wed, 23 Dec 2026 08:32:50 +0800
Message-ID: <179798597087.477337.6839633131337914641@gmail.com>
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

When a merged overlayfs directory is held open and removed with rmdir(),
ovl_getattr() unconditionally sets stat->nlink = 1 whenever
OVL_TYPE_MERGE(type) is true, even after the overlay inode link count
has dropped to zero. Calling fstat() on the open directory descriptor
therefore reports st_nlink=1 while pathname lookup returns -ENOENT,
unlike upper-only directories and plain ext4/xfs/btrfs.

Check inode->i_nlink in ovl_getattr() when formatting the link count for
merged directories so removed directories report 0 while live merged
directories continue reporting 1.

Signed-off-by: Yeqi Fu <tombox1337@gmail.com>
---
diff --git a/fs/overlayfs/inode.c b/fs/overlayfs/inode.c
index b2cf151..b0f311c 100644
--- a/fs/overlayfs/inode.c
+++ b/fs/overlayfs/inode.c
@@ -295,7 +295,7 @@ int ovl_getattr(const struct mnt_idmap *idmap, const struct path *path,
 	 * other utilities.
 	 */
 	if (is_dir && OVL_TYPE_MERGE(type))
-		stat->nlink = 1;
+		stat->nlink = inode->i_nlink ? 1 : 0;
 
 	/*
 	 * Return the overlay inode nlinks for indexed upper inodes.

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
