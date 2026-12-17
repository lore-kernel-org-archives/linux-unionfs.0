Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797500070;
	b=AZ/t7D3dWQ8qKuUuKsTyQ5m3knUbZAQfyocsoyXashoFs9T9nbOKAFEhUlZAPDqdZwsz
	 NlQ+099FMxbR6cZn7AU9nVDn2jhnVNCoejJwiqc83DwdMYizG4ldua4lBC0mR5KxqOeb9
	 kyz5UWNXOQYfPCUve9N3d3RMqmcGGufTrl+8JF9hI5Hv2u0MN5Haq7VORxx/2tjqH/wiI
	 iVBwkzOBQME3tUwW6cyyyDCRRZpAFAIEOGonFgaEi/2bBWMx3sMtV3fKzMDQn1XHEy2nI
	 WxmshYazK+csBja6X5EU/b1egBWlZqJiuUnBq2w57FgsCaD2cLaP3SCgaruR93WVvxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500070;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=CbhkekR/Mf3LWXtW07DhV09Nhm+hteWfsurR9yUbecc=;
	b=eFTey0KDDbFLHjc7fy7oLs6OabW6rGZwPtQXdZcdQQlrPS5VvemjsTTtRb3d/GBDD51U
	 pP4WlTQvKmtEoXtE/ZvloJUxmFY64lLz78bBE4sqhzNa6r8GsdNtyVr4iB0WZtWYZN0G8
	 sFOBr6otq4YZWFL+e942MtKcCN7dIFv4PEacvY18nEv8K2CUv0MkA3JnqoFqQoLGWe9CC
	 tQPHpzYsLJAEtYNe5rvTOcKxXAWswmJ6ELh/261U98bYA68l2mykbZ53xHafmhoif0SrJ
	 3aA+Ma0sCVTcRNVetO5ZyMTRwnTsMajeyOp0NrUuNE1bCiGI3iYP5BpOwiYr49Q4ovA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kzph7riD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAE73606A33E
	for <linux-unionfs@vger.kernel.org>; Thu, 17 Dec 2026 09:34:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAE73606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kzph7riD
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso509424a12.3
        for <linux-unionfs@vger.kernel.org>; Thu, 17 Dec 2026 01:34:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797500068; cv=none;
        d=google.com; s=arc-20260327;
        b=POpzwuhUg8SYSrhLG07i3U6M30w20bOza/mXNhW333gYSk7uQNs0M8xzCVwBUwyUa8
         ivtbmThqxS5yoejK9cuDbi6LIHwHyXc7aTp1XfP7QABtjpdX1kWd3pA7D6lDQbiavPx2
         bJhoYFnykMVdNxVqwCgqa2xJo84r0zfPwbbiMJgWG1GJuGvCOIS5IEJUcp920SgSeEwh
         ahP8y9xb6/pEf7FLpgb/vLF5U2uXoPxp4LDoaUptKGHs9gXg9XMSvkB4Lk6zV+2LEKcY
         DelEMfdrSKiKZjHwxL7tl+BwQulQEZSds84fp809fsNVEOdqRyf3X3C8WoPKdjDLAJ6x
         5P/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CbhkekR/Mf3LWXtW07DhV09Nhm+hteWfsurR9yUbecc=;
        fh=AoXIvE47+IeOMfEWF6P3lvjwchFFMyvSnH6oWEQSYbo=;
        b=KzAw2C8WsESlDg2nq3BMx3+oCre+4cRg1U/s76hRQLRz4eUOfR+GS+pWrFVrI0blWl
         xSNFv7BtRaA7c+csRd/qhhE96R6wmjv1tq6c/gcPMamrLfyU9BuqfQLlAwJutljy69MH
         6HotcYMkjdqhcDNCO8AZe+pnhvMok+QFnlfj7Y4Iv6l6Fz87e2/fw4fNOhh5wdW8TBVe
         oTdLQXmRzsovyGW2fuvqsAx5COvpmdKDQm+ggPYwDi5UeIrT2yFgAJSYV0XD0xKVceQK
         9bpwtlgoYKm8cyd9u4gkQ9xVoGtC2YlKASTDdK5MbhVCAvMEmN2XTZ4opDcjQ8AYySM0
         F0Yg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797500068; x=1798104868; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CbhkekR/Mf3LWXtW07DhV09Nhm+hteWfsurR9yUbecc=;
        b=kzph7riDrQhvdajJawSmWCI8e2+H96SvFu7c4a+xCpiD8hDZJKPjZPnofKprC8nWk9
         DdRRkv3/A8bt/Vf/FrR+A+oF7Ht8sCiSflk2u4UoeHXesmNlEFi9fJod77LyPCD9qT7D
         AdO9yWu/97OelwKIA6TpwuqfqrH8ydwZBNZIAZrxYxeddpd2BUWtNdgjryh8RYYecHBL
         Nl9xsLGoPqp5GDAH5cdZ0Fj2ykaZR1VQFRx8pASzKknZEqKXRk6QyeSRhfW5saDexEPn
         Z2tjwrIi9ttnFJ74+MRzeG578ySOBGDvn+l10gaVnM4elYriwho1NbJBAsUISkCYaWeh
         yioQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500068; x=1798104868;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CbhkekR/Mf3LWXtW07DhV09Nhm+hteWfsurR9yUbecc=;
        b=Z7ELIH/A1aYZ+dCZwzgJVRO2iWJoFvP+CgWsyz2gcYQGgShIDfFVeME3OYVD/jCp9M
         H/b3aQPUusY9zwx9U8oJX3ydgAutZN0l0KmmuTRJ9DlVAonWmM/kWPG7r0rjqBVTI+PA
         O11ZvYtmW4QLSP/3l37eJZmamrmAvHAGtmyVLDUpzViNAIwQSGUgdwp2WnJafp9s7QEi
         IwMWrWGvxMi0zN4ONXMD0s411P/m0+PEPAw1hb9JIzqUN7w61kg//UtNwHQv4G0QLicg
         5Ys+Vi/6xFFwVyBquyLLBcsRnKYWC9x69+p0VrFii94TuUw5yfmD3v6nTU7NypokcaFn
         cjTA==
X-Gm-Message-State: AB4q+uG4ZHDa2rIET7ZKgdEOVEoMVTSFXsAoXRGPQFEhJi9Ch5AZn9wC
	t5gGxcjjJicczjk3B+eTrame9ZELolAvSO8NedswYCIwOpE7pd2PLGiZDxt9onpxq9egyboMBhq
	TJqm7jh3dc7Co0RHP34++JvhtxQyCtFw=
X-Gm-Gg: AZFdTZdy5fJx1aa64vh++xx2TM0Euc7c7jq6oFxg+GX7Hp2/L0xs3ZuPuwXkqGrENp1
	cM49/w1zTkzeyJ7vg28gU8KiBNQuvfMqFQalss87N9NklK9tPI6MhDPrrpsms7T4/coEoHN4ao6
	gEY0yuAuJ0qc7IVRIisKk3cpRgv6eUhz6yJhTm7umLbRJhh7tkhDbnL5vDLyzg8IL3wdwiyMbN0
	Ggca/Ua9bKjnlIGxD/QGJXGhEekBAKsyKcIVoqbQ+kflA1zC1KASAKPeZGb7212QIsPMrJxxZJC
	OdjRjaLC3H5S1mro7iPNUBI5gx2kW3xz8vh318xdXRS34ggqwpjaXeYLVq++UitpPX3MNEM6sLm
	ENp/8uzLbAwtj4oTmZdO9zAJTi0xGv6lzywF8zfrnaNNLvf1RBKc0z1F2UolnEh64z9Q6IBZTZE
	WrpLfMmOXzXLrXbXL6FBctZmuMtVik9DCGV5XX
X-Received: by 2002:a05:6402:2551:b0:6bc:6dae:9b6f with SMTP id
 4fb4d7f45d1cf-6cb3633f40emr723229a12.42.1797500068031; Thu, 17 Dec 2026
 01:34:28 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214121529.1640-1-rinkairinne2.28@gmail.com>
In-Reply-To: <20261214121529.1640-1-rinkairinne2.28@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 17 Dec 2026 10:34:16 +0100
X-Gm-Features: Aa3M54o_FRUHGE_Ek8C2G3BAXubhFJ_9pZMyDW809hkw0ROiOfWBfwob-Ai_0pU
Message-ID: <CAOQ4uxjo8PWXongNAE+PZA7rD0+OHNVQeeXskA0AZTq8UZ6qKQ@mail.gmail.com>
Subject: Re: [PATCH v3 0/3] ovl: keep one overlay inode per upper inode after
 copy up
To: JUCK-Kurohasu <rinkairinne2.28@gmail.com>
Cc: linux-unionfs@vger.kernel.org, miklos@szeredi.hu, shuah@kernel.org, 
	vgoyal@redhat.com, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 1:15=E2=80=AFPM JUCK-Kurohasu <rinkairinne2.28@gmai=
l.com> wrote:
>
> From: "JUCK (Kohei Shimo)" <rinkairinne2.28@gmail.com>
>
> Hi,
>
> After copy up, overlayfs can end up with two overlay inodes for one upper
> inode, when a lookup of the upper cannot decode the origin of the copy
> up: in a mount made from a user namespace, with a lower fs without export
> operations, or with a lower fs with a null or duplicate uuid.  The names
> then differ in st_ino and do not share flock() locks, POSIX locks,
> inotify watches or the ETXTBSY check.

Hi JUCK,

Thanks for the patches.
Sorry I didn't have time to review them yet.
I did actually but didn't have time to author a proper reply.

Basically I could take the first patch but I don't like the 2nd.

You did not mention if you came across this in production and whether
this is urgent to some users that you know about.

This could impact my decision whether to apply only patch 1 or wait for pat=
ch 2.

>
> Patch 1 rehashes the overlay inode on copy up when the key that a lookup
> would use changes.  Patch 2 does the same when the data of a metacopy
> file is copied up.  Patch 3 adds a selftest.
>
> v3:
> - Factor the uuid check of ovl_check_origin_fh() out into
>   ovl_layer_bad_uuid() and use it in ovl_copy_up_lookup_lower() too
>   (Amir).  ovl_copy_up_lookup_lower() now takes a has_origin_fh
>   argument, so that patch 2 can use it as well.
> - Comment why the window between remove_inode_hash() and
>   __insert_inode_hash() is harmless on copy up (Amir).
> - New patch 2 for the metacopy data copy up case, with its own Fixes
>   (Amir).
> - New patch 3 with a selftest (Amir).
>
> v2: https://lore.kernel.org/r/20261209140952.883-1-rinkairinne2.28@gmail.=
com
> Report: https://lore.kernel.org/r/CALKwNC8aXi+piJnC_FKdUcF+j_N24Ujq5V=3DJ=
nsOGmxYFUjtEYA@mail.gmail.com
>
> Question on patch 2: if a metacopy file has a hardlink on the overlay,
> and the dentry of the other name is not cached, a lookup of that name
> that runs between the removal of the metacopy xattr and the rehash can
> still create a second inode.  That lookup no longer follows the redirect
> to the lower, and the inode is not yet hashed by its upper inode.
> Rehashing before the xattr is removed only moves the window the other
> way.  Patch 2 reads the origin xattr before the data copy up, so the
> window is only the few instructions between the removal and the rehash.
> This comes from reading the code; I could not trigger it.  Is that
> acceptable, or would you prefer another approach?

I would prefer to try this approach:

- always set redirect xattr for metacopy copy up in the no origin case
on data copy up:
- remove metacopy xattr
- rehash inode
- remove redirect xattr
as long as redirect xattr exist lookup will follow it to origin
regardless of metacopy
in the case of no origin

Can you try to see if that works and does not add much complication to
ovl_lookup?

Thanks,
Amir.
