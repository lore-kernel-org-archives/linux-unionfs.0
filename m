Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797717709;
	b=fCtM0oAlU3GpWWSiBclZhhRk+qWBMCHC44ZF3yAOREKmBvhNa5bza72ToXGDSKt7VtPO
	 dIx6Sl6drg1gOxQPRAPFy9lhxvENpQiE2Z3y+XAWTWJup0u7Yia9pDG8SfsQkhJTXqUZe
	 1B9Y+owGv03nv64YTvSnbiCXqYJr3IjvgwSjnE8Y822/i3G0+dzb/C+0JxMSNZcuOtn2x
	 gT6fdNu3wA8XSmRxcGrugOEyx38virY0pV6TOvBCgU6NPX8sCzQkHlfzjDHFq5HPiEVEs
	 fkzfA24+QppXrLFq6+MaCpvsIDv0wXt3MUW7Sgq1zS+YuqZk+LHTuWYjSlNZfjT6oOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797717709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bCDHbY3SSfh40cTihXZPA8+Ag1dYM03ipXkaSDpGOl0=;
	b=NAYRoHAqSx0gYdrKdtrfN1qqz3e2uISHVqHEifVar2xrHgBcitXHLjp4sjxnWnOZNg9N
	 /xW9lFUHp7yDwvSKTC3xnOHkE7TcbtwX4rE6HQVWuZtbEEVkvThPvhiA5jqoEcPi91WTr
	 L6Ah49gLoqyFs1fBjg2E8x0k0ExtYUFF9KAcLCh7OSHpTkspAldZ1oMN/a1hFH4jDDQPm
	 VLYNY/amwt3jdzr3WVHXF1ULeTzvXReXR6dPPy7aFvH+r/nyiNMiSmO6fXUu2Faaf9o+f
	 l8fjuh6eMAtWjQzApkYbRXpY3pCYxHGowmZv0GNBgo4MCKnYvZrZelJD5aYvhGs196g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hb2IbIls;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23494606A333
	for <linux-unionfs@vger.kernel.org>; Sat, 19 Dec 2026 22:01:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23494606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hb2IbIls
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso2894700a12.1
        for <linux-unionfs@vger.kernel.org>; Sat, 19 Dec 2026 14:01:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797717707; cv=none;
        d=google.com; s=arc-20260327;
        b=UYhZcdj2lPWi0wahqCOAqFsGQoZVQuYHzrZr4NKj6Ica/T3TeUV8tNsQ14T1OqKzG9
         HGi5UlXcvTYvSFL8lbuCza8NXQIJKFhtjJLhcgVAR9b81i8ApKgRkQtlFe1Pwr9aqbPu
         QmrZ5Xgw/A9TL1cWST7i1tZmxndhNF10efLVI6sYymvYoZrW6fomwBVJZGftUmf3C4OA
         DDhJsCz0pMIyBciUiTCg4xFoKcvCDDYrpkMyKVx1C7EOYFBzVeiNaC0JlXxlhReJ89lw
         YootIK2mq3IBIjannAPAdnZYugpLycDyJCTQhh6pjOIZ6tL4Q2rl6hcgk9WOx1+flNjM
         1Ysw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bCDHbY3SSfh40cTihXZPA8+Ag1dYM03ipXkaSDpGOl0=;
        fh=A4HNC0YfTYWZ0okLcLO/hfRb+iW96S7djuHtDLt80sc=;
        b=LKVviINB7m8eD9ED8tTnwOjmESIyJuM2bcPn6ES7Bv7nveY7B5POLwPN9VYU15k5Ys
         aicRiTKxa3nRveiaGScqLfZsSvwd2KbhrdIjFuiTzgv6qcXKXRWAxBcBGFXjQC9T7ztU
         kewS1y7RkubfcbZsPtpcrVdlMNzcycSXlWRxhN8CtcQjy7vcG6hKE3U4bs0XwF84Q18c
         JYrShJkiPInP7i4y0bM5XY3Jf2ExwkIe8I3o/gMRbJzspTnFLw13JLvHVFJeKnKPYmKk
         KrxXADALK5wjD62Bp3uSMus+Om2cHBnBUFQ3MgPMbkdaLAzlPn7fJttAkHwhihSVT0fl
         xf/Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797717707; x=1798322507; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bCDHbY3SSfh40cTihXZPA8+Ag1dYM03ipXkaSDpGOl0=;
        b=Hb2IbIlsNqWiE8L/anRt9YBp2I4Rt9xr4jlwyF0QFvznfU1v2qFxDoYIgYo2Ujx11B
         tK8hE/xFpYBZTXRcsbubproiRYWxENHD4tieQwOPs2lxB95pwQdHo6C3Xn13HgzeTwqI
         pCIAL/duJAdEqrxaqE1+3vGLLpRqUpU4xpu37R5+H7c267yywN+lZagbqacNBvcvaMDe
         bIFIycRh3SLN5aSNIq1BIOuHklVe3xf5RTAzquIbe2JufdUqp5kqXXN5CMc2xFEcFW+i
         6WYKxexQzyyKH+uFsF28MlxOltWmWyeP+rIfGODblTWaLhjZyzXn3oOI5qhFkChu29j+
         wGYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797717707; x=1798322507;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bCDHbY3SSfh40cTihXZPA8+Ag1dYM03ipXkaSDpGOl0=;
        b=rRxqiIIv6ZUCx6fPrxTgOCC/J0Yn414MXhZTXK2d6QTFUzagGpBfFmtoEoqY9L4CGS
         YCXWQqA3dV64CSSFK8npXSoSeZpTZb2fALsQByMkwkqxvcaxymb/VN0JXnZD2VpTmbVr
         FhUf0ohfg7T0DPC7pRWVCiAyGFkFLn346m/nMapSMAk/NnH2QjJlzHMpUSi0YudkmiBl
         dPE1YFipPzrXNQUDfAb0Vv/28ZdopsPitP/bAt1N07NCrFKezLGYiWx6lvUYf8JQscrf
         qrH7eqtdbdVeBaTYdg+rOIu39dhhUZgT8COQVRbri8HSvnpRNxWoEiYuRxfz+/jDM9d8
         qvUA==
X-Forwarded-Encrypted: i=1; AL+hErFz5x2IIEnB3UZ3Z1m7QY7vtiikxwG/fGvSER/1qlA/hwp9m9K0bum1VIiK/bmvSu9tC4x8WsIaWdxBRPZ2@vger.kernel.org
X-Gm-Message-State: AB4q+uFWTG/yak4Ry/N0MjMPaepQjdvCYMZuztdskEwKRdEm2fm3+2bX
	sHJiZZ8KXvhnIN80qhLeZ2gqwzI4QQp09cKwok5AKVoLPdXL8DZ2prUDf+xNXg5tI+eVJMEA5xd
	nb/+cUqzJLtO14omDcNVctCWFAVcZ8Co=
X-Gm-Gg: AZFdTZeUs6R5cWv5I6RZ1L14LwtZLi9Lv+tjrxbuQmyeqAzVVagssp+V+4A42MucWy8
	rnsenwb/aHiemLJY9IiXLNDfBE6GU3cK4seTtMXCsyb7VXPoVUbTI6e5XJf6H1LjK1uumKDDrUz
	cIGAlOwG0qkAXqHWzjDBGbowLlsbKx/DEYP4OYpuNgGeLSZX9vkohmPPdgG7teaYz4uK+lhrnu5
	ungNrjsEr7nPXgVst6vTFbWq1OyUdZfKwKy96NGy5QlsScE60C5pkrLGiY/ckCuWgOksJcaHHWv
	/R88tXbr0UZFlpaJIw+JA3u44YEkyhqzUIH7xCSzqyFwSj2D0p6nfSns00Q6YwXvSVT2k1bxm9u
	P6wiFXfCCoptf+yhXo2rnJTeFTd2sbmXRQTiahii9BGz5/EBxn5w+8urdi+ERQjbk8YzRC4mOPa
	DvadJnMcN0tBB2s5w=
X-Received: by 2002:a05:6402:2341:b0:6ce:6a8c:ff5b with SMTP id
 4fb4d7f45d1cf-6ce6a8cffdfmr1141913a12.12.1797717706980; Sat, 19 Dec 2026
 14:01:46 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io> <20261211-b4-ovl-containerized-sync-v8-9-38df60ef4bec@bacik.io>
In-Reply-To: <20261211-b4-ovl-containerized-sync-v8-9-38df60ef4bec@bacik.io>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 19 Dec 2026 23:01:34 +0100
X-Gm-Features: Aa3M54rxCd356x2ZHj3AvRHS2bRdbvoJf9lIjPbBPyuCLH2fc5oOi-Fcn1Nfe6g
Message-ID: <CAOQ4uxiZnW0EYW-hh0P+Bqu6E2MKsXyxS6W7PLW_VP2HAaUPOA@mail.gmail.com>
Subject: Re: [PATCH v8 9/9] ovl: warn about a dirty upper inode that is not tracked
To: Josef Bacik <josef@bacik.io>
Cc: Miklos Szeredi <miklos@szeredi.hu>, Christian Brauner <brauner@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Christoph Hellwig <hch@infradead.org>, Chris Mason <mason@kernel.org>, 
	Chengguang Xu <cgxu519@mykernel.net>, OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>, 
	linux-unionfs@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 6:31=E2=80=AFPM Josef Bacik <josef@bacik.io> wrote:
>
> If a call to ovl_track_inode() is missing, syncfs() and unmount silently
> skip that inode, and the loss only shows after a crash.
>
> To find such calls, warn when an untracked inode is evicted while its upp=
er
> inode is dirty.  Use pr_warn_once() and not WARN_ON(), since others can
> dirty the upper inode as well.
>
> Avoid the two kinds of false warning that fstests runs into:
>
>  - Decoding a file handle can change the atime of an upper directory, so
>    ignore an upper inode that only has dirty timestamps.
>  - The upper directory can be filled before the mount, so track an inode
>    whose upper inode is already dirty at lookup.  A sync then writes that
>    inode too.
>
> Suggested-by: Amir Goldstein <amir73il@gmail.com>
> Signed-off-by: Josef Bacik <josef@bacik.io>
> ---

Very nice!
Some nits.

>  fs/overlayfs/inode.c     |  2 ++
>  fs/overlayfs/overlayfs.h |  2 ++
>  fs/overlayfs/super.c     |  1 +
>  fs/overlayfs/sync.c      | 40 ++++++++++++++++++++++++++++++++++++++++
>  4 files changed, 45 insertions(+)
>
> diff --git a/fs/overlayfs/inode.c b/fs/overlayfs/inode.c
> index 6d4ca6f3dd2a2..02cbd4dd82bb5 100644
> --- a/fs/overlayfs/inode.c
> +++ b/fs/overlayfs/inode.c
> @@ -1330,6 +1330,8 @@ struct inode *ovl_get_inode(struct super_block *sb,
>
>         if (inode_state_read_once(inode) & I_NEW)
>                 unlock_new_inode(inode);
> +
> +       ovl_track_if_dirty(inode);
>  out:
>         return inode;
>
> diff --git a/fs/overlayfs/overlayfs.h b/fs/overlayfs/overlayfs.h
> index 37a810478327b..da35740910a5d 100644
> --- a/fs/overlayfs/overlayfs.h
> +++ b/fs/overlayfs/overlayfs.h
> @@ -911,6 +911,8 @@ void ovl_track_init(struct ovl_fs *ofs);
>  void ovl_track_exit(struct ovl_fs *ofs);
>  void ovl_track_inode(struct inode *inode);
>  void ovl_untrack_unlinked(struct inode *inode);
> +void ovl_track_if_dirty(struct inode *inode);
> +void ovl_check_tracked(struct inode *inode);
>  void ovl_drop_tracked(struct ovl_fs *ofs);
>  long ovl_nr_cached_objects(struct super_block *sb, struct shrink_control=
 *sc);
>  long ovl_free_cached_objects(struct super_block *sb, struct shrink_contr=
ol *sc);
> diff --git a/fs/overlayfs/super.c b/fs/overlayfs/super.c
> index b0a508d812b56..7f0d6d20a4d2d 100644
> --- a/fs/overlayfs/super.c
> +++ b/fs/overlayfs/super.c
> @@ -249,6 +249,7 @@ static void ovl_destroy_inode(struct inode *inode)
>  {
>         struct ovl_inode *oi =3D OVL_I(inode);
>
> +       ovl_check_tracked(inode);
>         dput(oi->__upperdentry);
>         ovl_stack_put(ovl_lowerstack(oi->oe), ovl_numlower(oi->oe));
>         if (S_ISDIR(inode->i_mode))
> diff --git a/fs/overlayfs/sync.c b/fs/overlayfs/sync.c
> index d204daabc1c72..c34eda3894125 100644
> --- a/fs/overlayfs/sync.c
> +++ b/fs/overlayfs/sync.c
> @@ -164,6 +164,45 @@ void ovl_untrack_unlinked(struct inode *inode)
>                 ovl_untrack_if(inode, ovl_unlinked);
>  }
>
> +/*
> + * Timestamps alone do not count.  A read can change the atime with no c=
all into
> + * overlayfs, as when exportfs reads a directory to decode a file handle=
.

This sounds like everything else except timestamps is counted, but it's not=
.
Only the data changes are counted (and size), so it would be more
accurate to call this ovl_upper_dirty_data() and say so in the comment.
For v9, if you go with the definition of SB_I_SYNCFS_METADATA,
then dirty data is exactly what we need to warn on.

> + */
> +static bool ovl_upper_dirty(struct inode *inode)
> +{
> +       struct inode *upper =3D ovl_inode_upper(inode);
> +
> +       if (!upper || !upper->i_nlink)
> +               return false;
> +
> +       return inode_state_read_once(upper) & (I_DIRTY_DATASYNC | I_DIRTY=
_PAGES);
> +}
> +
> +/*
> + * @inode is new.  Its upper inode can be dirty already, from before the=
 mount
> + * for example.  Track @inode then, or ovl_check_tracked() would take th=
at for a
> + * modification that overlayfs has missed.
> + */
> +void ovl_track_if_dirty(struct inode *inode)
> +{
> +       if (ovl_upper_dirty(inode))
> +               ovl_track_inode(inode);
> +}

When reading the ovl_get_inode() hunk I was missing this explanation.
and the name of the helper doesn't sound like it's only for new inode
and it is only called from this one call site, so..
I think it would be better inlined there.


> +
> +/*
> + * @inode is being evicted.  If it is not tracked and its upper inode is=
 dirty,
> + * a call to ovl_track_inode() may be missing.  This is not a WARN_ON(),=
 because
> + * others can dirty the upper inode as well, like a task that uses the u=
pper
> + * filesystem directly.  fstests looks for this message.
> + */
> +void ovl_check_tracked(struct inode *inode)
> +{
> +       if (ovl_tracks_dirty(OVL_FS(inode->i_sb)) &&
> +           !ovl_test_flag(OVL_TRACKED, inode) && ovl_upper_dirty(inode))
> +               pr_warn_once("upper inode is dirty and not tracked (%pd2)=
\n",
> +                            ovl_i_dentry_upper(inode));
> +}

As I suggested in the test patch, please generalize with:

ovl_warn_tampered("upper inode is dirty and not tracked (%pd2)\n",
                            ovl_i_dentry_upper(inode));

Thanks,
Amir.
