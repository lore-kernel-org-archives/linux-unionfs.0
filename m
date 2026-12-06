Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796559571;
	b=ZcpLUbkQEnpNGwhMSRXDaB6SB18dzm0tjNjTDPaq7mfn7dnLd/lSjc/6iEymmZ/8+zPv
	 BchrmX+NYqAIDRJPGMWds+6dS+WMddWjPC9hW3M5jE7sgEl3gm8+Ov9dTGNkQoZa3fzBT
	 VAXxdCznATzakuUprWSyHJ4Zsyi5pjHkXWCyGi28tGh6DnBrCq5MOY6VbzN62HbqPfwK8
	 PQXmpsQ38QZrX3iZnDk1MwDjb0pKOs4F+17T66br7fP/mGzhbJGmIz3Mimy+WBAl8oo+l
	 MGfMUlz5lRI7cpDzh1r6wDjNi2b5ADJWIMNYtWgu6fFGIx4ttT/+5gWauSrj6v3q8vA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796559571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dCkwRh/8twJjUwO1T0DyomBW2E9uIV7MmPWhVv2CJwc=;
	b=tQLMHgyPuGDb4IqWMwZGCtEPeUwNJdjLWmGPzhaVIAC7aHeYQAFK3JEJZW0EaBWC7WaH
	 FRoGhLzgc1ObcmuFPK4X204TGfboKEEFtdih8pWkgS0Xb3fadLDQrjnAEZK18jmV0gXEq
	 z9W4PplqWdmeGXuPrXuqaemUYDdWiI8ruoG8FIpGzHF1SjPa1j/8lDME06Mv9fqvLnczM
	 xzLMcIXJN146mTMGqnc6ERNdv9Z3qm99ZpeguYhOunQFiv1LaadEfqqHK+Pj7xacPFs+f
	 tUPf2GNUdi89tM9BaT1pwRbzjF+5cbBlU5BhwwtlEnONdUgP7VUK6ZToEnm4lDSbWHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UVvsu+V7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ED4F606A324
	for <linux-unionfs@vger.kernel.org>; Sun,  6 Dec 2026 12:19:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ED4F606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UVvsu+V7
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6ba380cd8dbso2990763a12.3
        for <linux-unionfs@vger.kernel.org>; Sun, 06 Dec 2026 04:19:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796559568; cv=none;
        d=google.com; s=arc-20260327;
        b=AI6Zenz/KSrCCAg0QGfP+HbZFJyR2CZqPwxxKFwyiSadSXL6Vk8snWSk7O1subpEDR
         RyF7C4U+tCp3pedfRm+zYN+6ehT0jB1eG6naysSHE+Fy6nbhUt6Y0Lp/8rk6y8XWgO6a
         NRxwSVJIk5jXKGbzzflXFcMY/WG6fYLNebI6/Hl/x8rt3DApldDFU2jKpeeUVrIKMDUm
         Kh3+02Esonaiw6T59T5Pd/WY9H4WcJGWuak/te6Z9/hz85o1G60roXISgMJ9NbXBrgJA
         XKCrHSk5dsajoi9DtWQoSkX1ZM977A/pT3m+ufACgdYUKKJ2i3VY3kBM1EROTRQjq1yy
         9N+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dCkwRh/8twJjUwO1T0DyomBW2E9uIV7MmPWhVv2CJwc=;
        fh=VOKCvMN/p9ek+D5G2SW0Nb8hm7W+sDRvTkz8wo7lbn4=;
        b=mX1yZDvasBwCojfdROCK07khWj49TN+uBY5UkbuO2/q6yVKCLJCyxAhRX5cx5SxqV2
         Oq4ok+WYbhb/Z2+iT64bU2lkFwTidOM0FOvHThLBD20/D4wICTHFOJ7hrmuy3qk667JB
         QUxr1Vb5lwiKhktjYnaiZ8AqDeYR5xWj0ER6y/w0pNi/Z/JxXIUd6HkkARNEaz5jH5Pc
         Y5h8UfxK6MBr3WNxyrO3NtrCqXjRbvm0HLn9zX0YqJVDjrx9CP+bq8vgSaHGRT0yscw+
         mLC8+TbDHasSO17Y7qXh+A1pWI7GeQtaVILuyMR+nbpCtofcgfKw46ijdY+dvA2bk6uM
         Pgvw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796559568; x=1797164368; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dCkwRh/8twJjUwO1T0DyomBW2E9uIV7MmPWhVv2CJwc=;
        b=UVvsu+V7TENASsy+gY1aA0T4imbu/LUgWcsFneQzXGfg6zzA2S7YEpZ3zAFXmAe+33
         COQ4wooeonXO9fyEq8L72LW9rAgl1BUXenfFaiNPxyKt0+l76fS7wha/PXh/bB868Sc/
         z+y576R4VgIev2zlmcwX/LRm630G2Mvd2qRdPtAHV3Zwrv/3nAzwM4EzoEk97Fd4ARaa
         hxR195XNERSLIpD3UZpkWYlLBgTaPAtgqA+TVCM6PskIfMwxyS3TkWn7h0GikLjKeJ+U
         HFZzCrCTs4iR3zCu1GFVj51mfu0+IRBHRNeivDZrbqVYQNA2Nn0s6TCYKJVyrnRm9Coy
         w8Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796559568; x=1797164368;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dCkwRh/8twJjUwO1T0DyomBW2E9uIV7MmPWhVv2CJwc=;
        b=TLyHKX/lH/lCRjGhTgwL8thDgpRRjnwjjM489N+mdOU/da+b9j9KYibJ6ia/oDAkO/
         SK1tK4KxohfjFqkejj7+vPDNAuy9Z9x5w/L9pF4Zfgpyd4Y5tbRWtza7B8zkvuq1k/CS
         p2MhoWg77XhDNJjbQcOnwsljqBVHdVP0PwLv+5mzCcoi2kYlBzsyukBYAcaEv7+umbEO
         uq0vSEFz3oz9yYC02WmqkGmdXlC8dSpEW2weBj6C6oOJ2kmVzpb+y0y61Wf2d5gt6EkX
         ECJCly/O5piZPZIDL2IWp/6eR94nTd/s6r12BjVmsNc6Shy/Q1riRemHeqPpbRVKH4ho
         sx2A==
X-Forwarded-Encrypted: i=1; AL+hErGvSN9rn2Lw+6r2IneRJuvbjAptwlBOJnMkrjJ/eHWWSjMGJtnOqBJMyNUCupcAE85Fvj9nqrM4pUh7c3r0@vger.kernel.org
X-Gm-Message-State: AB4q+uGUZxxQyNCMcRtYiLhMtk36/wvZcLsIm/bLB0xQkPb+uCx+sjCD
	lB7bcVp/m3Wp9vKMV6cjIwkS7ep6PoYZiCz+icC+euBFOH5/S8fdWCBKUdrHhCi/D9/WW6xxd2k
	tYzc2BFEjcms7h/gKEmedPunVZ8dFA6w=
X-Gm-Gg: AZFdTZcAc4cOxo4B4avTMICKJeJLphASF61iA5NHsI9zzz38kfuxoSuJUx5Nro51VIN
	Z27AdM1pOGUAOsei/UQD/R0oRF2MSGhn8EcC5/9b1pzhO7kmA+gQXRylCF+SMsGcuAdD07W3q4W
	TxfghGEbXUymz9Abt9KyQuwMJhjYA8OPHmRjoMwZa+kDIqMQflAnH7Pf55AaKF3clfBK8Hu5ju7
	/05TCx24GD4L7U2Y/0RVJ+Pfu/2ZDneHxB5bddXRUEjOYIo9DYTxT+4Hs2PvuPAueIPduUjYesL
	05SEnukCph82iadJmm6QK1uTt/bZs0GpmLAOlPq7CvIvGkqRA6+kJ+7vClWdAqkFCi5VVoUFPeG
	u5YFm17oi08UjmLUNf6CHw37lNyYfr0WM09vDFgQd2Q6qor4HQQUjO1k7Ldim08m8LopcBoE=
X-Received: by 2002:a05:6402:1d52:b0:6bc:9242:fa82 with SMTP id
 4fb4d7f45d1cf-6bcc163db13mr3738075a12.34.1796559568332; Sun, 06 Dec 2026
 04:19:28 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-5-koray.fra@gmail.com>
In-Reply-To: <20261205142411.164484-5-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 13:19:17 +0100
X-Gm-Features: Aa3M54qt4cDok51z--rXmiZUfWmxMeYRWty-a7l5nSyem--5QseD-PMRatuN0iI
Message-ID: <CAOQ4uxj3aP3pc7hhBe7FeQvcAuhq0HpHqKjudLYfEQT553actA@mail.gmail.com>
Subject: Re: [PATCH v5 04/12] fs: switch fileattr_set_prepare() to xflags and
 refactor projid check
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
> In preparation for the addition of masks to the fileattr API, switch
> fileattr_set_prepare() checks from using FS_*_FL flags to FS_XFLAG_*
> xflags and refactor project ID value check to be cleaner.
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/file_attr.c | 30 ++++++++++++++++++++----------
>  1 file changed, 20 insertions(+), 10 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index 77e2f1bc22ad..c1a0272f1a83 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -74,6 +74,14 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 fl=
ags)
>  }
>  EXPORT_SYMBOL(fileattr_fill_flags);
>
> +static u32 xflags_to_flags(u32 xflags)
> +{
> +       struct file_kattr tmp =3D {};
> +
> +       fileattr_fill_xflags(&tmp, xflags);
> +       return tmp.flags;
> +}
> +
>  /**
>   * vfs_fileattr_get - retrieve miscellaneous file attributes
>   * @dentry:    the object to retrieve from
> @@ -201,17 +209,20 @@ static int fileattr_set_prepare(struct inode *inode=
,
>                               const struct file_kattr *old_ma,
>                               struct file_kattr *fa)
>  {
> +       u32 changed =3D (fa->fsx_xflags ^ old_ma->fsx_xflags) & FSX_FSXAT=
TR_MASK;
>         int err;
>
>         /*
>          * The IMMUTABLE and APPEND_ONLY flags can only be changed by
>          * the relevant capability.
>          */
> -       if ((fa->flags ^ old_ma->flags) & (FS_APPEND_FL | FS_IMMUTABLE_FL=
) &&
> +       if (changed & (FS_XFLAG_APPEND | FS_XFLAG_IMMUTABLE) &&
>             !capable(CAP_LINUX_IMMUTABLE))
>                 return -EPERM;
>
> -       err =3D fscrypt_prepare_setflags(inode, old_ma->flags, fa->flags)=
;
> +       err =3D fscrypt_prepare_setflags(inode,
> +                                      xflags_to_flags(old_ma->fsx_xflags=
),
> +                                      xflags_to_flags(fa->fsx_xflags));

Why is this needed?
fa->flags and old_ma->flags are kept in sync with fsx_xflags by the
VFS in all paths,
including the masks conversions,
and fscrypt only cares about a newly set CASEFOLD flag.
I think this hunk can be dropped and xflags_to_flags() can be introduced
in the patch that first needs it.

With that changes you may add

Reviewed-by: Amir Goldstein amir73il@gmail.com

Thanks,
Amir.
