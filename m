Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796157812;
	b=TLzGi6ZL1shZhQczJKcNRpH19STFhlxEUIkSGTzPxH8YRPoXS8exxsBVRtN+kGhcIx23
	 6RzKLgcDPb8k7q2cqniyG0g9Tnvwup+3XrfpGlRYKkNZbZtlPPSpsb1Cz4Gt0kwBngitC
	 LoGpCY7JfRIO3Vthhi6NgBQOr9mU5QGZ9eyx/cUiQPdkRL0FQ/g7mrCsbFPfY08J43XNa
	 W9/bIS64cqB4/ak0ceG4Qp6ZRcfE/88boz25qFeBWkwXT5L5VtljRZAt/qoXbl5brLgTM
	 zsYlodEm3pPSNVaEc4qq9v1/iE3Q8cW5pARsr8BPVBMSuisITSa1Y41WtyBr/MdJC4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796157812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ljEH4LBSPD8Lyh020yl6N+tZfH7lJcocddmBb8Qn/qU=;
	b=DJpVrbRMXx+Lre8+K8XVheTf3vJ+wDT5aV19Q/wE6G8TswVLggaCKLjWNNtpw0mdB3N8
	 o69ecCEXdkM8yZ3cPEy/zihip1UvnJjmBtlZo3LcBuuNkqCQ5imkfCuVRzx5LlL0agg1L
	 fnAFOSckjfndjPEnT4dYQumBl7kabihqR2e3XSF3XsVlwTjlyOipxodW8+1Ztw1XHgIuC
	 Ohb62FzqXXna4cSYfitIhae4Jl4WBgcihmNpaVurfbLukifge/Ui0Q0MAmHz1/y3tDt28
	 MPh3UWhmM2AvrbABvjJ01OtDlBIRIiB9QliKj/yUV4phZB3eN63sdmqSvnXD51CTT/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="LXOg/B8K";
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D9CE606A329
	for <linux-unionfs@vger.kernel.org>; Tue,  1 Dec 2026 20:43:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D9CE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LXOg/B8K
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5be3d5927ceso1814046e87.3
        for <linux-unionfs@vger.kernel.org>; Tue, 01 Dec 2026 12:43:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796157810; x=1796762610; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ljEH4LBSPD8Lyh020yl6N+tZfH7lJcocddmBb8Qn/qU=;
        b=LXOg/B8KmEnh9Yk3RsENDVrRSiNZ5vnALY259fefQq06XuWTkpsPcYazucWSg+7prp
         q7kJ4Mz7FIkyHiDfDuzMQ7zIb4oTYs6O7JO3PYlVe4mSTvHzjwkwtuZcJ5CrTfa/DxZr
         1hHBLfgMyvbxtczfuUukaYdxRL47+9jUpx4aunD2Cl8wv+Y0ypbmfB7qYIvCaTjbPOd5
         qSWFT9ECU3XGsHv9ErPACNVYTqXjX1fwsYTfsHhCappXcDrCLxQHsb7HsJZhlA2FK9Ly
         6sP5350TF0F6lw4hrzIkX7OFUonGsXyfFsCUKWW0PUb+38lI/a2sgujoARwPbS2Hok5u
         bZ1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796157810; x=1796762610;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ljEH4LBSPD8Lyh020yl6N+tZfH7lJcocddmBb8Qn/qU=;
        b=n4eB7S3mtJAEdVkspsH6B/6mhdKbb0IHnXaeCttPJdDNWxX/PtTHK+95UeD6qJIsvL
         +UTJ4DNRb6iQVeB3gZywJeD6MDwCZYGvFFVfk4r65QjgJXR+jl8L/Zh8DGdLxE1GrQE/
         vbhBV+nRtJGFEsHkAauN4Xp2x94uZkkGN9LuGbifiebR1WLIvAErgjhaRZBfrhGL1fqr
         MNge8Ta76ho8+hL7HU9lB6B42syOEPbJRgLgnLvbmAONcrIhrzWJZvlgSt0DXVd8F29H
         /rO/Yta55PCissnex+jAhD4Q7tDyc/W1I7JaSBbgji66UtNSNab1s3g+ljGSNof5mziD
         MuNQ==
X-Forwarded-Encrypted: i=1; AL+hErF9a4LvKgqe5UQxsbgUe7/vPAkE5361VnO/aSJeTNAAZj/itkzVF7WzskeyGhg1YVZBBf9fcITBiJXCr1V/@vger.kernel.org
X-Gm-Message-State: APuU4Z8jXRNzpp1l0/JmIOibBb1vBNGQtell9A4gzl7arHN0hiZiEKzz
	gSo0rN1dOdXH3uEEdQv2dC87d7iwd2F1a500Gs+O/l8AoBHIr5J13875
X-Gm-Gg: AZFdTZe+89pRnsJpMQoOa1N68ZsRmwNqGiGzG7TTGjiMzXBe8D+fgzP1/jwqvn8fXCC
	rRSUBFTEf4x8JfhRAfMXnXwslcNKM7HTCm50o6A5vHCNamygh2RPRQYB3PBnOzJ/jUtY0ApFPyl
	IR1IUo54tiXVT7WnefzO/W55FWqK9RUKVZc9pRp8V0ajtYzlQ7+vmNp/OWx1A2DDP1Jvhb3jbGQ
	VisAsJdCcneP5s9h+EOIg9acTVmTE43qhWNXw5NGdFduC/JFMXznwbdGECP718CNodYhjtYjn/l
	ZxC5roEGaItMjiNMpMu47iajQkcOicVU2VCbt/gtcncuy2lYtawXJZkyYHVUCD7eDpzC5KEoUQz
	qXpZt1PRxNqCDBK2TaNtwYGpaE+TsoPj6fLGDRb7cNfncltalSvgo6dTqGUvvsGe80fU3Dkgwqe
	6zm6jv7NoxpcioLpn22h7LRKeKJVij/k5GsuXZfVQY1ZbZMkzuFfzObhm73fULgkpv4ar16ev7n
	4Ac0kJLwoHSS9K4TQ6s/qjNDT9Lj02cSHkQCNlNwfB9YbUKLLBbuAf9FcYy43py5ZSn08S+KYGK
	Lvvry1bh9+sdGboOY0k/EMk/3eD2AneXJ+R1Fm14ewjrZ5NffriTml4VVoMjN8Y6TnjRbe7oFK0
	Q9HX7tYj3/oc1oWMiy6YR3m1B6SAvsn9j0ZZnp1pD3/UAABst0dLzBCNFMXypoYthcibYGTj8in
	RXlg==
X-Received: by 2002:a05:6512:1315:b0:5c1:5974:8a54 with SMTP id 2adb3069b0e04-5c1bc6f6f1bmr10921757e87.5.1796157809565;
        Tue, 01 Dec 2026 12:43:29 -0800 (PST)
Received: from Lauri-G-Pro-14-M4.intra.lakuz.com (n2vuxegclodz2eptmkr-1.v6.elisa-laajakaista.fi. [2001:99a:2ab:bb00:9cc7:5f2e:4be8:a88b])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd064420sm9195357e87.71.2026.12.01.12.43.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 12:43:29 -0800 (PST)
From: Lauri Gates <lauri.gates@gmail.com>
To: Amir Goldstein <amir73il@gmail.com>
Cc: koraynilay <koray.fra@gmail.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Eric Biggers <ebiggers@kernel.org>,
	"Theodore Y . Ts'o" <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Alexander Aring <alex.aring@gmail.com>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	Miklos Szeredi <miklos@szeredi.hu>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Christoph Hellwig <hch@infradead.org>,
	Dave Chinner <dgc@kernel.org>,
	linux-btrfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	ntfs@lists.linux.dev,
	linux-nfs@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-unionfs@vger.kernel.org
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
Date: Tue,  1 Dec 2026 22:43:28 +0200
Message-ID: <20261201204328.30892-1-lauri.gates@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAOQ4uxg-WYz6zu8LZbVrgBfS7rJx0hMeX9tZkLQ=WnYznjfOkA@mail.gmail.com>
References: <CAOQ4uxg-WYz6zu8LZbVrgBfS7rJx0hMeX9tZkLQ=WnYznjfOkA@mail.gmail.com>
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, Nov 30, 2026 at 10:04 PM Amir Goldstein wrote:
> However, a filesystem can only report a new flag after it has opted
> into masks, so if a new flag requires converting many filesystems,
> it may not be realistic to maintain the freeze rule.

For writable flags the freeze rule may hold if a filesystem can set
has_masks without first giving every FS_*_FL flag an xflag. The
FS_IOC_SETFLAGS fallback from my first mail does that. With it, an
FS_IOC_SETFLAGS call that changes a flag with no xflag
(DIRSYNC, NOTAIL, ...) reaches the filesystem as the full
read-modify-write request it got before masks. Every other set call
becomes a masked request, as in v3. With the fallback, ocfs2 sets
has_masks with only its five xflags, and all six of its other
FS_IOC_SETFLAGS flags still set and clear.

A new writable flag then needs only the masked ->fileattr_set() of each
filesystem that adds it. That filesystem sees which flags the caller
named, so it can tell a change from a bit the VFS carried over, which a
get_only_masks filesystem, fed read-modify-write requests, cannot.

My last mail said get_only_masks lets the may-share series drop the
fallback. For read-only flags it does; for writable ones the fallback
still seems needed. Could v4 take the fallback alongside get_only_masks?
On top of your diff its condition becomes
"fs_has_masks && !(...)" in fileattr_set_convert().

With both applied and ocfs2 setting has_masks, not get_only_masks, all
my checks pass, including the six ocfs2 FS_IOC_SETFLAGS flags; without
the fallback those six fail with EOPNOTSUPP. Tree: v7.4-rc1, v3 1-3,
your diff (zero rw_mask returning -EINVAL as in your tree), the
mask_to_rmw line from my last mail, the fallback and the rest of the
may-share series; x86_64 under QEMU.

Thanks,
Lauri
