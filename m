Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796759647;
	b=CizUlZ2X08K+1YnpfMMaXn3OrPu2eGCMHWD22Uy7sRrDCkYC3tB65kkT8I9ganpwCCao
	 qqVfnIPBdxeZGPwwxWRnFd74Duh6idrkLQc7EfYqY9C+3DN4gengrFBpxda6WtbXXlNFB
	 SXNVUzWDP0ttEHTz/MycJpegQVIWIgyDMeT+2xQoGDN/RMdQS1J00fGSPmHRTpFXbi/zA
	 pxE9YUl/tgMCqWPcJutVsA44KUn4TNdPii9Zj94ddBdD23MVZXJKunsaVffJLBmpwbdPX
	 mMAWaVMXqvCFF9xlLxZB5lLKzoRKZRJCOAOxVUb1pDo3sq7PGjwIEDrFfC+aPc7vAng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=60Jtr6nVvsFQNpAYD+GdZh1Xcru7cfSDwxnpcfAoyY4=;
	b=IJ4tVaGn3IVVxhH1on/FvOm3BfMhAKO7IX9d60iHnvviEKCX64uJcrWcibOHzTfY0MaY
	 QlPsViP+LOgUexATDxY29myo91X7kOHw2VKPLIk6tveqR6BGPl24e5qJeDKrKjoNrJBDQ
	 wDxTUEdoEIrHMJNpZqQpbcvjWTcZme1eDnMi0yA/w94XPlPyZdUI1P8YUPwoxOt2jsxk6
	 xfe2wvtm9912OvEvsjqBQBEQvJHg1lyKgR22I0amPOvFNgEWkyCmXs2bzjN3NYn5eeV6q
	 x44LLcMdujomi/BjlaKtFRVic3SU/UHK+IYNkmrcFXuUSgMgXT2Mm5Jxvkhw2T+oWdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IaPRil0N;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65904606A31D
	for <linux-unionfs@vger.kernel.org>; Tue,  8 Dec 2026 19:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65904606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IaPRil0N
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso1299735e9.0
        for <linux-unionfs@vger.kernel.org>; Tue, 08 Dec 2026 11:54:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796759646; x=1797364446; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=60Jtr6nVvsFQNpAYD+GdZh1Xcru7cfSDwxnpcfAoyY4=;
        b=IaPRil0Ng/YAEvyYllfqek+eCSU70MLzzjPX9fyX556RVRKCQjVmtoYrYDyVEyHjsn
         BVZ4qtryL8xpJn9sGc0EFIwvk5WuGiT0IqeE/+e/bI2IHBDpt9jmDEiRIMa6SFYX4Wql
         Hst6kn/hgouOVo4mPXunW1lLMUC8a+dw/ZeU/UfurHZJpSgWvbesLhlLlV5WfDSgbZpt
         H784DmMvRIPGKJNmeSfqaNec2LFMgpfq987mJLg4JdWyq9W2XdokmkBjFeAZIEkKQ3pm
         CsvR9sWgvW+Q6OZSTZkdYE/pGVyJ2Y4chDu6IVAQHbB87J5+r7Wyj82Cq1pPoO0jm4xV
         fPYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796759646; x=1797364446;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=60Jtr6nVvsFQNpAYD+GdZh1Xcru7cfSDwxnpcfAoyY4=;
        b=P94Syn8NEOb1x+YFesyeLwErT62uua1csujY1xJw/t2yX28wtnZZXXqcaCywDqoPCJ
         XvY1cb+nrAPJqSRC/JRR3NbPxGymaasm/DHjfLABPLdTxdd2IL2n2u7Ucd+hx1NNwH3y
         BVpU/l4yRzUNxduwzSy3uFqeUmq5NQYYlm8S7S+ZzmAxa1XdxWDgLSdz3k77/xuH9DLL
         gtpzSJlOXgPULhfXdFeuPy3uKcsNI1AVoY8aNRE1ZjopEfA288Voclb94eqkHt80o1Hg
         7hGYAwzCfNIxxER/HOjERmOmPTojb3nSF5+0tm33k2jz4eJHDFsh6DG9AIIg8sm7kWj9
         CmTA==
X-Forwarded-Encrypted: i=1; AL+hErEAvEyExBsI8c7kHH+uPA1owmhY4bR9Nc04mIWWa7qfRTeFh/sQv4npA79uQ//IpbAbwCwkOpvzkOiXd8gT@vger.kernel.org
X-Gm-Message-State: APuU4Z/yOwqap4O/sGtpt8PdivmftwUmb00weurgpTUTWprLuTNG1p0J
	lpUjGdhz2ID11a3OJ6FTaDOGSh4wx6tERGJ5Q1qKhO0eRAPbsXy4Ija1
X-Gm-Gg: AZFdTZfYU0IZPiaiRh6OjGXuRkT3dH64+OtnOsGIJDDc7XdqRY1G2ktdPfNLoKGGA9d
	6pFekssnLItryfg5GYF8JkX3BoAExB+LXKoeOVnBF5NR9lc+W8d842TlXVZjZsdlJziheFZCDyR
	YvkSIfFvAHYbTybY8nth1+Jp6XKm+OaWpFwY2EzBCIbT1qjhPhTDOB1THAtkGNTL9CeqdK1XjQz
	irnIGFjGFwN9yMnrgdYgZBcZ7D/BalJbHciNFopIrpGdKSTIg0wM/l7Tk1HH6Lbl1RuWs5d2Tmz
	6aDmeHmBnu3H+8x3j4sOnDYxbLIzfy2qTadFc8r83022yA4WjDTeaYtXPhtc8rHEZ2i9i1wHeUl
	i0MgZrkzOigh4OA4I/nDiQqc8ZYsNkuBrr5tj79xCkkgXnnjNIroSS1YOvudYRDRQj1TA6kZ51q
	Q8c+W6+60sthAi1cYWW3P42XCczI41xJfx4OKzQBee1CCz0xOOBqiB1Ej9GzwbT1WdgXcR1Stvc
	oPKDuAJQe7LxoKwNAGcet5Z7u6XX0jqCXeF9uSVl/LZowepH2ZXl5WL1WnwWAOxqLNL36i8lpEu
	kTQ1swa8/OqFuzyTjKuopZLehQ==
X-Received: by 2002:a05:600c:3489:b0:4bb:6ac0:6dc1 with SMTP id 5b1f17b1804b1-4bc0ecc5628mr7053525e9.2.1796759645540;
        Tue, 08 Dec 2026 11:54:05 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be63ddsm870728f8f.19.2026.12.08.11.54.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 11:54:04 -0800 (PST)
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
 boundary=2ea4b8d13b4ce70997e9547ed147f43c423abc97959476626c2fea22d5c1;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Tue, 08 Dec 2026 20:54:01 +0100
Message-Id: <DNFM4W2RM276.UN05XYTP6XMG@gmail.com>
Cc: "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul Lee"
 <hyc.lee@gmail.com>, "Jonathan Corbet" <corbet@lwn.net>, "Theodore Y .
 Ts'o" <tytso@mit.edu>, "Jaegeuk Kim" <jaegeuk@kernel.org>, "Alexander Viro"
 <viro@zeniv.linux.org.uk>, "Christian Brauner" <brauner@kernel.org>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>,
 "Chuck Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Jan
 Kara" <jack@suse.cz>, "Alexander Aring" <alex.aring@gmail.com>, "Darrick J
 . Wong" <djwong@kernel.org>, "Andrey Albershteyn" <aalbersh@kernel.org>,
 "Amir Goldstein" <amir73il@gmail.com>, "Miklos Szeredi"
 <miklos@szeredi.hu>, =?utf-8?q?Pali_Roh=C3=A1r?= <pali@kernel.org>, "Lauri
 Gates" <lauri.gates@gmail.com>, "Christoph Hellwig" <hch@infradead.org>,
 "Dave Chinner" <dgc@kernel.org>, <linux-btrfs@vger.kernel.org>,
 <linux-xfs@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-fsdevel@vger.kernel.org>, <ntfs@lists.linux.dev>,
 <linux-nfs@vger.kernel.org>, <linux-api@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-unionfs@vger.kernel.org>
Subject: Re: [PATCH v3 3/5] vfs: add COMPR/ENCRYPT xflags from
 FS_COMPR_FL/FS_ENCRYPT_FL
From: "koraynilay" <koray.fra@gmail.com>
To: "Eric Biggers" <ebiggers@kernel.org>, "koraynilay" <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261129024233.2361718-1-koray.fra@gmail.com>
 <20261129024233.2361718-4-koray.fra@gmail.com>
 <20261207213003.GF1010416@google.com>
In-Reply-To: <20261207213003.GF1010416@google.com>

--2ea4b8d13b4ce70997e9547ed147f43c423abc97959476626c2fea22d5c1
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Mon Dec 7, 2026 at 10:30 PM CET, Eric Biggers wrote:
> On Sun, Nov 29, 2026 at 03:42:31AM +0100, koraynilay wrote:
>> Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT to be used in the vfs
>> _masks API upgrade for fs/ntfs ([1] and newer versions).
>
> Do we really need yet another way to request the same information?  To
> check whether a file is encrypted we already have FS_IOC_GETFLAGS,
> statx(), and FS_IOC_GET_ENCRYPTION_POLICY_EX.
>
> Also, the proposed documentation for FS_XFLAG_ENCRYPT also says it is
> for fscrypt,

Yes, sorry, I missed that detail in the flag table, I'll fix it in v8.

Thanks,
koraynilay

> yet this patchset makes ntfs return it for NTFS encrypted
> files (which are unrelated to fscrypt).  If it is intended to have a
> filesystem-specific meaning then the documentation should say so.


> - Eric



--2ea4b8d13b4ce70997e9547ed147f43c423abc97959476626c2fea22d5c1
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaxhgWQAKCRDmj22qf5IG
XObXAQC1EML+WkIwRSIwpunYTDXuZGtP61IEuCtVSlgtWrUdRAEAr0ykZyqSbM9m
yXV2fYhSqXGPCMdejOai0l1IFTTvzw0=
=WXzj
-----END PGP SIGNATURE-----

--2ea4b8d13b4ce70997e9547ed147f43c423abc97959476626c2fea22d5c1--
