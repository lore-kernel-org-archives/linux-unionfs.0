Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796503319;
	b=Pki2gCDSxi/L4CAmJFQNh87vspE5ETHlbH8o8f/M8mTu7rQ5aqbXIAYsgvKX9NqgzitU
	 v3DCo/DT85tLQx8n5M6KAqsFbgX/kVabmUyOI6wvto/9qNS07JnXjVT+jXZAco9zQ7rfN
	 BjMpyfqeH9rlaaMZdnXromrwluQNgTqKdbqs7pJ1u7s2sMVsXl6sJZ91bUBUqO0+uo22h
	 1EfRJEfzqnSHK2XDOsY2jNwhMhpMQaj5CfijmNip2f6R74zQsmu/KKc0qigdVH61WE3vD
	 JNYJlKAAqha9vpSz2P8SY3XDB+jd56FNpA/A6S9Dzlia3N3TB0Lv79sIO33qfeLLnIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796503319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nz0Fc+XlaEc8TUJC9R90dUiRZ6Rv1hfAKvBS9CKBQq0=;
	b=KnTiF8ked42uo8NV3t0IZYXrQySFg3zXZ+xwJ9oCor5RnUzmzOUh3KY0IknUmS5DsO2S
	 cJeN+JI+4KWlhblqvXt3Wle2QfQuWLcmo3iQ5JT7idUFnyHk26rxYrGQONRO3OTam8XRB
	 XPlWBpTc8n+08KUSAHZZtcZoKHV6xVkkbXx4OTANhIo7FiU89cNgZl3kYY7S9vuyQ2riN
	 ehJ55HZRC1DvWpba+S6Lo9eL9RElUBp7bBE7Acmq3NBJzKb9J3+8Q61NYh80L7v4YS59i
	 smG9A6EchyikA1MEonDi2XVydRcjp0hXTvjE6shlYuqsagUyeUAhwXXGJVpWbZoWzHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rX396U7I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8C56606A322
	for <linux-unionfs@vger.kernel.org>; Sat,  5 Dec 2026 20:41:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8C56606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rX396U7I
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b87a240de3so2281907a12.1
        for <linux-unionfs@vger.kernel.org>; Sat, 05 Dec 2026 12:41:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796503317; cv=none;
        d=google.com; s=arc-20260327;
        b=H25JShs1MfX3YBGunwCvDXrHm3Xk16SkU9td92gJSp3J5Xh6OJ87L/X96bhPhT7/K1
         Vy2p9rVBdx9CkKCZZ44C7OvoWfDEu1wNDxk2Bi8Toh/xUqke+MEMu0GBHiofvOZTyZ9u
         DZ7QqgNmpox0+fltyfuokL5jfwo89uy86ZqBYaW0+Ji++Op6mjcmi1AG53t/xFLD7XiJ
         aXa9NYNaOeRNpG6uAz7sGcqzoC/jSzuqsDXrXN8yhbqxQWqChkp7+C0Jyr0BNSHC2D4m
         I3+qAtgl4gIx6U8+8srPuN8gqt6APlu1jQJK0KjmETL/1vdUNvdKw5SqFEWxk5L49pjP
         cvcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nz0Fc+XlaEc8TUJC9R90dUiRZ6Rv1hfAKvBS9CKBQq0=;
        fh=26+1uatPCSJdtyMjfojads+XWWaNW9MiIpl6PuM8FL8=;
        b=MncoMuOcpMctsxIOIIcc58WcKdRt1FHj4yOr6T1zgTAfOQPOPlvH23nRHGAG1LSeeK
         nuODkESurtNNLcsfkUfpKeJpWI/6+Qr4OC575V6mxI0lOO6knkD3CMl/NZgSkS8nqN0U
         kfT1wKZJdTjv7C/a40dtK03+FwWPyhfIZzKKjbwZlUNniVi+dpkrNzKjLJCX3Mde5eqr
         UqFE7yJgZRY019C9c02znoPeLZOvqYMT0PunQ2xz1tBJoTsvdM69pP5EnhdyoaJkMfwj
         mTLhhPyIl0XQusie+k6KZLNo1HDORuMEBZugvbuiltmh4MyVWTN3f94wHqem4Cwmn/HM
         Q3bQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796503317; x=1797108117; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nz0Fc+XlaEc8TUJC9R90dUiRZ6Rv1hfAKvBS9CKBQq0=;
        b=rX396U7IYN5V2yRUNj9egh/Ln28U3+oqet4pos/qMAd+nSDk3U8zIZYh1InihbkAl/
         ET7DNm9AJS8CM6FS1d+kn0AlT8TyyJnSyvBC0fk1teQWt+/R8mbaTA4G+N29AEQHtvve
         uYXj4UwWuTD2S9/ideZsKw/Pn4H6HNLnIe4LgokziKCqRKknINst1t9Inj9yNiZiMXog
         hRkrk652LGeFwxL7EVVQmmOIr2glM/sGeyud4QbSO4zk4oi3LVcNxydxlqwGXisTUzvt
         mUIVf8oWdGwVw0DeAJ7rSpZhER2kCiuTWI7etXHiseARi/2acC/Drt5jSS4EkCC1+M+6
         XUSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796503317; x=1797108117;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nz0Fc+XlaEc8TUJC9R90dUiRZ6Rv1hfAKvBS9CKBQq0=;
        b=ekVSeVxS0DADnnPckoAH2LcH6mSXCQSUWlLriFjaUY6K+wIIRmYxxVVnI0yILifIdO
         DrkyYmDJli7FIy+k59HwtBus2bdTJleve52LWORANUmAqi3AqEfK+HwYcWvHUByWVhZL
         Z1zWJUM+J0NhS1P7BgH1ITU0hqlIR1RrtHB5weaZ9++nESyFo4GdiYdmMDfs7Ot87/Da
         SRSwDRZLYjYO6eQMnrEL11VV2pQVlWrazgQk150JTrDjujJeaHX2OzW5vV/ijEjvNW9d
         +8274eMrx5P62fvSa9VX1vfQO6BLEa4qGIpSO0Zus63Lvm512Om+TQe/DKupFXtflIHa
         kkMQ==
X-Forwarded-Encrypted: i=1; AL+hErGAYj5Y8fnV5BUvFwwW5VSo4gpTmDhZoMIVy7eEPXXcCOeu5R+h0iC/eeWNuJlDXUiGhH6kctGwATbzwm8F@vger.kernel.org
X-Gm-Message-State: AB4q+uHa+BLN0oStzKu4J480xYEJSw0UWSk4GW53ooKfx5A9gkR4dR0g
	FMQg76RLrVmNK4+N9Hwqo4bsDQW+mQSBlmRTMYTuDxhIiFFObgeopKpHxyI7FKvjv2R7lrpM4Ju
	S0l6LgbKuFAvLBXDFbc+N6dxYCjmK2m8=
X-Gm-Gg: AZFdTZcb5Fh+xq9kcqyWaTPK+WHwHJoinZ4TFE0HGWxgrLvbzX4IIZ8G+MfsftT/MVb
	JViuvQkEQnDoGBJ+7dGAkIcoRPDYBBwMf6s1Db3jJ47bS024idHqn4tahbG0Vax0Goho33A8JmM
	e9ErVbjqx0dnNJEBkkHzVz4Ds7ZoDbhvvRJHEsjvq46Fgt+4lOif0EFo/LnnTj5IVVQrA4Vg0fW
	ehLnlS3MeQIZd0aRm193Gr75iy6Z7NqhI26CY+dGEQ61sFaqRlQSnLBM2hBNB4vgdkMpUKKJ+dl
	Pvts3UdcsYlKbna/LVNNrBoyiFydF1rxEPGfcKLxkOKyGJyfDJfg+2bWnG0hhwt9hkuq37GDQhf
	NztS8tPJq6uqkM+BDIWRUYLMDOl6s3rKLiPUeihe7xbpEITuM1JAobPQY7Ad2UljoLuLSbQ==
X-Received: by 2002:a05:6402:3716:b0:6bb:791:ff67 with SMTP id
 4fb4d7f45d1cf-6bcc0bf5b9cmr2918548a12.5.1796503317007; Sat, 05 Dec 2026
 12:41:57 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-10-koray.fra@gmail.com>
 <CAOQ4uxiFsxiLx6ZwFvEhSVN9v9rykc6f=U_thFTJ05Me-Dn8qQ@mail.gmail.com>
In-Reply-To: <CAOQ4uxiFsxiLx6ZwFvEhSVN9v9rykc6f=U_thFTJ05Me-Dn8qQ@mail.gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 21:41:43 +0100
X-Gm-Features: Aa3M54oC0bp3nW6ovV_11FtQqC45XkPhVG6lASjgDgRWv8WqUnRdcWwObSa04q8
Message-ID: <CAOQ4uxh6acj7fs+Hjb_WqgUokLigjc8cveyE=NtFWgweBuB-wQ@mail.gmail.com>
Subject: Re: [PATCH v5 09/12] fs,ntfs: advertise COMPR/ENCRYPT xflags in file_getattr()
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 9:21=E2=80=AFPM Amir Goldstein <amir73il@gmail.com> =
wrote:
>
> On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
> >
> > Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT and update
> > fileattr_fill_*() helpers so file_getattr() and FS_IOC_FSGETXATTR
> > advertise them too, in preparation for upgrading ntfs to the masks
> > API ([1] and newer versions).
> >
> > Since FS_COMPR_FL is read-write only with FS_IOC_SETFLAGS for some
> > filesystems, put it in FSX_RDONLY_MASK but not in FSX_COMMON,
> > following the FS_XFLAG_CASEFOLD example.
> >
> > Since FS_ENCRYPT_FL is read-only with both FS_IOC_SETFLAGS and
> > FS_IOC_FSSETXATTR/file_setattr(), put it in both FSX_RDONLY_MASK and
> > FSX_COMMON, following the FS_XFLAG_VERITY example.
> >
> > Since during FS_IOC_FSSETXATTR and file_setattr() (without masks) the
> > VFS strips these new xflags (because they're both in FSX_RDONLY_MASK),
> > ntfs sees this as a change on already compressed or encrypted files and
> > rejects the operation. Fix this by checking for fa->flags_valid.
> >
> > Link: https://lore.kernel.org/20261122000856.536902-1-koray.fra@gmail.c=
om/ [1]
> > Reviewed-by: Amir Goldstein <amir73il@gmail.com>
> > Signed-off-by: koraynilay <koray.fra@gmail.com>
> > ---
> >
> > Amir, I kept your RVB since I just copy pasted your change, but tell me
> > if I should've dropped it.
>
> It's fine

Only the fs,ntfs: change it to fs: please

Thanks,
Amir.
