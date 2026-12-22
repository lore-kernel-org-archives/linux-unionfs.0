Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797953584;
	b=xgNRzQdl6FMeU46qh5kGitnJmq/FYBWblfUCrMwn7iglFuh2Gg4t1+tzGTtr20Vr1sgW
	 n4byagWnGhsX2wSKYsHED/Zd42VJyFrC5AGmwhj6Q+nnfxKm65VW1q0dhcSz40Rtp5Oqh
	 vjIIsox7+VUSrQ0GksaUBTtqrNAlUrpeI0lFP8/iazuCNKJuIymYJ7eWuMwE8g8G7ioIq
	 6Y5cgmGK6ITyVziSbm0gu9a44JOnZgAl0xZHKaNxouu5TiFAFaz0MpdRyIr5rcWj1vuSI
	 LjpgAU2H/8ws1/jaTVviw4o4/JdyMgP4eSGiXXmZ5Bfx+1H1F4GzbOueibArKKtqHEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=lJxvjxu5fm8Mi5J3Fp+kTl71OOJN8gR4PMd/62z7JyQ=;
	b=HPBcrqIdEYAyo6pVYPPUEMoaWfgymDjTjScN2yJrtMcg3MqPnyaWxBUuHtTSvTb06FkW
	 NzimdqHMANrwRVBjxhqmU2IENzPU9zak+GRDP5Hg/6AsPrJtYRS/Gakwz3fe+gOobE9PE
	 mER7TBLBM7Oz6VZuLGYGxxsRLGQ96wqPUbFE6w6diYepXZ0F3GPyFcrRRT3RQe7Lz0uS9
	 rNiWPfPBlmx0phgYkKMAvQIoZtU7qJHsdsc/NdYte3XE1aIYTxK5eVNQPtyxS/8xzxuTu
	 03dmyDdcllFGvRsuBn7s5p46M3k4a9mjSJ3vX/GlCYW/5gvhI3v32t2pP7zLBa50X7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P9UJIFvM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36B42606A31A
	for <linux-unionfs@vger.kernel.org>; Tue, 22 Dec 2026 15:33:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36B42606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P9UJIFvM
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6d1cbe8fcb0so991724a12.1
        for <linux-unionfs@vger.kernel.org>; Tue, 22 Dec 2026 07:33:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797953582; cv=none;
        d=google.com; s=arc-20260327;
        b=jaRjrfKqBXhVqfX3K9tQEpfTD5JsW5UR4S1qjvtRghFg+A5t5Bt4lCeCl6N+Mc8UGl
         HPU4N+KAf9u9vW4iQsI2X6JBCN4undbx6fYzlY/76fAdP6eEi5wjZxoWYLVterDvDUw1
         mSJFmgCXAkDywe/cDtNDTujFEd4q08m4kiNO9TTAEJOKPhRA4j78gE/A8ZPibm3bYS/C
         2zqiN9yF2CY9V1XhwG0eJhHgBwBea3Nb4vOiv95NMx+5GE3uKDq8aoiqS2yl2DbRvMTs
         dcGju27oclEvX4qTlzdOFbwfqbOgRPnRySsZQelsibzYkrJYjXNIRGA86MT44IFrpFBu
         wdCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lJxvjxu5fm8Mi5J3Fp+kTl71OOJN8gR4PMd/62z7JyQ=;
        fh=SsNuE3SBsMmba8MTtohEESRQEamtOv72YUOMYU/HUm4=;
        b=dGvLCqimEmcmaEclN4RFq9f8aVoEdnU5XXEC81WgJ+/Jv+/s6g5Gv/ZMUm3rYeX/wB
         oFhfSpXY9DH/01zlBkElanMznAcv5AzlgD/fVFuHm08Wu/CW8fHPpN8MDRVZoJzz0HxS
         4kYZaYSe/dA6lotblwIyDi9Wp/i5snRXlKnKDuYL7BsuRegD9RQb4dS/jByYx7Hb7DX1
         W7ilLQeylgVZJdKzK8YwmgkzcjTmm8TMqifC8pqyD50J1BMQGUCk3sECbbElxBEIBBBD
         /e8KTr7tNzsd/duJ0f1reqVQ8Rj2jU1KQ6sRkibN7bay0rJJ4icPAog3oovHgZdL1bKT
         5r4A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797953582; x=1798558382; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lJxvjxu5fm8Mi5J3Fp+kTl71OOJN8gR4PMd/62z7JyQ=;
        b=P9UJIFvMS0Zqe9jeSjF87B1ngYdW97b66yIl9xI42G5PfVH1vMKXQFOull/4kaKE82
         UGck+N79t2JElTphG10Z+VIEC/Mc6eczxPBBCX6AgrND0BUpi2O9bx2qB5CGDQQ1qd75
         PS5f7dSPd3RRzL5/IHpPGgnlM1EoCX1HqvKX49DFtFxSUrwwxqeBrMkN0reyt4Uyv0ue
         zxdZ09dyB3fHofvveclA8iuweNoT+pEcKLvc9CAeeIBw0kN1Wc9dQo+AMIiDYs449PH7
         dNY5MYQF1Xso/SCn6lOS/hVMjVLuEI6aa/DSOLkjJLsS7qpQk367tVLOO46CD7M+pg08
         drDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797953582; x=1798558382;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lJxvjxu5fm8Mi5J3Fp+kTl71OOJN8gR4PMd/62z7JyQ=;
        b=t84L9BYlnO0RkZPLadppwv1M9kr2AGCZunZ3HqOZ4qnaGobu9Bv2ozurSfvVWBCnEz
         IMb377k8BDuibHKtsR2PqZ5RFvyF9obCzgyrK3xJVHbFpTT8C5gdEEY9vDIzWHTpB6Ip
         PatM09AHzuHMug1ndD3xRGmPMRE2E6V1GChLz77wURkZ/EkQlFK6aIR56mBCGbUU8mZA
         ChNmE2WvEyx7ZkZaAbpPKRjpHtfEgtzc7lpxgjVcCEMA0qmkIVZJm27umo7yo2aa7mwE
         ThsL8Zv6jClyLFqLfuyBflZL5pqkQlfSst9Dz6/e+LmixiLThfVfCkQ0GqqTqTk9UKIL
         nx/A==
X-Gm-Message-State: AB4q+uFHTenzuRqooC3U/NDMMvgDTdzNj4oRdJZfVWsrENjRzF9/DSu/
	1nAM1nqZDCXVSxs6CsK9n+lWcaP++NERnjjacw1bmG4Z8hx8y+Gn0ykXoRJtTdy07NG10sxfa8p
	PcRvMaJGzgIal0UU1Zn+B0Tck7oqtvkQ=
X-Gm-Gg: AZFdTZf4+lDp7v3gxPT/R/tsqTzw74tzHrgvUJE977rS6W+7nsBD1cbcGfiUZXU08Bv
	CAPj8Uo1/zdYgCp7ZwQGu1uFYUims57L0/k6ZbdDXZK2sBjhUwsRDmbCHeI/AlAmOhJYgwHYP0k
	feqUO0H3pCQNxrIJ2U5Ndh1HBmo98VWUIcHUwK9Ebg4hr8HME4jg+Wf+GYrsqTpJhhcgyeKHZmH
	CXGovVL47oGFz6/5mwBzZSj2LlHNJpm5fFsraaCYqTEoaMIAdh935XCdsIGMenKAWDqXGDND/RW
	LrbqljzMVGMyq/xWjqwEOt9kLMA0hmqYZVG/WbBY+kEIB8091SUAiWwT5ncakKAHtNOQn8G1t4l
	JIJaLWQa6yK102U22wLQ8MFHx+VddvpDnRGSSHTcQiJrAfm9ZVk6UI1cu4D8qcrwXwEOTbRd66E
	Fv9uEw6vMUm2a7vEA=
X-Received: by 2002:a05:6402:2b91:b0:6d1:8dc1:740d with SMTP id
 4fb4d7f45d1cf-6d2ff7d41eemr1403677a12.18.1797953582128; Tue, 22 Dec 2026
 07:33:02 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222111641.216769-1-shawnq1@163.com>
In-Reply-To: <20261222111641.216769-1-shawnq1@163.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Tue, 22 Dec 2026 16:32:50 +0100
X-Gm-Features: Aa3M54rmVmWU6i6o1PluqWOdqpbt1bdjQJYnPKRbGLyGr2GSYSWzNx85tQJYhsA
Message-ID: <CAOQ4uxhkrtgo=AyiDAuvyr5J+sbdEQArsm60WLnMGCa9gaEHzQ@mail.gmail.com>
Subject: Re: [PATCH v2] ovl: reject direct writes on immutable files
To: shaos <shawnq1@163.com>
Cc: linux-unionfs@vger.kernel.org, Miklos Szeredi <miklos@szeredi.hu>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 12:17=E2=80=AFPM shaos <shawnq1@163.com> wrote:
>
> From: Shawn Shao <shawnq1@163.com>
>
> OverlayFS keeps immutable state on the overlay inode while the upper

Please don't use this FS capitalizing. I don't like it.

> inode remains mutable. Write operations through an already-open overlay
> file are dispatched to the upper file, so the upper filesystem does not
> see the overlay inode's immutable flag. Direct writes and other
> inode-changing operations can therefore succeed after the flag is set.
>
> Check the overlay inode's immutable flag under its inode lock in the
> write, splice, fallocate, and copy/remap paths. Reject size changes in
> ovl_setattr() as well, covering truncate and ftruncate.
>
> Shared writable mappings remain outside this change. Neither mappings
> created before the flag is set nor new mappings through a pre-opened
> descriptor are revoked or checked here.
>
> Fixes: 096a218a588d ("ovl: consistent behavior for immutable/append-only =
inodes")
> Signed-off-by: Shawn Shao <shawnq1@163.com>
> ---
> Changes in v2:
> - Remove the VMA operations wrapper and the drain/unmap logic.
> - Add narrow checks to direct write, splice, fallocate, copy/remap, and
>   truncate paths.
> - State explicitly that shared writable mappings are not covered.
>
> Tested: Full x86_64 KUnit-enabled bzImage build. On an ext4 upper, writes
> through a pre-opened FD, splice, fallocate, copy_file_range, and ftruncat=
e
> returned EPERM after the overlay immutable flag was set. Existing and new
> shared writable mappings remained writable. Clearing the flag restored
> direct writes. An ext4 immutable-file control denied pwrite().
>
>  fs/overlayfs/file.c  |   21 +++++++++++++++++++++
>  fs/overlayfs/inode.c |    3 +++
>  2 files changed, 24 insertions(+)
>
> diff --git a/fs/overlayfs/file.c b/fs/overlayfs/file.c
> index 41a3daf3e0663..27159c8090792 100644
> --- a/fs/overlayfs/file.c
> +++ b/fs/overlayfs/file.c
> @@ -303,6 +303,11 @@ static void ovl_file_modified(struct file *file)
>         ovl_copyattr(file_inode(file));
>  }
>
> +static int ovl_fileattr_check_write(struct inode *inode)
> +{
> +       return IS_IMMUTABLE(inode) ? -EPERM : 0;
> +}

This is not a good name for the helper.
Also note that it always comes with the same pattern, so please

/* Called with inode lock held before modifying file data or size */
  static int ovl_file_modify_prepare(struct file *file, bool killpriv)
  {
          struct inode *inode =3D file_inode(file);

          if (IS_IMMUTABLE(inode))
                  return -EPERM;

          /* Update mode before checking suid/sgid bits */
          ovl_copyattr(inode);
          return killpriv ? file_remove_privs(file) : 0;
  }

For some of the callers the checks are redundant but they cost nothing.
I'd also leave killpriv=3Dtrue in write and splice because it is simpler to=
 repeat
that check than to explain why they are redundant.

And please write an overlay fstest. There are already tests for chattr
+i and copy up.

Thanks,
Amir.

> +
>  static void ovl_file_end_write(struct kiocb *iocb, ssize_t ret)
>  {
>         ovl_file_modified(iocb->ki_filp);
> @@ -372,6 +377,10 @@ static ssize_t ovl_write_iter(struct kiocb *iocb, st=
ruct iov_iter *iter)
>                 return 0;
>
>         inode_lock(inode);
> +       ret =3D ovl_fileattr_check_write(inode);
> +       if (ret)
> +               goto out_unlock;
> +
>         /* Update mode */
>         ovl_copyattr(inode);
>
> @@ -436,6 +445,10 @@ static ssize_t ovl_splice_write(struct pipe_inode_in=
fo *pipe, struct file *out,
>         struct kiocb iocb;
>
>         inode_lock(inode);
> +       ret =3D ovl_fileattr_check_write(inode);
> +       if (ret)
> +               goto out_unlock;
> +
>         /* Update mode */
>         ovl_copyattr(inode);
>
> @@ -499,6 +512,10 @@ static long ovl_fallocate(struct file *file, int mod=
e, loff_t offset, loff_t len
>         int ret;
>
>         inode_lock(inode);
> +       ret =3D ovl_fileattr_check_write(inode);
> +       if (ret)
> +               goto out_unlock;
> +
>         /* Update mode */
>         ovl_copyattr(inode);
>         ret =3D file_remove_privs(file);
> @@ -550,6 +567,10 @@ static loff_t ovl_copyfile(struct file *file_in, lof=
f_t pos_in,
>         loff_t ret;
>
>         inode_lock(inode_out);
> +       ret =3D ovl_fileattr_check_write(inode_out);
> +       if (ret)
> +               goto out_unlock;
> +
>         if (op !=3D OVL_DEDUPE) {
>                 /* Update mode */
>                 ovl_copyattr(inode_out);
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
