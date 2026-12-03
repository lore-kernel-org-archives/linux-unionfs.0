Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796340596;
	b=kziGL+0Yt2gLOatS++LQTwSIA/rbk7qvBXpeNw7PQanYFSLijHHwir4okCa6EfKIETrQ
	 dzqsRw3NsSz8rJ4xlcQJKBA6o4NX3kZjoBvmTdeXoXMFR94IjRu5UCGtT5RinHmK2xfOP
	 R07pzhWd3ixaEbd0gKsvAUct93LzxtWLf1FKJkw8GRLxxQTbvYvyCK3JHZCNMplgkyMAS
	 WLFd5P7NlsBnP1sjpI/jHFClQA0GpgsPmU7A5VFZuXhGOQe8ZiumHC+p8wLydROcH+RCH
	 E5t6CcMwfR4bBW3n+vgfHNUtopfTUthWZYgYg7dpanAj5Af3M/AfRq9qSfLS3IU3lCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796340596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0mpWCeR+Q9oeLUq69Z1ShlSQcvglWrGRc8HOdaWsg5I=;
	b=OAHEQRL2YU3A0blf5oW7hl2fqzL/t5Cs7LYAiZQv4hRMSLaNBhYBvjRVcxvUjUGEVDH6
	 BOm6m9gntccUClOBEfDDKro7gVnfqc2JjLKoyj/LLR60bZ2LwbQ29zJCwHtKXoeuJAAVI
	 o72lK0T9I91uBoS4enjYpVuY7boLNCwXnX1wtbmGLfs/N/Dj4blVJy7bBaTWDPsHKiGBx
	 tsYkAW7kV4Y/XmAH82uXaHzSN1kOexl4urR55331tALqXYA3Vekptqye8vPXdJjnnNZMa
	 eZ46N/AAbjNWIuzRh0qQ/DV2CA8L92xaIVtRFIKybZ+uOu/zXSWsZwSNRunWNm+EfOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O2Wy1s6o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C650B606A32C
	for <linux-unionfs@vger.kernel.org>; Thu,  3 Dec 2026 23:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C650B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O2Wy1s6o
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so494317a12.1
        for <linux-unionfs@vger.kernel.org>; Thu, 03 Dec 2026 15:29:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796340594; cv=none;
        d=google.com; s=arc-20260327;
        b=A3lncsu5CZ96WiTJZ6nl4ed5kTTlimWgSwxguBxQI4nIORaY+Pw4SXmzHF/FJEe2t3
         K+juDALp+36qE6pRCSbc4GQKf/hnE1fjYxFN5ziI1DwUV0pMFggqDtlTr+0oMZF62AbP
         ANrLG8jUj1Qby4bY5UZCa4VyHZ06zn9uzpfxlJmcnuIGAiduX1ErYcC5dipth4M5fnGb
         ibn84Aq1TAX0S/vo0fAWA9Cp7phKqmvQysfvdDyCWTg9OfB2VR3/uvWhCkANUwG7QBkJ
         9g0zKM+uonEbNwt8GTFKvZZGuY6x6Bx4su/vJQRFBHlueRmwlnI5OE6LxI+0G1bC3Lis
         vkxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0mpWCeR+Q9oeLUq69Z1ShlSQcvglWrGRc8HOdaWsg5I=;
        fh=yPxFxVvB/vAZCjOYJ0TETdfHLtYTNxppvMKDNdkPKY4=;
        b=h1o3QYbrPPupQDbEs/j0AzXJUbHr+sIn0E4vbniw0Vok+x0EZvWqDdIqIaUNpvxKmG
         dPHry7u0LXr2bmQN5BAFeQaAoefBDDkMzbdhUlnTEBWtBNnoQcQ+fFOo18G/bWYJElSh
         rIekHmNcoo1bitYTq2aU3VDUqd+dRIzsfTkDG/WlP+np6lwhTw06tnkQRlc2KIoN9qdv
         WDVIjvIy653ONkpcum2KxeClEu3bFRGv8CjuxK67pFqWjvWSDlv81fKqCYkazHdMdQQb
         E5s9YF1xyS1TEaAA6UAFZJ5F/vejHedJW6WDaAi+V5zgKkDgk6JtD0Nbrj3hD7neZScH
         1J4Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796340594; x=1796945394; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0mpWCeR+Q9oeLUq69Z1ShlSQcvglWrGRc8HOdaWsg5I=;
        b=O2Wy1s6oovfDNveQErqIF9d5+DmhZYSSsdVjzVT9eChor3MRNILzpNtyi1FGgdX0sS
         DDOVOf3KgXISZrcwuHgNYGdpM+4zJsCBK7oSmgGXgmByUHdHYUfx3h/HNmtG4JZZFIaB
         7jBAeNDxvNF1RLPNIkjNvNt5bLDNRKShTFAh8CAC83YuQYiWfks3C7nGhObSPQ5I8ldH
         m8C9V+e5o8SIl1Rn5LtBjg5vwiraV9VREerYYJMVrywkvnQcWpjA1poz9h3CLRlVVn8+
         7htOVK47NRwBy/Pl+B9oSzS5356+I9S9H6Mh1ceNEPvOSN9u6sOHJNOUzNuzTKj4Gi4W
         Az8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796340594; x=1796945394;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0mpWCeR+Q9oeLUq69Z1ShlSQcvglWrGRc8HOdaWsg5I=;
        b=JiXk7ctHJ3nPwmtNtDhxSror5HXO9ekBoUp2gsF0ZhDMPpX9Z1rZprhEcmHZJ4LQQZ
         xgvwcYoyVCpCvLLNQ9LE/2lQllkWAigXYbjCMsbQkHI3cA7Y3iXN/IHrwabs/3/YM+a5
         DPddcI8+upNVPvdedh9mMVo5TeaU8Gm/2OWIYWiQkiWZDn7T7CHWjVWjEH1F7LfAcEAq
         k+kDe5OSPLxRzKvDP1vTeOzHCyEsjpM8SXTB8XDa76S1mlGg9ZwjNkL1Zkt/Hb7sBTry
         9g05Pbmkk68hoZYhHh95PDs0g2fG8BRZSOvUaJXVITLNFwYpeBh66zOWsaIjdcLuIbSX
         wEUA==
X-Forwarded-Encrypted: i=1; AL+hErHTHYSLFHMpuRtXqMP8TW/owT8oVS0tB0sSVOG4tt4Ouk5eV0858Cjc948F4/Fg3anH4Jo4RBIP2y1QnIFA@vger.kernel.org
X-Gm-Message-State: APuU4Z/SImZLOVwrFmzjgunejilMesldv4xi6f2wk199CfSBU63HM0Mb
	j3loKeZDW5ZzzT9bUJoi/wjC+rC1rtkYiItUW3IzORtOfuWOdr734fpGVnnM3+pMA1yX9W5j4ez
	tohpp3xK22agWRf0uxr0t+8ELw0yse2g=
X-Gm-Gg: AZFdTZcLayZsbaR5inQLVE2I9Eu3y5lQ+eJqsn7NMjlGrWLBzBCrS8k8qDqAYCEXRI2
	XW1zAOGCMwzH+5YZM0DpI3GdRlPhN9TdZRevn+rIVPdQnnXG1sfO1CBcOo7BlBGix44XulwU1fu
	hKcslBLt8H6roMz2waFFWCBau0NF9riVRLOJuBUNbwGnB7tFAui1N6wBhW5YEeFHnehx9nJTp94
	75yAAOZDLRn7gcVufFyU20+RoTOarB+qKt/aOtr2rWWRqzp3gRrCGCIka7uyB+ShYGZd0bKJBJw
	zj/RRhUFWxjC3mZMNLhxF7QLX/7Lsn4SqIOFBoKC/qf0l6ljWrdgTThrl8phmh761d0sEGKnJhH
	uu436PcWfEG/gkQx84+AKUaldxi1wbF67if6i9JterjsV6d4i7T46SRWvpvAB/JUB0gB9gg==
X-Received: by 2002:aa7:d597:0:b0:6bb:20b8:3c4d with SMTP id
 4fb4d7f45d1cf-6bc9c465d8emr1701287a12.5.1796340594326; Thu, 03 Dec 2026
 15:29:54 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202215427.798262-1-koray.fra@gmail.com> <20261202215427.798262-8-koray.fra@gmail.com>
 <CAOQ4uxj8apXMryrEe6rxr3J-GxkosQi0_bswBebe=+Q4Nwr2Kg@mail.gmail.com>
 <DNBG4CTMANHS.3R8P5B5RXPPKW@gmail.com> <CAOQ4uxg0uUY8WAS8gZtmVwdkVNwwVt+wknYh3OxCmD89SyOc=g@mail.gmail.com>
 <DNBGY6MXWJKQ.2CUSAV3EEWYWB@gmail.com> <DNBH43REY8LD.3M3FCVP415K61@gmail.com>
In-Reply-To: <DNBH43REY8LD.3M3FCVP415K61@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Fri, 4 Dec 2026 00:29:41 +0100
X-Gm-Features: Aa3M54q8eDbaNIfUxF3EMJBl4UDGcttQvEV1lrcjFz5DYdtfaMQY6DF2kqA6SSA
Message-ID: <CAOQ4uxhTgXAvinFnbsdt2XkBiBXtJUXUk4X6XSu9Wpg598QaYA@mail.gmail.com>
Subject: Re: [PATCH v4 7/7] docs: add fileattr API documentation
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

On Fri, Dec 4, 2026 at 12:07=E2=80=AFAM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Thu Dec 3, 2026 at 11:59 PM CET, koraynilay wrote:
> > On Thu Dec 3, 2026 at 11:52 PM CET, Amir Goldstein wrote:
> >> On Thu, Dec 3, 2026 at 11:20=E2=80=AFPM koraynilay <koray.fra@gmail.co=
m> wrote:
> >>>
> >>> On Thu Dec 3, 2026 at 6:45 PM CET, Amir Goldstein wrote:
> >>> > On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail=
.com> wrote:
> ...
> >>> >> +|                        | ``FS_XFLAG_FILESTREAM``        |
> >>> >> ++------------------------+--------------------------------+
> >>> >> +|                        | ``FS_XFLAG_COWEXTSIZE``        |
> >>> >> ++------------------------+--------------------------------+
> >>> >> +|                        | ``FS_XFLAG_CASENONPRESERVING`` |
> >>> >> ++------------------------+--------------------------------+
> >>> >> +|                        | ``FS_XFLAG_PROJID``            |
> >>> >> ++------------------------+--------------------------------+
> >>> >> +|                        | ``FS_XFLAG_HASATTR``           |
> >>> >> ++------------------------+--------------------------------+
> >>> >
> >>> > Still very much not happy about this section.
> >>> > How about merging only some of it with with XFLAGS table above
> >>> > For example:
> >>> >
> >>> >> +| Flag Macro                     | Hex Value  | Xflags mode | Fla=
gs mode  | Description and Constraints                           |
> >>> > ...
> >>> >> +| ``FS_XFLAG_CASEFOLD``          | 0x00040000 | RO | RW  | Case-i=
nsensitive lookups.                             |
> >>> >> ++--------------------------------+------------+--------+---------=
----------------------------------------------+
> >>> >> +| ``FS_XFLAG_CASENONPRESERVING`` | 0x00080000 | RO |  -  | Case n=
ot preserved in directory lookups.              |
> >>> >> ++--------------------------------+------------+--------+---------=
----------------------------------------------+
> >>> >> +| ``FS_XFLAG_PROJID``            | 0x00100000 | RW |  -   | Proje=
ct ID value flag (VER1).                         |
> >>> >> +|                                |            |        | Updates =
require ``init_user_ns``.                     |
> >>> >> ++--------------------------------+------------+--------+---------=
----------------------------------------------+
> >>> >> +| ``FS_XFLAG_COMPR``             | 0x00200000 | RO | RW  | Compre=
ssed file flag.                                 |
> >>> >> ++--------------------------------+------------+--------+---------=
----------------------------------------------+
> >>> >> +| ``FS_XFLAG_ENCRYPT``           | 0x00400000 | RO | RO | Encrypt=
ed file flag (fscrypt). Read-only.             |
> >>> >> ++--------------------------------+------------+--------+---------=
----------------------------------------------+
> >>>
> >>> Oh, yeah, the 2 columns for RO/RW are nicer and I can add a column so=
 we
> >>
> >> Yes.
> >>
> >>> have "Flag Macro" "XFlag Macro" ((I really don't like "Xflag")) and h=
ave
> >>> only 1 table instead of 2?
> >>
> >> One table, yes.
> >> Writing all the flags there like this and their hex values:
> >>
> >> FS_XFLAG_ENCRYPT | FS_XFLAG_ENCRYPT
> > (Assuming you meant FS_XFLAG_ENCRYPT | FS_ENCRYPT_FL)
> >>
> >> I think it's just silly and has no place in this doc.
> >
> > Hmm, can you check how it looks? https://koraynilay.neocities.org/vfs-m=
asks/fileattr
> > (don't mind the unclear writing in the note above it, I haven't read it
> > manually yet)

In my eyes it is ugly, because it looks like a page from a spec, which
is not what
this doc is about, but I can get over it if it means so much to you.

How exactly is this:

 | ``NOCOMP``       |   -   | RW  |  ....
 +------------------------+-----+-------+----------------------------------=
---------------------+
  | ``COMPR``          | RO | RW  | Compressed file flag.

Less informative than your expanded form?

As a design/overview doc, what is missing to you when you read this?

Thanks,
Amir.
