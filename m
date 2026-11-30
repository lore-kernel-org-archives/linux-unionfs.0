Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796076154;
	b=gw8gDxNWswl7sR2lfO9s4tGJRGE1r9PTyj1Gqqpa8svsaMGlmHbwXCW957D3Ni5lE0QC
	 dBWqnv5RgCcZFr0TySiMEKstZ7I5txOs3NziAeA94QhLc/C+W8N9+BjsCWXE3UvLlJ4HW
	 hHjHJnY0gaKvVwGfxoIsjQWAEGZY7c0NJTnz8/Od7HLhvBjTQBQGu8tFhd9PqrhlV7y3M
	 JppC2aCkaXepvGNVFI3qh9o9nmvae719kLUFqqRgPxgMPAnqEIO62aDPZIWL6tU5fC/Ok
	 /w6q/qIWOpqTIpXLFiXyKjGyH7K5E3WJ4q50IQBZHe6V81jCDbwUXWPT59YIlN1qbSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=OXE3rkBbIvHLnxJ+C8YCSIDbP4pCkS2siPdUTpu3Nnw=;
	b=xGoKvKRXxHa2ekR1YwU075KRlrHGXqD7VgpDlpDI6TsTUvs0CRc5dYuZcafzZ2M6j7Fs
	 +HYLRQctvnAg6iAgfRVDsa2hZ+BKOT9QMGvaCVHmMqWHEphhRLP6Wz+5MCl42eTKmPbtf
	 Fu0biNK7tJipTgF+47/7yWoQ6H4oQBaGtZdQWCUFaNlxclqy92x5g3OF7YVLGiUjkb/cN
	 IVyX2cvuM4g/gQeMYl3gR6dWVwZxlZV6MQ+BWjr2Zm4et0DhF5xkGWw9aES//oRG1VSB9
	 zf7LOLkJeqtWughJ36MKcz+iw1sjRys7yvH4lgieS1Kwf/EtX6Qisi2asi/5svl8NvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WxYV+r5A;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2944A606A32C
	for <linux-unionfs@vger.kernel.org>; Mon, 30 Nov 2026 22:02:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2944A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WxYV+r5A
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so6011192f8f.0
        for <linux-unionfs@vger.kernel.org>; Mon, 30 Nov 2026 14:02:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796076152; x=1796680952; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OXE3rkBbIvHLnxJ+C8YCSIDbP4pCkS2siPdUTpu3Nnw=;
        b=WxYV+r5Akh1UgFcPEPH3AJe87Kk5EBKZZf0mZrZ54AxDyIAThcHOBGrRgI0DKPZFio
         yLJ+pjt1VO36RsUInUXZqMa8CYlpYAqiSyJMWq3osb3VnCja1psi46QpfWVv1uB9tA3y
         ZCb9HABhSY8cVbz/WZKMbk/H9OYjL/gMI8Dy0goV4yuGENep+Bnmr5TFDIssoFPWhKPn
         b5HBuSqfNnRArg7DCV0CREtZtV8GXsA7726vPJujxyreGWpkoeZNItUgAToojkc6YI8y
         HFZ6L7za97t8bozwQE/rxeCrYZBQRn1BJQS6jrA88Fw1Pck/StGHhWyiASKZ2hr7fBm/
         TzEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796076152; x=1796680952;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OXE3rkBbIvHLnxJ+C8YCSIDbP4pCkS2siPdUTpu3Nnw=;
        b=ywTEoE0iKAjBSAw6RPbUpIoGXpoQjAJwTdSUjPei6Zhv5Aj+DT3VcJWjNNfiLB7BAQ
         veUFsHc8E6nSOVc6IxUdXqt50LNqjV3rx1lPxF0cuGF8BxYvzyBfbj2dUsoWurPsmT7I
         875pSbGdl8TLcmd7hjRri+k6MOxYOZFO2xs7ekUEbQKqbrAIrgjI9J/ZzBJAxvzUDjRC
         znKnvSzSlQLGDp0QT0sIswT5o1Y6Vx0VFO7W6rgbing/7fiGyjus9NCiRksILewZvPvZ
         RiExpN293VRHHrBpguI1u6uc1xq9tGd1SaZKQB1BkYANHytkXubstSJI7MwZJMNpfAiC
         MMeA==
X-Forwarded-Encrypted: i=1; AL+hErFujNizMFrxRkwI4pjInQR4KRix5q+Iadx4lALZVsW/vxgekHcO1ZIwFXCHaP+Q9uSJJCtk3FlUjPWTLH+D@vger.kernel.org
X-Gm-Message-State: APuU4Z/kiiX+cY0Vzdf/h1vBOzSi+GsvmagRtUxXrCPS3ARXDj1xDv27
	XLKwVd2n2u/dGu7gdeQRV9Og5a3JlSxlmB2y7ldiTBrWCPr5BD1l58oF
X-Gm-Gg: AZFdTZcu5fr4GpYJmjEBB5Rq4WO61nT1l7ja0OfGc3Eu4EQNGMTL3OS1i+uakgAa1DT
	BaQEFfKjFlffipOwj2vExfsSgwAz9DaOfKZBxmkYKDtlg3M2ftFiWmvwOFsizhqQOhO0un0PDSa
	miYSCSCu50eAmu8ckhwDzFHC4Z3xhhFzB+wXcSzBW9ZrueJ4+epRrCfTaEpVl3MHvBo1J/Liy6y
	jdsSqZCy35c1FLr2+GBKARl35bjCeEK7+cmSdHWDXxvRDJKgSZ0VoRdiJbZ8LqflrM4Ow7Cs/0T
	ppA8uqjCVsl10KM9pdbDmvw2HXoSn2JVyivpVstzLdSrXhfgZkyJy8FXapXk8xt6wEbVXY7Ivqz
	acS1IJ5AtwP02EvQqYlJB6M72ZSphKSVjpVxE2jHb0vQhgxRgUAhZk5GJKWRY4Z9QsKoi86h/hB
	+d888/O6Ww625EauHjBFNtABztXrrlNrkPMa1jSKQUCV9J8+iL3e4QJ917yKkdhZpkXrSWcGFfg
	MWnNqPZ5lY0hxbU45enR0h7F/UnZRnxFc88EMJKn8gjSCey/P7oPaF397Br54qGVW7FkBdDnwtQ
	reTfrXnvew7vsC7mi23qIn92iw==
X-Received: by 2002:adf:e189:0:b0:4b7:6a63:89b2 with SMTP id ffacd0b85a97d-4b76a638a20mr45411239f8f.20.1796076152234;
        Mon, 30 Nov 2026 14:02:32 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm67690706f8f.48.2026.11.30.14.02.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 14:02:31 -0800 (PST)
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
 boundary=c348fa0987ca80cddb39361e7cb788f86b963402a8960419a6c31dbecf54;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Mon, 30 Nov 2026 23:02:27 +0100
Message-Id: <DN8VUVEJQ98V.76UKE5S7N78E@gmail.com>
Cc: "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul Lee"
 <hyc.lee@gmail.com>, "Jonathan Corbet" <corbet@lwn.net>, "Eric Biggers"
 <ebiggers@kernel.org>, "Theodore Y . Ts'o" <tytso@mit.edu>, "Jaegeuk Kim"
 <jaegeuk@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>,
 "Christian Brauner" <brauner@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Jan Kara"
 <jack@suse.cz>, "Alexander Aring" <alex.aring@gmail.com>, "Darrick J .
 Wong" <djwong@kernel.org>, "Andrey Albershteyn" <aalbersh@kernel.org>,
 "Amir Goldstein" <amir73il@gmail.com>, "Miklos Szeredi"
 <miklos@szeredi.hu>, =?utf-8?q?Pali_Roh=C3=A1r?= <pali@kernel.org>,
 "Christoph Hellwig" <hch@infradead.org>, "Dave Chinner" <dgc@kernel.org>,
 <linux-btrfs@vger.kernel.org>, <linux-xfs@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <ntfs@lists.linux.dev>, <linux-nfs@vger.kernel.org>,
 <linux-api@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-unionfs@vger.kernel.org>
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
From: "koraynilay" <koray.fra@gmail.com>
To: "Lauri Gates" <lauri.gates@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <DN8RMUP6F5CI.2KSDF5TMCRO1X@gmail.com>
 <20261130194435.61572-1-lauri.gates@gmail.com>
In-Reply-To: <20261130194435.61572-1-lauri.gates@gmail.com>

--c348fa0987ca80cddb39361e7cb788f86b963402a8960419a6c31dbecf54
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Mon Nov 30, 2026 at 8:44 PM CET, Lauri Gates wrote:
> On Mon, Nov 30, 2026 at 07:43:54PM +0100, koraynilay wrote:
>> Hi, can you try with this diff and setting both get_only_masks and
>> has_masks to true in ocfs2's code?
>
> Tested. With your diff, FS_IOC_SETFLAGS sets and clears all six ocfs2
> flags again, so the may-share series can drop its VFS patch.
>
> One case broke: on a reflinked ocfs2 file, file_setattr() with
> AT_FILEATTR_MASKS now fails with EOPNOTSUPP, setting or clearing
> NOATIME. fileattr_set_mask_to_rmw() fills the unrequested xflags from
> old_ma->fsx_xflags, which then include the read-only may-share bit. That
> bit is not in FS_XFLAG_RDONLY_MASK, so it reaches ocfs2_fileattr_set(),
> where fileattr_has_fsx() rejects the request.
>
> Could you fold something like this into v4?
>
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ static int fileattr_set_mask_to_rmw(struct file_kattr *fa,
>  	/* RMW filesystems expect to not have any globally read-only flag. */
>  	new_xflags &=3D ~FS_XFLAG_RDONLY_MASK;
> +	/* Nor xflags FS_IOC_FSSETXATTR lacks, e.g. MAYSHARE. */
> +	new_xflags &=3D FS_XFLAGS_MASK | FS_XFLAG_PROJID;
> =20
>  	new_flags =3D xflags_to_flags(new_xflags);
>
> PROJID stays because the code below reads it before stripping it.

Right, that can even be folded in the previous line when using the new
FS_XFLAGS_FSXATTR_RW_MASK (or FS_XFLAGS_NOMASK_RW) by just clamping
new_flags to that macro.

We could actually also remove PROJID there, since the if below checks it
against fa->fsx_xflags and not new_flags, but semantically it's not the
best.

> With that line added, all my checks pass on xfs, ocfs2, overlayfs
> metacopy files and ext4. Tree: v7.4-rc1, v3 1-3, your diff (zero
> rw_mask returning -EINVAL as in your tree), the may-share series
> without its VFS patch; x86_64 under QEMU.

Thanks,
koraynilay

>
> Thanks,
> Lauri



--c348fa0987ca80cddb39361e7cb788f86b963402a8960419a6c31dbecf54
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaw3ycwAKCRDmj22qf5IG
XCDwAQCawhmQb9wokKU2YhXgBRuRWN6CMAo6ZWyio553HzU5DgEA3127OOeNtVXi
Vq461+7bbvacx+20C/0RHLM5icY06Ac=
=2lYE
-----END PGP SIGNATURE-----

--c348fa0987ca80cddb39361e7cb788f86b963402a8960419a6c31dbecf54--
