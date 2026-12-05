Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796502121;
	b=2Ar4AWEJNPhhIL3KhRKjRTc/T2DAeTDwkOFgS8aT/PW6VMmUyzfyoEWoeTLzen7vus/V
	 uVGEbO9nyVwPhcril6/vHGZ+L0CkNeU0UY+QFfKSu/k2ET55URSJ/9sZssIkxrsXihE0H
	 UtLBoOSV0imCpJcqVo/ufvSkeV0kCxyRxloGDpok/7ZIw2st+Fon6f2DchMcoJvlv5AyJ
	 1Q/VnSFdfbz0v3ISrCEXoKTgHSTdouwwSO2G2k6Wmh0gZRczDV7qiujOlsBUy+O7w6Gm6
	 jtQ8ZMth9DYgKIptTlN2WphqCC4tge0EZI8GZzN6tPoCBCj2f5QN+xc2DnrbgbseHNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796502121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SqY1fLNQroQMU6IBPv4AHuZNZ4eYKrX5ysnyM+UNwfc=;
	b=Vh/t5QYYFBFq2rddsZXUo26vNzs74E32s2TDfof1XhE1lXL6IOWlubCT34ZB6ymGGEOY
	 whlhvJLLC2gBBUBirOJllWu1SwtZ/B1eybbWadr4FLubA2iRalHmSUIyqEGraNi/0iiXW
	 bD+0+Xq/e+GfP9wb9cUyKRFWCgN93u7PkPKaKdfzEgno/6jLRPnjdis9pIvCfa0uUViVG
	 jM3B0DVaKFhMGlECNVSuW9nAocsXd6DF0f+3vaLOCpz3exuDDvKKhs1363uo9OFMXj5At
	 6syng9kcTSGWVtoFu2IJrVlnKoPKbJA9tVr0/758bZKFgReLn4oBkCmsaGYyA9ud/vQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aEE7VQkO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 914F1606A32F
	for <linux-unionfs@vger.kernel.org>; Sat,  5 Dec 2026 20:22:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 914F1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aEE7VQkO
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso2512404a12.1
        for <linux-unionfs@vger.kernel.org>; Sat, 05 Dec 2026 12:22:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796502119; cv=none;
        d=google.com; s=arc-20260327;
        b=lUxNkr9vaxr7V9NPMB9/ZrVY69tgKcBjLt3UTS0E/l+Rm56Bv4ID90lSLuo6AXNzhC
         idIAuMDwhbOi8WHPWN0ovvElqKmo0tZLspC7n8iXw+YK8YcpmMoYsU4QbeOjmII5CubO
         LMLOSrFVHqbN748De61r8+wf6xJ4Q6FBhhEI874DlFJcGAU8UtpOJRziXkuVkX4TgdpH
         QlOQQ1cD3mBoMGVA9yU5s5ywwvCFoOF7cs1jX+D56el5O9OiWOhM7bHz898ftzp+h50P
         k5NWmBsnoWlxF0MdEAGWz+GaF+RcFk+UhSspG/co9Xi1bMOdkpIPKHurAVqvaITSG/Pw
         dZIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SqY1fLNQroQMU6IBPv4AHuZNZ4eYKrX5ysnyM+UNwfc=;
        fh=5Okm37/PSbNDUgcz27zJilY305B/mk3wpejf6OSZr68=;
        b=T3FwmeGBpbc/IIev/IkvSzAMMTX0WWLt93C96mpwXbKzU+76Q2tvmo3MhMnRgtvBea
         UsSBvJwJNj6qRGc9pBX34gmWf0s9/eY1Ppn0loERR2oEE509o749wjcS3nslybNs+meR
         FA1hiPV63M47bE65fYS2F82t6eqL3y/JEjnRbZB50qauYUWph6fWWMS87riGynLdmroo
         VBio1Cqabp7lwD/komYN6d3CTNnB3t1VieyD4PCm8kk0sgXo63qYHMT4Z9bhrLU1m07B
         ZEm8Bl9ix2gJ+eiZiyhfe9Rw04AEAEghiU14qtE8Yt+HcyK5varfeecbpixIcu70pn3A
         fo2g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796502119; x=1797106919; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SqY1fLNQroQMU6IBPv4AHuZNZ4eYKrX5ysnyM+UNwfc=;
        b=aEE7VQkOnHo1XmLMeU2aBdAGYUz/Owx3Tjrjw5lxo90nKmMczaFZ6KwtDDtGFshqC8
         EcU+3KN+LnXfRu4+W3T0Az9RPWefA8K1hLjhjgym98VHELbQKx+vye4mxIp1roN3eDI2
         gJVogZcp7pCzDQSu+T/W0y92D3GxPbisAhQduDyBm9hx8p31qUVYlIn3QN3MBRX7bouD
         WTqT+S7H/EY/b6H2FFgQfPZBmiH7TkMBeTnD9BJS9qELoR4Ts3/7isxVQ/vqjhfNNGnw
         bNXqTjux9z5U6Dm6meACdXFvOpFU5odf8RSMdThnSnsubYsWKVOKTW1mjoglPQPLSVN5
         LfAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796502119; x=1797106919;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SqY1fLNQroQMU6IBPv4AHuZNZ4eYKrX5ysnyM+UNwfc=;
        b=QahJgxuRYt2qH5l/owEFryTA3MBY1exsx7Cx4EP3HIrEw2OJi/looIN+t3ewX8HElb
         DlWmkYzw26jTfudQnpAnWw9cdoDGsJCalqqz+qt+8I4RtlObtHj80MyzEqJP0Stf0S9e
         eUV+OTTXGfLOdAhJ7vodOsAruWk6zKPfh15zvZongb4ZRr36DVI4TF6Ffoj5fbYo9EUa
         WVTBjGLZgRL9hfIrWEQcG8oiES/n5G/ZhROetTFFBBZpP3hm38o92k4StTrBdLhogOq3
         icV3fS+i+gb8mtrnpSM/You0FNgiujSapy7U6NfXAolZFbd6B1oF9McTUCxKl+LudKqO
         p3gQ==
X-Forwarded-Encrypted: i=1; AL+hErERLWW/qpD/2jco2Lshl4rZzMhehGaOh/vOJ3Pq/SsFV0Ei7hVCUjQp17KrCG8vHhPw1TKghmeIr5AY9jQc@vger.kernel.org
X-Gm-Message-State: AB4q+uF9y7VjjdQIph/3n7Vi8ZWEmZbmRrcRlpv8aXrjeZVpHl1rM1bs
	Wt+iGk/6SL4wT7lwpWMg89WRjib4ScwHuSvmVJu3E6/OICjimJGZMFeAQ1xqkTbdooIvLh+wq/y
	Q9AHJ3uooEK8GSk5UWHFqCTh0tsxxzPk=
X-Gm-Gg: AZFdTZeGWYhO/0E+ZYzTmz1kmKLDwQpuzsBBUjnHUBcQesUxX+Gn1ctVjTNESv7Ojav
	51Vo62kcrgio3ry9QZB2BQm7zvOCJyA2NKPHx+XQKIItuuGkn2Iy+FTbYx+zPvADzVEWVTXkE7J
	HlesayszbrdhENHsfUKnddVMzIp0RoYQ2gPxKzwD722yNXwCCtBNhI6CyxrxvgKqTAcqGtaff8b
	qfCsK1ueGorIU5bIak1iH9BzSQKYkeDMs2DlSSLGfiHXPWhK3jMoqxQyZaXgoe/8p/66x2CSRwI
	Pi+cbnV7cFRn8X26rd3u1jMTZ7eq/N4U14Ns3iYcM0TZbkLUPuHCfKMxBlZyH4uKI1Vz5tFT+4M
	NjJPfEyHWRic37Wvdtzg+v1LeZfjrhlLQyTKfZ1Hl/UOkQDtRcyQzyZxQGoWNJs/lY6XXZg==
X-Received: by 2002:a05:6402:c9e8:b0:6bb:13af:f613 with SMTP id
 4fb4d7f45d1cf-6bcc173d793mr3693507a12.36.1796502118783; Sat, 05 Dec 2026
 12:21:58 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-10-koray.fra@gmail.com>
In-Reply-To: <20261205142411.164484-10-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 21:21:46 +0100
X-Gm-Features: Aa3M54qU6mDe2DsbqovOgF1sIeGPM_dEgsX3WoZ8IwCL_f1Nsw6bxJnEXsNOUuQ
Message-ID: <CAOQ4uxiFsxiLx6ZwFvEhSVN9v9rykc6f=U_thFTJ05Me-Dn8qQ@mail.gmail.com>
Subject: Re: [PATCH v5 09/12] fs,ntfs: advertise COMPR/ENCRYPT xflags in file_getattr()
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
> Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT and update
> fileattr_fill_*() helpers so file_getattr() and FS_IOC_FSGETXATTR
> advertise them too, in preparation for upgrading ntfs to the masks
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
> Since during FS_IOC_FSSETXATTR and file_setattr() (without masks) the
> VFS strips these new xflags (because they're both in FSX_RDONLY_MASK),
> ntfs sees this as a change on already compressed or encrypted files and
> rejects the operation. Fix this by checking for fa->flags_valid.
>
> Link: https://lore.kernel.org/20261122000856.536902-1-koray.fra@gmail.com=
/ [1]
> Reviewed-by: Amir Goldstein <amir73il@gmail.com>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>
> Amir, I kept your RVB since I just copy pasted your change, but tell me
> if I should've dropped it.

It's fine
thanks,
Amir.

>
> Thanks.
>
>  fs/file_attr.c           | 8 ++++++++
>  fs/ntfs/file.c           | 3 ++-
>  include/linux/fileattr.h | 9 +++++----
>  include/uapi/linux/fs.h  | 2 ++
>  4 files changed, 17 insertions(+), 5 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index 7ca19364d8c9..fe420e350bc7 100644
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
> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 50be49f4c913..7882e256133e 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -227,7 +227,8 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, =
struct dentry *dentry,
>                 readonly |=3D FS_COMPR_FL;
>         if (NInoEncrypted(ni))
>                 readonly |=3D FS_ENCRYPT_FL;
> -       if ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL))
> +       if (fa->flags_valid &&
> +           ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL)))
>                 return -EOPNOTSUPP;
>         allowed |=3D readonly;
>
> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> index 3a8a00545686..4779aaf81b9f 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -11,17 +11,17 @@
>  /*
>   * FS_COMMON_FL/FSX_COMMON are preserved through an RMW cycle via either=
 UAPI
>   * flavor. They must NOT include flags that are read-write via one API f=
lavor
> - * and read-only in another (e.g. CASEFOLD).
> + * and read-only in another (e.g. CASEFOLD, COMPR).
>   */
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
>  /*
>   * Read-only xflags via FS_IOC_FS[GS]ETXATTR and file_[gs]etattr().
> @@ -29,7 +29,8 @@
>   */
>  #define FSX_RDONLY_MASK \
>         (FS_XFLAG_PREALLOC | FS_XFLAG_HASATTR | FS_XFLAG_VERITY | \
> -        FS_XFLAG_CASEFOLD | FS_XFLAG_CASENONPRESERVING)
> +        FS_XFLAG_CASEFOLD | FS_XFLAG_CASENONPRESERVING | FS_XFLAG_ENCRYP=
T | \
> +        FS_XFLAG_COMPR)
>
>  /* Flags to indicate valid value of fsx_ fields */
>  #define FSX_VALUES_MASK \
> diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
> index 337bb00b0e64..54d970dd30dc 100644
> --- a/include/uapi/linux/fs.h
> +++ b/include/uapi/linux/fs.h
> @@ -295,6 +295,8 @@ struct file_attr {
>  #define FS_XFLAG_CASEFOLD      0x00040000      /* case-insensitive looku=
ps */
>  #define FS_XFLAG_CASENONPRESERVING 0x00080000  /* case not preserved */
>  #define FS_XFLAG_PROJID                0x00100000      /* project ID */
> +#define FS_XFLAG_COMPR         0x00200000      /* Compress file */
> +#define FS_XFLAG_ENCRYPT       0x00400000      /* Encrypted file */
>
>  #define FS_XFLAG_HASATTR       0x80000000      /* no DIFLAG for this   *=
/
>
> --
> 2.56.1.dirty
>
