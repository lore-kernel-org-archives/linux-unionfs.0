Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795943574;
	b=AJKNNDRBfQq0CjTwf2Mh/4pHt6E1uXVdbDLZXNrpStNhso69J02KHE21auvcANHSL3Xz
	 UZ7M+UqfIZOq4qk/x9zIihOpzDsXqbZ/hY+/BALSlCca8YEtdJV8Vt3oBzbI3c3CH6qS/
	 QhnNRpODziVMBteC19HgqSP8SH2CO4mD7JkcWTv3N+b1fs7M5VAgDTXQEyxcYhnQMLOUJ
	 UQRTi59ytsC58unRmkXxFMdYoeE1fby2hPS/51RCENsKpmQvEYF9Bu/oUjt9IhzBnNg6H
	 n4AFahQdcDbIv4QuiX7ukK8zlXeIrw4gW0y1aHUJxc+0pf7GSKfVtz3kipFrooHNs0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795943574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UwnQsy88bGruDIYVm2dZ6+jjim4rqZU1tZckOU79DXA=;
	b=kXA51/VCNynhtMkSLVKrmwWCliVsUXB8UHezx8QP4354M+3783zoidjaZMV2y5S0ukT4
	 FC09eLLR+yDW0+dwo3IV6sNNIJmHLvmKdO4Klxq+XQC7fysVN4RJ6sJMmKMBh0dIzYgcT
	 hWGH+K83GYA5snxuqZynKe0mzi6jyvMiXyjzt/OuA+FIj0PYN5LMYu60p+8kgXqgS9Cun
	 4o94i4MqBmuhEVX3cAMen0fIe0vQA9WqnGbCSTGDoCsdc/u8Y/alrI0v4FadIclkIftoM
	 PvMzrJSx6MprQkUcfmcbApvd5HYSQ1H6U8lJbp2dEfMd0uTrp5jA3pLVxQZkti4FvUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xSeC380I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAAAF606A32A
	for <linux-unionfs@vger.kernel.org>; Sun, 29 Nov 2026 09:12:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAAAF606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xSeC380I
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b887ca9f5cso13548460a12.0
        for <linux-unionfs@vger.kernel.org>; Sun, 29 Nov 2026 01:12:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795943572; cv=none;
        d=google.com; s=arc-20260327;
        b=DwvC9hRuQPpJUMSmK3lKuPQlUSSIirLiH5F9GauLKp/We0r3rZSU029Kr7KInUIjaP
         zy6Rc3gn9sEoNCGjjJtJrUaicVCryEp66ZWjgYV/z4E2YSTGFYO9BmSEvs8+bU2C99NO
         MWF+7tFXWFXI9d+eCPY9CunDwYw8Qfe9oqWlcTJ27p+6ptMQs6zsg5fVuGiWHlzCL5D9
         L+wadFE77ypP7G2sG7l/rE5EbJdCekSbSCPOKYE3ki3fAAT09JT3PydXjft5amz7pNkW
         Xn6dq6u1n7i0nnTgBCw+YMtHIjm3ONOXEPztIXZqa33bWCG88BpaV53nBq+IjS/6LR74
         CQIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UwnQsy88bGruDIYVm2dZ6+jjim4rqZU1tZckOU79DXA=;
        fh=ojDDLdyAsiu32WzUwhaADgtgiNdRJOQ3lFeIO50rQK8=;
        b=CAf9NikErkTIybIogk3z9G/3wFnMb69tB0f/P2yLUwl1Ry+oZKj+C6cKQnmqOKxV3S
         J2wXTBNDgU1Twlax8+3KDXnV5g0j296ZOmxzKepI+HL98WnfazMaRuuENfVWmDSfo/eZ
         eu5pLPakItPofqUPum3KciKGZ/OooX5NJCFRM2/oqX9xhWb+bsL/GDCVKzaHqFqcUbhW
         6VlA+3XeCoG5DTNPVWh4O/xwdJMbcxO0eOtNapAhAC6IdlC7xg9JS+lIcieqq3oIsmg2
         ELTSduYtu9TFE9+Rc/2IrTnvPODVovdGFaamp9BtowULJZSDwFZCIkAe/ez/+KaGy4ty
         CtXw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795943572; x=1796548372; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UwnQsy88bGruDIYVm2dZ6+jjim4rqZU1tZckOU79DXA=;
        b=xSeC380InsuYMs5MKzUEmFRkS9ZfG57fpzxBlAFfMv9T8IqjgKN2mm6TLNmNcvgOdz
         tuMGG+wyuIpa/YUBm6u28nJyCZ2ZDMOWlXJ3LJabZM/rWipk0j6jNsMDdiHYacJZUWRj
         XVx4G7wQEr4zC9FbgEFHVCdknU3K3W/yFeVbcV4Ed+gbZFkmx+68vZR7Ypr/GzRBAXFA
         FrKfhjrVmJ8PBz1VkyL8HKC9C2vZiUpCszhx4/so/8LKFr8j0vHKmeaMQakM0aXPvGXF
         uWYXecHrPEDAAtB0lmHmzsbpaRcyTyb9BGFWtN6Hf+DLa6C/BLAUHCn/5O3+dlg70cR5
         1Eng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795943572; x=1796548372;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UwnQsy88bGruDIYVm2dZ6+jjim4rqZU1tZckOU79DXA=;
        b=lLnD2mfes2aBVVR416MHknD5yg2647t1FbrjSoF57a6qpdQzsTe6u5Vav5+vDAF2SY
         pjfc48FCrrwDCWQacl33IQWV/ScmPArqzq6tyabXFyY1/BnAs31bpZb/2//7++SavH5h
         OoTbRK3KP2oIAdhkieumBcbwV0NtU7x86h5C2u0BEUIQcF3W8DWCuxK7eeNGHstN2yA0
         oksiXnCGFfZrCsi6VnOFvICt7v6K9DnEL8F+KnoIlp7VPe+RrTwG4LIQKMfyg0w7Lu2x
         P13Mv6pYuqTZp4gczvsGzOSTo+aoTjO2PJtmv2CmQ9OlFmH892o3uRFm3F09eVRWHdlE
         /UzQ==
X-Forwarded-Encrypted: i=1; AL+hErEw/vmoDdy0Ptc5L7QUFRj0pQefHHuLFcAzFORWtVQfm2Tr3BAZuvchqJjQrIBU6GvXXCT29HtgCaUzARLc@vger.kernel.org
X-Gm-Message-State: APuU4Z9oI5oyurnZD9WvJILToI1sbnV9wdh2qSLzYDCF5ATygnZavgTU
	65vj3L83eWidZqINf3r46oAZGTuXQPS6uFmJM/D8Idue3y/OCMsVIAjyx/n7X1nFZv3F0WGRYtj
	cnnBVBDwTxf7zHMEmwABaCe1eMb/gK0A=
X-Gm-Gg: AZFdTZdHmj2n4ZjufjZpdfXt66c5Fd0QM1CXlLEv59QmYMuFlQkQwdHFmrdKPoJFboq
	dlcUviVELqRkJUSHzyQxxZ+s4OMsMmBKPavWXGvBS4glntnir6t50euNF4jy5rqmNB7pTbhHC+Y
	F+/WxVZinGHkZlbC4Sko7rf2cRCUJRhF3utLo6l5ldyL7T0hVBaf20mWtl4mqnDbZlfl8+CW5ru
	FRxF8KEA6FV1Vl1rorFqzrF7B5eA+2pUNm5DKsBrv1PHwlavzgDDnOtl1Mn4JBLVuuarjjNSl4d
	QDULy1kO83fMyI6spysoy+WzQiloE/oq8Teb1C4dBQtdsjJ7U1okD1gQTnW2rHgNQLGR5jhhcdP
	7oQvAalon5I15/V7WPV9Q2aikWR/GgJVCkx5Y2iGKojRhIT6xl9FeOPSW9xr5ZCLX7l0nzDzfzK
	6hJCRnr/r/yixdISTT
X-Received: by 2002:aa7:d849:0:b0:6b6:e6a9:bf45 with SMTP id
 4fb4d7f45d1cf-6ba37cc0d05mr15287514a12.5.1795943571872; Sun, 29 Nov 2026
 01:12:51 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-5-koray.fra@gmail.com>
In-Reply-To: <20261129024233.2361718-5-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 29 Nov 2026 10:12:40 +0100
X-Gm-Features: Aa3M54pjeJHxxAwBeb-ZLcmUKXSy9VxN5ZeKsuRbalKbX3nqGfUdWvqpdGNXJ14
Message-ID: <CAOQ4uxhDteU-jEoTk4UvXqPh-Jb3VJSo42BRMZMPo2tiU=yzNQ@mail.gmail.com>
Subject: Re: [PATCH v3 4/5] ntfs: switch to the new xflags fileattr API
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

On Sun, Nov 29, 2026 at 3:43=E2=80=AFAM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> Switch ntfs_fileattr_[gs]et() from the legacy FS_*_FL flags to the
> modern xflags (FS_XFLAG_*) fileattr API with masks.
>
> Assisted-by: Gemini:3.8-flash-high antigravity-cli-1.5.11

You know you are not required to add this tag anymore. Some vfs
maintainers would prefer that rather than specifying the model and
version of LLM to describe the how/what you used LLM in cover letter
or notes, which you already partly did.

I know how much extensive personal effort you put into this patch set
and for me this work is a great example of human+LLM synergy, but new
reviewers don't know that if the scope of "Assisted-by" is not spelled out.

So my recommendation is to drop it and add a small section in the cover let=
ter
about the essential role of LLM in auditing all the filesystems and all the
possible UAPI compatibility issues with legacy UAPI and internal vfs api.

Otherwise, this is a very clean patch and very nice reference example of
how to convert a filesystem to the new masks api.

Some minor comments below

> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/ntfs/file.c | 109 ++++++++++++++++++++++++++-----------------------
>  1 file changed, 58 insertions(+), 51 deletions(-)
>
> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 50be49f4c913..34acf9333c41 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -155,31 +155,38 @@ int ntfs_file_release(struct inode *vi, struct file=
 *filp)
>   * @dentry: dentry to report the flags of
>   * @fa: filled in with the flags of @dentry
>   */
> +#define NTFS_RO_XFLAGS (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT | \
> +                       FS_XFLAG_CASEFOLD)
> +#define NTFS_RW_XFLAGS (FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
> +                       FS_XFLAG_NOATIME | FS_XFLAG_NODUMP)
>  int ntfs_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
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
> +       fa->fsx_xflags_ro_mask =3D NTFS_RO_XFLAGS;
> +       fa->fsx_xflags_rw_mask =3D NTFS_RW_XFLAGS;
> +       fa->has_masks =3D true;
>         return 0;
>  }
>
> @@ -207,11 +214,9 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap,=
 struct dentry *dentry,
>  {
>         struct inode *vi =3D d_inode(dentry);
>         struct ntfs_inode *ni =3D NTFS_I(vi);
> -       u32 allowed =3D FS_IMMUTABLE_FL | FS_APPEND_FL | FS_NODUMP_FL |
> -                     FS_NOATIME_FL;
> -       u32 readonly =3D 0;
> -       u32 linuxflags =3D ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
> -       unsigned int new_fl =3D 0;
> +       u32 linuxflags =3D ni->linuxflags;
> +       u32 rw_user_mask =3D fa->fsx_xflags_rw_mask;
> +       unsigned int new_fl =3D 0, mask_fl =3D 0;
>         bool forced_immutable;
>         int err;
>
> @@ -219,44 +224,46 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap=
, struct dentry *dentry,
>         if (err)
>                 return err;
>
> -       if (fileattr_has_fsx(fa))
> -               return -EOPNOTSUPP;

Something about this feels wrong, meaning that the filesystem should
protect itself
from getting called with the wrong fileattr and not fully rely on vfs
to do that.

This over trust is probably part of the problems you see with overlayfs
and also creates problems with ksmbd over ntfs.

We discussed at some point a replacement for this helper - I am
not sure what exactly it should be called or exactly doing and maybe
it even needs to WARN_ON_ONCE() if an internal caller passes
unexpected fa format, because this function now expects a certain fa format=
.

> -
> -       /* chattr passes the unchanged read-only flags back to us too. */
> -       if (NInoCompressed(ni) || NInoWofCompressed(ni))
> -               readonly |=3D FS_COMPR_FL;
> -       if (NInoEncrypted(ni))
> -               readonly |=3D FS_ENCRYPT_FL;
> -       if ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL))
> -               return -EOPNOTSUPP;
> -       allowed |=3D readonly;
> -
> -       /* Case folding is a read-only, mount-wide property. */
> -       if (!NVolCaseSensitive(ni->vol))
> -               allowed |=3D FS_CASEFOLD_FL;
> -       if (fa->flags & ~allowed)
> -               return -EOPNOTSUPP;

It is very surprising to see this hunk removed when reviewing the series
backwards ;)

A commit should explain itself without relying on the reviewer keeping
context from previous patches, so the commit message needs to
explain why those protections were removed.


> -
> -       forced_immutable =3D ntfs_is_forced_immutable(vi);
> -       if (!(fa->flags & FS_IMMUTABLE_FL) && forced_immutable)
> -               return -EPERM;
> -
> -       if (fa->flags & FS_IMMUTABLE_FL) {
> -               new_fl |=3D S_IMMUTABLE;
> -               /* Do not persist an immutable bit derived from the mount=
. */
> -               if (!forced_immutable ||
> -                   (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABLE))
> -                       linuxflags |=3D NTFS_LINUXFLAGS_IMMUTABLE;
> +       if (rw_user_mask & FS_XFLAG_IMMUTABLE) {
> +               forced_immutable =3D ntfs_is_forced_immutable(vi);
> +               if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_immu=
table)
> +                       return -EPERM;
> +
> +               mask_fl |=3D S_IMMUTABLE;
> +               if (fa->fsx_xflags & FS_XFLAG_IMMUTABLE) {
> +                       new_fl |=3D S_IMMUTABLE;
> +                       /* Do not persist an immutable bit derived from t=
he mount. */
> +                       if (!forced_immutable ||
> +                           (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABLE))
> +                               linuxflags |=3D NTFS_LINUXFLAGS_IMMUTABLE=
;
> +               } else {
> +                       if (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABLE)
> +                               linuxflags &=3D ~NTFS_LINUXFLAGS_IMMUTABL=
E;
> +               }
>         }
> -       if (fa->flags & FS_APPEND_FL) {
> -               new_fl |=3D S_APPEND;
> -               linuxflags |=3D NTFS_LINUXFLAGS_APPEND;
> +       if (rw_user_mask & FS_XFLAG_APPEND) {
> +               mask_fl |=3D S_APPEND;
> +               if (fa->fsx_xflags & FS_XFLAG_APPEND) {
> +                       new_fl |=3D S_APPEND;
> +                       linuxflags |=3D NTFS_LINUXFLAGS_APPEND;
> +               } else {
> +                       linuxflags &=3D ~NTFS_LINUXFLAGS_APPEND;
> +               }
> +       }
> +       if (rw_user_mask & FS_XFLAG_NODUMP) {
> +               if (fa->fsx_xflags & FS_XFLAG_NODUMP)
> +                       linuxflags |=3D NTFS_LINUXFLAGS_NODUMP;
> +               else
> +                       linuxflags &=3D ~NTFS_LINUXFLAGS_NODUMP;
>         }
> -       if (fa->flags & FS_NODUMP_FL)
> -               linuxflags |=3D NTFS_LINUXFLAGS_NODUMP;
> -       if (fa->flags & FS_NOATIME_FL) {
> -               new_fl |=3D S_NOATIME;
> -               linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
> +       if (rw_user_mask & FS_XFLAG_NOATIME) {
> +               mask_fl |=3D S_NOATIME;
> +               if (fa->fsx_xflags & FS_XFLAG_NOATIME) {
> +                       new_fl |=3D S_NOATIME;
> +                       linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
> +               } else {
> +                       linuxflags &=3D ~NTFS_LINUXFLAGS_NOATIME;
> +               }
>         }


It's a bummer that email review has so much diffstat for what is essentiall=
y
indentation. Sometimes we need to accept that but I have a proposal
If you like it, maybe the diffstat will become even smaller.

      if (rw_user_mask & FS_XFLAG_IMMUTABLE) {
              mask_fl |=3D S_IMMUTABLE;
              linuxflags_mask |=3D NTFS_LINUXFLAGS_IMMUTABLE;
      }
      if (fa->fsx_xflags & FS_XFLAG_IMMUTABLE) {

[ no change here and no else ]

...
        err =3D ntfs_ea_set_linuxflags(vi, linuxflags & ~linuxflags_mask);

consistent with inode_set_flags(vi, new_fl, mask_fl);

Whether fa->fsx_xflags check should be logically in the nested scope
is a matter of taste. I personally like better the smaller patch which
is easier to review, but it is not a must.

Using linuxflags_mask instead of the else is definitely better IMO,
because it makes S_ flags and LINUXFLAGS handling consistent.

WDYT?

Thanks,
Amir.
