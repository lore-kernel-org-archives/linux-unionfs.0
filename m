Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797725177;
	b=g/y8djJ0QxcrXnPBZe2obsoH/1eTHjlq1iB9lwPZUnH1CmCskQkb9WX68TC7PwXDptVk
	 /dfHw8spPtq6pakHzyIdvUUMxDT2ZQcg5ygKT4jU3z+vb3vlLHD1AckeExlhFyzKliIcI
	 vYRwFmGXJtaEvaYVksiw0rnvQcDEzJfHue0vt3bg421LA6fXWvFjlDlfuIxj2OuMBeNpK
	 X0scbMUERgeAUvlTHZ8j5wS+tDnOEs7SX9qy2CTktVdkg3NqQJEnsDnd94qciMnOrY/t2
	 OzAqKLQiAYAraMRvjhK32NNMwaYm/4SFWwD2Etvv+14skJ28A8Abvda9UiRvV3vy6hw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797725177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8NNMarfatt1mRPTblEKvI8LIgnlVlDsscRS4yRu4z20=;
	b=LvRXLm3xgN2HwMbFfyFu4ypMpXIiJg51/1Pb75rQaf45lXm6r0IHxGbkndWhNfSDJj5P
	 mvlP73Zdt/LrT28TRa43hX4PuYCy9U7rwOEPyY9hkMY1RiIqU8JohyskyyDRWjeuyM25Y
	 cx7u9+oeIL+yejhI1iMzpMtymoza5SXkPD6MpRGFA79iMQA5evd0a3f+Et3oGSBnGUYXR
	 R+g7KhFMdToHKx+d2VWTU+jp96mjDfQDkAAuI54v8aK+qbi/vvahtYdQFNCH5ho4UvuUA
	 2pePH/Zh0Zdp55ILADEiF03ntImnF+dEbZAbOFI1lKmVyX7d2mjzsmjBxJQgnwr5h+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="T9FP/QiJ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD7AB606A333
	for <linux-unionfs@vger.kernel.org>; Sun, 20 Dec 2026 00:06:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD7AB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T9FP/QiJ
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso3980698a12.1
        for <linux-unionfs@vger.kernel.org>; Sat, 19 Dec 2026 16:06:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797725175; cv=none;
        d=google.com; s=arc-20260327;
        b=hCc0eLIPwQUOWRbyFLWmuj0qEpKc1rOIrfbJofqnWbImOruwGuOsFj9Azqz4+UI5X9
         AcDutYNM7Sy2775sr9v8NEaEovJn8SCY8yV435tIuh3LnTnflqHz6rVdtu6TkZl8+mwr
         XTUm8CispH4iarD/yHu8JgPCzk1jIicWk/vV2Bs/HhOtdldjV5TCMD02hFm4Cxc24bEl
         xPftRetC/0S+gzgBp/sxVxSLKJ/vehkDFKyEcKuZC2IV7eR1Y7YQiHDSRE5+erA8Fa78
         zUuS7pFZEXCwdm0WIO3w83VGd587IkvUpwUNoYYn8shnTY/XeLc1lsmFmlaa5+N1SUui
         UyzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8NNMarfatt1mRPTblEKvI8LIgnlVlDsscRS4yRu4z20=;
        fh=k05182PpdMtwumldkhWB/JxDg+0COUj28cs/ArAMd8w=;
        b=evLX7lnpE0iQebJcGldXHnMeiNmMl6H8vjxtgqNqT0VWPmIgCEXnMUBlna0I0bVHc6
         Sh9YAudi65pQxnb0W+0H2uoJHWjUi4y3r7qSS867JFG7Ylb6nfdBv44K5/df+i5GhAZL
         +CsgMEpJMQQzpwD7YfnGvcI4pzIectT9opMOXvaNdTC24WDikcq1YTL9LIB2RsY0WL4p
         cdeYSajxEL69cya4BsqLm9AokRENXINm9uECbhcWpOK6nu5JJIPs0mINmcPsnfIhLb/g
         oJT+sQpFYDoX8qEpq9hLgrIC1LgKiuMzQ/VxmX3OBX00W3xuBejt613A+8ack2LDTJNM
         ZSvA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797725175; x=1798329975; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8NNMarfatt1mRPTblEKvI8LIgnlVlDsscRS4yRu4z20=;
        b=T9FP/QiJFvtetnRkxUSB4DkDiD+AsBVTECFoK+scAymLSVxoPPMDm5oQXY2M2GKdmp
         CEYYuBaKAFHlQAERT4oApYGR+fP6If2nvyaAUBTLEorjiHmC3zm3MBHnL0XxaXaeQArW
         D7n259E22YSM3mlDNhP7lsdlo1cTVs6MfhDL5r2lTCSOR0pjN7ebfMT3EZA8V1FTAEIT
         5dcI0R2W6iYUzIqZ3Bx5CBx9S/T9viAlTt7krgG7p8mCfVisyZ87FFuilasDxD/HzcpG
         azM/+R2ucAiujFeH14+tsAP9fSMbQvdt8RQcWxbJS3W9E9tc8XHx9DxE8DzcnZsrDtE2
         rFRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797725175; x=1798329975;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8NNMarfatt1mRPTblEKvI8LIgnlVlDsscRS4yRu4z20=;
        b=fH/jTjHQESk5fcUW54NZClkRMC6zxiedB3L42cSVE+ua+mRruixC8ICQQyQmoMisL4
         4y+PRKomqjMPVnZGzMVmNzdUD4RqfYSOMLbgSHhZXnl/Hm6v2JFXI/xdLxlvq2upl4Jd
         /+hNPzH5XiQVi4Awo1IyKDToyF5CcEX8KPZeDL3uf7sOkCXkOCFBhR/cyo0qFHRlXb5M
         os5Nl8hv3cWM7OLBhPMC1wAnwsZc3V3DtxtTXP9gwatSF63oi8T4gRm07cf5mheEbeRI
         iM090T8LvEV/ZaXZLifzSTCQv3GbMLWQmChZe2I9PKPO8lOj3LWXm7geTS2GCHL/pjed
         HSIA==
X-Forwarded-Encrypted: i=1; AL+hErG2lXOUwvcj1QREEBjbrfH0PI1JVV4b8kiHZWeQfa5g+JmMu7ZXtgIesfKjLQq7mYtUgS7Uu3O1ROxPUOUd@vger.kernel.org
X-Gm-Message-State: AB4q+uFNgtv1o0SunTsCH70djgtse2AA/fcL4c8IPHDzcWRk5Ubyo2dO
	+3XljFJAjxHYIy16m2XAwQFugKglFl0A5KteAilBWhtD/AS+9YOl/mMiy3L5u77fCxhZx7D7MdQ
	dAf49guhMQG1FsR93dDLs6t5Q7fM/rb6bbGk0IllsUQ==
X-Gm-Gg: AZFdTZfAX+3FUPibQqIR69V4CG05RoL3OIC6Zm5dFE3nToqaHWEHn1Pdr5NllJxrAj6
	ZcXBVGUKGRiI1wJej97A9yoDFHIonEo9wG82vytmcxvdpx7s7VBuTI9SvzXoRwAVfJlUvGqhVjH
	HDQugBI9ecjEjKTxNsjpkIajiYdJ4dLFPubFAp733IQvGV6QNhHxt5an7iFtb3BXsGkVU6jhOB7
	HKx1R+Ny3+7LqFY229CvmW5q2lKRCCurxAtaP2qfAtLk5AP32uQpTZ+wOdU5z0FvavwWyxkNS6K
	XLYc42jDutLdu5JlYx+3acq+20v0QzbigsxQuhrW4xu0O5pTLmmAFgOIkyWkH8gRYV4SVmXHj+H
	+LRLFuk3c6SQIGaDryAPR95K0SXQi0X0VAY9rs+SZnk6sXc7gpKOdI5FMmTVWlhtIIf5nMs4Fq4
	5uhd0HvQ7vtt1vJcY=
X-Received: by 2002:a05:6402:1d48:b0:6c8:726:c3bb with SMTP id
 4fb4d7f45d1cf-6ce6504cf61mr1296981a12.27.1797725175041; Sat, 19 Dec 2026
 16:06:15 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io> <20261211-b4-ovl-containerized-sync-v8-8-38df60ef4bec@bacik.io>
In-Reply-To: <20261211-b4-ovl-containerized-sync-v8-8-38df60ef4bec@bacik.io>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 20 Dec 2026 01:06:03 +0100
X-Gm-Features: Aa3M54p9cplfmtEvJ2yf8pUa4fO_CgxaICos1hAtC1lBojmjF5-kxtl5lNQnKRs
Message-ID: <CAOQ4uxgyOk6ZR+nn-4rByWCwhed-R22r7nFBERJRfzjBS0v8uA@mail.gmail.com>
Subject: Re: [PATCH v8 8/9] ovl: implement containerized syncfs for overlayfs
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
> From: Chengguang Xu <charliecgxu@tencent.com>
>
> Now overlayfs can only sync own dirty inodes during syncfs,
> so remove unnecessary sync_filesystem() on upper file system.
>
> With many containers on one upper filesystem, stopping one of them stalls
> until the dirty data of all the others is written.
>
> With fsync=3Drelaxed, which the default selects on most filesystems, take=
 the
> steps of sync_filesystem() for the tracked inodes only.  Do that for
> syncfs(), unmount and a read-only remount, and move the code to sync.c.
>
> In an emulated guest whose disk is throttled to 100 MB/s after a short
> burst, unmounting an overlay with 4 MB of dirty data next to 192 MB of
> other dirty data takes:
>
>               before     after
>     ext4     1896 ms     28 ms
>     xfs      1881 ms     28 ms
>     btrfs    2957 ms     99 ms
>
> The writes of the overlay still queue behind I/O that is already submitte=
d,
> and a sync spends 31 to 55 ms on 10000 tracked inodes that are clean.
>
> A sync now also returns the error of earlier writeback of a tracked inode=
,
> unless the upper filesystem is frozen or read-only.  A read-only remount
> fails if it is the first sync to see such an error.
>
> Upper inodes that have no overlay inode, like whiteouts, are not tracked.
> They rely on sync_fs_and_bdev(), which covers them on ext4, xfs and btrfs=
.
> A sync can also miss pages that a direct read into a shared mapping dirti=
es
> after the last munmap() and close().
>
> Signed-off-by: Chengguang Xu <charliecgxu@tencent.com>
> [josef: everything after the first paragraph]
> Signed-off-by: Josef Bacik <josef@bacik.io>

I am going to need Jan or someone with more writeback background
to review this one.

I can offer one nit below.

> ---
>  Documentation/filesystems/overlayfs.rst |  10 +-
>  fs/overlayfs/overlayfs.h                |   2 +
>  fs/overlayfs/ovl_entry.h                |   3 +
>  fs/overlayfs/params.c                   |  14 +-
>  fs/overlayfs/super.c                    |  39 -----
>  fs/overlayfs/sync.c                     | 216 ++++++++++++++++++++++++
>  6 files changed, 233 insertions(+), 51 deletions(-)
>
> diff --git a/Documentation/filesystems/overlayfs.rst b/Documentation/file=
systems/overlayfs.rst
> index 61d6180c9e3d2..1917d47b1c4f1 100644
> --- a/Documentation/filesystems/overlayfs.rst
> +++ b/Documentation/filesystems/overlayfs.rst
> @@ -840,7 +840,15 @@ Traditionally, syncfs(2) and unmount of an overlay s=
ync the entire upper
>  filesystem, including the dirty data of other overlays that share it.
>  Overlayfs can be told to only write back the files that were modified
>  through the overlay, and then ask the upper filesystem to commit its
> -metadata.
> +metadata and write its block device.
> +
> +In that mode syncfs(2) also returns the error of writeback of such a fil=
e
> +that has failed earlier, like fsync(2) on the file does.  As after fsync=
(2),
> +a file that is opened on the upper filesystem later does not get that er=
ror
> +any more.  A read-only remount of the overlay fails with such an error o=
nce.
> +While the upper filesystem is frozen or read-only, a sync of the overlay=
 does
> +nothing, so the error is only returned once that filesystem is writable =
again.
> +If an error has made it read-only, syncfs(2) fails with EROFS.
>
>  On traditional local filesystems with a single journal (e.g. ext4, xfs),
>  fsync on a file also persists the parent directory changes, because they
> diff --git a/fs/overlayfs/overlayfs.h b/fs/overlayfs/overlayfs.h
> index 818d085f35a25..37a810478327b 100644
> --- a/fs/overlayfs/overlayfs.h
> +++ b/fs/overlayfs/overlayfs.h
> @@ -914,6 +914,8 @@ void ovl_untrack_unlinked(struct inode *inode);
>  void ovl_drop_tracked(struct ovl_fs *ofs);
>  long ovl_nr_cached_objects(struct super_block *sb, struct shrink_control=
 *sc);
>  long ovl_free_cached_objects(struct super_block *sb, struct shrink_contr=
ol *sc);
> +int ovl_sync_upper(struct super_block *sb);
> +int ovl_sync_fs(struct super_block *sb, int wait);
>
>  /* vfs fileattr flags read from overlay.protattr xattr to ovl inode */
>  #define OVL_PROT_I_FLAGS_MASK  (S_APPEND | S_IMMUTABLE)
> diff --git a/fs/overlayfs/ovl_entry.h b/fs/overlayfs/ovl_entry.h
> index 0446c1afc4410..3d150c846aff3 100644
> --- a/fs/overlayfs/ovl_entry.h
> +++ b/fs/overlayfs/ovl_entry.h
> @@ -97,6 +97,9 @@ struct ovl_fs {
>         /* The inodes that syncfs() and unmount have to write, see sync.c=
 */
>         spinlock_t track_lock;
>         struct list_head tracked;
> +       /* The part of that list that the running sync has taken */
> +       struct list_head sync_todo;
> +       struct list_head sync_done;
>         atomic_long_t nr_tracked;
>         /* Drops clean inodes from the list when memory is needed */
>         struct work_struct release_work;
> diff --git a/fs/overlayfs/params.c b/fs/overlayfs/params.c
> index 9133a2ea1c53c..724a25bfe9789 100644
> --- a/fs/overlayfs/params.c
> +++ b/fs/overlayfs/params.c
> @@ -789,22 +789,14 @@ static int ovl_reconfigure(struct fs_context *fc)
>  {
>         struct super_block *sb =3D fc->root->d_sb;
>         struct ovl_fs *ofs =3D OVL_FS(sb);
> -       struct super_block *upper_sb;
> -       int ret =3D 0;
>
>         if (!(fc->sb_flags & SB_RDONLY) && ovl_force_readonly(ofs))
>                 return -EROFS;
>
> -       if (fc->sb_flags & SB_RDONLY && !sb_rdonly(sb)) {
> -               upper_sb =3D ovl_upper_mnt(ofs)->mnt_sb;
> -               if (ovl_should_sync(ofs)) {
> -                       down_read(&upper_sb->s_umount);
> -                       ret =3D sync_filesystem(upper_sb);
> -                       up_read(&upper_sb->s_umount);
> -               }
> -       }
> +       if (fc->sb_flags & SB_RDONLY && !sb_rdonly(sb) && ovl_should_sync=
(ofs))
> +               return ovl_sync_upper(sb);
>
> -       return ret;
> +       return 0;
>  }
>
>  static const struct fs_context_operations ovl_context_ops =3D {
> diff --git a/fs/overlayfs/super.c b/fs/overlayfs/super.c
> index 7921c2510bc28..b0a508d812b56 100644
> --- a/fs/overlayfs/super.c
> +++ b/fs/overlayfs/super.c
> @@ -267,45 +267,6 @@ static void ovl_put_super(struct super_block *sb)
>         }
>  }
>
> -/* Sync real dirty inodes in upper filesystem (if it exists) */
> -static int ovl_sync_fs(struct super_block *sb, int wait)
> -{
> -       struct ovl_fs *ofs =3D OVL_FS(sb);
> -       struct super_block *upper_sb;
> -       int ret;
> -
> -       ret =3D ovl_sync_status(ofs);
> -
> -       if (ret < 0)
> -               return -EIO;
> -
> -       if (!ret)
> -               return ret;
> -
> -       /*
> -        * Not called for sync(2) call or an emergency sync (SB_I_SKIP_SY=
NC).
> -        * All the super blocks will be iterated, including upper_sb.
> -        *
> -        * If this is a syncfs(2) call, then we do need to call
> -        * sync_filesystem() on upper_sb, but enough if we do it when bei=
ng
> -        * called with wait =3D=3D 1.
> -        */
> -       if (!wait)
> -               return 0;
> -
> -       upper_sb =3D ovl_upper_mnt(ofs)->mnt_sb;
> -
> -       down_read(&upper_sb->s_umount);
> -       ret =3D sync_filesystem(upper_sb);
> -       up_read(&upper_sb->s_umount);
> -
> -       /* syncfs(2) only checks the superblock of the overlay for this *=
/
> -       if (!ret && sb_emergency_ro(upper_sb))
> -               ret =3D -EROFS;
> -
> -       return ret;
> -}
> -
>  /**
>   * ovl_statfs
>   * @dentry: The dentry to query
> diff --git a/fs/overlayfs/sync.c b/fs/overlayfs/sync.c
> index 8d5c25e4c754f..d204daabc1c72 100644
> --- a/fs/overlayfs/sync.c
> +++ b/fs/overlayfs/sync.c
> @@ -14,8 +14,12 @@
>   *
>   * OVL_TRACKED says that an inode is on the list.  It changes under i_lo=
ck.
>   * ofs->track_lock protects the list and nests inside i_lock.
> + *
> + * A sync walks the inodes by moving them from ofs->sync_todo to ofs->sy=
nc_done.
> + * Those count as part of the list, and are empty when no sync is runnin=
g.
>   */
>
> +#include <linux/blkdev.h>
>  #include <linux/fs.h>
>  #include <linux/list.h>
>  #include <linux/mount.h>
> @@ -247,6 +251,9 @@ static void ovl_release_work(struct work_struct *work=
)
>
>         nr =3D min(nr, atomic_long_read(&ofs->nr_tracked));
>         ovl_release_list(ofs, &ofs->tracked, nr);
> +       /* Reclaim cannot wait until a slow sync gets to the clean inodes=
 */
> +       ovl_release_list(ofs, &ofs->sync_todo, nr);
> +       ovl_release_list(ofs, &ofs->sync_done, nr);
>  }
>
>  long ovl_nr_cached_objects(struct super_block *sb, struct shrink_control=
 *sc)
> @@ -278,6 +285,8 @@ void ovl_track_init(struct ovl_fs *ofs)
>  {
>         spin_lock_init(&ofs->track_lock);
>         INIT_LIST_HEAD(&ofs->tracked);
> +       INIT_LIST_HEAD(&ofs->sync_todo);
> +       INIT_LIST_HEAD(&ofs->sync_done);
>         INIT_WORK(&ofs->release_work, ovl_release_work);
>  }
>
> @@ -303,3 +312,210 @@ void ovl_drop_tracked(struct ovl_fs *ofs)
>                 cond_resched();
>         }
>  }
> +
> +/* Start to write the data of the upper inode */
> +static int ovl_start_inode(struct inode *inode)
> +{
> +       return filemap_fdatawrite(ovl_inode_upper(inode)->i_mapping);
> +}
> +
> +/* Write the upper inode and the data that is dirty by now, without wait=
ing */
> +static int ovl_write_inode(struct inode *inode)
> +{
> +       return writeback_inode(ovl_inode_upper(inode));
> +}
> +
> +/*
> + * Wait for the data of the upper inode, whoever has started to write it=
.
> + * @inode comes off the list first, so a later modification tracks it ag=
ain.
> + * The caller holds its own reference to @inode.
> + *
> + * Writeback of the upper inode that has failed since @inode was tracked=
,
> + * whoever has done it, shows in the wb_err of the mapping.  Unlike AS_E=
IO, that
> + * is not cleared when somebody else checks it.
> + *
> + * btrfs records an error after it has ended writeback.  If that is too =
late for
> + * the look here, the error is reported once the inode is modified again=
.
> + */
> +static int ovl_wait_inode(struct inode *inode)
> +{
> +       struct inode *upper =3D ovl_inode_upper(inode);
> +       struct ovl_inode *oi =3D OVL_I(inode);
> +       errseq_t since;
> +       bool tracked;
> +       int err;
> +
> +       spin_lock(&inode->i_lock);
> +       /* A copy, because tracking @inode again takes a new sample */
> +       since =3D oi->wb_err;
> +       tracked =3D ovl_untrack_locked(inode);
> +       spin_unlock(&inode->i_lock);
> +
> +       /* It was just unlinked, or the work item has seen it clean */
> +       if (!tracked)
> +               return 0;
> +
> +       filemap_fdatawait_keep_errors(upper->i_mapping);
> +
> +       spin_lock(&inode->i_lock);
> +       err =3D errseq_check_and_advance(&upper->i_mapping->wb_err, &sinc=
e);
> +       oi->wb_err =3D since;
> +       /*
> +        * An unlink could not untrack @inode while it was off the list, =
so
> +        * this relies on ovl_track_locked() to check the link count agai=
n.
> +        */
> +       if (!ovl_upper_clean(inode))
> +               ovl_track_locked(inode);
> +       spin_unlock(&inode->i_lock);
> +       iput(inode);
> +
> +       return err;
> +}
> +
> +/*
> + * Move each inode that is on @list now to ofs->sync_done, and call @fn =
for it.
> + * An unlink or the work item can untrack an inode at any time.
> + *
> + * An error goes to s_wb_err before the caller drops s_sync_lock, so a s=
yncfs()
> + * that has waited for its turn reports it as well.
> + */
> +static int ovl_walk_tracked(struct super_block *sb, struct list_head *li=
st,
> +                           int (*fn)(struct inode *))
> +{
> +       struct ovl_fs *ofs =3D OVL_FS(sb);
> +       struct list_head *todo =3D &ofs->sync_todo;
> +       struct blk_plug plug;
> +       struct inode *inode;
> +       int err, ret =3D 0;
> +
> +       spin_lock(&ofs->track_lock);
> +       list_splice_init(list, todo);
> +       spin_unlock(&ofs->track_lock);
> +
> +       /* Let the writes of small files merge, like the flusher does */
> +       blk_start_plug(&plug);
> +       while ((inode =3D ovl_next_tracked(ofs, todo, &ofs->sync_done))) =
{
> +               err =3D fn(inode);
> +               if (err)
> +                       errseq_set(&sb->s_wb_err, err);
> +               ret =3D ret ?: err;
> +               iput(inode);
> +               if (need_resched()) {
> +                       /* cond_resched() does not unplug */
> +                       blk_finish_plug(&plug);
> +                       cond_resched();
> +                       blk_start_plug(&plug);
> +               }
> +       }
> +       blk_finish_plug(&plug);
> +
> +       return ret;
> +}
> +
> +/*
> + * syncfs(), unmount and a read-only remount with fsync=3Drelaxed: take =
the steps
> + * of sync_filesystem() on @upper_sb, but only write the tracked inodes.
> + *
> + * The caller holds s_umount of @upper_sb.  That keeps a remount out, an=
d keeps
> + * a freeze from going past SB_FREEZE_WRITE.
> + */
> +static int ovl_sync_tracked(struct super_block *sb,
> +                           struct super_block *upper_sb)
> +{
> +       struct ovl_fs *ofs =3D OVL_FS(sb);
> +       int err, ret;
> +
> +       /*
> +        * SB_FREEZE_WRITE does not count as frozen.  freeze_super() has =
dropped
> +        * s_umount to wait for the writers, and has not written anything=
 yet.
> +        *
> +        * Leave the list as it is.  A freeze succeeds even if writing th=
e data
> +        * of a file fails, and a later sync has to report that.
> +        */
> +       if (sb_rdonly_any(upper_sb) ||
> +           upper_sb->s_writers.frozen =3D=3D SB_FREEZE_COMPLETE)
> +               return 0;
> +
> +       /*
> +        * Syncs take turns, or one would miss the inodes that another ho=
lds.
> +        *
> +        * Only syncfs() can be killed here.  Every sync holds s_umount o=
f the
> +        * overlay, and unmount and remount hold it exclusively.  So they=
 find
> +        * the mutex free, and get it even with a fatal signal pending.
> +        */
> +       ret =3D mutex_lock_killable(&sb->s_sync_lock);
> +       if (ret)
> +               return ret;
> +
> +       /*
> +        * What is tracked after this is left to the next sync.  Only the=
 last
> +        * walk waits, so that the I/O of all inodes overlaps.  It also t=
akes
> +        * every inode off ofs->sync_done.
> +        */
> +       ret =3D ovl_walk_tracked(sb, &ofs->tracked, ovl_start_inode);
> +       err =3D sync_fs_and_bdev(upper_sb, false);
> +       ret =3D ret ?: err;
> +       err =3D ovl_walk_tracked(sb, &ofs->sync_done, ovl_write_inode);
> +       ret =3D ret ?: err;
> +       err =3D ovl_walk_tracked(sb, &ofs->sync_done, ovl_wait_inode);
> +       ret =3D ret ?: err;
> +       mutex_unlock(&sb->s_sync_lock);
> +
> +       /* This also has to cover upper inodes that have no overlay inode=
 */
> +       err =3D sync_fs_and_bdev(upper_sb, true);
> +
> +       return ret ?: err;
> +}
> +
> +/* The caller holds s_umount of the overlay */
> +int ovl_sync_upper(struct super_block *sb)
> +{
> +       struct ovl_fs *ofs =3D OVL_FS(sb);
> +       struct super_block *upper_sb =3D ovl_upper_mnt(ofs)->mnt_sb;
> +       int ret;
> +
> +       down_read(&upper_sb->s_umount);
> +       if (ovl_should_sync_upper_fs(ofs))
> +               ret =3D sync_filesystem(upper_sb);
> +       else
> +               ret =3D ovl_sync_tracked(sb, upper_sb);
> +       up_read(&upper_sb->s_umount);
> +
> +       return ret;
> +}
> +
> +/* Sync real dirty inodes in upper filesystem (if it exists) */
> +int ovl_sync_fs(struct super_block *sb, int wait)
> +{
> +       struct ovl_fs *ofs =3D OVL_FS(sb);
> +       struct super_block *upper_sb;
> +       int ret;
> +
> +       ret =3D ovl_sync_status(ofs);
> +
> +       if (ret < 0)
> +               return -EIO;
> +
> +       if (!ret)
> +               return ret;
> +
> +       /*
> +        * Not called for sync(2) call or an emergency sync (SB_I_SKIP_SY=
NC).
> +        * All the super blocks will be iterated, including upper_sb.
> +        *
> +        * If this is a syncfs(2) call, then we do need to sync upper_sb,=
 but
> +        * enough if we do it when being called with wait =3D=3D 1.
> +        */
> +       if (!wait)
> +               return 0;
> +
> +       upper_sb =3D ovl_upper_mnt(ofs)->mnt_sb;
> +
> +       ret =3D ovl_sync_upper(sb);
> +
> +       /* syncfs(2) only checks the superblock of the overlay for this *=
/
> +       if (!ret && sb_emergency_ro(upper_sb))
> +               ret =3D -EROFS;
> +
> +       return ret;
> +}
>

Would have looked nicer if we moved ovl_sync_fs() to sync.c before
this patch. I wouldn't mind if you do it in the patch that adds sync.c
even though the function is not yet related to the tracking at this point.

Thanks,
Amir.
