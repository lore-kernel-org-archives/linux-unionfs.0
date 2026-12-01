Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796156540;
	b=r/AJcH8AHB5TpUdL45vbHkpxUkOdxSA+TF8YzKk9U5xNWY52E7yKDiL1FqiVlKO9eV0j
	 ZyHvU+iwUDFF+DGG9n4Pq9YLEHaU084oZzoe3rnBvFpjufjqF1HXTOcyKDr9iaXvjIFSt
	 JzoN8Txuu5a6BHr/V9g/sEzGy5AmrlF3i6S+IDmEXOH50CKq95HHGPM9orLmlwW5IEP5X
	 4irrhxSbZLau5sTudu8hBz+Bm5x5FHRJFiziVyMzenNnITDIfSrtRXMFUBNu56vgLXyHq
	 ddAfGG8C2LyNTU7n33au2BUY1NjiMpkUbF1d68AZKykjiS0E29u4vlQ31LjCsprLk6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FYA+yTHJbaxA+67SYUEu6ZSgJRQxoXqhndKddvRvfqI=;
	b=n0PvlkYYzkCo8d9fXRwj0N3hzgtxKG/395ymHdeUAaokp7TVeuYw5/JQPB+z0n6RjzSG
	 vWkhf+B4TacTEyHXLyq2HsxSlgK7UHNiE+EIC05j/SAbDDhyylghx5sTH8qtHNl7q5W/r
	 j1aBzDQKC2vBZ8L2fma8ae0x7h+Bk4UQOZ2LPrJ9XnUxsDvFzS7lz4sYLa1HpFxttt3yR
	 OH9SP9zC2MGagHH0VYqGQh7em7Vw+Ym6zLMu2S/ZIOX39ETYRdpXGoyaqYkt7JdGJnKzW
	 ixbG/cTG6WTSGSq8BAMBj9in52S05uwtTrmXqYX2gAzDoQ7z6Na1GVx+TGPvaVrL0jw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=feHDS44A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09AD4606A329
	for <linux-unionfs@vger.kernel.org>; Tue,  1 Dec 2026 20:22:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09AD4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=feHDS44A
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6ae305e3bd9so8843006a12.0
        for <linux-unionfs@vger.kernel.org>; Tue, 01 Dec 2026 12:22:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796156538; cv=none;
        d=google.com; s=arc-20260327;
        b=Ii2f5qVGgXHzd01PQ187ZafBiSweh49Lwsf0dWSAgLIZ70qh+xPiSIsMEILJTEEDfj
         koS836QWtQSzZynwh2Q/au+DnoamKzFrDKy1RKNBJRLV3+gjTmFzHCgRnZzmfAOJclOP
         u4NX2BtGSaE56dY4StGzWV3ITDcAzps4yYIo85U5rWhhyZqM/tK/U067Y3lelnnCXZcB
         zg5DcaUFWMcE+w2ewW3KO+TRcyKQYrGhOrHDsPDB0R6vZyRvyqh6ucAROohZTUfHG/vL
         dTLa5lzWogUWjlI/g3GIoLF4r2r9Jb9X0xG0BjDHCoJZkE5NegjMDpzkCj8XxOll6ygT
         4W3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FYA+yTHJbaxA+67SYUEu6ZSgJRQxoXqhndKddvRvfqI=;
        fh=soYOoZtt9bo9zUTz6hEpzvRDRSjF2W8asHZUc+ckZvQ=;
        b=GXFuxe22r56imF3BEZaLC24G1qlniwpb0yXeywEjz9gpKkPY2TczPyl4I4yTZyBfhs
         QHpPcaQofoNQA97N0fjw7gNzon3JlOpBisl38f67d/upLSh27getJo9YeZuW3HbFkAF5
         JqcCJuaks1+GQgp1PERp6GmOo0Oe0cx5zQrN8I6zxoLm0ZI8YhZOAGYIbMpSBlWG9xLn
         qEoKaGdS2vedybRyBNsnZXdh53zEJ0nB6ztAyXrYoVMDVNGlRFUnstzyqGGy4/CfhML0
         Ah1Tl2bryH6zZWwurnD5O7yLruptynORB2Y4qB81fe/7UTQOKsJJBwRgIN7x4QiyqjCn
         y8hg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796156538; x=1796761338; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FYA+yTHJbaxA+67SYUEu6ZSgJRQxoXqhndKddvRvfqI=;
        b=feHDS44AVqM+7+7glFDNRYVkJZJEpQ73h974LPrnr8enG9HGjhV/x07yKGnPuEseJn
         e649jAeQUK76JSzbVe3PWOIEELOBA/PO3PFyKL1/YIMQszFojiZiR/AOBFE5pHe1y+ti
         rViCdYRdfaDFgFGK2wnZ1VoG7SsY4Cyto8IltsmChh56nwaH3flQ4N2D5xbLDcRPDMxw
         67POoQVFdq1AeCLGb/+os/KCK9Ebh+gw+TlGPKBduWISsvb2Nn+VlR2YrOgejkxSSYow
         xdWAs6IGbc9m79h4R37r3V/rqmqQhp043LkLleT4DJDrLe2oXsgUTPsG/M7KBX5/+QCr
         3dgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796156538; x=1796761338;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FYA+yTHJbaxA+67SYUEu6ZSgJRQxoXqhndKddvRvfqI=;
        b=ApN92eVKRC6hTMEd4hlOoegWzTF1GYk5isbWiyy/gu7SNmemuhdblWp6pxLlwAthL6
         EJOl/fr7zQVDjsJ/dusNfhxKEtZjU38UpN+RiFqisMfHrtQXe+gwQqjyU8uygSfIOLLh
         fnApNaYi1lKT8zlaEmtgpQXCGwn22wg+C8nNRBcX6nQrNjbrXhjkuR/IdRnqdc633Yyr
         XJOjUiAJW5vCrML3SlwwoN7OOBeVWBMZ0WzmP2ZYCEi4FJ4s0sc7yv3tCAwOV+4g5Yj5
         jepppsxkNnbZ/QDpRkPKkJRnxCcZlWUuIbvHOpdf1SgMddOVd2zHYxs9Tm8j8cfVtoHy
         ehIg==
X-Forwarded-Encrypted: i=1; AL+hErGRLpWfm9rucZ3WO1rs/0labvYlwZ/9exIK9OQYdSK18LWoQMItsHQM1rzlQNorAh2QS/VFBjZ+9cNZJvkM@vger.kernel.org
X-Gm-Message-State: APuU4Z8RsCNTlDVF1yA9fts87GDLZ1m1w+v8wRwGoIyCAw155O7NMsXU
	D1WuGc33DzB2r7N8bCl0OMBJPKzjhIQKK+NLc/ksQ2Ulf2NgPcExQSg9Lh7mprOdiLS1oFeWl2l
	A7w2g9A8+HglXaZ8YXQpVbDwiF3/ESO0=
X-Gm-Gg: AZFdTZeQNRMnvL3aDn11PaclP/CyOcari6SUUk9MJGP3c99j3znEQotKl3MRvh/no7J
	IP4xWn0aRtisf1xbAXasYaluFq82TVXEwx2B7ITgaDrzQEDxLIW6LJUlkVJxF679mYS4L3/icP5
	yREl1spNkUYic/Ee0J3wlY7qLcptpuvGlF+6QkmFrc9+9K2Yo+Z1/SCft3YmogNdzhUmgVxaybV
	aNNCJ+FEG2/W7/RNMM+X0Ub3pbmVrmHlX1RI+quPmE5Wv2RRO3Gyfl/w6MvF0BBZmrft7yc4nEc
	1TszQt0LanqdYN3RyAyTK9tl8hphSG9BlINm1MnadlOzdXP2I8BSzlF2nh+LpsReaqFnL+q750Z
	1Rc6sRLD0BKd84CQh+ntHg+Svs/E2tQZBo7+nGqe9m7CRZVcteMjFrhvtR8QW2Q7ufaizkw==
X-Received: by 2002:a05:6402:13cb:b0:6b5:709e:2196 with SMTP id
 4fb4d7f45d1cf-6ba37ec43e9mr26435670a12.40.1796156538030; Tue, 01 Dec 2026
 12:22:18 -0800 (PST)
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
 <DN8V29K4KGG4.DIS2Z9VGT34B@gmail.com> <CAOQ4uxjjRWmUuSVP8fx3H+=QBY_x789eXBg1N8EotJF8_V-dSQ@mail.gmail.com>
 <DN9NOW6XVVRI.3M8UC7677DWI@gmail.com>
In-Reply-To: <DN9NOW6XVVRI.3M8UC7677DWI@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Tue, 1 Dec 2026 21:22:05 +0100
X-Gm-Features: Aa3M54oj-d3LyFAUqnwRz3v0K6CKB5ViQpEOtQPfU_NHy0JGK6AEFsEDF3p4gq4
Message-ID: <CAOQ4uxiyTc1z9HZSAapcmwA-QaZi9FMFBOu5i6D0JU7Cv=G1ig@mail.gmail.com>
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

On Tue, Dec 1, 2026 at 8:51=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> On Mon Nov 30, 2026 at 11:54 PM CET, Amir Goldstein wrote:
> > On Mon, Nov 30, 2026 at 10:25=E2=80=AFPM koraynilay <koray.fra@gmail.co=
m> wrote:
> >>
> > ...
> >
> >> > This is exactly what I was looking for.
> >> > PROJID is only singled out in one place (here) when defining the mac=
ro
> >> > and a comment above the macro explains why.
> >> > From this point on the macro describes a trait, which has a very cle=
ar
> >> > meaning, without mentioning any specific flag.
> >> >
> >> > Good job, bot ;)
> >>
> >> Yes, though, when trying to change the current code to use it, I'm not
> >> liking the name too much, since it seems like it's a subset of
> >> FS_XFLAGS_FSXATTR_MASK, while it's actually not, since
> >> FS_XFLAGS_FSXATTR_MASK does not include PROJID.
> >>
> >
> > IDK, you can try _[GS]ET_MASK
> > it's a more accurate description.
>
> (definition reminder:)
>
> /*
>  * Writable xflags used to check and convert from masked request to unmas=
ked
>  * request.
>  * Includes FS_XFLAG_PROJID because masked requests use it but unmasked
>  * filesystems that support fsx_projid don't know about it (because
>  * FS_IOC_FSSETXATTR has no FS_XFLAG_PROJID bit).
>  */

If they don't know about it why don't we strip it?
This comment does not explain this at all.

Let me try:
/*
 * xflags that can be changed on a filesystem that does not support masks.
 * The VFS converts a masked request to an FS_IOC_FSSETXATTR style request
 * for such a filesystem, so these are the writable xflags of that interfac=
e.
 * FS_IOC_FSSETXATTR has no FS_XFLAG_PROJID, but it can change the project
 * ID via fsx_projid.  A masked request selects a project ID change with
 * FS_XFLAG_PROJID, so it is allowed here and converted to fsx_projid.
 */
> #define FSX_FSXATTR_SET_MASK \
>         ((FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK) | FS_XFLAG_PROJID)
>
>
> Which of these do you think is better?
>
> FSX_FSXATTR_SET_MASK
> FSX_SET_MASK
> FSX_UNMASK_CONV_MASK
> FSX_UNMASKED_SET_MASK
> FSX_CONVERT_SET_MASK
> FSX_COMPAT_SET_MASK

FSX_FSXATTR_SET_MASK is ok.
None of the other names make much sense to me.

You could consider FSX_FSXATTR_MODIFIABLE
named after FS_FL_USER_MODIFIABLE.

I don't think it is better than _SET_MASK, but I could live with either.

Thanks,
Amir.
