Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796317406;
	b=0s7yKnPhcpBYfu0RXiui7TPsAZztWfnbwmPPXy7tv/ceWuyHYRkecH9NXBhSzvLxgYEB
	 AjVluQJ+o1jIFPBXBUJF5dBauq/hnoKTsV4sTuvkksSylooGSn5pcmIGwXYDa73/SHyCX
	 kHnh+tfNBntec34MiDMiIZ4af06YJqha0Y4nLrkKDAUMzp423R/o7i+gmkflFSJDSZBHf
	 TZAx9Vhp+uUtXBF3Iq4/6WMBhsMB3utWUbQLOGH4FZVawWTZS3M0kjOt1Qx8IWJsBdP3b
	 fBBVEtdpfIGbBF5nxNi8bXvxs5syUHLzck81b+4yeEMI/wRX227zqAU635D3OWqxtgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nxf0fvUfwai/TjulfTBEWaZzItsLWg8tLAGS+g4dEAo=;
	b=NluGfVFtyceD0cypDuDcEJlW2FEwhQMf4ivyBz7YxNdq5k7jpGiXyVszvx8lPyjAwi7B
	 PSeufUjXcHsOXOMHVZibY2lrjqKwUJw98H/GPglchN+xmipArIjpQ8emtqZPmEdNOsk+X
	 EzwAJ6ys5jAJlZ1W1Wxumb2hlzw0MSMrIR0f73Ii9uS3Vtc1L/85IDsB26bYe19EL4ezW
	 XfEBMdZfchE/g4ghAvi2VY47t0Ooo4H8+yEeBUa2IJqRkE0WD74+iBP0Mpf4EUXcwqkjj
	 Hjy7wA040d2M4ouzCaWnxLihuwDb1BmV9GBfiyMc9U510C6PnOojQPRpYuuuj0UP/dw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xOPiOB1p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C56F606A6BA
	for <linux-unionfs@vger.kernel.org>; Thu,  3 Dec 2026 17:03:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C56F606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xOPiOB1p
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so16401796a12.0
        for <linux-unionfs@vger.kernel.org>; Thu, 03 Dec 2026 09:03:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796317404; cv=none;
        d=google.com; s=arc-20260327;
        b=Tvg3wMS+nvJWbYu59Dg3klUtkHwZwlm0bVQZocAph1XI+ohvcYLOmoojEKH8W+Klgr
         JiD/ig1YnAJc01Qc3+u7pF5JS1+iiw5QHQFY4AlT444R0Et2aWH8XY7oMGK8SBzShvPm
         mqCDjaAqgP582/LoPAQn7pm2l/3G1RFfz8dQNroedUhx2rSLm+l2h0XbX5BifTDk2uR0
         CpTQuIkGE2hQd7dNHqugqe4li1tOTl5ZkRPJnkAiluzXCwhK7GLmcx5bIV5jiFDsb4FM
         5T+AZENm2VK1v11U9JfSeQ6Nc/thfrxVegPqCpZSlb8J4amVVrLH8nVidyjaodUGkj7z
         DgBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nxf0fvUfwai/TjulfTBEWaZzItsLWg8tLAGS+g4dEAo=;
        fh=Wn555Ac2djk5wkhaaFQTWQtylZfIzXk5pk71jKZE9ns=;
        b=kYDeeNuFBKmQsQc718w6b0fRtJvS/+/aNrYA6u+gse8JiAn4KH+xpyIm3O+Hg74kKJ
         IHM9mVZ0OK98xT24akoFj35cOOSAecUPCq5gpwAoeXCjEIzXA7fjhfSI3OY5fXD3RsAQ
         71RoLnPJkDyumAqC5qst9ghhwBlDmq5cPtIi8dhpq0wSY9OSwnlcBLjEQL4DsEnvYtAL
         yAZL16202Qme1sHAep5FkekwD5BnjzL+6WGJWn0nn9f/YAmhEDR7ILs0JWGt5b+RWUHj
         bgueBW+ioTP/A382j5HQqW3Rr7ff5GMTDUCdzMWdvvvylxdlyR/FALxbkluiUg7u0Pmn
         SPZQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796317404; x=1796922204; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nxf0fvUfwai/TjulfTBEWaZzItsLWg8tLAGS+g4dEAo=;
        b=xOPiOB1psx4z4WTbEt8msalo0o4oHviQHdHixNFbIQtfODDRHoOIlOkbGz5BPCujzR
         YpWvs0mTMWy1Oi2pRQcqDC+nCTJUrKZGpnH8yqJGTTt8D10aMLDXzWEcVwyy84MU4ovT
         ZnaRWR4IP3LUuGwhsNRyrcTLz677C9b3JYq7BJFYQkfxFhHrofcdQl+DzGXvlBowE1+f
         2jyDTvRryGUXxD/EPQ6k8Yjk4p0V7S/sJ8H8QxqasbbhQ1w/CP6WHx7izARm5Rz5Tzau
         UzOtatxfZilIWzd74joR/iVLXX+ND9AAe4PUjOV+t6hWkz2NhcR95mNLkw2a5cEIc3DY
         ubBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796317404; x=1796922204;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nxf0fvUfwai/TjulfTBEWaZzItsLWg8tLAGS+g4dEAo=;
        b=jygi3RAqRqcACnpoxNbKl+WGJVxMqm3hdGofNDtfdvPvNTZnmKKPaTwReJYTxF1DDs
         y7UXRy/C04VMjGh+aSiqqjHvEdrCfYtOEFsmmteyttPBxiGjpe3gOYMjhxKP/3iWJLSS
         ChkZciXN1VERuY2pT5wnOQobDLjt+IFZCZsZ/DA0bU3z6OztccNf3P66sCJdcWh/xews
         55lJLe19hc+TjX6KDpqmFTJIDtqzH6zWz0ihINW8Fy+ZJL+aP+ee0u672Gw7aDGSK4ix
         aDBxsyxkMdRHVMuTdhExanw7DWILA0aQyCGV1h1i3DJOQOL8atsNpuzYP1YHzzsWJFck
         DqAg==
X-Forwarded-Encrypted: i=1; AL+hErGenfu1BgCqA4KWMEe8WoNCQbV/H01vyV13csYZ7XYVm0Va2yKXlbyxhPX90mSVKJEUpPoomjAyinaMqWXI@vger.kernel.org
X-Gm-Message-State: APuU4Z91EDbdCC89zGMXFmV3sNiYoNwF1gPWm35u+y+8THgy8qVP8xoc
	rGv6W3tyL61mhCEwVUo7pKbTmaXNCvU2TKyc+Emx2YY/9bXpgtxYl7+L/Qyp8B8IKUK8Vv3LQCX
	GrVdM0fHeM8Jfrb0t3rKB5OIofottHE0=
X-Gm-Gg: AZFdTZd9Uwgx7qgZI03hATN4kyPKmLPqeWqVf+gVv9vCf4u0B6/2k7ZO0RV6HcepRAh
	2+USQ+R367Rhoh/Weq1bYLm4NWRkJJSjquw408GI9sL0Tbhq31QBLTjh+ebmCeVGQABlS0gnll9
	F/p87NLKvciQ9617sNSTrlltGNYKHlCUUCCwaCRu0pwENcM7ozu1WDBbltRN2776nQqn6f/MrMT
	mN00CYlKicggcdOzIhYzhRNriQZsceSz8gA//0cBmPYhQzwJ1K7WmBITcuXq5I3gBXGgPK0yrF6
	yp2xMRevvYwMY13czKI0pYsrdNy6OUvadcrvDpXlXfe9tDn1fztC/IGg3XUGT5aV3lksl+2NSQy
	mVrvmI2LGdp/MWy8o3+QFr1QuXJfGhxnQgntdMAWfJoG+0cQSY1U/BmMVPV7DRV2+o0OE5nzLX5
	XSuv1Sr7kRRUQSbQ8=
X-Received: by 2002:aa7:c717:0:b0:6bc:ab23:98e4 with SMTP id
 4fb4d7f45d1cf-6bcab2495cbmr1095842a12.6.1796317404067; Thu, 03 Dec 2026
 09:03:24 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202215427.798262-1-koray.fra@gmail.com> <20261202215427.798262-6-koray.fra@gmail.com>
In-Reply-To: <20261202215427.798262-6-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 3 Dec 2026 18:03:12 +0100
X-Gm-Features: Aa3M54rdGuS3kpzACdYkSpWKoWPQxmMAoNvvx7TK2XjRnSyfEPFT4D3ZO52PHXc
Message-ID: <CAOQ4uxhY+UzFub5Nh24jHpaZzC-7f5W-Y__r3vJCmqOquc1xsA@mail.gmail.com>
Subject: Re: [PATCH v4 5/7] ntfs: switch from flags to xflags in ntfs_fileattr_get/set()
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> Switch ntfs_fileattr_get() and ntfs_fileattr_set() to use FS_XFLAG_*
> xflags instead of FS_*_FL flags.
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/ntfs/file.c | 44 ++++++++++++++++++++++----------------------
>  1 file changed, 22 insertions(+), 22 deletions(-)
>
> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 50be49f4c913..ca088e7d636b 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -159,27 +159,27 @@ int ntfs_fileattr_get(struct dentry *dentry, struct=
 file_kattr *fa)
>  {
>         struct inode *vi =3D d_inode(dentry);
>         struct ntfs_inode *ni =3D NTFS_I(vi);
> -       u32 flags =3D 0;
> +       u32 xflags =3D 0;
>
>         if (NVolShutdown(ni->vol))
>                 return -EIO;
>
>         if (NInoCompressed(ni) || NInoWofCompressed(ni))
> -               flags |=3D FS_COMPR_FL;
> +               xflags |=3D FS_XFLAG_COMPR;
>         if (NInoEncrypted(ni))
> -               flags |=3D FS_ENCRYPT_FL;
> +               xflags |=3D FS_XFLAG_ENCRYPT;
>         if (vi->i_flags & S_IMMUTABLE)
> -               flags |=3D FS_IMMUTABLE_FL;
> +               xflags |=3D FS_XFLAG_IMMUTABLE;
>         if (vi->i_flags & S_APPEND)
> -               flags |=3D FS_APPEND_FL;
> +               xflags |=3D FS_XFLAG_APPEND;
>         if (vi->i_flags & S_NOATIME)
> -               flags |=3D FS_NOATIME_FL;
> +               xflags |=3D FS_XFLAG_NOATIME;
>         if (ni->linuxflags & NTFS_LINUXFLAGS_NODUMP)
> -               flags |=3D FS_NODUMP_FL;
> +               xflags |=3D FS_XFLAG_NODUMP;
>         if (!NVolCaseSensitive(ni->vol))
> -               flags |=3D FS_CASEFOLD_FL;
> +               xflags |=3D FS_XFLAG_CASEFOLD;
>
> -       fileattr_fill_flags(fa, flags);
> +       fileattr_fill_xflags(fa, xflags);
>         return 0;
>  }
>
> @@ -207,8 +207,8 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, =
struct dentry *dentry,
>  {
>         struct inode *vi =3D d_inode(dentry);
>         struct ntfs_inode *ni =3D NTFS_I(vi);
> -       u32 allowed =3D FS_IMMUTABLE_FL | FS_APPEND_FL | FS_NODUMP_FL |
> -                     FS_NOATIME_FL;
> +       u32 allowed =3D FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | FS_XFLAG_N=
ODUMP |
> +                     FS_XFLAG_NOATIME;
>         u32 readonly =3D 0;
>         u32 linuxflags =3D ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
>         unsigned int new_fl =3D 0;
> @@ -219,42 +219,42 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap=
, struct dentry *dentry,
>         if (err)
>                 return err;
>
> -       if (fileattr_has_fsx(fa))
> +       if (fa->fsx_extsize || fa->fsx_cowextsize || fa->fsx_projid)
>                 return -EOPNOTSUPP;

This open coding is ugly see my comment in patch 6 about
fileattr_has_unsupported_fsx_flags().

>
>         /* chattr passes the unchanged read-only flags back to us too. */
>         if (NInoCompressed(ni) || NInoWofCompressed(ni))
> -               readonly |=3D FS_COMPR_FL;
> +               readonly |=3D FS_XFLAG_COMPR;
>         if (NInoEncrypted(ni))
> -               readonly |=3D FS_ENCRYPT_FL;
> -       if ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL))
> +               readonly |=3D FS_XFLAG_ENCRYPT;
> +       if ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_ENCR=
YPT))
>                 return -EOPNOTSUPP;

There is a mid series regression here, which is fixed by patch 6:

Setting xflags for compressed files fails with EOPNOTSUPP
because vfs clear COMPR and ntfs does not allow clearing COMPR
on compressed files.

There is already a regression in patch 4 for encrypted files.
vfs clears ENCRYPT and ntfs does not allow this.

AKAICS, ntfs is the only filesystem that enforces those restrictions
so it is the only filesystem regressed by patch 4.

The fix is to include in patch 4 the fix to ntfs:

         /* chattr passes the unchanged read-only flags back to us too. */
        if (fa->flags_valid &&
            ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL)))
                return -EOPNOTSUPP;

The if (fa->flags_valid && stays in patch 5 and goes away in patch 6.

Thanks,
Amir.
