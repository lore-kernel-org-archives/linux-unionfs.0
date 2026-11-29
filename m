Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795987854;
	b=TxkC9kaYVTIAHJ981LlfYqNJI7crzWVZyaZMyil5zBDwl72PgPjogVypVUxyOA51EZJw
	 IbjFStSRAuqs38bvyc+CEiyVaVCtRtTOGlT+oxWn54k9grmBpcyNY6WwaEnoz1ywKy4wT
	 GfTOT4L8qWkYl8yEaev/PzNVnOBQPIk9dj2WWMegld/uLNxQ2m9GXBg405e+CWEsNYJYK
	 uQ5NdruPpzkrSL173yc+A69lfwqqlLjTfM436vEg/02I3A0J7+iyXtY54r+sx9vJUjClr
	 mwZW76532Kg2CuvxjckYqhXDhJ5FDCpizVTqe1GxTW+33r3udfAZqZpvzR+feOmB14Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795987854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hvoSkRojHmMszE+cOa6f9Lb8W6I395J646Nv9o6Akew=;
	b=5JnFRO1XG25rllyn+FkeLvFnEwhux3Qq6O08xYk5cO35Z6+XhBRISKaUZP/0HjUxpjjU
	 0K8NH6m2MYhFME7kB1lFxTVMf2FGjM1jDNK9ZuYfont02+FUFGws5OeQRKUPHjgC3CApP
	 T/bg50cS7DRrBo0WbqUvETHm8IaSFF3PShu+lBJ78U3qZQtRT7XfK6ziir8iNnex7pkji
	 c0EEOyhVR6qqI/qAo/rtVxLMbVGuCnVSLNfyfYYZArvNqyKrGiw84NPRB2beX8B0USjZJ
	 bMPmaF7KrI/rPkk0W5yC3i42hr+mz6tbgCJcHS0LxmPXejBKaHkWd0YWRlQuoyF9cHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="RJf/lVVI";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A21B606A32C
	for <linux-unionfs@vger.kernel.org>; Sun, 29 Nov 2026 21:30:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A21B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RJf/lVVI
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so12968520a12.3
        for <linux-unionfs@vger.kernel.org>; Sun, 29 Nov 2026 13:30:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795987853; cv=none;
        d=google.com; s=arc-20260327;
        b=k+UvIYAbOwH5um+02V5+Zr/QbdGWVWkc6hSZFgV9EDx9GRsKZg3P2Mx+7rQkiU8IIF
         GjYDGdcaATfK4xtIVdR2fF0VCrIhfzbxjNvQH5drOWoP0HhSYt/g4P5mziHTVxqzTPP3
         lBN/qs+vKGc9GDUtLQO4qAxnIGP22zQiWaAq1K8D5ztvwcTfySntuhZDuM1UAdVYGoo3
         E6d3FuayEhpXgvDsie35a0AUC483DkKt9CT5yxCY0C5hXpmewV62oN18Va5eE5bSj5cd
         0xi+voZSqcZ8iAypdaIZiS/ai6GGlnHXg6wOSJevq4okhtvChgNLsWU9wroudFJIe7EF
         Pcfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hvoSkRojHmMszE+cOa6f9Lb8W6I395J646Nv9o6Akew=;
        fh=xb70KgIl+8qo2aRZd4O/tw7wnh3EZSuICnB2ru+saKo=;
        b=F0+X2qgTBhuDl6J2xjrAsLgkW9gWD0TLzh+mAP451fRI/hLPNpieomUKjkBzZZMOnz
         X2D6D0uoQ6DXXGHSV0R2aYQjpj2o1pePxm9T1ToK1LVszGMetPwKcNeSZxr+tU67D6rN
         W3nN6qKHt+L8SuEwPam5XHBfLyaxpViNkMbSBmRX1KIfKVVkmuCtUnfent2WmzbzvWM+
         UPu6W7mMfsyPrCYBH4F/1e0qwtO1N6N0h4s6JjYKj3hZt+dYtzzkzHCoSws0ZtOXiHNH
         g6EpiD7B2CkyhJCV06yo/gnUzD3oQCelll0cHZaA2VpSIxwreDo8cOR3V8ZLCoOlWlZT
         47YQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795987853; x=1796592653; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hvoSkRojHmMszE+cOa6f9Lb8W6I395J646Nv9o6Akew=;
        b=RJf/lVVIaZt1ITw+HOG6xP/4jE7uADa3lXjsIgVCVwpsZI0E38uEeou4Yp2i2cg8BW
         vhd7+1we861aLz+lFM34CCyMW2o7quFGlYJ0aenGl6YVm1va6rLYiqVuk+Mp3nJhAKpV
         MDOdt+f1sDr+duSaAeB+ZRqPqSFfTvIY7P1DOpvdgSK0huJyjO1x+yp4fqnol6XUISAG
         wMobSSfiBmyNh/DpGk6E9xzgl04rg9z/lrZMoc388v+NpQubG2yJiJaiTtnuA2Wf2iLN
         SMbN10MmvM89u4ws6MbkX9yC0R81m8y0pFnM2CbpUC6n3+q6t0x4elZgNxwYbIddlK5s
         q+QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795987853; x=1796592653;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hvoSkRojHmMszE+cOa6f9Lb8W6I395J646Nv9o6Akew=;
        b=fsQD9kGbOOpKd8pwiUFD+VTsVAKs0IvAbzF0yZhMHBY13Dub/HepL4OdMqVJDPDG6s
         stf8pnt2FMjdymAZn3jVeH2FLPvBEgvOzI/m9vVwZAOb0Y3TeTZ88Bx205UQkZW4pyos
         t0OYwRYFEBqp3wog6zOEWSx6YBJvGwRn6927f//PSdkD1W8nR4LajoZHySYqwfPKOJ3g
         HLMOAiAs5VAIM+Qlw7/04xntsv4vVeywRXqIo2WtJh1w3fG2Tpq/WWIgfXq2WQeeBqAQ
         tBJeIJ2f3eOfCpsX+eoF/xXZ4vcPfOz8B+U9JuHHOYakL2tk6ZJwqjvdZAcyGpQhSbzw
         jg7A==
X-Forwarded-Encrypted: i=1; AL+hErGFKPv0ektJlUkLTnpH/y1E/nvSo5KTThXfhouXrYv6Ytj8+6Z7oo62BxsU8xsn8Vfnis+ED2lPOg6a9ZoA@vger.kernel.org
X-Gm-Message-State: APuU4Z8Fq2yqqGxAM2USFps9wCNTmV7rk72H7vOH7H0ammtY6y3iexlt
	P7vvG1i3BepEATbgHLcIVz4Ulq96ybvctd811c58Xb66c0/ZI5dHiuy0w4nwSZtpkaZpXH/Erqh
	d/Jx9bZtC2inIi++W7FgVZxZSsu36lMI=
X-Gm-Gg: AZFdTZcgVzmd21frqXQIh3K1rJhn0v1s1JeGQJMGI8yyRAWqmWUH0zkLaGj7edc+36D
	K5oR70DopAGTWh9IjuhJQQ+3O3Tpbr7fnrwmVg/tJzDeyagz5AhyJcjmt6ssQuV1OiGY0TecsYR
	zOWA91BlOfa4dPO3C/2mOnBxEReobMjqMYvBBgdQGHTufXkrm8/g3UMlmBP1dPfSsxZ37V+E0FU
	IKMh9wYX6aBw2HvKkYZPmWflV2Fxls31GglRbMDICMJn4UUzEVyXpW4rJd93GN79vKYqR/tbC3q
	XkyMe5gFUGeRYHuXpSmYcUhyV3qdrhst/ANHffrVnTah6fwyogJ1TG8U0c4/eaRiMSSRu7bqJqh
	Q/IR6/Tz/a/FUx6xDrHdDBBKuMA4O6FW8jZ2X6PAJPkn6vocVKxxkOG5n6OTk5cf5Gqc2DA==
X-Received: by 2002:a05:6402:1ec9:b0:6bb:d5a2:721 with SMTP id
 4fb4d7f45d1cf-6bbd5a20917mr1828612a12.5.1795987852496; Sun, 29 Nov 2026
 13:30:52 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-4-koray.fra@gmail.com>
 <CAOQ4uxhizfmELpBDVN2d8J_yABXTrvZEAAVPatixVj99cH_LMQ@mail.gmail.com> <DN7WI1DL7U19.G3OYMUYQGEL0@gmail.com>
In-Reply-To: <DN7WI1DL7U19.G3OYMUYQGEL0@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 29 Nov 2026 22:30:41 +0100
X-Gm-Features: Aa3M54rtRnrAm8FjaX0AtohOiw4mb6SyNC4NvlgBEcoj1E23NDOyvlu-womVzfc
Message-ID: <CAOQ4uxhZSebgF1NBBtPg4UXZeUNOeaN3ORzxyyzbx=BnX-sryA@mail.gmail.com>
Subject: Re: [PATCH v3 3/5] vfs: add COMPR/ENCRYPT xflags from FS_COMPR_FL/FS_ENCRYPT_FL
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

On Sun, Nov 29, 2026 at 7:20=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Sun Nov 29, 2026 at 11:11 AM CET, Amir Goldstein wrote:
> > On Sun, Nov 29, 2026 at 3:43=E2=80=AFAM koraynilay <koray.fra@gmail.com=
> wrote:
> >>
> >
> > "vfs: add COMPR/ENCRYPT xflags from FS_COMPR_FL/FS_ENCRYPT_FL"
> >
> > This is not the best description of this change.
> >
> > A better description would be
> >
> > "vfs: advertise COMPR/ENCRYPT xflags in file_getattr()"
> >
> > Which is exactly the behavior change that I asked you to spell out.
> > You spelled it out in the cover letter, but not here.
>
> Hmm ok yeah now I understand what you mean.
> I should make the commit more about "let userspace know we have these
> too" instead of just a "add missing flags".
>
> > The commit message should also mention FS_IOC_FSGETXATTR
> > but for brevity the subject above is enough.
>
> what about this?
>
> "vfs: fileattr: advertise COMPR/ENCRYPT xflags on get"
>
> and the masks patch could become:
>
> "vfs: fileattr: add xflags masks to internal and user API"
>

I see no reason to go there

"fs: advertise COMPR/ENCRYPT xflags in file_getattr()"

is better because it names the actual syscall name.

fs: is more standard practice than vfs: in this code base.

fs: add xflags masks to fileattr API

is just fine as a subject IMO.

> > The commit message should also mention FS_IOC_FSGETXATTR
> (And I'll add this to the description)
>
> >> Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT to be used in the vfs
> >> _masks API upgrade for fs/ntfs ([1] and newer versions).
> >>
> >> Following the FS_XFLAG_CASEFOLD example, put FS_XFLAG_COMPR in
> >> FS_XFLAG_RDONLY_MASK but not in FS_XFLAG_COMMON, since it's read-write
> >> for some filesystems and read-only for others, to avoid breaking
> >> existing filesystems.
> >
> > This sentence is very hard to understand, because it is missing some
> > important information.
> > The CASEFOLD flag (and now COMPR) is only read-write via the legacy
> > SETFLAGS ioctl and read-only via the xflag apis.
> > Also in your documentation patch, you list them as RO/RW which does not
> > fully convey this meaning.
> > Don't forget why you started this patch set - BTIME is also going to be=
 RO
> > on some fs and RW on others, but in a very different category than thos=
e two.
> >
> >>
> >> Following the FS_XFLAG_VERITY example, put FS_XFLAG_ENCRYPT in
> >> FS_XFLAG_RDONLY_MASK and in FS_XFLAG_COMMON, since it's read-only for
> >> all filesystems.
> >
> > ... in all the uapi flavors.
>
> Hmm, yes, but I should mention both "uapi flavors" and "filesystems",
> since casefold can be toggled only with SETFLAGS, but not on all
> filesystems, while saying that ENCRYPT is read-only for all uapi
> flavours doesn't mean that no filesystems supports setting it (well, in
> this case that's true, but in general there could be a filesystem that
> decides to expose a FS-specific ioctl to enable/disable
> FS_XFLAG_ENCRYPT and that reports FS_XFLAG_ENCRYPT in fileattr_get).
>
> Anyway, I'll change the message to be more easily readable and mention
> these cases.
>

Just try to keep it minimal but also accurate.

The fact that ENCRYPT is settable via another API is very much
non interesting for this context, so just need to find a phrasing that
is not incorrect but also conveys the rules about when it is ok to
put a flag in the common mask.

Thanks,
Amir.
