Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796375945;
	b=gOJBmNuqN3pVnswFm0dEbR7NVv0TyiXuqNmrs7JiAP4I01UbzvHOtiXr6dUJY7F3upCn
	 3djacc0b9O9srEiceV6uGnzHkzZKTmu1BLj4NNWmrAAATEbZMyqAy/cFgoL6ErxWhAdfl
	 JU2uGp7O9ZFj6j6S5428kn8z4VAV88nrmJey6bFc+u2e1oEimHBHoge16LwxlPnOjMGOi
	 2Xf4ZYVemCopZ2m7beaxVlNm6ayR7I3VXLmwhLlfwWonn/Sbrj1xMduBc0+d8O5PSpIQW
	 +/AbVSDPGnCIQCp+Y7OwXUpXWVWKdmqJYuXRsB0I978aNa1luKFcMqanZQwoS8uNbdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9ojOxgU69py/fbQI9Ii8qG+WQ1cyUwNEFaIpbxt/7HM=;
	b=qW3Cpa2eYFJYmjTodADdcSi5uBlLrJG+sxD6HUuw1hR+ptFRCcSIWeYXl1BZ9cW5u+2F
	 Xg+moSZ+8Qw6UFgF8PQFvvdWRhXWrUq1fiUAkj5KO4G5WWRe9DZC9uum44dH39qTq30x9
	 p7jhbPTyjUQE5Vl0iL1lBt0roQSCDduxWnr9vmZFwDxDXWrJK1lHvO3LwpTCC5vDiayik
	 E0G6wXK2PhXth+CZXpLvsToG03aWaWQiGr1+l/nZybO/nT1c822M17XdZlwUZD0fYd47t
	 P4QKhH8RzEnWQQ0e24PC/8FO75t4KLHfmlg540ZkEeb71F94/rXYuOCvK1PuPJGhZbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g2UGmHPr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 258BE606A33D
	for <linux-unionfs@vger.kernel.org>; Fri,  4 Dec 2026 09:19:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 258BE606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g2UGmHPr
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b887ca9f5cso1035667a12.0
        for <linux-unionfs@vger.kernel.org>; Fri, 04 Dec 2026 01:19:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796375943; cv=none;
        d=google.com; s=arc-20260327;
        b=KvXjakVQ9BxwocSoDf6e3WtNSwsr0gb7TiuwOY0eVl8Hfbap/A+RKrbbfRNMg0+qIO
         rXf+gsYkttEKOcE6nGNpMR/pujiSh04Lj4fAm7EWcVzgkeT9w9btnfxFRABH7/pMO9V2
         kYTxBsy/bC27YvFlVuyJRyMeiiDX039Y4yhgdde7Lkncd2C3VjSr3XDVBDIuYNJRUEs6
         ZFYLJsKaY2+P9atmWn8Kqdw2wrSzTxnqC5HXud9+j96q2vuHIIjNVJLCDCWM8GUFPHqM
         jm0bRFEsrnqr1aPkyL3CDHrIAQBDPROTvRXHGkyRVpw/a2onulk0xvFgXZzD3e2q0F16
         holw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9ojOxgU69py/fbQI9Ii8qG+WQ1cyUwNEFaIpbxt/7HM=;
        fh=j3jJv3n2shIPls+vRKODZaf8NFHr3Jrcq3ZQxNOjq00=;
        b=pQNdrMDa2F/ypwXexMgKcLbJjPsuWgWTSo1x757BXVM5UGCx5Y/9TvnK4AHWi3L85p
         LKWniFQFdcfnxRtYYhbGAbPyvowhrhSz2xTJszKDp7juYaIOhi+sUCw1HqCT1TmGFSos
         1NCnvJFiO4YmstavX67f51Ty858Vg/4+dZkThPt+UrGuOQvzlE2WZ10GU5u8yleCiX9T
         LFsDDjc82bUX9lgRuKCriwPgkJpgQ7givvPamdhoEQaEboRj41BTEBb1f4oRJxIqGSn9
         IyIXwgbUjr8saNedZGEEhDArbbba46toLjKbmxwbeTlE0kTw5WBPT0khzlgV8GBKUOXF
         uvAA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796375943; x=1796980743; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9ojOxgU69py/fbQI9Ii8qG+WQ1cyUwNEFaIpbxt/7HM=;
        b=g2UGmHPrL2NV/nC1A+aTMhwmNrTeaC1UIUEXXPGppxxZgwcgPkEMUOb3aebHnpiJ6E
         Ah6aqY8xHjXCAbmgX0X7+wJEIt5GnXZp2tmE9Nr8nvEttVK9Oc9SkD7OMcQcfCwAtt9R
         9Rn8oZZNN8qthtghpg2b1RbsRCySGhYrirptjjzh8p5IOcTg7mTKCTGKaV5FL2EfQsht
         d5ymi1W1LCh6TWZSZWn5F1fPVbALCEd9vqPADrzdvs2HjrdeWencQqezcWbYa8SnJndX
         jt89JK2IUYNS6m6sopUAcZDWB27Grb/dtfxM8xznoasAW7RiFZGXQLnfFtiZ172UuvH9
         KqeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796375943; x=1796980743;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9ojOxgU69py/fbQI9Ii8qG+WQ1cyUwNEFaIpbxt/7HM=;
        b=NZK+iJp07MR9SpDwnzLE/t7Mh0tpxWTplPu43mIIJvkWXquv3f9U2H3ZzhzVjSv+0U
         FJFNiuYBn1WP8wWFqENU7KQm90OAMyGPCdx3RaquIurygWrWpiZCJuLjOHsrU3Yo1o1Z
         BkjzSuxXBGCxnO5fR7BAshu3yvy8u5WKGZBYqv9JHgp+/6OwAo648M1YcYCwPzulB8LT
         Tysia0/P91sRuBASdj9rP5e3Tu517g9M1BX/NtfeENWcYxF29o7ZxLvxn0HetUnIrOcR
         Z9xFbxqL2VbjDMSDjon1IHImPJbKwgEhdcMuY5zt7D0gzq1MpDip7surmnsLPjSSLKYa
         5FrQ==
X-Forwarded-Encrypted: i=1; AL+hErGINro9WhK7wYTCsZXBdBjadpRMslHivkJNfA9H3rXD9F5R4YaVEyVnWwpryVg5UBhR8dFZ5TrREiUUBpkl@vger.kernel.org
X-Gm-Message-State: APuU4Z+Z86/It/bvdM84SobRkKpw9n6ekOm7kNW6n3eHnenkEnymUi+Z
	ZLnwj+gxQj8JlXXPo42OZKecqM2I0rklvNTiCdxnRu0yG+zN6QbvTl1a+tbDG0VoFmfGmtXGVFb
	KHCrD5FaRYyq1Uje0sB1Nn0aSltVRQew=
X-Gm-Gg: AZFdTZchurvJEcPdHONQjgnVUHfe832DsN0xxxLbi2cn762yJEL5q5NqDOj7Adocy7P
	OOAwxv8yrul3sl0UczV+d6P5OunTSYKlzHgIsolU67XeBDOBhGM8f1qrZxUp8EZHjBggdyIC36E
	F8ecgpQRvQtu9Pjt1Z0yzSazbalqQIjnaEH8JePqUZRlUIQ8THu18iqVpSYIWn5gYacxvl/MgVb
	uXctDYojBGyZZBjPEdEawwJ0S/EFzTZCfs6xIojsftdZQ7QvVKS4hgNqu5y82absbZOgzI30LKi
	MYhREzTdVS2UCclPqwNZepfnCe521sfx/OAXxfElmctlUT5HrK9+q/gi225LtToZD5RQYp2lWHC
	xwSMt/5nxAmEXwrproDE7gCs0Aq4rFxvw6mUSBu+bqz44PTGHprhe16eyxd/K6CHiUN+xp2L/Qc
	LKtE7PUlPKQlfhUAE=
X-Received: by 2002:a05:6402:1f09:b0:6bb:2a86:1a31 with SMTP id
 4fb4d7f45d1cf-6bcc0c4d0damr812737a12.13.1796375943139; Fri, 04 Dec 2026
 01:19:03 -0800 (PST)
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
 <CAOQ4uxhTgXAvinFnbsdt2XkBiBXtJUXUk4X6XSu9Wpg598QaYA@mail.gmail.com>
 <DNBHRDG9W7P2.3O58E7BX732IA@gmail.com> <CAOQ4uxgDr2ENDzRN8CpOZw6VVvr7kLbFjw1qaTtN=Y7pn_-P8A@mail.gmail.com>
 <DNBIELTZPYTD.3DYIH3G2S1GWY@gmail.com> <DNBJCCVIF3ZQ.3TWT8QZBX62DS@gmail.com>
In-Reply-To: <DNBJCCVIF3ZQ.3TWT8QZBX62DS@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Fri, 4 Dec 2026 10:18:51 +0100
X-Gm-Features: Aa3M54oG9cD7ZXaSqKq3H0vdKsrSGJldKr5NNkZxC5hXQ5N1LIsJOv_pv39dmzE
Message-ID: <CAOQ4uxi46-TQ5LG7tLH9GEoepfBnWmBTb4EyXB0__69eASjpVg@mail.gmail.com>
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

On Fri, Dec 4, 2026 at 1:52=E2=80=AFAM koraynilay <koray.fra@gmail.com> wro=
te:
>
> On Fri Dec 4, 2026 at 1:07 AM CET, koraynilay wrote:
> > On Fri Dec 4, 2026 at 12:45 AM CET, Amir Goldstein wrote:
> >> On Fri, Dec 4, 2026 at 12:37=E2=80=AFAM koraynilay <koray.fra@gmail.co=
m> wrote:
> ...
> >>
> >> We are talking past each other.
> >>
> >> I didn't mean to remove any INFORMATION that you included in your
> >> docs, I just proposed a compact format for the same exact
> >> information that was in two bloated tables inside one compat
> >> table, so I ask again: what information is missing in the table
> >> format that I proposed?
> >>
> >>> >  | ``NOCOMP``       |   -   | RW  |  ....
> >>
> >> is a non converted old flag entry
> >>
> >>> >   | ``COMPR``          | RO | RW  | Compressed file flag.
> >>
> >> is a readonly converted flag
> >>
> >>> >   | ``BTIME``          | MRW | -  | Birth time.
> >>
> >> a masks only flag
> >>
> >> What information does it not describe that you want another table or m=
ore
> >> columns to describe?
> >
> > Ah, I'm sorry, yeah I understand now, that makes sense.
> > Basically it's "concept" "xflag support" "flag support" and if someone
> > wants to see the actual macros they can just grep the concept string an=
d
> > find both, right?
>
> Updated: https://koraynilay.neocities.org/vfs-masks/fileattr
>
> What do you think?
>

Awsome!

Things to improve:

1. The order (by bit order) makes no sense.
   I suggest to order similar to your seconds table:
   Start with BOTH, which are likely the most important,
   followed by XFLAGS only, followed by FLAGS only.
   Those are arguably the legacy least important and when
   a legacy flag is converted to an XFLAGS it goes up the
   list because it is obviously important.

2. MRW: Read-write only with masks.
   I know I suggested the name, but now it looks a bit like RMW...
   It would read better as RWM (Read-Write only with Masks)
   and would look better in the legend.
   I am indecisive about the desired internal order in the table for
   XFLAGS-only vs. MASKS-only (RWM). With PROJINHERIT
   being the last in the BOTH group, this order also happens to
   place PROJID just below PROJINHERIT which is a nice outcome

3. Some flags are implemented by a single filesystem, e.g. most of the
   XFLAGS-only flags are XFS-only and HUGE_FILE/EXTENT/EA_INODE are
   ext4-only. You already note "(XFS)" for REALTIME and FILESTREAM;
   please do that consistently for all single-fs flags, so readers know
   which flags are generic and which are fs-specific.

4. FS_RESERVED_FL is reserved for e2fsprogs, it is not a file
   attribute and has no place in this table.
   The "Reserved for ext3/ext4" comments in uapi fs.h are historical
   bit allocations, not descriptions. INLINE_DATA, HUGE_FILE and
   JOURNAL_DATA are real attributes, describe what they mean.
   EOFBLOCKS has no in-tree user, so it can be dropped or marked unused.

Thanks,
Amir.
