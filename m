Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796316969;
	b=vmBwZTPwf+btrZFXM4fn1Ns7gmiiYOHGKOp+gSaOtZeFTpOoZ1VZHMp7dgJa/4QqgBIa
	 tTPfsX5VnQAA1HbOljit4ALvpazyxRQOhZjAt1WEfxMCmCmt/AQ4hLRy+Brilxy8uIKh1
	 KPLERqdoAZRYzhTAMQ0rxn/3D2whbfzXNhi9dG6HprciwQKjtolwW3bI/Sxmz0JkSEHtw
	 O+flgTBIF1AxRkXez1Sucm48fxb4dF/E998dReyUrumf7UZxxdnqPQlt6Q644XtTqGkx5
	 pyMTH8eYQ879z+P+6/ScqBzwO7rT8oIfdr0iIxZis0GSyq7EnV6Hw0Eypz71rAU7Q9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ILBzwGq7XvSGWah35i61fw67BFNLJPfKy+nDm9/S4rI=;
	b=gBpxljfCJ0YiFD+RntM6No+z0pYcbo61sa5X1vfrj4ogo4oDS4DUd8xM452mVoXhgYwK
	 H6Rh0y6YEw2tN3FJGqlLnw1HgvLGshWzXwWvRDuL+tlgNvRQ7t9KzQkgCQ4VenxkHxnD4
	 Na2sTm/xqSj2AR3FSC2f40KAAP7SZ38LkBHX1h3Uw/f18KVdp6mVhfXlrKNBkedSDtMOF
	 8oRWEl7mxg8e1DKi7AvvetYZ2pfou4Hdcp4bo2Umc9SV6WOXbASCSXpAqJmqmfkPphssK
	 2i+kTGWnBXAGYG4izpP0sIG5QfeD0z+ZvxnkquTusfmCLc+G32VL09/39RgyCoZxl6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tjy18xyv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46DB4606A681
	for <linux-unionfs@vger.kernel.org>; Thu,  3 Dec 2026 16:56:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46DB4606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tjy18xyv
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c4d28f75d62so15885566b.0
        for <linux-unionfs@vger.kernel.org>; Thu, 03 Dec 2026 08:56:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796316968; cv=none;
        d=google.com; s=arc-20260327;
        b=K0idrwZhrV8oks4AWr0ECSzBMEG9p/Nfz6hkStxG+UhrSMaCgLxI5ZQusx3OeBrePn
         c/Nwf9tZKZX7leuuGGwHXYhFCgMbDB3MxHtJbtHUn92mtRRHtn3AylTEDhO7VTeJPdaY
         PsTcmfozIY1rBKkFS9FHKrvOvimeEKlC7GAfylCvyDzn/Lg8lraS5adguPQbcXveZazv
         dpjVbMXM5WPo5JP94Fp291H6CTgx7zsiMIw9YpzQ+/qU2gIb0j2HlmffH9vvZsOhFN5p
         GtR++CksG3loATtVRTjtSIvjqVUcdG+QQTw0ktCAoDmr31g0n05ZKnBUwwnpF713RN2+
         fxow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ILBzwGq7XvSGWah35i61fw67BFNLJPfKy+nDm9/S4rI=;
        fh=OLN7TxhgAW2yj2FHmKcCIx5EDq3WG+Dac2Q9prhj4cQ=;
        b=IPPF6B1B5B6LAsGEFpHLMIcQvwivJECugux3P0D/o82ZDWe4LnqL83CthCtwkMJxvp
         ChRhe1MZ4npSDcZ5YawXqqexmwJfA3hXLIDPmzuwPNQ6V+3G+2CHt/CzGt2Ijx0d+7/0
         dyLkM+cS4T1JemewJsNYHlnc9/CLl/2LAVhXlJbszSZirrxAU+hHqZZQ6++Wa7R3xjdG
         04ponuvIC8WbXMPx+hPFhMUEMzUeUhH0bjb9zUpbvJT4Tpy2YRMbTICWq7wb4bMUAUoT
         9t8dft4O9PFjP9WxqHSr8BuQq0bJPuYsgq92024fQ6yTM7O3V0kZBHVgP6HhP5xfUqnO
         7ngw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796316968; x=1796921768; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ILBzwGq7XvSGWah35i61fw67BFNLJPfKy+nDm9/S4rI=;
        b=tjy18xyvxyPmT7xyCDl0Mg72ofGQMBe6qYCNDl+j3pmlFo/zqBAwRfT0wsJ8mnSH9M
         P86pJpgBTc2hG/XPZKSSVy9Fb0zUKdsBxQourFrd5x7m+VVSbTMxWb9uw4pT1HyS5Iie
         6rIYMhS+nj3zDzVAjqJBBSoMB7FFmYHl+7wseq5seD/ryWXLHP3O0LvmZOgi1nyW+xeQ
         pC+tJBkBPC1B+yB+bsZhSXCEynMju9YDhRseg99lHEF0+E9W13xIvSt0tFzirUBBjVYK
         nEZ6yt2JlKcLWLAznP6GvmQLSM+x5NlcVTnozyCnGENsNGP2P9357zN72zFCPDfw6cvz
         Fy0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316968; x=1796921768;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ILBzwGq7XvSGWah35i61fw67BFNLJPfKy+nDm9/S4rI=;
        b=F2b/nXZsFsoOJU3OpxX7RAAd/DPeq75k2kyq9UQe0EtBoZGOzzS/dzP93IccLTpSQS
         PpIztPgOenTK9ZPxJNto42eQT+d0d06lwnB3C7t0ldrbpbMeCWwj4bRezM1wTKuZ4n2U
         ZUAD3SWiXI4zu0kt8xrfelEiKdjDJ7qB0UyxtritQmCjMe6hln7Qzz0TokMotBWn6v6n
         XSbqYew1Vicwmora5xMmY1vCsfaZkUQfnmSN/fFSOlVEXZcrHmW/bNMFPpyH6pHyRFsr
         tTjiNVGetVkB0TdI5jOlZe5/NElnVq5JWA+GGdkiv9f+V12oGaJc8CFBzTEs6NG2lf3Z
         bTBA==
X-Forwarded-Encrypted: i=1; AL+hErFIQ+eET/d3BC9hGePiaQPmi3alE8tQHd6yHLfYkip6sekdJujwCvhXM2zbrGlrymWSxjEdAKsXcF3utVWO@vger.kernel.org
X-Gm-Message-State: APuU4Z9lB51GgyleEFx2M8/15KCUhe+EmlHEiI/1EhqGMpJUXCLyvWjV
	WKiYSbY6FzREPN7+u70chh8hRr5il1xbd3Fdu5hcMmI1kBZQHT4UnKOTtOIaJDfWbk1e1pc/s+e
	VFSdcf6eZKlNOxwAI/1AYrK8FceUw7Lw=
X-Gm-Gg: AZFdTZcChHlEpJsLqLXpdfU8CkOWvhT79Zld/irO5p2TkDDMxvKr1x20wck8Xs5mjEK
	xJjHwrPaqkJ9Yh2ReWYzmF7e4myWHKBHsi4p6hRpL/zhG0TT0CeHXX3K2zGeim/TjSUPfnU1T6h
	KSp4DIjSgZct3H7OJZKehoieuvH4vNu271yiLiMvczENHsVmgif66LNEHgNBxghlweFmqz80sdR
	NuX5/v6vMUHKdu4TMhqXpYpPBr/RKx/1Itca4yYYvfifq0+FvXxNFbX65bl184Y7ob2aVhns8cF
	KTFpU5zkyV6fr+DE5x9jCTgD9oYL73TyA+KADNtoBnxhcvZlU4p0Q/BoUpw36r40B266tkdrTFs
	HybtkHxJZLH6KEXRMEp4qaBYJNSl7NG7sOfS32Fe4e0yhjLlQ3FEimt2HHLZLJYyKMy9CoQ==
X-Received: by 2002:a17:906:c144:b0:c51:fc9f:7073 with SMTP id
 a640c23a62f3a-c51fc9f887bmr1185096066b.11.1796316967587; Thu, 03 Dec 2026
 08:56:07 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202215427.798262-1-koray.fra@gmail.com> <20261202215427.798262-7-koray.fra@gmail.com>
In-Reply-To: <20261202215427.798262-7-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 3 Dec 2026 17:55:55 +0100
X-Gm-Features: Aa3M54pcr6arMj81EPbPomwtouEPlDiy1BDxA5znfyjngCePxLQfI36jwUcuaag
Message-ID: <CAOQ4uxj-fy+Js_03YGQdpgb=nje6K583wZC_wRgrEbwShPqEAA@mail.gmail.com>
Subject: Re: [PATCH v4 6/7] ntfs: support the fileattr API masks in ntfs_fileattr_get/set()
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
> Add support for the new fileattr API with masks in ntfs_fileattr_get()
> and ntfs_fileattr_set().
>
> To check for unsupported xflags, add fileattr_has_invalid_fsx_masks()
> helper and use it in place of the previous checks in ntfs_fileattr_set().
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/ntfs/file.c           | 72 +++++++++++++++++++++++-----------------
>  include/linux/fileattr.h | 31 +++++++++++++++++
>  2 files changed, 72 insertions(+), 31 deletions(-)
>
> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index ca088e7d636b..44c025c7280a 100644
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

I think you may have misunderstood or missed my comments about introducing =
those
in the prep patch, or maybe I missed your answer, so I will repeat it here.
Include the above and below in the prep patch...

#define NTFS_XFLAGS (NTFS_RO_XFLAGS | NTFS_RW_XFLAGS)

> +
>  /*
>   * ntfs_fileattr_get - inode_operations::fileattr_get
>   * @dentry: dentry to report the flags of
> @@ -180,6 +185,9 @@ int ntfs_fileattr_get(struct dentry *dentry, struct f=
ile_kattr *fa)
>                 xflags |=3D FS_XFLAG_CASEFOLD;
>
>         fileattr_fill_xflags(fa, xflags);
> +       fa->fsx_xflags_ro_mask =3D NTFS_RO_XFLAGS;
> +       fa->fsx_xflags_rw_mask =3D NTFS_RW_XFLAGS;
> +       fa->has_masks =3D true;
>         return 0;
>  }
>
> @@ -207,65 +215,67 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap=
, struct dentry *dentry,
>  {
>         struct inode *vi =3D d_inode(dentry);
>         struct ntfs_inode *ni =3D NTFS_I(vi);
> -       u32 allowed =3D FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | FS_XFLAG_N=
ODUMP |
> -                     FS_XFLAG_NOATIME;
> -       u32 readonly =3D 0;
> -       u32 linuxflags =3D ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
> -       unsigned int new_fl =3D 0;
> -       bool forced_immutable;
> +       u32 linuxflags =3D ni->linuxflags;
> +       u32 rw_user_mask =3D fa->fsx_xflags_rw_mask;
> +       unsigned int new_fl =3D 0, mask_fl =3D 0;
> +       unsigned int new_linuxflags =3D 0, mask_linuxflags =3D 0;
> +       bool forced_immutable =3D false;
>         int err;
>
>         err =3D ntfs_emergency_state(ni->vol);
>         if (err)
>                 return err;
>
> -       if (fa->fsx_extsize || fa->fsx_cowextsize || fa->fsx_projid)
> -               return -EOPNOTSUPP;
> -
> -       /* chattr passes the unchanged read-only flags back to us too. */
> -       if (NInoCompressed(ni) || NInoWofCompressed(ni))
> -               readonly |=3D FS_XFLAG_COMPR;
> -       if (NInoEncrypted(ni))
> -               readonly |=3D FS_XFLAG_ENCRYPT;
> -       if ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_ENCR=
YPT))
> +       if (fileattr_has_invalid_fsx_masks(fa, NTFS_RW_XFLAGS, NTFS_RO_XF=
LAGS))

If has INVAL flag return EOPNOPSUPP? do you read how weird that sounds?
Why not has_unsupported_?

Also if you use the fileattr_has_unsupported_fsx_flags() (see below)
in prep patch,
this patch becomes:

-        if (fileattr_has_unsupported_fsx_flags(fa, NTFS_XFLAGS)
+       if (fileattr_has_unsupported_fsx_masks(fa, NTFS_RW_XFLAGS,
NTFS_RO_XFLAGS))

Do you see what I mean?

>                 return -EOPNOTSUPP;
> -       allowed |=3D readonly;
>
> -       /* Case folding is a read-only, mount-wide property. */
> -       if (!NVolCaseSensitive(ni->vol))
> -               allowed |=3D FS_XFLAG_CASEFOLD;
> -       if (fa->fsx_xflags & ~allowed)
> -               return -EOPNOTSUPP;
> -
> -       forced_immutable =3D ntfs_is_forced_immutable(vi);
> -       if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_immutable)
> -               return -EPERM;
> +       if (rw_user_mask & FS_XFLAG_IMMUTABLE) {
> +               forced_immutable =3D ntfs_is_forced_immutable(vi);
> +               if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_immu=
table)
> +                       return -EPERM;
>
> +               mask_fl |=3D S_IMMUTABLE;
> +               mask_linuxflags |=3D NTFS_LINUXFLAGS_IMMUTABLE;
> +       }
>         if (fa->fsx_xflags & FS_XFLAG_IMMUTABLE) {
>                 new_fl |=3D S_IMMUTABLE;
>                 /* Do not persist an immutable bit derived from the mount=
. */
>                 if (!forced_immutable ||
>                     (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABLE))
> -                       linuxflags |=3D NTFS_LINUXFLAGS_IMMUTABLE;
> +                       new_linuxflags |=3D NTFS_LINUXFLAGS_IMMUTABLE;
> +       }
> +
> +       if (rw_user_mask & FS_XFLAG_APPEND) {
> +               mask_fl |=3D S_APPEND;
> +               mask_linuxflags |=3D NTFS_LINUXFLAGS_APPEND;
>         }
>         if (fa->fsx_xflags & FS_XFLAG_APPEND) {
>                 new_fl |=3D S_APPEND;
> -               linuxflags |=3D NTFS_LINUXFLAGS_APPEND;
> +               new_linuxflags |=3D NTFS_LINUXFLAGS_APPEND;
>         }
> +
> +       if (rw_user_mask & FS_XFLAG_NODUMP)
> +               mask_linuxflags |=3D NTFS_LINUXFLAGS_NODUMP;
>         if (fa->fsx_xflags & FS_XFLAG_NODUMP)
> -               linuxflags |=3D NTFS_LINUXFLAGS_NODUMP;
> +               new_linuxflags |=3D NTFS_LINUXFLAGS_NODUMP;
> +
> +       if (rw_user_mask & FS_XFLAG_NOATIME) {
> +               mask_fl |=3D S_NOATIME;
> +               mask_linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
> +       }
>         if (fa->fsx_xflags & FS_XFLAG_NOATIME) {
>                 new_fl |=3D S_NOATIME;
> -               linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
> +               new_linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
>         }
>
>         mutex_lock(&ni->mrec_lock);
> -       err =3D ntfs_ea_set_linuxflags(vi, linuxflags);
> +       new_linuxflags |=3D linuxflags & ~mask_linuxflags;
> +       err =3D ntfs_ea_set_linuxflags(vi, new_linuxflags);
>         mutex_unlock(&ni->mrec_lock);
>         if (err)
>                 return err;
>
> -       inode_set_flags(vi, new_fl, S_IMMUTABLE | S_APPEND | S_NOATIME);
> +       inode_set_flags(vi, new_fl, mask_fl);
>         inode_set_ctime_current(vi);
>         mark_inode_dirty(vi);
>         return 0;
> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> index 898511c04f3f..2f9b9fed1600 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -95,6 +95,37 @@ int copy_fsxattr_to_user(const struct file_kattr *fa, =
struct fsxattr __user *ufa
>  void fileattr_fill_xflags(struct file_kattr *fa, u32 xflags);
>  void fileattr_fill_flags(struct file_kattr *fa, u32 flags);
>

This would be the helper introduced in prep patch:
(document that it is used from set methods of fs that support setting
fsx flags but do not support masks)

static inline bool fileattr_has_unsupported_fsx_flags(const struct
file_kattr *fa,
                                                      u32 supported)
{
        if (fa->fsx_xflags & ~supported)
                return true;
        if (fa->fsx_extsize &&
            !(supported & (FS_XFLAG_EXTSIZE | FS_XFLAG_EXTSZINHERIT)))
                return true;
        if (fa->fsx_projid && !(supported & FS_XFLAG_PROJID))
                return true;
        if (fa->fsx_cowextsize && !(supported & FS_XFLAG_COWEXTSIZE))
                return true;
        return false;
}

> +static inline bool fileattr_has_invalid_fsx_masks(const struct file_katt=
r *fa,
> +                                                 const u32 allowed_rw,
> +                                                 const u32 allowed_ro)

This should be fileattr_has_unsupported_fsx_masks()
and document it would typically be used as a gate in
filesystem set methods which support the masks in set.

> +{
> +       const u32 allowed_all =3D allowed_rw | allowed_ro;
> +
> +       if (WARN_ON_ONCE(!fa->fsx_valid || !fa->has_masks))
> +               return true;
> +
> +       if (WARN_ON_ONCE((fa->fsx_xflags & allowed_rw) & ~fa->fsx_xflags_=
rw_mask))
> +               return true;
> +
> +       if (fa->fsx_xflags_rw_mask & ~allowed_rw)
> +               return true;
> +

        return fileattr_has_unsupported_fsx_flags(fa, allowed_rw | allowed_=
ro);
}

Do you see what I mean?

Thanks,
Amir.
