Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797724582;
	b=y9mBvlPqoRK/mQ9cR4ghc11pFbaB1du/4t479xLI6KiE7XDuCIOdwlS+Pci6i4o8gGus
	 7qNAVjmfHVtngXLWxl+Ajz71LlbCNmgm5l1vyFLPm1SPTvYss69KnzJe9X/V+5FBzbuCg
	 I5MOUqXPpNeZI/sZ5VaxU32NcEclw1eHoVWiW0CZIv5l0G5S1XaR4AtHYYPOCSNJEzLPF
	 mmABiMO7M41PkXbMFHNBpLxXKh8Mef6oNqfvegJxAz7QnXuAAztUFCmV2Oa5ZIg7nYDTg
	 pSKS4ssAOF1yMWktnH5uI9WvnK/0BMXUWb9syxgDw/eFYrHGlaOL4kOLBvutiD8Q7MA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797724582;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WtXMI8c3136KwxCgnqYJsVaOmYjZLWoixpLwt9tYsxA=;
	b=WW5mdjVs9AJ5EMe4ENu79fU8dxGX5gltJ0UsEp7rBILYNGQGzDErVpBE+dALwRcTb4xx
	 yT3HeH67n7X/wA6fSBIP2xVXnr9nTnhJm/sBlpOFK4G7b6JXYW0yD17oCZtC4uAuZH5Gw
	 gPv/fizoSKv2lHoQn/uG9DfvSl4FAMf5FdpbBeILuDioqj+JWL86DSQ5CvpmYXYwwAH1B
	 5KWm6YuMjfNpMKj6jNGY+t4b09G4n57cB7tU0CKaDteRE9sJtRteBMgtpSZbV15WY6u4M
	 3DXiVk/9nKV3zxeYuutE73ZALNa1ykY1S9fofjdbA88O8t9xR54PZHl6gGZjOBl+x4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0g8mWG3z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7726F606A32F
	for <linux-unionfs@vger.kernel.org>; Sat, 19 Dec 2026 23:56:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7726F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0g8mWG3z
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so2715558a12.1
        for <linux-unionfs@vger.kernel.org>; Sat, 19 Dec 2026 15:56:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797724580; cv=none;
        d=google.com; s=arc-20260327;
        b=Mr7kaZK+iHkXi+wvp/f+uNSKtV8EMG9NE8t9ilKUZ4tvLOIsq2W0fQgbIw/mehI98B
         TwuuefFviEdaKs+8dyXpk21g8zX08zpVD58bnBPHggVppyFCa1hUAz9GB/ZNv6YVOfPs
         bGzVae0XgrkTsCMF8nQpY6NAmUQbqchCJNmjfkNXsTbSxay6OoODW9fzhBlCX2Q74zeo
         lIeKnSS3mO8lSFAhRsmxd5m9qYwiHMyd0fpRO0N0FCfhKWtScUge0BM5CFi0FVr8CPsU
         Qkg/oOYAxMxRwaOjsohYt00jd0ql8QCLYqvVncrgrP1YuCDzloeMU1uYEJffUYiGQ4tE
         gJ/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WtXMI8c3136KwxCgnqYJsVaOmYjZLWoixpLwt9tYsxA=;
        fh=5034axnFTQsRslWt1s6qQTGUrargs9mJ9yMvF2FKG3s=;
        b=BA+Bqw3seo0nsQa1EmPLEKDa11xqMporJyW9z+xSqGQZSQCbFgSfsm40PAcaf/2s62
         bRhh4mYa33eT9Fj6jD9Y/6+2FPh3XnCvODbLHdN1thgij80zqxTTomrud6ib6MfOk/q3
         lsRp64Jdd/QUu+Ntr291WQuIYKw3jHFgXw6J6CPDzJtjtvVeeEgmvcfR1IM0Z+4E/7Yy
         JIA8o/ULNwhCIFJtFVWmXBcNw6yrRGqElHHCJeUJT2dh+0r2VXyj91NWQLXAjg4RdGUs
         y1MsyhSSDLLcGZr3X4memL//coysnhmijYj6UG1kqn2pmxnVnjg++p5Qv0vxDeiSoNYz
         gkAg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797724580; x=1798329380; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WtXMI8c3136KwxCgnqYJsVaOmYjZLWoixpLwt9tYsxA=;
        b=0g8mWG3zSYvDzMqfYiB8Y7AMb8P3+nnZRF+jF2TIRRzcKy9HimdN3anHDqCZJCY4Ip
         qCPA4AsKogyaoXHX83UTu5mbX/VJbU2yOp1cToAykJ6dlSINS/6YwSvsgXzBZi3YNDz9
         iGg/qZFBbGFwcctJcTgYrHZitqa9ngCfKUXAath7CvZTv0DiKZKFetHtrsMXsSspqaqY
         3bzi6m28D+DWwYRnHPrjFgD2b8VPZ8Bi7ZaPVjQfbX6CrzqzBtNykbM2b7Re1K9Tl87i
         V54YQy+nrTfuzJIkOgTXac5ovYVQfWlv1Jz93RRWOlcUkgwEzt0DR/IHwlsp7O3b8CJd
         ECQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797724580; x=1798329380;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WtXMI8c3136KwxCgnqYJsVaOmYjZLWoixpLwt9tYsxA=;
        b=xwb+sn2bVeqgy8w3y3AEBZm1bOALT+tOj29BjJ7kN9le+15O6Y4h0rMiAIpQM7VJVw
         +/eOfNcE54OKoBcUJQ8sGlBhiJ7nkF0EvqZ4s84CO9XADFiLCZ3Pt9EHt82EZElUaZLP
         qUygxle3ll96lJ+CyJ7gJIC4QK6fM0Aee0fu3e8sd0OpLXmJSv2lMKUMB23L1OprANyZ
         KgKyBa43uVNDqI1CL+XslC6AxPqmXip4vggljznm2KYUUywEL+6yRo3E0LCiaE5nMOng
         tMmvlCH9y77wEiUCuuBocmTrlNu/TBxaJhHNpvw7zX4Gkyh5EfbyD1I62BmVfPnwgdM/
         xfbA==
X-Forwarded-Encrypted: i=1; AL+hErGaF0+KcwzvscnsFpVtuALXEjC3Ay7mZapBC1DRd4+wO0Xr10z9ILoT5Lc/adaj3bCjl1EHapQadR1EFHNI@vger.kernel.org
X-Gm-Message-State: AB4q+uH1977EKuRi1Ypjtxby+du7uJ4unIlDuhiORQmngvf997SfUy0b
	AygsxLe6r1N9uCDllnuHK5BjM5E7/mMZW4AaWCp9cs91/VfUecahGgEI3XEG6n7Yv02JJAkBCJD
	NuaUW3GEwXIItUy7vd51PLHKRlSQzFGk=
X-Gm-Gg: AZFdTZeWFbyXQNDP7gRVSJ+CfIh1mICb/MkEzP/+dXUMi1feZyEofSxIunlhKunHkOf
	aCdaDnFS1Y49O+T+KlruScPQIpkhtiEEI21BqZevcuWgiY/TDt2P+Y5ECIuyuessayUbtvSRLbP
	J/xDwm1ur2P102pa+V6YRmYa94ZZAAl8nCaj7JHZoSfzwvNLLMCjunOFXExtSikT5ed4P5J2ZJm
	NzUUTeIvp9msm68RAi1dPnq1edK6gDBivyBwNG7HK96HR7PnLTbb239+vRzVsF14bQhlolLXEpH
	EMNloHMjSkOMZMzwkPqHjuQvs5M3IXzlbla5uUUpMT6PxCnRLemBayqvapKn1WZK/5REhXIrtHi
	hhrwuVIEJqpOSZXAVtil6+50sdsrn91kgoo1L94WeLFSCcjbVhSzfEL1q7rx0JPo75CeUPT7/t8
	2sFwSOKFEO3QanKN0=
X-Received: by 2002:a05:6402:1cc3:b0:6b7:8b02:726e with SMTP id
 4fb4d7f45d1cf-6cdb7fbbdaemr2050655a12.18.1797724579372; Sat, 19 Dec 2026
 15:56:19 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io> <20261211-b4-ovl-containerized-sync-v8-7-38df60ef4bec@bacik.io>
In-Reply-To: <20261211-b4-ovl-containerized-sync-v8-7-38df60ef4bec@bacik.io>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 20 Dec 2026 00:56:08 +0100
X-Gm-Features: Aa3M54puw5qMdaNmCz-4NWudtE2akD6cwNJoePzcoMzQM2ztgT0lYkI_Nirbi7g
Message-ID: <CAOQ4uxjFWZCebGE=RajDQpFviTzVbd3TbBXuibo6uhq_ofxUYg@mail.gmail.com>
Subject: Re: [PATCH v8 7/9] ovl: track an inode when it is modified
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
> A sync that writes only the tracked inodes misses any modification that
> leaves its inode off the list.
>
> Track the inode in ovl_copyattr(), where most modifications end.  Also
> track it in ovl_drop_write() and ovl_rename_end(), which cover a new inod=
e
> or link and an operation that fails halfway.  These need their own call:
>
>  - copy up, for the inode and for its parent
>  - atime updates
>  - shared writable mappings
>  - the xattrs that mount sets on the root
>  - the "origin" xattr that lookup sets on a merge directory
>  - a parent that is modified by an operation that then fails
>  - a truncate, before it dirties a page whose writeback may fail
>

I would like to have different annotations for tracking data vs.
metadata updates.

These calls site could be funneled through ovl_file_modified():
ovl_write_iter(), ovl_splice_write(), ovl_fallocate(), ovl_copyfile()

and then ovl_track_inode_data() in:
ovl_file_modified(), ovl_mmap(), truncate and in ovl_get_inode():
   if (ovl_upper_dirty_data(inode))
       ovl_track_inode_data(inode);

The rest of the ovl_track_inode() can either stay and be noop
for SB_I_SYNCFS_METADATA, or much better, they can all go away.

Thanks,
Amir.

> Untrack an inode when its upper inode loses the last link, because the
> reference would keep its disk space allocated.  An O_TMPFILE stays tracke=
d
> while it can still get a name.
>
> syncfs() does not look at the list yet.
>
> Based on work by Chengguang Xu.
>
> Link: https://lore.kernel.org/r/20211122030038.1938875-1-cgxu519@mykernel=
.net
> Suggested-by: Amir Goldstein <amir73il@gmail.com>
> Suggested-by: Miklos Szeredi <miklos@szeredi.hu>
> Signed-off-by: Josef Bacik <josef@bacik.io>
> ---
>  fs/overlayfs/copy_up.c   |  9 +++++++++
>  fs/overlayfs/dir.c       |  9 +++++++++
>  fs/overlayfs/file.c      |  7 ++++++-
>  fs/overlayfs/inode.c     | 17 ++++++++++++++---
>  fs/overlayfs/namei.c     |  9 +++++++--
>  fs/overlayfs/overlayfs.h |  1 +
>  fs/overlayfs/super.c     | 15 +++++++++++++++
>  fs/overlayfs/util.c      | 24 ++++++++++++++++++++++--
>  8 files changed, 83 insertions(+), 8 deletions(-)
>
> diff --git a/fs/overlayfs/copy_up.c b/fs/overlayfs/copy_up.c
> index c147ad155b79e..f5c89af79e15a 100644
> --- a/fs/overlayfs/copy_up.c
> +++ b/fs/overlayfs/copy_up.c
> @@ -1223,6 +1223,15 @@ static int ovl_copy_up_one(struct dentry *parent, =
struct dentry *dentry,
>                         err =3D ovl_link_up(&ctx);
>                 if (!err && ovl_dentry_needs_data_copy_up_locked(dentry, =
flags))
>                         err =3D ovl_copy_up_meta_inode_data(&ctx);
> +               /*
> +                * All three write to the upper inode, and there may be n=
o later
> +                * write that would track the overlay inode.  The first t=
wo
> +                * also add an entry to the upper inode of the parent, se=
t its
> +                * "impure" xattr and restore its timestamps.
> +                */
> +               ovl_track_inode(d_inode(dentry));
> +               if (parent)
> +                       ovl_track_inode(d_inode(parent));
>                 ovl_copy_up_end(dentry);
>         }
>         do_delayed_call(&done);
> diff --git a/fs/overlayfs/dir.c b/fs/overlayfs/dir.c
> index f1c23dda2f06d..9bb62c95d926b 100644
> --- a/fs/overlayfs/dir.c
> +++ b/fs/overlayfs/dir.c
> @@ -401,6 +401,7 @@ static int ovl_create_upper(struct dentry *dentry, st=
ruct inode *inode,
>
>  out_cleanup:
>         ovl_cleanup(ofs, upperdir, newdentry);
> +       ovl_track_inode(d_inode(dentry->d_parent));
>         dput(newdentry);
>         return err;
>  }
> @@ -461,6 +462,8 @@ static struct dentry *ovl_clear_empty(struct dentry *=
dentry,
>
>         err =3D ovl_do_rename_rd(&rd);
>         end_renaming(&rd);
> +       /* The caller tracks the parent, unless it fails after this */
> +       ovl_track_inode(d_inode(dentry->d_parent));
>         if (err)
>                 goto out_cleanup_unlocked;
>
> @@ -586,6 +589,7 @@ static int ovl_create_over_whiteout(struct dentry *de=
ntry, struct inode *inode,
>         err =3D ovl_instantiate(dentry, inode, newdentry, hardlink, NULL)=
;
>         if (err) {
>                 ovl_cleanup(ofs, upperdir, newdentry);
> +               ovl_track_inode(d_inode(dentry->d_parent));
>                 dput(newdentry);
>         }
>  out_dput:
> @@ -1367,6 +1371,11 @@ static int ovl_rename_upper(struct ovl_renamedata =
*ovlrd, struct list_head *list
>
>  static void ovl_rename_end(struct ovl_renamedata *ovlrd)
>  {
> +       /* Both may have got xattrs, and ovl_drop_write() tracks only one=
 */
> +       ovl_track_inode(d_inode(ovlrd->old_dentry));
> +       if (d_inode(ovlrd->new_dentry))
> +               ovl_track_inode(d_inode(ovlrd->new_dentry));
> +
>         if (ovlrd->update_nlink)
>                 ovl_nlink_end(ovlrd->new_dentry);
>         else
> diff --git a/fs/overlayfs/file.c b/fs/overlayfs/file.c
> index 41a3daf3e0663..2681df7f31cdc 100644
> --- a/fs/overlayfs/file.c
> +++ b/fs/overlayfs/file.c
> @@ -488,8 +488,13 @@ static int ovl_mmap(struct file *file, struct vm_are=
a_struct *vma)
>                 .cred =3D ovl_creds(file_inode(file)->i_sb),
>                 .accessed =3D ovl_file_accessed,
>         };
> +       int err;
>
> -       return backing_file_mmap(of->realfile, vma, &ctx);
> +       err =3D backing_file_mmap(of->realfile, vma, &ctx);
> +       /* Stores through the mapping go straight to the upper inode */
> +       if (!err && vma_is_shared_maywrite(vma))
> +               ovl_track_inode(file_inode(file));
> +       return err;
>  }
>
>  static long ovl_fallocate(struct file *file, int mode, loff_t offset, lo=
ff_t len)
> diff --git a/fs/overlayfs/inode.c b/fs/overlayfs/inode.c
> index f1c6df39d0ae4..6d4ca6f3dd2a2 100644
> --- a/fs/overlayfs/inode.c
> +++ b/fs/overlayfs/inode.c
> @@ -84,6 +84,10 @@ int ovl_setattr(const struct mnt_idmap *idmap, struct =
dentry *dentry,
>                 if (err)
>                         goto out_put_write;
>
> +               /* Sample wb_err before a truncate dirties a page */
> +               if (winode)
> +                       ovl_track_inode(dentry->d_inode);
> +
>                 inode_lock(upperdentry->d_inode);
>                 with_ovl_creds(dentry->d_sb)
>                         err =3D ovl_do_notify_change(ofs, upperdentry, at=
tr);
> @@ -582,11 +586,17 @@ int ovl_update_time(struct inode *inode, enum fs_up=
date_time type,
>                 };
>
>                 if (upperpath.dentry) {
> +                       struct inode *upper =3D d_inode(upperpath.dentry)=
;
> +                       struct timespec64 old =3D inode_get_atime(upper),=
 new;
> +
>                         if (flags & IOCB_NOWAIT)
>                                 return -EAGAIN;
>                         touch_atime(&upperpath);
> -                       inode_set_atime_to_ts(inode,
> -                                             inode_get_atime(d_inode(upp=
erpath.dentry)));
> +                       new =3D inode_get_atime(upper);
> +                       inode_set_atime_to_ts(inode, new);
> +                       /* touch_atime() may have had nothing to do */
> +                       if (!timespec64_equal(&old, &new))
> +                               ovl_track_inode(inode);
>                 }
>         }
>         return 0;
> @@ -906,7 +916,8 @@ void ovl_inode_init(struct inode *inode, struct ovl_i=
node_params *oip,
>         oi->lowerdata_redirect =3D oip->lowerdata_redirect;
>
>         realinode =3D ovl_inode_real(inode);
> -       ovl_copyattr(inode);
> +       /* Nothing was changed, the inode is only being looked up */
> +       __ovl_copyattr(inode);
>         ovl_copyflags(realinode, inode);
>         ovl_map_ino(inode, ino, fsid);
>  }
> diff --git a/fs/overlayfs/namei.c b/fs/overlayfs/namei.c
> index ddf60254888a0..95f403a5d91cb 100644
> --- a/fs/overlayfs/namei.c
> +++ b/fs/overlayfs/namei.c
> @@ -958,7 +958,8 @@ static int ovl_fix_origin(struct ovl_fs *ofs, struct =
dentry *dentry,
>         ovl_drop_write(dentry);
>  out:
>         kfree(fh);
> -       return err;
> +       /* Return 1 so that the caller tracks the inode once it exists */
> +       return err ? err : 1;
>  }
>
>  static int ovl_maybe_validate_verity(struct dentry *dentry)
> @@ -1131,6 +1132,7 @@ static int ovl_lookup_layers(struct ovl_lookup_ctx =
*ctx, struct ovl_lookup_data
>         struct dentry *origin =3D NULL;
>         bool upperopaque =3D false;
>         bool uppermetacopy =3D false;
> +       bool origin_fixed =3D false;
>         int metacopy_size =3D 0;
>         unsigned int i;
>         int err;
> @@ -1210,10 +1212,11 @@ static int ovl_lookup_layers(struct ovl_lookup_ct=
x *ctx, struct ovl_lookup_data
>                  */
>                 if (ctx->upperdentry && !ctx->ctr && !ofs->noxattr && d->=
is_dir) {
>                         err =3D ovl_fix_origin(ofs, dentry, this, ctx->up=
perdentry);
> -                       if (err) {
> +                       if (err < 0) {
>                                 dput(this);
>                                 return err;
>                         }
> +                       origin_fixed =3D err;
>                 }
>
>                 /*
> @@ -1405,6 +1408,8 @@ static int ovl_lookup_layers(struct ovl_lookup_ctx =
*ctx, struct ovl_lookup_data
>                 d->lowerdata_redirect =3D NULL;
>
>                 ctx->inode =3D inode;
> +               if (origin_fixed)
> +                       ovl_track_inode(inode);
>                 if (ctx->upperdentry && !uppermetacopy)
>                         ovl_set_flag(OVL_UPPERDATA, ctx->inode);
>
> diff --git a/fs/overlayfs/overlayfs.h b/fs/overlayfs/overlayfs.h
> index 74e5ed1fe477b..818d085f35a25 100644
> --- a/fs/overlayfs/overlayfs.h
> +++ b/fs/overlayfs/overlayfs.h
> @@ -903,6 +903,7 @@ bool ovl_lookup_trap_inode(struct super_block *sb, st=
ruct dentry *dir);
>  struct inode *ovl_get_trap_inode(struct super_block *sb, struct dentry *=
dir);
>  struct inode *ovl_get_inode(struct super_block *sb,
>                             struct ovl_inode_params *oip);
> +void __ovl_copyattr(struct inode *to);
>  void ovl_copyattr(struct inode *to);
>
>  /* sync.c */
> diff --git a/fs/overlayfs/super.c b/fs/overlayfs/super.c
> index 2371a4d529d58..7921c2510bc28 100644
> --- a/fs/overlayfs/super.c
> +++ b/fs/overlayfs/super.c
> @@ -186,8 +186,16 @@ static int ovl_dentry_init(struct dentry *dentry)
>  #define ovl_dentry_init NULL
>  #endif
>
> +/* An O_TMPFILE that has not got a name cannot get one without a dentry =
*/
> +static void ovl_d_iput(struct dentry *dentry, struct inode *inode)
> +{
> +       ovl_untrack_unlinked(inode);
> +       iput(inode);
> +}
> +
>  static const struct dentry_operations ovl_dentry_operations =3D {
>         .d_real =3D ovl_d_real,
> +       .d_iput =3D ovl_d_iput,
>         .d_revalidate =3D ovl_dentry_revalidate,
>         .d_weak_revalidate =3D ovl_dentry_weak_revalidate,
>         .d_init =3D ovl_dentry_init,
> @@ -196,6 +204,7 @@ static const struct dentry_operations ovl_dentry_oper=
ations =3D {
>  #if IS_ENABLED(CONFIG_UNICODE)
>  static const struct dentry_operations ovl_dentry_ci_operations =3D {
>         .d_real =3D ovl_d_real,
> +       .d_iput =3D ovl_d_iput,
>         .d_revalidate =3D ovl_dentry_revalidate,
>         .d_weak_revalidate =3D ovl_dentry_weak_revalidate,
>         .d_hash =3D generic_ci_d_hash,
> @@ -1657,6 +1666,12 @@ static int ovl_fill_super_creds(struct fs_context =
*fc, struct super_block *sb)
>                 return -EINVAL;
>         }
>
> +       /*
> +        * The mount may have set xattrs on the upper root.  This comes l=
ast,
> +        * because a failure above does not get to ovl_drop_tracked().
> +        */
> +       ovl_track_inode(d_inode(sb->s_root));
> +
>         return 0;
>
>  out_free_oe:
> diff --git a/fs/overlayfs/util.c b/fs/overlayfs/util.c
> index 735707768a65a..b191645434928 100644
> --- a/fs/overlayfs/util.c
> +++ b/fs/overlayfs/util.c
> @@ -50,9 +50,16 @@ void ovl_end_write(struct dentry *dentry)
>         sb_end_write(ovl_upper_mnt(ofs)->mnt_sb);
>  }
>
> +/*
> + * Whoever wanted to write may have modified the upper inode of @dentry,=
 also if
> + * the operation has failed in the end.  So track the overlay inode for =
a sync.
> + */
>  void ovl_drop_write(struct dentry *dentry)
>  {
>         struct ovl_fs *ofs =3D OVL_FS(dentry->d_sb);
> +
> +       if (d_inode(dentry))
> +               ovl_track_inode(d_inode(dentry));
>         mnt_drop_write(ovl_upper_mnt(ofs));
>  }
>
> @@ -938,6 +945,8 @@ int ovl_set_impure(struct dentry *dentry, struct dent=
ry *upperdentry)
>         err =3D ovl_check_setxattr(ofs, upperdentry, OVL_XATTR_IMPURE, "y=
", 1, 0);
>         if (!err)
>                 ovl_set_flag(OVL_IMPURE, d_inode(dentry));
> +       /* Here, because the operation that needs this may still fail */
> +       ovl_track_inode(d_inode(dentry));
>
>         return err;
>  }
> @@ -1242,6 +1251,7 @@ void ovl_nlink_end(struct dentry *dentry)
>                         ovl_cleanup_index(dentry);
>         }
>
> +       ovl_untrack_unlinked(inode);
>         ovl_inode_unlock(inode);
>  }
>
> @@ -1511,7 +1521,7 @@ int ovl_sync_status(struct ovl_fs *ofs)
>  }
>
>  /*
> - * ovl_copyattr() - copy inode attributes from layer to ovl inode
> + * __ovl_copyattr() - copy inode attributes from layer to ovl inode
>   *
>   * When overlay copies inode information from an upper or lower layer to=
 the
>   * relevant overlay inode it will apply the idmapping of the upper or lo=
wer
> @@ -1521,7 +1531,7 @@ int ovl_sync_status(struct ovl_fs *ofs)
>   * map any lower or upper inode owned by id 1001 to id 1000. These mappi=
ng
>   * helpers are nops when the relevant layer isn't idmapped.
>   */
> -void ovl_copyattr(struct inode *inode)
> +void __ovl_copyattr(struct inode *inode)
>  {
>         struct path realpath;
>         struct inode *realinode;
> @@ -1545,3 +1555,13 @@ void ovl_copyattr(struct inode *inode)
>         i_size_write(inode, i_size_read(realinode));
>         spin_unlock(&inode->i_lock);
>  }
> +
> +/*
> + * The attributes are copied because the real inode was modified through=
 the
> + * overlay, so this is also where the overlay inode is tracked for a syn=
c.
> + */
> +void ovl_copyattr(struct inode *inode)
> +{
> +       __ovl_copyattr(inode);
> +       ovl_track_inode(inode);
> +}
>
