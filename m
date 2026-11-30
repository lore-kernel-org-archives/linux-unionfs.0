Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796052308;
	b=cUJ5jmPh+fo1vg0ZycevOJ+1os6SGL0vSDVzmfJ1KCcPOOHPDdmFhEdz/swYOizkoBcC
	 mFZOj8nmTpY1mNZLpFq43HjceLEDbeTaJUqb7Ti9kDCYuEzDd61eCcikl04ViaRUnwkCZ
	 RZucciNNvxDdO/9Lm+exPLWQDk7ZGZ1/axNVlr6LE3/Bdohs0bs2uq2P8LbuJ9YdWJux6
	 4fcTFykJRgqU+2pXHJTa5looGR3oaZ7pXlf1hubUntEINiWMkE4lbKmuKPfNx2FLLceNi
	 4WOOT1ERtRxHvIJEEPeJpyf1i8+SffEVk1dgd2kjHTUDRISNow1dRdSfV6Jt7dpc5FQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Rg46kRYAQxLyekrDuxz5bmPQpgbg4/Ij4oq/ttXK5nI=;
	b=bg9/DTN78RnvAUNXw9AWe/25+CkWMR1C/ADxF8sVdfH8oM0dQLxP/YwH9jd3KKEIS+EQ
	 s8+E92t4DvmFmNf5qZ76Gt9D7OcKmklWMrwAm3/Jmt/9phq8IJNfjQUxcMYCA3G/pDFPM
	 lHQE9gP/qi87FWO+3Cudn3qwH8UtnCLjXqNT8X+6KILObt2aq5UfQ0bDtjk6vGFZ6M8QQ
	 eqEpYwhYruM7zteD2ZPGoPAnWXBppzYLtjvzZNEJHOh5B6G/Cu31pDoGh1HYcGK1zyZRd
	 fgKbFZqrw8wq41zgDyVfMFJwbK6FKfTSTSEG62pdctb34IcOg6KWy1EWCliqJysGyog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KJ1/MqUh";
	arc=fail smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6696606A329
	for <linux-unionfs@vger.kernel.org>; Mon, 30 Nov 2026 15:25:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6696606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KJ1/MqUh
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so13383523a12.2
        for <linux-unionfs@vger.kernel.org>; Mon, 30 Nov 2026 07:25:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796052306; cv=none;
        d=google.com; s=arc-20260327;
        b=ktxeIIQAnJuNeaQ8+4DltWa8IsuBj5gtu0TFyj3SFykOzY+5xT7BbI+m2bJasc63ZX
         c+5XBlXdaYuJEcRsp9UqZy1Bbbk+W+tjOGzMqrW3k4/rfNhLSj/m5ohi9THIefWMBLnw
         alUFhhp5g3AXsr/fWN0sbZQNREKLrxZT64syN22BiAJ6gsOH98j36PCE/4uRqfph2c8m
         Z4ykeKLCFoUnLEI/n5pK8FSMh/YMPLjakVIpW6kxVIXNPjbt0D6NO/1eUdednPJRcGww
         +g0M2dp3ViuOy/xTsODhVq7pMcvFzhoHMArs/hxJZkQErYN+3TBwtRqBsmi1tdQV2K3y
         MfMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Rg46kRYAQxLyekrDuxz5bmPQpgbg4/Ij4oq/ttXK5nI=;
        fh=WhkugIDew0TASXG/JeryLtiVobJGfuoxh0/vaN0kYZE=;
        b=PNYS+l6ErVWIJimWV9drGWKxEcilPvBjbDGqSTAYcZv6VMXu7VVxD6/w5YpYfpa3z3
         vLpm2i5WYEzhmbwRerd4/QZjkY6rscwBpavput/1/FlEH3Gdf7J8yu6QquVQOVlp9pwz
         6zQm+PeVNzdSsuCZwrkNjigsBuT0iw3LVWLhvKxIMBezbe3tp9DZTQVY9jUKQoT/CojA
         EsKQw6MqEe/E8KRbsiqtYQ31IFm9P+yv8Jt0udlfnE26w88Xzu1aEcdeK/xdGWjlfQFi
         9/vXNcHUb8WGx7yI166qnfI0ySYZLxNlWQdlpf8+7tet33l/FkBvSHP2LM+vUdPfELRT
         CX5A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796052306; x=1796657106; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Rg46kRYAQxLyekrDuxz5bmPQpgbg4/Ij4oq/ttXK5nI=;
        b=KJ1/MqUhvkaBlzn169apsPP8k+xofonOrMt+oB2QHyjmUbSkGNhpIJNE5EjdmNXsyu
         SxKZ0uTXBG1953YcOq46UY4upAq7R+z/fsXUl/LLavbTh58m+JeTmvrJBx3nUKtYAHVs
         4/ia2XWB1ThjmhgCC+amnmgzwpixssvAt0lnG2prbUuIfBifV+DI0VmvdT8swFEFrUk2
         mW1TvZ7EirYgPQ3bO6XsvM5GtbfcOd+W4Rprh3neXR56jSvfVGfGS/GY3T/LZXxR29+8
         mnXGCPX2zU6nDZZHtwufgu7oGD6QSEKsg9Q5ek0q653IWdfB5RhqBC3E+x9D3h3fRVUS
         zO5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052306; x=1796657106;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rg46kRYAQxLyekrDuxz5bmPQpgbg4/Ij4oq/ttXK5nI=;
        b=d7DTD/jSTysHMKOUpilmC0TuEaerP0eyQe2CRyykqFg16XVb1t+mvH++XFBskyGDsc
         9V+X2ucmCyeSNN2fXisiC+VY8TyiwQf8K2fCgTcEuJKMu8Aw9YJlEpmqB7Rb9VDrLsS4
         0dL5lnJ82sgOYnqa9Rpip4PFPUy1eSvVYYskz0xZffzdzpPxzbE7UL8T3Y1ND6OVPB7R
         eFIYABE6liIp9HIvUeXXqrlVQajGdFY/+6LhY8jzwvoiJfGYI9eVonng8a+ebztIAqd+
         bsS0iDijnKIOuFU8j0qDuwMF0Il1jLnSKMj1Ri/z5GolAlL+YA0fWu+qT/UAZ3vbg2jd
         56mQ==
X-Forwarded-Encrypted: i=1; AL+hErFO6pMyau5yGbOZWs6+0SPWZC7d2eDFaIVBwKnYmOPhRsVjr4mx3qbQlEus7qU+V7/EVCyYE2Xor4SkGh/S@vger.kernel.org
X-Gm-Message-State: APuU4Z/EA8iThvJa8GiIC7lPJSCoUg8pT55dfP7PBWXYM4BCdovC+xId
	VjIMNUg2o9S66YstSvFkhUv7biBQwJe0tkqtQLQzTUuMnOhzD25p0B8F0hAkIASPQ302QG71hKY
	TtycbIKZie/3FmExQwCuiqCN8lEKQRK8=
X-Gm-Gg: AZFdTZexPuriX7EnXlS4EXfynVF+zJuTKP/YaV7HmUTvhkWQY3jvhUMoGd8IeJrigAn
	RbYMi3OnGnKE1B141kVPsVeufdyAzBg3CMaGCnBeZDb/HQ13KYhzO3tmn42zBuo6Mj7rHIiTgdD
	juMqt8PO8L8YwLS1eYyPliqQxC4BO/89CueP+uTVXhs0O8oyikM3ysvxCMZuT5aMrOg2A61uYoD
	zYV3l58LyHRRMiY1UYnmWe9qSVKmOcIpBNfeLaRmw6EIAyg8VjCNopIXGhtQ1Z4/kxp3uSTFfQt
	zETTMJJwsfxWBlic5yPEbDSmnOuV4qIWrueguAHN6dHg0EFIwyWNMF/B9twtt3bTGFZi6gavlF3
	Kz/dbIw4/VJrqby7XUPaZPrx42msdpFzZp5qv5R1OtFBYnzSjP6s6HHU8JoIDGfceIzIfUlW2db
	Ls
X-Received: by 2002:a05:6402:51cd:b0:6bb:db98:d956 with SMTP id
 4fb4d7f45d1cf-6bbdb98db2amr3291586a12.37.1796052305986; Mon, 30 Nov 2026
 07:25:05 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-6-koray.fra@gmail.com>
 <aw134JzylIXPJrDV@aalbersh-thinkpadx1carbongen13.rmtcz.csb> <DN8LTF94TLFK.1NGER7L964334@gmail.com>
In-Reply-To: <DN8LTF94TLFK.1NGER7L964334@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Mon, 30 Nov 2026 16:24:54 +0100
X-Gm-Features: Aa3M54pgzv4GzH0FXNAsv9j3r6DHDWg4UG9COmhzHJtvEppiwG9oVaHLAWVsEIA
Message-ID: <CAOQ4uxj4=Wocz0Kv0tYhj3f9FdPqyt5ET0aXTqkebe-eWt9DJQ@mail.gmail.com>
Subject: Re: [PATCH v3 5/5] docs: add fileattr API documentation
To: koraynilay <koray.fra@gmail.com>
Cc: Andrey Albershteyn <aalbersh@redhat.com>, Namjae Jeon <linkinjeon@kernel.org>, 
	Hyunchul Lee <hyc.lee@gmail.com>, Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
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

On Mon, Nov 30, 2026 at 3:10=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Mon Nov 30, 2026 at 2:33 PM CET, Andrey Albershteyn wrote:
> > On 2026-11-29 03:42:33, koraynilay wrote:
> >> Add documentation for the fileattr API.
> >>
> >> Signed-off-by: koraynilay <koray.fra@gmail.com>
> >> ---
> >>  Documentation/filesystems/fileattr.rst | 530 ++++++++++++++++++++++++=
+
> >>  Documentation/filesystems/index.rst    |   1 +
> >>  Documentation/filesystems/vfs.rst      |  19 +-
> >>  include/uapi/linux/fs.h                |  28 +-
> >>  4 files changed, 568 insertions(+), 10 deletions(-)
> >>  create mode 100644 Documentation/filesystems/fileattr.rst
> >>
> >> diff --git a/Documentation/filesystems/fileattr.rst b/Documentation/fi=
lesystems/fileattr.rst
> >> new file mode 100644
> >> index 000000000000..9e3515dc4517
> >> --- /dev/null
> >> +++ b/Documentation/filesystems/fileattr.rst
> >> @@ -0,0 +1,530 @@
> >> +.. SPDX-License-Identifier: GPL-2.0
> >> +
> >> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >> +Fileattr API
> >> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >> +
> >> +Overview
> >> +=3D=3D=3D=3D=3D=3D=3D=3D
> >> +
> >> +The fileattr API provides a modern way (instead of the older
> >> +``FS_IOC_[GS]ETFLAGS`` and ``FS_IOC_FS[GS]ETXATTR`` ioctls) to query =
and modify inode
> >> +flags (like immutable and append-only).
> >
> > Note, there're man-pages for file_getattr()/file_setattr() merged
> > for a next release [1] and [2]. The `struct file_attr` man page is
> > already merged in 6.20 [3].
>
> Ah yes thanks, I was indeed modifying those files to add the masks.
> (But I'll probably finish those after having the actual code and doc
> finished)
>
> > I think it worth referencing these and maybe focus this doc more on
> > internals?
>
> Yes, I'll update the doc to reference these.
> Should I keep the doc with only stuff that isn't/won't be in the
> manpages or have *some* things duplicated?
>

You don't need to worry about duplication, only need to consider
who this doc you are writing is for and then use common sense to know
if this information is relevant (hint: all possible error codes are not).

It is NOT for userspace programmers, it is for the kernel and filesystem
developers. For fs developers wanting to convert an fs and for developers
wanting to add some new flag/value etc.

Thanks,
Amir.
