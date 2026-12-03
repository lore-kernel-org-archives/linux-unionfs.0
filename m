Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796341560;
	b=Kb3qAsOorVGr2CI3Kfk2Zbf6p2RrfGTK05a5ppJNwj+TxbI9yxwJFJi2yowA9tb6nZks
	 tLZwLlZgb7H58nCTlQbTaOzPsjfBzog4999VqabzXJIxN+2biR+AOiHPKVlZfHTbjSzLl
	 Z0KHv0TZMVZD8sqCN23bhC+kwBZ1EdECSZwkBet0dD8BviLdpLEKI1dArz47HGVg76r5t
	 t0uMseHBngLrvP9aZoDr6Htu4wXpAGkigJJrWivYt9oqh+Co4Xq3Qpb8Ir/7VqTk2ETwK
	 G/9qJyhqnC2cHSWkcqJYXZsQJp/5XcLd0JqA+G9wE3oWTxALYdPWAYnYpDkL+cLqjHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796341560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zVPzGc7CaCALOHJ0ZrKI7tBE5uUWRqOrpicyv2COOo0=;
	b=0SPiVGVOO340iy/js2Kq7f1vMwUGS/cvP8/S3T04eN6fZ/2rsXfSaXUxDdXDfGvcU4Gk
	 tn5UhzXFgVHKOndQb5hVOVjlh5i0jIT4axnQRfwYlfSPTztVyC4aqBA59CGY3RYM29gXG
	 nyUwErfBdY34Ul7Bjgam99lnuN6x8cu9XWhgKR2FNE7/wdyOl+qt0DLXbIOikHreSKHcw
	 ijWxj30HF0B+DF3u9QqK1GzvdbsU4iYyi00bGKhGGAzVwfGJVHk7tHvz5MYJpr5b6TI84
	 SGrMnrUAQTPG7c2mYpbywAv9zeeXMOAPsuA82jbfraRz64X5lXgJDjmSV/3595wftLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pA+j+cC4;
	arc=fail smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1915606A32F
	for <linux-unionfs@vger.kernel.org>; Thu,  3 Dec 2026 23:45:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1915606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pA+j+cC4
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c51c294cef6so55130066b.3
        for <linux-unionfs@vger.kernel.org>; Thu, 03 Dec 2026 15:45:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796341558; cv=none;
        d=google.com; s=arc-20260327;
        b=Ez+7Gx7cttHJ8TOV6dJANvm8Ry2/NHufRJmKd9rfOR5zJtJ9IwjsMgNBfkocmE8keV
         G6mI+EXm8/UTBikVvqlhqiSvCPTYTg7az5vnJ8yuOfUiPCwHU/HHK7CsbjqvplR+gPYw
         VvVqL5oJzDGdQROPiI34W68n/U0mi4/bjgTg9j9ywiOyfHxsYHJMpOHkEXRez9xuh6w2
         B0mEI5Hi8ZwtueU336yepRkjYEd79c7/dL/+S/Bds2IyHWIiKOI4gBsRDlTZG8EJ73Fj
         lezsEMAatZgOkVsOa8oj5p9BKbVqeTW3wkcCBGGl+62KtA4eilE8EkuscckAQ+6WghRo
         /cyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zVPzGc7CaCALOHJ0ZrKI7tBE5uUWRqOrpicyv2COOo0=;
        fh=UkMi64swRKFJdv/NXebxvz8bEkVynytd+cyXRlMxO4U=;
        b=mLVwX4NoRuWqWXy4VEUK/40GQ55wO8YCkxRT+uOG2f5Jb9pZvx8fay2RzdqFOaOr+u
         BbehM2CUtf9KwY38fx2HxerB0WRQedgXMTcdLPxDn8u7SwNXrrzTM11EE2wITpBbonmC
         W00MPLzoHO2wO1UmMAqDSJiNcSDv0m2k1gR1EL6uxFM/U0PQDeQLXyOgOu1vfY+PoRMd
         N42xCN1Fq+0FvLI5IJ7p+cJhFPTRml08UTlOSBqgNnGvqeMkfLfEW3G01Vrdu50bA1yu
         DORixOob/uLQKjsGIk9Tv9hlG29sv12Dfd4IN2i58x/YxoirXVFOyTpILX9JrY9Me1SH
         P3Pg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796341558; x=1796946358; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zVPzGc7CaCALOHJ0ZrKI7tBE5uUWRqOrpicyv2COOo0=;
        b=pA+j+cC4Gpn4j+6FROj5NtdbsO/5/VG1OZ8Yw+9rGzNG1uNl4NcU4Q7swj9USluQbs
         Lor5y7LPQiNeSuvMrWN15ncBVOK3449YeDv7UBb9C/SS1HOlEytUYy94c7IRzVizv9ih
         mxZTPK3d4uI1gbQ1RgwaXF7BR2Eb9dveMPfZXFXkQkXiMMHEvQDKFc+Vx+7G1g9EgJr9
         rEOLQ2YTH38S3JnoHCitLcN5mK4HIJ8zmav3gFNuSR3gUQja64cUUXVJoimeDM3hv5Tr
         047yiqIf73YIx/C3Yd1GSI7VWYNH1CDjFum/46M2t3qPnbnImYlAWufqJO3jr0QNqxvO
         qW2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796341558; x=1796946358;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zVPzGc7CaCALOHJ0ZrKI7tBE5uUWRqOrpicyv2COOo0=;
        b=Ws8XRDxyRnSLKf1DcXyYhC8VS9QO6QwFJZhczH67LpMf2k4+K1fdA3LudiSaN+Zwhq
         mMDDmAIMmOyUFl6W6juxpQiiK1eywjtKEkVyNi+x1InoOm3h+aWoPAWDGPENwPi8CFKk
         /xPcGujeHa5mF2uJJck6+nNdRzpRi2h9wOWj0vBPG4gyQ6hWix82eAQgesdFAF33b9q4
         Iyo477ERZE0SBlnHMTJXwGkd7HAww8Zl2dIsr7R0y2dSJHOHSVM8KIqtjbvitzRmPR6j
         naNFfk1SWl8yyy/hYKYDg67jhcpF8ZUYgTCAKi3bn6HILrPId6ZCXaQvhRpM5933nY/P
         0n2A==
X-Forwarded-Encrypted: i=1; AL+hErHOnwZm+1ZfGaQfA7EOPXr3gd/BOnjLNeim9vqIbu26rUe7NPjXeLlQyUGBfDP8ymvu8+gXDlPbHzyVwI9n@vger.kernel.org
X-Gm-Message-State: APuU4Z+EX+7IxWYhoEOKrUHOo8o6eqNeuFyIth9CXFByrIObipkykWUw
	asaqC6q1u6HxHq0ImnFau3pacTCdKJJsx01VGTLVJ5VJT11CPjx3msyPhz3xjF5ApbO7WxP5EPB
	rG+rZ6ozcJ+umpo2EmSABlDSQA9gnqtCJW1WNpCblQw==
X-Gm-Gg: AZFdTZdADiin1DBzss0tXkGmBb6rvZnxoJs8ZuyJsENIKAjrtzJAqF0XumQHUKY7uA2
	fbA0uRBU+n5BO08qtc9DQG4qEdfmQMox/jTxYOZJzckEaVYKR8xaNbiIdZ3RaFZxvtrFvWDJ54+
	S9Od0hiWGqfz2TFL2lMbPbO5YY+djOvLSfZF5OMgRDP0UlFI29T46FrpWlnB50+mC1QfaUY3VGD
	MJDRTBsuNcFe2UcoArEQgaUJ2xvdDO5cO5PoSG7yB022sYGmiAJ2IlW9mPwy5Sq3BuBkbjZXnWu
	WuCckSY8emLP3foiJBar0QnJxoWq7q/hhskoApLvt72rC9/9KSz/ZCjzmqw1K/TcfW2tQqx4Bic
	67GjaAuOS0BSxvaw3vr+QdaU+kaAVDxJsbyfdEhEhLo3e5yDCiqLjlanxcwCvD2n5jzsOoQ==
X-Received: by 2002:a17:907:7289:b0:c4d:28ba:f221 with SMTP id
 a640c23a62f3a-c52624d20a6mr12024966b.42.1796341558133; Thu, 03 Dec 2026
 15:45:58 -0800 (PST)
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
 <CAOQ4uxhTgXAvinFnbsdt2XkBiBXtJUXUk4X6XSu9Wpg598QaYA@mail.gmail.com> <DNBHRDG9W7P2.3O58E7BX732IA@gmail.com>
In-Reply-To: <DNBHRDG9W7P2.3O58E7BX732IA@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Fri, 4 Dec 2026 00:45:46 +0100
X-Gm-Features: Aa3M54oh-XtkiZ1_9Zkzi2rBbkLLsuDm--NOTqF8TrfU_sBCQq_9nBJma0TYwFY
Message-ID: <CAOQ4uxgDr2ENDzRN8CpOZw6VVvr7kLbFjw1qaTtN=Y7pn_-P8A@mail.gmail.com>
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

On Fri, Dec 4, 2026 at 12:37=E2=80=AFAM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Fri Dec 4, 2026 at 12:29 AM CET, Amir Goldstein wrote:
> > On Fri, Dec 4, 2026 at 12:07=E2=80=AFAM koraynilay <koray.fra@gmail.com=
> wrote:
> >>
> >> On Thu Dec 3, 2026 at 11:59 PM CET, koraynilay wrote:
> >> > On Thu Dec 3, 2026 at 11:52 PM CET, Amir Goldstein wrote:
> >> >> On Thu, Dec 3, 2026 at 11:20=E2=80=AFPM koraynilay <koray.fra@gmail=
.com> wrote:
> >> >>>
> >> >>> On Thu Dec 3, 2026 at 6:45 PM CET, Amir Goldstein wrote:
> >> >>> > On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gm=
ail.com> wrote:
> >> ...
> >> >>> >> +|                        | ``FS_XFLAG_FILESTREAM``        |
> >> >>> >> ++------------------------+--------------------------------+
> >> >>> >> +|                        | ``FS_XFLAG_COWEXTSIZE``        |
> >> >>> >> ++------------------------+--------------------------------+
> >> >>> >> +|                        | ``FS_XFLAG_CASENONPRESERVING`` |
> >> >>> >> ++------------------------+--------------------------------+
> >> >>> >> +|                        | ``FS_XFLAG_PROJID``            |
> >> >>> >> ++------------------------+--------------------------------+
> >> >>> >> +|                        | ``FS_XFLAG_HASATTR``           |
> >> >>> >> ++------------------------+--------------------------------+
> >> >>> >
> >> >>> > Still very much not happy about this section.
> >> >>> > How about merging only some of it with with XFLAGS table above
> >> >>> > For example:
> >> >>> >
> >> >>> >> +| Flag Macro                     | Hex Value  | Xflags mode | =
Flags mode  | Description and Constraints                           |
> >> >>> > ...
> >> >>> >> +| ``FS_XFLAG_CASEFOLD``          | 0x00040000 | RO | RW  | Cas=
e-insensitive lookups.                             |
> >> >>> >> ++--------------------------------+------------+--------+------=
-------------------------------------------------+
> >> >>> >> +| ``FS_XFLAG_CASENONPRESERVING`` | 0x00080000 | RO |  -  | Cas=
e not preserved in directory lookups.              |
> >> >>> >> ++--------------------------------+------------+--------+------=
-------------------------------------------------+
> >> >>> >> +| ``FS_XFLAG_PROJID``            | 0x00100000 | RW |  -   | Pr=
oject ID value flag (VER1).                         |
> >> >>> >> +|                                |            |        | Updat=
es require ``init_user_ns``.                     |
> >> >>> >> ++--------------------------------+------------+--------+------=
-------------------------------------------------+
> >> >>> >> +| ``FS_XFLAG_COMPR``             | 0x00200000 | RO | RW  | Com=
pressed file flag.                                 |
> >> >>> >> ++--------------------------------+------------+--------+------=
-------------------------------------------------+
> >> >>> >> +| ``FS_XFLAG_ENCRYPT``           | 0x00400000 | RO | RO | Encr=
ypted file flag (fscrypt). Read-only.             |
> >> >>> >> ++--------------------------------+------------+--------+------=
-------------------------------------------------+
> >> >>>
> >> >>> Oh, yeah, the 2 columns for RO/RW are nicer and I can add a column=
 so we
> >> >>
> >> >> Yes.
> >> >>
> >> >>> have "Flag Macro" "XFlag Macro" ((I really don't like "Xflag")) an=
d have
> >> >>> only 1 table instead of 2?
> >> >>
> >> >> One table, yes.
> >> >> Writing all the flags there like this and their hex values:
> >> >>
> >> >> FS_XFLAG_ENCRYPT | FS_XFLAG_ENCRYPT
> >> > (Assuming you meant FS_XFLAG_ENCRYPT | FS_ENCRYPT_FL)
> >> >>
> >> >> I think it's just silly and has no place in this doc.
> >> >
> >> > Hmm, can you check how it looks? https://koraynilay.neocities.org/vf=
s-masks/fileattr
> >> > (don't mind the unclear writing in the note above it, I haven't read=
 it
> >> > manually yet)
> >
> > In my eyes it is ugly, because it looks like a page from a spec, which
> > is not what
> > this doc is about, but I can get over it if it means so much to you.
> >
> > How exactly is this:
> >
> >  | ``NOCOMP``       |   -   | RW  |  ....
> >  +------------------------+-----+-------+------------------------------=
-------------------------+
> >   | ``COMPR``          | RO | RW  | Compressed file flag.
> >
> > Less informative than your expanded form?
> >
> > As a design/overview doc, what is missing to you when you read this?
>
> A way to see, at a glance, which flags already got converted to xflags
> and which not.
> While I like this because it's informative, thinking about it it would
> be pretty useful for the
> > Please document the rule that a filesystem should accept masks on set
> > only after all of its writable FS_*_FL flags have xflag counterparts,
> > because FS_IOC_SETFLAGS of a flag without an xflag will fail with
> > EOPNOTSUPP. Until then, use get_only_masks.
> part from the first email, so developers can see how many of their flags
> need to be converted and decide if it's worth the effort or not.
>
> This way they don't have to grep around and still not be 100% sure (or
> they just make their LLM generate a table like this).
>
> > As a design/overview doc
> Personally I don't mind if it's in this exact doc or not, but if not,
> where would we put it?
>
> (I am also totally fine with keeping 1 general table like this
> >  | ``NOCOMP``       |   -   | RW  |  ....
> >  +------------------------+-----+-------+------------------------------=
-------------------------+
> >   | ``COMPR``          | RO | RW  | Compressed file flag.
> and have the table with only the conversions by itself (like in this
> patch).)
>

We are talking past each other.

I didn't mean to remove any INFORMATION that you included in your
docs, I just proposed a compact format for the same exact
information that was in two bloated tables inside one compat
table, so I ask again: what information is missing in the table
format that I proposed?

> >  | ``NOCOMP``       |   -   | RW  |  ....

is a non converted old flag entry

> >   | ``COMPR``          | RO | RW  | Compressed file flag.

is a readonly converted flag

> >   | ``BTIME``          | MRW | -  | Birth time.

a masks only flag

What information does it not describe that you want another table or more
columns to describe?

Thanks,
Amir.
