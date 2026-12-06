Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796567389;
	b=qw/VyERPcjougqgIzmlzBeMKNdPyL4EdUbrMncJXCl46C/lUinE8YlDCXmG52QVh8vbZ
	 hoXqYPXxjjQs8VQZfcnNIzYe2Ypws1+65wf6HL4WUa5L/bkeIXBX+oZLiN7O6rawFE4d2
	 XBNBvvdR1sK8/8m2eh0RR6m32z7uVdaAIGnoUzm5noV/jTxqvFyanXtNatZ0wpbLiSqQV
	 jG/Yf6vTIVyK+8A/gtCTLMOYQSI33yCxSdF1jidUUxZEFpB0SksYFiXi2Ueq6EuSRWDQC
	 Yja7yYc3vr+gYSH3s86wEuQtEJyw5/xNxaQ5VsZDzIyNoVPmCmij0m6kst4aAcU9hEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796567389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=DjKqPUPUJXAtCzzV8pMJFqZ0uOiJrtOJaXOmAJJ4ed8=;
	b=CA8ecn55/ZKG9TNuTQU0bw4CkIsfzcDP0KfcDmF1hbzjBLh3MtOwFk8lFyT0wdJ3kfpT
	 QSJ1oLo1jDNKebMDBmgNmL12oGNq2pob+WlUnuKbNpDvnDsCXleZ05SnOdJgazdfmJqFn
	 LHw0fbbvohNOvT8w3RtyrMWRFnaKZIu1OrIudyX/HmXYncZmzwHPhajRRQAP9pMSvXSr7
	 TuStiQgABdqlv/de1Hd6h2jO9yCPy5R8VptdJKn//E64+k/BWfNrjSCesGrx8qoz3OMUd
	 XDyq8daQC9KiZsJy75syPfeuBdmkKQNtNyXS7SMNo2ogGmowZpoowheLrNEbFqE3mwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r3kvn2+v;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DA72606A324
	for <linux-unionfs@vger.kernel.org>; Sun,  6 Dec 2026 14:29:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DA72606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r3kvn2+v
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a357b1c649so1402009f8f.3
        for <linux-unionfs@vger.kernel.org>; Sun, 06 Dec 2026 06:29:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796567388; x=1797172188; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DjKqPUPUJXAtCzzV8pMJFqZ0uOiJrtOJaXOmAJJ4ed8=;
        b=r3kvn2+va/0vIN15MJfj05SKSnUtYRTcQsbQI1vwmVptjO0+rSJzwsGe9Zd+TvZOWU
         fgH0puhqJRawfH+DgdBbmmpK6StJ331rzy/dpUsh0BX8M+3PLHpTvN6R10RlUnKTFjwW
         ljVJnuYBr5kTrgMgIoYRMJ9j5OIoc7Z08MNQ9li3mpwJDPZrDnEK1UxgIe0901ZVZx5P
         1k77CIpcjFLTuArYq5XF3v5r68k64W0A0vNkaEICZKda7+VozUlO06D9a2nAtV99Qztv
         hECUndCF9HHIgM7/RXnaiNwOj6XweTqXQIsWEJ0nyfeuQU5ibK60AcV6uZLxhdcz62A+
         6F4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796567388; x=1797172188;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DjKqPUPUJXAtCzzV8pMJFqZ0uOiJrtOJaXOmAJJ4ed8=;
        b=nbWrDNjdo8zox6NfnA0SAgtUXbQFeO6JUac8DtZ0VRsT4zsDQB8fGI+ryqSt1LUB9J
         j2YRrGVwWyAWrCSfXAOPzib0kscp0lHIZJV/LHSijp4hQjf6F3JG3/fua6PkwRQZTqRJ
         GT4o4Pctsn/0mLOQVrGS9iSEY4F2bY/GmZebiAoqiWXutoqfcrDVNt5lZIhue/8iQa/r
         Dy8N7D7Vrs3thuSofUL9csoAdEn9QMbAybx/Obj8RgDlR2ZQ3/CbUB/WReqfyB2TjJpE
         1PB5n3gMKapk4DPbfD8JABRFCFDqIQR6zbPgHrQH9+iSk3yqRyYYSG724O6oLz7e58q+
         063A==
X-Forwarded-Encrypted: i=1; AL+hErERfg6fiQKwabdoreMZwojXU44ERCBpUmMdrREVVCNv7RpZiW1TELx+ZExvkAgYs409cM0p+cLNgDI36D1X@vger.kernel.org
X-Gm-Message-State: AB4q+uErgN7hCtZDgeR0U9AcZhm8aoGGgvi5UdhFttFtRZ88tDyfZE5Z
	0M3gF4DqAdY6qI5wgZ/kTqCi1AddvFKlMh2F3rS7pcwba4DNffmoHs32
X-Gm-Gg: AZFdTZc5s8uxlsjtgnBQALcl5Tboe4M9d+Y9d/WgiXhuimYwoRuqg0pEw4Eq95euop2
	XM26hncoD3U2nJoTICOy/VJKoYFWSNkbSQAhFPKSl2fEdHao7J289dwCrNNJxkULkUwIZpAeMeE
	0I0URJH1BNpoz9AoiVh+Gq57QswnC4KTexsOl8S/WMTeRijh1pJh0BzVxeP6ndf/Cy2skNVqvFs
	kj7Nl7lzb0lKUEpl9j7KR6xkuvTSb7r66U66dHqMWPX9O0rDOXzmqZdQdptbfJnhNDm45MAAGkJ
	EPZA+8Ay5GsnAbj3W9WGF8hawaGhQBKh6IHUkHF/Y9RwUNhI5blIT4zLW0T/FyCbJd1r4J+xCvH
	uQjN2VhHEXNdU2ovYBzfmvkCSytlFTXtOKhkoCFWXxuqqtCiEpaxEagcYTzwoi6Lg07q9VJLvrj
	dSfjnPC0DDoiUMxMkr6OcBfshB9Y5E3IG/MFs00JCOkrEIS6w5D4PNpbyz5XaeHjpgBSo9h1RF4
	QJbWGZpnM0W6H0iltubs7RJmdlJTN+SPIq5apLFKz3Kjq0FmrF9CMlmr909hl/+TqXYVIndyPIt
	gzlUK/VuVsTleGKwfWmvFIRf7A==
X-Received: by 2002:a05:6000:2b89:b0:4b3:71c7:42bb with SMTP id ffacd0b85a97d-4d1e8dbce66mr9927899f8f.19.1796567387740;
        Sun, 06 Dec 2026 06:29:47 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm16730155f8f.55.2026.12.06.06.29.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 06:29:46 -0800 (PST)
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
 boundary=c4d8628c26869009fce83ea5a937ac2036bfc2afb8a38f520889e6215919;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Sun, 06 Dec 2026 15:29:45 +0100
Message-Id: <DNDPZIXV4CRO.2OPATIGRVHH6L@gmail.com>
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
Subject: Re: [PATCH v5 05/12] fs: add initial implementation of xflags masks
 to fileattr API
From: "koraynilay" <koray.fra@gmail.com>
To: "Amir Goldstein" <amir73il@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261205142411.164484-1-koray.fra@gmail.com>
 <20261205142411.164484-6-koray.fra@gmail.com>
 <CAOQ4uxhU_7_pRX91biiXQerdctQ9SPRgKdf4cr7_tXfDPYtKoA@mail.gmail.com>
 <DNDPH87WBLH2.284OXDVVRDM0Y@gmail.com>
 <CAOQ4uxg=8cPpJZzg62P8PNXe623VoAvBN6x+vLdr=b6paigq0Q@mail.gmail.com>
In-Reply-To: <CAOQ4uxg=8cPpJZzg62P8PNXe623VoAvBN6x+vLdr=b6paigq0Q@mail.gmail.com>

--c4d8628c26869009fce83ea5a937ac2036bfc2afb8a38f520889e6215919
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Sun Dec 6, 2026 at 3:12 PM CET, Amir Goldstein wrote:
> On Sun, Dec 6, 2026 at 3:05=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
>>
>> On Sun Dec 6, 2026 at 2:22 PM CET, Amir Goldstein wrote:
>> > On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com=
> wrote:
>> >>
>> >
>> > fs: add initial implementation of xflags masks to fileattr API
>> >
>> > "initial implementation" is too vague, this patch implements
>> > the vfs parts of the fileattr mask api so just say so
>> >
>> >> Add read-write and read-only masks to the fileattr API to let
>> >
>> > to the vfs fileattr API, to avoid ambiguity
>> >
>> >> filesystems advertise their support for specific xflags, like
>> >> statx.stx_attributes_mask, and to let userspace specify only which
>> >> xflags it wants to change without needing a RMW cycle.
>> >>
>> >> The masks have the following semantics:
>> >> - read-write mask:
>> >>   * for filesystems: advertise which xflags they support changing
>> >>   * for userspace:   specify which xflags it wants to modify
>> >> - read-only mask:
>> >>   * for filesystems: advertise which xflags they support only reading
>> >>   * for userspace:   ignored
>> >>
>> >> And they should be filled according to the following:
>> >> - GET:
>> >>   each filesystem that wants to implement this new API fills the mask=
s
>> >>   according to its supported read-write and read-only xflags,
>> >>   then:
>> >>   * for boolean xflags: it fills fsx_xflags with the current on-disk =
value;
>> >>   * for value xflags: it sets the xflag bit to 1 in fsx_xflags and th=
e
>> >>     xflag value in the struct field;
>> >> - SET:
>> >>   userspace fills the rw_mask with the bits of the xflags it wants to
>> >>   change, then:
>> >>   * for boolean xflags: it provides the xflag value as a bit in fsx_x=
flags;
>> >>   * for value xflags: it sets the xflag bit to 1 in fsx_xflags and th=
en
>> >>     provides the value in the struct field; if the xflag bit is set t=
o 0
>> >>     instead and the value is 0, this informs the kernel to unset/clea=
r
>> >>     that value (if the value field is non-zero it should get rejected
>> >>     with -EINVAL).
>> >>
>> >> To achieve this, add fsx_xflags_{rw,ro}_mask fields and {has,use}_mas=
ks
>> >> selectors to struct file_kattr, so we can know when a user of this AP=
I
>> >> (userspace or filesystem) supports them.
>> >>
>> >> To eventually make both non-masks and masks programs interact correct=
ly
>> >> with both non-masks and masks filesystems, add:
>> >> - fileattr_set_{from,to}_masks(): convert between non-masks
>> >>   read-modify-write API and masks API;
>> >> - fileattr_set_convert(): handles calling the above helpers as needed=
,
>> >>   then calls fileattr_set_preserve() if neither userspace nor filesys=
tem
>> >>   has masks.
>> >>
>> >> Note that this is only the initial internal VFS implementation: it
>> >
>> > Drop "initial"
>> >
>> >> doesn't include any changes to UAPI yet, nor does it include
>> >> FS_XFLAG_PROJID, so with only this patch it's not possible to set the
>> >> project ID using masks.
>> >
>> > odd remark - user cannot set anything with masks yet.
>>
>> Should I remove this paragraph altogether or change it to something like
>> "Since we have no FS_XFLAG_PROJID yet, return changing it as
>> unsupported"? (or something else?)
>>
>
> I think removing it is fine. I don't see what value it adds.

Ok, I thought I had to say something about PROJID since it gets rejected
in this patch (because of course we don't have the flag yet).
I initially just wanted to remove the projid handling from this patch
without adding any special cases, but the bot advised on handling it
anyway (hence the return -EOPNOTSUPP for projid in set_to_masks()),
which makese sense so the code is "complete".

Thanks,
koraynilay

> Thanks,
> Amir.



--c4d8628c26869009fce83ea5a937ac2036bfc2afb8a38f520889e6215919
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHQEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaxVxWQAKCRDmj22qf5IG
XIYRAPj4jdlzT0jhLD+BT+G8B7JkX+pVADnt5oyqPca426upAP9o86oMjkW/zkYm
/OI7aMHZdMOrRwWq+YEKKY6s+s/LAw==
=vUK6
-----END PGP SIGNATURE-----

--c4d8628c26869009fce83ea5a937ac2036bfc2afb8a38f520889e6215919--
