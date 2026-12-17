Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797540782;
	b=XDF4XVwVumxfy9VqcLEJDD/HkciGTKZQl5vv5mbQZ8nVLzcqCJQEx4AnwvXwako38Mkb
	 K9TsazgxIyZx0WdS7lVm8PedBw+6WyRE2GP7IytrTFrkQ3gqJBjdW5tu3t+u+WoIN03OV
	 m5tm0K2PeSDU/OoyunUJXGsdVixmOjZfqJR5wojjQNK9ykiHsHIZVGoAqdKQibInTsIXV
	 peE+WMTCydLVvSQ5Znl9+K6yrlLuNyt36e0MP2qZsGDWOJnIUrW/wxqa/sdAlLjSylBcY
	 aNYs51+F53cILaLfslSfcsgf0GTJ0MfjEP4i8THXVs3NI8u0lIxYXLjc+eQw6EUhAcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zSDTLwleBfa4/d8ycHPvTl1FJjc9qriaOVqYpFbkwTg=;
	b=cqL8lpopKBVarllfXdJNPLKNDv0GBc5MNZg2JQXO0crEOOYWHUHHpR97+x0If4I/dOkM
	 ElT0J1gtIwkjINo8M7I9PDNAlwfEMorvMX387ClUAOEKviRokvEQEdT60+OUQ/indEawI
	 A4ELEmB56Gpwpl40jAVJWyjubfevjIs62Ruz7EMQOgW9bs5QdxUo3pJuY1jzQ16XPIT9j
	 IpG7A8DbzhfMW2LkhERlp6S4A4uolnHUJ1R1apP8iqTNAxmcZHpUEYo28ONtLx0wrCRIe
	 JyRXJeesdu83r2bDpCCW22dlYDsfOXjt+zKt5XVAxEcO9WAlTlKZcOVMejBUtQtng6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xl3KgAY2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 071F5606A31D
	for <linux-unionfs@vger.kernel.org>; Thu, 17 Dec 2026 20:53:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 071F5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xl3KgAY2
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6c507d540a1so1674891a12.3
        for <linux-unionfs@vger.kernel.org>; Thu, 17 Dec 2026 12:53:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797540780; cv=none;
        d=google.com; s=arc-20260327;
        b=Gae6mPOJR//Un7JHsIGvtiSgTSM/SFYEFcx8moR2DxeSH5mGKedXb3/xgMYM+Y2+2g
         3odwxaVjvmJsXpgQ6b43ALWn45xsquZUzy70by7EzJdW8D5qj03GK1JRTjK3/d8XKRbo
         IeTFTSjRnRyoMf0Uz+tNf5MVK4t8OFPdTpKUeBb0o7AVFSDerbYAYI0yZICTkX7tHSQq
         vMpZLKOnoM47/wt+ojL0/C8L6tbGlY3bmSLpp15yo1O0p1TtVF9b0xF9HnaunxxQqQjg
         Clh95wz2qdWqozxCoc5+JWGWpRBEZgoY+r7OgXBEm+vJNw2zhS1XsGe+XsbcJM4Funt9
         5OxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zSDTLwleBfa4/d8ycHPvTl1FJjc9qriaOVqYpFbkwTg=;
        fh=LcrndTMr2cj+4ddTeru+8qKnFyoFPNca8dPRaORsMEg=;
        b=qhtd1YCbhmTzPyPqFBMKJvkJN9n7ydvY5v0AMOnSMpddEPgg4Pm5KBNoyBqkr7dWe8
         dX1ZIO1xZa4iSWFUlcHRG1GVKJNffMewbnmyuC4xjbnHtMBGC37Pc8CfQRewqzjXv7sL
         GriFYJ4VV4xsYBnm3GKaah0PyKw9yUzmCQJvBg/Fa7H0TrA6Rp/FPXzQCOEXtvCySVJF
         YfKc0USPM8gg+gSrx8P+BS0e/4GmyUNVZpGczNgtWGk+P5/9DZlldneojZtFmTVww24/
         JAUjY/KOkmUcHc5ZuwRfTjPUvV4hCniVc4O4p25xwi+Z2EZjPTeMQ47DTJ4PQNYXGrAg
         8pjg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797540780; x=1798145580; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zSDTLwleBfa4/d8ycHPvTl1FJjc9qriaOVqYpFbkwTg=;
        b=xl3KgAY2p+5oFHXV8IK0yu0qEspkWdAslX5qJxzeN9Pp9LAncwETdUxDLHAMlOm6uk
         2WhjNpra0WWWOVEG7GzRD8VXAs6HPj6RSfs3NTEBcR6fYPTtaGEpuDVRLWyPGzSevaeH
         Y2zqRUvQHtN3kc6tmdoQMg0dUhypNpvKCvohJVfOYnxSXIQ3bbNY6ioJiJ9eC/FmTuTx
         SDybbGLWEN4H/1VqhVkVrec/WuMO/5EFQO2n1gwDJu6H11fbdcTFlJGjYt+3BwcVRRkf
         SxZKni2xSf9/EoA88U8P8OuqUAn+HL5RzgO6kBLp54XbnpOB7iZq9ugLaL+DNh6szSrq
         TSnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797540780; x=1798145580;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zSDTLwleBfa4/d8ycHPvTl1FJjc9qriaOVqYpFbkwTg=;
        b=H/B5S0cKbhp3W4WGWrI0mULRNvkfqS4VIygtawsQlgP9ms7oFQ053SiDmkgpxUYLHK
         JZu/EGM2AxFhBULmRX3QH8d5Fhb1kvEonnqMlDg2KRcRxKSh/VpfXZVvnYeZ3iB+kePx
         h3v31+eR1FpAghfWZ/deBcD/j40TtocmUdK4/sTIWNF2NtqWovx/PwCuD3VkElusTo1o
         fCBo+TUOGCGvQN+vJnHyJ+ffZeq8kCKGSIovi44XZt6uqd+SCjUoQt+lHrZw2pZc0iaS
         59CkUhpvB92pOxX9Uiku6o2XAQs0YzQrAiwgDf3i9PrLlvQjNgVksQNLdNct2f5aTNaa
         CGLg==
X-Forwarded-Encrypted: i=1; AL+hErGvyfM5++0MJo0i+Bug1+v36zGeKdSvuMR3v0lXBjZf7LpoD5L8PqHyOrJEWaR4TWpbaCHZkvyR3/4H7oqs@vger.kernel.org
X-Gm-Message-State: AB4q+uFGTGUNX2S+5Fh6V0jJJEy87NdTtUxX/wPCy8bzPoutLMg+sRA9
	zKU6/PYE/iGyP5NsVKNVQH4IpoMKSfOn1Io3rvcb/ieUJY92ThU67Zoak05vEdoVyJzB/GAtQDy
	tJ9dS4WM8i6eNNg83/GLPdVsDzPlrS1w=
X-Gm-Gg: AZFdTZeKoiJ4i9e1YU2aiyTHmp+oku6+yRmJ74GcH7uatqfu7zbc0WTO68wA/rBQukw
	k5uasWj7QqV0z83m5mFNBDRtl9ovaRs7ZCHjEfpcZFdHhXhcc1q+rQ0z8RVpRPxL0YgN5oChisM
	yPbrFaMIJU3N84n/7O2zUPkgQ96i1PR/873uUQe/yYeqBjIUvLolnPgvcfLV375nOTioqn5F8Sg
	8Vsev+yFTL5EjNAt1N4azpxiupKY8CtDuC85nG5ZDesFIsPOAQLksQgop4dyFSekLXzGdG1Sk6g
	EbA/CbqE5RLVm2OXPCOnamAEy2SbTFYreDOEYeZ4kzYFr1XZZP4ouQBQUxjw8DHEAnSwDldKYQQ
	99ILJB5v7osFoKolok3ncBw/YigNwP86FQFdOaQYBzEmd8+IKwK4dGno63GmdLGmA6wnxbn9N2A
	a6s7xX60VgDXhLdHVV
X-Received: by 2002:a05:6402:13cd:b0:6b6:efc4:9eb2 with SMTP id
 4fb4d7f45d1cf-6cb2eb5c49dmr1933964a12.0.1797540779973; Thu, 17 Dec 2026
 12:52:59 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-b4-ovl-untracked-warning-v1-1-2a6b629b8576@bacik.io>
In-Reply-To: <20261210-b4-ovl-untracked-warning-v1-1-2a6b629b8576@bacik.io>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 17 Dec 2026 21:52:47 +0100
X-Gm-Features: Aa3M54p63ktcUDh8S7NtxL3CnZetz-aYDpLbq133JjFn-P-Kbns_jbVusGiOMDQ
Message-ID: <CAOQ4uxha5xCseMBzWMq5x5Cjt4cja5iV=J7-qaF1FezSycMQKA@mail.gmail.com>
Subject: Re: [PATCH] common/rc: catch inodes that overlayfs fails to track
To: Josef Bacik <josef@bacik.io>
Cc: Zorro Lang <zlang@kernel.org>, fstests@vger.kernel.org, 
	linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 7:11=E2=80=AFPM Josef Bacik <josef@bacik.io> wrote:
>
> A test can pass although overlayfs has missed a modification, so that a
> crash after syncfs(2) or unmount would lose it.  With fsync=3Drelaxed,
> overlayfs only syncs the upper inodes that it has tracked as modified,
> and few tests shut the filesystem down to check what is on disk.
>
> overlayfs prints a warning when it evicts an untracked inode whose upper
> inode is dirty:
>
>     overlayfs: upper inode is dirty and not tracked (ovl-upper/file)
>
> That is a pr_warn_once() instead of a WARN_ON(), because a direct write t=
o
> the upper filesystem can cause it as well, so _check_dmesg() does not
> match it.  Since check writes to clear_warn_once before each test, every
> test can print it again.
>
> No test of the overlay group or generic's quick group prints it.
>
> Fix by adding the warning to the patterns in _check_dmesg().
>
> Suggested-by: Amir Goldstein <amir73il@gmail.com>
> Signed-off-by: Josef Bacik <josef@bacik.io>
> ---
> The warning is new in v8 of "ovl: only sync what was written through the
> overlay".
>
>  common/rc | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/common/rc b/common/rc
> index 750a8d836ccd7..036520105d0c5 100644
> --- a/common/rc
> +++ b/common/rc
> @@ -4992,6 +4992,7 @@ _check_dmesg()
>              -e "BUG .* remaining" \
>              -e "oom-kill" \
>              -e "UBSAN:" \
> +            -e "overlayfs: .*is dirty and not tracked" \

Hmm, this feels way too specific.

At first I thought we should just do something like:

/*
   * A condition that tests must catch, but that is not a kernel bug, e.g. =
it
   * can be caused by changes to underlying layers.  fstests and bots match
   * "WARNING:", but this has no stack trace and does not trip panic_on_war=
n.
   */
  #define ovl_warn_test(fmt, ...) \
          pr_warn_once("WARNING: " fmt, ##__VA_ARGS__)

and be done with it, but Claude warned me that we may be getting spammed
from syzbot if we do that, because this evil bot is doing nothing but chang=
ing
underlying layer on mounted overlayfs.

My second idea is

#define ovl_warn_tampered(fmt, ...) \
          pr_warn_once("possible changes to underlying layers: " fmt,
##__VA_ARGS__)

So that the _check_dmesg() trigger would be as generic as
"possible recursive locking detected"

[ Hmm.. strange - the lockdep print already contains WARNING: anyway:
  pr_warn("WARNING: possible recursive locking detected\n"); ]

Anyway, then we can document an example of this special warning in the
Changes to underlying filesystems section in overlayfs.rst.

There might be other places in overlayfs code that we currently issue a
WARN_ON or no warning at all that could use this pattern.
For example, the existing case in ovl_drop_nlink():
"Changes to underlying layers may cause i_nlink to lose sync with reality."
which is also touched by your patch set.

Thanks,
Amir.





Changes to underlying filesystems
