Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796297918;
	b=DskraMDttLMqTgfpFED/gmSb/svc1lQ6cMRC3OXIaVBieecBM/wOjsJoDqa52onOvOlX
	 iKzEVTaz7BeQaP+TeaESD+zwlsV55cNJ5OPjaZXdqow/tU3hkTDeO1WwsfK35JcmKmv++
	 jXmYWui3a1Ld6cs8lWDRJNcLg3nHQ9VcY4Yw558diDyHkm5vy942TYi3HP5gUFPsz8MR8
	 M9gzCct58YMpgAabH9RJpX5wJQL40MSV66v9OSS3phw5XQTWhfyIoz+IBOnCnx3wfVVuu
	 xteErgx45RHPnaO5P91QmVTlt9/rwAm8Ic0tltZO3PJ78jmOvLP+4QBWWM89/l+llpA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ap+Q3iJBELAp4aQQFi4l+rOfdGEKnr8jKiWyzTz1kaU=;
	b=HxDys3rPOz+WFgsQ5vlKFK0YOopQjBuNU9jHeNjeupStrTzTA4nXg+Y5XvD/rk1ndJf5
	 PREzEZKH/7xomvrpq8ojgaGvgMZHdlM6D/YoqlMfSCo6svhSGcyCUDhzWhvfEot6iZ6BT
	 UQDG7kdNx9X4U0cg1ytu0e+SrCeS20Y2L+QuEwO2IL+2TisPpAICFKJev/1FyYduxUGbq
	 JIp5g4gOQLIs3dZVCme3CjyOVUEsO03CPxGCto9h0JomyV07rXGCrhnxU95bkcM9ApUh5
	 JQeThXzYkIDLcmhQMPIbtSWq2/YLfB7O84ZC9Su0MQCwLWeEtpCjl9754Yh0tVkZDkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DoDfGnCl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F390D606A680
	for <linux-unionfs@vger.kernel.org>; Thu,  3 Dec 2026 11:38:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F390D606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DoDfGnCl
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so16343918a12.3
        for <linux-unionfs@vger.kernel.org>; Thu, 03 Dec 2026 03:38:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796297916; cv=none;
        d=google.com; s=arc-20260327;
        b=jBihTinJZko/IJ5k7itUXu5YCWsEfzaBsIRpZq11kOakstwIQGFQOaYdnzz0ljP+Ei
         +usCpuzcpL/QRYaX+Xry++9ieQB4Mfg6/XTtEGnBhUiN3EHcnqO8tVfDr/2+/0Vdu+NT
         PBazl6b+lJ3hTzX3ILUC7AHnkA/E5vHJcDLyrp8zqrGl7ICsKt39px8D24zukOEp7n/B
         yoX3Ltd39nuNMis9KeR7yGd5emhB+x/ArBnOLo/OdtGFJPzrCC2XpTkpssiKBvn0ZwEF
         SXrO6KKuB1iGwXkZJ7rerhr0yMriU7rCC+zi5DbIPyrwghTbj8EKrYtiaIXxDjtSGSMl
         Ytnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ap+Q3iJBELAp4aQQFi4l+rOfdGEKnr8jKiWyzTz1kaU=;
        fh=55VkJ220kmt5BpwaD4kig8coJ+XO9qIEPdTdkbqKeTE=;
        b=ZtgzqW95BjNRWlsWa4TYMjiPmNbPWcmhefUOocNqAMUhaKoxjvWUUdO1I2H9ELv8+l
         8Ds2iw9Lbfr+l1Dit3T77VZyXg+n0tw5QOWYSwl5M8AvobSGtglTFCXQv3gcVdO9ZiJh
         ZEslNbQBlCrgv5Jo/XnWF5bsjdJ8cM8CieFW3gLzOK+dFzIN7yxMaFNoLnoCk9BiuCry
         F1gSomgTxXcS32SaiVCYlo5qTXaaRg5XrWSrs2SrNKkM7xGJDrvXSSINNz4nn+OAJpLj
         fU0heTFgsi3dxNs6niG+WlzyuGwlYeVBV8Cw0T3f/9CjhAnKMEanJzr2DBoFG6sNUYaT
         g4+w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796297916; x=1796902716; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ap+Q3iJBELAp4aQQFi4l+rOfdGEKnr8jKiWyzTz1kaU=;
        b=DoDfGnClS3CIHmVJoqnLqEf8bFzL4z31EBqetdhiEJit7HdvcYBJ7LjX3ywp0+LXUL
         kEZfwl6ncDGQRrBrEVug3MBeh1ft76YcVUfAx64wE19h7TwUSFO8+hi6T9uywyHsLkMD
         d7sESRj3ZRJmy6vHf64zkI+GrRVBznfk6yVIoe/lE+LP9gmc9vyJAuf1nAmWYdr6lvD4
         e8R/QZ/4n02SDeXnvLIuJEMchVMQHawPaA1cBdI8dS8w6APLwyoD/rTnK1ewwOVuriwC
         qrkGdI+jZ40z+UiJWt9BQU4M2A3eYfNFloNtMxEprd4jl1W4ls1uV+lnyLDFp//7jAUJ
         YlHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796297916; x=1796902716;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ap+Q3iJBELAp4aQQFi4l+rOfdGEKnr8jKiWyzTz1kaU=;
        b=pQF38FYCilVATWbWhb+miHpfxZ2LzT3OsTA70ZfRsOsJ38qRUKGOhptl/zqND34fep
         dhbySn0na4MT/gSdPWQSGNQWgW+Mzq4qKN3+pFT2+Y/CbT/pO7gTTf6d1y4bNXHNbuTS
         gLVl48zurTrRMP6adX7+4BdPvRn3pKzZI7DYJWkOXTusSb3zdh/EuKshp2iS6FNzgMOf
         C4OwJdrnTn9hHhIgs58hrnoS7EZJpR5J4xv5QkGhMwnU05cIcZYz3ZiOF74nXubpndGK
         zANd5l6+S0joD7edvwvqHhJRX7yLfh8S22QXDyJVD7t4x+UnpT8w+Dt3nQG8CasQfTnQ
         plGQ==
X-Forwarded-Encrypted: i=1; AL+hErFX+pzfi2hpGu2D00HVWxRao3maup6jWJVlf4tu/+MPwoxSH5fo+AQlpOZYkQc2EUmaWeHD9c2HiIQ4eHGU@vger.kernel.org
X-Gm-Message-State: APuU4Z/2q//++vv4TSlfk+Ngu5WFPzBcPSxQoJ5/j05FetiVYLq8XGMM
	1PRmKp+LAQq1MYGT/bbYCt2hZoFqh/O8OVThCnJ3FxaYREu9+j9Obw3YGO8DrHIPGOC2bV9+KA6
	T9yU2xewD+rtCxxbZyQQ2OwWrLa30xfp/C04EAac=
X-Gm-Gg: AZFdTZdh3IsvvvlnFVvGWosoIx5c5qzZl7pciVFOiq6s3secklpBYPelhnfmTvftu0b
	yF0vpgZ49H9hYiJb+N/zZhchxvRWvyMG/ias2Akwu0N3azmsok6ipTtvZ3bNqzpUF2aSlhgLFeu
	ViFXB2k1sT1sc26sdJX1zhOQlfkYU3f+W7yVtSRgHvNJQlfiDq6V8uxQCmk7ZSmWmU9Jiw/KyXP
	QeKJWSP9afth3H6XSoRvwyUsTIVX2UMSWW8ZwuGDHpW5GvnX/g50Mo3kz6kUnVJcAzKJOU79dUG
	u3z4sVwcfs559bz8tSoA4x+zH2iADj/7cKOnxKamAO/2cxKebsUwKIRcZoSzGX4cIvS7eugyB1s
	xxa4dp7X4bA6b7GVlzZaHQQ2uSB05Y27qjRO5uJdVV6J+PaYU7u6gg2d7pFjHZ1CS//l6AA==
X-Received: by 2002:aa7:cacc:0:b0:6bc:550e:f9ae with SMTP id
 4fb4d7f45d1cf-6bc552d84e1mr3747580a12.19.1796297916101; Thu, 03 Dec 2026
 03:38:36 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203052506.53945-1-dingf3ng@gmail.com>
In-Reply-To: <20261203052506.53945-1-dingf3ng@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 3 Dec 2026 12:38:24 +0100
X-Gm-Features: Aa3M54pXF0U5P_Xi9CpAg2L4n79temUspMCcGcoVGB_PESzavfrdIH6BnTgc7vk
Message-ID: <CAOQ4uxgOVVMsdvL0JxwAXL9gsXrYxX8iegUBBDu8WkMh_nGXaA@mail.gmail.com>
Subject: Re: ovl: a write refused with EFBIG still clears the set-ID bits
To: Ding Feng <dingf3ng@gmail.com>
Cc: Miklos Szeredi <miklos@szeredi.hu>, Christian Brauner <brauner@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, linux-unionfs@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 6:25=E2=80=AFAM Ding Feng <dingf3ng@gmail.com> wrote=
:
>
> Hi,
>
> On overlayfs, a write that the upper filesystem refuses still clears
> S_ISUID and S_ISGID. backing_file_write_iter() calls file_remove_privs()
> (fs/backing-file.c:305) before the backing file's write runs
> generic_write_checks(). ext4 and tmpfs check first, then strip, so a
> refused write leaves the mode alone.
>
> A 06777 root-owned file of 2048 bytes; uid 65534 with RLIMIT_FSIZE 1024
> writes 10 bytes at offset 4096, which fails with EFBIG. On v7.4-rc5
> (x86_64, QEMU):
>
>   ext4                 mode 6777 -> 6777
>   tmpfs                mode 6777 -> 6777
>   overlayfs over ext4  mode 6777 -> 0777
>
> It drops privilege, so it is no security problem, but overlayfs differs
> from the filesystems below it, and FUSE passthrough shares
> backing_file_write_iter(). Stripping after the write would open a window
> where a set-ID file has new content, so the fix I have in mind is the
> ext4 order: run generic_write_checks() on the overlay file before
> file_remove_privs(). Would you take a patch along those lines?
>

Hi Ding,

Sorry, but Linux does not make any guarantee about whether the
set-ID bits are cleared when a write fails.

EFBIG happens to fail before the strip on ext4, but that is an
implementation detail, not something overlayfs needs to copy.

> ovl_fallocate() and ovl_copyfile() also strip before the lower call, but
> native ext4 fallocate does the same on a refused call, so I left them
> out here.

I think this proves the point above.

Thanks,
Amir.
