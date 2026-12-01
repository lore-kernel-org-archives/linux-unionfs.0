Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796160208;
	b=DjOUHMKzsh8UIUdllxt+YatYTU4H9+vWqIIMXrDUGwCAiuB6+cOu9r+uiAF9RLFUJI/g
	 osw8j0/EIsJEMNJwIsgoR+qwDxWLGIr1t/0AvSYFbIF3pNR9pqXDCbC30mBDz5O60Gqoi
	 6uek3uDCDK/35dyq/Ng8tkbzyzSDK1epwzVVBJUDKmFaQ0UXncOKcC6senL3qoDfVxpbK
	 aIpjYDbjeYUd7WqofODBqKs6nzhIlqkzOg1mxkVKOkp1yYdhlAp1atZDjfpGfH7IQRHr7
	 wnnzUWpqOrIWuMywMkn1xwEkUZeysj78HWAnSi6cv+83f2rT4O2TJVSkP1vAf+lIXhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+uJ+PNG+Tf+6/FzgerlnYw/n1RiKfW17DqSKVO76B8k=;
	b=BxH9MbHQGrM/NOvX5xBQdh416z0W9qx6fyWOQn3py5XL66HSBbTy5Nd9bC+FSKNLPasa
	 oDMaAVBkHGaOE2nb1aNMrtwndBA5/Cjh/sE4NOfClxsM09kbD5NYb4A8NpbbilLEOZv9u
	 cqaS/HbOHgWMC03nidnULRyUQzkBneUoRw3tFzKhuHWOBjqKwJf4G1MZAFRmTBMHAJcqm
	 keKbaPtrhHEBM9UOfK9bQf1XapU4UVFC1SyTuCl8QMyZcqwgYfMCvERfbwa+ijPMa2QYV
	 +eRcWPYjWdqAqN8WGEDJL97qwHwEvFZ4moDeRFvJNoPofdp4XOXvrUg6wTgS2H2/FkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Qnc9NGY/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1662C606A325
	for <linux-unionfs@vger.kernel.org>; Tue,  1 Dec 2026 21:23:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1662C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qnc9NGY/
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c4d2b741ed9so1967006966b.2
        for <linux-unionfs@vger.kernel.org>; Tue, 01 Dec 2026 13:23:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796160206; cv=none;
        d=google.com; s=arc-20260327;
        b=DVOleCCbYsFbdyVuTainHTBUBqeBYrXQ+ngUS7lsphUL8O8eBA+IHrXhHhHLN5eRv1
         IQu6j+UzVAI1RZLOCl9afUbPz+iGnRV2AZcZ8C3SXd01OVjmM3EzaEyOg6iLbS+GcIIT
         91UzWrV3qVVofgZ6UMq2LPmq9xaA7xOtFNwANQMNXlqeq6hH8IyvaTI+ewGOKnKwz1d1
         yr+Ii/2ymgidvwXONMbSgmFZKqRidFMiSTSYbgpHXJSvvohDT+kNWvp/wU7mU4zUM08b
         7dFaDsZrVmBQpvWG7m91Cxd++x7YoshK2EogRCeLgmiHOZPR8a7zJY5a10T1GzKV/88t
         fbEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+uJ+PNG+Tf+6/FzgerlnYw/n1RiKfW17DqSKVO76B8k=;
        fh=kMT5s2DgLNWLFFpRW+f8GwXptpcSrEP9e4cfVH0p9E8=;
        b=ahDIkyQaowZPEnXWdsX2pcM9W2CV03h76tDq1iVSKzyk8ko/8LnM57stcG91bUtGws
         gRcJj4HhySrXZUhQhUvLKCDZWVIpkb0kdrgkyKajirFdwwp5B4QpeNy0YevoF0hZleih
         kfQw7LQ2+ba6NByFsVZ4bmChWw7vSTxyO2hFAAmyGo7+LDiR1oYY4/Oapa6QH+9Pn4lr
         6Z5lc0J5fmK1RkIHwCeIjYK+6Osb4v+CZtV+D2WcDU0F7JbtBuwDNIerYvKhIJItGOBH
         cv8kBl/Jv+CfqqlIVpnXGyTA7cfelQkpNnmTg5iiZjOacmTymyOxUmjzsEVz//V6LCQC
         cYxQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796160206; x=1796765006; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+uJ+PNG+Tf+6/FzgerlnYw/n1RiKfW17DqSKVO76B8k=;
        b=Qnc9NGY/4KsX7JaIoGVWwfGhtPtI6D+A7ZWhCx3JI9CG7XP0srl+WfL5tXrxrYlKH+
         G2CmwxvNNlJK+Wox1Y6G6NzEFCpbX+QTZd4zc/oFFRUUa2GJNxz0EhzVvKEeWm4++8/y
         l2Bx42zlqR6+muy79GWXL8j6kc/c3mgWGqIvBIy8VZ7Tjnd7z2LJcFvSrgNGNaEHk+1/
         sqXIL+I5vdOge9jyqCl3teu7IBh1R4Y+3Fa+Ob0Xpjc6b9uVZ3h5Hys9Xf5PBV1+kifJ
         Tuwjoex2sAAc8BCAllbiGVB2uJahx57qaLX27MwfQRL5fDGgFQ5wAgCw/bt+abd3VhtU
         Na6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160206; x=1796765006;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+uJ+PNG+Tf+6/FzgerlnYw/n1RiKfW17DqSKVO76B8k=;
        b=gXHkS2RJ5PJUG/7WlKcGlc3gG9CEjr5cg3PEMDVHJ7BC7k0YDNPd+pBaNmBk89lUgm
         zSXyjrVHqx29pA6vB+6Kcui4YySLm7ox8jvVTFOg1vb2QDu7bhDk+QQgKRQAgNlwFctp
         fdG1j79g9lFDAcfkNyyN/v+PqhCUrU2wMXF+t/paPSbH15fljZDwTIfGCXbLJLnVxpTk
         UFtS3kFkXYWmzd66WpTM4+fFxd9PUWzTFLBPlT6TxdNR8yThd0KyPpucfMcGQChPXcyv
         h/5ivxOgU1VoO6cRyN82Z7bBf7gZ+pvUjgekvISTTRoqzw62HzjUxYmZkY49iBlIYpRQ
         yeJg==
X-Forwarded-Encrypted: i=1; AL+hErGJOGstcw95+CySWcFL1GhUeMIX+2Ps797dakHmhdHGzzf/uTsjtMLYY/YI+YGf3ptoXEUEM4SsrF4I6oYJ@vger.kernel.org
X-Gm-Message-State: APuU4Z/echdIg5qaYGvr1InsI+I6bKjqADtI9NdBZLEH9UCmhepgkMh3
	oPKVHBRJMNLiVPzRks8fuBLVHTKQotjS7eQZl4Is1qsH1qlfYORa+FfJdpps+nFmoiSnggFlQ2y
	JHrUeSIafB53CjCDl9O434JaoE6cc8dc=
X-Gm-Gg: AZFdTZcZHdgX88/EZiQQpuBsFqmdNhU8nQOhNX3bQrgDfee3ldw1dwHq/v9+QpGVwMm
	BOXwFS6pYACgggYjMCJxQqN+/No5M48qxx75eKdPDPUCJ+XstEvMbKWCUwoyNiNwjP7XXA4HxU9
	AHwYIoszX47YNVjcY5CncqlTDbNFRX8cuZ9LSikqFc5b7XtliLt2t1HDrHFDQGqJ1qOrp7LM4mg
	MfcvCQMqVO01388WYSHPUS/fYJ8nm0pewkb2ny/RK6VVoldmn/4l/s7L/PT60yYgMHOM+egkpTk
	aLLVZvbu5d0pc9fEIMBw4HS7bfLnqRags96ZgPYPCQ+qzkZaa2jHGwfaDlTJhSfJilrSVpcJ6+O
	emLq1oqs5Px04BzxGfDB375/KVjfd2QGGQnPwvohKbnfl5erIan//+C4jI3tKuz42pLGpqPUCAI
	2g6kstI4lKoCtr4pg=
X-Received: by 2002:a17:906:9f91:b0:c51:d157:a7f7 with SMTP id
 a640c23a62f3a-c51d157a8bdmr1357398466b.35.1796160206295; Tue, 01 Dec 2026
 13:23:26 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAOQ4uxg-WYz6zu8LZbVrgBfS7rJx0hMeX9tZkLQ=WnYznjfOkA@mail.gmail.com>
 <20261201204328.30892-1-lauri.gates@gmail.com>
In-Reply-To: <20261201204328.30892-1-lauri.gates@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Tue, 1 Dec 2026 22:23:13 +0100
X-Gm-Features: Aa3M54p-3eWUgJIymu7fsVbYxHWkXNqNLUtOSx2i1LF3T57U_nNCQmSnvI8-Ub4
Message-ID: <CAOQ4uxhoUrfo+3pXk5c5aAEuCLC3HQ-Ca73FQa9r1Nir5YtNyg@mail.gmail.com>
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
To: Lauri Gates <lauri.gates@gmail.com>
Cc: koraynilay <koray.fra@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>, 
	Hyunchul Lee <hyc.lee@gmail.com>, Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, linux-btrfs@vger.kernel.org, 
	linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, ntfs@lists.linux.dev, 
	linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 9:43=E2=80=AFPM Lauri Gates <lauri.gates@gmail.com> =
wrote:
>
> On Mon, Nov 30, 2026 at 10:04 PM Amir Goldstein wrote:
> > However, a filesystem can only report a new flag after it has opted
> > into masks, so if a new flag requires converting many filesystems,
> > it may not be realistic to maintain the freeze rule.
>
> For writable flags the freeze rule may hold if a filesystem can set
> has_masks without first giving every FS_*_FL flag an xflag. The
> FS_IOC_SETFLAGS fallback from my first mail does that. With it, an
> FS_IOC_SETFLAGS call that changes a flag with no xflag
> (DIRSYNC, NOTAIL, ...) reaches the filesystem as the full
> read-modify-write request it got before masks. Every other set call
> becomes a masked request, as in v3. With the fallback, ocfs2 sets
> has_masks with only its five xflags, and all six of its other
> FS_IOC_SETFLAGS flags still set and clear.
>
> A new writable flag then needs only the masked ->fileattr_set() of each
> filesystem that adds it. That filesystem sees which flags the caller
> named, so it can tell a change from a bit the VFS carried over, which a
> get_only_masks filesystem, fed read-modify-write requests, cannot.
>
> My last mail said get_only_masks lets the may-share series drop the
> fallback. For read-only flags it does; for writable ones the fallback
> still seems needed. Could v4 take the fallback alongside get_only_masks?
> On top of your diff its condition becomes
> "fs_has_masks && !(...)" in fileattr_set_convert().
>
> With both applied and ocfs2 setting has_masks, not get_only_masks, all
> my checks pass, including the six ocfs2 FS_IOC_SETFLAGS flags; without
> the fallback those six fail with EOPNOTSUPP. Tree: v7.4-rc1, v3 1-3,
> your diff (zero rw_mask returning -EINVAL as in your tree), the
> mask_to_rmw line from my last mail, the fallback and the rest of the
> may-share series; x86_64 under QEMU.
>

Not happy to do that now.
This complicates the API contract and works against the end goal
of converting modern filesystems to use only one API flavor.
If we do that I think filesystems will need to declare which flavors
they support (has_masks, has_flags).

We can reconsider that later if the need arises to add a rw xflag
for a filesystem (BTIME?) which has many _FL flags and we decide
it is not worth it to convert them all to xflags.

For now, if the needs of MAYSHARE flag are met I say leave it be.

Thanks,
Amir.
