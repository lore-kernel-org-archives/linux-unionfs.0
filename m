Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796506327;
	b=W+h3kz67+ppTnzZxFylsSn2IAR3ifNv9J8qtkgaRkg5qH95WaB6hG+tnrRM2sIzHFE5J
	 CZOtybCKcyd0TMta5BNa1gwI/BxE36VrIMjYTTKn46odRR3idRb8FCcbp+1NINzJmG438
	 rbR2U5psFCtLtELAVvpXguA2MaYt1t/VI3Ox+Z6mtN340jaulEv4p2m7WIDQxVw1TcRbW
	 dkvpyjZ6XwcF+KHpn8pm/RnRgZYWLkcHC9thLfAqHa+4X4cFtqjmIfoOVGVe0aR26t8c6
	 dVn3QTIHWaDHBt16nNyAZZaX3EKaZ+5bbAnf4MTgVoRh3hWOuBSDAeoYVahQNtnHV7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796506327;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=80MpcT54bsosLgb21Ds10AZemAT7PmOPa+Y5n0ENWpc=;
	b=YCvoQ7J+plDiCrsl1cVFpSKcLRilJfNzLSSNb0ZEFK9jFlIl4FxWWkMrJV7emazdrF/t
	 jAZ8+m2w5zUOkBrCU/ttinWOIKiuJVpJrB3SmCsML3NqFoswDjOojXey4+hJv1/jtxk3Y
	 2YPfRUluFQUA4S/v7bd+ZHoSBaRY5XsaphXZKX3c+XWH7tvBzVII/jwIbdQ/ReEOTdy69
	 Py2y5K2iSCxEurkuZTrzLJWv5hojkxS/3OpsiI5Dk5HXM6LF3bbj6TATSsO/1knRONTYb
	 iwt8d7UAhMMVSWD7xsKTWV6t0nLo9LW082TSREhRTDJZLASLjNlJ/iwsU5ZbydqnKew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WDlL3JVY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81F00606A334
	for <linux-unionfs@vger.kernel.org>; Sat,  5 Dec 2026 21:32:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81F00606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WDlL3JVY
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso2633997a12.3
        for <linux-unionfs@vger.kernel.org>; Sat, 05 Dec 2026 13:32:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796506325; cv=none;
        d=google.com; s=arc-20260327;
        b=s2pqZ/BdksrtzvDOIm9tnwp6+GGByuWa5HsnYEyai/1sNmduy/PYzQyFsy7JpSrk2n
         L0lmTauyofSn7z6sS/hSvhdztYH9SyMbHFodgdTO3TsyhVZKNIondK1cqYfrliv5bJeB
         fDRd5mJCaOcq+RM23KKhmHOlJypkYP1LU6pW+iPqbR4lIDrJBTsYXj/BbwXdWSsq1tK7
         9Z11zsGyRGe4at7RIbHrkoTHMSoz34CAkrGfmULmqMffsZn42uyRSv52hAxiTQU545UE
         UHAyZ+z6fbUrvYP6BgD+5426WkRPSQrXGRCrkEaFcan6fuAE6LrDF2WP8zc68kfgfuhv
         26Hw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=80MpcT54bsosLgb21Ds10AZemAT7PmOPa+Y5n0ENWpc=;
        fh=xLFd2pFdzExtE4PrHt0FzMU4OO181l9ZAD676s62ad4=;
        b=i4xe2GGDYQeknZPAt1sVW2YNHjuXpUB0RzbTy55Y7cHVSf3RXHtdyMEQeF5pR6n/YI
         GtSrwZJzIqzho+ru7eJjtSQ760oleOy3bZ5lNsb5ZZOu+owZxyRemVvpgs3DZPdgMdcZ
         e7Jr2VC+7PP+oD0YWa3veqqkq04ful3M2Lvawcv4PHBi39lyMkCYDa8KwR/OuidT2D7p
         GLLm3SqEgumLJLqglQR0YxQ5EvbBeTxL1hVJevHkJFSDNZBqamETm+yMgN38F938Sl7/
         f1pNxT5rwi1UGBLLVTFVE9yMh0ZvJYbDqAEnqVxHM8KXo5l8Xu06wFV9QNfk0KM3TKlp
         gxOA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796506325; x=1797111125; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=80MpcT54bsosLgb21Ds10AZemAT7PmOPa+Y5n0ENWpc=;
        b=WDlL3JVYJP9yprNV8Jw9wXCrf4BxJYj704XyPbk1ov8cDPkL50qPXW39b6JSTeUXxN
         ukjqrRDOa4RLxEfViE1Di8aE+BwJVsrHNP2Ar5E8u7PoaJ59pfc3jB8VQaCtiLCD/qpz
         nsn3QV8G1/kVopTTsNhrP+G0mTwEydfGQTtwatZ4NnpiBZhl1OIuoNtjOGLtp6JP5KON
         qCD+eA7pLcI5rCfN4Y3Qq2wlRSDxFi3TLtVEPBTbznCzd4tXRuj1/XeXaW4sX2WQH+hV
         ImVCHreC2EeWjNKdKi1Bz77Cc7FnlO2PKcCGacyHviDLvXn+Q9+Oa+FbZdm1f7BjbJUn
         fz8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796506325; x=1797111125;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=80MpcT54bsosLgb21Ds10AZemAT7PmOPa+Y5n0ENWpc=;
        b=0G7DflAEzmBYE8q0hQIc+mjGMX++ipK9vnRapZ8PfSTK9ClG1gTnkrU8hEJfHKIUaA
         hNSMNJy36/Z45TQval9q0ZXzkumizC97Q2DShACZgg8dBqUT05ofEr+PnbHG/xK47eRz
         LbhchQamEphrRG/cCw7ksh4SPGdgw5+AchcvygcfhacE71Oao1iBwyLFjJhwlznHsJ4P
         rz/atI+YmKFYsL0E7Sk/GQRotTc3q5fNoG9OMVLnQJJgGEP/HyZzdBPxTMhhGSVN6BIL
         j0YfvVa/vkFZp7xtV+RWQZULeMl7bmfqavq6+0RFRVpuprM8RTUvDcRVrNbN7ZdhM9cN
         o4yw==
X-Forwarded-Encrypted: i=1; AL+hErG7bstUlg4JpD5hNUyXsRISgFA/xQl6ztn+sp1aMex40+wxjS8vwBtx8iY4a37gYoEL3Y65ySs8la8bfAKc@vger.kernel.org
X-Gm-Message-State: AB4q+uGuLeLB1aDO68rS+HqmLL8bqgCGYM1hzZuAFOqMLrPG8AvIXTns
	qcNr44XSm0w6xsG2C/B/+88HMyGL5Az24xTs577oJcgqDC4Zwi5Sh+DzSaqFOntAt5T/WGpkaIP
	r0CBnDh0jXb63SA1SOS+PGNZMrrn7KSY=
X-Gm-Gg: AZFdTZeMd5ZAxPyopyxf7D2BVvRkNDxqaJgdLV4mf/jH1bDebGgTWHqvN/vcAMEcOQw
	eGm4nVm8V7v5rVh5MAiYo67mo28Cqm5iViVFaZsoa0JWGY8UPHIGhaXOgYLhv8OuHH4gbX7eCPQ
	kKEYP/vFQ2s2gpW//KkD0WHfrAkjYPVb/y5/JrPf+7GI7P4LwkZ9wRawYdN1agxiH292SsZjMQj
	JJ5J1nexWhFKi89u2ToeVgkp7wJM7FlpEmw1rxjoEj+eL0QSqpZ9++ehXFv79U04QjNMn0M3PUt
	bgt02m4njZOo8Ev1RLJdrxaXtGBFPVAeIXvSGtImMAi7w1TbUhFrYJvTuVKaLY+PhSA2Hfgeqpn
	amSG5ExIicECS3tUO7392sjAhUKcRpp22TYSivvvRs+xyynkv8zCJGBtCp2UNqPtxr3cfVAHE+M
	P6JGBZrVF0CL0yXOI=
X-Received: by 2002:a05:6402:2488:b0:6b6:4dcd:967e with SMTP id
 4fb4d7f45d1cf-6bcc192c281mr3552454a12.20.1796506324754; Sat, 05 Dec 2026
 13:32:04 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-11-koray.fra@gmail.com>
 <CAOQ4uxhjfDp-dbu_BBQTqCz7jW8FLEXaGUfWnOHGai3j3_H8Pw@mail.gmail.com>
In-Reply-To: <CAOQ4uxhjfDp-dbu_BBQTqCz7jW8FLEXaGUfWnOHGai3j3_H8Pw@mail.gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 22:31:53 +0100
X-Gm-Features: Aa3M54qoJJRt8T2vGYbfmUUqylYVqMGBprPCoYYP0NjcnnSlXQfCr_PxbMVb834
Message-ID: <CAOQ4uxizqz_7VeveQ84=GFEKsP8uR_3wY+udA7L4fu1n_p6z8w@mail.gmail.com>
Subject: Re: [PATCH v5 10/12] ntfs: switch from flags to xflags in ntfs_fileattr_get/set()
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

On Sat, Dec 5, 2026 at 9:25=E2=80=AFPM Amir Goldstein <amir73il@gmail.com> =
wrote:
>
> On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
> >
> > Switch ntfs_fileattr_get() and ntfs_fileattr_set() to use FS_XFLAG_*
> > xflags instead of FS_*_FL flags.
> >
> > Add macros for NTFS specific RW and RO xflags.
> >
> > Add fileattr_fsx_ok() helper to let filesystems that support xflags
> > check for unsupported xflags and value fields being passed.
> >
> > Signed-off-by: koraynilay <koray.fra@gmail.com>
>
> This is nice :)
>
> Reviewed-by: Amir Goldstein <amir73il@gmail.com>
>
> > ---
> >
> > The robot suggested the _ok suffix and it works very well IMO.
> >
> >
> >  fs/ntfs/file.c           | 48 ++++++++++++++++++++++------------------
> >  include/linux/fileattr.h | 30 +++++++++++++++++++++++++
> >  2 files changed, 56 insertions(+), 22 deletions(-)
> >
> > diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> > index 7882e256133e..68e66e7912ca 100644
> > --- a/fs/ntfs/file.c
> > +++ b/fs/ntfs/file.c
> > @@ -150,6 +150,11 @@ int ntfs_file_release(struct inode *vi, struct fil=
e *filp)
> >         return 0;
> >  }
> >
> > +#define NTFS_RO_XFLAGS (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT | \
> > +                       FS_XFLAG_CASEFOLD)
> > +#define NTFS_RW_XFLAGS (FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
> > +                       FS_XFLAG_NOATIME | FS_XFLAG_NODUMP)
> > +
> >  /*
> >   * ntfs_fileattr_get - inode_operations::fileattr_get
> >   * @dentry: dentry to report the flags of
> > @@ -159,27 +164,27 @@ int ntfs_fileattr_get(struct dentry *dentry, stru=
ct file_kattr *fa)
> >  {
> >         struct inode *vi =3D d_inode(dentry);
> >         struct ntfs_inode *ni =3D NTFS_I(vi);
> > -       u32 flags =3D 0;
> > +       u32 xflags =3D 0;
> >
> >         if (NVolShutdown(ni->vol))
> >                 return -EIO;
> >
> >         if (NInoCompressed(ni) || NInoWofCompressed(ni))
> > -               flags |=3D FS_COMPR_FL;
> > +               xflags |=3D FS_XFLAG_COMPR;
> >         if (NInoEncrypted(ni))
> > -               flags |=3D FS_ENCRYPT_FL;
> > +               xflags |=3D FS_XFLAG_ENCRYPT;
> >         if (vi->i_flags & S_IMMUTABLE)
> > -               flags |=3D FS_IMMUTABLE_FL;
> > +               xflags |=3D FS_XFLAG_IMMUTABLE;
> >         if (vi->i_flags & S_APPEND)
> > -               flags |=3D FS_APPEND_FL;
> > +               xflags |=3D FS_XFLAG_APPEND;
> >         if (vi->i_flags & S_NOATIME)
> > -               flags |=3D FS_NOATIME_FL;
> > +               xflags |=3D FS_XFLAG_NOATIME;
> >         if (ni->linuxflags & NTFS_LINUXFLAGS_NODUMP)
> > -               flags |=3D FS_NODUMP_FL;
> > +               xflags |=3D FS_XFLAG_NODUMP;
> >         if (!NVolCaseSensitive(ni->vol))
> > -               flags |=3D FS_CASEFOLD_FL;
> > +               xflags |=3D FS_XFLAG_CASEFOLD;
> >
> > -       fileattr_fill_flags(fa, flags);
> > +       fileattr_fill_xflags(fa, xflags);
> >         return 0;
> >  }
> >
> > @@ -207,8 +212,7 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap=
, struct dentry *dentry,
> >  {
> >         struct inode *vi =3D d_inode(dentry);
> >         struct ntfs_inode *ni =3D NTFS_I(vi);
> > -       u32 allowed =3D FS_IMMUTABLE_FL | FS_APPEND_FL | FS_NODUMP_FL |
> > -                     FS_NOATIME_FL;
> > +       u32 allowed =3D NTFS_RW_XFLAGS;
> >         u32 readonly =3D 0;
> >         u32 linuxflags =3D ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
> >         unsigned int new_fl =3D 0;
> > @@ -219,43 +223,43 @@ int ntfs_fileattr_set(const struct mnt_idmap *idm=
ap, struct dentry *dentry,
> >         if (err)
> >                 return err;
> >
> > -       if (fileattr_has_fsx(fa))
> > +       if (!fileattr_fsx_ok(fa, NTFS_RW_XFLAGS | NTFS_RO_XFLAGS))
> >                 return -EOPNOTSUPP;
> >
> >         /* chattr passes the unchanged read-only flags back to us too. =
*/
> >         if (NInoCompressed(ni) || NInoWofCompressed(ni))
> > -               readonly |=3D FS_COMPR_FL;
> > +               readonly |=3D FS_XFLAG_COMPR;
> >         if (NInoEncrypted(ni))
> > -               readonly |=3D FS_ENCRYPT_FL;
> > +               readonly |=3D FS_XFLAG_ENCRYPT;
> >         if (fa->flags_valid &&
> > -           ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL)))
> > +           ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_E=
NCRYPT)))
> >                 return -EOPNOTSUPP;
> >         allowed |=3D readonly;
> >
> >         /* Case folding is a read-only, mount-wide property. */
> >         if (!NVolCaseSensitive(ni->vol))
> > -               allowed |=3D FS_CASEFOLD_FL;
> > -       if (fa->flags & ~allowed)
> > +               allowed |=3D FS_XFLAG_CASEFOLD;
> > +       if (fa->fsx_xflags & ~allowed)
> >                 return -EOPNOTSUPP;
> >
> >         forced_immutable =3D ntfs_is_forced_immutable(vi);
> > -       if (!(fa->flags & FS_IMMUTABLE_FL) && forced_immutable)
> > +       if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_immutable)
> >                 return -EPERM;
> >
> > -       if (fa->flags & FS_IMMUTABLE_FL) {
> > +       if (fa->fsx_xflags & FS_XFLAG_IMMUTABLE) {
> >                 new_fl |=3D S_IMMUTABLE;
> >                 /* Do not persist an immutable bit derived from the mou=
nt. */
> >                 if (!forced_immutable ||
> >                     (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABLE))
> >                         linuxflags |=3D NTFS_LINUXFLAGS_IMMUTABLE;
> >         }
> > -       if (fa->flags & FS_APPEND_FL) {
> > +       if (fa->fsx_xflags & FS_XFLAG_APPEND) {
> >                 new_fl |=3D S_APPEND;
> >                 linuxflags |=3D NTFS_LINUXFLAGS_APPEND;
> >         }
> > -       if (fa->flags & FS_NODUMP_FL)
> > +       if (fa->fsx_xflags & FS_XFLAG_NODUMP)
> >                 linuxflags |=3D NTFS_LINUXFLAGS_NODUMP;
> > -       if (fa->flags & FS_NOATIME_FL) {
> > +       if (fa->fsx_xflags & FS_XFLAG_NOATIME) {
> >                 new_fl |=3D S_NOATIME;
> >                 linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
> >         }
> > diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> > index 4779aaf81b9f..d62b1cafea84 100644
> > --- a/include/linux/fileattr.h
> > +++ b/include/linux/fileattr.h
> > @@ -99,6 +99,36 @@ int copy_fsxattr_to_user(const struct file_kattr *fa=
, struct fsxattr __user *ufa
> >  void fileattr_fill_xflags(struct file_kattr *fa, u32 xflags);
> >  void fileattr_fill_flags(struct file_kattr *fa, u32 flags);
> >
> > +/**
> > + * fileattr_fsx_ok - check if fileattr flags and values are supported
> > + * @fa:                pointer to the input request
> > + * @supported: bitmask of supported FS_XFLAG_* xflags
> > + *
> > + * Used in ->fileattr_set() by filesystems that support setting xflags=
 but do
> > + * not support masks.
> > + *
> > + * Return: false if @fa contains xflags not present in @supported or i=
f any
> > + * value field is non-zero while its xflag is not in @supported, true
> > + * otherwise.
> > + */
> > +static inline bool fileattr_fsx_ok(const struct file_kattr *fa,
> > +                                  const u32 supported)
> > +{
> > +       if (fa->fsx_xflags & ~supported)
> > +               return false;
> > +
> > +       if (fa->fsx_extsize && !(supported & FSX_EXTSIZE_MASK))
> > +               return false;
> > +
> > +       if (fa->fsx_projid && !(supported & FS_XFLAG_PROJID))
> > +               return false;
> > +
> > +       if (fa->fsx_cowextsize && !(supported & FS_XFLAG_COWEXTSIZE))
> > +               return false;
> > +
> > +       return true;
> > +}
> > +
> >  /**
> >   * fileattr_has_fsx - check for extended flags/attributes
> >   * @fa:                fileattr pointer
> > --

One more small improvement:
Please use fileattr_fsx_ok() for fileattr_has_fsx() to get rid of it's
awkwardness:

and also add that same "used by whom" part to its Kernel doc:

* Used in ->fileattr_set() by filesystems that do not support setting xflag=
s
* which are not converted by vfs to FS_*_FL flags.

static inline bool fileattr_has_fsx(const struct file_kattr *fa)
{
        return fa->fsx_valid && !fileattr_fsx_ok(fa, FSX_COMMON);
}

Thanks,
Amir.
