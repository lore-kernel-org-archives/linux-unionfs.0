Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798195407;
	b=ypGfWyEyAJ0+Plts4weQ3Vvs1tXIRjIyMA3oj6UW42QqEJhViRv1NnfMBPuX774rc98p
	 VS5B2aE1teudBHqn+LY1KMUBOkgat8W1SJUlHfJTOfHQ+kElJWxYHVeIgm/HWqh2ocTnq
	 0zceCSvRPjt8rPkxm0WZYCfH7Bk2a4P4qlREimdRJEenV4v0cL0Zo67duBmbpCLB+H2Av
	 gG6e4OiY/OxsH0NcUw3RB77BQiuHx0FC+DRlDjZni8Dz8CzeL2uxPRN4bow5yFsL5sRHy
	 eeZnfq59sfZqWMsR6enIEYHPLV8sAypzeUVf/tWEKgcI2lcXGo9rQVvVyFy7za1659g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798195407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=fm8kc9NT99D5+gddnLeb4EdelbqtUBXLA23f+P6+1eU=;
	b=UDGJdX2Yg0Axi6lXLVrZzv4UCm4BIt15N0bdCHUJ0JI86DEbQUUaTVni8jr7KI8MU9b/
	 XNObpb8CDZiS6ofcs0FCDNjKHIOZG4VEM6DVQTpqXzethns6cZyZCpn2580I6VpLaBQj0
	 YJoa84mLCLu+qQUmdwISVxY4FXXQMQ9DDKmKYELUeIkyu+OZ722ciV6dUscetT+knGhlh
	 zPtUNUi5Ln/cBYn7sXfg/WsuguvXDNo4RJcq2LGh+qa3hbcp9txUiA6wRnDI7dKd+gvRF
	 fu8m6bo8nC27UUtPxu7b5RHiSaETPuZgMzXGrG6UUNB3k4EQlTt7d9ek8N1hUwwp/Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oD9j5xw7;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DD51606A31F
	for <linux-unionfs@vger.kernel.org>; Fri, 25 Dec 2026 10:43:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DD51606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oD9j5xw7
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso3813492a12.3
        for <linux-unionfs@vger.kernel.org>; Fri, 25 Dec 2026 02:43:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798195405; x=1798800205; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fm8kc9NT99D5+gddnLeb4EdelbqtUBXLA23f+P6+1eU=;
        b=oD9j5xw7sE5DJ+pN9/AyWOhZxWvk9h6PBqEWtZ2pMaaauCB+UiAE/gcEreraxnWzfv
         Cs7IcD4WtzlfueuTgxOUQdsStsgzZLS8PjCmhQON3dAmJmWJ8pseG/OG2VV0kaLGzbVH
         2vuT/T1A5pzf4ddb8gFkfzGvOzukprXhVRL2k4M+XO+T1LHY5XbQuNLl1MMSCvG3ZJKq
         HVRuf+20I2AwPTK7iUSMDSJHSl+yfqP/KoUqg07gJalZCKSsFN2FL/4xx5GZiLd8jtX8
         xtuRgB+iovaMSEKfuT8EhaIfGDugRbF6PyddB9XWvGV0X6ovxCAd+lWPCJcU7qRP9FsJ
         nImQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798195405; x=1798800205;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fm8kc9NT99D5+gddnLeb4EdelbqtUBXLA23f+P6+1eU=;
        b=Zcmb6NY/DI6ED7+nf0GedZSUE5t43NwXw1nwNN/rsm1v5eVKc4ILoLvJIkOQlhoc1G
         CJ5v2JjBT0E0mGdyh86JVgR6EruAfvvHQ4JE7QYa35853Rq/KZyFaTQQCIrN/pMpRcVF
         o4mTijQGcJ2zoTy7QvLaduPq0fB8pGPU5WjG2Qao+Bl4npWvS6YZRRdv+ABP2qVt4dXB
         MoqsKi2+oZRegMDSkpalH2BM5ofS+TV23a6FN9xrki2+QT/1Rwh31dMw4FtlwNXUYwql
         L7woFv2+2dnXZaiiWdezPrFefhaX2G3433jUkli1XuXcHRklLaFLNKh8zZ3Lw2/eB3Te
         Jo0w==
X-Forwarded-Encrypted: i=1; AL+hErGEJoZBDIUWDHoYeGhzqfsVV6ksDsWdRbz9n0PX33uEUBZMZBHY+LFvUxJSLmrO+fQSQKSg5BdP3iggtTUw@vger.kernel.org
X-Gm-Message-State: AB4q+uEl+c2Td5fELINYJLtmw53LjkI0CyoAsqA/U2kiYcIF6OY5Lpyi
	E3PX8FXZGYPv1w+uxPQu/6AaHctj4oEHQh08/bQPmAWXiEIADpC1QPqu
X-Gm-Gg: AZFdTZc9nb/bfxN1lNBwDDcYYGTkud8sYY1b/TYtFXfhG0d1tUjiMYOCZPrLurNbRBO
	rtTnOJeghZml0lhMYXLQG6xeSgP31QUoNzF5H9mfLye+5NOF9y4+wa+0OD/OOgcjWH2yvmoKD3j
	uwodfN+T0I04dm0wlsq1yePZkMiujRlRXVZXn4dFNUie8ONwvh9zn9wAKhmK6bnpjfvh5KCEsxM
	bK3scjVrbnNz7sxZ/ArKmVCQgPULAqJv7+2XTRpzENHwGi9YylmTvdjobEVzoTLaPxv2RNMySMV
	nKhLGWyn+OPsxWQ4/dMJp/kKV8it6CCWvSfoJcVb4AYWSYU7dkdQHUBRNL2z1XWZeo3Auw4owZ9
	X4R2XUn4DbRmMEf+kqxY7x37Hj8x4jS/qa+mck4FpZLOfigAqrpPX02wjWm+mUE0VT2CGfFJRtd
	cOCnO4pwPnGoUornL5vXNR8fTo8yLB54PL7+SmpKP9VnHNTdNT8Wskq+oGorvzFXCkpvphOd0Wq
	oAo+71iDf0BZVb9tltDsX6nfJSYIS3q1xVinbQ7ZzGlJqWeIoM875Idi3fWdi9s1hurnhDw3MEr
	9EwH4JnZ5ii95MbcPok8cdIkhNWluwFndY8dWdGk6y45moB51u41+Ta/vMO++6jYlfhmMRgOTUb
	VvXbnUL6PUgydb6SDSpj/g3whMYJxyA2S
X-Received: by 2002:a05:6402:1cc5:b0:6c3:5923:1e7a with SMTP id 4fb4d7f45d1cf-6d2fff907f6mr6028812a12.29.1798195405125;
        Fri, 25 Dec 2026 02:43:25 -0800 (PST)
Received: from localhost (178-84-201-199.dynamic.upc.nl. [178.84.201.199])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cf86e05b8fsm5025269a12.0.2026.12.25.02.43.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 02:43:24 -0800 (PST)
From: Amir Goldstein <amir73il@gmail.com>
To: Qijun Xie <xqjun0315@gmail.com>
Cc: linux-kselftest@vger.kernel.org, linux-unionfs@vger.kernel.org, shuah@kernel.org, miklos@szeredi.hu
Subject: Re: [PATCH] selftests/ovl: test RWF_NOAPPEND on an O_APPEND file
Date: Fri, 25 Dec 2026 11:31:11 +0100
Message-ID: <7420ea16a0e34d7eb8c99aad348fa339@gmail.com>
In-Reply-To: <20261224122142.969434-1-xqjun0315@gmail.com>
References: <20261224122142.969434-1-xqjun0315@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, Dec 24, 2026 at 1:21 PM Qijun Xie <xqjun0315@gmail.com> wrote:
>
> Before commit afa735786a89 ("backing-file: pass RWF_NOAPPEND to
> synchronous writes"), overlayfs could append data even though
> pwritev2() returned success. The synchronous write to the backing
> file lost RWF_NOAPPEND, so O_APPEND took effect again.
[...]

Applied.

Thanks,
Amir.
