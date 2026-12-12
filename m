Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797093555;
	b=QzVmJPOqz39i9/4ol7pxqGxwfEh7e1NAdO4S9V16tqlknQnBbycg/oNrcosktRQEkyUE
	 TyEMyZ5wBurTbNyT9cmRsSpcO5gQ6CrVTmIIwyVh0G7JnrxVtKoWRqv9xfZFB9VynvRdU
	 uR6otfBYMYMyGAddDXcb/Weis4yEP6u+yuEOjr3A53M/OLLcSL/c8LZclv6c5Zv4rrIMr
	 K3EuohVANB8OhqArL5bYQbw3Iw+EbgZdb4nVAEQkC6oSvTmZS08OmbxBS2VCF5K8Gsehc
	 Amrei1p7W1EvzW9Cl1hPLCjMvOSiPSdnUqMw+rsYTRTGDND8QApbQgNH68OngpLw0sw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ADiqp8Q8oIkNq0Y1YBDqpHDNdroN0uhjxO4Lxx+HINc=;
	b=Am4LN3rW2zen66dYCRzQ8NPmCherwkvMelnuXS2DjQRAVmmMFlq8FsFlqAMYtZfFhlyw
	 GqQjCiKSc+PnF0g/a8o7FBEbJJ6Y5+PafGr6xruFLVX0EA6ktdV72TZv/AWTE/aJhezY2
	 r/dFTvq70U6sFHOjfJ36biIifBpUgl4SHbsqnffWQTpV9nZcH9sIHoTE/SDY46rUAgdBu
	 Y9d5LuG+Z9y/SUv/iYZYCBqNSn3++sHOeObcG4Lo5D4kemmYSdqtbiUa3FpbyYL0u9O4Z
	 D7QXpFs7iHoIhkcWtazuELVlF7IL7c93YJn9gUQXCMnFpcSA4Aew8tS+cy5902shrNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=la+ZZYwS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97671606A31D
	for <linux-unionfs@vger.kernel.org>; Sat, 12 Dec 2026 16:39:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97671606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=la+ZZYwS
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1f1so1352284a12.1
        for <linux-unionfs@vger.kernel.org>; Sat, 12 Dec 2026 08:39:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797093553; cv=none;
        d=google.com; s=arc-20260327;
        b=KTXfKHYnGfrpEH3pwH/Ys3rvLOjkYOgp9iXsCHsThtKBAUxkijymXyYgPh9oDCN5o+
         xvIsFK9IB+VLUZyaLsSDMdzOybE1OCDlCEk1wTAz6Bqha+iVNZHWTxJFHzSvtzNy0X6d
         SY3oo0thHc/9/p56Of8NkxRk6FOXtho/wGtSvrXzIhbK26oelX/W3z20oNa3SQ+cM/e2
         16R7VFZ3giXug4AkWO7lWmkx0+RncCjZ3LjPEEqPr2snAmFkFozt2yzsGPa1OgJ7hECT
         u3Dfj+FptcF/2rAvWES01bLYLiDY80WJXyKPiaO6lFS31N3hg+oHH/h60z8Mq2/h+3Kn
         +7Ug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ADiqp8Q8oIkNq0Y1YBDqpHDNdroN0uhjxO4Lxx+HINc=;
        fh=Ggaydf/wMtJShVeAjYAyI2dLXgyEuZyEA6nvw4BfKuU=;
        b=gCUzHrNvNvv4vYhNrIG98nxwNA9zwL+cwd5ObgKrZEdsoo4VkOvoNnjABe4Xvrzsru
         arn/np+pxYMYMe5CCS1kNe0HW+JXrwOsrK1Q1QEb3mhyhZ0ZbKTclzPDxmS6fuHCxNqb
         LgTRes2L3bBm8XMdifYRfohx96L3rrcb5l+j5hGqT5rqTzWucaRk81Vf2q3oe+4PcL4L
         Qtm1JIOzTCLdYNc6LcZPmpZ0KReDh/BK06QFumlSM05xHm2Y79kaqnQbtLDsoM3qBrst
         rWcGA66RDBTcgQev66j9N65egATHgXbhWTil1R+4i8LienKBfGl40oCbVkvnWYhdn/so
         QOPA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797093553; x=1797698353; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ADiqp8Q8oIkNq0Y1YBDqpHDNdroN0uhjxO4Lxx+HINc=;
        b=la+ZZYwSoNSySr6wWppABvj6LMfu4WWn5NnxKjlRM0xQLL+iVTTSDYKVBcMeDXvWBM
         bz3f+BctxMLJk1rXiARz0TRSPlHY9O5xXe9d3vuy6Xs4SWFtICPuidowZ0rwnX/J+r/6
         1TwzykM8osBA9DdDAi6ICUwM9c1rz7P5mTWLe8LSHpt2kPt5FMGaugsO+PrGfoSpX4b0
         zvYJXOnTg6X9bNnSoZr/D60Q2AxmMTfOuy0SMKbVESPx1ZzI44gDwloGwUn9alDgHnpo
         fJ5Tp2YNAKOVPPnLUvxkqVC3V2qIL9T5GjgbAbNoPlC64hlsHU4xV0iuKK1Sl2dRnqru
         ZOMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797093553; x=1797698353;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ADiqp8Q8oIkNq0Y1YBDqpHDNdroN0uhjxO4Lxx+HINc=;
        b=SyiG3ND4iu/7hMYrNsoJ2p/fc7v1trOiJQgHV1pYin9xKH/o13pVUM93lYtJEVfIf9
         hQ6Suld3AAmcFeKNkKMJotKBWQBWPdnZ8BcM5HTumSiyJfozEUrkp/X5H71oX8AajKu3
         vZXXMqqeYlxcIrM8lvrEaR6RyoCC3oCQHiO3WZ+e5EWEcSm7hH3ds3vKrmduyiOC9QLf
         Kb4lz3w43Xm7MEGLiKrmVE2JI44EqpxfcSpUWkuxnahh+Py+x7rFAEPYbPa05wJax57T
         6GM+L2YiLGzn8hDX0l6XzVG4qGgUvfwQLBZmITNmGiq39oGcWqDcgG9TUoXHEfWUoAPa
         ZZeA==
X-Forwarded-Encrypted: i=1; AL+hErEAwD+C5p+1LtXa6bbtpjOTTnRjT1fvo0kfd4EmTzxKaXvkXxH+++hbo13XOb9YEyn6WKCgsxoxl5N0SCj9@vger.kernel.org
X-Gm-Message-State: AB4q+uHqB/x6bdG7o4UR7t1K/Gp/Q5JUTwk6p7ptjYrwMOzVEC4Hs1f0
	c0+gLAlETg4dGLZiHoZxYXgT+pphQ5kS/SWpZ4kyRmsw8wLcpts0hfmnXmo0bPlXmTsP0+EWfbx
	MwxWv+gl/nHgjQNOcq/5lgZQcJx0JgOo=
X-Gm-Gg: AZFdTZcpwAvn1HN2OH+1bxlsjLmPSafn21Ppvahy3RinB8Z5mzuqireK3So/3f34PkG
	Rn+Ugs6RlWMeBViE0jyp1KLDkN/B/atAIohPxWkO7tlB2namNd4EQxw+f/hArr49b9Hnmpv/x6x
	dDLLm2R2M+HPSS8pGi5/xaOeAV9lS3zm/H/+VeZXLwYY0kiMbeLozavfaxkp7173knmYA335MOY
	RT2E9LZuOl8gFDkgcnfw0l7yQ0VwZM7eHkpdugQewQSRQpK9KTk+vjM/fI3QKwBHFPrTYV3hl2X
	MhCk8GvSTzcgxC3mbpZWneE5M24Ky8N3IoO33pKMMoiY6Mp8ga/gnFvTAnyoxSLp//jHNS+UsFp
	FRsm1XpO1D17FiaiyXrWqnLzdJK/9cYtEjNwueUEly6EY1eagOQZPacGsBKgdZYMDFvQX5g==
X-Received: by 2002:a05:6402:90b:b0:6b7:b872:27a0 with SMTP id
 4fb4d7f45d1cf-6c3c58fc3e1mr638174a12.21.1797093552760; Sat, 12 Dec 2026
 08:39:12 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209143951.211723-1-koray.fra@gmail.com> <f55ec025-dad7-479c-8fe4-747a298d8906@app.fastmail.com>
In-Reply-To: <f55ec025-dad7-479c-8fe4-747a298d8906@app.fastmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 12 Dec 2026 17:39:01 +0100
X-Gm-Features: Aa3M54quFMqeV_uvHpb82bOvzbqTD8kjieoRRmgl3VYHZKxMpwonLI9AT0-cEo8
Message-ID: <CAOQ4uxi5Y3_jgt35JiVkAFOEmKnL0e7Q4Z68_tTkZRTdRBDoEQ@mail.gmail.com>
Subject: Re: [PATCH v8 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API
To: Chuck Lever <cel@kernel.org>
Cc: koraynilay <koray.fra@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>, 
	Hyunchul Lee <hyc.lee@gmail.com>, Paulo Alcantara <pc@manguebit.org>, Jonathan Corbet <corbet@lwn.net>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Miklos Szeredi <miklos@szeredi.hu>, Eric Biggers <ebiggers@kernel.org>, Theodore Tso <tytso@mit.edu>, 
	Jaegeuk Kim <jaegeuk@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J. Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org, 
	linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> These posts are getting to be a nuisance.
>
> The size of the change logs above suggest this series is not
> ready to be merged, let alone reviewed.
>
>
> > 2026-12-09 14:39 [PATCH v8 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API koraynilay
> > 2026-12-08 17:45 [PATCH v7 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API koraynilay
> > 2026-12-07 23:51 [PATCH v6 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API koraynilay
> > 2026-12-05 14:23 [PATCH v5 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API koraynilay
>
> We have a standing policy on linux-nfs@ that states new series
> versions should be posted at least 24 hours after the previous
> version to avoid overloading our reviewers.
>
> Each time your series is posted, it triggers a bunch of LLM
> reviewing agents that consume tokens someone has to pay for.
>

Hi Chuck,

For my part, sorry for not noticing the linux-nfs spam, but for the most
part, I think this is definitely fsdevel material.

I did ask Koray to slow down a bit and do some offline review cycles
with me on github before getting back with v9 to the list.

I do have a request specifically from you though.

I have prepared a cleanup series to sort out some of the mess around
the semantics of the api and the new CASEFOLD xflags [1].

The main point is a change of behavior I wanted to run by you.
Moving FS_XFLAG_CASEFOLD out of FS_XFLAG_RDONLY_MASK
so that ext4 etc could set casefold also via the xflags api.

The fs where CASEFOLD cannot be changed already deal with chattr +F/-F,
and now apply the same rules to the xflags api, so a user trying to set
it may get an error rather than having the flag silently stripped by
the vfs.

Below is the full commit message of this change and a link to the cleanup
series.

Do you see any problem with this change?

Thanks,
Amir.



    fs: make FS_XFLAG_CASEFOLD writable via the xflags APIs

    Commit 3035e4454142 ("fs: Add case sensitivity flags to file_kattr")
    added FS_XFLAG_CASEFOLD as the counterpart of FS_CASEFOLD_FL, but made
    it read-only in FS_IOC_FSSETXATTR and file_setattr(), "keeping the new
    xflags strictly a reporting interface", while FS_CASEFOLD_FL can be
    changed with FS_IOC_SETFLAGS.

    There is no technical reason for that difference.  FS_XFLAG_RDONLY_MASK
    is meant for flags that are read-only on every filesystem.  Whether
    casefold can be changed depends on the filesystem: ext4 and f2fs can
    change it on empty directories, while on other filesystems it reflects
    the volume or mount state.  Those filesystems already accept an
    unchanged FS_CASEFOLD_FL and reject a change, because chattr writes back
    all the flags that it read, and the same applies to an xflags request,
    which the VFS translates to ->flags for them.

    Remove FS_XFLAG_CASEFOLD from FS_XFLAG_RDONLY_MASK and from the flags
    that are kept from the old attributes on an xflags request, so that
    FS_IOC_FSSETXATTR and file_setattr() can change casefold wherever
    FS_IOC_SETFLAGS can, with the same rules.  In the UAPI header, replace
    the block comments of the case handling flags, which say that
    FS_XFLAG_CASEFOLD is read-only, with trailing comments like those of
    the other flags, and mark FS_XFLAG_CASENONPRESERVING as read-only.

    A read-modify-write of the xflags passes the bit back unchanged, so it
    keeps the casefold state as before.  A request that sets or clears the
    bit, which was silently ignored until now, now changes casefold or
    fails with the same error as FS_IOC_SETFLAGS.

Thanks,
Amir.

[1] https://github.com/amir73il/linux/commits/fileattr-fixes
