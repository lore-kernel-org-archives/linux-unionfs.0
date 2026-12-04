Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796345530;
	b=ZgbtbNAR4TYkv428Vx+iADpDwZR19CM3uIw+5r9xg7OQUvSFrVwTgctQF1YyUp5MRsPX
	 NGwsz6HEaiUNHBcJjyFh8DDm+bvfV/uqcs04BgfX1PZbF7/TwKOR2QE2Ui1cWDIIAyjza
	 K1pLJ1rNwQKya42eoZnp+D54bKaHnvqNj7Et023K5mbGOjFXJjqumioiDNZdn97sJjNPV
	 bYYWCercPL+KnHZsueWOalRrng3ZqSKCOnUErEecDR11H6VdrsHkS4DL5zbAFJwbNzuQJ
	 CmsbvQ6/H/bofnC7/FcCp18xAwiObGDF6c/1/jtEjPoZb8Tg+cZ7ofmqGLzofyzeMdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796345530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:From:To:Cc:Subject:X-Mailer:
	 References:In-Reply-To;
	bh=tjWPrLPLWxsoy5otV6wMQViJSUvhaaTDDTK7L7Cpr7g=;
	b=UoH+pedx/kkHfisA/pkyDxMxYVz7a/60zayksIPKt+G2NMjM9UKj4neAXS4q2Dl10GwX
	 XdWJW1SPC1EignArebaZ09QKhdI4v+V9U7K7ehWgh5bTEEYK/Ehn0zc1gDHVYqYgv/WLt
	 0QlCk3WGH1xaW2Gx3P74gM1ewDwMA8bElK/MJg3js6ylTfc2sBcaMgFO1kLEqOKwhfVZc
	 QEfIdNCVWAw1KGeximsfovg38oUN75sWhu+Rv/XmkHvrNu820dkEldEyMBYEJy0rgokwC
	 vaPE/wFWbA6CMJHqbUxTV1znascfajk+cGCGD6uEDo2OJlFTaW+hzqapXYaey/Bcvvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u4aim3WR;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01B0E606A333
	for <linux-unionfs@vger.kernel.org>; Fri,  4 Dec 2026 00:52:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01B0E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u4aim3WR
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so2917975e9.3
        for <linux-unionfs@vger.kernel.org>; Thu, 03 Dec 2026 16:52:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796345528; x=1796950328; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tjWPrLPLWxsoy5otV6wMQViJSUvhaaTDDTK7L7Cpr7g=;
        b=u4aim3WROmAOyuIr754992DZ1jST75kWxrWPTFFIRnZh3ilKFSQnOFkglgyrnXnk8f
         L5pu03jJGAp7Kyh1cIdocFvz7ZvjX3G64542FbI77xb920u45FyuVjvqEv2u+6+He6WX
         x8BluRnLH7iL8ElMqZSjqY21Ax2mh8xIbj7sgXjPRDUEVQzz68htgTknBPHw4tgW033B
         d3Shhf/HCraXEMMAIlNX62dCMlaQi2g2QY2AONyy2Q9D248vGZP7pWhduqDstFlNzBSE
         Ea48vscwr0tcnhvLEMmRuRH2axYQowACBaSs/CBqBevBfzhfgxF+ixAa6LMbAuypf1x4
         1ZSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796345528; x=1796950328;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tjWPrLPLWxsoy5otV6wMQViJSUvhaaTDDTK7L7Cpr7g=;
        b=VGZIkVLEK0/h4G8vZInn3k9hGKExjIODqfQEQP92Ftf2jtEs/a880YRHZei2m+Ny7y
         IWneWB2Kk1vXwf5NttFKYyYi1RSDY3gZBGOn1MFE5PbUviu17zY3JVkQP+SxjxFjWigr
         a90/8G/NNMb5PHvB2zfqUSOeXqRu4QchIlWuycUADpqBg3RUkCXvvEQpcjjI9BPbNhiX
         543Os/clCYsureEooPfdSeZL45HFRUIjnhIU/JTGP/0ClGrseckodioLdrzsl5KG6zVy
         2dpcQ730291YY6gh8+kp5rPx1zQKWogG/NeQco3jCKHxoCeKhcHUk17fxmbrcy+WFbQA
         rxnw==
X-Forwarded-Encrypted: i=1; AL+hErFkPj6MxjmbqaruzMB/ifjKtS1Rxwf9mWiykm+zC2YxR4NgnmLaVJhDuS9rb5fsX86vNzCrJ92Hgj29XcEQ@vger.kernel.org
X-Gm-Message-State: APuU4Z9Y8kP+Hntj2Y8VOE2S9Btcc8Yg1/r3GusV8SIgPWRIgKOYwabC
	yPiLfGHtzh+z1GcMosb/hlux2LuVz8rEZHBdxpuRFMWV+/2Xhb2JnStA
X-Gm-Gg: AZFdTZdxkuCqaGjKuIXXAdsFDgc6e8BO/40Oz0zTLCGsZqfUiLfM5QuY1P/NARTHiDR
	3GZaXiKXo28UwBADQz6qkxfgL0gLobAoOAvyXiwYjpZjloVGNlP6S3Iv0uY7LRjyT4Gs5EbFf56
	hk8acdjJcmCnZpOhMYWC5HH6ZrSzh/1WPtBp9tRWWXvT8Ja8U8YNVSTQQP+H6P3qEKFr3xLxz9K
	IPiSVdH4iPK4K2La0OupWUS4Dr6CfC48AMzunY0RJvAzWnDW2cHgZFDRZkvPEVxT+QEWWwpuhbN
	hiqXd1apNEQa3QLgROHi82Si8Rxk03Bz+f4L8E1sGVX9F9Cq5X1uFRiEHyAF4YmKAkbrD8ScI48
	WMzMtxdp0U4sPu295kDCk41JBM6oHJrmvssCNYN5tJviOqil8epQnxlPBzCOnyu0epxVjEEo40G
	c8ygvi7PPY8aDrLlJ00U7D3zXFuqmPC0SUKEpJmHTZeIVLxnj39RigtHysce+R6AcAF3/sUPopg
	nIyx+hnAW+FSKD185bDcH9cczp9QKcwbmmWvYk/nqQB4HxaencpCWm1lwHpAfWBmQZQERoqSCOj
	GZXc7j+d5NiKn/bscm+WwoI5xg==
X-Received: by 2002:a05:600c:1d15:b0:4bb:5de1:e90f with SMTP id 5b1f17b1804b1-4bbeb8cf94cmr5843575e9.31.1796345528400;
        Thu, 03 Dec 2026 16:52:08 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea09a089sm28793635e9.1.2026.12.03.16.52.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 16:52:07 -0800 (PST)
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
 boundary=717d9bdb930f87d79b3096bad59598abe53a731d00a887684bf3271b89ff;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Fri, 04 Dec 2026 01:52:03 +0100
Message-Id: <DNBJCCVIF3ZQ.3TWT8QZBX62DS@gmail.com>
From: "koraynilay" <koray.fra@gmail.com>
To: "koraynilay" <koray.fra@gmail.com>, "Amir Goldstein"
 <amir73il@gmail.com>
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
In-Reply-To: <DNBIELTZPYTD.3DYIH3G2S1GWY@gmail.com>

--717d9bdb930f87d79b3096bad59598abe53a731d00a887684bf3271b89ff
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Fri Dec 4, 2026 at 1:07 AM CET, koraynilay wrote:
> On Fri Dec 4, 2026 at 12:45 AM CET, Amir Goldstein wrote:
>> On Fri, Dec 4, 2026 at 12:37=E2=80=AFAM koraynilay <koray.fra@gmail.com>=
 wrote:
...
>>
>> We are talking past each other.
>>
>> I didn't mean to remove any INFORMATION that you included in your
>> docs, I just proposed a compact format for the same exact
>> information that was in two bloated tables inside one compat
>> table, so I ask again: what information is missing in the table
>> format that I proposed?
>>
>>> >  | ``NOCOMP``       |   -   | RW  |  ....
>>
>> is a non converted old flag entry
>>
>>> >   | ``COMPR``          | RO | RW  | Compressed file flag.
>>
>> is a readonly converted flag
>>
>>> >   | ``BTIME``          | MRW | -  | Birth time.
>>
>> a masks only flag
>>
>> What information does it not describe that you want another table or mor=
e
>> columns to describe?
>
> Ah, I'm sorry, yeah I understand now, that makes sense.
> Basically it's "concept" "xflag support" "flag support" and if someone
> wants to see the actual macros they can just grep the concept string and
> find both, right?

Updated: https://koraynilay.neocities.org/vfs-masks/fileattr

What do you think?

Thanks,
koraynilay

>> Thanks,
>> Amir.



--717d9bdb930f87d79b3096bad59598abe53a731d00a887684bf3271b89ff
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaxIOswAKCRDmj22qf5IG
XBCIAQD5mbQZY3sAxv055Q7JBxvGGg6q+pZAyxbg37Rn1CQ6ewEAqyesgk/WcS8y
g+vBpo3ZWJqVI5WH3CGhroLJScoTqgk=
=bNwK
-----END PGP SIGNATURE-----

--717d9bdb930f87d79b3096bad59598abe53a731d00a887684bf3271b89ff--
