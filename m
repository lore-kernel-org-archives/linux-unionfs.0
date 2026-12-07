Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796684336;
	b=uOuwkSH7sibIt9j9p+lPS4suAwb97DYid461fQ6n0JQB6Rs1vnBHgtYjeDc0LXmCI3rc
	 FytaNw/soWWr/i0jL73IghzM3RfbiI/7WAP6DdBC/OCWazHuZj4fNRAgQIlv74Hkd2v9h
	 w2sGwTZI/9bODh5IF1wtdWZQVi2LPwQu58AaUGXA2f6vacnvLjN3DqkZR/77N+lcrAxw8
	 HX12pZW2NUK6NcS02jNMjAeX9/HFTqhj2yTnfUUnBy8YgyYIswfyxBkIKWsix7KJVX639
	 I53FZi64FY/xOxekbpM0h6wHIjLFcXV+vfKAq+ZVI1mzlg3VzlCt7Qm9u76R9QY5DSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/ezKzxcDU3AMsLZV12cO1dD3HEgQsE6oJdAbnAb3dG0=;
	b=f4Y36u+Sx/R/NRSdTAhqaq3XDZRAT5PV9bqFDZA/TiwfF8jSAEscHneXyJcCYVW9/Lnv
	 HC1AdvyCYXe5xcTxrwjq5PargU6Ba5Sbhw6cFzk2YP2O535Ri9j2gs/P112+L7FyinSS3
	 bJ1qhav9rDpnDBW/eVYLDvJBhcjg1CTnNtB+rzaYj4YWpN1gD/2DXi/HBEI6rJus0/rto
	 lc+XHRsvXgfUl07ZECzSY5f5lhUYHEtPEXL5CIy0aZFf+4b/KXy3M76Se25fURy/cNIdq
	 yAeHlSayQN7So9itsUhizaE6Mv9/nvfBRLuZuJjSaBoFH2PhnU9V9WgMiGyzZqhybow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UBVHVJvQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 645CC606A335
	for <linux-unionfs@vger.kernel.org>; Mon,  7 Dec 2026 22:58:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 645CC606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UBVHVJvQ
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso4668360a12.1
        for <linux-unionfs@vger.kernel.org>; Mon, 07 Dec 2026 14:58:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796684335; cv=none;
        d=google.com; s=arc-20260327;
        b=o0dvwYcjaPI0xsxOKLZV2R3/9atlb0o+pvtc5UbU+aZfFT+zr2LeqdHa9Ilu5ffp1T
         A1iHXHK4ucpe1F1QsitkPJ8F7r/0vcnDWEPs915zmsm9NajLcvUuclaEraDuCwmvmCyZ
         SMUew9wdUa3fFojOnDjmKZDoonXr/MC74t/MxLkrTiJeEkZt2V/jUQoxOcoPak9O1RLr
         nxKXp+mgJghLFQIP7ogjgQIvZ/GleAs55lqJrY9eRgMiqxA5UZCnYKAm+ydXYzAc9njW
         r4J/lzDNRZ81UR7H6Vb6moKbxfRS7yvhg7XSpx8mPO+ub40g3C0oUxNsE6C6wPvoPBhY
         EmKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/ezKzxcDU3AMsLZV12cO1dD3HEgQsE6oJdAbnAb3dG0=;
        fh=kkKjEERxAVGbftlfQb6BaNHci2tbfFzvLrPFvNS6y+U=;
        b=NNdGxqd7mGFqbN3UVnGp3vJOoxrp8bxbgRcayRvjYMBIxb4CtDEYeUxQP1KOrQR2e+
         jrp1jCO8WycLTNLN48DyRtnea/s8bV+XYN0cqZGpBjyGsPfoHDxVK4MFpCvYrlJAQgJZ
         pQFMpsFzjYNfEFNqTJo24Hrzd7VKY5X2pI0dWWu29ot9NKj/Rax7m/WwteUIcxu2hkoB
         L2QxFNcaQSqSfwkIkwJan/Z0/NS08pjnd7A2xQN3erbuhIDYf3NV/Cijyw2Vs2ik41G4
         /IAon5jopGKNdxPBDRt9GXS1szWDshUDTlCu+L4bLW4lqLI9nGTlQ5TWPB427ALlUEcB
         uDig==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796684335; x=1797289135; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/ezKzxcDU3AMsLZV12cO1dD3HEgQsE6oJdAbnAb3dG0=;
        b=UBVHVJvQkTDbNLTW6ciKWSB9VmKcLSxwRV3dKaJIzqT3FqKGKVdYDa+IcLyunE+dA1
         DxPT1Y6LKVK5hPLNcj0RsggL+oUmoYnsYNJXS/Q4+fNFiTCrmz2qwYGwuysL2+T9D1jD
         DLONLla/YXVJGVeN5qkO/NjwqeHwHkYEeRp8hY/+9Nvw+s0o538ZsdslGFNB+mrw4nlK
         ZpQW/HI/+eu4xKT5G4/cmmz+Acd7DGCM5ASdOlp2eNVkYB3+6tRe33UICNr7shHWUOne
         TcSNXAWI15ieM9KNNdzWptAIkkl9/b+wvbQkTWMbBLbTPBjgajZ38kXwJbVfGrOU6v5I
         14Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796684335; x=1797289135;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/ezKzxcDU3AMsLZV12cO1dD3HEgQsE6oJdAbnAb3dG0=;
        b=C6OLcX0O/Np0AmdkKVlf0pg525LB9xMHLABMcg4Qbt2Qj4uHW4OYGDeWINoh//9Q/G
         WxL4lUWWMvQPmOp1TLMPnr8onRZEo1QvtPN4mRSeqrLdkhnVsen+4dv16Q0wuRwdG8Tv
         C1Al2C9dRWMVCSKle8aJ97AmGKSNSlrZZ7WM1jdLoGuiCgdKkbg7X9KPpp23xxeiM0u3
         cE8D43uP/Kl08IeB5OHkvlwdFUK2MgxsvsTTUmdt9bdxM9/r2WfmMTqK0S2BmswqJ1hs
         RT/rTmOAFZ4ugE0cJrvAEXssZRONru23Z5gOPqkZh+BTm9CFXmIcw26MKCWVtBVCIrii
         8glw==
X-Forwarded-Encrypted: i=1; AL+hErE7gSVJ73gWMAkODUi5gjEA1xRVco6v8oatZTgKEZUfcd63efZCdTT7Hj2e/Zkki66mumWcIFaRDx3SErOm@vger.kernel.org
X-Gm-Message-State: AB4q+uGRAHFZCGVHsHY9waLC7peyJIhD4X9y/6/Gy/aAxq/MThM2rJSb
	iPYAGyemk8UdcNniIch8/oi3EB/8cgTuehoqRD/opqvyCZOg5vFdPAVq2ngx1k+/EsrAavp2oOD
	v9uoa/Y3NQwBAc1o6q1KyIpzZR1ZFScQ=
X-Gm-Gg: AZFdTZcexC6AHvTmrz+ZyNhiMFMp6w8ucag2LB5dQCdqfrjjixOhFENpvfu5sb1cvEY
	ab5L4fvGuBaEAEOzbTxsu9RPTGg6RGCWviUBROeAAHjJwOdYIfQLuT/81ilK2cObl/GPVoaBiV1
	ZVIhuAz98cruaJo1XbOoFvp16UcWDSFwKYfxc6jWYRm47nPQ3FfvwKrgpqAn6a7KIhU10TQj8wx
	W9MITw2M9BxDL0aJvpCyoxr+JgxsVYr1Va9g9SgJ56/H5IwGIBMuN+5BxG7+Ug9OCxldXx5o16J
	k2235S+rvcG1zQXhX6HM6XWE2eFS00S5oH43wiFQj6diiWVJXRZ4uU0ZRbVzWpOTnQ9xYzJo/Dw
	dVAbqF6UYQKwM32qY2nqwjZ4OUpDV4Uw66f+yNPCCOg/pO8bURNehKESGcCQG2zU/BCsrhw==
X-Received: by 2002:a05:6402:4505:b0:6bc:7784:9499 with SMTP id
 4fb4d7f45d1cf-6bcc1142942mr6830383a12.38.1796684334319; Mon, 07 Dec 2026
 14:58:54 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-4-koray.fra@gmail.com>
 <20261207213003.GF1010416@google.com>
In-Reply-To: <20261207213003.GF1010416@google.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Mon, 7 Dec 2026 23:58:42 +0100
X-Gm-Features: Aa3M54oANVqKwkJCPLy1rTUUK1Zn1a76EnfhQKuevBh3L_Rik8WHgOTuqjOSVwQ
Message-ID: <CAOQ4uxhUFZXKFn+OY6m__D9_dMxpW3Wn25Zh3Anp_4673ar0fw@mail.gmail.com>
Subject: Re: [PATCH v3 3/5] vfs: add COMPR/ENCRYPT xflags from FS_COMPR_FL/FS_ENCRYPT_FL
To: Eric Biggers <ebiggers@kernel.org>
Cc: koraynilay <koray.fra@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>, 
	Hyunchul Lee <hyc.lee@gmail.com>, Jonathan Corbet <corbet@lwn.net>, "Theodore Y . Ts'o" <tytso@mit.edu>, 
	Jaegeuk Kim <jaegeuk@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, 
	Jan Kara <jack@suse.cz>, Alexander Aring <alex.aring@gmail.com>, 
	"Darrick J . Wong" <djwong@kernel.org>, Andrey Albershteyn <aalbersh@kernel.org>, 
	Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 10:30=E2=80=AFPM Eric Biggers <ebiggers@kernel.org> =
wrote:
>
> On Sun, Nov 29, 2026 at 03:42:31AM +0100, koraynilay wrote:
> > Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT to be used in the vfs
> > _masks API upgrade for fs/ntfs ([1] and newer versions).
>
> Do we really need yet another way to request the same information?

It is not really "another" way, it's more like a different API revision.

We created the fileattr vfs api and later the syscalls for standardization =
of
features that different file systems used in various different ways.
This is one more step in that journey and it came from a need that
could not be catered with the existing API.

Thanks,
Amir.
