Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796474439;
	b=yebOBlTttLrtYfUDQ+2hWLyUIDpzKnJGwFPS5Ph7ucCw6s8BmWOYnLHAcQqbagkCpYpo
	 6x5laKYePWtxEZ+4ei6kAzBjTACIlEDxRFgL4tJSPYA9AIGixZ2LPrphMjEUjsLuHj7iF
	 RaLCt6+tCEzzS/TbZ618J6041WNshXqFzkIqCVxhmdXa25HD5jb++D/DazyBfixtcjMwm
	 HTDp9PYQTELs5Ke7+zkiw90Vf+MUQTHqxaDBkfO3X4CBwdP6LylhKeXYmJBzkWnO+3TDj
	 8S3tilaFabcEGgT6nqiHsWn1vFthvd5qowqeGt8c4sh4UjiqYP92EysTTzgDHBDQSig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796474439;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=joS3rJbKVW2P5s9oHHjLGcfNA6l/EPnktilSO2BY1ag=;
	b=bp9fCzzcque6GDF2XyqbBlyyOF5203zlus6+2P0TGZphb0+ogiwUMo/TIyOcNpXxEI+h
	 B7L3Keg7ApN4WznNitkTi+ULcFNDmIFS9wcCg/+7LxeS85ddW3w1tXN2CQR3C/TIWzGcQ
	 dug3C4/kob/rGe1mGxYSRw6f/H1JTuQxkLBfFci5MQeq+783YjGxkj9d1YFP4SskS3KGf
	 tWknrdBbAcWjLmFr2N5dj5r44ezdMEODDPIcZ+xw03+sDdw0oQdvrZOS2PorKN2liBsjE
	 LlSRvcWj24AbbEGy5jCNwc+zL46thneuqZC81DvKJ1CksxeMASxPbfiX5TH6RyZda/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lxeW52Qb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2C25606A32F
	for <linux-unionfs@vger.kernel.org>; Sat,  5 Dec 2026 12:40:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2C25606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lxeW52Qb
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so1830175a12.0
        for <linux-unionfs@vger.kernel.org>; Sat, 05 Dec 2026 04:40:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796474437; cv=none;
        d=google.com; s=arc-20260327;
        b=R2Kyhtz4Pmcg5XQ5QmtFw5uT4hDLikKEuDXIXuaAn3gMIfwbwHpwHkMKmyoUn2zbZm
         qk549ckY3Iyhq1IfxpZO6proECJPbcMZgD4blsWc4aKzmCUgODCxVT+INBeoviULtY71
         yX0FxMtTYmRrcmxkvQn/ngo9lTpZ8bCZVldPZV9SR8KiEArGY8orXvTbc/fGeSLmc+Vb
         DEdo11fh5Zdf/HxXYT5fyj0o/xSl27Yt+C+jhDJcTbtKSB13F5jZj/1i8h3N3v1FF+cQ
         sgXxSZJSvyfbfClFCs0LsB2fPc3PK//yQeXG4/5PUuaFxq2nX77vsp+T4hrbKpqT4mF0
         BenA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=joS3rJbKVW2P5s9oHHjLGcfNA6l/EPnktilSO2BY1ag=;
        fh=lR9t7Z7qnXXeS5Y/N2GMFe+6EWDk9XrrKqI7O9fOLOQ=;
        b=mXFLeUvjM7C8x0Op1JFcIAGEzUv9SQEq+ZpFVPV6pKwmk4JAk2u4LfUv6ew8gdFdHF
         Negm0QSZTvp9e4WuyRE5aOrZjadJE9BufWpmR7CflsdzyRJj0SOHmlPFJmRqdBGGyvQ7
         6mgN4RYb2GJuAnFTnnTHd58ktCUBqTi54Xo08R9DVfpQB8XbMMsEvYR0KdbfVtBEWOgU
         Ojsj0IN9ihdeBcn8Y92B1kOfKbEFJWs1txC+Cx6bB8dj0s5h2tpUw8UgbPTf+lUwW32x
         3fbayNQYghzLotlipEfri4ttMCXIGEbFjDM2/5zKLLH2NnQhNo82VsYZtmJuBkeaoy6g
         Dqvw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796474437; x=1797079237; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=joS3rJbKVW2P5s9oHHjLGcfNA6l/EPnktilSO2BY1ag=;
        b=lxeW52QbudEBZCxWn20AWR5vdPqOOqrniL0Sk2AVBp5haBexToWblpQrl5cVL617Fo
         GjpxeV5LHKCijkSnGMTCnYa2GwEPqdBsdp4zSM8Dir41myKlVwkJzWtWDU+fTWtl9X5s
         cnGPJZ79R1JV9dv94DFh2gO9cSkLCeYGjWO31L9I5RfI/yE9N0TYgBbmihQYkJOA4Avi
         CD/u8Y6gzIuRPopKJr5KzhxBFeeTZY3H0AkSafUbN8tcnYAKu1SnXz71pjesiTzpFebp
         FLvu4ezcrroSGy+5rE8+m3U6R1F9J+0iSV4WGXgshl+0bU7ek0hvFSvjqXMQvSHwVHWY
         1EDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796474437; x=1797079237;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=joS3rJbKVW2P5s9oHHjLGcfNA6l/EPnktilSO2BY1ag=;
        b=GRbMxjdzRna+yPZmPfKOeRKKNmbCq7V4kjVkCGUO3rXkZ/IA50IaGLNwb6nUO0KCrF
         L4MRHnbUq/8DPnRdKV6VWvOSa/JDIvUxgg7rDryDeFxx7FZRcuSzvnKby/skQpZ4wANZ
         BHXk9TlBob2phmtRS2j1CGqHqAPoOhnkrq1t5uny9vpBE/gw4bgDbYzqmxea5XMNLdwI
         UPUEPoOrv4Y1fdEW2pHYjmvyGbnksiONjmcu5XENfuDQK9lbvmH51ehoGmRPLZtmKV0x
         p0n/+aEIvUonpAtTzKpAPhXb1vT08gxxpPgzNQhNxZAHlIDNhjaD2zgYNOjA4gN7JyFd
         t2xQ==
X-Forwarded-Encrypted: i=1; AL+hErEDJ+tgrcOG0fZHI3LzBMg6yTlt6/NKEjOTiElG+WW/p4R+XFGR0dzgkGd4bYpBfGkWAUMYjXnXnVPFA9Uq@vger.kernel.org
X-Gm-Message-State: AB4q+uGHSzMpqPPTD9wuW3isDgQ/8z20Wt0W8dq67TUhEPHITltRM1pq
	NosJ3v7l9ak7uPJM3jypmOBVgJPEpKsUuNMAfKt500xNd2z/OYHgTfRLsGKkusZGD1JuralwPZC
	mSFjDyfKJiL4HtCcldIj6x9/1I4/hKnM=
X-Gm-Gg: AZFdTZeGpeQsHXIQZDq6RS3k35x52M0jwDRdfv0uCPTiGnyIdPQhAtUsT2AYIiuP/zr
	HxvbXQkNA/uFuAgf6YOm1YEkbBhpDixlhhRRizT2TYfU03w9NXsHclArm15ZFWKxW14RbSMjl2R
	k6DmagcBijAiE/cikCV+kNVNmBGvg6H30ZgCbOcJABilfKcGRmwD83w0eWIseyajseZLGkrasE8
	U3ihlUaM3OSNfs0vnH70NCMLUVEFao5WRBOK02wwBK0446H2IT/dRmlaAEjLIFHeDh9dmDZYyxV
	2pNPFTBe4sAAD3StazjkB+dKM/ehlzqgKBFmglbWELKuGIZO6DdN+J++AwgtixPEe1hDNxdzBgK
	M0ASq9stUCUZ6DPkK4ke689s2BI9Ye7+JNQ5fT5QJqcgzZiMX7P2eAWv2uWAED8XuQB19Sg==
X-Received: by 2002:a05:6402:c746:b0:6bc:2470:e2f3 with SMTP id
 4fb4d7f45d1cf-6bcc1c0cdebmr2992368a12.31.1796474436771; Sat, 05 Dec 2026
 04:40:36 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205-b4-ovl-disconnected-revalidate-v2-1-29c6dbd484c6@gmail.com>
In-Reply-To: <20261205-b4-ovl-disconnected-revalidate-v2-1-29c6dbd484c6@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 13:40:24 +0100
X-Gm-Features: Aa3M54pVNq_02UNnD7x1kXoytcRVPb7eD7gpRdoDvdsWwnKpYt_gXjG0L4xVTAA
Message-ID: <CAOQ4uxgKFzFpNTCJFCfXmCa+TEw6_HNkDtM05LeX06HzSfG9kQ@mail.gmail.com>
Subject: Re: [PATCH v2] ovl: do not revalidate disconnected real dentries
To: imeoer@gmail.com, Christian Brauner <brauner@kernel.org>
Cc: Miklos Szeredi <miklos@szeredi.hu>, linux-unionfs@vger.kernel.org, 
	fuse-devel@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 12:14=E2=80=AFAM Song Yan via B4 Relay
<devnull+imeoer.gmail.com@kernel.org> wrote:
>
> From: Song Yan <imeoer@gmail.com>
>
> When looking up a copied-up non-directory file with a lower origin
> after dcache eviction (e.g. drop_caches=3D2), ovl_lookup() decodes
> trusted.overlay.origin via exportfs_decode_fh() -> d_obtain_alias() and
> stores the resulting disconnected dentry (d_parent =3D=3D d, d_name =3D=
=3D "/")
> in oe->lowerstack[0].dentry.
>
> On the next cached lookup, ovl_revalidate_real() invokes
> d->d_op->d_revalidate(dir, &n.name, d, flags) on that disconnected
> dentry, passing d's own non-directory inode as dir and "/" as name.
> VFS never calls ->d_revalidate() on IS_ROOT() dentries, and on a FUSE
> lowerdir this fails persistently with -ESTALE: since v7.1 (commits
> 2396356a945b and 5a6baf204610) the d_obtain_alias() dentry has epoch 0
> while fc->epoch starts at 1, so fuse_dentry_revalidate() returns 0
> immediately; on older kernels fuse_get_dentry() invalidates the entry
> timeout and fuse_dentry_revalidate() sends FUSE_LOOKUP(file_ino, "/"),
> which fails with -ENOTDIR.  Because ovl_revalidate_real() turns 0 into
> -ESTALE without dropping the overlay dentry, subsequent accesses keep
> failing until the overlay dentry is evicted.
>
> Reproducer with a FUSE lowerdir (index=3Don ensures origin decoding is
> enabled for FUSE's null s_uuid even when redirect_dir/xino are off):
>
>   mount -t overlay ovl \
>     -o lowerdir=3Dlower,upperdir=3Dupper,workdir=3Dwork,index=3Don merged
>   echo copied >> merged/f
>   sync && echo 2 > /proc/sys/vm/drop_caches
>   stat merged/f   # ok
>   cat merged/f    # ESTALE
>
> Check IS_ROOT(d) before fetching the parent in ovl_revalidate_real()
> and return 1, matching VFS behavior.  The upper dentry is still
> revalidated as usual, and a root or disconnected lower origin dentry
> has no parent-child name binding to revalidate.
>
> Fixes: a9d019573e88 ("ovl: lookup non-dir copy-up-origin by file handle")
> Cc: stable@vger.kernel.org
> Signed-off-by: Song Yan <imeoer@gmail.com>

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

Christian,

Would you mind picking this one through vfs.fixes?

Thanks,
Amir.

> ---
> Changes in v2:
> - Check IS_ROOT(d) before fetching the parent in ovl_revalidate_real()
>   as suggested by Amir Goldstein.
> - Update Fixes tag to a9d019573e88 ("ovl: lookup non-dir copy-up-origin
>   by file handle").
> - Update the FUSE epoch regression version from 6.16 to v7.1.
> - Keep index=3Don in the reproducer (FUSE leaves sb->s_uuid null, so
>   ovl_lower_uuid_ok() disables origin decoding when
>   ovl_allow_offline_changes() is true).
> - Link to v1: https://patch.msgid.link/20261204-b4-ovl-disconnected-reval=
idate-v1-1-f9bf277d1a43@gmail.com
> ---
>  fs/overlayfs/super.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/fs/overlayfs/super.c b/fs/overlayfs/super.c
> index e61aab199..94e1d00ce 100644
> --- a/fs/overlayfs/super.c
> +++ b/fs/overlayfs/super.c
> @@ -95,6 +95,10 @@ static int ovl_revalidate_real(struct dentry *d, unsig=
ned int flags, bool weak)
>                 struct inode *dir;
>                 struct name_snapshot n;
>
> +               /* Like the VFS, do not revalidate a root or disconnected=
 dentry */
> +               if (IS_ROOT(d))
> +                       return 1;
> +
>                 if (flags & LOOKUP_RCU) {
>                         parent =3D READ_ONCE(d->d_parent);
>                         dir =3D d_inode_rcu(parent);
>
> ---
> base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
> change-id: 20261204-b4-ovl-disconnected-revalidate-58343ebb61ce
>
> Best regards,
> --
> Song Yan <imeoer@gmail.com>
>
>
