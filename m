Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796079294;
	b=BWVJ1VtFOfzFEha/CxfQAGbJTtG1HPOUMWA//4A9vgxqq8rVkCvLLdR+DpFPAmTuAUdz
	 fIe5R3FKRuvUxrlMjTawJttmMeYYpxAR59B+tjIfZ3OV1xE+YwnJCOnML7itM30vArJ3i
	 NI0EmhWxZAb14JBpYOt9zHP/PzOoZZYE8EYjpbSfUFCLcc2bZ5L3+8pgtalCBeJrJVEVl
	 f+IT0S2o1WGJ32Z9VKhFxLGNsKYRCtZ1CDKdVCdvdZChruRxNj9OCvpPNP9Pe/R7sL8So
	 BjemwiZZWC6Gle53gWFiE7sZZswwxeiIMZew8Pjpp4TVKCZPqfELSadzT0e7WuSObLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+RNhlpJ3v5I+8Z5qhCzq1ftfRUjeuXtI2ev59YIQhG8=;
	b=gTQFF3EuOPA6muPzNfSmKNtPkVs9OlqXdylcGcSD27lpwWrpW9aobWSaLCqL/TzyyYX2
	 CMamqsqCRRKvphKDXBoEkM61f35Pqa20WJ+PN2vZoIVn4Vd89l0qUCdS/itBxvoT3uDWH
	 +iLNG/sJkD4/r6bOWFT1tdCDvskTlJMLPBi4SPzpDGIO0gHbxfG8j3yTb3kXTX2iK2KLo
	 JuYzBkQhPy11SHJvtUJmIRzo1mu0J6p1Q8Ga1FXEkZK/U92rGWNQfST2LH/cyna59nLQF
	 O654qp+R2YP5XC0cL2DZZxXbRIWRbltZP3kW+nNdFIub+B+BWy2ocDvf8Bfktk8qbBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GmBbB3HJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B58D8606A680
	for <linux-unionfs@vger.kernel.org>; Mon, 30 Nov 2026 22:54:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B58D8606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GmBbB3HJ
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so14154090a12.2
        for <linux-unionfs@vger.kernel.org>; Mon, 30 Nov 2026 14:54:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796079292; cv=none;
        d=google.com; s=arc-20260327;
        b=FLOEIqa6Rm9hOZQP1ZDbQoR4/7GnaPhl3iz6dkaawYk45PSF+fHq7ww4iybESyGJvp
         kbLoOFMa+Cfi9KBVY/yDZ+S9huKDCsFGhs/NUv00ExC550X1SP/KNQS7+bsfE8AOjyit
         FHzQGQmuq7hQHVerBMsDXWERm6W2HleD4SxyAIc7mh6in2Yv8zfduDB9JO7SiCOe9Ck3
         g9+sRyVM4GY40LVtfNx/CXCNA+H6IrIEyD/BhwQ9X7Av56U+O84iz6/eaB9mc7uLq/Ij
         SaBPUJoqI/OyxrbDwRu2fRs+SE8EZl4Z8GgglJ8YYmMMrA9K3XERKg6Md0ztBDWt9wj9
         rA/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+RNhlpJ3v5I+8Z5qhCzq1ftfRUjeuXtI2ev59YIQhG8=;
        fh=iotS9VETVmD2Msmbe9oJrdW42IAkaqpUuUKQloJ9Hig=;
        b=hWm5ENQ90aHtMCynmv/aQqV7pdZs4JXJPmtdSd0/zIucayPzrsNDWVyIotCervvnR1
         yriS6txp6he9pFuXygXfuXkTg0n5eRb4KDNvDxnX5/yUC7ZKiCl1PPIVgFjjBhe8YC/j
         w8DoTShw6sTmerP8Qufj4wMfcbcxpVmGc+SWdeV5aJQfCzJ4IEJp05ONUJmf7o+rUNv1
         YJy6NY20S2uoCZK12+Z2MGUTXLJcCwEvQgEMrtQ5tisvhDdIlxsoXgaKMo65IhhcZ332
         Btk3Oln4DFlAfjgTLTrrIJ+wA+8AkHl7/yhSnDqNW3EmqVV4pWmkWJkJgtpdUpMP+CZx
         Vx7g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796079292; x=1796684092; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+RNhlpJ3v5I+8Z5qhCzq1ftfRUjeuXtI2ev59YIQhG8=;
        b=GmBbB3HJMRVwA6lfhef6qNXeaK5NmcsCkqdCMkKW0rOCrfQRSXqKfPbmOX8jzTYh6a
         f0yAL8w+D+pmF8nBh5jNO442VZquBvL317turi5ectpyFRyDhHcTq+ZE/ig2OUhDp30m
         tKtaJzHLZ3bBQwgzulGhxT8l2j8+lM0hJdWbTpE1Fe2sHXqGWHmjRZSHB/sW+syXXilT
         nM5oHiiavlIvxqtwhI+iqJfUxLRaUPu/gosDUuxPFWl/qesG/1dUspNL+EdTjn/3bC/g
         F1p1dTnihw2hIJfRztanZGHdY3u1od0iUirNfko6aKVJE0xlLlwi1AId16ctfFfq1vV4
         sKDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079292; x=1796684092;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+RNhlpJ3v5I+8Z5qhCzq1ftfRUjeuXtI2ev59YIQhG8=;
        b=yYr4JFPOWCfPQ0LzsfCIY4nNrDwb7LH6KA4Wicl2qc4Ow2L7seXyQ6n3a5GP0z2SNq
         YEEcDQv0/xQbjuH/OQ9Fbu7PKJwcYZzFGsVviHHTpRrPCKTm73U7SIBmmXmFDVyPxaq6
         q8EyTJkS0ljgCYzIIYZgbwIjBmHwehLuwtH7Gq3az+GgcWSevoE4j2mUdJAkKProNJE8
         banzurY2ZUYXXPxQb5w7DlQIrF0i3YWMmxW67RJuDL/3BTUrgTWB0vW/i5g5cutacHit
         BIGSX1zKgpBPl8Hr4tuUM6tHO+Wv1NtaxnTLz2d05jzMVDAignubOTLqzuqg/1T1Jbd2
         2m8A==
X-Forwarded-Encrypted: i=1; AL+hErGWVYL+LQk3z1zeFn0su7qsThMjZzO2bHq9iC/jqVM7/zivSGKJLi8De6e9AWT+YfRVACzuJnOP/LNEtHEQ@vger.kernel.org
X-Gm-Message-State: APuU4Z/U3ozs7M4foIAP5drce8AJI9Wir+xhZIS9FLhV8k/22ArSsoal
	xIc0xYWXpYewcjvArFFf39GKN5wKqyfv7qgGOhfWv5JXGlI9bOVFCprCQOc/beHhLE67Xy+vXYm
	eaCgMg3ExUji/3aVvEjlcmMF3HgYjHhw=
X-Gm-Gg: AZFdTZdF02xeqxm1TBszJWGq0m3+htsMgvT3WvmAeCScJjc+ih8reJqmMP0BLFQTKlQ
	RJa+pnSJhdpTY/CHItJxhpGzaD+OV5rqalpN1xj//FtKBAoXKz9t49WH5pxk7PK3zHhkt31l9/S
	cNa8aJjKcTfSaBQo1v2lMNwPjmYzXyRXiHov0xMuWkyCjuSnOYDiH5VqxdkstipSNk5uZ3SSsns
	OIWcF1JUNHrjWQCBJY+TgllBq6i9z4lTsVhQRu5KR0yJRx1YLd0nLGOJ4YLsyt6eC2shHCF91Kc
	q7h/X656yEgJKXsuDH8tH57DyNsaDpeh6tCtulw5o3GpYOEvLrUEMK3H+L8WMtq28Vvtdi4MMAA
	J2lA6/CETrfmYeq/XkbS6ekf8yO05shkL6V0FfkDucGaGS7GuRZLlcNvB4CtsoLi2bBNkzis=
X-Received: by 2002:a05:6402:51cd:b0:6ba:447c:5b72 with SMTP id
 4fb4d7f45d1cf-6ba447c66f8mr27050251a12.38.1796079291793; Mon, 30 Nov 2026
 14:54:51 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-3-koray.fra@gmail.com>
 <CAOQ4uxi_c-8Yu=X2xGow-Z0pnT0z5Qg6ioGg+hJtiz+jVakG8Q@mail.gmail.com>
 <DN80U8EGA94O.3CSQDV5GXEV75@gmail.com> <CAOQ4uxhb3bfsctKMtNZMEx35ofBw6rzsLP8SiX27TroscuQeTw@mail.gmail.com>
 <DN8I9NR5BOCA.2HY15ESL5G31P@gmail.com> <DN8IDPJTPASJ.26LBOB3ISEKXT@gmail.com>
 <CAOQ4uxjaUDL3psCOP0Lekrr-RoLL1j3g15OZNUWPaZ0EAo_YbQ@mail.gmail.com>
 <DN8PW80456E4.2VGKHJYNQRGJX@gmail.com> <CAOQ4uxg-WYz6zu8LZbVrgBfS7rJx0hMeX9tZkLQ=WnYznjfOkA@mail.gmail.com>
 <DN8V29K4KGG4.DIS2Z9VGT34B@gmail.com>
In-Reply-To: <DN8V29K4KGG4.DIS2Z9VGT34B@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Mon, 30 Nov 2026 23:54:40 +0100
X-Gm-Features: Aa3M54ptkYMJdJjIm30oaJNzEmSQOQChD3fCf7mzObyQ4OaqWkETs615wRWFFD0
Message-ID: <CAOQ4uxjjRWmUuSVP8fx3H+=QBY_x789eXBg1N8EotJF8_V-dSQ@mail.gmail.com>
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 10:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
>
...

> > This is exactly what I was looking for.
> > PROJID is only singled out in one place (here) when defining the macro
> > and a comment above the macro explains why.
> > From this point on the macro describes a trait, which has a very clear
> > meaning, without mentioning any specific flag.
> >
> > Good job, bot ;)
>
> Yes, though, when trying to change the current code to use it, I'm not
> liking the name too much, since it seems like it's a subset of
> FS_XFLAGS_FSXATTR_MASK, while it's actually not, since
> FS_XFLAGS_FSXATTR_MASK does not include PROJID.
>

IDK, you can try _[GS]ET_MASK
it's a more accurate description.

> >> Also, could we change FS_XFLAGS_FSXATTR_MASK to FS_XFLAGS_FSXATTR? (an=
d
> >> so also FS_XFLAGS_FSXATTR_RW)
> >
> > This reduces readability considerably IMO.
> > There needs to be a clear separation between the
> > flag macros and the flag collection macros (traits if you will).
>
> Hmm, fair, I proposed this change because the names are getting a bit
> long and formatting the code is harder, also they have FLAG*S* that can
> indicate it's a collection, but that's easily missable (and indeed, I
> can never remember if it's FS_XFLAG_MASK or FS_XFLAGS_MASK, one more
> reason removing the _MASK may be beneficial, at least to me lol).
>
> >> And I'd also change FS_FILE_ATTR_XFLAGS_MASK to maybe only
> >> FS_FILE_ATTR_MASK, so it's not too long.
> >
> > Losing the FS_XFLAGS_ prefix is not good IMO.
> > I did want to offer a change to FS_XFLAGS_FILEATTR_MASK
> > to be consistent with the rest of the collection/trait macros.
>
> Hmm, right, FS_XFLAGS_FILEATTR_MASK does indeed look better, though it
> is getting a bit hard to distinguish between them when they have such a
> long prefix.
>
> FS_*_FL are easier to read.
> Actually, could we maybe do something like FSX_ as prefix, if the FS_
> prefix is not that important?

It's not that important, but..

>
> FSX_IMMUTABLE

This is in the uapi and changing them in kernel will be a lot of churn

> FSX_PROJID
>
> FSX_RDONLY_MASK
> FSX_FSXATTR_MASK
> FSX_FILEATTR_MASK

Those are fine by me

>
> or if FS_ is important:
>
> FS_FSX_IMMUTABLE
> FS_FSX_PROJID

Those not for same reason

>
> FS_FSX_RDONLY_MASK
> FS_FSX_FSXATTR_MASK
> FS_FSX_FILEATTR_MASK

Those fine

>
> or maybe?
>
> FS_XFL_IMMUTABLE
> FS_XFL_PROJID
>
> FS_XFL_RDONLY_MASK
> FS_XFL_FSXATTR_MASK
> FS_XFL_FILEATTR_MASK

Those are worse than all of the above IMO

>
> or something else that is shorter, idk.
>
> >>
> >> And at this point, we should consider all _MASKs to be frozen and only
> >> expand FS_FILE_ATTR_MASK, with the exception of converterd FS_*_FL
> >> flags.
> >
> > This is something that we can definitely document as a guideline -
> > use the latest v1 syscall uapi for new flags, with the exception of
> > xflags for existing FS_*_FL flags.
>
> Yes.
>
> > However, a filesystem can only report a new flag after it has opted int=
o
> > masks,
>
> Report as RW or as RO?
>
> Since for RO reporting it doesn't need to, it just needs to do that for
> get (and actually, only for the wanted xflag, it probably doesn't even
> need to report all its xflags in rw/ro masks apart from e.g. MAYSHARE...
> or maybe not even in the masks, since on the set path vfs treats it as a
> "legacy RMW"/VER0 filesystem).
>

Whatever guideline you write - if it makes sense its good,

> > so if a new flag requires converting many filesystems,
> > it may not be realistic to maintain the freeze rule.
> >
> > Hopefully, the work on the may-share flag came just at the right time
> > to allow for the ro_mask exception, so observing the guideline for
> > new read-only flags seems doable.
>
> Yes, MAYSHARE for testing read-only, BTIME for testing read-write (and
> read-only).
>
> >
> >>
> >> so:
> >>
> >> FS_XFLAGS_FSXATTR would have the ones that are in right now + all new
> >> FS_*_FL converted ones (same for RDONLY and COMMON, etc)
> >>
> >> FS_FILE_ATTR_MASK would have all FS_XFLAGS_FSXATTR + all new ones
> >> (MAYSHARE, BTIME, ...).
> >>
> >
> > Yes, it sounds like we are converging :)
>
> Yes, though that has been my thinking since the first time I wrote
> "FS_FILE_ATTR_MASK" for the ptime patch :D
>

Yeh this is a tough one
and this is before the patch set got review from a wider audience...
I praise your perseverance.


> >> > Isn't PROJID in FS_XFLAGS_FILE_ATTR_MASK, but not in
> >> > FS_XFLAGS_FSXATTR_MASK?
> >> > Is there more to it than that?
> >>
> >> Currently it's set like this, and there shouldn't be anything more to
> >> it.
> >>
> >
> > Nice. Looking forward to v4.
> > I hope I have some time to rest before, but probably not :)
>
> I should take >=3D 1 breaks too instead of working on this when I'm not
> doing other stuff, but I already know I won't :)
>

Maybe if there is AI outage you can rest :D

Thanks,
Amir.
