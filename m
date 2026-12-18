Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621918;
	b=JHlZR2tpOo0VfvUWuKLIQYqyPc3IrrWzAEQ2s5jAuqHKq1lXo9Z75Ie/1U5yX3l2WKPG
	 NauuJlNgAV9WSpI+u81dhPQ+uMnaCRuiZK5RW7abWh0YC7cI3HtiG+OhIKS11XIgfHPEo
	 CWYvinSxKRt/jESA2JE30zOUdyXBydlRlZRy9QdKLwXe+xM5xIDbqYL+0Rc1o/QXxxfJF
	 wpcFwinswGGEZTs6C0dEX3qOV8eLz1NsCMzah9rnBlAGw5Zwre8uLzXAxw0D2NXsXlgHA
	 rFro8VWxFOZf35lE1KhkpOaZFCZasZZ123Ld9uCkXntOrlsGoTeWSB71ih9yEcl4kHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5J+cbBC7yJXfJDxJRTW5lLwuTCXYauwB5DcqGl7fgO4=;
	b=EhyF6hlL8N4TUH7hpQgZSF5oyaVs8hj0IxMUZMtymHR0K06uQ7w3r4LLBljtPJPns9Va
	 LynzGcZNAY8rTwVh4mvNyM9BULsX6eLXs8tftKn9s7qz08Y5+HVa5ooWZXcgzudJToL3X
	 ipyH1TOW8Wdt2ak88hwpifys26pLNRicomVz01LpnUsmb1inibPRgza9U/Wxdep8Wlu8V
	 sQEorzmAia1La+Dy+yoblJQ4/M6Luc/GoTLrdH/QaqZqxPafqVPUNrRh+YVh61ouN9PQC
	 ye6hfp6U4rgGBo6d8EHdF/2kGfprd8AVDUNS0fi6cYNKZzoM1oVU8J62W4WnL4YxAGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wk31NbKf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 386B06073A0F
	for <linux-unionfs@vger.kernel.org>; Fri, 18 Dec 2026 19:25:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 386B06073A0F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wk31NbKf
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so2624688a12.1
        for <linux-unionfs@vger.kernel.org>; Fri, 18 Dec 2026 11:25:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621917; cv=none;
        d=google.com; s=arc-20260327;
        b=CopJ9E0l5icVtUhVGECiekYFqDxYycDkvWcY3WGcxkyfOiqavmIbsGfU/AaPCt8D+o
         LhV2+/HxQVx8xOJlLGCjogwYbZJBjQ0bdvAx6Ued/QLouewAFnc3fXuDqBaNFDLFty30
         sezmnP1hgF8yvyhw2mX8UPDq/sU6zsE8qXjar8oWnky9ePjZuoK1AXLy/Vzucu5r0sDV
         XoXPH6OP/KJvjj2IlVRg+8ubUEZHKiRjDxbuqWbCkJlxdvEpjoltjWCMaMjMLfPiKWSr
         ZeIzHFZXXUdx2rGI1lCOeLzHDO2GQhSoGZ1X2ErJF1gFLHvxcpiErx44FHh1NfKi6XpC
         dP5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5J+cbBC7yJXfJDxJRTW5lLwuTCXYauwB5DcqGl7fgO4=;
        fh=qUKnz6ol0qAk6u6mrbmQ+k5beKNddYM+j+U0NdJxtD8=;
        b=XWt+R1y7RjpytigdOHjZimSzFC9iW13livrDLSZ3ByriQhBoSTxclWcQqWcVQ+u9rc
         bAS1lNhqLXvHaaeB5+VARmHSrtmSkp/LzGSNZ7wDIHsd6No9v3kyS0f/vbsulcgFPlX+
         Xk1/WuVN81T9/gRp9vZJQGxM/NsTaVt/PvbsQWjLVyRUxHXvUCVsOHGr9leaMl5QjmCo
         LJBkrq23+HDROlSO80G0chaioy9OCFniQ16OZBDUdjC4UZtS53ojd3DBPQQEOPn5WoZI
         8PYt44xuoDoH8KUJnk7US/syrwTxDuEA/QjMGsAGC7lUOMJzODlAVJUtKN+RflX4S1Lw
         BqEQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797621917; x=1798226717; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5J+cbBC7yJXfJDxJRTW5lLwuTCXYauwB5DcqGl7fgO4=;
        b=wk31NbKfGRzKFT1iVjZNTojPcSFqA9rSX9AHTpq8gIG3iAirNNqpCVuyD3xAnuRm58
         qX8u3yf5hVM0YO6wPToCL2fkRgqK3+3fjYPslynERoE2F+5EW4iU48IYXx3WT6Fn6Vn0
         /R/dSin2OO5OsU+JbNe7BlLhF5nAYD+ahrEa5X2OdEbsBuGD1KHDH7iuv/E1DOaxftya
         rurviZo1mKdRc6mWsbsEv6yW5hLY45FiMklEv2skQc77x9xzL4D4F1KwJr0KR1wsub7+
         KmRvXNuCot/Gwod4amk+lgyCHSfLSFnZ0oAAH38R2ZFIKpeJRr9Xkh+cgaUWsGZCPwg2
         G4yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621917; x=1798226717;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5J+cbBC7yJXfJDxJRTW5lLwuTCXYauwB5DcqGl7fgO4=;
        b=rDQKoM3QO3m6qbCvuZBsIfkI8557+X55RhmsXvLLa0vaJTTyOCHHVsoB9qLagwUvOO
         kGb+TnWS17TRz9qdh9wCU9PKgBFEgXpDLXKsGCr2fLZ1i+ZjCzHH7B0+PjWnCZHHtRuZ
         7njWhMTrItkCr7l3Cq45HF5AXbFCz3p1oDCiUsTPe4+aMMxfaK4/WbbIRbBnbymkG867
         AXHjzIPspFkiaNj9BgUoCVzIeUqwqe2gaPdo5ikxJ7PkklTe+p1i4Mco738jaDmF3T6I
         qOpQxDTVWdacbBH5lX1zdQBWfKRBs75mRSuqaV1tW/uPuIB3Key3VP9tvIrcv901qbKT
         Ph0w==
X-Forwarded-Encrypted: i=1; AL+hErFR/W+pE0d4OMpHr///rAGvgmpEPLeRyWRo1d0M0ljQYyVmhj6vb6wD3S4mAp9cq9I9B62FsG1W563/BCAb@vger.kernel.org
X-Gm-Message-State: AB4q+uHzV7Omge0Q5Mm360p7QSNGS7ATNUbdavGfxZt1iGZzGcNCCDMG
	UKS8Q2Bm2DYL5kxQuEL5keZsBbuWfE2wfmodSXpHACpDjYXGfAZsCoS3a+raSj47NwWk5CujxS2
	S8k0jIbTLmbCxmQIRnoCzEvu1DjrMC4WIYLHkTEUrOw==
X-Gm-Gg: AZFdTZcm+x9l7/JHC+rc4D2GuZev4M3AQmUmaoUwjg41t+kR1bUBsD9rwx2bzanWcpP
	RSGwz+dW5F1nXTIE7Qc2F+H27glS1uOkW4dVSXiPfl2gw+ml5ycXonlS3JasmgX0LEGwMjDxqzb
	O0KQyVSrGwUVyn6wqPUvl61g7I0Q3ySYmq4m2g8P6KQ9AGM9hEjRcGJxstF8M49sFI0oG6I3LVa
	NDAIZDetHDiRg+ALHc9wtrNzqNgIHvJX3M7ksIPk5sm21fIB+flyzC4NYNJCZH01yW8LyCFkrp+
	oc6vAZj2lwGFwwzMEZ1XedvNV+EvHRkGhw9nkQE+PDjyV71h9iTcSKwQCFa9S9dhEBUQSi/JOLh
	fwsahF4JCx7XH73I6i22zg1VJQk8qZQ1WRgAZZUPXpwH34/8NEWIjLa7y5r3+TJWypcoCNXNy25
	8tDdciIMxs6JY5yYU=
X-Received: by 2002:a05:6402:cd8d:20b0:6bd:304b:8cbe with SMTP id
 4fb4d7f45d1cf-6cb35389f83mr3097917a12.22.1797621916189; Fri, 18 Dec 2026
 11:25:16 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216152119.638223-1-tnealt@amazon.com>
In-Reply-To: <20261216152119.638223-1-tnealt@amazon.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Fri, 18 Dec 2026 20:25:04 +0100
X-Gm-Features: Aa3M54prAIz4BWKXPR0I1qixNf2CgHQi4RlT6hMx1Ux3A08Ey8Lit_KEe8BvgrM
Message-ID: <CAOQ4uxjnbjGw5xyY+fCyjfVQm9zfcxkbYu8=X=89iRP6Bu-BZg@mail.gmail.com>
Subject: Re: [PATCH] ovl: don't require ->set_acl() on the lower inode
To: Todd Neal <tnealt@amazon.com>
Cc: Miklos Szeredi <miklos@szeredi.hu>, linux-unionfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 4:21=E2=80=AFPM Todd Neal <tnealt@amazon.com> wrote=
:
>
> ovl_set_acl() checks the real inode for ->set_acl(), but ACL changes
> are applied to the upper inode, after copy-up if needed.  If the file
> has not been copied up, the real inode is the lower inode, so setting
> an ACL fails with -EOPNOTSUPP on lower fs that can't write ACLs, such
> as erofs or squashfs, even though the same call succeeds once the file
> has been copied up for any other reason.
>
> Only check the upper inode, if there is one.  Upper fs ACL support is
> still checked through IS_POSIXACL() on the workdir, and by
> set_posix_acl() on the upper inode.
>
> Fixes: d837a49bd57f ("ovl: fix POSIX ACL setting")
> Signed-off-by: Todd Neal <tnealt@amazon.com>
> ---
> This shows up with container image layers mounted as erofs lowers.
>
> Reproducer, with the upper on xfs:
>
>   mkfs.erofs lower.img src
>   mount -t erofs -o loop lower.img l
>   mount -t overlay ovl -o lowerdir=3Dl,upperdir=3Du,workdir=3Dw m
>   setfacl -m u:1000:r m/f    # Operation not supported
>
> setfacl -b also falls back to chmod() on -EOPNOTSUPP and exits 0,
> leaving the ACL in place.
>
> Tested on v7.4-rc6+ with erofs and squashfs lowers: setfacl -m/-d/-b
> now succeed as with an xfs lower.  xfstests -overlay -g quick -g acl
> (xfs lowers) shows no new failures.
>
> The fix and the changelog were written with an AI coding assistant
> (kiro-cli, claude-opus-5.5) and reviewed by me.
>
>  fs/overlayfs/inode.c | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
>
> diff --git a/fs/overlayfs/inode.c b/fs/overlayfs/inode.c
> index f1c6df39d0ae..1121a7a4a53b 100644
> --- a/fs/overlayfs/inode.c
> +++ b/fs/overlayfs/inode.c
> @@ -542,11 +542,15 @@ int ovl_set_acl(const struct mnt_idmap *idmap, stru=
ct dentry *dentry,
>         int err;
>         struct inode *inode =3D d_inode(dentry);
>         struct dentry *workdir =3D ovl_workdir(dentry);
> -       struct inode *realinode =3D ovl_inode_real(inode);
> +       struct inode *upperinode =3D ovl_inode_upper(inode);
>
>         if (!IS_POSIXACL(d_inode(workdir)))
>                 return -EOPNOTSUPP;
> -       if (!realinode->i_op->set_acl)
> +       /*
> +        * ACL changes are applied to the upper inode, so a lower inode
> +        * without ->set_acl() (e.g. erofs) must not fail the operation.
> +        */
> +       if (upperinode && !upperinode->i_op->set_acl)
>                 return -EOPNOTSUPP;
>         if (type =3D=3D ACL_TYPE_DEFAULT && !S_ISDIR(inode->i_mode))
>                 return acl ? -EACCES : 0;
> --
> 2.50.1
>

Thanks for the fix.

Sashiko [1] pointed out that the remove path is still broken on lower
fs without ACL support (e.g. squashfs).

I think it's worth fixing the two cases together and we will need to
test removexattr/setfacl -x case on noacl lower.

Please work on sending an overlay test to fstests.
overlay/025 is an example of a test that mounts overlayfs from layers on
a tmpfs that it mounts under $TEST_DIR and tests ACLs on it.

Thanks,
Amir.

[1] https://sashiko.dev/#/bug/linux-c8b218c3-3be7-4705-bc61-5284c1e54f35
