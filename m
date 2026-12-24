Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798133402;
	b=ZeLQ6cgXSzI8ECFIbyLhJ29poIrS9Mxt8TIo8tX3fVciISqOc3tWVCkUCea8WjJWeO6Q
	 2QwQ9qTnUfVOc7eA/vbM1aE0AZH0w4wQRACqsnt5aSaZb998tI5tMOue0nKmk/Hwuf58L
	 n6fWsQBMEJoHnyAlcBwCAECw8HKjS3azjCBOyknI2qS19eNOZuTZ5FB8K96QfVOAVRJgd
	 5d0ZlGYnrqKuu58Cn+2Xd5UsRkOGQCn9pPlZgEALh2veHSRjV1StOfln7VHiGhy8hTN1P
	 j/jffb7xnrX9gUYqrSJNUmmeZJkV/ZiQtgQ8gNiX5DPTlYkXef7St+wD+zS4yOPUvBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798133402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=CXlpncKQX57cfop7n+qoutBRW6Cqv/yXzAQtnIvVyqg=;
	b=AqO7+raoXRwuDtkHoFHFvV+m0OzkrkjxUHOY25/dcbxTFbvoi+YJLP/dghA52avz5kG8
	 XULDAoc12CdmviZNWmm6Zbmdc71s2ocsTLfAChwVFW6B55ET6QOJV2aeuDlCEOU4wzJ7/
	 abmqzJ6n0YCVW0lnb7x84B4jtESx/dwlOKDTjDf9rmHDqL4jMEhKQx3+tqbKGNfVVqf0o
	 QxvAq1jvuAT4naKvBT0KF/kWidW3pNoRzKDgb5Cbo9UwmLZ6GPl6m/21smYcYG+GEtqPa
	 0WsTwuvg0G7cR2lMAqGu9Oaz13Owme9+agCd8NNaqn/8H3Gd58c7f/+yMCH6w59Weyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ssFipYPN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D3EA606A324
	for <linux-unionfs@vger.kernel.org>; Thu, 24 Dec 2026 17:30:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D3EA606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ssFipYPN
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6d1cbe8fcb0so3319766a12.1
        for <linux-unionfs@vger.kernel.org>; Thu, 24 Dec 2026 09:30:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798133400; cv=none;
        d=google.com; s=arc-20260327;
        b=opL0nNPBkIDX6dLrqDpAs0x7RXTaLqgLVnyuuWEJwWFAh/ZZaxmLuvugwzg1cf+J99
         AAwdkOPM6spGoSglQkmWBWI8knJIxx2SgA5COaosl/BwTbrFLlHFBQyl9hKvN8wxdaJp
         dd85mzSGz7sokFSOor31aMe/I8k2hBh7HQCqkIsSOXiyGB+yPVag72qYgeNEbi4d6vLv
         nxUWhninZGfuwC7fd6voIqb4czCa3Jk6gBRiwfV284+xJr041Ev0FB/APD9H2Z40/mvV
         DdUUa/FtJudZKxZq+r9PeBc6alQz6iLaWptB0v4VTKbaDeIYpgHDTBZNZw2cwvLXsiam
         WAgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CXlpncKQX57cfop7n+qoutBRW6Cqv/yXzAQtnIvVyqg=;
        fh=Iv2CLsRnW1U9N91G1TdItoV449eVsKGlMpkaStd4SqI=;
        b=kA6BY3tyvGiqE7xQXlcYxV3EfBEHf9ikxXDNmzbz4oi97eQgK3X1A30F7ttWitLza7
         KyQ7jP92RjZS2RlmhBwB1EOy0S0pxxO0p6KzMzKMI0yR8th0QbqCmfODhx9tZTlvjYf7
         /pJNyYl29SBXXGVemU8+H+MTQ06kSFHeoPdMZYc/6SUXfnzV0KE8cdVSI23cHtcPSAXi
         sAhHqkT8L7243IOvC9CXZ62CG2plXG87T9wfxcbgmGVD8q1dyeqeZrSJvl2siWnkBbYV
         CGQyyBAJkBvz54x+Qypx9ze71TrWz44eyjq0vq5wDzpS0XY1hTshKjArrB/fe+KNy4IN
         VQFw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798133400; x=1798738200; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CXlpncKQX57cfop7n+qoutBRW6Cqv/yXzAQtnIvVyqg=;
        b=ssFipYPNvSwoG9o4lJzfljApR5Tj7xMFDC1gjdWmBpvZkCyjJ9+ixWB2eJbHje/JQs
         MVMWq66WwAGVX1DVfKFm0TPsduNmkzb5BrloKna5ar+tco++WO36X8QJ1LmSTmKMsw3D
         mCu1FXJaq+l7Pk6Gh06RHZwchmJ8vYaC67kZ3zwE+cI67xsdFVcgYDLpolulqOO/30K0
         vc22owl5d4HHLkeUFcZP6pLMPS+zCjD6pGt727VdUptjpLmeGkv3CvboW10aH/vthbzn
         1Not81arXuGFA2CuaZFElYdv9UxX1foUhcWVdwGG09nZI+rg7BMFjRKsg3gDAHaN5xhP
         aEXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798133400; x=1798738200;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CXlpncKQX57cfop7n+qoutBRW6Cqv/yXzAQtnIvVyqg=;
        b=GnHB+9BKbwGKK/wnEObn59stmb3SwBbi6F5ONeJiLMtkRw2FPFZ7NUIMA7ws8bRjeG
         Fn2kyQFmj/pEfFAfMBup45C54i5Mhd/780rVpFHuj4aUZRh+PucZlpWkDBZ1JK2di4P2
         yf9D5o2gaIOCwbKBpwbLHEw/Ktv9cPOYhK7f/e8X4T0RuFfuKrFz7ObWFw+37Dk9rVRu
         mGTLJcqcjawR1Y+dx9HagnrRFMK1GqRXyQFfnhYh+deb11v3OXGvt0cVHoLJOgp0Vw7F
         j52M8/g2FBCn9KmKJfAPzVCtojSxJ+fAoGd5QsI7SZNyvIJGrtBYdbU+GMGWekPXButc
         Sbtw==
X-Gm-Message-State: AB4q+uHzJaJ8VWDjsO52qVXqlZbQ73Wbpb3rHwv2y8pqD91cYynwM6+Z
	rFu+dcDh+rlWd/hOH9c2/5y44yZJYbgsJKZeoeB3uHsrPGmwpcJ7ox8DjjE73sASWX94/9328+d
	Roz8pdp7UVxSAkh80klU7J9/gdU94gkw3nkyaNhY=
X-Gm-Gg: AZFdTZexCc+hAtvTK5fEoxrlc8u1y4Ti6PlzX8EOltsEXk4Hz52IMHEaq621CjMHB6/
	kybtMZesgbe/RuZz3Dr5WAKUAmnr5rvHu+/xIziVm2i2y5k90M+bRlCI3NUjE9R6lOB997EYiQT
	tXi7osO0NlZXelv6Ho+ERy89CfVglZQn0Ep9KXRMd5s1Nf8EsgRPvfvra6I4ARtyR8ELy6fBOwL
	97/7zc8OWM/qZSfEt69mCXI6HPQXvbrz0a3KHEJCKPLDegybo4wgUBI0L2GJnsfJEL5iJyLUDm/
	AsSg4rvonLCvixcmKeodmBYPie7UQu+jpqM3lytaJb5t89BhW98HBOTcT32Sa+ZRxj/7Vb6sR0u
	gK9kOGrRY9T2FRRpzY7Ym3iWzCosduGH2Qh0ZU+X/6FtmFQWxIZG8VFtC9QBmtvt3pEoTvike/e
	CHHaf7L7MJkKhtjjY=
X-Received: by 2002:a05:6402:2b91:b0:6d1:8dc1:740d with SMTP id
 4fb4d7f45d1cf-6d2ff7d41eemr4796298a12.18.1798133399611; Thu, 24 Dec 2026
 09:29:59 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223070300.727942-1-shawnq1@163.com>
In-Reply-To: <20261223070300.727942-1-shawnq1@163.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 24 Dec 2026 18:29:47 +0100
X-Gm-Features: Aa3M54prkoJEzSMuxZgZDaLsiewfxo2WcNCPQwGozYbEb_gdyksvdz9aujSxrtc
Message-ID: <CAOQ4uxiMDFyCM2a5BD-ZPeDkqzvy7eTPbA2YEevo7cD5cbr6rg@mail.gmail.com>
Subject: Re: [PATCH v3] ovl: enforce immutable on open-file modifications
To: Shawn Shao <shawnq1@163.com>
Cc: linux-unionfs@vger.kernel.org, miklos@szeredi.hu
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 8:03=E2=80=AFAM Shawn Shao <shawnq1@163.com> wrote:
>
> The immutable flag is stored on the overlayfs inode, while the upper
> filesystem inode can remain mutable. A write-capable file opened before t=
he
> flag is set is dispatched to the upper file, bypassing the upper filesyst=
em's
> immutable check.
>
> Use one locked helper before file operations that can modify data or size=
.
> The helper rejects an immutable overlay inode, refreshes copied attribute=
s,
> and removes privilege bits for operations that modify file contents. Keep=
 the
> size-change check in ovl_setattr() for truncate and ftruncate.
>
> Shared writable mappings are not mediated by this change.
>
> Fixes: 096a218a588d ("ovl: consistent behavior for immutable/append-only =
inodes")
> Signed-off-by: Shawn Shao <shawnq1@163.com>
>

Applied. Will be waiting for the test fixes.

Thanks,
Amir.

> ---
> Changes in v3:
> - Replace per-operation checks with ovl_file_modify_prepare() and use it =
in write, splice, fallocate, and copy/remap paths.
> - Keep the size-change check in ovl_setattr().
>
> Tested: Full x86_64 bzImage build. Patched-kernel QEMU denied pwrite, ftr=
uncate, fallocate, copy_file_range, and splice through pre-opened descripto=
rs with EPERM; clearing the flag restored direct writes.
>
>  fs/overlayfs/file.c  | 37 +++++++++++++++++++++++--------------
>  fs/overlayfs/inode.c |  3 +++
>  2 files changed, 26 insertions(+), 14 deletions(-)
>
> diff --git a/fs/overlayfs/file.c b/fs/overlayfs/file.c
> index 41a3daf3e0663..89e1178270f3a 100644
> --- a/fs/overlayfs/file.c
> +++ b/fs/overlayfs/file.c
> @@ -303,6 +303,19 @@ static void ovl_file_modified(struct file *file)
>         ovl_copyattr(file_inode(file));
>  }
>
> +/* Called with inode lock held before modifying file data or size. */
> +static int ovl_file_modify_prepare(struct file *file, bool killpriv)
> +{
> +       struct inode *inode =3D file_inode(file);
> +
> +       if (IS_IMMUTABLE(inode))
> +               return -EPERM;
> +
> +       /* Update mode before checking suid/sgid bits. */
> +       ovl_copyattr(inode);
> +       return killpriv ? file_remove_privs(file) : 0;
> +}
> +
>  static void ovl_file_end_write(struct kiocb *iocb, ssize_t ret)
>  {
>         ovl_file_modified(iocb->ki_filp);
> @@ -372,8 +385,9 @@ static ssize_t ovl_write_iter(struct kiocb *iocb, str=
uct iov_iter *iter)
>                 return 0;
>
>         inode_lock(inode);
> -       /* Update mode */
> -       ovl_copyattr(inode);
> +       ret =3D ovl_file_modify_prepare(file, true);
> +       if (ret)
> +               goto out_unlock;
>
>         realfile =3D ovl_real_file(file);
>         ret =3D PTR_ERR(realfile);
> @@ -436,8 +450,9 @@ static ssize_t ovl_splice_write(struct pipe_inode_inf=
o *pipe, struct file *out,
>         struct kiocb iocb;
>
>         inode_lock(inode);
> -       /* Update mode */
> -       ovl_copyattr(inode);
> +       ret =3D ovl_file_modify_prepare(out, true);
> +       if (ret)
> +               goto out_unlock;
>
>         realfile =3D ovl_real_file(out);
>         ret =3D PTR_ERR(realfile);
> @@ -499,9 +514,7 @@ static long ovl_fallocate(struct file *file, int mode=
, loff_t offset, loff_t len
>         int ret;
>
>         inode_lock(inode);
> -       /* Update mode */
> -       ovl_copyattr(inode);
> -       ret =3D file_remove_privs(file);
> +       ret =3D ovl_file_modify_prepare(file, true);
>         if (ret)
>                 goto out_unlock;
>
> @@ -550,13 +563,9 @@ static loff_t ovl_copyfile(struct file *file_in, lof=
f_t pos_in,
>         loff_t ret;
>
>         inode_lock(inode_out);
> -       if (op !=3D OVL_DEDUPE) {
> -               /* Update mode */
> -               ovl_copyattr(inode_out);
> -               ret =3D file_remove_privs(file_out);
> -               if (ret)
> -                       goto out_unlock;
> -       }
> +       ret =3D ovl_file_modify_prepare(file_out, op !=3D OVL_DEDUPE);
> +       if (ret)
> +               goto out_unlock;
>
>         realfile_out =3D ovl_real_file(file_out);
>         ret =3D PTR_ERR(realfile_out);
> diff --git a/fs/overlayfs/inode.c b/fs/overlayfs/inode.c
> index b2cf151b10886..bebaf23a1547a 100644
> --- a/fs/overlayfs/inode.c
> +++ b/fs/overlayfs/inode.c
> @@ -26,6 +26,9 @@ int ovl_setattr(const struct mnt_idmap *idmap, struct d=
entry *dentry,
>         bool full_copy_up =3D false;
>         struct dentry *upperdentry;
>
> +       if ((attr->ia_valid & ATTR_SIZE) && IS_IMMUTABLE(d_inode(dentry))=
)
> +               return -EPERM;
> +
>         err =3D setattr_prepare(idmap, dentry, attr);
>         if (err)
>                 return err;
>
