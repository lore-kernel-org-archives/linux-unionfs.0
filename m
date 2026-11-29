Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795969938;
	b=2p5sBNAcG8X82dj5piydL9beND1Rb/IW8jOou+DbwZB6Uu4S+GQfDUyq+wEYIh2d/ZAT
	 V3J/IzJKRuK2JTbjkgEd89nmsc+T2tNPv0s1QYIvUHE+dvpGMdOmujbfkN8cT7JC458L/
	 24J/LzeiirshBnarHK14bFqKlUlpxRs5Kk1Yn9j6ukq9XaPZ/53MLtQVqQmYpeaaEua4L
	 95goBMF3xs6xuC0OUgNcb9zWHip1alMu4XcDn9X5lBSWQZKEewYdhgch0B1LiUUoDJ014
	 LBPJ2DB5+Rcp8Hvehlcse+60gRyZdqaBq3nDtUqjSDDjxCH47f9LZlhox+StL+LA6UA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795969938;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=PFaYPIEDWUdN+csuuC2Qt1yAzHnzziKLMCnfVVoOdW0=;
	b=q+RjT8seet+ExjV7oGbbsjfYV0xZBxUNZMt/yr6W1qdxSm/AR2eFo4ntDkES8CeVPyPD
	 2UijjrfzB2AeZCSJRpVT+8U/ndMnAE2Ym/7D/44LK+lpOxLO8Q2M6cHMJ7C78bjh/SF9o
	 mqAfi14vLGLwSWDxY/L8+PthDYxm9pmNMasqraVHmo7wJ1qCv1o5OFab8e5pPI+acut79
	 0p+Z0n4zfWQ32ecAYtI/IOXv9jFhMQizI0vwVgKCKBX81VIdH9l9eTqU5Jv6cCLHcAi//
	 bxSpyzSVZR7jC+01FJ23ItB5SSYNJ/rLpZI47I+H55K0EE1xXsQcPBd5orFWEY14w3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=northecho.dev;
	spf=none smtp.mailfrom=northecho.dev;
	dkim=pass header.d=northecho-dev.20260707.gappssmtp.com header.i=@northecho-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mVpAidER;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C691606A323
	for <linux-unionfs@vger.kernel.org>; Sun, 29 Nov 2026 16:32:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C691606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=northecho.dev
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=northecho.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=northecho-dev.20260707.gappssmtp.com header.i=@northecho-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mVpAidER
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-4afdbe261b3so227214fac.0
        for <linux-unionfs@vger.kernel.org>; Sun, 29 Nov 2026 08:32:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795969937; cv=none;
        d=google.com; s=arc-20260327;
        b=gwJv5ZxsQ02DI7nO1iATWrPRGvUsXf1zpuIv+urmzScL4YEWYUo42QYNoZnrgYmEpr
         Az5HSHKGb7ZfyaeEriWTgc6k/zsUGnUqYv+i9PEA0PIRi+Mr4fAaNSOWs7U7QZG1y6nF
         3P89DwZyJc4EdhnsJrCs7Xo02GtHa6c80B3ME5Y38RQjZVAjpXUset7x4vxW6V8bZ6R/
         BU/2pLfm2dBqYt8vOEwsTOaWcrruj34A8fE160DBhRWXpfuOXYcjbycsxfzeS3RHvsSc
         Sjhkjtls+Xgi5qrVbjdb6zc9KR/2ED2uRHgBBsApVvgjekU+NVlIuv6aEx0PWFni7qOP
         rktw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=PFaYPIEDWUdN+csuuC2Qt1yAzHnzziKLMCnfVVoOdW0=;
        fh=AdXV9vAGHXmKeeoL9nmiCpajDq4I68dom52hqW9DGUs=;
        b=kloyalFXi6mpD1COPTEZ7vVe4neb6+ALbvYv3chZFIUWmiPDQviz3eAzgszdjoNulp
         JVxtwRYQBetaoZUVxSAkO0QHw+83slERQySgGk7BLL0CrNkkLbIeZWH66oa+itOLXMc1
         PmSVAbE+a9xtudCfjJGI1Yl8wVLQXWaFszR8C7ry/xnGzsqfdfr9YevBxiSlmlCVVp3M
         0P9DURmAkQ9euWS7eqEzGYvOVF3zgjvGZxUwuUhWUcQEdVaLgDQ/LowOKLYJof5HmRqz
         rEN1N3o51fOtA5h6U8XPM//Ym1Sw0csfYT30O3JdyjIcRzicXIAgnN050d54BVhxp7BP
         6lEA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=northecho-dev.20260707.gappssmtp.com; s=20260707; t=1795969937; x=1796574737; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PFaYPIEDWUdN+csuuC2Qt1yAzHnzziKLMCnfVVoOdW0=;
        b=mVpAidERQtgKneHrJnLXb/F2G1+TCYtIIRCPusSZ+lHYT5QDrP9yS4Qbj7xFDX87iC
         Tk0lGqT4Pxfp3iTpkpFwSDwwzKNrPCB7jWfG9haP9REMsZnAZjPR4A+I0YgZAfmnxxpW
         lG5QGr7kC5rMWLv9I7KPZev202DvZnvlt22NxcsrGOAKtpyM6DTZRHceQ9ISJPgTK6hp
         fujvmeZZ9HeJqFpMndD9K649KZwqMALArjGJs0TM/yVGdwSpkdmLjMGmZ/5O36Oycc1y
         DkXJKLuqRosHJQHPN6u5sd4U5OxTrShgJVlskV5BhuieaWAWApIaJWNDlc376I8VCkdY
         E3Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795969937; x=1796574737;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PFaYPIEDWUdN+csuuC2Qt1yAzHnzziKLMCnfVVoOdW0=;
        b=CSexYJ9nni6nJQULoApugXe7wXv245rNqfz1rfe1kqqBhMpfIYKLFR/hZFUwYJbpBx
         O/u2VmbyNmIG+7R84FU+MzmGPcuHA8vmqhQzRX8voAkmJNPzhwc7OlPCLSCJaz+0KJrf
         QJBaLjRy+RTUqc9KyQH+exH/nNkOSJ9HLvZQdpXMYT0kQNMS9X4r+Bh4WVD4acJ5rhHf
         tO3YXBj8wz9QeKXefb/oAR4mnpKbOvsgKI+4UoMAFMd6HnUEJtKKgfGQE6nGTRX3QYwV
         GJPfbABWS13TbIAB6Henrt4VnLWJnBjwjVaHkqCGhQfExe5NBwxPIaNyUmd4QNsBUUUA
         YRnw==
X-Forwarded-Encrypted: i=1; AL+hErHKpOXQn1b/KXTAfiuamNU53m+JXrL+K+2vnnga5g4NOJkzk/EwrvJI7GOKzOnPps3KM4TSTZoX2tGZu1Dn@vger.kernel.org
X-Gm-Message-State: APuU4Z+07vcJA77EnntH3UlsJZ2ueG/xg7mnFnpApGKxKe5nWgSRP+So
	7o0+RIGpF889oAVn9zBiZdg9NCY0NpKevpT6mbQ2KuComCdzqGUSw2vOY9AWzim7Osn1mzz/tZS
	+skXs1IhVJvHs8hl43AUdK0H6KjCdQ02hcibkDUHd4kY=
X-Gm-Gg: AZFdTZfpH5j4MfQecumGathKssed7UJnSgPrM4OyzX4h6JKJzNSJqLg8xDze7mslSio
	tQ8amxaj6Eah1uO00qQ8NmSTHyRRE+8PvgNobZJenbofS+533bk1WcCyzVZib1fcLq1IhK8s7Ti
	xMvL2T7j4ULm4N6NjrxJpca1fN/RFguK8+o4vWHs1/Q9fXRDiau8D47m9uEPdvNzB7gzdp+lmlY
	h5oNTvaUkNT5z1I47StI1R9oHNpNRIUP1Lsvh5y5vF5WA44CNTsjmlHiK7863mXTNo/obHleKb9
	xgsEMeWmotiuvB4Im/V6F+4qZoDA0f/q9cSYQLzJWDPj/ppO7WJKbIlusQCiu5YyT9uMj5tdREp
	1e1zrvSLmTuCRUq2Dc4iB2clpCWmxnrqrnylAYleGN+ifqcZuQguTKAM2
X-Received: by 2002:a05:6871:2cc:10b0:4a7:235d:b346 with SMTP id
 586e51a60fabf-4bc7beaf18bmr33537555fac.1.1795969937074; Sun, 29 Nov 2026
 08:32:17 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129-tomoyo-file-getattr-v1-1-b922309ea61f@northecho.dev>
In-Reply-To: <20261129-tomoyo-file-getattr-v1-1-b922309ea61f@northecho.dev>
From: Christopher Lusk <clusk@northecho.dev>
Date: Sun, 29 Nov 2026 11:32:06 -0500
X-Gm-Features: Aa3M54rmXfWhRmvPMe0p7579nJMBancRpwRZszvnshQAlju5p5YSD4X_6i_Rb70
Message-ID: <CALgo1C9hz-qgT40vU04zDZ+F19wjVFycJqFghpsWLbA=bnQRaQ@mail.gmail.com>
Subject: Re: [PATCH -next] tomoyo: check file getattr permission in file_getattr()
To: Tetsuo Handa <penguin-kernel@i-love.sakura.ne.jp>, 
	Kentaro Takeda <takedakn@nttdata.co.jp>
Cc: Cai Xinchen <caixinchen1@huawei.com>, =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
	"Serge E. Hallyn" <serge@hallyn.com>, Christian Brauner <brauner@kernel.org>, 
	Andrey Albershteyn <aalbersh@redhat.com>, shaos <shawnq1@163.com>, 
	linux-security-module@vger.kernel.org, 
	"miklos@szeredi.hu" <miklos@szeredi.hu>, "amir73il@gmail.com" <amir73il@gmail.com>, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, Nov 29, 2026 at 10:23 AM Christopher Lusk <clusk@northecho.dev> wrote:
> Check "file getattr" in the path_file_getattr hook, as
> tomoyo_path_getattr() does for stat(). The FS_IOC_GETFLAGS and
> FS_IOC_FSGETXATTR ioctls reach the same hook, so they now need
> "file getattr" in addition to "file ioctl", as fstat() does.

"as fstat() does" is unclear: fstat() needs only "file getattr".

A second AI-assisted review found an overlayfs case that my notes
understate. Copy-up of a lower file with FS_SYNC_FL or FS_NOATIME_FL
reads the temporary upper file's attributes in ovl_copy_fileattr().
With this patch that read is checked against "file getattr" on the
work directory, which TOMOYO names relative to the upper filesystem.

On next-20261116 plus Cai's v4, with file::getattr enforcing and
"file getattr" allowed on the merged, lower and upper paths, an
O_WRONLY open of a lower-only file with chattr +S fails with EPERM:

  file getattr dev(7,0):/work/work/#18
  overlayfs: failed to retrieve upper fileattr (work/#18, err=-1)

Without the patch the open succeeds and the flag is copied up. A
lower file without flags is not affected. Same results in three fresh
VMs per kernel.

From the code (not tested): FS_IOC_SETFLAGS and FS_IOC_FSSETXATTR on
overlayfs and ecryptfs also gain a "file getattr" check on the backing
path. do_vfs_fileattr_set() reads the old attributes with
__vfs_fileattr_get(), but the stacked ->fileattr_get() calls
vfs_fileattr_get() on the backing path.

Tetsuo, should TOMOYO check these internal backing-path reads? If not,
the hook cannot tell them apart from file_getattr(2) by path, since
both pass file == NULL, so it would need a change on the overlayfs
side or in the hook arguments. I can send a v2 either way.

Thanks,
Christopher
