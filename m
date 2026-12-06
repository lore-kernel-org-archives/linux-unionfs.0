Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796566355;
	b=QC/tH1/B4E79jCVJZFjSt3F38Enyklx/2EqPkWC5iL5Ms3YxRadPHqgcL5wyRXsP6DUm
	 12nnsvWT5ZhSDQoe/IpNFBmhBzreK6OoXwsc5iFgWc8/VZRCIu8JpSE/J1gMhCP12UvcD
	 tBFeh2At2+7mPiXOkcjaVspRJXmCiK0dM8QNa6+zS2F+jPrzPOe7VMcCpcQb2sFm0GJNI
	 +DyydVTExEis3VuxyzL5cg77PPHtg5B0dK7J2BzHmfl58Dg36whEYjL/vlGr63yfwR40M
	 LsBDPUDuV5hK5QF6vCyyq6BfK2whijMu71SJRaeHIW+8wMPQxJk208bVwIOJ+/8gcRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796566355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+fG+k0nShPKo4+aED43UfgD/KnOk30C48La8Hq97tug=;
	b=YbpSHTwRNXTzCyUE+Ri1ZaWCtya74+skGvxU3Gim/grOahLbHpofZqIve7HEvIr7Wqpf
	 fGdlZsGF7o0m1LUxKbLnhSlMzsBBMr/CmYDJ/yPR2ygSNjld0YMmjSMo1a7+JsuU0cPNn
	 ItiJc470GjhY2IcY8KyK4EbssoN0axg/JSWXDUnog8yuWI53DtrX+fwCINS84yxcNyEFO
	 vra/ysHTCpAesBSgGdK8c8JMsD385rMywAkFyxwga8+ux1nzsVDc4MPw4VO58qUendPQC
	 gH88BhJ3oz/j2Ibf8lJqUQeki+znADPYnJu9JlREXy/dbOxju3iafaaOe6qpqAJKEcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hSpMwpIM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 471BF606A683
	for <linux-unionfs@vger.kernel.org>; Sun,  6 Dec 2026 14:12:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 471BF606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hSpMwpIM
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6ae305e3bd9so3538233a12.0
        for <linux-unionfs@vger.kernel.org>; Sun, 06 Dec 2026 06:12:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796566352; cv=none;
        d=google.com; s=arc-20260327;
        b=iuPfu3uch3xTEsxspB93el7ZdMzQXD+f1GCFfTGRPKyddOxSMtsSICkJlE70OvQ7oL
         mgYwI6hnmW56tVmQyOiY2EQqhulpaveud0hVLVq6Am62mkikDGVolNaQTSzHm8dteMba
         Z0GMb+727sTrRu9PMmzuAk/oB9OmKLQTJoeh5mjdIkBQWkuSgPDrAyWuY6ihyzENtGWa
         MrljBZnW+y7RqRdm8f+ybUU0U9a0WVCgkjdtYW3AxaaF4g9URuChPzAsxS1SizUIKfO9
         jihBmOMDtqIAMzfloYPgE7oPYfGjSpR0vSodYpz5utvHX4cMMt1KkGDZL0fCaTYhl7lU
         3k6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+fG+k0nShPKo4+aED43UfgD/KnOk30C48La8Hq97tug=;
        fh=a+WrM+AcN8BFbqc+gzlZqIwfr7bzxTM09ZqqJO9Ea/4=;
        b=JEippeT7fXI6kRLl6TcPAkKezF+/NmMUHbRn9L44XjkX10jw5NUYNaSO9YR45/SyVP
         rPHjcqvawAKV4NatiIQlAm2fXTzVw6ZqCobKTrbffKO7zMOmRDN5dDqIEUDm7E14g64S
         HrTj0JwVcLpx1dzvOD1Cr+B4ykPhJ7CUz4A0FvCCvO9yVWhtSVIFgTrr7T5Fk/XolgPt
         ymlV1VIxwb0DzXHpp0hhPuwPl4dHTTLz5buYOFN6t7T8yzvbMf/VbnkXeuSP9Vs7w0po
         cu3vdk8a1x0m+oIlu1antITeBTpYQmBs93ae08k/zXYZke8VSFu6Rpx2ZtPexzNyzMDZ
         NJgA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796566352; x=1797171152; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+fG+k0nShPKo4+aED43UfgD/KnOk30C48La8Hq97tug=;
        b=hSpMwpIMYnbEDLSY0293CBhOICvHQ9rTpEGa0shtH5l1IyI4ZGb2ZxXULOYz+jXgMo
         EH18pAWVbdIimZjKaJJ7+S2nPItgtXn/Cie9wj8fcqwomRUWNie1nqAAbN6YjkQkf7b+
         Ykg4sP4GZkAU2FsoKLnjNJv9J15no7vt0gY5dM9v+u6nhPYs4jET+M9hqF8DchyYrdjR
         bWC2mWLRlUJUzuR29ei/DrOclXX3wJwkGfWrcCL6tkd5FSr33HXe8G4kRPeCMeFeloex
         ZWCVjYDsnUFskgI6aUuBlJoLri+9XGT9TagZdVs+N7fyJUmgSmqQZXk6P5IvDGIVJyHg
         fY6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796566352; x=1797171152;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+fG+k0nShPKo4+aED43UfgD/KnOk30C48La8Hq97tug=;
        b=LtluJqU2tZ91/fcPXv52aj3vkduuUAMwxWNAwOO/BMr+MwvHz6SsX96sq+bAK1k7fs
         A+tUqbVtyclh7G9Cvxi1M4dMWcPCwqnZc0rhPo9HIeLYW1GFDSf5hbhE6OdzpOXclLkR
         Q/bFo+ovI9thrnauQIf3ZM9Sfik1JhYUSkbqPkjNBA0O1Idzm/ySd95h9x0tU0exDu2u
         Jy0pH3MvwvYJ//7/63L+wLDSZpqhhvg1P4/2GjGiVE4gsj40aJYx15NEGG+LgjVsVxaJ
         77mA8NlPvxOblPcKtD2cTd1zipoSkrXTjOOjeKYTFkeQoc2BhNHuVGG6T0JA74iZ1irI
         r0Vw==
X-Forwarded-Encrypted: i=1; AL+hErETY136IPRw/yU4VwG5kS1dsZBDnhFXYVVK89uZDcVCFdx4V8LSatv1rsqxap/A1u/VSPMBwwoY515hop1w@vger.kernel.org
X-Gm-Message-State: AB4q+uEufa5gC4pF1DicgY/KMRD/CW+RE9JryLUTyaxoPXioLzuOoF2r
	8FTyIfdxuUH0K/Enw463lRI7KF5r9SnyYX0+r5B65hZps/SVCDtJ2LJhbfSZ0inRjZBmQYrBDWc
	JJ8bjepaHWNa/XMZRfRlpMMlZNAS1FV8=
X-Gm-Gg: AZFdTZd24Q1od1KNMfmwi1G9dxsICzgHCB32lqB90eijf5GbQZbISHF6EilMUA9oQvF
	uvXI9YK4C2iL+QqRJG8GCo/t6yq0RO64cOKV+HGTnq87jTbR6QWbkgocNnXGhVYiVIFkjpe8xZi
	ysaoz20RkGpJprkG6dYvn1564m2zEDeD3gVA+J1+1leA4yfcz3LVxrMNlJzUXQZsHjZycSO74Qo
	UwgZXZ3BTuQXJLvcQCQ7srXejztemvFFsaEFjsALyPPKq7zjFChJPH6ohOu0HotoJwNtuj2SXDa
	pXuc05WLcCqSeSgsXZMCAje1D3OW+axfYy5Rh2KcdEPGHU9xkmJexJ5MJPWvxFC5zi9EH9p41bP
	tQmTDkiK4Tx7N166rCP1ePsLTtfblgxzHvLezh4WGwl9f31RU18UZk+m8TqZH8nvoNBVFjA==
X-Received: by 2002:a05:6402:5106:b0:6bc:a422:fab7 with SMTP id
 4fb4d7f45d1cf-6bcc2261149mr4206561a12.44.1796566351450; Sun, 06 Dec 2026
 06:12:31 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-6-koray.fra@gmail.com>
 <CAOQ4uxhU_7_pRX91biiXQerdctQ9SPRgKdf4cr7_tXfDPYtKoA@mail.gmail.com> <DNDPH87WBLH2.284OXDVVRDM0Y@gmail.com>
In-Reply-To: <DNDPH87WBLH2.284OXDVVRDM0Y@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 15:12:20 +0100
X-Gm-Features: Aa3M54qyRNUZABNDLrpk3jsv0g9mmplawpbwNmXD_vNlQeJtobBn31tpqmrL0ZM
Message-ID: <CAOQ4uxg=8cPpJZzg62P8PNXe623VoAvBN6x+vLdr=b6paigq0Q@mail.gmail.com>
Subject: Re: [PATCH v5 05/12] fs: add initial implementation of xflags masks
 to fileattr API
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

On Sun, Dec 6, 2026 at 3:05=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> On Sun Dec 6, 2026 at 2:22 PM CET, Amir Goldstein wrote:
> > On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com>=
 wrote:
> >>
> >
> > fs: add initial implementation of xflags masks to fileattr API
> >
> > "initial implementation" is too vague, this patch implements
> > the vfs parts of the fileattr mask api so just say so
> >
> >> Add read-write and read-only masks to the fileattr API to let
> >
> > to the vfs fileattr API, to avoid ambiguity
> >
> >> filesystems advertise their support for specific xflags, like
> >> statx.stx_attributes_mask, and to let userspace specify only which
> >> xflags it wants to change without needing a RMW cycle.
> >>
> >> The masks have the following semantics:
> >> - read-write mask:
> >>   * for filesystems: advertise which xflags they support changing
> >>   * for userspace:   specify which xflags it wants to modify
> >> - read-only mask:
> >>   * for filesystems: advertise which xflags they support only reading
> >>   * for userspace:   ignored
> >>
> >> And they should be filled according to the following:
> >> - GET:
> >>   each filesystem that wants to implement this new API fills the masks
> >>   according to its supported read-write and read-only xflags,
> >>   then:
> >>   * for boolean xflags: it fills fsx_xflags with the current on-disk v=
alue;
> >>   * for value xflags: it sets the xflag bit to 1 in fsx_xflags and the
> >>     xflag value in the struct field;
> >> - SET:
> >>   userspace fills the rw_mask with the bits of the xflags it wants to
> >>   change, then:
> >>   * for boolean xflags: it provides the xflag value as a bit in fsx_xf=
lags;
> >>   * for value xflags: it sets the xflag bit to 1 in fsx_xflags and the=
n
> >>     provides the value in the struct field; if the xflag bit is set to=
 0
> >>     instead and the value is 0, this informs the kernel to unset/clear
> >>     that value (if the value field is non-zero it should get rejected
> >>     with -EINVAL).
> >>
> >> To achieve this, add fsx_xflags_{rw,ro}_mask fields and {has,use}_mask=
s
> >> selectors to struct file_kattr, so we can know when a user of this API
> >> (userspace or filesystem) supports them.
> >>
> >> To eventually make both non-masks and masks programs interact correctl=
y
> >> with both non-masks and masks filesystems, add:
> >> - fileattr_set_{from,to}_masks(): convert between non-masks
> >>   read-modify-write API and masks API;
> >> - fileattr_set_convert(): handles calling the above helpers as needed,
> >>   then calls fileattr_set_preserve() if neither userspace nor filesyst=
em
> >>   has masks.
> >>
> >> Note that this is only the initial internal VFS implementation: it
> >
> > Drop "initial"
> >
> >> doesn't include any changes to UAPI yet, nor does it include
> >> FS_XFLAG_PROJID, so with only this patch it's not possible to set the
> >> project ID using masks.
> >
> > odd remark - user cannot set anything with masks yet.
>
> Should I remove this paragraph altogether or change it to something like
> "Since we have no FS_XFLAG_PROJID yet, return changing it as
> unsupported"? (or something else?)
>

I think removing it is fine. I don't see what value it adds.

Thanks,
Amir.
