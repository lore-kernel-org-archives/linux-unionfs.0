Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796393153;
	b=FwsmEcC0PElWQeIEEKcChKV72EHYGco//CiVDgNwKwXFKqUwszM4rcuA5gl6nbZVvVY3
	 VYe5pPsBgD6PVCDGLX40a3OKezLScFrRlDQHHT+Oz4rsz61gio9rGsz8QxGEoGusjE30g
	 8GBzG32vgPLP6TZgfck9Ey57m1o/i2r0lGR6RYhscQxf+ijAJLlBEMpDW7nlGXtOFvs+J
	 Luo3rJAAIo6fY1kOQIUY8mAC+kT1qDDJrZ1hlFFP+9UiVwi2JEWY+eeZQ2qTH5KpmJSg9
	 2C7xvQv2gSvLOIJBo8qkGYDWdgebuwDcxj2P5KW+Xhb5yjjdRBsvvlgCmHwiZhdCnCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=4PkmDat4McHOKybarwliD/j/dyWrmlJIHpFHbZjmfyQ=;
	b=uy/VDfKHqc15BskSw6EP5YxnJFWKq3WkUcow0v4KAxvEbsBLMKwsC8xn4XNMgwZ2c013
	 RsDGvfXq8ZZFkDJ/3jy/TYbZDunI5RBIJZdsUUDP65IopyKmjwhVjWHLBrcrRnGPw2cbN
	 r5dn56XiV6zNNMmfdiHFfuU+xIGCXkEbhLaWosb91jP7E6pIjCaCniAtv1imGmQmxheWh
	 ua4e+CWi2zrUO58lscyRfmIB+q0dAYxXPtNcYYkC7E3I6qqcwejNZTh29M3/xjgBFLx9M
	 KfSQV4Z5oMBM7GlZt/e3RkyA1mkcx5vMLTtRPo2HgHU9cRfYETh4Qhf4urmXeM+POtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LItddZzQ;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92171606A32F
	for <linux-unionfs@vger.kernel.org>; Fri,  4 Dec 2026 14:05:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92171606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LItddZzQ
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a42b34e930so849537f8f.2
        for <linux-unionfs@vger.kernel.org>; Fri, 04 Dec 2026 06:05:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796393151; x=1796997951; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4PkmDat4McHOKybarwliD/j/dyWrmlJIHpFHbZjmfyQ=;
        b=LItddZzQZsyAS46C1kpMkpniyHK11lxrVoYe2okhpSTQJFipsJp8Vxp898K6QB9OY8
         DewQgSp5dYKdPHqLNJooVJSYFbAECR8XzSs3Nc+MW+jRz1eukFa950mYp/x4hEC9nUI+
         lStXjh70Bry20YRLib7nH1T0iV1b0NrGPRbhvGZppPD/kV6HIa2TWDKvZOqjNZ5R/GGP
         A0p6Q4udTGnXxAZ319KTMCm2vQE98cWHXIFwOcfLtULjBGIL6md/6XvBmNqXbi/Wg0ok
         tUdZcViFDlu1Hbrvy3iuNKRVqLyOLRSCbsi4dPK+oBPAlYqfEd8H1HiMdaqoRFWRUpt1
         sAMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796393151; x=1796997951;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4PkmDat4McHOKybarwliD/j/dyWrmlJIHpFHbZjmfyQ=;
        b=pS00+f6MxDfFSdRQ1jP6pWaZliFbOPBiPD/+kKQrCJ/IwVAm99OgBCgQgeBrYUlMlL
         soaU+vF1TGSARygao2620pro+/1S3bgxFJr19Ug1dvYNKmjcdwB6q1u51D20cwUAm90p
         J25tL2xpx24AXJ5pGNkMIxLzNj5S1nGNpyZBoQCyMfng1TIBoi460DmxtfwQl6dcrqH6
         pbwV84/EVX/k0Rp1AhElajOB8lAJYtnMUTR7JmOQ2m6ochnVrs6fpKyWRr0cNEW0Zpw3
         34twkjr6IR7oxdf11licxYyGytOp5hJQBejd8Ba/mpEJ0PI0CSJj3R7ZRsqTEcsnnXE6
         725g==
X-Forwarded-Encrypted: i=1; AL+hErHYPIPIEP/sYaL3dwLEnjzpT0OChTxQ8MVU92UB30VSQ2fa3r94ACuyMsUjAGymJLWO6tJQbKra60cmtuao@vger.kernel.org
X-Gm-Message-State: AB4q+uEPTTr4xxN+lkEL8rFAUftSkW81e9gRxC0lnnbGyVQUgymUtIFT
	kX36JRJ9d9yUemVhv1Ub9GCvuH2ATKZSIF+ePe1/4SRqswzHY3tMbNKV
X-Gm-Gg: AZFdTZdJL3US0R3C9hq8gh0K8+7BblltDldsVS4O/K0BxGRqn6gm73AZbXfJTw1sbL+
	br4AwJjC6/6s8ZeYFgqW019eKiqyafBL6eb14G0/FRJVU5hwv+HKQHHb2dbZHF8FcsehAnHqITa
	sjrMGuSwk3g86AKlcKKCXQgXlyiEWDv9QJuEfKtCX3ykzaRH78V53iKTxcMtaCjUqtaM3BC5rJG
	5xuIX0MEFKJLT83B8osW8T7MBEVEKxikbPhUhU1DNG6dqPsunlf2WXu6poYvFgyn4aKHpLGcZ8T
	l0OySFAPqERUmesc8l7lrNlZvLB08P4Pk1aG2H3auea8Qqa5XXzTSzpC/90GntwTO0sotpkDBuQ
	qRqrV9xLV3ivXJg37dKil46LO1rGEp43iaWKPnlsFzjY/+HQ+tVtl0kuoFVRcY59M2/TnsR69F5
	1iJ3e5G+Dm4+L0JqKWaE1JQ0UoPNKG8DacQ8oLiNiQGW278gNthdjuebFO1LV4oBQVvyM2F9AcT
	rZhKG0uQnWyYvssKp8ZsLZrZhSjdo9bZgBspqbo2NbsA8eMULsnqmmH7zXavTc9/WpZENDJhTQ7
	jr4Mwq8g9qQwymzpg3jPYkVONlAeNpwRN0BOhDB2U6N1Ad0t
X-Received: by 2002:a05:6000:1a8c:b0:4a6:4ac6:d952 with SMTP id ffacd0b85a97d-4d1ea69e301mr4586671f8f.31.1796393150290;
        Fri, 04 Dec 2026 06:05:50 -0800 (PST)
Received: from localhost ([130.192.98.149])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm5951124f8f.22.2026.12.04.06.05.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 06:05:49 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=4c3071dfff439c2a6d5f9b61affb31cc27a5745e3203ef85cb4c5fd4140c;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Fri, 04 Dec 2026 15:05:38 +0100
Message-Id: <DNC07ZA7HW2M.1DBPWZ3RCS4M1@gmail.com>
Cc: "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul Lee"
 <hyc.lee@gmail.com>, "Jonathan Corbet" <corbet@lwn.net>, "Eric Biggers"
 <ebiggers@kernel.org>, "Theodore Y . Ts'o" <tytso@mit.edu>, "Jaegeuk Kim"
 <jaegeuk@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>,
 "Christian Brauner" <brauner@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Jan Kara"
 <jack@suse.cz>, "Alexander Aring" <alex.aring@gmail.com>, "Darrick J .
 Wong" <djwong@kernel.org>, "Andrey Albershteyn" <aalbersh@kernel.org>,
 "Miklos Szeredi" <miklos@szeredi.hu>, =?utf-8?q?Pali_Roh=C3=A1r?=
 <pali@kernel.org>, "Lauri Gates" <lauri.gates@gmail.com>, "Christoph
 Hellwig" <hch@infradead.org>, "Dave Chinner" <dgc@kernel.org>,
 <linux-btrfs@vger.kernel.org>, <linux-xfs@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <ntfs@lists.linux.dev>, <linux-nfs@vger.kernel.org>,
 <linux-api@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-unionfs@vger.kernel.org>
Subject: Re: [PATCH v4 7/7] docs: add fileattr API documentation
From: "koraynilay" <koray.fra@gmail.com>
To: "Amir Goldstein" <amir73il@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261202215427.798262-1-koray.fra@gmail.com>
 <20261202215427.798262-8-koray.fra@gmail.com>
 <CAOQ4uxj8apXMryrEe6rxr3J-GxkosQi0_bswBebe=+Q4Nwr2Kg@mail.gmail.com>
 <DNBG4CTMANHS.3R8P5B5RXPPKW@gmail.com>
 <CAOQ4uxg0uUY8WAS8gZtmVwdkVNwwVt+wknYh3OxCmD89SyOc=g@mail.gmail.com>
 <DNBGY6MXWJKQ.2CUSAV3EEWYWB@gmail.com>
 <DNBH43REY8LD.3M3FCVP415K61@gmail.com>
 <CAOQ4uxhTgXAvinFnbsdt2XkBiBXtJUXUk4X6XSu9Wpg598QaYA@mail.gmail.com>
 <DNBHRDG9W7P2.3O58E7BX732IA@gmail.com>
 <CAOQ4uxgDr2ENDzRN8CpOZw6VVvr7kLbFjw1qaTtN=Y7pn_-P8A@mail.gmail.com>
 <DNBIELTZPYTD.3DYIH3G2S1GWY@gmail.com>
 <DNBJCCVIF3ZQ.3TWT8QZBX62DS@gmail.com>
 <CAOQ4uxi46-TQ5LG7tLH9GEoepfBnWmBTb4EyXB0__69eASjpVg@mail.gmail.com>
In-Reply-To: <CAOQ4uxi46-TQ5LG7tLH9GEoepfBnWmBTb4EyXB0__69eASjpVg@mail.gmail.com>

--4c3071dfff439c2a6d5f9b61affb31cc27a5745e3203ef85cb4c5fd4140c
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Fri Dec 4, 2026 at 10:18 AM CET, Amir Goldstein wrote:
> On Fri, Dec 4, 2026 at 1:52=E2=80=AFAM koraynilay <koray.fra@gmail.com> w=
rote:
>>
>> On Fri Dec 4, 2026 at 1:07 AM CET, koraynilay wrote:
>> > On Fri Dec 4, 2026 at 12:45 AM CET, Amir Goldstein wrote:
>> >> On Fri, Dec 4, 2026 at 12:37=E2=80=AFAM koraynilay <koray.fra@gmail.c=
om> wrote:
>> ...
>> >>
>> >> We are talking past each other.
>> >>
>> >> I didn't mean to remove any INFORMATION that you included in your
>> >> docs, I just proposed a compact format for the same exact
>> >> information that was in two bloated tables inside one compat
>> >> table, so I ask again: what information is missing in the table
>> >> format that I proposed?
>> >>
>> >>> >  | ``NOCOMP``       |   -   | RW  |  ....
>> >>
>> >> is a non converted old flag entry
>> >>
>> >>> >   | ``COMPR``          | RO | RW  | Compressed file flag.
>> >>
>> >> is a readonly converted flag
>> >>
>> >>> >   | ``BTIME``          | MRW | -  | Birth time.
>> >>
>> >> a masks only flag
>> >>
>> >> What information does it not describe that you want another table or =
more
>> >> columns to describe?
>> >
>> > Ah, I'm sorry, yeah I understand now, that makes sense.
>> > Basically it's "concept" "xflag support" "flag support" and if someone
>> > wants to see the actual macros they can just grep the concept string a=
nd
>> > find both, right?
>>
>> Updated: https://koraynilay.neocities.org/vfs-masks/fileattr
>>
>> What do you think?
>>
>
> Awsome!
>
> Things to improve:

Updated: https://koraynilay.neocities.org/vfs-masks/fileattr
>
> 1. The order (by bit order) makes no sense.
>    I suggest to order similar to your seconds table:
>    Start with BOTH, which are likely the most important,
>    followed by XFLAGS only, followed by FLAGS only.
>    Those are arguably the legacy least important and when
>    a legacy flag is converted to an XFLAGS it goes up the
>    list because it is obviously important.

Added the requirement to move the line up in the "Adding new flags"
section.

> 2. MRW: Read-write only with masks.
>    I know I suggested the name, but now it looks a bit like RMW...
>    It would read better as RWM (Read-Write only with Masks)
>    and would look better in the legend.
>    I am indecisive about the desired internal order in the table for
>    XFLAGS-only vs. MASKS-only (RWM). With PROJINHERIT
>    being the last in the BOTH group, this order also happens to
>    place PROJID just below PROJINHERIT which is a nice outcome

I used RW/M since IMO RWM reads even more like RMW than MRW.

> 3. Some flags are implemented by a single filesystem, e.g. most of the
>    XFLAGS-only flags are XFS-only and HUGE_FILE/EXTENT/EA_INODE are
>    ext4-only. You already note "(XFS)" for REALTIME and FILESTREAM;
>    please do that consistently for all single-fs flags, so readers know
>    which flags are generic and which are fs-specific.

Added the (filesystem).

> 4. FS_RESERVED_FL is reserved for e2fsprogs, it is not a file
>    attribute and has no place in this table.
>    The "Reserved for ext3/ext4" comments in uapi fs.h are historical
>    bit allocations, not descriptions. INLINE_DATA, HUGE_FILE and
>    JOURNAL_DATA are real attributes, describe what they mean.
>    EOFBLOCKS has no in-tree user, so it can be dropped or marked unused.

Removed these.

Thanks,
koraynilay

> Thanks,
> Amir.



--4c3071dfff439c2a6d5f9b61affb31cc27a5745e3203ef85cb4c5fd4140c
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRJ2XvJtXGwULYEerQ0bnTtJTDoOAUCaxLIswAKCRA0bnTtJTDo
OJtRAP9XbZjGAPFn5XGS5wRcIVm1Yl+wSwraGLxoKivpov7IFgD/UxDY/Z95lKUE
gToRcZylpsCkSPCvrzEHSOD4tSVgBQ0=
=xF7/
-----END PGP SIGNATURE-----

--4c3071dfff439c2a6d5f9b61affb31cc27a5745e3203ef85cb4c5fd4140c--
