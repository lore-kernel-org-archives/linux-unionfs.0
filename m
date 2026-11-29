Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795920461;
	b=0aSHfYzjxPYhnRQL+6YIiH9yO0fA2NVs9La82OmvQAJN7S64LvfInjBinAL5MZ9HL4A6
	 faLLj0301/KfipJZZXyqOs1QxnxwmJ/pQw6gs3OIZa+4cyPcGezj9Y5KOYcuUcairvuFH
	 ptKkWfMWqxP+gjpYhs6x7LsZCoQdtQB9Ib+5W9qbH/8qY/zeKz5D0M40ckkq6jovXF6ho
	 fmgfSagFRtOzxwW29TLXBgmPuh8gNr2ktsk+Tsn1rGWEetu4Fpc06bNWuJg6eF+GV7TcG
	 cftVvwVzEs36VI6198Ur0RuzpZHBm17dk9LzjbQL4td7akC1LFlTduzXNA0I8hQbzNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795920461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Subject:From:To:Cc:X-Mailer:
	 References:In-Reply-To;
	bh=Msa9y+Lnurq8s3XHO9Afqc1ZAea1R/WIFQ63LMjBK/g=;
	b=LM/srzc1oQoqlXKymfYbVpFUgcmuQ6R2Co/jeLdUJrVe3nlPylx7OVu/S0xUYufaVVCB
	 dpX0fSnlEkePWvh0ygEAXMDV3/twqzvptbinGlakyjYEhrrZU6YIr3cKTBiwRwNx+cjnq
	 xr8q4ARqf9UBBJUaqwE6q+wtmO2Bp1eDjwgBVykxYitv2Zp8yFlRh6lHJiIkGyegLP6KS
	 NcagbR/DD2Q7eWFH39woppp9M2y2hG8WjaR532esgh4Xu8UhXX27PzjGDaEP8gX48n48V
	 D+rJbJaA83D+hpcU859XUKeD5C5kXMiaqkiehrt1Nh34HyQICRO6Dt4t/gAvHp0ft2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="td3/sl7A";
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BE97606A324
	for <linux-unionfs@vger.kernel.org>; Sun, 29 Nov 2026 02:47:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BE97606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=td3/sl7A
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso8268407f8f.2
        for <linux-unionfs@vger.kernel.org>; Sat, 28 Nov 2026 18:47:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795920459; x=1796525259; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Msa9y+Lnurq8s3XHO9Afqc1ZAea1R/WIFQ63LMjBK/g=;
        b=td3/sl7A+WXuvoEEo3h2Z9rc6FUdbuWy0Ivlw2vEzRaO7nupoRNHidLn23X0Jx/IyX
         dAyrka2FGwvYNYJQLyzdeL9/vUr6f98tPF8fsCcwR7iuJoFfJHldLROzB94/CDglD1Wa
         MSx6XCK2UHna/xJVwHUG/YbJY9qKXJXiIX+qBzc+gPkrSBxvt/cjPpijFYK1sFXB7KqP
         5GKNjtsIi2XpeqXNWZyukNIscIVYzxQHgDZ8k/Gag/BFS4bk9HX3glHC0fu+MC9JZ171
         jm9crWQfiRn+ults2Jo8ZWSUhdaQ/91LFzm9iEIEZnhmaPz9eRUmzoX3OgiIxDQao6Tj
         Bocw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795920459; x=1796525259;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Msa9y+Lnurq8s3XHO9Afqc1ZAea1R/WIFQ63LMjBK/g=;
        b=oQM3THkHIiVxiNc8ST7Ku3/ILaNMbXN0I9KRWxueaQXvf0o4q8BbPa5HhRVVt+krvX
         /q1v6r5yB8TxDjLbaw7EmCyximRqISz2FSiglBL9rzE9jYXiiuXfC9dHZPLF8EwVRgqd
         L13A3l/EFXR6YsLRTbUluW8pcjaLbojvQslxXrzSqS/1dRM9cgWd9fBRbeYXvCxTJ/Dc
         +JHrOe4OQy61A3FjOzHLzphwxKY08cI/SPTxmzrn9c5YD9pHCGpO1Nf+w5HhU03jUeBI
         kVWfx1yUbpiLMMm5Ou1BIbE91gJJeRcV3ApDUzd2bmwyP7OW6J1yECAab6yo699x4QCR
         ICHw==
X-Forwarded-Encrypted: i=1; AL+hErHFSdBPtZOqycre3iT/VyXiRKxSNEHylRaLD7F8yiG3Oi5ZdHhM3ZiwymPeQuO+HDmAgM7lI63UHDhZFJtM@vger.kernel.org
X-Gm-Message-State: APuU4Z9ljxXoRWP2vTT+acH10otTl5ASyiibq9dJQNKEbsr0IvBKJkfk
	EtRi7XVLyZKUFbQtHxJ0Dd84dY5A/vrxbdU48DXO+lzVRjKEAx5Yi2Dj
X-Gm-Gg: AZFdTZeiSDHjapPi6sM/F2nU/JqFR9f2bsQIu/qWVh10gt1jYEOnbK+d2z5NP/mG9QK
	eJvB8sP33Ta6KdNfzFJlEtegMlzl7hwgbxUQeXCFpJ+hLYQtVwfmNZXXtGGQF0LWITvHLNAy2et
	DaO9UyQ5aHB+wJYAGjjCgU5GWTWkAFn9xVQMmtsSIGf2vHhaXwWu4Hp1CGBwIOwVrWW8qQavYpy
	MtTx9fdFlfIaXB908tKHXoZI58gaW38kuhCoO+AQ+OyoZXr3wJXFEQBziwWYQ5bnYOgalr1KLkX
	r3JRbd7oqgSqmZoO+CFbZKSX5eDnz9Sawg6uRloQ5MPEyAGrumg6MSbmuRmn0afNonqe/95kCV2
	HnN7nhoOFcWl9Mqu8b+CuKF6jWnepNFcQVzx8qaVmNwqQRfdwCuKBOGzV2buQEBdhlPJQvmh2Xn
	Gxyyj1imnAfQjhJ4z2Nss3r7pW3+WnCcIdPSewIT+o8RLErFAGjWi+LP/ct0oBQ8T3vO8/37ehv
	/q2/ojDV5SxmIjhKT5qJjdzGCGPRK8HRhrvhfwATUdKydXejmnmZffvTG2nWHxt+Gsonf5qMGs6
	V1+NnAw5xuiM0+rEJ6Bb+fOILSHgA9vhXBXrxD3QViU9rewjzFm/j8Ip2yb2n3jHWtiSo/gfCFN
	/mRg=
X-Received: by 2002:a05:6000:188b:b0:4af:e519:cce8 with SMTP id ffacd0b85a97d-4afe519cf4fmr48254184f8f.34.1795920459360;
        Sat, 28 Nov 2026 18:47:39 -0800 (PST)
Received: from localhost (93-38-122-106.ip70.fastwebnet.it. [93.38.122.106])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf680fsm64385658f8f.14.2026.11.28.18.47.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 28 Nov 2026 18:47:38 -0800 (PST)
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
 boundary=2648e8354ef50a834f504b04ca2401bdf82b4ab542bb085c44555fe89b44;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Sun, 29 Nov 2026 03:47:30 +0100
Message-Id: <DN7CO169EDVY.1EYSF07L5VNGK@gmail.com>
Subject: Re: [PATCH v3 0/5] Add f*_xflags_{rw,ro}_mask flags to the fileattr
 API
From: "koraynilay" <koray.fra@gmail.com>
To: "koraynilay" <koray.fra@gmail.com>, "Namjae Jeon"
 <linkinjeon@kernel.org>, "Hyunchul Lee" <hyc.lee@gmail.com>, "Jonathan
 Corbet" <corbet@lwn.net>, "Eric Biggers" <ebiggers@kernel.org>, "Theodore Y
 . Ts'o" <tytso@mit.edu>, "Jaegeuk Kim" <jaegeuk@kernel.org>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Christian Brauner" <brauner@kernel.org>
Cc: "Shuah Khan" <skhan@linuxfoundation.org>, "Randy Dunlap"
 <rdunlap@infradead.org>, "Chuck Lever" <cel@kernel.org>, "Jeff Layton"
 <jlayton@kernel.org>, "Jan Kara" <jack@suse.cz>, "Alexander Aring"
 <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, "Andrey
 Albershteyn" <aalbersh@kernel.org>, "Amir Goldstein" <amir73il@gmail.com>,
 "Miklos Szeredi" <miklos@szeredi.hu>, =?utf-8?q?Pali_Roh=C3=A1r?=
 <pali@kernel.org>, "Lauri Gates" <lauri.gates@gmail.com>, "Christoph
 Hellwig" <hch@infradead.org>, "Dave Chinner" <dgc@kernel.org>,
 <linux-btrfs@vger.kernel.org>, <linux-xfs@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <ntfs@lists.linux.dev>, <linux-nfs@vger.kernel.org>,
 <linux-api@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-unionfs@vger.kernel.org>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261129024233.2361718-1-koray.fra@gmail.com>
In-Reply-To: <20261129024233.2361718-1-koray.fra@gmail.com>

--2648e8354ef50a834f504b04ca2401bdf82b4ab542bb085c44555fe89b44
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

...
> [4]: https://koraynilay.neocities.org/linuxdocs/fileattr

And of course I had to forget something.

https://koraynilay.neocities.org/vfs-masks/fileattr
				 ^^^^^^^^^ correct link for [4].

> [5]: https://koraynilay.neocities.org/vfs-masks/overlayfs-fileattr-bugs
...

--2648e8354ef50a834f504b04ca2401bdf82b4ab542bb085c44555fe89b44
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCawuSQgAKCRDmj22qf5IG
XGkRAPsEQIKTw9jQMSOJEVyq+lWPDBymiyIaGRxCy4XCrSCNhAEA6qucYhcj65pp
AV+gigiVTqiLvrc72bQitX3xl08o9AQ=
=/3QR
-----END PGP SIGNATURE-----

--2648e8354ef50a834f504b04ca2401bdf82b4ab542bb085c44555fe89b44--
