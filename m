Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796385208;
	b=baeNa3lf1ig2a3XCHWl3sSj0h+TE2uVhocjt/0QP+tthnmXILn59e6km5FjPgD7zq9qh
	 x9Us7ichpHZipglVb9XIreuInO8Rmo1qoMjpuh4FCmrqof395TwVeAgj7jPycdhB6CQTR
	 oFgHJHQmLPTPapHNo7XfhalrquGOnqvTSck23TEGJvR2ub5G/vnGag4L1gwV9vpiCk7Z0
	 fWeMEuZRT7nbeOiJeDgEqFE/fl+d4oIRZgMD3RnK7ZL9b6wIwYKQBWZ9Xz2BPyXohYz8M
	 JbmYjdajSjdm45bAmKWJ+vHNISAShayzBkeHYKdHFiKHdzTiAE6ncNmCtMyYqvwzcrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=m7bXU+y2l0zlQolJvuSHR7EivtjWPEuEi31+NbLA720=;
	b=1oCGhQrslSThNgAp78rQdqQiVwuIM+yl+daKe15H3zTDFTkiUYQ0Qg/hZuPdLHVtoOb9
	 DVJ+pXsnZhBcd+Zr1Scfr7W2zfMQfCaATNok3HrRP6iUVtj0njS4ax/jgd2mfjV59QRqT
	 CvXOJmfM75M9zqNL4FT1YrbICacN9E2rc3gkW+L2bPYkfkBf7FZMaiodUWK/6eOM6xcO8
	 dqoVqc1zJs8IUjOloCILrsVi0tiD7zgGB6ZkPJ9VH0ZNHF0RtyVb5dSRFeuFRvhyf4f7o
	 NjD8pDsWpOOTjZhvYONvDa9xre5yPTc41Pb06U3eReUlHzeGkHxWGb1wwzB0nVpiZJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q4otmE6V;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B58A606A337
	for <linux-unionfs@vger.kernel.org>; Fri,  4 Dec 2026 11:53:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B58A606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q4otmE6V
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6bab10842f8so1282300a12.0
        for <linux-unionfs@vger.kernel.org>; Fri, 04 Dec 2026 03:53:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796385207; cv=none;
        d=google.com; s=arc-20260327;
        b=lC2iWlW6MT9RVVNndx8qnTLPPddJFqLZqD8/PBR0PbL8sfxqyRO62xHGupcVUHZDw4
         UJMRQ/HiMOV5qL3JQ+x9bhM4MhKbbV9EGa+8Cyb3PKvmwGaPab957HRU1z6DyPOHHIMc
         mdgID9G2lxvIsNLbyHBojqPdAXKckzjL1CD5QCNwq3x5S3vQavHvZEUfw/z02tfZ0xtD
         8U+u4rqi9hdMxAamWJ28oiWYdLdZRfY09bvsREtdhU+HB2U0y72QcO4a7uPdDMG8TDJY
         YxhfFLEK88I9O7QGrYcuN2C3JeWd9HWqNMgAnnKYs47cGK/KPAHtG1SCyvgkYMOa3GfH
         upWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=m7bXU+y2l0zlQolJvuSHR7EivtjWPEuEi31+NbLA720=;
        fh=yKmeqeAKNk2q02FbsdZphcEmbXHxJinWRcc1Pg4/CG4=;
        b=FiAjd/u3phpXfFFf8u3bPC0Xir2IJp99ef9LRdDUBfEbJfCgkKrhrtz4JqN31lXSxu
         pTfyzsdktRc1CAuBiMtliP2tdvLJPHuNQwnI3EFpcLGASul3Dot7qlBWRdgkrZhKRopO
         NzN3HMvpGKJAOlDxQLSVSSimiKwud7oVoUNZX5DET/3IIkxv4+lo7QKezAXlNFYh75g6
         1yAG8La23v2NURUBa3AA1808fp98PjTThjktQqWOCS3mu9Dt6lYS5k+AGaT8zUUoW96f
         Qqjyp1e0NR8kYUV2NO3WVD1pnIvGKSjjZB4eNBtbMBpHxGsRQTnE02usXzXIAdU7fx+R
         Jj1Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796385207; x=1796990007; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=m7bXU+y2l0zlQolJvuSHR7EivtjWPEuEi31+NbLA720=;
        b=Q4otmE6VpaqXYH78uiRHs1me7gZQsFudRbog4Cw17plnD8VeWzhotkTAaTEwjQ4e34
         Bx0nGqYCNST/i3KzCiyXReO97A+CzjX0H6Sg0Mr9PWlnHq6vtuDcQL2/2nr2tc242SzT
         48n51ydR6Wc7oBKWQx+FLBV69rBWMg7OE71tWSoX9mmVwoT/dors/1wwqG6TsUn+YT69
         hkUZa7DSlU19v2KJl0GdOoY9GG2dfZXhm4b6NGDxcv8HybNXACdXM4HK5E1NMH/wJlcC
         9AQQ6yirQbTu1ixmit5C6da1GMu+AF8CSXxz5mbH4A4OzfSddj56Kr5kwHAu1ykFfwOD
         f30Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796385207; x=1796990007;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m7bXU+y2l0zlQolJvuSHR7EivtjWPEuEi31+NbLA720=;
        b=lLCAG/IHORbZUTyMzoBFL871I2AIzhySfpod3YOt9jxWmOOQoYkxkhW825jlW5FbW+
         baJW4m0GcqTnM8s8WbLnelYHcxSIXWjf5rxFDBgT7OGpWJs8KZaIw4Zj+GMnr+y9GRLv
         2kFgpVQfSIvFYIZEVMnMS/fLj9+pp139orrUnqZj0c2c4pE0+tNipmEYvjrEJJwoEev7
         8VUteIHjqlAK1UHm6v6j/cgA2rkvoFwDNxJnpAuUgXVRxCAaOWLsUavy8D33GAK0jsyz
         K3L3NwXe8MYsttdLZsoectNR6J82yX4gLtH6Djn061B1FbCRymSLHsEjEBQ16mx1B7xx
         ruIA==
X-Forwarded-Encrypted: i=1; AL+hErGisSgrg4H/LpQUDJoEhUMVZMeSUtPR4WGXHXPGhE9qUGSe+Cr2gkok6jPhd+R4cBBVmaIloPs2Z+ICgGJX@vger.kernel.org
X-Gm-Message-State: APuU4Z9CGWZBMa24z/++96RZv5alrcapAIRAg9L9zqFf3w1DPrII5fw2
	7KB5oGVaTLTWoI6QtJy+Hy8xEt2QPbhnW4RNPweLuHn9GCHskxg7L5LNMIk+LlxTQFwq82oyy+5
	pZWsi23GfOdb1LdjNlbIUrVtPbQcPwz7Heqp85Z4=
X-Gm-Gg: AZFdTZdyQZy4ERGcGKJl7+m1o4F3R97QQ2nk25GYXghJjE8AJotvkOB5225r4vaNtRN
	loRfwAXXWfvroS36aMrvl8FQztUY6UyFxATB8eXsndBzK5UA3AvPg9eAzb4Cq37JoPoJocuLn5U
	fdLwVypM/Jobr2vJIqdWvq9LVCqRH1y/3aHAPihhhuyJX6a9ZlipJJHv8depGcohcYRIAlvy6tK
	QRXWrgOczgGxxU5K9K1ig9me3H9vWVR8rU4x17lRHCrkW/D7tNkhMR99BM53NAuQZ+AeO3EUNc2
	rejOoNUmVA1b+VxLc5gHI09393AIi1D6u1brdXFeFAu6S6R8QQ6etrd25EHS6+geHEuGD34kZRa
	5v7t3t6GzcELRywTNouBN3KxGcXojxcOuSk0Jtp7MxyVNWPCPzHdmjr0R/64LBCVRXObAGQ==
X-Received: by 2002:a05:6402:104f:b0:6b8:968e:a07b with SMTP id
 4fb4d7f45d1cf-6bc9c68ba90mr2409457a12.10.1796385206229; Fri, 04 Dec 2026
 03:53:26 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-b4-ovl-disconnected-revalidate-v1-1-f9bf277d1a43@gmail.com>
In-Reply-To: <20261204-b4-ovl-disconnected-revalidate-v1-1-f9bf277d1a43@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Fri, 4 Dec 2026 12:53:14 +0100
X-Gm-Features: Aa3M54qyWxjuSlKnDpWFMi8aONryy_cyYPQXGNDNGTgqOx5yRnNbhZf2jKTXwp4
Message-ID: <CAOQ4uxj=9YRXBSHnRMre8F-RE7y4DzZBRHCNGtwwwo9JwN8Vjg@mail.gmail.com>
Subject: Re: [PATCH] ovl: do not revalidate disconnected real dentries
To: imeoer@gmail.com
Cc: Miklos Szeredi <miklos@szeredi.hu>, linux-unionfs@vger.kernel.org, 
	fuse-devel@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 4:19=E2=80=AFAM Song Yan via B4 Relay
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
> lowerdir this fails persistently with -ESTALE: since 6.16 (commits
> 2396356a945b and 5a6baf204610) the d_obtain_alias() dentry has epoch 0

So it is since v7.1 (when both commits exist)

> while fc->epoch starts at 1, so fuse_dentry_revalidate() returns 0
> immediately; on older kernels fuse_get_dentry() invalidates the entry
> timeout and fuse_dentry_revalidate() sends FUSE_LOOKUP(file_ino, "/"),
> which fails with -ENOTDIR.  Because ovl_revalidate_real() turns 0 into
> -ESTALE without dropping the overlay dentry, subsequent accesses keep
> failing until the overlay dentry is evicted.
>
> Reproducer with a FUSE lowerdir:
>
>   mount -t overlay ovl \
>     -o lowerdir=3Dlower,upperdir=3Dupper,workdir=3Dwork,index=3Don merged

index=3Don is not needed for the repro AFAICT
decoding of origin happens regardless
(I don't think we have a way to opt-out of it)

>   echo copied >> merged/f
>   sync && echo 2 > /proc/sys/vm/drop_caches
>   stat merged/f   # ok
>   cat merged/f    # ESTALE
>
> Skip ->d_revalidate() in ovl_revalidate_real() when parent =3D=3D d.  The
> upper dentry is still revalidated as usual, and a disconnected lower
> origin (or mount root) has no parent-child name binding to revalidate.
>

Thanks for reporting this bug!

> Fixes: 5be1fa8abd7b ("Pass parent directory inode and expected name to ->=
d_revalidate()")

I think the bug predates this commit, probably:

   Fixes: a9d019573e88 ("ovl: lookup non-dir copy-up-origin by file handle"=
)

> Cc: stable@vger.kernel.org
> Signed-off-by: Song Yan <imeoer@gmail.com>
> ---
>  fs/overlayfs/super.c | 9 +++++++++
>  1 file changed, 9 insertions(+)
>
> diff --git a/fs/overlayfs/super.c b/fs/overlayfs/super.c
> index e61aab199..51150b4e8 100644
> --- a/fs/overlayfs/super.c
> +++ b/fs/overlayfs/super.c
> @@ -104,6 +104,15 @@ static int ovl_revalidate_real(struct dentry *d, uns=
igned int flags, bool weak)
>                         parent =3D dget_parent(d);
>                         dir =3D d_inode(parent);
>                 }
> +               /*
> +                * A disconnected lower origin dentry or mount root has n=
o
> +                * parent directory or real component name to revalidate.
> +                */
> +               if (parent =3D=3D d) {
> +                       if (!(flags & LOOKUP_RCU))
> +                               dput(parent);
> +                       return 1;
> +               }

simpler, before dget_parent()

        /* Like the VFS, do not revalidate a root or disconnected dentry */
        if (IS_ROOT(d))
            return 1;

Thanks,
Amir,
