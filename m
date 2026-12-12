Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797094748;
	b=F7kETShST1Z7OC+jXHqfNEkQyhznyL8B8mKkag4+HnjsRvsQzvwZkMb8xECN603CVgU5
	 T8vzhLemfs5L0Rj/7wVShPUgE8NRx0vUeh4ER4B6Mc/zOTdFk7caVt3Sas+6uy0S3Ld6A
	 SLtK6QCrDXhRVHgmAjvltdstIPKGHBeng9llPgyupAj3ezaOIFn+Xep/DG4vthzPcX6rv
	 fJ2XSELlUm+a1MMNGGxo+u8wrT2zwsO6dpNpTdcUsyq2/IuRLskrxZwgzZBqiIHaK+gJQ
	 4MQOrdXEUTzf/yE2dLWLA2V3FzUI8ohGP4qRgpY4G7Xct4QgPN2tYNbwLHCHHR8/3Iw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797094748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ZxLmG+4SwWpMruQ1DzlFTDOcLUiAV9yfzQP47VbGktE=;
	b=mlsQn66KudDti2ZtYMGWSEiTT48/EaQfLCJG76CSwn309/EEJ/JZVtXeBqXbSNhSyp+w
	 Cb1k00rjVXzesLgt13XptcxtNsuP/Roal9nS/3KxX58flVpOFv+1kYVEqcD9Hk8w7o+cF
	 PFdwyMKQoILBlRYzpLewAmffrF2pwp3bYKONdsfUPxxozWUf+5RCs8+gWlKaui5jGLa1e
	 Lu6TnrFpw+Ce/4p051yyDzzZ0nZNVfPzRL+z0J2hccz0AGQyX+dZD36lr+OXTH29x7Lmx
	 SiPIS78A0sO2Yob8t5ldxC9jafKIs2gZ5IcjtcCWD45sMQ974m6KyBfYx1fC6B0Fpzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s0d8buTu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01CFC606A31D
	for <linux-unionfs@vger.kernel.org>; Sat, 12 Dec 2026 16:59:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01CFC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s0d8buTu
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1e8so1573675a12.3
        for <linux-unionfs@vger.kernel.org>; Sat, 12 Dec 2026 08:59:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797094746; cv=none;
        d=google.com; s=arc-20260327;
        b=LX9hWI3e/k625UBfV7Xn+hSat3WnM3Vn4K7SQZoLfRXxZyM/YFpleIcptX3qX9Vtkc
         A0wsDHogX9Wqitr1pnazfVYqI9PN7Plt8J05jlHPG3uB5ZsJppmV3bFnp3UaXm5tUIo2
         BCiYXjGGCRp7hXxKxsD6Wz44I8iOfPULOX7y7qWgTIYpmckafGDxo+g6s1LY/qXJPGsU
         MqYc1qTfhIihA4nrhCpy2t82suvbtV5wiHAaEfw99Qm52J34B1xZExRxGOi44t0mEkBK
         N84DDnvfwCbL0iXFv6cjmMP7m/curWdN43ZPilAg/gMRWOEzLUCRFPdlsDhxULR34EX9
         qsiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZxLmG+4SwWpMruQ1DzlFTDOcLUiAV9yfzQP47VbGktE=;
        fh=aslW8PpmBqma1lTWo4GMltDYT/9Ji7ShmL8EJSx5icc=;
        b=NbvhQbc7WdScIVKNpj9BTGGCPGgNvjdLwkCjPqBKlbAKA0RrN/2wRVFcf5eZ/uCFW+
         ABF0GWA+f2t7M2jpTkLuOCqsmT3P/VhKhaAXHKJqQnhgVAFg1220HTGgfjGe9vGhTrO1
         /Ryya1CSds4Mdk3qnSM+Z4qDIBdaw671XnC8HgnbT28vpjgptmj7s5TaQxm863yAdFs8
         LptSRgt7paQBwgrDUADCqk74gjIdo169AVFD2eOmc/giqaGuM3L7YMP95u3XW4D6gHQm
         Shbi6GQP/Wlmk1hYBYyVLtIAmdrOEmoWgwK9fSSZsmyz6EkLQ4qV/T29OYeuSE57L83A
         16Dw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797094746; x=1797699546; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZxLmG+4SwWpMruQ1DzlFTDOcLUiAV9yfzQP47VbGktE=;
        b=s0d8buTuxXk02i8ZLvZdEMAv9UkDghXDYODlDvsfoqD3fyCJXjyfrFOy9ugxQk/Uvg
         ScUERtYUAcFkWK0p+XX4BjQAs+xMR55D2PJXJ24o9L7KrruV648ox+w+ObTMWpy5TDFL
         RrlTpdLM1G8XmJ2E8bcmcxoYdyRjgqIJHQkp+S3pxat8K7seRk+jC6V1O2teXWAmHct+
         RtM9/y4vB1KMcbB0pud6FTFmZOc7M37tWc5X3+wzFt+gQpgvFIQuMeGeMQkJ2LN79tPH
         MYtfdUUPfg/Beick3FVK48XoQ3v+Ub8lmB7KVks9rgsEJk5MZdJ0DPnJQ5W62+sRVNNH
         eU/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797094746; x=1797699546;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZxLmG+4SwWpMruQ1DzlFTDOcLUiAV9yfzQP47VbGktE=;
        b=WZ3FKsgsreRdRqLG7qH+PyRxv+WaQ2hMW1dw4hkuGZV071fWuDpqnLpuuXkivkXWxW
         VB7fqixHn13X5Vw0ORgKoI584vr6lmmoDxBo2w/cNBljUOKGKW6uuCGicFmpmvpR8/o2
         f7a65g2Ew0/XknmfZN6hXJ9fE4hkfBKl2pZ+6n2B+ZywDesJCqBee9JT9hFqnK+1san5
         bLD5Me+0g+4KS/0jHPOPB1/9pwid0g0jH26Ep6dqoRwq/ISid2heeYoxYsmnpIXaZ36k
         3ZnaiIolzG6KIS21YGRZ51M/sv0Wlo5A1yQbTzpwDRfoL+hnI/G8h+ZHLE/WWPtV7tGc
         L4Lw==
X-Gm-Message-State: AB4q+uEH0c9IdPNNJDNVpYoFx1aa2plKhEs+QhaELR38p5T0g3Iuqu0T
	aWUsuR6tVvFZk7NKi7Firw1zUYw906X0w7Z2GhD51a0nZPrBLz7Btp4VVgx3iEJM0B8djPDwQn3
	qLh8+0ZtIMiWr/hX0rPcns5sgVvMSnHU=
X-Gm-Gg: AZFdTZe3EkQz/qfPwSO184lLxHwel9i58KsHP9wVtE4mpWh5BEL70j4J1te/1PB8vT9
	g0q3get2sToBaWAVhMKcKGviGo+9OdCimVJpH4JL1g4R52N3M/Ecg7B+oJVcGgeT7HQzYp9zUZq
	xq9AJhP0BnDdTORl1tVW5o3aIaQKBCzWudS6rn26ScBGhpipemEN1r0dQliHBujyBUfEPIfxnng
	wo6cLovnULXOnkC+s4qMutxwSK0HKKBgBreWPEGYbfRhF0+OqiIdmhgbrE44tC3CGxLWKGX99pG
	y4mGWi6fcISbAsF8S/SLXIJ3lfhkXMEutYUlmdaZpKdhFXdTZa8BM5y5Nffg6fJLY3L6+9+x6uU
	46Srwi8R7mUQBcT2ADUXXghGfU9ZKqzaKtIrZRQv9oJY4c7wmEEvL1gc2jz3+Cdn3w4icvg==
X-Received: by 2002:a05:6402:2805:b0:6bd:b1f:2ed6 with SMTP id
 4fb4d7f45d1cf-6c3c2a2324bmr622908a12.2.1797094746056; Sat, 12 Dec 2026
 08:59:06 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAOQ4uxjbRWEhnbuhpQ40piyidzq5TFqv=LUzqJw5=ud3RFjHrQ@mail.gmail.com>
 <20261209140952.883-1-rinkairinne2.28@gmail.com>
In-Reply-To: <20261209140952.883-1-rinkairinne2.28@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 12 Dec 2026 17:58:54 +0100
X-Gm-Features: Aa3M54pyvgcCvG9cIYN3M9hgAU6k1fHtr4yHKVF-sIMOlYx8cwzfmXON02CndV0
Message-ID: <CAOQ4uxhMcxWYms99QzL6kWa-0HaVTN5rUvBQG+9bruo=bUfu+w@mail.gmail.com>
Subject: Re: [PATCH v2] ovl: rehash inode on copy up when its lookup key changes
To: JUCK-Kurohasu <rinkairinne2.28@gmail.com>
Cc: linux-unionfs@vger.kernel.org, miklos@szeredi.hu
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 3:10=E2=80=AFPM JUCK-Kurohasu <rinkairinne2.28@gmail=
.com> wrote:
>
> From: "JUCK (Kohei Shimo)" <rinkairinne2.28@gmail.com>
>
> Since commit 764baba80168 ("ovl: hash non-dir by lower inode for
> fsnotify"), a lower non-dir that is not a hardlink is hashed by its lower
> inode at lookup time, before copy up.  ovl_inode_update() inserts the
> inode into the inode hash only if it is still unhashed, so after copy up
> the inode stays hashed by the lower inode.
>
> Unless the file is a metacopy file, a later lookup of the upper dentry
> finds the lower again only by decoding the origin file handle.  When the
> lower fs cannot decode file handles and index is off, copy up stores a
> null origin fh.  When the lower fs has a null or duplicate uuid, copy up
> stores the origin fh, but ovl_check_origin_fh() does not decode it.  In
> both cases the lookup has only the upper inode as the key.  It does not
> find the cached overlay inode and creates a second one for the same
> upper inode.  This happens on every new hardlink, because
> ovl_instantiate() drops the new dentry to force a lookup, and on the
> same name after its dentry is evicted while the inode is pinned, e.g. by
> an inotify watch.  The two overlay inodes differ in st_ino and test -ef,
> and flock(), POSIX locks, inotify watches and the ETXTBSY check treat
> them as two files.
>
> A null origin fh is stored in a mount made from a user namespace, where
> ovl_can_decode_fh() checks CAP_DAC_READ_SEARCH against the initial user
> namespace, and with a lower fs without export operations.
>
> Factor the key selection out of ovl_get_inode() into ovl_hash_key() and
> make ovl_inode_update() rehash the inode if the key that a lookup of the
> upper dentry would use differs from the current one.  Copy up passes
> c->indexed and the lower that such a lookup would find: the lower of a
> directory or a metacopy file, which lookup finds by name or redirect,
> and the lower of another non-dir only if its origin fh is not null and
> its lower fs has a usable uuid.
>
> The key does not change for directories, metacopy files, indexed files
> and files with a decodable origin.  A lower hardlink that is broken on
> copy up is not hashed at lookup and is hashed by its upper inode as
> before.
>
> Reproducer, from an unprivileged account:
>
>   unshare --user --map-root-user --mount sh -c '
>     d=3D$(mktemp -d)
>     mount -t tmpfs none "$d"
>     mkdir "$d"/l "$d"/u "$d"/w "$d"/m
>     echo AAAA > "$d"/l/f
>     mount -t overlay overlay \
>           -o lowerdir=3D"$d"/l,upperdir=3D"$d"/u,workdir=3D"$d"/w,userxat=
tr "$d"/m
>     ln "$d"/m/f "$d"/m/h
>     stat -c "%n ino=3D%i" "$d"/m/f "$d"/m/h
>     test "$d"/m/f -ef "$d"/m/h; echo "test -ef rc=3D$?"
>   '
>
> Before, the two names report different inode numbers and test -ef
> returns 1.  After, they report the same inode number and test -ef
> returns 0.
>
> Fixes: 764baba80168 ("ovl: hash non-dir by lower inode for fsnotify")
> Signed-off-by: JUCK (Kohei Shimo) <rinkairinne2.28@gmail.com>
> ---
> v2:
> - Drop the separate rehash condition.  Factor the key selection out of
>   ovl_get_inode() into ovl_hash_key() and rehash in ovl_inode_update()
>   only when the key changes, as suggested by Amir.
> - v1 also rehashed directories and metacopy files with a null origin fh
>   by their upper inode, although a later lookup still finds them by
>   their lower inode.  This version keeps the lower key for them.
> - One difference from the suggestion: a non-dir with a non-null origin
>   fh is also rehashed by its upper inode if its lower fs has a null or
>   duplicate uuid, because ovl_check_origin_fh() skips such layers and
>   the lookup then has only the upper inode.  Without this, a lower on a
>   separate ext2 fs with a null uuid still gives two inodes for a
>   hardlink in the test below.
> - Tests: added a merge directory and a metacopy file that are watched
>   with inotify, copied up, evicted from the dentry cache and watched
>   again.  The index=3Don case now runs on a mount made in the initial use=
r
>   namespace, because index cannot be enabled in a userns mount.
>
> v1 was sent to Amir off-list, as a reply to the report:
> https://lore.kernel.org/linux-unionfs/CAOQ4uxjbRWEhnbuhpQ40piyidzq5TFqv=
=3DLUzqJw5=3Dud3RFjHrQ@mail.gmail.com/T/#t
>
>
> Testing: v7.4-rc6 under QEMU (x86_64), with lockdep, KASAN, DEBUG_LIST
> and DEBUG_OBJECTS enabled; no kernel warnings.  A static test program
> runs as init.  Part A runs in the initial user namespace (index=3Don on
> tmpfs; a ramfs lower, which has no export operations, with and without
> metacopy=3Don; an ext2 lower with a null uuid; a userxattr mount made by
> root).  Part B runs in a user namespace like the reproducer, which was
> also run as is with busybox as uid 1000.  Checks that report two inodes
> for one file:
>
>                                          v7.4-rc6   v1   v2
>   hardlink of copied up file (userns)        split   ok   ok
>   hardlink of copied up file (ramfs lower)   split   ok   ok
>   hardlink of copied up file (null uuid)     split split  ok
>   same name after dentry eviction            split   ok   ok
>   symlink copy up + hardlink                 split   ok   ok
>   merge dir after dentry eviction            ok   split   ok
>   metacopy file after dentry eviction        ok   split   ok
>   index=3Don, indexed and decodable origin     ok     ok    ok
>   userxattr mount made by root               ok     ok    ok
>   pure upper hardlink (control)              ok     ok    ok
>
> Question: with metacopy=3Don and a lower without export operations, a
> metacopy file whose data is copied up later still splits after its
> dentry is evicted.  ovl_copy_up_meta_inode_data() removes the metacopy
> xattr, so a lookup no longer finds the lower by name, but the inode stays
> hashed by the lower inode.  Unpatched kernels behave the same, so I left
> it out of this patch.  Should it be fixed here or separately?
>

The metacopy data copy up case should be fixed separately,
in a follow up patch.

> Tool use: the code changes, the commit message draft and the test
> programs in this version were written with an AI coding assistant
> (Claude), based on Amir's review.  The test results above come from runs
> that the assistant made in its own sandbox, not on my machine.
>
>  fs/overlayfs/copy_up.c   | 24 ++++++++++++++++++++++--
>  fs/overlayfs/inode.c     | 23 ++++++++++++++++++-----
>  fs/overlayfs/overlayfs.h |  5 ++++-
>  fs/overlayfs/util.c      | 26 +++++++++++++++++++++-----
>  4 files changed, 65 insertions(+), 13 deletions(-)
>

Hi Kohei,

Thanks for v2, this is the direction I had in mind.
A few minor comments below.

> diff --git a/fs/overlayfs/copy_up.c b/fs/overlayfs/copy_up.c
> index c147ad1..b5b810a 100644
> --- a/fs/overlayfs/copy_up.c
> +++ b/fs/overlayfs/copy_up.c
> @@ -753,6 +753,25 @@ DEFINE_CLASS(copy_up_creds, const struct cred *,
>              if (!IS_ERR_OR_NULL(_T)) ovl_revert_copy_up_creds(_T),
>              ovl_prepare_copy_up_creds(dentry), struct dentry *dentry)
>
> +/*
> + * The lower dentry that a lookup of the copied up dentry will find: a d=
ir or
> + * a metacopy file finds its lower by name or by redirect, and another n=
on-dir
> + * finds it only by decoding the origin file handle, so not with a null =
one,
> + * nor on a lower fs with a null or duplicate uuid, see ovl_check_origin=
_fh().
> + */
> +static struct dentry *ovl_copy_up_lookup_lower(struct ovl_copy_up_ctx *c=
)
> +{
> +       const struct ovl_layer *layer =3D ovl_layer_lower(c->dentry);
> +
> +       if (S_ISDIR(c->stat.mode) || c->metacopy)
> +               return c->lowerpath.dentry;
> +
> +       if (c->origin_fh && !(layer->fsid && layer->fs->bad_uuid))
> +               return c->lowerpath.dentry;
> +

ovl_copy_up_lookup_lower() duplicates the bad_uuid rule
of ovl_check_origin_fh().
Please consider factor out a helper and use it in both places,
so they cannot drift apart.

> +       return NULL;
> +}
> +
>  /*
>   * Copyup using workdir to prepare temp file.  Used when copying up dire=
ctories,
>   * special files or when upper fs doesn't support O_TMPFILE.
> @@ -839,7 +858,7 @@ static int ovl_copy_up_workdir(struct ovl_copy_up_ctx=
 *c)
>                 ovl_set_upperdata(inode);
>         if (S_ISDIR(inode->i_mode))
>                 ovl_set_flag(OVL_WHITEOUTS, inode);
> -       ovl_inode_update(inode, temp);
> +       ovl_inode_update(inode, temp, ovl_copy_up_lookup_lower(c), c->ind=
exed);
>  out:
>         ovl_end_write(c->dentry);
>
> @@ -914,7 +933,8 @@ static int ovl_copy_up_tmpfile(struct ovl_copy_up_ctx=
 *c)
>
>         if (!c->metacopy)
>                 ovl_set_upperdata(d_inode(c->dentry));
> -       ovl_inode_update(d_inode(c->dentry), newdentry);
> +       ovl_inode_update(d_inode(c->dentry), newdentry,
> +                        ovl_copy_up_lookup_lower(c), c->indexed);
>
>  out:
>         ovl_end_write(c->dentry);
> diff --git a/fs/overlayfs/inode.c b/fs/overlayfs/inode.c
> index f1c6df3..9881ef0 100644
> --- a/fs/overlayfs/inode.c
> +++ b/fs/overlayfs/inode.c
> @@ -1212,6 +1212,20 @@ static bool ovl_hash_bylower(struct super_block *s=
b, struct dentry *upper,
>         return true;
>  }
>
> +/*
> + * Return the inode that an overlay inode with these real dentries is ha=
shed
> + * by, or NULL if it is not hashed (a lower hardlink that will be broken=
 on
> + * copy up).
> + */
> +struct inode *ovl_hash_key(struct super_block *sb, struct dentry *upper,
> +                          struct dentry *lower, bool index)
> +{
> +       if (ovl_hash_bylower(sb, upper, lower, index))
> +               return d_inode(lower);
> +
> +       return upper ? d_inode(upper) : NULL;
> +}
> +
>  static struct inode *ovl_iget5(struct super_block *sb, struct inode *new=
inode,
>                                struct inode *key)
>  {
> @@ -1234,8 +1248,9 @@ struct inode *ovl_get_inode(struct super_block *sb,
>                 .dentry =3D upperdentry ?: lowerdentry,
>                 .mnt =3D upperdentry ? ovl_upper_mnt(ofs) : lowerpath->la=
yer->mnt,
>         };
> -       bool bylower =3D ovl_hash_bylower(sb, upperdentry, lowerdentry,
> -                                       oip->index);
> +       struct inode *key =3D ovl_hash_key(sb, upperdentry, lowerdentry,
> +                                        oip->index);
> +       bool bylower =3D lowerdentry && key =3D=3D d_inode(lowerdentry);
>         int fsid =3D bylower ? lowerpath->layer->fsid : 0;
>         bool is_dir;
>         unsigned long ino =3D 0;
> @@ -1249,9 +1264,7 @@ struct inode *ovl_get_inode(struct super_block *sb,
>          * not use lower as hash key if this is a broken hardlink.
>          */
>         is_dir =3D S_ISDIR(realinode->i_mode);
> -       if (upperdentry || bylower) {
> -               struct inode *key =3D d_inode(bylower ? lowerdentry :
> -                                                     upperdentry);
> +       if (key) {
>                 unsigned int nlink =3D is_dir ? 1 : realinode->i_nlink;
>
>                 inode =3D ovl_iget5(sb, oip->newinode, key);
> diff --git a/fs/overlayfs/overlayfs.h b/fs/overlayfs/overlayfs.h
> index 646f8ff..ddddc84 100644
> --- a/fs/overlayfs/overlayfs.h
> +++ b/fs/overlayfs/overlayfs.h
> @@ -532,7 +532,8 @@ bool ovl_has_upperdata(struct inode *inode);
>  void ovl_set_upperdata(struct inode *inode);
>  const char *ovl_dentry_get_redirect(struct dentry *dentry);
>  void ovl_dentry_set_redirect(struct dentry *dentry, const char *redirect=
);
> -void ovl_inode_update(struct inode *inode, struct dentry *upperdentry);
> +void ovl_inode_update(struct inode *inode, struct dentry *upperdentry,
> +                     struct dentry *lowerdentry, bool index);
>  void ovl_dir_modified(struct dentry *dentry, bool impurity);
>  u64 ovl_inode_version_get(struct inode *inode);
>  bool ovl_is_whiteout(struct dentry *dentry);
> @@ -878,6 +879,8 @@ struct inode *ovl_new_inode(struct super_block *sb, u=
mode_t mode, dev_t rdev);
>  struct inode *ovl_lookup_inode(struct super_block *sb, struct dentry *re=
al,
>                                bool is_upper);
>  bool ovl_lookup_trap_inode(struct super_block *sb, struct dentry *dir);
> +struct inode *ovl_hash_key(struct super_block *sb, struct dentry *upper,
> +                          struct dentry *lower, bool index);
>  struct inode *ovl_get_trap_inode(struct super_block *sb, struct dentry *=
dir);
>  struct inode *ovl_get_inode(struct super_block *sb,
>                             struct ovl_inode_params *oip);
> diff --git a/fs/overlayfs/util.c b/fs/overlayfs/util.c
> index fd4b1fc..43988a7 100644
> --- a/fs/overlayfs/util.c
> +++ b/fs/overlayfs/util.c
> @@ -589,9 +589,14 @@ void ovl_dentry_set_redirect(struct dentry *dentry, =
const char *redirect)
>         oi->redirect =3D redirect;
>  }
>
> -void ovl_inode_update(struct inode *inode, struct dentry *upperdentry)
> +/*
> + * @lowerdentry is the lower dentry that a lookup of @upperdentry would =
find,
> + * if any.
> + */
> +void ovl_inode_update(struct inode *inode, struct dentry *upperdentry,
> +                     struct dentry *lowerdentry, bool index)
>  {
> -       struct inode *upperinode =3D d_inode(upperdentry);
> +       struct inode *key;
>
>         WARN_ON(OVL_I(inode)->__upperdentry);
>
> @@ -600,9 +605,20 @@ void ovl_inode_update(struct inode *inode, struct de=
ntry *upperdentry)
>          */
>         smp_wmb();
>         OVL_I(inode)->__upperdentry =3D upperdentry;
> -       if (inode_unhashed(inode)) {
> -               inode->i_private =3D upperinode;
> -               __insert_inode_hash(inode, (unsigned long) upperinode);
> +
> +       /*
> +        * The inode was hashed at lookup time, before copy up.  Rehash i=
t if
> +        * a lookup of the upper dentry would now use another key, so tha=
t the
> +        * lookup finds this inode instead of creating a second one for t=
he
> +        * same upper inode.  This hashes a lower hardlink that was broke=
n on
> +        * copy up and was not hashed at all, and rehashes a non-dir with=
 a null
> +        * origin file handle, which a lookup finds only by its upper ino=
de.
> +        */
> +       key =3D ovl_hash_key(inode->i_sb, upperdentry, lowerdentry, index=
);
> +       if (inode->i_private !=3D key) {
> +               remove_inode_hash(inode);

Please add a comment explaining why the window between
remove_inode_hash() and __insert_inode_hash() is harmless.

> +               inode->i_private =3D key;
> +               __insert_inode_hash(inode, (unsigned long) key);
>         }
>  }
>

Please post v3 along with the metacopy fix and tests,
covering at least the hardlink after copy up and the merge dir
and metacopy file after dentry eviction.

Thanks,
Amir.
