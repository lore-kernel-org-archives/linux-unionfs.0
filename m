Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797675712;
	b=Xh5sxg1KtLv7o2MWka014r79SSmVFAtVkJNQCG5MrhbXnvW1vwUnVTiRvVM20niT9g3c
	 QjEGfi6KKSfzvaeGK07joRzM3RnmYuAoUAwMXPQ8evARtKqTzHJNHk5Kq9ZqXXY2kIpJh
	 XZTG2iadtwwc0Y7UVWQJxSOg4hy21Y8DVWCWjQoLTn8A/08UiOKU1cY8AP+wHnbhdMZfH
	 iqOJYAbnneiJezibNP48pnTeeX4Aael+EBb1rXFNIKMnUuxls0emPSXQLdQRcKxLD9BFC
	 n6yyDUAzv7ilZArzUCm8wwLNMYDJbkzFOyv2fExyWBF+dmBZxwdtFTK26qnLhnSIcLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797675712;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=p8JmUuHkKw8CvfH/6DYFcIgeCU0WfB/FizF/VoEQsjc=;
	b=4w5QkdIQVQSOCWWnvP4/1s5c1EA3HQkeakTC0F5DSg8ykT/X55NfuT+pYySmSES/x7Gq
	 RaexdfuEVMAKHpHRX2osOtkBSA/QGmJ4K5VHnuKwtEgDrawGNJ2+MrfIhZxyRfWPP9JCu
	 Js0xltvdWbvfJyhIsbk/Wbw16z8HZQGl1XshQms0rs/ZixEr2cj1Pt3xVfUSHj6logegN
	 zYydP6GCHPEn5zvvzF3HwunpckR0zapOA3gP/AWNDGIHSKDY/JZUUjqVlFnjaNdTlnwbf
	 2popo5TxQVMvKCIOMGs/uyqbs5OQPDesn8V4pEov+qObTUDbM7Fw7tDwwo8aZj9+H0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fHblVVlx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0FA5606A331
	for <linux-unionfs@vger.kernel.org>; Sat, 19 Dec 2026 10:21:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0FA5606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fHblVVlx
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6c8e6b96538so3053659a12.2
        for <linux-unionfs@vger.kernel.org>; Sat, 19 Dec 2026 02:21:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797675710; cv=none;
        d=google.com; s=arc-20260327;
        b=fE/D5I3jNRFflKWo8kNa9CZoey7YJwcodT0Qb8qB8OiBdHRQh0sn8UgohHwARpVfjz
         eJswDLrxH/r7GXKFAQkTfqAHxhkHbWIlYo16Q0vFOtWnPLhxebAjGYPhVFLnsFytHOD+
         r19q6UultBtLmmdPR7nGMhAQQsVQhT++FwyBdxUEEymkEqMfjZv8g+7z4z4LlNXvpeeA
         jWNeKO3VZbToH1iuvLWm6lgKXgotBw+hKaq9gm1oUwjIxdiGteHik9u689wVDIMjFNOW
         qWdZ9LX9dKdWxXrfFmoXqQkSZE70uDI0eR8M5RcnUIs6B32q1MS9GWXsdH/W9sn4eh5f
         ZiSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=p8JmUuHkKw8CvfH/6DYFcIgeCU0WfB/FizF/VoEQsjc=;
        fh=Mr2bhWsNt1QCVkMNXtjElMBMtzAnkRIsqHAdXGEzPKk=;
        b=lffMNaODi0fV+sx0GUAyaMBb41fe+qXAmIqhGv4ayHEtB7K0pHU7wrijIOzXDrjCzs
         H2i55dd7ZBgegIbXxOlqkCLIdWE4lvb2tFrhWItr+AsQr3XGRvzVl1+0RHi9H4J/Dkvk
         v8L0OqS9wIzmG9EM9PHbbVHGcpdhAwn4DXhDsShXVPLRTcoTLODWn3cY0naCtsTYUNhE
         Vq8664WgNTmk+Pl4kVFQP8NsrqDmL9eOR3YTE1qggqeIr+SO6IblinCsnkz3mxTJameh
         Zl05+3+XgRr556Y1b4kXKF3GjHijyhQdZVKRX6Tl1T128knzqsaHtYcMPEtzru7g6DDg
         WPqg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797675710; x=1798280510; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p8JmUuHkKw8CvfH/6DYFcIgeCU0WfB/FizF/VoEQsjc=;
        b=fHblVVlxL+mrGq92RPJgTDu2YTz6LLb7vwYaloFXprXEjzrN99F5U/NzrMNisiWLG7
         RjzV7hfmDO7vA1F81qnUGqg511yvkOprKDBqHxBqZUsEF2u/JRgZ1apaRzkkulLI/eI4
         WSuyvdKKZzN9ohnyhYKqttOyIzvMC33TIXjD1rd/3hQgN+RXWa0h9bXQyHIuf/OhM8Y0
         2/31G6AEMui4kPcYMrK6+GbN2YiTBb3yYTvGcVhV3/UImDM+SIgfLVZoe5icQgiia9zU
         T1cxFp5rwbQ0OdPIcYuPsssrp1+Hb5Ca44FqrRF5GE4JhqrcOyr0JhO1QlVUQNqLW1i6
         4iAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797675710; x=1798280510;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p8JmUuHkKw8CvfH/6DYFcIgeCU0WfB/FizF/VoEQsjc=;
        b=PVJBlqK6rc3o1lrcxmILj9CixSFKcJbpb65brII33oKSKoazGkcIkBSYGxqcNgQmB/
         0D1fhr0A79Y3ivLLQwx/LnC0dcH9m9YlcQjXl4HP7eI7+gmvXvr9EYi3/jEx2Q1LpgAf
         n9QEu5q7Q03hmedBlG8ILA6tCwUsYt2yroA0lMino1ifcoEKHBKCeQbv/j3gDZg2yMfu
         F+lyJNS2sj5BY6eCM8tkz5ehe2pethRMJ1HSex2FLgtFEEJ/SIkrinV6RIWM5fxytBp2
         EygSufcIai+0cnu+raZpWqdt9/N33HBNcemdkHPNgZKEPtf5pXOCku6n7qoHE0s9XG6Q
         1d8w==
X-Forwarded-Encrypted: i=1; AL+hErHVEMCtWVVJscH1+gWE0/u7h82dOgA0YEsZOmzCeimQ/jIAul7GvF8IiYQqj/Z/KGjryfVi/ME1qzb7SbW/@vger.kernel.org
X-Gm-Message-State: AB4q+uHwQwsqVFqrckiGEuWvco3b1Wn4V9vJhOBZr5JcwyB1dkPjj+Yl
	IqQzs4PlKK4OyYgq81gvspKlRresdAm0VQp/q5xFegKyuXJIOHbBMRCi2V79Dojx8EjPH8lvEsR
	+rqQDrxOlbLJhrb/cmoFee81vu5FkPkg=
X-Gm-Gg: AZFdTZcDi4cBUHiWKL6NWjuobDKRHGNh13EyPZbogZefa/JCUAGVfQWCXL58LIjmg1W
	HNNRmKsvFI8+qqXwaFTmauV7kbWGrxFCD+uMqiZQjuN8RO8wODvqVwlGe+3D1kIrGOsFZCjo0n0
	uB8JMitCwARqGkMLeXp2aTUcemHfsIwOxOaGjMyyugSIKb+mlqAwhQPkIrVLpLzspVJBgr8m4cp
	bCJsGsbWvYeL3wS7F/3opmcfK2pdST38efJRLPU2FK8q9zvngDxHBxibCsn1+JBtsosVM9kBbc0
	MhT0Sj68f3b67dwb2YBux8hqwN7l5Hh95BFBqkpMYfCK7GeYkMZ3U+D325gMDq2PqoA53J6LCpB
	IaWcthyDc2E/SQ4906E7xW8tYwPrbPFRj/6607DuTIV+uk0H/De/KbhHY4U52vOXhGgQb23QHvZ
	J3h8ND0Inpy48Tq8k=
X-Received: by 2002:a05:6402:1d4f:b0:6ce:6a8c:ff5e with SMTP id
 4fb4d7f45d1cf-6ce6a8cffb1mr463985a12.16.1797675709847; Sat, 19 Dec 2026
 02:21:49 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-b4-ovl-fixes-v1-0-96b0ddbee4fc@bacik.io> <20261217-b4-ovl-fixes-v1-4-96b0ddbee4fc@bacik.io>
In-Reply-To: <20261217-b4-ovl-fixes-v1-4-96b0ddbee4fc@bacik.io>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 19 Dec 2026 11:21:38 +0100
X-Gm-Features: Aa3M54q6DtE_w2Vtcw7mVRyeZvyKVcfMhCpk6ovSStkpJ-I3r1UI8hTpOtapZ44
Message-ID: <CAOQ4uxi3ARZzksnPQw1kaRw7RHK-enV=mYOqc5B6ONfYg7830A@mail.gmail.com>
Subject: Re: [PATCH 4/5] ovl: don't cache an interrupted readdir lookup
To: Josef Bacik <josef@bacik.io>
Cc: Miklos Szeredi <miklos@szeredi.hu>, Christian Brauner <brauner@kernel.org>, linux-unionfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 9:26=E2=80=AFPM Josef Bacik <josef@bacik.io> wrote:
>
> If a process gets killed while it lists a merged directory, everybody els=
e
> can miss a file that's there, or see one that's been deleted.  A failed
> allocation can do that too.  The wrong entry is in the readdir cache, and
> stays there until nobody has the directory open or somebody changes it.
>
> Overlayfs looks up character devices to see if they're whiteouts, and som=
e
> other entries to get their inode number.  On NFS for example that returns
> -ERESTARTSYS if the process gets killed.  ovl_check_whiteouts() only pass=
es
> on -EINTR, and after any other error it takes the whiteout for a file.
> ovl_cache_update() hides the entry for good, whatever the error is.
>
> Fix by returning the error and leaving the entry alone if the lookup got
> interrupted.  That's -EINTR, -ERESTARTSYS and -ENOMEM, and everything but
> -ENOENT if the process got killed, because a layer can turn that into
> another error.  The next call looks the name up again.
>
> rmdir() and rename() read the directory the same way.  They took the
> whiteout for a file and failed with -ENOTEMPTY, and now they fail with th=
e
> real error.
>
> Fixes: e9be9d5e76e3 ("overlay filesystem")
> Fixes: 9011c2791e63 ("ovl: skip stale entries in merge dir cache iteratio=
n")
> Signed-off-by: Josef Bacik <josef@bacik.io>
> ---

Thanks for the patch!

staged it with one more fix (see below)

>  fs/overlayfs/readdir.c | 16 ++++++++++++++--
>  1 file changed, 14 insertions(+), 2 deletions(-)
>
> diff --git a/fs/overlayfs/readdir.c b/fs/overlayfs/readdir.c
> index f7ad63c92582f..8f68a6d28f9d7 100644
> --- a/fs/overlayfs/readdir.c
> +++ b/fs/overlayfs/readdir.c
> @@ -15,6 +15,7 @@
>  #include <linux/cred.h>
>  #include <linux/ratelimit.h>
>  #include <linux/overflow.h>
> +#include <linux/sched/signal.h>
>  #include "overlayfs.h"
>
>  struct ovl_cache_entry {
> @@ -350,6 +351,15 @@ static bool ovl_fill_merge(struct dir_context *ctx, =
const char *name,
>         return ret >=3D 0;
>  }
>
> +/* True if a signal or a lack of memory may have caused @err */
> +static bool ovl_lookup_cut_short(int err)
> +{
> +       /* A layer can report a kill as another error */
> +       if (err && err !=3D -ENOENT && fatal_signal_pending(current))
> +               return true;
> +       return err =3D=3D -EINTR || err =3D=3D -ERESTARTSYS || err =3D=3D=
 -ENOMEM;
> +}
> +
>  static int ovl_check_whiteouts(const struct path *path, struct ovl_readd=
ir_data *rdd)
>  {
>         struct dentry *dentry, *dir =3D path->dentry;
> @@ -364,8 +374,8 @@ static int ovl_check_whiteouts(const struct path *pat=
h, struct ovl_readdir_data
>                 if (!IS_ERR(dentry)) {
>                         p->is_whiteout =3D ovl_is_whiteout(dentry);
>                         dput(dentry);
> -               } else if (PTR_ERR(dentry) =3D=3D -EINTR) {
> -                       return -EINTR;
> +               } else if (ovl_lookup_cut_short(PTR_ERR(dentry))) {
> +                       return PTR_ERR(dentry);
>                 }
>         }
>
> @@ -599,6 +609,8 @@ static int ovl_cache_update(const struct path *path, =
struct ovl_cache_entry *p,
>         }
>         /* This checks also for xwhiteouts */
>         this =3D lookup_noperm(&QSTR_LEN(p->name, p->len), dir);
> +       if (IS_ERR(this) && ovl_lookup_cut_short(PTR_ERR(this)))
> +               return PTR_ERR(this);
>         if (IS_ERR_OR_NULL(this) || !this->d_inode) {
>                 /* Mark a stale entry */
>                 p->is_whiteout =3D true;
>

This was prompted by sashiko and low hanging so I added another hunk
to your patch to cover also vfs_getattr failure:
https://sashiko.dev/#/bug/linux-ab20983f-de0b-4b55-925d-9c779bf97cf7

@@ -621,6 +633,10 @@ static int ovl_cache_update(const struct path
*path, struct ovl_cache_entry *p,

                statpath.dentry =3D this;
                err =3D vfs_getattr(&statpath, &stat, STATX_INO, 0);
+               if (ovl_lookup_cut_short(err)) {
+                       dput(this);
+                       return err;
+               }
                if (err)
                        goto fail;

This required moving the looked_up =3D true; in patch 5.

Thanks,
Amir.
