Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797675410;
	b=HbQBrarr74KaC1Xuya7mqMRrzy9jbzLFgvirZMEJE2LbwPkHTK/iIixffSmSXjZ/PnZA
	 FwbjFxbxlDSpTCPxS4bQaFzj8FeK9vagZDnxS9BH45CSRN/+QaxUW6x693Nw+nyhCMeno
	 Bv7JyoogKYOzx8J6ECGSUX01q9pmVMWCUqZJegHdgys+8NRGoatbOeaLB+/YJ5qqf+EcS
	 BosQzMqkDkUnc/Vc+QqDNFIlJwOuQ+IAqZByCS/wb+wphNuXEozWDaSeetbc/YynPye1o
	 D6kS27Hv58EBgKudTLMBEqBod7N6tUE13t8i4kWGTArwRYSQUDEyOE2WitfCiglww+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797675410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GqsgxuTml7o6p9IEPCSEvXHJZ9OlHA0iKBDBUVHVDN8=;
	b=VmpGvWkCyOCr+MB9OB/+rFQXHoh5utvrnptg9qgz22advJ0u3QfCigJbNirmyia/ujFq
	 uuSW5HjwEp9iH7JqErJz0JT4WyIRbV7YZFi2HInQMoH7FfMpqtYXJ7jnrKxsgifmeGs2j
	 +ollyJYrX/4LxmTcvWIesGt9cLxHUt60yUNYjalwrKVufsU67g+lsMo6tq70/90OyyNjU
	 01Y9bO+1ijdFr7end3pbjfoJbaEsXfpdgCLYGMEnWNFU0zPlsI35jtjz6pqPILQfDygQZ
	 1H079UQHZhpuREV7IvJ4Pz6EiHkC2+kKWbQnLJFwIiN+jCsQuXbO6lqI79sSCZPUyeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Grssn9bx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F316606A32F
	for <linux-unionfs@vger.kernel.org>; Sat, 19 Dec 2026 10:16:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F316606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Grssn9bx
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso2297745a12.1
        for <linux-unionfs@vger.kernel.org>; Sat, 19 Dec 2026 02:16:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797675408; cv=none;
        d=google.com; s=arc-20260327;
        b=Kw26gIiqS39RwcgkbRaKqIgRQD0cSt+aFUpKHgc+L0z6FdiZX74F3N1/ucBwKUFvFz
         AkgJoG6V8eeDoSXMVFTB+jj2LXUKWyA8NzUb8v+tTT3Y3JqUXZS2lOasQ9+6QlnGXr6z
         vEUdqHrAj6SGimlD5ZcbD7b+2nprbD/6p/IZlpGq8fBk37fjMeoEft4cYBNIgczvrWZN
         dMX21vKTQK3jFPfKH5c8US/aW6eU1OVZo2kGzEL8TAyn+CijEzcjDqbOdZGBttoaO2Xe
         yY5EdTPI4+H25LlX672NfTet1tvD00hhuKnj28U1g35LaRxIYlU3/mBoDT6SNKze+aXz
         Msdw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GqsgxuTml7o6p9IEPCSEvXHJZ9OlHA0iKBDBUVHVDN8=;
        fh=whvxMriCsJmNEf8ED4UCOOCvmc2m9qz6RJaHRPSWidU=;
        b=OVJdBjnjT4CjYhFGNuCHMYsCNQobCjDJ6Hg+IRVj+whaEaAEMaKhmbACM6RKx13iK0
         NRj0SR54PB0WmmQ7yTIwKcwmxQ1sXwwZTkJmHOj7z8zg0K0/q9LHvfirvRSnbd6VxHDG
         YBAP/EFPSj5ORQP7d7k34y1dJRekPj/hCNvSmhfw0H/jxz+KK00lnutHt/s7QK4JZXCl
         FleF6YTps4vpURnVbLevGGjNO8zfxtyqQ/Cn9a6reuR2lo7NmlFxm1isTd5OovWZeJNV
         nxXHG2t+tD4gBGfR5ftnc99oAZDq37hdBAoVLFCL49hb9YEOeYERzv2Vld1W85BcwwuE
         pNpw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797675408; x=1798280208; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GqsgxuTml7o6p9IEPCSEvXHJZ9OlHA0iKBDBUVHVDN8=;
        b=Grssn9bxSAtyTZGOnlOpaNju31ELqmx8kEfRbFrfL2E0ZKazsqPFU/XsvGrvj66d4m
         6tVs7covfS1RtCcAHbkVCxWyNBbHMHvpuMj3pN2LJPKoHzh1deqXWRy4yITIO+F1Xo18
         R0P7oVBjte7zqEYCxeBK4WNInxmHKU0dkgnNB6tJh3KVRJ5tYkOZgTpFxykZuoehJX4s
         LFIxM2vjRdpLoSftgD48LIZPXKtKZ6ZgTTeSBckZ0KWaFLA2ZHtSKg6yq76Wnc1T+dE5
         01nDwEflbS2D7031Y9SD1Nb7BZNcC888qVYnjgPsT0sotBEAmqqU/MIHKxCzc8zjEuYq
         Om8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797675408; x=1798280208;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GqsgxuTml7o6p9IEPCSEvXHJZ9OlHA0iKBDBUVHVDN8=;
        b=t0vNJr+/zxLttJpx9qJOr2pkR+P807eFYQg0NnJ5owdJtg1/Df3hLXRTpcnNi3eD5b
         A3xLr2Lle8HK48dqOO3FWeoR40CefTiMTLddcwGfyQ/GJYdl3QyB0yVMFVMI0tSbORCK
         bFe6y86L/3cFI+/uZ0EVm/hWP3f0QzoYnyGD9qFAMTZ6DtfWGF0boJJEZovR4WZEKL1L
         wIl0pFUFHaUgyXCTy2GyORBtU9Ge3HLSXAM2OGSDZTT8v0w3iDXG4OYJGSspHZd/vbV7
         wBQiK8rFl+rRaA3zKXgsZJScGW8sUG2U+2veLUt78ET66PnJ/swqTcE4c7l3xozCBY09
         MROA==
X-Forwarded-Encrypted: i=1; AL+hErGakAUAPWbL6ZpS5nCQI5pDhrTWlEMnaXih10QJSCC3sdM6UI/rTLtYftGyVddFALj2C+rS95VM3PshpV3u@vger.kernel.org
X-Gm-Message-State: AB4q+uG0G2THKPc8bTynpLHzg/OzW4t2mWjVqBR3Pjj5uLTsr4WB6unJ
	TH2QEInGYGLiITg7vNWczb5ObSwPZ+ILkA6wXWUlUUS14S6DPi+38B3C2nN0QL2vf9LvfRolC82
	ZaaTgrhIhe8S3Bc6gMct3yIHAbgy+Eic=
X-Gm-Gg: AZFdTZfvfQZpJWnpZHjIWaF186CcUGr1Jvmyp9fYyl8ZUIJP8h34t2O4eG5EcXPNsuT
	clC7+jOmEqBuzR2BiilM1Hd7NnjtwF+FRwD/lxoNeQbBxKUV0HGBA3HPS2b0POiji9gKJH2JlP/
	gx/yTPjEOgQSmrKDBmuCj+qmm/BkZZfsAF0eWxnMpOmvxeiNcDc/et2IJc+ZkRhEKXZBJzdExCz
	Q7+OnTGh+6Cihesro1DiCRjs/3mGDt40wDYqZ3OLU8jJTzc/nTmhTc2eOkS6Hg/2rg+6LWwY389
	8cMrFsXRD6BBqoicUMpsij6stPchxPQVtCE3E3FjCSt0qpBQWmTl8Ba+O0EJt9PTbSEgrrlm65u
	AfbkBNrM/6Qc/d7eayUUSN0m215uB+/3A9VHyDFYO1NfG1yazYZAuLEDAmaitg+ZBHZcgdZF2Y2
	g1T8yzrtxhBdyc3B5n2pgmt/AqpZWJLfJkPBoLkQ==
X-Received: by 2002:a05:6402:2712:b0:6c7:30df:f58 with SMTP id
 4fb4d7f45d1cf-6ce63ac1f8bmr483674a12.7.1797675407982; Sat, 19 Dec 2026
 02:16:47 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-b4-ovl-fixes-v1-0-96b0ddbee4fc@bacik.io> <20261217-b4-ovl-fixes-v1-5-96b0ddbee4fc@bacik.io>
In-Reply-To: <20261217-b4-ovl-fixes-v1-5-96b0ddbee4fc@bacik.io>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 19 Dec 2026 11:16:36 +0100
X-Gm-Features: Aa3M54pYLiI6El7GY2Yvwi6ZQblb0KH3l9BFnBSAeSM1M_7f7Fl0oEd9-t2I5bA
Message-ID: <CAOQ4uxhE00U6-WfL=ge=3=dx6bKiA54Hta7JBPd84snTuZMsJQ@mail.gmail.com>
Subject: Re: [PATCH 5/5] ovl: don't hide an entry because its lookup failed
To: Josef Bacik <josef@bacik.io>
Cc: Miklos Szeredi <miklos@szeredi.hu>, Christian Brauner <brauner@kernel.org>, linux-unionfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 9:25=E2=80=AFPM Josef Bacik <josef@bacik.io> wrote:
>
> If the lookup of a file fails, a listing of a merged directory can leave
> the file out and still succeed.  For example, if the inode of a copied up
> file is damaged on ext4, cp -r copies all the other files, prints nothing
> and exits with 0, unless that file comes first in the listing.  On ext4
> itself it says "Structure needs cleaning" and exits with 1.  With this it
> does that on overlayfs too.
>
> ovl_cache_update() looks up files to get their inode numbers.  With all
> layers on one file system, those are the files in the upper layer if
> something in the directory was copied up.  With xino it's all files.  If =
a
> lookup fails it returns the error, but it also hides the entry for good.
> getdents() drops the error if it already has other entries for the caller=
,
> and the next call skips the hidden one.  Everybody else who has the
> directory open misses the file too, because they share the readdir cache.
>
> Fix by only hiding the entry if the lookup says that it isn't there, or i=
f
> getdents() would refuse its name anyway, like one with a slash.  The call
> that gets the error still fails if it has no other entries yet, but the
> next one lists the name.  The inode number is the one from the layer then=
,
> which can differ from st_ino.
>
> Deleted files are still hidden, because their lookup doesn't fail, it jus=
t
> finds nothing.  But if the lookup does fail, even with -ESTALE, a deleted
> file can be listed now, and opening it fails.  That's still better than
> leaving out files that are there.
>
> Each entry is only looked up once now, and not again for each reader in a
> directory with xattr whiteouts.  So a file that gets deleted there is sti=
ll
> listed for those who are already reading the directory, like in any other
> merged directory.
>
> This needs "ovl: don't check permission for readdir's own lookup" and "ov=
l:
> don't cache an interrupted readdir lookup".  Without those a lookup can
> also fail although nothing is wrong with the file, and a listing could th=
en
> show a deleted file or a wrong inode number.
>
> Fixes: 9011c2791e63 ("ovl: skip stale entries in merge dir cache iteratio=
n")
> Signed-off-by: Josef Bacik <josef@bacik.io>

Thanks for the patch!

I staged it with some fixes (see below)

> ---
>  fs/overlayfs/readdir.c | 16 +++++++++++-----
>  1 file changed, 11 insertions(+), 5 deletions(-)
>
> diff --git a/fs/overlayfs/readdir.c b/fs/overlayfs/readdir.c
> index 8f68a6d28f9d7..b0925c2e3d25b 100644
> --- a/fs/overlayfs/readdir.c
> +++ b/fs/overlayfs/readdir.c
> @@ -29,6 +29,7 @@ struct ovl_cache_entry {
>         bool is_upper;
>         bool is_whiteout;
>         bool check_xwhiteout;
> +       bool looked_up;
>         const char *c_name;
>         int c_len;
>         char name[];
> @@ -200,6 +201,7 @@ static struct ovl_cache_entry *ovl_cache_entry_new(st=
ruct ovl_readdir_data *rdd,
>         p->is_whiteout =3D false;
>         /* Defer check for overlay.whiteout to ovl_iterate() */
>         p->check_xwhiteout =3D rdd->in_xwhiteouts_dir && d_type =3D=3D DT=
_REG;
> +       p->looked_up =3D false;
>
>         if (c_name && c_name !=3D name) {
>                 p->c_name =3D c_name;
> @@ -611,11 +613,15 @@ static int ovl_cache_update(const struct path *path=
, struct ovl_cache_entry *p,
>         this =3D lookup_noperm(&QSTR_LEN(p->name, p->len), dir);
>         if (IS_ERR(this) && ovl_lookup_cut_short(PTR_ERR(this)))
>                 return PTR_ERR(this);
> +       /* Look up only once, so that a lasting error can't stall a listi=
ng */
> +       p->looked_up =3D true;

I moved this the out: label, so that we can abort the lookup also in
vfs_getattr() failure below.\ and to silence sashiko:
https://sashiko.dev/#/bug/linux-ecdd4998-66e8-4251-bf3d-40adf2e2cb8c


>         if (IS_ERR_OR_NULL(this) || !this->d_inode) {
> -               /* Mark a stale entry */
> -               p->is_whiteout =3D true;
> -               if (IS_ERR(this)) {
> -                       err =3D PTR_ERR(this);
> +               err =3D PTR_ERR_OR_ZERO(this);
> +               /* Hide a name only if absent or getdents() would reject =
it */
> +               if (!err || err =3D=3D -ENOENT || !p->len ||
> +                   p->len >=3D PATH_MAX || memchr(p->name, '/', p->len))

1. I hate this open coding
2. I hate papering over buggy fs unless its critical
3. ovl readdir result in EIO just like it does on the real fs
is the desired result, so I consider it a good change of behavior
https://sashiko.dev/#/bug/linux-86e1724c-c565-4285-96fd-da18d608b2d8

This becomes:

+               /* Hide a name only if absent */
+               if (!err || err =3D=3D -ENOENT)

and the commit message adapted to match.

Thanks,
Amir.
