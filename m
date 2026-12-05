Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796508925;
	b=fuCQklqYUdyLsPHMaKoXE3KlM8a4Ca3YoEYZjh2/p8VIUrpIXLt7YMMu4T9sEUfZKVAj
	 FHw5WC3VnJN5qbaFY84o0h5kXv/XkO3nQyjd8UJdjR6rgjH9otkaFVJVqpHc1fKlk4+rD
	 BDWarZNukN7f1gyeYetOyeVkpjqhXmjavOzVJAFpwzW3unu34an6VDXfiYtdvgNnUsnpV
	 JM87WIswIhY3/H2n+c9Yd6b+Vc1oArG4ZRVO+VfplZY9BqxN06UVWETYsZnlk05X2k8QT
	 ftYUX00TipfzG8vWreXUvlC85Va3kQQKlqZEyAWkx8aNw6d16YnmA3N5kgJtKjJss5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796508925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=58+RPrbz0WbidIPhVoqY0ImXNnyW+CLoEx6TxifBC8M=;
	b=mL3oBFP8I8Hd4FkP66+RL0tZBqxHK02f6yOib/YYSRKHLSIZSoE5coYHkRp8Lnhwgn7h
	 nF6S7fDpdohtDFgmhsc2QgwLUihPsdVOqkOhbYClA8+7drmrDtIH4bPllIsRxrymJ5lPr
	 O3rPE3Ql51IHxPAVWSok7VEquz1RyH2o8KqV0K+NTWkiU6ZYj9XrlD/T87s9yBucq3HVL
	 jPFWKZXXrr2bIntFUGvvvQqlZUAdmku95EypXBLFlQvLTW8E9/y1U3JXtDwyyEdWghzeP
	 gx9k8gWOTvbIdD/idN7m0fqRdLKcZI0Ds3dfr59ahduJVsUN7I81c9oKBL1jtGA/stQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nXivDgd3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E681D606A31F
	for <linux-unionfs@vger.kernel.org>; Sat,  5 Dec 2026 22:15:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E681D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nXivDgd3
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so3005216a12.1
        for <linux-unionfs@vger.kernel.org>; Sat, 05 Dec 2026 14:15:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796508923; cv=none;
        d=google.com; s=arc-20260327;
        b=PhsytJ4QDiDpomsh14gtCVGtIlRbkpWW5MIwUpvfR4JVJBRjKQCvVVWP2ffk00tPz4
         RureUfgBY/QIKuamFtyhMzcZ6NcT+PZtS7jnqDeRtgJ1j2WywUQxkEvnbansEnJOFq6v
         4cdSB4mcH+3cyS1fNKyhFsZ13fApvn7r4rKdnQqFLV6Wm50PISRChj0hTNXvSGQWSADd
         jQX4d0TxHGBS7ilrajjnSmDBFll0OQbL/M/75BKDlxNY1H23nQVYD+lTv/yYwuf9+k0b
         juVojVv5XCEAOAHrvKKBJWj2iuEkosHmMutKL8xIMZjui0gEr+EbJ9Tz5IlQry470/uK
         U6+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=58+RPrbz0WbidIPhVoqY0ImXNnyW+CLoEx6TxifBC8M=;
        fh=bCNZ+UUNnsWaODHJzAav7JpkQqPVNa/j03fu68gZIfA=;
        b=Jx+R8vT+ihIIUo95dDmlJGfRwA2KwhQpRJX4GEhKtqXVqyzBf02Q6rDNMOv7rxzpdp
         s5WsrroOAMO0DX4diYLGV3zcOaauLDUo6hVvLjeYEhE2MQ6kMI0hyT8S0w2zAo2buV+J
         TSn/59s8mEqIlzauj/6MTcLWmYTJJhttlaOjIK6+i5JBt7wOH5lUZKLZFBFsVY7iRcvO
         I8VCtLUCQjpObIowJk+Y62LPWVuARstyN2uKgrug9w7v4ncX03xWJfc9TtSsJA3LzOzV
         k6BcwWo7Rpe+Iaz3lpvUSlzW5Car1WFYmCb+kR1WybuLOa6wITgEMA6Slw4a9wNMS88N
         t/rw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796508923; x=1797113723; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=58+RPrbz0WbidIPhVoqY0ImXNnyW+CLoEx6TxifBC8M=;
        b=nXivDgd3Vm7cyhMY0g/kwqEhYT4D0zdsM8UgK+9l/pBrhV0YVWOVJJBiFDhPAh+2MI
         L/KCoihm/WEjYkWT4w0IjCriLZMgytTUImIO1xDngE89BFa+RU8Ei5oWqQ/3K+y7eAbo
         6Gvi3N1/SjViJ7l/hmLo41OzJzpQfmj3/kelQqnHMSf1lVbtZYq+zXGXLBWIMfTtMBvY
         Qutx+nUI95Y4aVkrUwGUef90rOKoi+1PRYEtJoVygdtJI7Z8ZABrYQggQHkYjPCo+42o
         8qxNVS6j97a+4j1oYTTdwGODot2e2pjtyeAqxnwTwigqY4VI4PBQ7m1hLeGA7dPhzGic
         KdGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796508923; x=1797113723;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=58+RPrbz0WbidIPhVoqY0ImXNnyW+CLoEx6TxifBC8M=;
        b=gGwzQJX+saGhAgLfu3Byc+4gRrChX8GF/UjitMaKB0SAqpTnwJ/qzLeCaPdx+0q3iN
         +MZWaBo0lm/K1GLt8WXJbLX3y97ANHK5/5Kwn2YKT8OuC/7oEnyCy2hurFKL9MakJvQi
         X01N+kBDQ9Jndjjhwhs/PyIZUZujkvw8AiUWpS2Hv/MHM9HlCljRYGGpuqnCg+h4KdAh
         WVPC6In/a15giP3WDXn/6tDlSdlpUdoOICv+/d7FXnv8HnLO52vWPj8CkIyOtnSI7Zbs
         JZfnVp8pog1A3GTC9ubYXLMIvEDuDaUTbV6g2OEm0tVgXgZKkUTn93Mulg/T/Y6bOqvv
         dU3A==
X-Forwarded-Encrypted: i=1; AL+hErEsgZeKmS4JglIrRIutRH7xtkx0wR9TttaW5rIGm5v38rpEa9hh9+BjxaL7vvTKP0jLO7kVsb4WaJmXrm19@vger.kernel.org
X-Gm-Message-State: AB4q+uF4zCiuDH7LzKda13DjHXy8QxKesP1BH5lOiDtSi2WSLITLv+Po
	HqH9CcKgqz5S4RmKgL/9x1NzVr/3ma8Y0VxeIgP6Nj7JbHOLFOHD+Lt3u72YJEC/6uuLhl+KLK3
	JGooJthjetdz+cIY9JwgrFrwwPQQGKoU=
X-Gm-Gg: AZFdTZcweebsFNuSsiFCnUaZPeA3yG1UTUKOXbdQ+vwRPxNfR5R17GKKIpZfcawEUXA
	2i3GpMW1mjeAz0p4BVCnsskb9yXgNEZd3+YR3O5GUgRL2v6yRHbjenwtPOG77ApfvAojiluPUz7
	eA+p67GGaU83/bXYvPGtOeOWH+evXrO0gzX7E59Tyu2FVAMdDfgf68j4zvENo1eF2bdLeTBFrtD
	QsQ/B8CNI2viQacEl+B6Ubifc1JUZQWvY/obe0RtaykQd5Y83FPPNrR8umByCQI/Qlr5ODJqJum
	3ovK24LomZ+fD0G7IRYTWdwn0Sxj0ZjMysuHanpfUQXuE/R46X4IFnWTaEIpgMSSJGvTrDELshI
	2DFy87wKbROcFsIYcXb5f2AIz3hbWjnVUbsJK+eCBEUoe49Xn1igg/aAeeCf34TJXiIt7/g==
X-Received: by 2002:a05:6402:1952:b0:6bc:786e:7cfb with SMTP id
 4fb4d7f45d1cf-6bcc125e79dmr3573997a12.33.1796508923162; Sat, 05 Dec 2026
 14:15:23 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-4-koray.fra@gmail.com>
In-Reply-To: <20261205142411.164484-4-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 23:15:12 +0100
X-Gm-Features: Aa3M54polua73kDQsENCUFsmLgu8k9-cM1zwNi3a8stLrEqnvxJKQ1_-UgkUgwI
Message-ID: <CAOQ4uxiuzwfhXMNFFvKL6ad43VU3pD7goY-SvntruazWEB9D3g@mail.gmail.com>
Subject: Re: [PATCH v5 03/12] fs: move fileattr sizes out of uapi and factor
 out set_preserve()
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

On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> Move FILE_ATTR_SIZE_* constants from the user-facing
> include/uapi/linux/fs.h to the internal include/linux/fileattr.h.
>
> Move old flags preservation from vfs_fileattr_set() to a dedicated
> helper in preparation for the addition of masks to the fileattr API.

This is a combination of two very random unrelated things so no.

Please move the move of flags to the definition of VER1 unless
you have a good reason otherwise.


>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/file_attr.c           | 26 +++++++++++++++++---------
>  include/linux/fileattr.h |  4 ++++
>  include/uapi/linux/fs.h  |  3 ---
>  3 files changed, 21 insertions(+), 12 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index cc1621d3b710..77e2f1bc22ad 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -175,6 +175,22 @@ static int copy_fsxattr_from_user(struct file_kattr =
*fa,
>         return 0;
>  }
>
> +static void fileattr_set_preserve(struct file_kattr *fa,
> +                                 const struct file_kattr *old_ma)
> +{
> +       if (fa->flags_valid) {
> +               /* FS_IOC_SETFLAGS */
> +               fa->fsx_xflags |=3D old_ma->fsx_xflags & ~FSX_COMMON;
> +               fa->fsx_extsize =3D old_ma->fsx_extsize;
> +               fa->fsx_nextents =3D old_ma->fsx_nextents;
> +               fa->fsx_projid =3D old_ma->fsx_projid;
> +               fa->fsx_cowextsize =3D old_ma->fsx_cowextsize;
> +       } else {
> +               /* FS_IOC_FSSETXATTR or file_setattr */
> +               fa->flags |=3D old_ma->flags & ~FS_COMMON_FL;
> +       }
> +}
> +


Excellent way to make the code more readable and break into
understandable pieces but this non trivial helpers needs a comment to
explain what it does, similar to the not trivial comment that you added
above FSX_COMMON.

Thanks,
Amir.

>  /*
>   * Generic function to check FS_IOC_FSSETXATTR/FS_IOC_SETFLAGS values an=
d reject
>   * any invalid configurations.
> @@ -289,15 +305,7 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap, =
struct dentry *dentry,
>                 goto out;
>
>         /* initialize missing bits from old_ma */
> -       if (fa->flags_valid) {
> -               fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FSX_COMMON;
> -               fa->fsx_extsize =3D old_ma.fsx_extsize;
> -               fa->fsx_nextents =3D old_ma.fsx_nextents;
> -               fa->fsx_projid =3D old_ma.fsx_projid;
> -               fa->fsx_cowextsize =3D old_ma.fsx_cowextsize;
> -       } else {
> -               fa->flags |=3D old_ma.flags & ~FS_COMMON_FL;
> -       }
> +       fileattr_set_preserve(fa, &old_ma);
>
>         err =3D fileattr_set_prepare(inode, &old_ma, fa);
>         if (err)
> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> index 79371aa93a61..d9e89e171f3e 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -3,6 +3,10 @@
>  #ifndef _LINUX_FILEATTR_H
>  #define _LINUX_FILEATTR_H
>
> +/* Version UAPI's struct file_attr based on size */
> +#define FILE_ATTR_SIZE_VER0 24
> +#define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER0
> +
>  /*
>   * FS_COMMON_FL/FSX_COMMON are preserved through an RMW cycle via either=
 UAPI
>   * flavor. They must NOT include flags that are read-write via one API f=
lavor
> diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
> index a13c7b32a1bd..f77e2b929f6d 100644
> --- a/include/uapi/linux/fs.h
> +++ b/include/uapi/linux/fs.h
> @@ -240,9 +240,6 @@ struct file_attr {
>         __u32 fa_cowextsize;    /* CoW extsize field value (get/set) */
>  };
>
> -#define FILE_ATTR_SIZE_VER0 24
> -#define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER0
> -
>  /*
>   * Flags for the fsx_xflags field
>   */
> --
> 2.56.1.dirty
>
