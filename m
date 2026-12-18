Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797624118;
	b=G+QrrsUlgkA18K3iO3AQ8EnbqnvmPfrDbg9NS5lkSO+X+AnkceSieuaekbSthm+rKz37
	 vVtbySqLswJMbckgY9DKUmBXhOzifSQeexhzhJFVFw4QlieAw5x9KnLviZM674tswKy3W
	 xYvX+lWcKuexSTqOQ/Y9B5rc/ZP2H5tesaWisH5V847WdtFpfTPXwFoocz5BbEI6Iiwbe
	 d6pvOkDEy/MHmpkH1641vaTO0WwBNbIq/vqzRwCM7+JEgzrSbDC7gYAY3+hyOBi3PzD+g
	 CK8Lz0PYwt+xJEJ4gerBsaHaZM+uEm5F1uIpiK9M0SvIArsZyVo2mJgllFS3DSZLW+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797624118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SpR6UD4t6dmH+/K5HowSlH4vmxFategn+aOP2VTCNkQ=;
	b=kiD/BPZlc9QwS63N0z8Ym6+V021Htcel+Lw0JzQ61iz4w0vlyoIE22QoeTDYNX5zaM0e
	 6MpSDLzWZum4agspeKO1mdUC51DK4LYJDPnpdd4Yz1ApW573PXEac9yOT1yy1qP7cGEEr
	 +JGUoHWeOVVqaE+osh4Mdp5EE5/LUPcObu150AwYBClYjy+2txYtlWuEC4hBicmuTM+fu
	 3EwSAfXOp+xTO/w2UToUSqFg6tDK8LH8B6fS0xIky0fXiV5OY0uQSAFtoBFROEFH2G/+T
	 WXraS3wpXzLZKcS1iFWAKPUSrMBRxWcP+a7t9gSSVqYQ/RNbsDlNejb8ckDknrppJ8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dCh6xXB4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C621606A32E
	for <linux-unionfs@vger.kernel.org>; Fri, 18 Dec 2026 20:01:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C621606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dCh6xXB4
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so3479470a12.2
        for <linux-unionfs@vger.kernel.org>; Fri, 18 Dec 2026 12:01:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797624116; cv=none;
        d=google.com; s=arc-20260327;
        b=WgdqonOHGgYxS+kzguogq569ovkF71pmSaNrfJRyz51UqKUerNUb65YZQA1lFk++Kl
         F7q1w2DnQx4OtIF9nMd9DraJvcmYNwRsWXjwBeEgOJ8M0XFBD0qW6y9jPLE7o/i9xpw8
         lkSvJGXXAefT9V0h7RyGDkozfTNleu1HdJ03E2kf3l71gkopSF3lOZK5GifmqUQId/8J
         OMgFAvy09YgdQe863oVws/Do3O97NmSsK72gFtSbRL9+BVSHguMbgvx8P9/9GDUn1aff
         EN0lTHxqVTO2y0aiggJfevbCgxMgcAFTAj7SIPOP5y/SYxKNtXICZGZtL6AT5LhuP4DQ
         qB/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SpR6UD4t6dmH+/K5HowSlH4vmxFategn+aOP2VTCNkQ=;
        fh=YmHPVSqwL7yRG+vaGeRbfwg3rdDQReyhoWVukUCLPZk=;
        b=SUICY+VaxUeoA9Gs3Xmh9qgYXv7FYiU2rNg5ybWqFUtkjAZ/7pQRhxdIbvb6OFyahG
         2j6JfJmCuWrsp8BqA/wQO4SzzW4TqC/OJyy5OONLst1+jvWqZeyBa/1MXuJc88Im8M4Z
         Kk1ocX22NS9e04yvWa2hEn2U1dtr+D18J3UepbFy0vHj+zQQoBsGzZXYzv2waa/X43Ph
         lifPdOvqZDEUuQc6HvuBXOpAaUGlcEt+DoXyZG8veaAX3wR10QU3QnJPoigLKJXLppDh
         CNvEZny6JP/+VVg+3dznQl+ui0t5N92v2rbYjrBVaq/neqo12U6SK0n3KLrIEmtoAnKD
         Ku3g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797624116; x=1798228916; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SpR6UD4t6dmH+/K5HowSlH4vmxFategn+aOP2VTCNkQ=;
        b=dCh6xXB42bO9nOr8rpqiLFdTjBpNI0JSMpYi1qs0R7Y3nUo4GbycX0aWP0HD2/FrZW
         sHKcQU4eTUj4HY9XKyfuNDn3sKgGFlas2O+QkJofbKPqIuJjweDYsq/f5fKRUbG8Mcvf
         dzdlwDW19Htp1T4cv8KGeZLmV/hcZaSHhZ8MdarcNO29rqRcQ16vz+zTBEsaA5mHinLx
         jioBNyB0JQsfLkG5oZ5Z/i8xzfEYzl+/3uff59iNxKVvwyCxWTKp3swSxHilWxijMzE1
         qpTCF+KUTEz6Wy1PugGzVQCrXJ2qW3vr2s/brTySF9vAS9rDZfzjwfxb8EIIc+U5UBk0
         166w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797624116; x=1798228916;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SpR6UD4t6dmH+/K5HowSlH4vmxFategn+aOP2VTCNkQ=;
        b=gZ5ik9tR7OimgQZCDhPZGTyX0x11MC5DMwVW6/REJw9xfjqO+sUp6PRPGMG9upkRsc
         qmfQxdmaH40e+C0lELpLlLtwV2dXuz2zPv6z+xMXL3oAf8NDfDwZZzZWiiJyXvNYzmYD
         WWQmUdXWCtYRoEAjVsj+dC6HBq3rrpXRQhgVJ7Bie7u9m+XXfCpayaPIg5NlJzLHenTk
         8WjpxUuK/+u5vh6foHDViPUYf2zf9wQXZZAMCpCCIbzf6pBuBo7Dd/L8g0A4p8XeTcTf
         SARSjHl91WQePXzzV8sEFNdwiuG5BMUtEwaZARoKYlhJ3YvRzMCMnOeRbvQst/4sqnzR
         mGFw==
X-Forwarded-Encrypted: i=1; AL+hErHUN0N1cQChLpsWOAy6iQgmMKBPdjwrKrcS9pGdC32rPjZwouOxd+h1n5k2BC1fUVHIqC1eZBC1/rVxycxK@vger.kernel.org
X-Gm-Message-State: AB4q+uEs4tiFUlq/zZpl134Ag3+pX5kAoX40CXbcnqBBBjvNn8MlbOO3
	YKf7LiAKZl81aR8QBKUszW+P4TO+c242Form2ACBSYfyLJagqMQIocLf+aaEusUnnWuvtf1KlGw
	SGy2PtHmvvwxl8ER4ZsDeiDREVV3dlrs=
X-Gm-Gg: AZFdTZdogHULJhkrnDmeAMbCL5oSBOfUPMDF9LjQS1E/pmyCiTwWxEZthqJVoJga4+7
	RfJnWDT6VuyARcGsVsXUdi5BxSdrz+6bimDfXR0XXyr78KalF8RiXD603loQExmktvHQJBVIB5s
	Jq/72k9yhol+IGIB8tC+Z4gJaj/yWKFkxcYC3ci9md5FN9vsTPfXB60ih0F7eUcWdNHEQAHAI8r
	3ar9NAdNJ5Ee86G8qviB3gl73eNjXclv6LQUZPU0+awk1zhoXuuSiFt5vH9rSB7c2Ipiia/nejA
	k8pbIAfj7+Dyz0ga2em9RbjHE+WflderV14HTX76/79s2pw5eKaNG1+NeIUnSuJIWWfYoU8sdz5
	8Pnbomn45yiAImWEt66dEJUuKJETInUgSho2sf3qbip3WWiRDxzKN8FsSdWR6SEwJCFy+ST2Ahf
	6IuLM+B9FRdohETKnOCJzz4N0PShfdFCdZNkR7
X-Received: by 2002:a05:6402:ce48:10b0:6c8:4534:b242 with SMTP id
 4fb4d7f45d1cf-6ccaf49830amr1693043a12.13.1797624116096; Fri, 18 Dec 2026
 12:01:56 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io>
 <20261211-b4-ovl-containerized-sync-v8-2-38df60ef4bec@bacik.io>
 <ayTp19lVds3Ih1lF@infradead.org> <1797586802.7e8df8ff7dcb51c0@bacik.io>
In-Reply-To: <1797586802.7e8df8ff7dcb51c0@bacik.io>
From: Amir Goldstein <amir73il@gmail.com>
Date: Fri, 18 Dec 2026 21:01:45 +0100
X-Gm-Features: Aa3M54qpixCJHo4zIzUBNoB5hzuXkzwE0ophY3jLl4cfJKzitTkEzf8vmvz9VDQ
Message-ID: <CAOQ4uxizP9yS=yitNphPYmWLO4VveRMO6rL3FcvQC5JMyk40Aw@mail.gmail.com>
Subject: Re: [PATCH v8 2/9] ovl: expand fsync mount options
To: Josef Bacik <josef@bacik.io>
Cc: Christoph Hellwig <hch@infradead.org>, Miklos Szeredi <miklos@szeredi.hu>, 
	Christian Brauner <brauner@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Chris Mason <mason@kernel.org>, Chengguang Xu <cgxu519@mykernel.net>, 
	OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>, linux-unionfs@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 3:30=E2=80=AFPM Josef Bacik <josef@bacik.io> wrote:
>
> On Fri, Dec 18, 2026 at 12:07:51AM -0800, Christoph Hellwig wrote:
> > Leaving the knowlede of file system implementation details that can
> > change to the users is a horrible interface.  At very least there
> > should be a file_system_type flag that the auto behavior could be keyed
> > off on.
>

A file_system_type flag would be wrong for example f2fs with checkpoint=3Dd=
isable,
whose ->sync_fs() persists nothing, so it needs to be an SB_I_ flag.

> Yeah, we had this conversation a while ago, and sort of ended up with a
> "play stupid games, win stupid prizes" thing, since encoding "this
> syncfs does this specific thing" felt kinda silly. But I'm happy to wire
> that up and we can argue about that first, then come back to this.

Josef,

Your analysis of why ext4 nojournal is eligible vs. why ubifs
is not eligible gives the direction for the name of this sb trait.
Something like SB_I_SYNCFS_METADATA.

Anyway, if we go that route, which sounds wise, you can
have one patch to add the opt-in flag and fs and let this
patch use it for auto instead of the RENAME_WHITEOUT
hack. and then no need for patch 3.

Thanks,
Amir.
