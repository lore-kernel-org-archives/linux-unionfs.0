Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797719859;
	b=Pbe5BBz7wMZPzbh2pMrrDz4a9B7tikqcjyH8XRtaqA+xhPx7Yy0q8Zszhq/zF1TYbkCn
	 bHt5J+3T4Puqb1u2orbwTAg529FWq9+erOgMeL6kCgm3INuqztqyMWChgaFV/2xAmstP6
	 S48biCSljEmzmFHC5CetZMle47ic35tQKPC/78zmscYHx5+x+aDDzF7VB6QQv8d8ZpnBJ
	 DV15kPjXj5D2PewwBH7EYtFEIiBXwSKdkHPX5lufdaz9VV2arRSceDHblFeGh1SiUra9X
	 V7ZcK+6zhvQ0DqzOi2lk0nVDw84EDs8NN0pwzDkCbpRBIfWArdssYWIjN/+4w9d6iqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797719859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/Om/07QjeHFU8pg1A+3ErxVo6eJQ6zXRAPgCs821OyQ=;
	b=hXsLFzwzw5ZmBGKzt33PTOpvehEe5X/Q3FMGjgzDf6M7Q6co6lnLU6A5v7h8NJiQWD3n
	 C95olhl2c3rd2Y8BXncSuSgArT4HUtWMQbJoSqnKIl4Y4PxWF0DrwjZx2slCZdbT0tvMw
	 jtUslYdlwsqE1WqjYh4tmUPkeytecDgL2rMZCxU09QXYAnQtsUEcvRKRmnoBVhRjiKVqr
	 34ZLpA8HSkW4YwAsfYQ6titAgpEsKLhJWvb8Y3qZILZxjIO2RlN6wdejOPNbjVkzln5Er
	 Jtx4m/viKC9tcyLRT/Vco1IXLlffH2KxlWW1zeGbzQOgJslzXCim4I6xD8sFdBKODdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k9W0U+lm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE41B606A332
	for <linux-unionfs@vger.kernel.org>; Sat, 19 Dec 2026 22:37:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE41B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k9W0U+lm
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso2921953a12.1
        for <linux-unionfs@vger.kernel.org>; Sat, 19 Dec 2026 14:37:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797719857; cv=none;
        d=google.com; s=arc-20260327;
        b=QXtq9ynHAJziKYO6YT6q7rM7+e0Q0ITQ1jI599FET6pOKzS4NvZNBfA/ZfaxQOqYrV
         nJEco5buR38Jjm/i1t9wr0sZVxV7efsyfP0RnajE/CcdgOfZvJKVA+5wcfBUoc+MAIJc
         WHfSoISy4cdV15g0HLh/hrp8o4eMO7UVNt5DlRwUigEI9iCVY3Po551XQEXpu1GoEWQg
         621CwhU8hD2U9BNhAQ/dWqYt5bjoJRschkPF1hzpsAWxrmTI0zhre/jySRL+dkxDyiF9
         zQDVJ03NkMIKi3aaqUy2FpbgZaTgfb6bDBQazW/jiUJz6hsVzMl8/OffykpZLCYSFef+
         ap7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/Om/07QjeHFU8pg1A+3ErxVo6eJQ6zXRAPgCs821OyQ=;
        fh=HhG7F19OTQzSgkibc+pB6fJG6LkRVfvXDY/+aTjvuuM=;
        b=B3QvacvFfQPgHwJr5jLSgyxoHddiTfLE4swOKgjceILAIHW5CDCCURD7E+wXsXopdw
         0PAlXHydgU1BQz/vCjIJhd8vidYHY0N1ITMrsKNWyd6Oihv5PAKtkETYTlW2OHykMJdZ
         GTiYo72ypYBk6vNw8Xme64FE4dnwBltrh0L9UrVSZ6PCkPgrSvnWgwKRG+jM+PpCU6pW
         ipoTjpoqN0Ihf6VhYoqDK9cq3q7c7bGrn0G8JFQhO9qZzSMhdL2ieYdnyFfwvB78jsHQ
         KkaptlBPz1NGszoXXYR1IuedMwIVDA1h4d23FIeM+TZSV1LwtQ9viziqtXXCW/O+Woy+
         f2Zg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797719857; x=1798324657; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/Om/07QjeHFU8pg1A+3ErxVo6eJQ6zXRAPgCs821OyQ=;
        b=k9W0U+lmKPi1OEKQsiYs5CmvAU22swCCghWXCvuVkhIHXnrocBG08xcjHBkOeGsPCW
         rJhmhaxm+O5brfFrPv+qUVrjqHmn/YOxj0EKZDz2U4jCV1y3tHrvIBB6JYsD4bvY8y7P
         9Ua0gpGVxEJWJ45pB8Bb3WTje89qJIfYMvNQzmS9OAvykI1EVWgw+MDlBbS+5TZ8Es40
         Rp6jmCSmmfu3tjbRSpa3SnacDHK+nik247GyNEzmvRcUexNXY1nx3eFo/cQMkoKg5+cC
         782ZhAZS9zm8PzPDhIjPx9ckOMdMIZhLiUk4nnPCPaK9C4x1bkz8DF8oQkeJVviPojah
         KbpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797719857; x=1798324657;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Om/07QjeHFU8pg1A+3ErxVo6eJQ6zXRAPgCs821OyQ=;
        b=GZFPNf2my+H2I5q/L30AGfF5QMjjErE7cFpcg1juPR3gL1mHzbdawk0lOwG64ltSJ8
         78GJoUa38vxOmuj5WSnwJuWUzEsCBfG28Nrg/aLP42ppjx3hgJN1rVP4ZaxRnf4HHN64
         StPK95nHNbfiB2xsCfryeXjllaXFAk+T29FdoDhfs1agRITU+icHOO1JXMu4yLU8DkXF
         z4Ei/2Kbmy/7NtClTeh8mE+zIY5ODYHm2s39Rk8xn+gV+M65Y76enMrBVnOWwBjVwxGG
         yaiNYgiM+hHKC/gv5HSsnWYdgQ9AdFi9JWcEp1mkQiuWM6BOcZoGSNCCEF1XF7teCDV6
         kHvA==
X-Forwarded-Encrypted: i=1; AL+hErGJuN2A0JhQvGyFqenhFFbIzHANkmEs49RjSGM+8SrqVuLQ3oJAAN9B6RIZU1SqwXd6Rsok4pZ//31v+xU6@vger.kernel.org
X-Gm-Message-State: AB4q+uHfKFapnWrZgSMM5BKLNkXWy0+Yq6Tk+mzAe7Rll39bt07xLOTB
	JucoFLM/rMM6D84jsigtqE28colj+SjWz+V1BZQocnzopV/XAntoyxUjyEDIKsC97DUL7Vha/Ve
	pUax/CbYtx4sjOnCFyTuc7WUqE8agPW4=
X-Gm-Gg: AZFdTZdmZhhuQkxNP3Kux9bxplCk2t7SVYDXT0mHNfEya8hCD6meIF3uh7fxkqx5hd3
	ZLLsCK9+ir5B+rmQk7z+3qLe0fx6pvRvhX3YKygNMLjygG8p4Pt1Yi8QdiLz0JTrsM6qORt0S7j
	xMBEXE/xOtOOYJ3NY1GRFjWCDr3dCvhu5uHYolwNnIrBpUG/3OCWrCeN78/+04I0RlNgEgg+Y+1
	r+U6+roBiBeNsQ/CRHdRkKaQtxr1jJPn8PBdAsvQYWmcUfoozhhmOI1Vl8kcY17oC5Ha1pSfoTA
	A1yOvkDdK80YuNXl6AWCjz5Sidgkitr97S1AiT7G2IVYeuTh2WUfJzCySu+6kueZPAyiosn63lC
	Isty8FKiBIEHsFfWORmJo5eydubxaoqce0AGmwacLCKtZ0+EQWj7+Junh1Or1ZSGQ6+Xh94hF8V
	y+7Du0TCpVB9KnToc=
X-Received: by 2002:a05:6402:c544:b0:6bd:37e2:d068 with SMTP id
 4fb4d7f45d1cf-6ce63ac3f46mr763145a12.8.1797719856796; Sat, 19 Dec 2026
 14:37:36 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io>
In-Reply-To: <20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 19 Dec 2026 23:37:25 +0100
X-Gm-Features: Aa3M54qmFolti9wSyzb6B1dCw2WjzRoMkM00AQ-3oBx1OAt6qB7hA9kIK6C612s
Message-ID: <CAOQ4uxj_G=nzpoU24AE7K+5Aw49N7DmdBW3S4mHvb=c-FOLitw@mail.gmail.com>
Subject: Re: [PATCH v8 0/9] ovl: only sync what was written through the overlay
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
> v1: https://lore.kernel.org/all/20261027-b4-ovl-containerized-sync-v1-0-8=
02e512379a6@toxicpanda.com/
> v2: https://lore.kernel.org/all/20261029-b4-ovl-containerized-sync-v2-0-4=
e9f08e4a052@toxicpanda.com/
> v3: https://lore.kernel.org/all/20261104-b4-ovl-containerized-sync-v3-0-8=
daa20144f53@toxicpanda.com/
> v4: https://lore.kernel.org/all/20261106-b4-ovl-containerized-sync-v4-0-6=
ddde0b7dd8a@toxicpanda.com/
> v5: https://lore.kernel.org/all/20261107-b4-ovl-containerized-sync-v5-0-d=
34b4ae57fdf@toxicpanda.com/
> v6: https://lore.kernel.org/all/20261110-b4-ovl-containerized-sync-v6-0-4=
3d1be16a4d6@toxicpanda.com/
> v7: https://lore.kernel.org/all/20261118-b4-ovl-containerized-sync-v7-0-5=
4f45743fe55@toxicpanda.com/
>
> This is the design that Amir picked, a single list of the inodes that
> were modified and one sync of an overlay at a time. It's on top of
> vfs.all, and patch 1 fixes something in there and doesn't need the rest.
>
> v7->v8:
> - The xarray is a list now, and an inode is either on it or it isn't.
>   The list still holds a reference, and the shrinker hooks and the work
>   item still drop the clean inodes. (Amir)
> - Syncs of an overlay take turns on s_sync_lock. A fatal signal ends the
>   wait for that in syncfs(). Unmount and a read-only remount hold
>   s_umount exclusively, so they never wait, and a signal doesn't make
>   them skip the sync. (Amir)
> - A sync holds s_umount of the upper file system, and does nothing if
>   that's read-only or frozen. That replaces the trylock for every inode
>   and the fallback to sync_filesystem(). Only SB_FREEZE_COMPLETE counts
>   as frozen. In SB_FREEZE_WRITE freeze_super() has dropped s_umount, but
>   it hasn't written anything yet. (Amir)
> - A sync checks the link count again before it puts an inode back on the
>   list. (Amir)
> - ovl_drop_write() and ovl_rename_end() track the inode, which replaces
>   some of the calls. (Amir)
> - New patch 9: warn if an inode is evicted that isn't on the list while
>   its upper inode is dirty, so that we find missing calls. I'm sending a
>   patch for fstests that catches the warning. (Amir)
> - New patch 1: in vfs.all, syncfs() on an overlay returns 0 after an
>   error has made the upper file system read-only. It used to return
>   EROFS.
> - What counts is the link count of the upper inode. The one of the
>   overlay inode can get to 0 too early, and v7 didn't sync the file
>   then. New patch 6 keeps that one above 0 as well, because an inode on
>   the list that has no links makes a read-only remount fail.
> - A sync writes all of its inodes before it waits for any of them. With
>   a task that keeps rewriting 1000 small files in the overlay, syncfs()
>   on ext4 took 4.1s with v7. Now it's 0.1s, like without the series.
> - The walk plugs like the flusher does, so a lot of small files don't
>   make a sync slower any more on ext4 and xfs. On btrfs 4000 of them take
>   153ms, and 112ms without the series.
> - If the upper file system is frozen, the work item still drops the
>   clean inodes that have a link. In v7 it didn't drop any, and a task in
>   a small memcg could get OOM killed.
> - All of the sync code is in sync.c, ovl_sync_fs() too. (Amir)
> - Dropped the patch that adds write_inode_for_sync(). vfs.all now has
>   writeback_inode(), which does the same. Its comment warns about file
>   systems that rely on a later ->sync_fs(), and a sync does call that.
>
...

>
> What it does now:
>
> sync_filesystem() writes every inode on a dirty list, calls ->sync_fs()
> and writes the block device. Only the first step is expensive, because
> of other people's data. With fsync=3Drelaxed overlayfs does that step onl=
y
> for the upper inodes of the overlay inodes on its list, and does the
> other two steps as they are.
>
> Whiteouts and the work directories have no overlay inode, so nobody
> writes those inodes. That's fine if ->sync_fs() or the block device gets
> all metadata to disk, which is what relaxed asks of the upper file
> system.

A behavior that we want to mark as SB_I_SYNCFS_METADATA

>
> Things I know about:
>
>  - ext4 without a journal supports RENAME_WHITEOUT, so it gets relaxed.
>    It's fine there, its metadata is in the buffers of the block device,
>    which we write. I tested it like the others.

ext4 is always SB_I_SYNCFS_METADATA

>  - f2fs and ubifs get relaxed as well and I didn't test them. f2fs
>    writes its dirty inodes in the checkpoint.

so it gets SB_I_SYNCFS_METADATA unless checkpoint=3Ddisabled

> ubifs_sync_fs() doesn't,

so it doesn't get it, and won't be auto relaxed

>    but the only thing overlayfs leaves dirty there on an inode it
>    doesn't track is the chmod of the work directory to 0 at mount time,
>    right after creating it with mode 0. fsync=3Don is there for anybody
>    who needs more.
>  - A default mount that gets relaxed shows that in /proc/mounts.

I was wondering whether this is going to alarm people.
Maybe sysadmins don't like to see the word "relaxed" near fsync
or to learn that the fsync is not "on". If we are going for the official
sb flag to select what fsync=3Dauto means rather than heuristics,
then probably /proc/mounts doesn't need to show an option
that the user did not opt-in for.
If the user opted-in for relaxed on ubifs or ext2, then yes, it's not
the default and /proc/mounts will show it.
...
or we can call it "fsync=3Dultra" :-D

>  - A tracked overlay inode, its upper inode and the dentry of that can't
>    be reclaimed while the upper inode is dirty, like a dirty inode of
>    any file system. After that they stay until a sync or the shrinker
>    looks. The shrinker only queues a work item that does the looking.
>    The reference it drops can be the last one to an unlinked upper
>    inode, and file systems allocate memory under locks that deleting a
>    file needs.

I think that is already the case with overlayfs and Jan was cracking
his head over this?

>    Deferred timestamps count as dirty, the work item hands
>    them to the upper file system.
>  - When a sync reports an error it marks it as seen in wb_err of the
>    upper mapping, like an fsync() does. A file that is opened on the
>    upper inode after that doesn't get it any more.
>  - syncfs() looks at every inode on the list, also at those that the
>    upper file system has written by now.
>  - A file that is open for writing stays on the list, it may be mapped.
>    That doesn't cover pages pinned through a mapping. A direct read into
>    one that completes after the last munmap() and close() dirties them
>    when the inode may have left the list.
>  - An atime update puts the inode on the list as well.
>  - A read-only remount of the overlay syncs it, so it now fails once
>    with the error of writeback that has failed earlier.
>  - The error reporting has gaps, in all of them syncfs() returns 0 like
>    it does today. With the upper file system frozen or read-only we
>    don't look at the inodes, so an error is reported by the next
>    syncfs() that can. btrfs records an error after it has ended
>    writeback, which can be after we looked.
>  - Data that an earlier mount of the same upper directory left behind,
>    with fsync=3Doff for example, is only written by a syncfs() of a later
>    mount if that has looked up the file while it was still dirty. Today
>    it's always written, along with everything else.
>  - If the origin of a copied up file can't be decoded, like in a user
>    namespace, a later lookup makes a second overlay inode for the same
>    upper inode. If the first one is tracked it pins the upper inode
>    after that was unlinked, until a sync or the shrinker looks.
>

That's a bug. A fix is in the works.
https://lore.kernel.org/linux-unionfs/20261214121529.1640-1-rinkairinne2.28=
@gmail.com/

Thanks,
Amir.
