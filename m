Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797622502;
	b=w5wXvNt6sMouMBA49DzatwL3c/SX6QNhr5bnQl5BrlciQa4ia3JWNrGZByyVW0poigkV
	 6hK3uWgHYke3zP93RHLAbZhZwD7JPM2pTQSQqBRV3PJTa0u0YS8lki9+4DpnKootZ17md
	 uvgHqClhDzEd1m+ACT5gq3VvP809nuSFjnQpCdsYoHQRqjvJ/yCf1nn1ghKwAdoyIUbYh
	 /DDv4v3Rn3CxQiSy6CxH7/B8fhYNRu+01VjaoYd43W95QKSJh510ywA501p8BDTu4IKFx
	 fXeOyYIaSFm84QPiVlK5z3qGI+N1IpzzEuoXZaUru/54ji2lRf/n4mLdnt6Wn6fL6mg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=V8OXj621iPgI286w6mgiQwktkSjyFoRcXj8eHqFIslE=;
	b=GgMsNYWf5GJmJC570iR8ksmQFJyK/64c1rTcKKu2d+t/0v7IOOSJIbwubJrslgS8/Ljj
	 2o/eWfYdaKW6CcSjcEi4eme0Q524v6pk94rfdhvP/mSBBWeIXTDS64NqPp8D1tCuXqjV8
	 T1uGOUlN8lW73znY2Mph7vAW5dNCLjdQ1Uf/cUeC/UJ60u0a5b+64HA0znyQ6QdRYfOqB
	 sJ420gOzC87IMiM48kr77yIi+MIDZExKYySdeoEY36pJoE77Wi4bnmJ9Hx8LKDZdqy8e/
	 uL/1X9MQbTFYyjxw42SARLdblfroRIPWkSf8U74ejlcuXzJ3eMO3tzZLdo55kRNDGqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wOGWda75;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4ACC606A32E
	for <linux-unionfs@vger.kernel.org>; Fri, 18 Dec 2026 19:35:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4ACC606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wOGWda75
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so2986678a12.1
        for <linux-unionfs@vger.kernel.org>; Fri, 18 Dec 2026 11:35:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797622500; cv=none;
        d=google.com; s=arc-20260327;
        b=pRDlpvdu5ACrujksIiwirHV18NPD8L5RY/Y+enYmOMWsrJIPYQtrC8G6OHjwEOC3vU
         0U/XWhJ3g0Na4PN2fZWK1EtorfKU0TUQ77bv8cHT3aWHWHWQ+yud+t4gcPwCxcJ5FadT
         W6WZ1J2CyorNZuizwHj+XqTW+r0KQ9Iw8v2vrG+owzv7dArj2riZcBq6IHETFWxdHAOX
         yQSA2rlYEIRoFnm1m6EjyHZWWbpzo78bYIwUcugNYsC+7yCTA9e60hm2uazgX5p182NF
         wY6cm/u0vyOkO+jKI7y7TZi5CRBScsof2YRkQ1xlWlk38LjzTdL5Xu5iNB9jZn/YHcAf
         KFQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=V8OXj621iPgI286w6mgiQwktkSjyFoRcXj8eHqFIslE=;
        fh=Iv2CLsRnW1U9N91G1TdItoV449eVsKGlMpkaStd4SqI=;
        b=Q6rZE+YHzQpcA4DsQwCAr6lsTTz1Q3RFT+lVuVGH7tPcem408LHoQDjxI5hYemxUyY
         OIzS2JhplohRDPABWAgQYkbAZhBmVEZd5LFJRvfK4FHtBdNbG6zZLBgEpbD+a1zMKRwh
         1B9xM8hsFLnmJXc4ClJErDM81jXhr73r2g2rufWK2Ab0C13v1mUtkZ3OyQ7kO8OowIex
         EdCutwN2suyTXcdffa2tKG/VAX/0cZzGBDYwRTjglWtaMoZy/uAe1FklU8u4UUxq4xsJ
         y/KfqLariYimFTk1w5xgxmWfPI7rWUaj+cPhm6FNaIW0RFYckxbZ2prsn2Ak7HAbs/sP
         DF8A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797622500; x=1798227300; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V8OXj621iPgI286w6mgiQwktkSjyFoRcXj8eHqFIslE=;
        b=wOGWda75Ero7aD4pa1yq/cgOL7zI3MgAlM1UXK0KQHtjPUqxbPimKKOOtlQLdo64Fm
         o4gcml65/cBMR7WwVbfYgNP3xAjp8zKEySYk3Rpe33lJm1wqQzmTzr1GTJ33dtAc/yRZ
         KPxnY6pGKFG52AVJAUIlF8peRy0tpnPW+TNPOGlQAP+xx7z+zZhVMCSp8J6JNnYg8+k2
         I1CB61Z9HVdckcY5gMZuYvjo1DHLOnOrvNEbJfV37peCxjXeoUy/fl0FV4GgcIjofPQY
         Iq9P5WbKzDhMnJVl0/pv0PjMsTNev0dt911dv5qVRQMAb/qjey08iNNu+BY6KF6u03YT
         Y86A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797622500; x=1798227300;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V8OXj621iPgI286w6mgiQwktkSjyFoRcXj8eHqFIslE=;
        b=OAYBarvxKTrOggiuADoSqEcJpw6WnipDt3576AsqT4YR4qc8h/KdGcB6a3FaONMrbk
         LBxpEEviq/uXVFQwYiYucr0WEfTqmEk5GmLetjc6RGA459qcBqHY4Qwf627ZHcRm3Edp
         IzAuAqqlYGlWveCzGR5bJOpv0bM4XUxMLcInMPMa9iALuEVYBTklFxJRcMyJ4y421brG
         sb2oDSY+cAVclG2G4aOMJbjDJBlUPFCtCXTjf3QQ9CSKhD3IcEiMk0XjzvKU2Zxda88Q
         Y7RH4Aur5dC1O6dYd7ewMe/NUfmhVwstoSjE34z3mV87sfzdP0HR2SmvA96K90rSqqqk
         HQsw==
X-Gm-Message-State: AB4q+uG30ANioHWOIGkwpa54XCSrJUDqq+PBDsKmFdLXsHXXmTwA0lty
	DSfLyJ8N9oiIP6Nm76buoTI1L5uiSOsg6wrA2grkC/Fxuook3FafelAzPIjYqGTJaGBqSq0ot+D
	5CRjm2q/RqPwEJcSfg+eejNl7XjZJI/Nn6a+ORIRDOg==
X-Gm-Gg: AZFdTZflKBOlsMSejCDyLGwzKweY3EZSXqzISQXoHcyx/7MDopDxvPZFoD0Vg/0cKCL
	2mRANDOIr/NlZrqxYzkVzFHVMlC/GEaPeyojWozLKbI+9GKvWPUwMUG16bbwr9mqPTp4wjHADLa
	QO+jSdZ1hrr2kBn39if8k9wR2g66j9EPV47x8zSyeoaM07nS2hOUNKYNoAGKiSsQWzG8Q+bePGX
	Ly0soKAYOQtoS+JwC29ab+dgFxAXajw49K0YalNmCXd4mQnqo1qyUdMiubpIxJhcNMUsfbNYZOq
	FC5d9y15SZAmmNY1d5NJlV9ZrW5xc7RSH4iJb4UtKGkIalaEuo/MCWWGdoXg8BjZZmWlis/bA1p
	KglcjeoRcyIYwSjhZBOk/a3R1LnKvRZQZWRoq3NdMmka/kFUHn+rB39hjdzLqDsN6j1r+lxxppY
	J0bt1g2YJ9LmG8y3c=
X-Received: by 2002:a05:6402:2350:b0:6bd:69a:6276 with SMTP id
 4fb4d7f45d1cf-6cb2ec50cd1mr4284213a12.0.1797622499967; Fri, 18 Dec 2026
 11:34:59 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218074239.141064-1-shawnq1@163.com>
In-Reply-To: <20261218074239.141064-1-shawnq1@163.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Fri, 18 Dec 2026 20:34:48 +0100
X-Gm-Features: Aa3M54o6tBr1aNWjJIgRYmtB9BLZUEOVMcG6bdtzGUYrK0XB6M4FCirJz1xPJ0I
Message-ID: <CAOQ4uxh6Brq2wc-+PnjAsrBF6zuK+jSJxMfFn4EqsBVQBQCq6A@mail.gmail.com>
Subject: Re: [PATCH] ovl: enforce immutable on existing writers
To: Shawn Shao <shawnq1@163.com>
Cc: linux-unionfs@vger.kernel.org, miklos@szeredi.hu
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 8:42=E2=80=AFAM Shawn Shao <shawnq1@163.com> wrote:
>
> ovl: enforce immutable on existing writers
>
> OverlayFS stores immutable state in the overlay inode while leaving the
> upper inode mutable. Writes through an already-open overlay file are
> dispatched to the backing file, and shared writable mappings use backing
> VMA operations. After FS_IMMUTABLE_FL is set, these paths can still modif=
y
> the file through a descriptor or mapping acquired earlier.
>
> Check the overlay inode flag in write and splice paths. Wrap writable sha=
red
> mapping callbacks so page_mkwrite and pfn_mkwrite reject writes while the
> virtual immutable flag is set. Drain outstanding writes and unmap existin=
g
> writable PTEs when setting the flag.
>
> Fixes: 096a218a588d ("ovl: consistent behavior for immutable/append-only =
inodes")
> Signed-off-by: Shawn Shao <shawnq1@163.com>
> ---
> Tested: Full x86_64 QEMU baseline/candidate kernels with ext4 upper and
>     tmpfs lower; unprivileged open-before-immutable pwrite, splice, and
>     shared-mapping tests; ext4 control; scripts/checkpatch.pl --no-tree
>     --strict (one documented warning for the mutable per-VMA
>     vm_operations_struct copy).
> Related prior art: the 2019 generic immutable/open-fd discussion
>     and October 2026 backing-file discussion are described in the Gist; t=
his
>     report tests the OverlayFS virtual-flag path.
> Reproduction material: https://gist.github.com/shaos26/c5adc37c5e16f0fc1f=
f900b2ae4a194e
>

Hi Shawn,

  Thanks for the report and the patch.

  Enforcing immutable on files that are already open for write is not a
  VFS guarantee. ext4 and f2fs do that, but xfs and btrfs do not, and
  the 2019 attempt to make it generic was not merged. So overlayfs
  currently behaves like xfs.

  I do not think that overlayfs should wrap the upper fs vm_ops to get
  there and it cannot be complete.
  Sashiko found these and several more paths [1].

  If you want to pursue this, I would consider a minimal patch that
  checks IS_IMMUTABLE() under inode_lock in the overlayfs write, splice,
  fallocate, copy/remap and truncate paths, documenting that existing
  shared mappings are not revoked.

  Thanks,
  Amir.

  [1] https://sashiko.dev/#/patchset/20261218074239.141064-1-shawnq1%40163.=
com
