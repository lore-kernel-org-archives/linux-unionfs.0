Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796565895;
	b=vhD1b4S3Xeb1UFmegZzzAHNCV30UHHDHFRJACryvZ9DCyBzIxzQDApxOT7/yT4aAtm2f
	 3X+pRx/GljDUd1CQc74Sm4iHAk2j7F0V9ufQrVVcH9QRlqipoLVPSsbkX9WzL21Q3nmcG
	 l8CRmdfTWNaGv0rjQhX9KecSADKxjVS7I72roc8JdvvzmntDXhwM0wt3hHvC6SXLmBWXV
	 clJ5iTcrgLkl72+fJs910tq/lPVYihrFABYi08FcKgpe6BLm9X6znrMM0EvveMl2b06f5
	 Z71YsfjwCXDYaX+5El/JNYVb5HYoYEWD2hyLyF9kFmERUKqNLbxoAJrmgCVobUAzrlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6lddqum8mJ1DtxXel1YzoZJvHoQxBIEecgsrlsP8AB4=;
	b=mF5JsKGZLnk246gEodEn4gFjcUi35+3af9Bdz7q31TaFYfjuKAKaCs8DKDGcMmVc5unF
	 R6Y457v6JuGulVeE/ulxzH86XbNB2A6zOumw3xFUyuvpJDXnMHPCQa7x9csmAIvPax0TF
	 1U6fOG0i7wYl6WDvFNmTEiRDUnD4mvR8rX8fhpug7tsgKz/zGtuYyNNlcyPiDbRfcWZzA
	 rUu/H/fIb4NhZ3YEUJvIAHJxpXO3FwsNb7HHhJ/+p1p6HzqTJ+Hrl2oOoVl9vVTMdE37m
	 YSnPhRBW6GBZCCyoN28G6vks7YFrKqj7MSTK01f4F4l6d0Z1+3BqL6rssEc052zZJmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jcOJoDoN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F5F5606A330
	for <linux-unionfs@vger.kernel.org>; Sun,  6 Dec 2026 14:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F5F5606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jcOJoDoN
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso5639226a12.0
        for <linux-unionfs@vger.kernel.org>; Sun, 06 Dec 2026 06:04:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796565893; cv=none;
        d=google.com; s=arc-20260327;
        b=MS5Zt6b/hRHmo811wbfF2vB7AiHrppmccR9VZka5wTd7/efu/iAUAipqPJbZ4U6Rl0
         n5sgYELZZ1jZi3rjc4yBOSode8Zsd63BAo7QG1lu3hqe5F+bg/k9x2wKKgqgh0dLY5L0
         tcmjBBW0CIClwJDzNHARIU9QQ0yUtJlkaAxf27fBsD+/b9VcAakWaxCqsQe6Ly2dVmfS
         iMTzwyJ94LIELQs72mskCZChil+i9M0jdRc3CKthOzWi5uhyKfoY4U2W2MIuWcq0zhYT
         xq2q94QhE+XsHeEGkkmRWr+jK/JkraWUr9I09h1YnTgoQed5mu85uZKDTPcewEg5SBIF
         an4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6lddqum8mJ1DtxXel1YzoZJvHoQxBIEecgsrlsP8AB4=;
        fh=iQL8tozUechZFGk6NC9Mvl77zX7+8an9ehNl1vnyYMQ=;
        b=JCTjgborzoqaMyh5VAhdOYaBHJ1VT93P4q8xRoRHYS2NlWGfya8YtZp5+0CxMFTFXa
         X7tW6TcZ5ADcBiZJEndMfU2FxE88/hbJtK3nSQ/NTvnQ1GewsQmx1n0Wv7VJrA1vdxOp
         6Tdg7s0JwTgo+phaNHDHXcScLXRVUV6LXVZC9gKGYkZEPLczF63ouMlSHtbntUA09ply
         wbqYiDLO3U/lbcMQFfPEIXQeECNnEsOy4EKb0pbJY5OxIdX7Q0Gq9PBcQ6p5yLsoK4SD
         2pGlEFCALWdMKvi5FkrXcsjrRF0WGlI+LHhJ64xiTfGXUAMtRNcwYoHHcAn6VprLsnVa
         YeYQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796565893; x=1797170693; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6lddqum8mJ1DtxXel1YzoZJvHoQxBIEecgsrlsP8AB4=;
        b=jcOJoDoNaV7yF5pmNjKpTdREgDj2YTTym/GI6IuSm1w1cz+6z9Qdmnxugd87bGzypr
         v/Lhl21HliliWxv08V6thZbprxENT7vy8aRboHuS3xDCNt5NZ0IgWxHMLT1rmvVrgVO6
         eHN0MMA8HHVrVfBdP/zJ/GN+p0+D2ZARmLoE92NCnoSh50qfIDveGXFLanmUtUflzO/P
         PzLYA1Hg57KjhnOFwGl0m+AyLszXW6IzraXX9lDDAQ7PDe/h1Ig+RxSjme5o86MbhagZ
         C3SkrH/903fHoDunrenSYa49pz65GlGbOVDWIvToJNQTvStx2C9uNA9c4MpGPUUClhml
         F1oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796565893; x=1797170693;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6lddqum8mJ1DtxXel1YzoZJvHoQxBIEecgsrlsP8AB4=;
        b=bo8NOcm7k1C8AB9iqNDnElwOkZK/dBi5dISvvyzOmgUHLNI/gXvItpa0Dqmn03+PpS
         jNt+E+hYtN00YjVkJk8yUEWWiJ5Y2dsUtZKHzA1pnrJOHwSZPiaY75+SdzHRsgW6+GYw
         BCvc/zeINefPFmUEB5stAofWHnjsV1PCYL72sT5fBTHDhGSmFulH1cIc7Q3RKEJxEmxY
         YpHy4x+8SgtB9Rx673N3H8BNhxpE25d3tSYkVZoI/2swD8zzqbJp+tptc16KN0+6UrkO
         F7u+f5uP6Tdt3TB1EqK/dJQeAt83PkRlgYEGmvzpRP3YOLVezOvrCdLfUTQvQ1qufNwN
         k3CQ==
X-Forwarded-Encrypted: i=1; AL+hErEAZlIWb4e/j9JI51aemyL45v1wi6BrppJzzEc+LU4JWgxCs+bXUKn3gANuq62GcGiR+XOn4efnopbEFj7J@vger.kernel.org
X-Gm-Message-State: AB4q+uGX8zuspIAYGhaKfdxf69CkCy4isWv/lu6rnHVsGXQ57EoSUJel
	sRFa/4dM3MvSor/EOEgHOBhV/ee3p0TZS9p/A8vH5httPZeRK0NhmDhosuDMpRD1Hu0qX904qo8
	e7D4aJhHklrYMqDP/solMOpzc5TxaGFw=
X-Gm-Gg: AZFdTZcNTTUuBlDqEnUuRLuCe5B2H0ZskDe4fa6yjeAJJeQC/5xBS/dCp9Cr6dCcQJ4
	WKJh+9uVG0FoqT7qy1AfOvYD3itdMzR1aikORFGWLW0JaX2GuCGLF8oQQ3vzeX8UttdwqnRSdS4
	W2OuDnGgyioI+ujO1YFP3siKxk+w3q2IetP/oVj5kynfl//YW3DU4RpVSdokQT/3tRAPh8nKgYO
	GcSKI8lxCuyLJY91hkborWiLqnYI1zKWJQb/zsyMvBZi6FM5dd7Y1MlLOO2H55PK9CpmThBan1k
	g6929ZYyM+4pZBy+WURPKseazXfJefXTWz01butzDuwCBK73e4JKCWaNQ8G/fmqCcwO5CG1HNF6
	z+krHsAWlNSK7i2853+Cc6WdN/oQppov+ZcnWai0B6v89bLFzUlv2Z9Y00hBPk7X9drHsFg==
X-Received: by 2002:a05:6402:5686:b0:6bc:9126:d63e with SMTP id
 4fb4d7f45d1cf-6bc9c6c675bmr4550767a12.19.1796565893196; Sun, 06 Dec 2026
 06:04:53 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-5-koray.fra@gmail.com>
 <CAOQ4uxj3aP3pc7hhBe7FeQvcAuhq0HpHqKjudLYfEQT553actA@mail.gmail.com> <DNDPDAPAYIGC.3BI81Y22Q8QNT@gmail.com>
In-Reply-To: <DNDPDAPAYIGC.3BI81Y22Q8QNT@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 15:04:41 +0100
X-Gm-Features: Aa3M54pXVPYByQ1o2DFIiv63lkfI5bFmzc8l7VnoBRmHMXU0A-9WdFw2q-noWKQ
Message-ID: <CAOQ4uxhkD4aQ8=gvh=3LXsmePyFEpifO1E-cWQkd5z4vgCjumQ@mail.gmail.com>
Subject: Re: [PATCH v5 04/12] fs: switch fileattr_set_prepare() to xflags and
 refactor projid check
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

On Sun, Dec 6, 2026 at 3:00=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> On Sun Dec 6, 2026 at 1:19 PM CET, Amir Goldstein wrote:
> > On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com>=
 wrote:
> >>
> >> In preparation for the addition of masks to the fileattr API, switch
> >> fileattr_set_prepare() checks from using FS_*_FL flags to FS_XFLAG_*
> >> xflags and refactor project ID value check to be cleaner.
> >>
> >> Signed-off-by: koraynilay <koray.fra@gmail.com>
> >> ---
> >>  fs/file_attr.c | 30 ++++++++++++++++++++----------
> >>  1 file changed, 20 insertions(+), 10 deletions(-)
> >>
> >> diff --git a/fs/file_attr.c b/fs/file_attr.c
> >> index 77e2f1bc22ad..c1a0272f1a83 100644
> >> --- a/fs/file_attr.c
> >> +++ b/fs/file_attr.c
> >> @@ -74,6 +74,14 @@ void fileattr_fill_flags(struct file_kattr *fa, u32=
 flags)
> >>  }
> >>  EXPORT_SYMBOL(fileattr_fill_flags);
> >>
> >> +static u32 xflags_to_flags(u32 xflags)
> >> +{
> >> +       struct file_kattr tmp =3D {};
> >> +
> >> +       fileattr_fill_xflags(&tmp, xflags);
> >> +       return tmp.flags;
> >> +}
> >> +
> >>  /**
> >>   * vfs_fileattr_get - retrieve miscellaneous file attributes
> >>   * @dentry:    the object to retrieve from
> >> @@ -201,17 +209,20 @@ static int fileattr_set_prepare(struct inode *in=
ode,
> >>                               const struct file_kattr *old_ma,
> >>                               struct file_kattr *fa)
> >>  {
> >> +       u32 changed =3D (fa->fsx_xflags ^ old_ma->fsx_xflags) & FSX_FS=
XATTR_MASK;
> >>         int err;
> >>
> >>         /*
> >>          * The IMMUTABLE and APPEND_ONLY flags can only be changed by
> >>          * the relevant capability.
> >>          */
> >> -       if ((fa->flags ^ old_ma->flags) & (FS_APPEND_FL | FS_IMMUTABLE=
_FL) &&
> >> +       if (changed & (FS_XFLAG_APPEND | FS_XFLAG_IMMUTABLE) &&
> >>             !capable(CAP_LINUX_IMMUTABLE))
> >>                 return -EPERM;
> >>
> >> -       err =3D fscrypt_prepare_setflags(inode, old_ma->flags, fa->fla=
gs);
> >> +       err =3D fscrypt_prepare_setflags(inode,
> >> +                                      xflags_to_flags(old_ma->fsx_xfl=
ags),
> >> +                                      xflags_to_flags(fa->fsx_xflags)=
);
> >
> > Why is this needed?
> > fa->flags and old_ma->flags are kept in sync with fsx_xflags by the
> > VFS in all paths,
> Right,
> > including the masks conversions,
> > and fscrypt only cares about a newly set CASEFOLD flag.
> > I think this hunk can be dropped and xflags_to_flags() can be introduce=
d
> > in the patch that first needs it.
>
> but wouldn't it be better to keep it for consistency, since from now on
> set_prepare should only handle xflags, and not rely on the assumption
> that flags is kept up to date?
>
> Though since right now it is kept up to date in all paths, we would just
> need to be careful in later patches and wait until fscrypt_prepare_setfla=
gs
> is switched to xflags (?).
>

I think it need to be switched to xlags with signature and name change
as we discussed in v2, but for now, I think it is a bit of an overkill, so
a simple TODO: comment will do and no need for the xflags_to_flags().

Thanks,
Amir.
