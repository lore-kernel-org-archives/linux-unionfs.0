Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796067884;
	b=Vgyt75Gycu3KE4+y/C+pcTe7emskRaMo2iBo/H3XWpNkE6L/IDXykBNA/Cv2sQ4DGxgC
	 Pr9v8nvkVfnM35XPWTeqexnfRDqckr86iNVR5pZT3vSJo8vgQh0dW+hvZjMoUkNcN9EvG
	 oL1+CnWt97D2kdu/kB+8KP+bxejsajBUzu6tS/UmIWj0oN0Zl9SCTvyjWqPTWxFp5bPt2
	 oLWT6/pWIzxgUGlVxJGOzOXGr2g7IthB71vJazoDo9Aa3eliIE5nSf3pNaiB/P8ozZwZ6
	 CDIHGzyeMCDZ60K/ydx74mDTGAMFYVUrC1Z9yINfwnLIf03KNd5KNERnCcpaCJhDgtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hoUN+hRKKXpkIo4fh2Z5QGa+KntrRVSBHtTCVAa5YjM=;
	b=FvvvCQWXnqoVjjv9G+9erCP5h2lul2yO/JmBevvctoQLHrE0RlyfXs9UZTroVzc9fSJY
	 YI8HP0hfyvmRNJpZY2xb9/13f1Jwg3pDzC+dH0kS0sS1DJ0X4DdvJcl0GeyNvLwA64f6X
	 MKdA/YpzJm1zj5bPb+9t3vGbVrOa4O+Zawubd31ynKOEuKn5PI65LGJ2znm3+m8KndjA9
	 3dN8Vj+6yzsZxYFluBHFRa84xlT7Nt/Mrock7UI9lIFlve1TON8LekKja0y/syZRZzltY
	 ZeW9rSzDHLWefGc0rC9ZLyPxSf89y1qDQb8aABdgjK8swtDTdgSeqldi5tTuVDkKc3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="u/ex7EjK";
	arc=none smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D094D606A338
	for <linux-unionfs@vger.kernel.org>; Mon, 30 Nov 2026 19:44:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D094D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u/ex7EjK
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3adfed9a887so100634141fa.3
        for <linux-unionfs@vger.kernel.org>; Mon, 30 Nov 2026 11:44:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796067882; x=1796672682; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hoUN+hRKKXpkIo4fh2Z5QGa+KntrRVSBHtTCVAa5YjM=;
        b=u/ex7EjKM7C1tp695lQ0hQqEx717PbIy4FwKfZp2plMIWCC1x/+klMCtUlSWFC9kuO
         EiBGUTbHrUmAilPLFX54YvvqbAWtxsFBJEPdRNOW8ZZZKHH/q8HpbO6gyqoq5wzbAuUm
         6El3/AmazS5PDFg1n176/BUwRLk2AqN2rLXzOI61gbVOf8YpjPIyVABPQLs9OsDl68m/
         4UaioNJSJ4luxtKzx2e5mw2FrxTttImI72cBx715BXIgt4AOonYOWYa532kvEkMNpEXj
         7yqzsyMfk/9XUZecxzF3tjO8de+M65k62LL0L2VNj+PbWBaqxOspiz41wwTW0pnot1vS
         g98g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796067882; x=1796672682;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hoUN+hRKKXpkIo4fh2Z5QGa+KntrRVSBHtTCVAa5YjM=;
        b=zxnqFVnG3JikNwO18YuAHFP+RuSQ3mjzYLCri33+Y0L5x0vK4UBBsG+6Mw9hxa5zs7
         3NTiuu7mVMZbO7EpCn1yKbsFH7Xqqo9JfF3SteoUqDGqZiOLorm/0Z/gLs2EEms9qUKr
         hts7EyOe/JhTBAU4rIjFbgZIvPjqoJ2jrTfLNvtzKHaJhefN18g8Bmha2lpDzJEzak+/
         0i2HNF4tTmaIkP8t+sBRr0gLiHfp0xLALvozIDT9d65Qo9CZrhIMvhsls1WuE2lIRuHv
         QNWH/04M1I+qkpg6A+N01wUgfxD6a2v9D2m4LPRHt65PaMXaNOVtk6PNzrt+o3O5Vpxl
         0PJg==
X-Forwarded-Encrypted: i=1; AL+hErGWjQWJ3zTqrCYvmeTuMdY30ohuTZa99X+FAL9wE429PJ4S1okvgwGi1Yc1x2O58dzxwZoGZCjNEzGVrw7H@vger.kernel.org
X-Gm-Message-State: APuU4Z/kJNiJ381Rl9WMnbC14/M+toyvt1stjO7+VEMvvrfarChN5Ojb
	3lf0LttGiJZvMZlmmoxfsC5+mPRohIIJLCVtOK8S4NS4PEHPq59Gnqnx
X-Gm-Gg: AZFdTZdu/02KO4RONl11KrHR6wTGp+PGiWZqpNEc16Ky8x6pJDzqObed6MtZn3Nhyus
	7MDQJbUbDkFZ4hbX1CLvBx9zJSB8QMrSMKA89A1xPRALZpqLsel36AeaXr0WB8JtJ2u00FQyofd
	RI45DuGT+xSEp4l80Da/p0YXUSUwUh4/EeclFhy12Hg5afYTK4HTAxxnrgn0SDBHSN0UDYILrDT
	vqTht4GVo7YvtCrVWp/AxgVClmEZa+RQotCUESOUC2cFMoqys0t4TTkRZ2/2j/hoYwLCJEzCnT6
	ueHtahwhOsh7Npxm+ydiYPANVJ/pd8OMmhozznA37ZyLc9Z9mKhcQ6fzR6TO53DFzz6LFoM981U
	aXEeuyrGFN3bF+mKron5QGXg7xn7onhHAjv6I1uxQ1WHil1HA743gQb53AYKDn8NSAd6CQtpBrQ
	I+4Y1/zqZajeQ/1WUznAXwpdqZDnzJ7tODAxcxhmIPrLvdmSekYBKzlIKo06q3qQswM2YZ2q2mZ
	XejKwWHkeIaXBWdwZIoKicriSM0WRRom4BWLdgAA+QmhdC7XaoI78PKGFqiGmymPOsd0dskBibo
	vXtTaY2FYyBDW6gtrJBctdQZ55CwYSLo3OstwjcKWihXVm1b0/X0dBS6pgVEojCkaWxaw+UzV4l
	iOznvCjnOxd4Q9y+CbGji1/GZylbV6BuF5k+4c/wXNWCJAkXJkGMVKuCMFJM=
X-Received: by 2002:a2e:a805:0:b0:3aa:f8c7:d10f with SMTP id 38308e7fff4ca-3ae7f8d52a9mr93907481fa.3.1796067881691;
        Mon, 30 Nov 2026 11:44:41 -0800 (PST)
Received: from Lauri-G-Pro-14-M4.intra.lakuz.com (n2vuxegc87delgtevwp-1.v6.elisa-laajakaista.fi. [2001:99a:2ab:bb00:9c18:5f1f:cf38:e609])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3afa4fd8fe9sm40821241fa.2.2026.11.30.11.44.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 11:44:41 -0800 (PST)
From: Lauri Gates <lauri.gates@gmail.com>
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Eric Biggers <ebiggers@kernel.org>,
	"Theodore Y . Ts'o" <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Alexander Aring <alex.aring@gmail.com>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Christoph Hellwig <hch@infradead.org>,
	Dave Chinner <dgc@kernel.org>,
	linux-btrfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	ntfs@lists.linux.dev,
	linux-nfs@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-unionfs@vger.kernel.org
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
Date: Mon, 30 Nov 2026 21:44:35 +0200
Message-ID: <20261130194435.61572-1-lauri.gates@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <DN8RMUP6F5CI.2KSDF5TMCRO1X@gmail.com>
References: <DN8RMUP6F5CI.2KSDF5TMCRO1X@gmail.com>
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

On Mon, Nov 30, 2026 at 07:43:54PM +0100, koraynilay wrote:
> Hi, can you try with this diff and setting both get_only_masks and
> has_masks to true in ocfs2's code?

Tested. With your diff, FS_IOC_SETFLAGS sets and clears all six ocfs2
flags again, so the may-share series can drop its VFS patch.

One case broke: on a reflinked ocfs2 file, file_setattr() with
AT_FILEATTR_MASKS now fails with EOPNOTSUPP, setting or clearing
NOATIME. fileattr_set_mask_to_rmw() fills the unrequested xflags from
old_ma->fsx_xflags, which then include the read-only may-share bit. That
bit is not in FS_XFLAG_RDONLY_MASK, so it reaches ocfs2_fileattr_set(),
where fileattr_has_fsx() rejects the request.

Could you fold something like this into v4?

--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ static int fileattr_set_mask_to_rmw(struct file_kattr *fa,
 	/* RMW filesystems expect to not have any globally read-only flag. */
 	new_xflags &= ~FS_XFLAG_RDONLY_MASK;
+	/* Nor xflags FS_IOC_FSSETXATTR lacks, e.g. MAYSHARE. */
+	new_xflags &= FS_XFLAGS_MASK | FS_XFLAG_PROJID;
 
 	new_flags = xflags_to_flags(new_xflags);

PROJID stays because the code below reads it before stripping it.

With that line added, all my checks pass on xfs, ocfs2, overlayfs
metacopy files and ext4. Tree: v7.4-rc1, v3 1-3, your diff (zero
rw_mask returning -EINVAL as in your tree), the may-share series
without its VFS patch; x86_64 under QEMU.

Thanks,
Lauri
