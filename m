Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796502341;
	b=2Gtmw3+zrjRGkRlwHk6I2g7LKmUhEfuie4JqPytAKgGZDePoUfo3ifdFasqVzhFb0N0x
	 JmWCoN90hQKQs77xlygY6ay0FQDFFrE0Sn5h6kToym4tYtcIBpfC9eWdvjfdwv/5OaQwh
	 Szj3L/ziExqZi1cLHy2sX74FMxiKLukZ60BCEK3DZcctDjXtyyOkZKJdFbUr77JjbFrVE
	 56GQLafOuqd+EsNJg6u38U95HGJBxCiJdlsSNQCGy/hEqj3n5GxaYRk9Wt3aACAUtMm8o
	 wPcFz9UrKhJOQaXaw7cFCefLn/lYOrOII7oDKkdd643TzctEj7AExqJFoerUkIWNVzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796502341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/7P/3EB532pPb8wIr/089E8FBh2NqIpSAe+PjLEnoUM=;
	b=Xr71vFVadSdAG32lRRDFO6LR2wV6umlXQIBYqOqWCwwpZznlxfv7Fa+vQXXPX2ryzgb6
	 6ac469mbGSvXUrYgmwcAluoEKfKdKihuHlyeJ/RHFKjtz9sYQ5dXubxskFiv2yr9uxWNi
	 go+5fxMZ7H1Xx25C8wU/4z2hM4T+zmZFLgidbQRe5P2qwo7c+jJ+9Zy84yx/x3HT1oTI1
	 nilMcRJz/Uw44WUqlCnZN9irJ5FG5ZW/4/0obMkLaIRfgiDmAvAfQiysVJNNVtIuKHv5v
	 7uTYbm/Gs1Yx1XhbxeO7vcY+0+RAq7FT6qC6WyiFOp4XGAMew12cXJd5PK8yD1UeOUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m9Sd72hS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9559606A31F
	for <linux-unionfs@vger.kernel.org>; Sat,  5 Dec 2026 20:25:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9559606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m9Sd72hS
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so2245777a12.3
        for <linux-unionfs@vger.kernel.org>; Sat, 05 Dec 2026 12:25:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796502339; cv=none;
        d=google.com; s=arc-20260327;
        b=bOWMxGkzM48R1QIEwkq2qvQksIaTihPmlaZb0dVR2JYYWwbJvu3lkU0dIbWOhfxja3
         nF/mPthqbbfBhLdO3vdXz0F3E9IP10JTEvN7881hT50Wce027R9Ie/I9MktZbMvIVk01
         qV4t01qy+KIcjxsP93H7znHBuuz8Z704FEvaovX4YV5HqAhP6v5dsCC0854HwjipRTnK
         j53Q2YJ7c2U3C/RnYBYEHYshjzFD1DK5v1R0YHyM1oyfP6wZsf1PQgB5pqkxNeBa13A4
         zMhNcWcX56TfwyCcRFWI2zkxu9qkLDNdYoTKzE/erfyxuu0Nm26+wFt+FJ/4m4auXn8k
         ueBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/7P/3EB532pPb8wIr/089E8FBh2NqIpSAe+PjLEnoUM=;
        fh=GZ5/rH0YaVJIBGsNDvMxZX/BNqpLWIT0YSbF68MfkDQ=;
        b=KWI/Gk1idOSP+7yAQx3CCtUbVzME5CHXKy8DL53vOhCVWS3j2thpt4w0YonsSiYGLJ
         x5MO3SzzCJDWQfcF8h0U/FltEvavY/3yYX1jL7r01yKYZTPmeRa5VOz199jh9N0mhgzd
         RC8Ufvwj4MT2mnObNe8t2xJF9wsMVlGlTdm/Nd6sUvd3JvwuHNJFNcKWBthO/gW8OJ44
         HeGt5MaADkt4Xj7nkhxGpCMvaXxK1pvO1hfT3kxyUfs6HdsXyb+Z+/5m4b+/S6nxJURb
         5d9KRc4jFZlr3K8rdg37x3QYYLzf9oQmzup/YMTPtuquTsK5PdT/WXDkhuBo43uqtYgh
         xoEw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796502339; x=1797107139; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/7P/3EB532pPb8wIr/089E8FBh2NqIpSAe+PjLEnoUM=;
        b=m9Sd72hS9xu5WVZ1o9uRfK4S7OnWFkS3iKJogIqkQuBrMZdnTzKAnr8I0kHAXSA0s2
         GiaA24cZ+Ch9YDvI3MBltt1bs7eML/nP/yKg3qIcSbLy2ku6ZXK4N3dJ5pJNZSdbEA+k
         HCxZ/SFcBxNFlyZQVQ690LNkkPCL92qazk4R55WmES/H6aG4NgiBcQ5qUXGTWOzaTicF
         S0cb4KZsZUW82nbnUrcLlPRoabPkcX9Pt9nRRK2reVh69GU6KssuOFbSiRLS3Y7xlXia
         RT5M2fc7mlw+crxdJwvyyG2Zlx95DbWwvCKFDKu34O5XgthNQdqx1JFqcRQ8HV8lRwOj
         MJXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796502339; x=1797107139;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/7P/3EB532pPb8wIr/089E8FBh2NqIpSAe+PjLEnoUM=;
        b=gLSqo9wXS2b/rCFdrxSWfGNapmPd7ui8/CZMATAqXWlNNEUrsbGjPE5YtVmbnI4Y7D
         INoaDJdZLBLnKdEJZS10m4uM/sSHy0+1KRaLBuA83nLVhVkWH1DKoKGJD9UdmZgz2byD
         Af9SQqF/ugDV14aCrwZt7qtQ+iARDJOdpSeCOnah58/keQX+R2wnS89YHdxuPow7/mxp
         v84gM0e890Yl2vBibY5R3y5zl8cb1AnLprxrVmbeWcSwPfJW1WN8gwuKkO4PZ9SnYzID
         UQc14rgxTgVyGj4OTar5ktZqgBOM3Ra+M21GtHQTEFfzUv6jG6oeR9xeKp3KJm7qe6Y8
         NYKQ==
X-Forwarded-Encrypted: i=1; AL+hErHckYkObnZVSv45SU6dHHZuDxxxQQCccROuKuU6Ggrrfk83TBJTP4A8ynAUd9ffWNdtSNY8ajJn24L67anW@vger.kernel.org
X-Gm-Message-State: AB4q+uE1DQ1MlWC589ufLZMISZm+u13SsKSn05942ec/b1siiI1JOEQV
	Hp/eVimmpgMHiUCnFaIx5yw7o9bEu7jaskYl3l+TFQ/XMk5no7OF3LDt9FaWFyMMDvYvfY91UhN
	bHAsBnAzCmuFanDxXVP0A9EKqFXhjOP4=
X-Gm-Gg: AZFdTZcFzSrv/dEUa5nLtD3QRN5k1MiuiU4CH5Yk9vLz4OypPqQ9p1I2pHGtnIK4YK1
	mlmBiuzT4UZU8mLD2r/CrPvorAiaUgHgSLc95FnOPp4u67aw93uXhhceRmixHjtsE8el2r1nEQm
	JFO+46oq6HpCapSZwEdXlz8rIueTMXED67+YLdl+VgJfBdb/l3hilnRQ5OOV4NiGjTAW5PEJWED
	Xzb1pe7BEYeAHek1aRDrNOlehJMUA4se15IUf5A5RTnvq46IfYUnMJGdkV0ZNeFkGieyKcwszGJ
	0NvwOcwxnRuV1ig5VlNRbETdCAImzFkIZ7tK7MU9rvI57bG+X82eGave8O4EhF9+yITRmwE+w3K
	QMqq6r0gXjgnrdJZiBI6xWX8DQh+B6GNCjbZz4pZzfYDEEFvav3Od/whkJ1Oa8G/aN4kDEnE=
X-Received: by 2002:a05:6402:234b:b0:6bc:df72:a575 with SMTP id
 4fb4d7f45d1cf-6bcdf72b008mr1322558a12.12.1796502339260; Sat, 05 Dec 2026
 12:25:39 -0800 (PST)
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
In-Reply-To: <20261205142411.164484-11-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 21:25:27 +0100
X-Gm-Features: Aa3M54qzTN2fyZ5QmZ34rEb_wUZfHEQQ3UD8UERuHaH5fGIsoJ5CsUB-S7zpnH8
Message-ID: <CAOQ4uxhjfDp-dbu_BBQTqCz7jW8FLEXaGUfWnOHGai3j3_H8Pw@mail.gmail.com>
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

On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> Switch ntfs_fileattr_get() and ntfs_fileattr_set() to use FS_XFLAG_*
> xflags instead of FS_*_FL flags.
>
> Add macros for NTFS specific RW and RO xflags.
>
> Add fileattr_fsx_ok() helper to let filesystems that support xflags
> check for unsupported xflags and value fields being passed.
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>

This is nice :)

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

> ---
>
> The robot suggested the _ok suffix and it works very well IMO.
>
>
>  fs/ntfs/file.c           | 48 ++++++++++++++++++++++------------------
>  include/linux/fileattr.h | 30 +++++++++++++++++++++++++
>  2 files changed, 56 insertions(+), 22 deletions(-)
>
> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 7882e256133e..68e66e7912ca 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -150,6 +150,11 @@ int ntfs_file_release(struct inode *vi, struct file =
*filp)
>         return 0;
>  }
>
> +#define NTFS_RO_XFLAGS (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT | \
> +                       FS_XFLAG_CASEFOLD)
> +#define NTFS_RW_XFLAGS (FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
> +                       FS_XFLAG_NOATIME | FS_XFLAG_NODUMP)
> +
>  /*
>   * ntfs_fileattr_get - inode_operations::fileattr_get
>   * @dentry: dentry to report the flags of
> @@ -159,27 +164,27 @@ int ntfs_fileattr_get(struct dentry *dentry, struct=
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
> @@ -207,8 +212,7 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, =
struct dentry *dentry,
>  {
>         struct inode *vi =3D d_inode(dentry);
>         struct ntfs_inode *ni =3D NTFS_I(vi);
> -       u32 allowed =3D FS_IMMUTABLE_FL | FS_APPEND_FL | FS_NODUMP_FL |
> -                     FS_NOATIME_FL;
> +       u32 allowed =3D NTFS_RW_XFLAGS;
>         u32 readonly =3D 0;
>         u32 linuxflags =3D ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
>         unsigned int new_fl =3D 0;
> @@ -219,43 +223,43 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap=
, struct dentry *dentry,
>         if (err)
>                 return err;
>
> -       if (fileattr_has_fsx(fa))
> +       if (!fileattr_fsx_ok(fa, NTFS_RW_XFLAGS | NTFS_RO_XFLAGS))
>                 return -EOPNOTSUPP;
>
>         /* chattr passes the unchanged read-only flags back to us too. */
>         if (NInoCompressed(ni) || NInoWofCompressed(ni))
> -               readonly |=3D FS_COMPR_FL;
> +               readonly |=3D FS_XFLAG_COMPR;
>         if (NInoEncrypted(ni))
> -               readonly |=3D FS_ENCRYPT_FL;
> +               readonly |=3D FS_XFLAG_ENCRYPT;
>         if (fa->flags_valid &&
> -           ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL)))
> +           ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_ENC=
RYPT)))
>                 return -EOPNOTSUPP;
>         allowed |=3D readonly;
>
>         /* Case folding is a read-only, mount-wide property. */
>         if (!NVolCaseSensitive(ni->vol))
> -               allowed |=3D FS_CASEFOLD_FL;
> -       if (fa->flags & ~allowed)
> +               allowed |=3D FS_XFLAG_CASEFOLD;
> +       if (fa->fsx_xflags & ~allowed)
>                 return -EOPNOTSUPP;
>
>         forced_immutable =3D ntfs_is_forced_immutable(vi);
> -       if (!(fa->flags & FS_IMMUTABLE_FL) && forced_immutable)
> +       if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_immutable)
>                 return -EPERM;
>
> -       if (fa->flags & FS_IMMUTABLE_FL) {
> +       if (fa->fsx_xflags & FS_XFLAG_IMMUTABLE) {
>                 new_fl |=3D S_IMMUTABLE;
>                 /* Do not persist an immutable bit derived from the mount=
. */
>                 if (!forced_immutable ||
>                     (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABLE))
>                         linuxflags |=3D NTFS_LINUXFLAGS_IMMUTABLE;
>         }
> -       if (fa->flags & FS_APPEND_FL) {
> +       if (fa->fsx_xflags & FS_XFLAG_APPEND) {
>                 new_fl |=3D S_APPEND;
>                 linuxflags |=3D NTFS_LINUXFLAGS_APPEND;
>         }
> -       if (fa->flags & FS_NODUMP_FL)
> +       if (fa->fsx_xflags & FS_XFLAG_NODUMP)
>                 linuxflags |=3D NTFS_LINUXFLAGS_NODUMP;
> -       if (fa->flags & FS_NOATIME_FL) {
> +       if (fa->fsx_xflags & FS_XFLAG_NOATIME) {
>                 new_fl |=3D S_NOATIME;
>                 linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
>         }
> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> index 4779aaf81b9f..d62b1cafea84 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -99,6 +99,36 @@ int copy_fsxattr_to_user(const struct file_kattr *fa, =
struct fsxattr __user *ufa
>  void fileattr_fill_xflags(struct file_kattr *fa, u32 xflags);
>  void fileattr_fill_flags(struct file_kattr *fa, u32 flags);
>
> +/**
> + * fileattr_fsx_ok - check if fileattr flags and values are supported
> + * @fa:                pointer to the input request
> + * @supported: bitmask of supported FS_XFLAG_* xflags
> + *
> + * Used in ->fileattr_set() by filesystems that support setting xflags b=
ut do
> + * not support masks.
> + *
> + * Return: false if @fa contains xflags not present in @supported or if =
any
> + * value field is non-zero while its xflag is not in @supported, true
> + * otherwise.
> + */
> +static inline bool fileattr_fsx_ok(const struct file_kattr *fa,
> +                                  const u32 supported)
> +{
> +       if (fa->fsx_xflags & ~supported)
> +               return false;
> +
> +       if (fa->fsx_extsize && !(supported & FSX_EXTSIZE_MASK))
> +               return false;
> +
> +       if (fa->fsx_projid && !(supported & FS_XFLAG_PROJID))
> +               return false;
> +
> +       if (fa->fsx_cowextsize && !(supported & FS_XFLAG_COWEXTSIZE))
> +               return false;
> +
> +       return true;
> +}
> +
>  /**
>   * fileattr_has_fsx - check for extended flags/attributes
>   * @fa:                fileattr pointer
> --
> 2.56.1.dirty
>
