Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797447030;
	b=qtGb1Gs2loaa7WqI/nsWIBIt9GvppvugrWGE+HRKalBv1EEKq3LFxEEi96eQ633BQQIM
	 WfZPwUL+71NkFAD16GebcZQD1jLkrj8DFX3XqfB649LFfb9gCJJonW0a6ZqnmDj1uk550
	 itNzXKxCw29dfonM0sCzCiN8nyH9sTqrhBmFJF6liXHWZQDE3ncvNsfDjuBnFZxdrrlEV
	 6xsRUvUfDv6pMbEYoL/myrQS73NopBHX1DDmyLUsvy1gdNa6U3WPPIU4N8HBpITP+lLW1
	 Qal01gI5DL8PLxamaqsC2/5fMnAKtdLLRxZ+LxYmdob/cQaMV0ophxrMtF5u5QqTyMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447030;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4IRTZ0KBz3CadTCGS/e9KneSqMrfZ8vhZJdtu+g5Chs=;
	b=GFb+wBiJmuzL2YdtLfMfgtDB/hQroVjsqUYLLwxcoZOpSJraYXxwTrFskk4CXzLN4AnN
	 dbmYlAWxUtei3FJnnGDCQ5ME96aUUp0yMajgN0Bvgmx+s0Vo840gswx4OPv39goetGKKq
	 zGIPbe/d/NPZfccdAnV203K/A5l5BAyVjT//+dGKzmzC/hhzwAjR9FOMphxBKNs3E29mD
	 LxqqAMalf4Beyj61Rr+fvS9GoeJpB+1qbSd1I7qfmDjhQCmsLebskDuRILtwr+VtOpAGj
	 1ZXNg4vScp6V1CcMrACBO3B/psRGvHrRkhJZx5pqOKXnL4YW4nzR0hcxZZWUafht1nQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kv2FvVwl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF0F6606A31D
	for <linux-unionfs@vger.kernel.org>; Wed, 16 Dec 2026 18:50:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF0F6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kv2FvVwl
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so2800176a12.0
        for <linux-unionfs@vger.kernel.org>; Wed, 16 Dec 2026 10:50:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797447028; cv=none;
        d=google.com; s=arc-20260327;
        b=p6vltWNA8d2oOOs2RKSOvSQ05cJFD9rdagOSp19z+QoE2Nnf5AowIjEU78Nurjs1sg
         vqhWYKfWViL/Veqcn+up+b1H2M+Mf3S57zK1KWffJWxhUqwSOBtLBSjV32BDuCs2zAAJ
         kUUlS4JOFs3zYelF9X6nXYEb/uYBlG8sRQE5/HqEBP6jUpABc1Rveh0rXSOHaEbxd0Py
         sdGCvSJAx4OFoQOHK8b3u8uk7wARFP2LSX459u+3xpfLr7vDRjfRkrJ3lWrBlutPJvpr
         YbchuTg5IIOwLnzI44Szd5mHMUsH3UC8zxA1rNQ9iiaAkvFiUsfh0SGm+B9a/b/rBvrJ
         EYFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4IRTZ0KBz3CadTCGS/e9KneSqMrfZ8vhZJdtu+g5Chs=;
        fh=zKlegxgwhQKTXi7/bySM7TEztreKbMq409qYT0YmCD4=;
        b=mOAxiitY5MdMIGy7mXI7RKMToB0OVf+p/2Kkw7aAVrZsgF7XTonh2SLvCp+LXaxpST
         x9dWSV+QrKOrNtrsQ7AAtr1wk7fDopy5k5dJZkR8S2xzEMpOnVEs/ho8lOTnFFIVdF9j
         yJuPAfiIH3D/fZss/axKlum1SbPM2Delcb27/VYn+b+tyP0WdYqmcvHSBr03bUk2Q4Dc
         1IX+is2YaXQVwR4pIqE6eqa5je/UhrBpyePONK5ksMYSIidmoCc/0b7LCWpe5J4b6XE3
         zWL4KllKWTgGQzHyDohIMVqrhp2dSvF/nRhbIzjDYa1p4T0RXsyOhVn3aosH4dK91xQj
         Lopw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797447028; x=1798051828; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4IRTZ0KBz3CadTCGS/e9KneSqMrfZ8vhZJdtu+g5Chs=;
        b=kv2FvVwlfSsilcN89X1YCdEqEPwp4zNMHqkW308o4PDmdT9Qukwzde7wC/OjcP4HQA
         MXDRgQI1UH/AC8kLGRIiK6WOXiLRCmHESo8e4qXE1DTs0+k9Bi3JH7p75OMnnOO+/R1d
         UQoQpaWtV7oW8jrePBr6n5uUTr9kvWLMPPyrGBfpy9UjUO/jH2tYhOmoRT40wQRx4yn6
         rkZXK27XWfbArco/O4wZXnGz60h76J6PoYHZyxKS33we//bh0VJGOSbngJuEv52WBf4a
         QsSdRYXsVfBzNYAnPmkQdTEzBsce4amxbDeHVr29p6DU1V0A59PNJQHmGUlu3rhyRYpv
         4cvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447028; x=1798051828;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4IRTZ0KBz3CadTCGS/e9KneSqMrfZ8vhZJdtu+g5Chs=;
        b=XL8Aq80sYMcPZ6sDaD9XrjyxO5X5ETcRyQJZiBCV6L29BzdPTgHk6h+nhQYkbHNJrT
         1iiWl9U8+KzasZNcnRO/zt+8rGp/j1UdZxtOXmImdQ5cEiLf8VFmsoH1OT7SdXVJDXZ+
         2hxMosGi18lBCKyTr7uSRtNm7rRDhpWClMzRrT8bIAr/5aq3FLw0vFnoXFuWiqNwxQot
         2mwgWXLIM+ayFjcrJ6Sx5RzHRxYiZ2/NycCFG/0j2qIkxfY/PXh4yxEUgj+niMPcTnKV
         BzRvBa48Ph5Qucov1k7RhIpB3SLsLd+1UBmIcgPX3/5AvCH9LXTYYMu6ev4jWhmRLv7z
         vVJQ==
X-Forwarded-Encrypted: i=1; AL+hErEiuczQa9yjxNx23cwXNL5GrInIyR7GolEax5RzvRfCSZnZ+1+Mqav1g2NIBZTp99523g3OYbW/QcInUB3R@vger.kernel.org
X-Gm-Message-State: AB4q+uEGsoBqAIwr8RxEgCcsGGltSnK6BKK8rab9atU3ea5qZeEEFk+0
	eI0VEp6z7zxcVb83HyObECn9F1toRS36Rlnw5qoMl7b54rhwzLXzEHPF23sI+MI8s1nY+vhE6AQ
	/uJtIanPo7UN+3tao3bYa0//6D4MPzQk=
X-Gm-Gg: AZFdTZfNU8kqdcsaS1enRDotFeWJTBeGMiS2sbIsezvqTmypY+P2HUdYGNW/P1bNg6X
	T71oGc9DNpZUe715Gn1aHet/7fKk/Y4thiMeHk6xS8NpuwCnol38ZNfZ0X+re41YpeE2XURsrkq
	EgDm9N3GZ1zCfMyKkSFxXgUK3tHWrzipdeOdKnh7cwcWHIzM+c6n+iQNFg8DX5XAGnSFe1PJBQK
	teqQQBxq3dh2Msr0cNmificxBfpqKO5rFbeds1pwYprZtI1Lx4ItU0eYJh1tgLYJh66Ux7t7sEk
	vzUlQkgv4bYBVwHMzYf4ay3BVHEDue0INMBuAocqY3RBJoSew+biSHlBzEb4IBbblVMsS5MkFlu
	aqiDu8HK67JdtIuaU8rdPo6zBYTh0Rdv9U+k9qmXvl8EqFzcsRi/n4GrQ28u9RPAWIubHfV4KAR
	VduXLF7mh33xdT5YA=
X-Received: by 2002:a05:6402:e96:b0:6bb:20c0:48f1 with SMTP id
 4fb4d7f45d1cf-6c96256028bmr2253835a12.31.1797447028095; Wed, 16 Dec 2026
 10:50:28 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214052929.3854084-0-zlang@kernel.org>
In-Reply-To: <20261214052929.3854084-0-zlang@kernel.org>
From: Amir Goldstein <amir73il@gmail.com>
Date: Wed, 16 Dec 2026 19:50:17 +0100
X-Gm-Features: Aa3M54qV3hicwXsrvsJu7lj6c49x5bDQn8AhZZM9cqf0ZG6xJQIVRLx5y4A63j4
Message-ID: <CAOQ4uxgf8wR+kvPNPoDy2mmXREqc2CsPKsc7tnhqeTaKjneOcA@mail.gmail.com>
Subject: Re: [PATCHSET 0/3] fstests: generalize overlay base fs architecture
 and add nfs support
To: Zorro Lang <zlang@kernel.org>
Cc: fstests@vger.kernel.org, linux-nfs@vger.kernel.org, 
	linux-xfs@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 10:29=E2=80=AFPM Zorro Lang <zlang@kernel.org> wrot=
e:
>
> fstests currently supports managing an underlying base fs only for
> overlayfs, hardcoded around OVL_BASE_* (OVL_BASE_FSTYP, etc.) and
> FSTYP=3Doverlay checks.  This patchset upgrades that overlayfs-only
> mechanism into a generic upper/base fs architecture and uses it to
> add managed nfs support ('check --fs nfs').

Zorro,

I like this very much.
The generalization is so much nicer than all the scattered if overlay
conditions.

I won't really be able to review the patches one by one, but I skimmed
over the diffs of each patch set and they look very nice.

I also ran a quick overlay run and found no regressions compared
to the baseline, so feel free to add Test-by and/or Acked-by for the
overlayfs parts.


>
> The work is split into three series:
>
> - Part 1 (patches 1-8): Generalize the base fs config model.
>   Rename OVL_BASE_* to BASE_*, introduce a (FSTYP, BASE_FSTYP)
>   state machine (none/legacy/modern), and replace overlayfs-specific

nit:

#   upper fs     local fs       modern    fstests manages the base fs,

_is_base_fs_managed()
{
       [ "$(_base_fs_mode)" =3D=3D "modern" ]
}

Why not call it "managed" mode?

Up to you.

Thanks,
Amir.
