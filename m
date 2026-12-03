Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796313576;
	b=QD08+82tT65oQHvUtU7NCQtGjnUFRXUFTEhGjWLLAQjB8MAXkl97VApVoDcIHy0nPMPq
	 rZ9ptKoW+6RT5ePCxtLT6susAf5/ZFpu45ff8Hs5hsExZEFx278Genqfevink9pxAk/JG
	 gQKaIg84dZYGvXejdGZsw/7bCMy7KPWTfh8dtai/3qu+tmZlIvDFenojll4Eek59CwfMd
	 kJgxyVolAN6fQj1tncRkNCzVmbIbnz3eqATnxSKSzkJGzkcRwU66qnpWojtGP7b15Z8wr
	 PFHyT3O7rU4SabqI2CzcBVpYufNDeMMwhIZ0QDlNkYd9lv34jFYKluC9RLS1Kxw7V3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XymPZlwqhZwEDN4MByRMPFzR4W7NqRsep1/NmZNQgBQ=;
	b=hKG+Nr6p1s2XvnAEMEQNr2hh9sYj5UbhcG9lB155K/GCZV+uyfZpJgaMHQeb7EXQyQNt
	 yJqWuFPiBBEyScWe+FsiPCCmT5kqnOJ5TPgI7uY4KzSgXx6Do++DRSTVtZ1kfgEdcJaQk
	 aCyI/HULeKBt8M6a6KpfsS8SI01KhOC5KPZNw57gvN9EA9kjUjS30GM6n1haOisgdeOfY
	 vLNZEkgO3peXZw/sPxPyRjrYlN8OJiMzT1OYEV/YkIPnN0nRF8+SS5wFQ3rXMgehLUnke
	 pwbcsktRdi5zOM3JwdFTqVglheBrqDAE3oIMONaz3AjMdHPrsw81mHO17VrBvqv/MYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M+Nfe4pE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CFA8606A685
	for <linux-unionfs@vger.kernel.org>; Thu,  3 Dec 2026 15:59:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CFA8606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M+Nfe4pE
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so34438a12.2
        for <linux-unionfs@vger.kernel.org>; Thu, 03 Dec 2026 07:59:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796313575; cv=none;
        d=google.com; s=arc-20260327;
        b=oIwGJi5Fgj75SGzC9OvBc7pHw/mi10kR6sI+ueXnA9RmpSVsHgo9iHutjb+0rv8+yw
         lLAmUsMHJm119uQ9jPxjQ1ojDySq8hcmZYgfOcn9sUpdjBmFhSnZApS931mctgdQLeuO
         oVRhmqLyJaHaY98rUjLRY+E137NCmGeikuv8yacChjU0RzneuazNMLWux7CCmUJL1Md3
         kU068DDrwNv6Lzh8oKerMsDxF3ert2BMF7zgTk5hL/5I1VVjk1udDULPsYKtx9dOB2UO
         qJBj4Gx/+rx+8MxzwX+kJneDx2tvlikOIHwtVFcWChEGMHKGNFW30GGHUoXF+XVDsv1O
         y2XQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XymPZlwqhZwEDN4MByRMPFzR4W7NqRsep1/NmZNQgBQ=;
        fh=RGllg07Qi+7463zYB5y3MRlj1TtRbfZlrgyM8jlLGlg=;
        b=dJkALNl0elTUrwI3V5vr1IQfq7HnDN84ZynNS2nD1UZ9BIyPP6NMYtvetxBAve2etV
         1XaytxYF4V1mjcpYA2ri1aZAyUrtEZYd1rLbNOJjf4mkEfn5dqg9Pdy9BKAa1K2cIeiv
         RkPwnoGgyfhLqm+J3fBYZbN0k83CTdaW81JXXOiQF45QL32Nme8ubZBZk1SdGDV5oiCu
         BEJ8HSPpFeDYmr3TFevvQclj8KnE1nusHE8ow6DwxoZd1AZGWsS2ZbvwOmZBXWMHIqDI
         jc9LzLgjaSs925T600aFtwWcG69Dew2i7xLfZVDKochesba8/tap/70YFiUXbPLbpnK5
         JLZg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796313575; x=1796918375; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XymPZlwqhZwEDN4MByRMPFzR4W7NqRsep1/NmZNQgBQ=;
        b=M+Nfe4pEQ7Xb51XPsjCUcMZnmQLHwr1FrAopl7VlLr8035K3ISf18f1t2RdylVIb6Y
         JaFGMXEkz58LfiFjkXqA3Lb0t/wfj0IhHEFx7xfi2cvyOnwBdOmDQUsdpaMHEx2lu06m
         uHaR3OIvYo5Wdqb3K1FVUi4vGINuXHZGx63Z5ZSxhFpe7tvxPdE4whSXovUBrNyQ4IzA
         9c48DiQ1ltc6WicLiR1MdzUk5o1yzHshvqdyezDNWnrmZ/yQWhnHVx/vmenu86+9ntPN
         i4OLjIDtjm/tMPnYugyIYPRwSBGncJsk12DTr6DTN2A/BYFgYOCG//WNgbLWI9U2Bhz6
         sxIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796313575; x=1796918375;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XymPZlwqhZwEDN4MByRMPFzR4W7NqRsep1/NmZNQgBQ=;
        b=nIVidayYMfgC3l/pwf5K6jDqYF/UosjtDYjEGnI6Y8mVSNnJLI3R5RLb4ezSQLC1Sf
         rXY4OnlSQ2Rp/3X9go/9WcFE/JA7XnT5ucV85IzYWrR5wHsFUHyftIWp92vwYCT7CWu0
         qTQJwB9oyDUmy5B4q6zJ10YyTEargAbzAq7dktJ5Ryu28OvshQH4ZIrK7vvy08XahGUe
         GY9n9HQERve8E6Q5eOmkSaQY4QgmlWmU3AdcD8Vlx5FPeOrn5ox8BNjuFPzASJ6Od6Cv
         x/zTyP7Pzfs7b+/skB8fJULi3BpQpwBdQ2RPvSapyZliMsF46U9XVR5iBMebEqYgIEaN
         qecQ==
X-Forwarded-Encrypted: i=1; AL+hErH8qPluVWi1UB4/OPm7XYBj4smAXAYswNqcSSkQDByJnXrK7G9nOT9Bh9+KAcXK4n+1c9RyA110xoqIDAKJ@vger.kernel.org
X-Gm-Message-State: APuU4Z/YsgTRPdVgDbuS9/8cjDu6xwxXyC6vkoNicnmVbpiattzpagqf
	GqdI3c6M4jpmTssSePf1+oVDu67FklnDV7p5ht5qL1xMUfyG17ML+s+Yhri19p3FTQAY8hw6rTp
	M3yP5zNhC6ECKCh+muX2vs247DlrhIQE=
X-Gm-Gg: AZFdTZfbEaDRswqqaWzvzGxy2aLorZceU/MH4jQpeaFr6TmjnrUdZ/UBI13Fw2nK6Gj
	NNzjU75W0JLOA9K1DxdnUJnfQxciOjp3TG0eQnZH+xaxxlaEmD3ptf6P/DnAjL/3QjlcO0eMZZu
	+XZezE9w71fMBaYJSSoxq6IxyT53eFFO8ajfgByUp8obe57nIYYOV/bHDOiOk4+ipRNXVguGFh8
	wyNJJUD9H7G9Qw8V7wsAjhDs9EBS9NuR6TyPFDSHM4VTkuA5UOuJNG/kX8rGzMKllZ1rcVqJjie
	8x6wNZD+A6Z9hLzCOtnOCUqZVJ7S81vg34qYSJ3aHnhAM2CvukMCnH8dOLEp4GVg2SAjycvdPgx
	1Dy582KIGNYi+mIHMSClpBoJ2VOCf/eoT+T+2smH0MrhHzfpWPzwhbywtjNOIBgD4AAVnsg==
X-Received: by 2002:a17:906:a099:b0:c2e:350b:7220 with SMTP id
 a640c23a62f3a-c513a99a637mr2816276966b.9.1796313574544; Thu, 03 Dec 2026
 07:59:34 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202215427.798262-1-koray.fra@gmail.com> <20261202215427.798262-5-koray.fra@gmail.com>
In-Reply-To: <20261202215427.798262-5-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 3 Dec 2026 16:59:23 +0100
X-Gm-Features: Aa3M54rFhYPTNl5dUXcJuvF5kiXBk057U0n_xXrge0mxmYPmA0lwYxkoji4PlDM
Message-ID: <CAOQ4uxghYbaZpS8_BA-8SvkNVY=wYsxTPDP3LsYCvieH_w5nBg@mail.gmail.com>
Subject: Re: [PATCH v4 4/7] fs: advertise COMPR/ENCRYPT xflags in file_getattr()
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
> Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT and update
> fileattr_fill_*() helpers so file_getattr() and FS_IOC_FSGETXATTR
> advertise them too, in preparation for upgrading fs/ntfs to the masks
> API ([1] and newer versions).
>
> Since FS_COMPR_FL is read-write only with FS_IOC_SETFLAGS for some
> filesystems, put it in FSX_RDONLY_MASK but not in FSX_COMMON,
> following the FS_XFLAG_CASEFOLD example.
>
> Since FS_ENCRYPT_FL is read-only with both FS_IOC_SETFLAGS and
> FS_IOC_FSSETXATTR/file_setattr(), put it in both FSX_RDONLY_MASK and
> FSX_COMMON, following the FS_XFLAG_VERITY example.
>
> Link: https://lore.kernel.org/20261122000856.536902-1-koray.fra@gmail.com=
/ [1]
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/file_attr.c           |  8 ++++++++
>  include/linux/fileattr.h | 18 +++++++++++++-----
>  include/uapi/linux/fs.h  |  2 ++
>  3 files changed, 23 insertions(+), 5 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index 3b3e84226f71..5e8979e2bb44 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -39,6 +39,10 @@ void fileattr_fill_xflags(struct file_kattr *fa, u32 x=
flags)
>                 fa->flags |=3D FS_VERITY_FL;
>         if (fa->fsx_xflags & FS_XFLAG_CASEFOLD)
>                 fa->flags |=3D FS_CASEFOLD_FL;
> +       if (fa->fsx_xflags & FS_XFLAG_COMPR)
> +               fa->flags |=3D FS_COMPR_FL;
> +       if (fa->fsx_xflags & FS_XFLAG_ENCRYPT)
> +               fa->flags |=3D FS_ENCRYPT_FL;
>  }
>  EXPORT_SYMBOL(fileattr_fill_xflags);
>
> @@ -71,6 +75,10 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 fl=
ags)
>                 fa->fsx_xflags |=3D FS_XFLAG_VERITY;
>         if (fa->flags & FS_CASEFOLD_FL)
>                 fa->fsx_xflags |=3D FS_XFLAG_CASEFOLD;
> +       if (fa->flags & FS_COMPR_FL)
> +               fa->fsx_xflags |=3D FS_XFLAG_COMPR;
> +       if (fa->flags & FS_ENCRYPT_FL)
> +               fa->fsx_xflags |=3D FS_XFLAG_ENCRYPT;
>  }
>  EXPORT_SYMBOL(fileattr_fill_flags);
>
> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> index 4db19556981a..898511c04f3f 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -8,21 +8,29 @@
>  #define FILE_ATTR_SIZE_VER1 40
>  #define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER1
>
> -/* Flags shared betwen flags/xflags */
> +/*
> + * FS_COMMON_FL/FSX_COMMON are preserved through an RMW cycle via either=
 UAPI
> + * flavor. They must NOT include flags that are read-write via one API f=
lavor
> + * and read-only in another (e.g. CASEFOLD, COMPR).
> + */

This comment ...

>  #define FS_COMMON_FL \
>         (FS_SYNC_FL | FS_IMMUTABLE_FL | FS_APPEND_FL | \
>          FS_NODUMP_FL | FS_NOATIME_FL | FS_DAX_FL | \
> -        FS_PROJINHERIT_FL | FS_VERITY_FL)
> +        FS_PROJINHERIT_FL | FS_VERITY_FL | FS_ENCRYPT_FL)
>
>  #define FSX_COMMON \
>         (FS_XFLAG_SYNC | FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
>          FS_XFLAG_NODUMP | FS_XFLAG_NOATIME | FS_XFLAG_DAX | \
> -        FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY)
> +        FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY | FS_XFLAG_ENCRYPT)
>
> -/* Read-only inode flags */
> +/*
> + * Read-only xflags via FS_IOC_FS[GS]ETXATTR and file_[gs]etattr().
> + * The respective flags may still be read-write via FS_IOC_SETFLAGS.
> + */

... and this one are very nice explanatory comments

THIS patch does not change their meaning it only follows it
for adding the respective flags.

Would you consider adding those comments in patch 2 which
changes the macro names and adds an explanatory comment to
FS_XFLAGS_MASK?

In either case, feel free to add

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

Thanks,
Amir.
