Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796336610;
	b=1OD8lpLjBI9ny8PUz6w+G9cKPvArCxAfg1Zd2PixDYG52fkjvUAMqktDHSThY0fnQAqy
	 Iu8vmOzreWZMajUgg4BwLvRvXHjCkLycl9TDOKLQeriiethW0YBP7J+vqCxMdB8gaKUCa
	 H8BeqW75scP80ZyIkEtevbsD09/Ol7eS0lzZkbXuBQia0/Y9PlGZxmzGZRq32BPLFzF0s
	 GKaVOGhE8E9LI8BQubdklMcI66bvqmj6Ie7JAQbTZD/oB911URsgZpQmvZsv8vM80zHAx
	 4pD15ANwsaLRzqVOZZ6QPE4XB0C25ZiDn4940LF/Uz3VyeLfUv1KklcPgFjIs/VR4nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796336610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:From:To:Cc:Subject:X-Mailer:
	 References:In-Reply-To;
	bh=XGn2uOresqLBKUjwAkGRmoQ/E3gBHKExwjgiPJ9IKwg=;
	b=0K9hTNERUEB3Qe6HGp7AKjlRs2h6D/mpMImn4FuicGkiK/R316ly1uwgLjiciQ3rz6x0
	 /QL4VFyopTq36jUHBNbfdWvUbhK1PZMAeNL/QJnihU7YgKMrNCte0st+x7ZXx/d1uYSL/
	 K4HkdP4zp/zDH14moeDkiFL6ec2/4GXfdHkcqxS1Y9DHi7TZugRe5nUq5L3jYji+dbocA
	 dir2dZ8p4S6XuVlQn0T5i5k2hfRdwYS1vxQtd37wZwXcGq73mPX6Efiq+ijIrUGHbgC4/
	 XXQkDkd9ym30xrKjn863K0SaWezGbvCup1v80XK+jtEmzEC8koafKnqAbAeE4QuTaUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aDnSoWga;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4C20606A32F
	for <linux-unionfs@vger.kernel.org>; Thu,  3 Dec 2026 22:23:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4C20606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aDnSoWga
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so3355e9.2
        for <linux-unionfs@vger.kernel.org>; Thu, 03 Dec 2026 14:23:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796336608; x=1796941408; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XGn2uOresqLBKUjwAkGRmoQ/E3gBHKExwjgiPJ9IKwg=;
        b=aDnSoWgabMxGBFqTL7kvFMbveKvclFoEAOk72DbHZ4KY+TO4leWyqQr3v+Mv4Sgu1d
         hmqGxmP+OMXmykfhEDbqDb36BIvnslcGlUxFQrZmGaW6vTZrR8OaXeA1YUxS8lG1IlD5
         PK8PtJ9APgeoaaRNrSa2rLtPM6URdY60r5nk8ryAWqSA2SCQrLgqeEImOiK2QTb8tB2b
         T/q+RDOryuxjLISdJJ7yCdp/lelDWi8g/xPGYDLZ3QO7SLnqUF+rX9UW/DzEizuVPDWM
         +6BW3Xeg0ntYLli3pz7d51E4jrkcO4naovag9nzEAfJJUm7cqVnNlR+ZUDk5hbhOwfVD
         69gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796336608; x=1796941408;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XGn2uOresqLBKUjwAkGRmoQ/E3gBHKExwjgiPJ9IKwg=;
        b=PMhhw0otuoGvmZqjSszUrmh7bs4NRm7KFGjmU4F4EKUT3lySwo4RxWM3eHnaBr5DZM
         AvmJLOCPKIj7CDsgy/tSusVKxF1S4P9pMUcKFluW17stGi4ePKV926KoIYTBAOoAsNRZ
         SdnNjA2jAZg3OuzcMw9UHIYNQNh7+yU2XcWQDjmIRvIbnFV4WAsnqpNgcO5r6ssle7R4
         u1yz9HThlOzoXBDpGVvOmOKt6v2SIkPbGA5G/BKnRkgCV37tQYdQhnK1OFV1MSSBGjYc
         K6HqcJCiP8f1TuEbQnrZ2Zb6tX2hEizU4+hesq/tP6/o8eT5ifB214k7fOpJo3LPKdZq
         ZGWw==
X-Forwarded-Encrypted: i=1; AL+hErGogeRTmIk1Yyh4QN0R0bhs3bKu9o6pWCFNSQkDOwgi6fhbdOgu4x0jWBZ55FBFVA9APN0EoXNkYWaumqzS@vger.kernel.org
X-Gm-Message-State: APuU4Z+qPc9sIUk0VNMnqJ30+yGEefVjaCUAM9wKSGgMIqsJMbcrdAe6
	DFq1oaB+Aq/CzjfbzOM97atZGE0KX6u1btYv/Zi5ioXx9Wk/9538eUyK
X-Gm-Gg: AZFdTZc2tKfmm0xrzmBvLO6LQW0fi/bbVEwDzDOh+CznH5ZytmP8AjL/S+GPpILaQ6v
	WkkgjTtVzt8dSA1tJL3KIVvZ7e+sUwdeWbo5MZMCfzBqIG7yTWVzVH+puDxLUWthwZA70Z3k7dS
	medvAMvFjNqeeLxIKcgLUwG1yG3bJY92OxO97kxd3QhET8+n6n1D7MVsLvFRgo6tktiA3eByOxS
	RPTJQxhuVFzBm4vcxkLBwNH/OsEr6VLLHDvXJYWiVv6r/FHZBgfXgOgNvmjdlxv9viOpKWoMJpK
	MArAd8hXIgXxxvlfdw6cOEdIwgrpzmux34j05bxHRYcwf1uOUc2gig/lK1fLn6QSnKZ2T+c7+6n
	ckykq5NDv11Np/rH5pkb0f2FCEHOCRQH4j/RFQK87XeS5AAhBieb1Aj8pa6sn+iuaiwziSBu7uL
	olxhdCuB5GavjH9kF4asczQlcNN6Crva5QDPhbzqAR6eID1VdwraDlrFHPL5pZ7KcVwWSpiHCmz
	e+Y5Rs/sTXGNb4ElOTHNV9p/EcfXmS7hg+JMwpc8IiiQsUOAFdJ+5QNsFacVMUbZ5JqzreCuAir
	mHBnKwMJ+oDVoIAOiVBJAQkTsQ==
X-Received: by 2002:a05:600c:46c9:b0:4bb:5f07:10d7 with SMTP id 5b1f17b1804b1-4bbeb8eb672mr667115e9.26.1796336608203;
        Thu, 03 Dec 2026 14:23:28 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea0b7f47sm6068045e9.0.2026.12.03.14.23.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 14:23:27 -0800 (PST)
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
 boundary=e7f649bb5b4faa433540f2aff5007873e6a1a00bbd86447a122cbe8ade7c;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Thu, 03 Dec 2026 23:23:25 +0100
Message-Id: <DNBG6KAH56AT.3SMOI5GZYKW2E@gmail.com>
From: "koraynilay" <koray.fra@gmail.com>
To: "Amir Goldstein" <amir73il@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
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
Subject: Re: [PATCH v4 0/7] Add f*_xflags_{rw,ro}_mask flags to the fileattr
 API
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261202215427.798262-1-koray.fra@gmail.com>
 <CAOQ4uxgdMOCuFKBjGv0_6CKwgjTmPpcrhTwBo0=OBMPVA6Gzmg@mail.gmail.com>
In-Reply-To: <CAOQ4uxgdMOCuFKBjGv0_6CKwgjTmPpcrhTwBo0=OBMPVA6Gzmg@mail.gmail.com>

--e7f649bb5b4faa433540f2aff5007873e6a1a00bbd86447a122cbe8ade7c
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Thu Dec 3, 2026 at 7:10 PM CET, Amir Goldstein wrote:
> On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail.com> =
wrote:
>>
>> This is a follow up patch series stemmed from [1] and [2], splitting the
>> _mask change for the fileattr API into its own separate patch series.
>>
>> The series extends the fileattr API with xflags masks by introducing:
>> - fa_xflags_{rw,ro}_mask fields to struct file_attr
>> - fsx_xflags_{rw,ro}_mask fields and has_masks / use_masks / get_only_ma=
sks
>>   selectors to struct file_kattr
>> - AT_FILEATTR_MASKS at_flag for file_[gs]etattr()
>>
>> These masks have the following semantics:
>> - rw_mask:
>>   * for filesystems: advertise which xflags they support changing
>>   * for userspace: specify which xflags it wants to modify
>> - ro_mask:
>>   * for filesystems: advertise which xflags they support only reading
>>   * for userspace: ignored
>>
>> This allows userspace to not have to do a RMW cycle when using the
>> file_[gs]etattr() syscalls, avoiding possible race conditions and
>> simplifying their usage.
>>
>> The series also introduces the missing FS_XFLAG_PROJID flag so that
>> programs like chattr can leverage the new mask API. FS_XFLAG_PROJID is
>> kept out of the legacy FSX_FSXATTR_MASK and defined as part of the new
>> FSX_FILEATTR_MASK group of xflags that will be used moving forward for
>> any new xflag (like the one proposed in [2]).
>>
>> In addition, FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT are added (as
>> FS_COMPR_FL and FS_ENCRYPT_FL counterparts) for fs/ntfs, which is
>> converted to the new mask API as an example. Old programs will also get
>> these new flags, which should be fine since xflags were made to be
>> expandable.
>>
>> Documentation/filesystems/fileattr.rst explains how this API can be used
>> by both userspace and filesystems along with the various semantics (it
>> doesn't go into *too much* detail though, since that would mean writing
>> the code itself). The rendered page can be found at [4].
>>
>> The series has been tested with custom xfstests [3] (generic/816-835,
>> xfs/611, xfs/673) across NTFS, ext4 (project quotas), XFS (project
>> quotas and extent size hints), Btrfs, and F2FS.
>> Note: these tests were written by gemini and not manually checked,
>> before sending them upstream (if needed) I'll have to review/rewrite
>> them manually.
>>
>> IMPORTANT NOTE: there are quite a few bugs with overlayfs
>> (generic/832-835 above) when using a masks filesystem, I haven't
>> investigated them deeply yet since I would first need to understand a
>> lot more how overlayfs works, but the robot's report is in [5].
>> A few of them can be fixed with the robot-proposed simple diff at [10],
>> but I haven't investigated much why it works (as I also don't really
>> understand well how overlayfs works yet).
>
> You can ask me ;)
One of the reasons I added the robot report and fix ;)

> These bugs are real. ovl_fileattr_get() reports the real layer's masks
> as its own, so overlayfs gets masked set requests, but ovl_set_protattr()
> treats fa->flags as the full set of flags. For example, chattr +d on an
> append-only file would clear the append-only flag.

Ah ok, I'm gonna have to understand better how overlayfs works though,
right now this basically just goes over my head lol.

> This robot fix [10] is correct:
Nice.
> overlayfs does not support masks on set.
> Please post it as an overlayfs patch in this series, before converting
> ntfs of course.

Ah, ok yeah that makes more sense (I debated whether to include it as a
patch or not, but I would've added it at the end).

Thanks,
koraynilay

> Thanks,
> Amir.



--e7f649bb5b4faa433540f2aff5007873e6a1a00bbd86447a122cbe8ade7c
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaxHr3QAKCRDmj22qf5IG
XL8rAQC1n+FfqLgimpPsfUo/DopwVgDap8AqAH23nq2Zw6RbagEA9Qza7P5si65k
Yh2IadHn+/IckDFH7AVOI/eUFvoy3Ak=
=krjE
-----END PGP SIGNATURE-----

--e7f649bb5b4faa433540f2aff5007873e6a1a00bbd86447a122cbe8ade7c--
