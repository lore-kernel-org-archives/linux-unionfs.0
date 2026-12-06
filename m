Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796564965;
	b=VBpBAx7fRlOqM3gP+iNLREqjy0Nlwg3VtBPhT8Ch6UKQRxyFTO1HFUOB67V7Z0mkj8In
	 pT1gKKmoIA6flN2baig8o1SxiWDKIddCBgofMx+uHsGodPCnxj/XdTJNfirDwPewVkLXI
	 e/l9uwxtwnXsPCs/Ph2ItBSwoLUEvPy8O3HkRqH+r0dWTtrtStYBLkUyUYH0khwqxuLNT
	 yNlvLtIRcGBjAluhGu6S6gjj3+S/sn4aRofj8oU67lFkqIoOq52MEe7kTuCS2DuojVGRs
	 HMvxLNKaarhyjG4qszhvjWP8FPGNPdVdLVWZLD+q84f2qh1STr9ULcyBP8Ma3quyQHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796564965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cQUGuPz5uzh+NJJRLejQj2schX1q7Ur6wQitgN0GSPo=;
	b=R9hf2Rf0qKdTM7D4D8J09lyjRwoESjDACeuAar/T+f3dtv1Plymv/kOaXJKg4qTA46MY
	 np9RS/vFX+aYgHDPAPhgKKs1lpo48yoOVruIKXoAxqCAC+Zd8J9LzWQT0db8JaG3ctuNt
	 IiEjmmDEBagbWOb3WzksnA+WLx3I25yVw3/Jo4aZu+7PJIElNh1t36tDc2bhlNzMu7Cu0
	 K/rOcfoFY2nzDwlOjrdFlFuehXX2I2CDs0eu6nxyI0Z1MPHAQSaicRdPxMyjn+vMS3CKY
	 CWnnp3x2Xqo9BN5FWg8mvGV1UBIEzQYzIgBVLryBGvCddkbpFbA4zVnWAv0N8Kc6PLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vYs5olmt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 615E0606A686
	for <linux-unionfs@vger.kernel.org>; Sun,  6 Dec 2026 13:49:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 615E0606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vYs5olmt
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so3443139a12.2
        for <linux-unionfs@vger.kernel.org>; Sun, 06 Dec 2026 05:49:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796564963; cv=none;
        d=google.com; s=arc-20260327;
        b=IiO3gY/DSkjldWCm/JGNUgdVeQcp/eMbmnfS4cB2zCai7V0ngl9aRfvCPkRnGHk8Te
         YVH0Zz4HSVSFrxaJ1FT+HUqUwp8kodMQZ2AsY2jwA9yQfKAq8s1KKgiEJEzz+Vzk5ect
         iwxXwdJfyXeu5XTARfx0njPBhUXwDBC8CNBgXia/h6TK6yK24RycR9LrK+AW9UkoVGoK
         MN7cThZS8Az+uyxBerUwPjuSooEkTPfz/Y/URLTy0mbnWq3HhlVun91n7kq6qJ9UDTpX
         pmO34ePs9Ph5UY7rznoaLrUSUfBqyYSYDl15PqdRNQznm/WrW+m3/xSRnVCLkACBXiPO
         OPZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cQUGuPz5uzh+NJJRLejQj2schX1q7Ur6wQitgN0GSPo=;
        fh=fn7s5G/7X+qxDpwx/AVa5kswT7bekdczLmzg+BtKQsQ=;
        b=ipvYNJzSa4chp9g/+LR9u1hrDIIabUuAXSxKP8WFHuL+e74XKopa8N6XVYGz4JkUZO
         C5zEVL8eyM8nH2fy5MLO116TaX5ikOIXDuyMd+4EdDM87zsNmBc8m6psEkWNn+skYoKM
         BkgqFLexZKDUu1RdREUJkdYShjhsJefZF2DjfsC9J7V6qWpDCil/IKwUCDukEyoDw/bf
         lZ4i6mvKzy0G9kVHG8Bs9JQlJ4p3oAghGXRaV2Dr+9xD4H9LhRNgBDjkephqp/xF69OD
         zP1JaQ5FVbQbvTizcdxG5paw0TNW5yhjcxHmZ9Ddc++ES+sHEf1xoSrXnXCCIWU2a2nq
         Ytsg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796564963; x=1797169763; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cQUGuPz5uzh+NJJRLejQj2schX1q7Ur6wQitgN0GSPo=;
        b=vYs5olmtiCLM6dHUfIB36mvEv70YpOTTylxUPTGFfCEhS0T5dtuI040xv+qUPuKsWX
         eHv6tAb9f7pbjr3HUHJi7D7AbLn9KZdVU+qcd8AJw7uRbdCqVzhZdb+6LnQRsLvlXkWi
         wkj1eNROFCvbg36Pt6HTDF0DAZbb/HKkT1ocax9ll3m/HH3Efwlc/rCVx+FB5BBQAmam
         gZkJPeAoELVkEPzujLUyE+/sOwyWy26HwNKDFta4cvTMKkVIJko/DyYsTL7+YztOMR/O
         IaiJheyo2OADA81ok/SGLLTPBNmSBEK1wodDxPy4qAXFOQRBevTGz/bYOZOTjAmEf344
         4bfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796564963; x=1797169763;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cQUGuPz5uzh+NJJRLejQj2schX1q7Ur6wQitgN0GSPo=;
        b=zFfdYK0KVCD+2T9f5ksMa1lr+BUPPwnx852W4DUhCd2TI7pAy8/5s8Wo64GwlsQHip
         zrV6kYXdL247gQ6C9hSfkw4fvaqStXi79DbO6sdbagZ6/moyoGckUhx95Ra+GwQnLQ6X
         ndpMI/MajsF9oCifZKERYjXdtpsCwIwRy7D8LmH24EITFMW+iCteaMF4MtXiD6SuKxix
         WoJCPJo92UmjIWCxt6EslIdT/KgQ/5JVAZgu7bUfluJDO2VWYaNkvWhpyMoCb2IrCjg6
         nljGTSN/0IwxbED9qKEWFvgPkZXeDJfNjAsYsjneXoNIkTwibM/FphMZRhR+2S9VxgAA
         1AeA==
X-Forwarded-Encrypted: i=1; AL+hErHYAld7yYo/xo5IMkjRNZ1dV6wuEWOKvRcKwUCK+6QgGOpMh5H44T//FmxKfHmAK2nhytCgUqjOAssMEfFh@vger.kernel.org
X-Gm-Message-State: AB4q+uHMDPTAPP0rOtTqWKGEaYXoE+xgnbWGC+/XdYDJ2foltxXwTEk7
	dxgt4o27eqoQGhlwRQEXrL0qAboLTHWhubUqkCUufFajPKKVY+/xuXiK5Avbi1gCTjGDIqxe35c
	+z1Zz0p3R+79L7lFhtyf9n5BnPSqAlqc=
X-Gm-Gg: AZFdTZeX8PLtlP0PTf0oDtZmeIDX2T768ZoiTbFQTX4iSLfCaKpTcdsOwzpVL2HmQPA
	F8twimiJJInKFj+MEIyrzWmlJfs77tELnh4wSHwcGCM0mKHyPepixK4Jv05+NNoSlCGGyKZS0Zt
	rLonLJKndhrtdpbCkt626hbF36rYOXOsCa6nc2U+OzI0+HQj3DhzbvsTzH0RSamJOtOV3A31lA4
	ZgS4OAzZwdclR591x8sKpa2/YJOBZwMU+skGgpx92nD3oNiPZHAQ4LzgeSLJa4ss6WnaMkBmn93
	4yRkyRtNlBO4pi8g7OHYzt++sTIpCC+kruksy4eiYiIPD6F9AAA86F4kV+8wQ2QGPTxGjYHzhQF
	DlVfuuu7dL3SH19hHZOp6qb3Ru/EppshiZD1SFk49tS9FvsEZkrSh9NX9yBLVcSrXHRKWnQ==
X-Received: by 2002:a05:6402:909:b0:6ba:8541:e530 with SMTP id
 4fb4d7f45d1cf-6bcc213d29cmr4018351a12.45.1796564962476; Sun, 06 Dec 2026
 05:49:22 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-4-koray.fra@gmail.com>
 <CAOQ4uxiuzwfhXMNFFvKL6ad43VU3pD7goY-SvntruazWEB9D3g@mail.gmail.com> <DND71XDB6WWM.2PTVHQZ6269O0@gmail.com>
In-Reply-To: <DND71XDB6WWM.2PTVHQZ6269O0@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 14:49:11 +0100
X-Gm-Features: Aa3M54qMlH8pqH6-oHOCiKCbgX1uavBt0p1aeDPUmP8tja-Onm1r8TVzZiFHLJo
Message-ID: <CAOQ4uxhjiQxtWAbUUs5M+rJRiucczPaZAn-8j5V8AhhCbw97ag@mail.gmail.com>
Subject: Re: [PATCH v5 03/12] fs: move fileattr sizes out of uapi and factor
 out set_preserve()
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

On Sun, Dec 6, 2026 at 12:39=E2=80=AFAM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Sat Dec 5, 2026 at 11:15 PM CET, Amir Goldstein wrote:
> > On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com>=
 wrote:
> >>
> >> Move FILE_ATTR_SIZE_* constants from the user-facing
> >> include/uapi/linux/fs.h to the internal include/linux/fileattr.h.
> >>
> >> Move old flags preservation from vfs_fileattr_set() to a dedicated
> >> helper in preparation for the addition of masks to the fileattr API.
> >
> > This is a combination of two very random unrelated things so no.
> Fair.
> > Please move the move of flags to the definition of VER1 unless
> > you have a good reason otherwise.
> Yeah, I did it like this because the robot suggested it and I thought it
> was a fine since it's a preparatory patch.
> (Moved the SIZE changes to the uapi patch now)
>
> >
> >>
> >> Signed-off-by: koraynilay <koray.fra@gmail.com>
> >> ---
> >>  fs/file_attr.c           | 26 +++++++++++++++++---------
> >>  include/linux/fileattr.h |  4 ++++
> >>  include/uapi/linux/fs.h  |  3 ---
> >>  3 files changed, 21 insertions(+), 12 deletions(-)
> >>
> >> diff --git a/fs/file_attr.c b/fs/file_attr.c
> >> index cc1621d3b710..77e2f1bc22ad 100644
> >> --- a/fs/file_attr.c
> >> +++ b/fs/file_attr.c
> >> @@ -175,6 +175,22 @@ static int copy_fsxattr_from_user(struct file_kat=
tr *fa,
> >>         return 0;
> >>  }
> >>
> >> +static void fileattr_set_preserve(struct file_kattr *fa,
> >> +                                 const struct file_kattr *old_ma)
> >> +{
> >> +       if (fa->flags_valid) {
> >> +               /* FS_IOC_SETFLAGS */
> >> +               fa->fsx_xflags |=3D old_ma->fsx_xflags & ~FSX_COMMON;
> >> +               fa->fsx_extsize =3D old_ma->fsx_extsize;
> >> +               fa->fsx_nextents =3D old_ma->fsx_nextents;
> >> +               fa->fsx_projid =3D old_ma->fsx_projid;
> >> +               fa->fsx_cowextsize =3D old_ma->fsx_cowextsize;
> >> +       } else {
> >> +               /* FS_IOC_FSSETXATTR or file_setattr */
> >> +               fa->flags |=3D old_ma->flags & ~FS_COMMON_FL;
> >> +       }
> >> +}
> >> +
> >
> >
> > Excellent way to make the code more readable and break into
> Nice.
> > understandable pieces but this non trivial helpers needs a comment to
> > explain what it does, similar to the not trivial comment that you added
> > above FSX_COMMON.
> Ah yeah, makes sense.

And for just the factor out of preserve (with matching subject), feel
free to add

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

Thanks,
Amir.
