Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798115505;
	b=t8jd8nkS1NT4JwD44IMMdmP77YZWEKFgKcASKdDmQg+E4W99lL4z4Tsd/VMF90nrNS4h
	 7hcwdn0jNl1y1doaV7Zryv4mojHrwnYTNPwuNm9bXI1KLZQT+bbhRnQ9k9tDVRuxutYgf
	 Hj3LuOI/q1FWkrC6nMWhGo0OvJalWzfxffMCe/hdmD1RFfOMs6ihAGy0Zfa5A+abMxGFR
	 s1KlecJbcmr6HxTchdNcEPK3KGJpe36/kjvckal8AUPIZWyEeX8t0S+1dxYWBZUUmBqmY
	 g4rpRvP+dU6CXIhcmM4c4zR3+sXUzjAFDkGGunxfmTn5nza5YZGUDB9lsWGedIHRHIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798115505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2VjnMW3UJfM7uKog4WajQ8Koi9uDZN0UhXvUWj32Nw0=;
	b=tF6RzjMTbSCtKCtsuCYLJMKEP2YOPId3NEw+WcNNyrPEtAIQwHZ2qulUB7mpsCBHsrCL
	 ebcsabPPBmyNvN18HMhkXtJo4LfQYGbBpH6hEUMZ44inA3kmL+NVU+Aljf84djb1y3tQS
	 lTCnLke6s5WLH/1bSBxonVhkU5NDtYxcC5zErMB8aVT1F9mvNsTLIqbFgHN0hYDguOq5b
	 4C7q0W6PEo+7HU59/8iqUpD+PReUv98VkzrCg1qwvzgxn848XjQqKOey6SGWuNQW6vQcZ
	 4LulXsJn1tlbztqYtpBJHT7ixOgMXh2dkxu2ept3hH/GoFB07HOfS8jWL1kLouRe0vg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=03sT3s0X;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA394606A326
	for <linux-unionfs@vger.kernel.org>; Thu, 24 Dec 2026 12:31:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA394606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=03sT3s0X
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6d0388e5a53so4372670a12.3
        for <linux-unionfs@vger.kernel.org>; Thu, 24 Dec 2026 04:31:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798115503; cv=none;
        d=google.com; s=arc-20260327;
        b=IMlPx620OxYA0EE8gMSelxNtSsNZVdhqGMBLQ60+IAufbPamil96IUOZ9Pu5XywzsQ
         pvYqMATCluwApq9CE3qodpOA8f5K3nfdvgYrOCNy8sLK0ylDcY/M/+xoyhQ0T3IHlTLN
         AEjJfXmVeaBBabm4/AT6q/cZ6iS6Ja/pcpgeNPishR4XnjBnHlV4kvq9nAtliGuM7aBo
         tVY7cvFbqoPb3aiX1InNo8DVFrDF3BfvaOmtLlhIsQEe9sZq+vWMYRcBUFCcsrgw9hI0
         ogg75ddhxqjnA778WbDIWSICX4fsVYPMFP9G6didMtUkVpRhsRC7qPQZDKkporLRm4UN
         0JKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2VjnMW3UJfM7uKog4WajQ8Koi9uDZN0UhXvUWj32Nw0=;
        fh=Xk7/O0/YoHwRnZFvEbqQvONszIqAJ18V/ivnwsP0IpM=;
        b=dXfOJ8qug4N9U41Z0fIOu5ritaCziZ8O3DQBNTmVV5ueAZA74PQ3tkEqy0I7xQAZi3
         PA2fYwyyWP7cwArVrE1jIPy+Z5QzpOTqFXnV8v7vp4aepNLTHyucNH+N5KP9jj12E3Cm
         W3GUTdO6TU15AZSrUkJGqPXyBgmmrPaoYOh46BGqay0cj8G3BDLE3SqazPzachLYqbdn
         DhgFsACdm9IOtKPLJ9WKvSjTNZdHu60cnwIjfDd7QzwwxQ7V5j4oDKa14CkAOm2C6Kvc
         i7/YrWFhtcLbuPNYI7OnSEdo5IguR2MqGKyfUK6/hs/qjKcTrwmDud9emYGThE+HH5h4
         Fduw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798115503; x=1798720303; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2VjnMW3UJfM7uKog4WajQ8Koi9uDZN0UhXvUWj32Nw0=;
        b=03sT3s0Xg1gTjBqnYFHyd+FWgMRGCdaA8qTyExDwRs2WpJ/+tXeVF0054ps4T4No5c
         WOi1Y7H4oFqe1UoSk9zT4jsbu55jrP9MpkTJU7xZBoyj5xzApH0cVeZ7GH5UaaHIEDDF
         aHZrH0TAR6PhrsGY6qtyz/MwjdK7CkjPn3ps5Zo+dSHNaCj4zlZqRA/J3w1RaFFk+EK+
         k9vMUdKwP/eiYCvLB4kXIy2PLOHDe9z//ydqrYefqIQdI8bpyQH6I/Du3+LQFZCmvAG2
         gIVofBllK1sf9iitU2fCmI7N9ghqEuGcowJuPPNHXFz2dh835IxF1K+v15lj1vhVfoRo
         ov1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798115503; x=1798720303;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2VjnMW3UJfM7uKog4WajQ8Koi9uDZN0UhXvUWj32Nw0=;
        b=hBNZbIKCxjTXJ/4+i8naSw8v1Ga2MuFSwWO+eGoCrKGo5wjYPRZP4lpfajfiUsJNAJ
         qdUhKbkL2eyCd6y/fJyKm02kK/PBxvEtiMZFRvYJh1xrYB7842/9h+dkxHYafjESi/Qf
         hlz3BMERcBGP35PRb1GJirsLU3DLuCg/6iVmHd4hO63sm9WjOguvwKyFgpyEbGzl07Nc
         YjgrLAg+jRkr/gdThbXLrXKM6+HFmgry7l4FLWGU6MFs3egvPI9Rn2/Be7ceen54Z/8b
         UKtI9wlMenA7rdz3W7uDDf7bRfM6AFgKvAnlLPXhWUFGg4rbt+4AHT/f7kVABlzVsAvT
         ProA==
X-Forwarded-Encrypted: i=1; AL+hErGt0CE7u0XkwOG3irTl0WFmLeUdSVx4KnJ31fBt4wIfu4YRBenpcQWgMXCaJ8IGwMDRTGNk6J+q8zho+e0v@vger.kernel.org
X-Gm-Message-State: AB4q+uFAW7tFrZC5Em/OtCs5r44gZnbfsvN1vAmgWA1lDbAOVVc5SRvu
	7yIy/oESFA+QVmSAkqlb87mGuGyTkJE94xXwuaxNz8pxnTm42Loclm2Tno6YPYWZ4c+xwD4g88Q
	PcnqmOuRPZUHbHIAXVHGdbX9yC8Yj80KyO6QQWClBXQ==
X-Gm-Gg: AZFdTZd4zXVdvuZiF4XT6KcuONM+jORrPMA9nXTIOIhzzdellxoFORKMv4NwBBi1mSP
	KTyKIXJyVvubQ75ptNkRjc4ubKQjPsPxbnfHygKM239qPvPTGqSuZAWRU5p8QLlng6hKGcyOwGg
	3eOkEBXefYum+dKvFkGf+qB10dKYv8fxRLqkkB+4+UPEmTKLYVBBZcOIVZjQYFUWOpeBtNdI0i+
	20he4nJe1vzBfsY579XyMLA2zhJwuLv36QVfAxBpmB1QUQqIfVY0+inXXVPnccTEqqeV49e5chh
	+wFXvr4G3tYzJEdNA6oug9UfaS0uj/WJ8I9r9iPkZ1lRhd/XW8hIhQPz8oDANVzRwarmMdJFZC5
	f7rD8+bssA4wNaw0zeaAhpzzuBW2M0E6cIK846ebI71kAsGoNGyeDhVRfsVwQo48xMLRqK9TRq8
	m2QzMe5Pe2s1dqCdvjTbHowYIWF2+u2VOgIMan
X-Received: by 2002:a05:6402:a0d5:b0:6d3:c664:4afc with SMTP id
 4fb4d7f45d1cf-6d3c6644dd6mr3692114a12.3.1798115503191; Thu, 24 Dec 2026
 04:31:43 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223070307.727962-1-shawnq1@163.com>
In-Reply-To: <20261223070307.727962-1-shawnq1@163.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 24 Dec 2026 13:31:31 +0100
X-Gm-Features: Aa3M54pMOyZBKa9G5vT7yzjp8QUES1FEwGYGnmi-W_Uvi4d2c8x0aoOMd36l16s
Message-ID: <CAOQ4uxiPA_gmgTbVgiZ8FUkeyCsfT06M4ixjqw7q0vFrPt2W3Q@mail.gmail.com>
Subject: Re: [PATCH] overlay/118: test writes through open immutable files
To: Shawn Shao <shawnq1@163.com>
Cc: fstests@vger.kernel.org, ebiggers@kernel.org, 
	linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Was there a reason to CC ebiggers?

On Wed, Dec 23, 2026 at 8:03=E2=80=AFAM Shawn Shao <shawnq1@163.com> wrote:
>
> Add a regression test for an overlayfs file opened writable before
> chattr +i. After setting the immutable flag through the overlay mount, th=
e
> test writes through the existing descriptor and checks that the operation=
 is
> rejected and the file contents are unchanged.

new line needed

> Signed-off-by: Shawn Shao <shawnq1@163.com>
>

Thanks for the test!

> ---
> Tested: bash -n tests/overlay/118 passed. The same pre-opened-descriptor
> write path was exercised by the patched-kernel QEMU reproducer.
>
>  tests/overlay/118     | 50 +++++++++++++++++++++++++++++++++++++++++++++=
+++++
>  tests/overlay/118.out |  2 ++

Sigh! why do the bots keep picking the max+1 number
while the ./new and tools/nextid tools in the repo select the first
free number...

Anyway, for ovl tests of ovl fix patches applied to my ovl-fixes branch
I maintain an ovl-fixes fstests branch on my github.
https://github.com/amir73il/xfstests/commits/ovl-fixes/

For my convenience, please use test number 093 so I can apply it to my
test branch.

Zorro can renumber on merge if needed.

>  2 files changed, 52 insertions(+)
>
> diff --git a/tests/overlay/118 b/tests/overlay/118
> new file mode 100755
> index 0000000..2065f47
> --- /dev/null
> +++ b/tests/overlay/118
> @@ -0,0 +1,50 @@
> +#! /bin/bash
> +# SPDX-License-Identifier: GPL-2.0
> +#
> +# FS QA Test 118
> +#
> +# An overlayfs file opened before chattr +i must reject writes through t=
hat fd.
> +#
> +. ./common/preamble
> +_begin_fstest auto quick perms
> +
> +_cleanup()
> +{
> +       cd /
> +       exec 3>&- 2>/dev/null
> +       if [ -n "$testfile" ]; then
> +               $CHATTR_PROG -i "$testfile" > /dev/null 2>&1

This cleanup is wrong.
There is no need to chattr -i the ovl file
Instead chattr -i the upper file in case this was run on an old kernel.

> +       fi
> +       rm -f $tmp.*
> +}
> +
> +. ./common/filter
> +
> +_require_scratch
> +_require_chattr i
> +
> +_scratch_mkfs
> +
> +lowerdir=3D$OVL_BASE_SCRATCH_MNT/$OVL_LOWER
> +mkdir -p "$lowerdir"
> +printf 'original' > "$lowerdir/testfile"

Better also create a pure upper file and test both files
(chattr +i with and without copy up)

> +
> +_scratch_mount
> +testfile=3D$SCRATCH_MNT/testfile
> +
> +exec 3<> "$testfile" || _fail "cannot open test file for writing"
> +$CHATTR_PROG +i "$testfile" || _fail "cannot set immutable flag"
> +
> +if printf X >&3 2>/dev/null; then
> +       echo "write through an open file succeeded after chattr +i"
> +fi
> +exec 3>&-

Nice for you have not covered all the cases that your kernel patch fixes
and there is an easier way of doing this with xfs_io:

$XFS_IO_PROG -c "chattr +i" -c "pwrite 0 1" \
               -c "chattr -i" $testfile 2>&1 | _filter_xfs_io_error
$XFS_IO_PROG -c "chattr +i" -c "truncate 0" \
               -c "chattr -i" $testfile 2>&1 | _filter_xfs_io_error
$XFS_IO_PROG -c "chattr +i" -c "falloc 0 4k" \
               -c "chattr -i" $testfile 2>&1 | _filter_xfs_io_error

Thanks,
Amir.

> +
> +if [ "$(cat "$testfile")" !=3D "original" ]; then
> +       echo "write through an open file changed the immutable file"
> +fi
> +
> +$CHATTR_PROG -i "$testfile"
> +echo "Silence is golden"
> +status=3D0
> +exit
> diff --git a/tests/overlay/118.out b/tests/overlay/118.out
> new file mode 100644
> index 0000000..3daed86
> --- /dev/null
> +++ b/tests/overlay/118.out
> @@ -0,0 +1,2 @@
> +QA output created by 118
> +Silence is golden
>
