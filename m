Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796319793;
	b=GfJHc7y3NRYbpyHgC1LwrgsSkv0odhGyyqdJIKuSAWqH3NicyH38WKuHGtuytPk2floR
	 9JcCgBLhXxGK7Qf1Mvjj0TFYKIzg+5DmKXMA1RCATUTtRsVtKYMBNn54JtdM4ymZJSWbX
	 u6Rjh7D75KFg0NlgDG98ESEmhn79xWicTh8E8SZva4KU7z48ynEQNFU9DvT8TLJkBD0sV
	 6uhOeOHBs8/94ToY8160S8Z8MWepfeKKsR3Pcf/bRB+ncsnY59SQSC9cKD06895/aaekO
	 ndhFWllhDXyN4IRn1jyOyvGlvcT2AD1FrJWjqUAaM/OOmosJks+FCiTDbcg2T6Nixdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=c3UFe45T3F/arUwcv7Jk87G69WX+xtesQEUiNDQ5HQA=;
	b=NxfoB76FOVt+ckTXX6SOy4kVEBb1trE4XHE/04YNOGqDrk6MADYnOXhVPqt85si7eW1K
	 JbEj0MGKBoTwMgznaa6OmSejjzC+OmK1V+DGlcXJvVa2+FuXNQYGhvqIGW+Mb1GGZwdYE
	 tqRZTQJtTkawZAKRdSK5loZMQmPAw9Tik6P0hvVdxVdC4czXFNUY7ZBWrqwxeAEv40o4E
	 rhoSKbZBqI/WImA7STbruX48UF6oPIbb8lCqVoLDTCDrK2KwVlTmiyLAozGpSe01mr24m
	 KL4xXOZYhANPyizEXFH7MuySf0s7kQd2nQbNDrKVGa/H6XjNpKTbVtUF6PqNVDhqoiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=HcCUBcFn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF985606A32D
	for <linux-unionfs@vger.kernel.org>; Thu,  3 Dec 2026 17:43:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF985606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=HcCUBcFn
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f0464dd6b6so1086225ad.1
        for <linux-unionfs@vger.kernel.org>; Thu, 03 Dec 2026 09:43:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796319792; cv=none;
        d=google.com; s=arc-20260327;
        b=lHEhG4+ME73ddX6oUr/eFUvBgzKUuhCF2OkJdBse6s1JzBJSv9/iR6E4y4GuhYyC1I
         lvLSt4MHlhSCGOrOmkoRv9eOq/osHw9YHHEXxNE+vmMKkDur0KHoJQbNNAHRgnvM8+CA
         kIta4oi5iggOehUw1PYJBhHEZj/a31rfAMwGiAI2nvwQaYq9jwbu8E8Ff/mNzHf1rLdu
         sWRUjtjTCla055NiDWfmfhHVeRJQ/GfrX0J5Ky40Ka8UN1XsrJ1qdMaPO0ph6Sz6rHt7
         dgy69Ig4FSl0JBWiA2RXm8RQCCCjx6aY4Q0WS4yJm7LTiE5Vr3m9rclGRrX3wmYgcolz
         /lBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=c3UFe45T3F/arUwcv7Jk87G69WX+xtesQEUiNDQ5HQA=;
        fh=ZlwNn0rQw9Y+azHr70FL2LZGc+ErH6WrkmWHKXRgOVk=;
        b=Tyw4IWiuhOCo0VT7IQBp1vxBQDIU+Z3RuNevki3WLNaa+NdtgxUubpzf/IpEpuHBCG
         4AOTT4FZml4lwGSUFLh231heynqNkyc/r72JxrUM1fskzBg/vQhCZumW0jHqpWFGXLrm
         NKuBl7tBhX6wHQ/LTj3EoadmgZScoFuW6f9E4z/RjLqHktxYmurqEts+huPjh7bj5m3r
         uXWXLF+zq8QI26OylPzNtwx0PGtUz5LwY0pw9XNEVWE53o4ZosQHOFeBUOZM1Et2KY9r
         lNU0UR7OPw11Zys6pMvGS1wlxZeqyuHvcDD0NxcMk51eLURM8iR4rkEotU2XDvGpCd0b
         Lxbg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796319792; x=1796924592; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c3UFe45T3F/arUwcv7Jk87G69WX+xtesQEUiNDQ5HQA=;
        b=HcCUBcFn/Ex3dGMnOOlskXJX1QsVM85MFyvljfy8mqFgo9EzVMjkmuGyNUjrL/41oE
         FzWDXZqokWM9F93JAq6B1oyrRFuKzCy1GPmWaViUnGigRnSQOUtzBucvU4i8dTDNgPhF
         ljJxfE/ae6Mdhv55OhmimHUCNTp4XZu1Z1+zc8q0TppBoxIRkdgh7mDlfKN19BZ79tjZ
         hTu0F3MHJzmTSSi/Wb0bQeiAAjiiTyfAlqxtnuw+2ixFMZ5t1XTCXRi6VyM8qwTYeikB
         VXLcgF8w6l0ZoycuPdnV5kGWWTwgvpTDLR9+OJkIUAM30rLjiXF5MuWsjzPzgeCA+9mo
         BGDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796319792; x=1796924592;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c3UFe45T3F/arUwcv7Jk87G69WX+xtesQEUiNDQ5HQA=;
        b=Bjx29urRGRTToqd4JP903BUL4XkhyZdqvTRVJs8mPGWc6vC7TMkNmOeRhXNql6sl1A
         Ntd5E8s3PkXnaNpq2usqhl87MjUEL8cwqCz8cOYdNnhgIqX6Zj0xYtEs1f0diogKJb8k
         ncEeVVP6x3/tY6umN4xhvZVZWBUPtxoQVdYvR8L9SoDPjwcG55d4kU5GdyoKHquwevYM
         nKqYRkf5Emo3IFoB6FIqkQm65vci3EI6uh7Krj4EfyvirQC5qSBJwVfFH32QZ3ZOVP0l
         VyRFXoJ/RFJT5xkTpVr5KdQjnBMsws3qbs+vXcKaKSINxMNLe7HKJ3h7fVgnmzi3NAZr
         WxBw==
X-Forwarded-Encrypted: i=1; AL+hErEvy3vq7qccpSIxWWjD6tAXIBsPP9OjY54Ddh/9XXcgjYv8tXYenEq/CQTAhvAlPoSQefmDzOlOUzT1dfs8@vger.kernel.org
X-Gm-Message-State: APuU4Z/m/2WBwI592L+jZ4z6OIfYG0YDyCxWFkFLnBdoZi6Gcj/xLXsb
	iBxNFCJ5fXBK48Ajij5NjBeN9RnXHXgTNNefXYhXeYnuVlcb7ajhlvkjmY44rtA+eRmBcu78p+x
	Zjstr2BVV4jLcwNPEPAK4Aa5E14QuWdyNtA+ZPeoj
X-Gm-Gg: AZFdTZe+O+WekdQDPfax7hUMqEk3oF3RnkT1cQ2DU6siE/CB0d+WxJ6PPSNFduTsTz/
	oF0ZFYz9N2hwiQWyJOI9pZzind9k63nEMUS81GXBWeUh0IhzEylVIymXIChnlSXwUkOYeGPGWOz
	X4xe0eDxFZWU0bzObWESF/PaArBGQAP1OEKW+dKnnbg6XpLpKHh0GrZHxy6D9Hvax14MO3vOBru
	WdzjgJGxJTsU+LI7NCKPYMOgn8+HYmCyE5d+khq4lKJPkKGXAg6RBqYjAb/pdGPaejaAYpbCXhs
	KjeuVyaXcBRxSn2Y1vx+yQpd5I00ifx+3WDocuowIPVlaFfW2aJRmovquEOM8umPeaKwJjMs9YR
	+jeuFSAO+PWyxsq501Dyp7d/HHVhnWS5+rB2qfo/i360eVm0XtAhGayY2CMZcJjZfL8LK
X-Received: by 2002:a17:902:ea0c:b0:2ef:f3fc:e610 with SMTP id
 d9443c01a7336-2f03f1cf406mr529008105ad.57.1796319791874; Thu, 03 Dec 2026
 09:43:11 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203104244.1015716-1-a.s.protopopov@gmail.com>
 <CAOQ4uxiK4fFWXXjfT00HKX2Ew+ns=MxT8jKGVYwnhz--M-ZFtg@mail.gmail.com> <CAGn_itxFkmKYsg3iCti5KkO7f2Mz3DXS0VUQN9Q8nmmbEHAMyA@mail.gmail.com>
In-Reply-To: <CAGn_itxFkmKYsg3iCti5KkO7f2Mz3DXS0VUQN9Q8nmmbEHAMyA@mail.gmail.com>
From: Paul Moore <paul@paul-moore.com>
Date: Thu, 3 Dec 2026 12:42:59 -0500
X-Gm-Features: Aa3M54rGYBfehvLjqkiVrewoykZ17Vud8UAqw1KoTcaQpm2iOaXiWPw81sBBe8k
Message-ID: <CAHC9VhSbwe8HRr1FZ963SEF=FJ6t90_gteeoxvy6NRR9n9PFKQ@mail.gmail.com>
Subject: Re: [PATCH] ovl: put the copy-up credentials when the copy_up hook fails
To: Anton Protopopov <a.s.protopopov@gmail.com>
Cc: Amir Goldstein <amir73il@gmail.com>, Miklos Szeredi <miklos@szeredi.hu>, 
	Christian Brauner <brauner@kernel.org>, Stephen Smalley <stephen.smalley.work@gmail.com>, 
	Vivek Goyal <vgoyal@redhat.com>, linux-unionfs@vger.kernel.org, 
	linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 10:12=E2=80=AFAM Anton Protopopov
<a.s.protopopov@gmail.com> wrote:
> On Thu, Dec 3, 2026 at 4:05=E2=80=AFPM Amir Goldstein <amir73il@gmail.com=
> wrote:
> > On Thu, Dec 3, 2026 at 11:31=E2=80=AFAM Anton Protopopov
> > <a.s.protopopov@gmail.com> wrote:
> > >
> > > The security_inode_copy_up() function calls the inode_copy_up hook of
> > > every LSM in turn and stops at the first error. SELinux and Smack
> > > allocate new credentials with prepare_creds() and return them in
> > > *new. If an LSM which runs after them fails the hook, for example a
> > > BPF LSM program which denies the copy-up, ovl_prepare_copy_up_creds()
> > > returns the error and the credentials leak. Nobody puts them: the
> > > cleanup of the copy_up_creds class skips error pointers.
> > >
> > > Put the credentials before returning the error. put_cred() accepts
> > > NULL, so this is also right when no LSM allocated them.
> > >
> > > Fixes: d8ad8b496184 ("security, overlayfs: provide copy up security h=
ook for unioned files")
> > > Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
> > > ---
> > >  fs/overlayfs/copy_up.c | 4 +++-
> > >  1 file changed, 3 insertions(+), 1 deletion(-)
> > >
> > > diff --git a/fs/overlayfs/copy_up.c b/fs/overlayfs/copy_up.c
> > > index c147ad155b79..6195e5d47174 100644
> > > --- a/fs/overlayfs/copy_up.c
> > > +++ b/fs/overlayfs/copy_up.c
> > > @@ -732,8 +732,10 @@ static const struct cred *ovl_prepare_copy_up_cr=
eds(struct dentry *dentry)
> > >         int err;
> > >
> > >         err =3D security_inode_copy_up(dentry, &copy_up_cred);
> > > -       if (err < 0)
> > > +       if (err < 0) {
> > > +               put_cred(copy_up_cred);
> > >                 return ERR_PTR(err);
> > > +       }
> > >
> > >         if (!copy_up_cred)
> > >                 return NULL;
> > >
> > > base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
> >
> > Hi Anton,
> >
> > A fix is already staged, by the LSM maintainer:
> >
> > https://lore.kernel.org/linux-fsdevel/7695c09e696343176f9d1e1c3a3f4105@=
paul-moore.com/
>
> Great, thanks!

FYI, it's in Linus' tree as of December 1st.

--=20
paul-moore.com
