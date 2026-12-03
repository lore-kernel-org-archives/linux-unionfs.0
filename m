Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796310759;
	b=uZQ52yW6Y1lDVRaEMoZ9/cEAa9/iFkwNe3nBTB+EnHG7fELHJA0OFvuChS7uDLLZNgB/
	 qF+ZJoVKTnouJXcVwRwJULWHKoIHRhRw9Lz6F0vyG0MKwVoqXudLJoXkKkZZA8tLlkpgI
	 JAJA2pH0c2t7sWzzdU1L1OgDpZOw5xgfN6lT9PlXuj7NXwscdIDBDIgmWXDVrNxdTHS6M
	 AByxtNnLrOMeLyEZb6Iwcl1HmWNnExjq0FZl1RucyjCL7DvZD8FQzIQcwVG8hXvjbvSqu
	 g5brL+cmsgOEMoxcUG3HR9TLOTDYWbJjjLZs0uCbvqXPYuxvIG+kqXVbgOgSGL2twEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8TWHK6vo9CY2t5+S/KMpO/AAwvlpmtPdTQL5Owaf7E0=;
	b=2aqQTCqOrVoxNEkqH98fa9rRn52cAGGKo+mSrimfnu/sLA7w+L4pI9cBO37n/HTJAte8
	 6puGszHk/svPjn7Sa3aVDm+fKRWab1ws4rrIpyikjJZaQjJCRX8nH/KrswBH+C8zi5BHx
	 yPccEueBzHagItbLAwFkyOQ5WRTdsENijfDMp90BJr1lusifqenhgSsEBMZ4IJnson9/G
	 g1c6Ug6fmagYIyRgm7cGNX7EK0Gmo8s7ShO45e8E0c4gZNjCQ86S0upkZ4h6nofy8Z2wG
	 9jeLKNWltHJPTusr/XE4he7QSv8XdvS8YqR/UIsi6bWkorcWqVDohLS22n1GveGYhcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ANKMYLEY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 600CB606A32D
	for <linux-unionfs@vger.kernel.org>; Thu,  3 Dec 2026 15:12:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 600CB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ANKMYLEY
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b360828905so135946217b3.2
        for <linux-unionfs@vger.kernel.org>; Thu, 03 Dec 2026 07:12:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796310758; cv=none;
        d=google.com; s=arc-20260327;
        b=DDytqm1Gj66CnjGF+2eyPuFay1o/yBSpUYb0a3T1USmUMMb0AZVwjK0AL6Gybzo8x0
         YolhejE0vRYh3MDzKUdiorgaWxcC5jMVCfv4iMTm5Hgq/5gqgjf6ejpqNcYYk6zhON0h
         F+B80y1dePCoueqbSr7Voe88WBFGzR95izJnb5DmcVD6J4BkEfeBUBkRWOcF3kzcec8Z
         ZtXp1aMLC/7B9Gw3TAcGrrrweSm2spzm89U2qxSCGU8zkTLHa/RHYSG/CK1vI9ZfRFqY
         4Y2Ar25XwbVa+ObqwqR3xGNF0j5YNs4G4cRGgRaT9J8HVl/fujjZlRau4OAsXPqawIRN
         QMTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8TWHK6vo9CY2t5+S/KMpO/AAwvlpmtPdTQL5Owaf7E0=;
        fh=WT83yBWSLYTHku032vuS5/mMUf73qZSrWhKOa3qFbeM=;
        b=bpD+OQBlJm5AzJ9pR26VDYAl0F7Nrkry4OH9uzWfZw6wE7an8alxVova0mijYh6jCw
         pncS/vuK5jAqA+/92PFtOJobNOZyiu9RUIBQd+81IBD+AF/nA1ydO/S8A1tOmliHOuWb
         ewNqNe6dno7HAbxHXkSHLn9AKdJ8jTii3TgPkJxdmqP3RVHvspXcEW9pRccJMWhllPWT
         ofuMG2U+VusjdY0h/sv8Tkd6REl/qK1uULsLJpAvYllzkepwSeBPKysDYgXjnAFWE4m3
         lrieu9byBJ4VznBm0kMLjXY92KaFnRIKj/txiNVn/7Kw6LJdu5XeW15oYGRebD4W1OKY
         ywDw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796310758; x=1796915558; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8TWHK6vo9CY2t5+S/KMpO/AAwvlpmtPdTQL5Owaf7E0=;
        b=ANKMYLEYj8doMHtTjpkPosNTROgn9oZf/Cv/RmFWNIg1sVLCb3SluFLukdD5O49AMM
         hXzrH+/n3VHPmZdD8biggIEMz5XELiqMDA407GL7rBnkV6J3syCWWEPvtE6qQACFrei2
         Wh2CRWQtXc1AczMwkUrsIOCwk9gJB1/V4pblUt58rmTJXJnXJXpsS8b8adv01r4wG7R8
         WWqkWLa9x+093pyX72DIcO5oHQyUEDu8J4sZI6cOjBpPeOFkfa2OWE2eFa9lgsTjMlAQ
         iF+dlSm66matRt34B+V9GG4ufpZx38QGNUhWvZAX+mQrIp05uDsXPjcQ6VaLs6BwwwIt
         AJGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310758; x=1796915558;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8TWHK6vo9CY2t5+S/KMpO/AAwvlpmtPdTQL5Owaf7E0=;
        b=lKsxEAWEwa2HMGzJWS6dF48tAlKnpxN9r4g6xUgacuZyxNIotYOXWDni6PiCFb4uvS
         sMVyvmLt8+EHf4CLPj5MF4ty5l0OrKG/0EFCWwBurjQxuGF4czuaywZDomMDtZCemi0j
         FjEIDWJ9aQv4fODexQTnC6+eF3Hsa051ZKdUD0aZBAFIyY7VtA1MMvxOrZJ/X+OsMy2l
         lyi3cAiuTn7jxph4HSxHRs4RAqC4vOJDoHIQYJgjk92TPY9XMO9PFUh7QvWOPdK7v2Za
         Mul3Y3/0Pm86ni4uz20GF+KsbOPkqc2LSmKtAC+yyHqTGxXkOaxXFge/hTSJcC+pqkvW
         kYpA==
X-Forwarded-Encrypted: i=1; AL+hErEqBdA2uewQvyXp9FcF9f3FGeaIH4pYgzYoRV9V1tXAPMOXn/URLRoxNaetft6knJ15iBv5cuneayHyfZAE@vger.kernel.org
X-Gm-Message-State: APuU4Z+MWUSrg4+F7l5uw62Un8hJ8EPVeVNyuenBgjJY5EyNj+/XC6gg
	7h1JIg/K/6wezBd7WxRWWEOOTuRZJaClisd2LkYXyWT0AXvyu1cxJLRUwZubdv7+kXOr86Fi7K+
	MHzmVONKDyiAu0DaztcCu3o9tqySAQC0=
X-Gm-Gg: AZFdTZdzc12ZRLUrcGJLrKC7QbKXhSbJxOD5lx36ExRL1ntA1NGUXNuxXi7P3Z5VI5n
	gt9C7x1uGIQg7XtX1wSGZeQzTti45glr3E3YnsmyuL1TO+Kg+LB2b/GLaGpkR2My7XujVZTpbl3
	agnclvzDcm4Oq3NB1zhctllGoMrwhPslQhVj/VEnDyqhrrzhIuRDDXr8RAxbPqyfUtTl21iDR/r
	/fpoZmXuSyXZcYJBlAj+1xb+HuyXBJTkdS7fCWqrd8W2cJ+1lqbcm+Gb2CnfOtAxKGiba23z6RM
	dP1mqMqM8SrPpbrBnFgUeB34D/F0/BF/bD93dLeEXqVkPSy3PUPm+iG7Z5GiDuTj9Ol1AlmTpC2
	W/BUqUA7gbjBkgXpkeIfqd0n5pNiesNIpzPgwzQ==
X-Received: by 2002:a05:690c:3693:b0:8b3:1324:a74c with SMTP id
 00721157ae682-8b52047d8dcmr158988417b3.53.1796310758469; Thu, 03 Dec 2026
 07:12:38 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203104244.1015716-1-a.s.protopopov@gmail.com> <CAOQ4uxiK4fFWXXjfT00HKX2Ew+ns=MxT8jKGVYwnhz--M-ZFtg@mail.gmail.com>
In-Reply-To: <CAOQ4uxiK4fFWXXjfT00HKX2Ew+ns=MxT8jKGVYwnhz--M-ZFtg@mail.gmail.com>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Thu, 3 Dec 2026 16:12:26 +0100
X-Gm-Features: Aa3M54rdK5oB-wRg5ebqYSquVREpQP-X8zITlrxF3Gp9dbSivxlM5HMnpeB-9T0
Message-ID: <CAGn_itxFkmKYsg3iCti5KkO7f2Mz3DXS0VUQN9Q8nmmbEHAMyA@mail.gmail.com>
Subject: Re: [PATCH] ovl: put the copy-up credentials when the copy_up hook fails
To: Amir Goldstein <amir73il@gmail.com>
Cc: Miklos Szeredi <miklos@szeredi.hu>, Christian Brauner <brauner@kernel.org>, 
	Paul Moore <paul@paul-moore.com>, Stephen Smalley <stephen.smalley.work@gmail.com>, 
	Vivek Goyal <vgoyal@redhat.com>, linux-unionfs@vger.kernel.org, 
	linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 4:05=E2=80=AFPM Amir Goldstein <amir73il@gmail.com> =
wrote:
>
> On Thu, Dec 3, 2026 at 11:31=E2=80=AFAM Anton Protopopov
> <a.s.protopopov@gmail.com> wrote:
> >
> > The security_inode_copy_up() function calls the inode_copy_up hook of
> > every LSM in turn and stops at the first error. SELinux and Smack
> > allocate new credentials with prepare_creds() and return them in
> > *new. If an LSM which runs after them fails the hook, for example a
> > BPF LSM program which denies the copy-up, ovl_prepare_copy_up_creds()
> > returns the error and the credentials leak. Nobody puts them: the
> > cleanup of the copy_up_creds class skips error pointers.
> >
> > Put the credentials before returning the error. put_cred() accepts
> > NULL, so this is also right when no LSM allocated them.
> >
> > Fixes: d8ad8b496184 ("security, overlayfs: provide copy up security hoo=
k for unioned files")
> > Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
> > ---
> >  fs/overlayfs/copy_up.c | 4 +++-
> >  1 file changed, 3 insertions(+), 1 deletion(-)
> >
> > diff --git a/fs/overlayfs/copy_up.c b/fs/overlayfs/copy_up.c
> > index c147ad155b79..6195e5d47174 100644
> > --- a/fs/overlayfs/copy_up.c
> > +++ b/fs/overlayfs/copy_up.c
> > @@ -732,8 +732,10 @@ static const struct cred *ovl_prepare_copy_up_cred=
s(struct dentry *dentry)
> >         int err;
> >
> >         err =3D security_inode_copy_up(dentry, &copy_up_cred);
> > -       if (err < 0)
> > +       if (err < 0) {
> > +               put_cred(copy_up_cred);
> >                 return ERR_PTR(err);
> > +       }
> >
> >         if (!copy_up_cred)
> >                 return NULL;
> >
> > base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
>
> Hi Anton,
>
> A fix is already staged, by the LSM maintainer:
>
> https://lore.kernel.org/linux-fsdevel/7695c09e696343176f9d1e1c3a3f4105@pa=
ul-moore.com/

Great, thanks!

> Thanks,
> Amir.
