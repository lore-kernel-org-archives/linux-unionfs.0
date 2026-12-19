Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797677104;
	b=UZUn35LX/T3JKP61YvxcfntYYX2GEkaxsNWUnmvpe2OYoftERpTwsoccrU/hbWFDm9vq
	 NxijWsfsiuYAtcj6FLb5MWZAXuINNTatbHYbeZhM9yW+SqzuolgDs9qQtd0V332Q352sL
	 CVVx7oi4xonQRAf1QNKd/ccK2JA6uYr0D0Mgkht60Urr3B4FCyMx9RFhMN+fGJ/3i0EEN
	 pfcPVBFObzkWtC6lBFVODLvJtZQM+fYYTzSdj4YSP8HtiAxb//wPgl7W+eAQRCKlLg/Aa
	 Lb3cbROedGikUufj3MYR1nEKf2Q6WV/UUcLq1B0gPizPbAeFMFrF7QRdovoA7NTAtUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797677104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qX/hNYDuUsEXtArcNxAjycm6H76rHcEdwZktEV4RygU=;
	b=OwEvYiBJfYOJ+QP+kV16oTt0qEhHO7GFvW+8Pe5qNBZioG0HKEkEqKQBHAh3taRmVQ60
	 ZVgP7EXk8XEDJ1KZhUuOflCZ0YeRtmjM2CgLyRmrrWg2/fGUtXoTWaulCP9coiN5eRoZR
	 hsO+5BeFY8lrwl3HleqffWeJ8XVgG4vaeVMqtNoSh7tCYh73YtLMMKR99DSNvKqmbAktJ
	 ap1MMVmUJLwDbKZt9YRtr/Ir05hj2R6SAFbhERcEGirkkb5zKXq1FXz9chwvaPbRFXlfA
	 X2DebSqgXLLQPuYn47cuVhoyfoVGrMbLY9w+eueKqIRI68J6BchxVQ0zvE22jhMQ15g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=miDAdxee;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F7C5606A331
	for <linux-unionfs@vger.kernel.org>; Sat, 19 Dec 2026 10:45:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F7C5606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=miDAdxee
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6ceed510723so44490a12.0
        for <linux-unionfs@vger.kernel.org>; Sat, 19 Dec 2026 02:45:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797677102; cv=none;
        d=google.com; s=arc-20260327;
        b=ncEzGUk+sVjk49l4y3o+JFKBAH4n8eLHb9sjpN1WOS1qMzzu06yjNx088P9OMcaPur
         QDkGbAiw5h2qHhg8mHLPkpegDICn0i+9ydmjAP1OAkhRT9hYEoDsRe7EEodfnOPPGB76
         VJTbLxdAwXfsEXxehmE2BJjQvboAuezhA3hRrUrbm8WLTQy5guL2q3p+rfzgUZGHcOQ3
         eyg/VtsVxFriMeUc+eebf/LDjAfg0sBZ69HEiOwK2Z+WLAe33ykOgzcKSJYk4BVsv/yk
         KNr7VXqrPRostlWzEsSsv0Yut6fLGf/ezrGmO7+TfuvHO/Mt0yZtCNhI3AyEYBW+wMF7
         wYJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qX/hNYDuUsEXtArcNxAjycm6H76rHcEdwZktEV4RygU=;
        fh=vfyspLLtiopvIBTeT389ijIsIqwNGsmIpoGgSVu8a/c=;
        b=SnQ7awYKrLRLqPvQlA4QGE5FHJ9R2ElBBGnGxqLALLmdxecKqMy/OhigkAWo1eEWOZ
         uLs/QhWUvSLWuMZlY1fMNrCyWrYkEf0ngDyPMdS8Q2RNsn0AMo1Nxb0Edcht62Mhc6AO
         +HOp44l5+Qj25XMaqb3nIninvRYPzlGUuGfhThmfntBAZX30hrC73UkJB0Y0LgPr5Mby
         KCd3F2+xNoR4Nr9h/oq+dpSnkEDUUjS94UCNuctV53tkPl1CwlyXcqQEhB+d1EmnLSO+
         i2+/keKja66Zxh0EcRiJOd6/3UUBfBEVPBwBeMcmLtBTcZH00lZWvuLXaqJVw+YF+wml
         T7sg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797677102; x=1798281902; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qX/hNYDuUsEXtArcNxAjycm6H76rHcEdwZktEV4RygU=;
        b=miDAdxeec7Ku9Fv81VND64u7RxX963f+G3X18qa0/AT8H3nMLU9+9NRlqdu8HVf/Vg
         bKTMuiCqt7vfTDmI38lXaV3X31VSh0P1G1QjPbr6qqD1Lm12+FH3GPIqKpWb8C1bk3pB
         C5Ve6mwLSvBHXSZ6+lDjLtHfz7QJ/VpYSGRrAM4wIcEqdOq1Bl/NgUHym8B0FAC4kUcp
         7SmvpUurNdgHSvY+5LlxB7fUaiYsgJX0C3WnbGr0LZyji0Q82c8udJZcUNYYBpRAVgNB
         +/1z0jrzN/VqUOB3N3kCCfcFOwH5Ow91UnTWSG4g5uSBYTSgBAvMk5S0/XCzsz70IMo0
         JCtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797677102; x=1798281902;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qX/hNYDuUsEXtArcNxAjycm6H76rHcEdwZktEV4RygU=;
        b=wovjxHygB6OPyRrbJtYZuPrQwIH/s+ms8upu0zf0t6lQs43MXFcEUqRy5ji8bXnoRy
         yjNjwUySBmoKE3EzWZFMCIeeJBYgIQv/tzrmIbPqfo7+oG2M7xByLSV45QSCIhi5PkRg
         ddF7ylACjChnwzy8nY2qFdtsmiu/n/JPTE3qXJ4ufPaQx48TC0UhNRKcsZqbCOa/WVl3
         7uM2suUrcqAx1ISyRE0qrpWCdG6UzTh1yeCMLrgdcYIQAJ5snHPSQbzzOjZbkd1k/O4J
         iANhFKT097zSBkeaGgbHNDpw5ffcSvIHViFwgf+b7rLPT2i49/AmZqykhIuuB80elF9G
         4uvA==
X-Forwarded-Encrypted: i=1; AL+hErHaYkj4R0Hrev2yVHON+juxQGw3fiYYcD2V5qGMB+PukB+3doGDGJxJO/Cjn6sZVOAAw91KJ8K1M7LkrXm/@vger.kernel.org
X-Gm-Message-State: AB4q+uFZs0HxVcD8427fXCRlviunZdsY+QeOF0phWCfnRX+1zpmQxIWP
	u2aG10sYaUIstrNPWqPdQQuoVE7MwRq5OeYO+jV+8gU39Sugcyf0FzvL5iPJYI/Um/qbl9sKNB5
	MFdiFjjZxcswKyCRIVmvKWW8OCm6RtEc=
X-Gm-Gg: AZFdTZc0AD9STK0PhI/S6HXgotOdQDPgpvwTjCxYs/m0Vw45G1qDqYiIjCPQfvMQc3s
	EgKHp8orWhQPZj/FpybTXgz7lpEdUTyQFF/bxp4JeC2ZIkBtRbztZTz7LGJuy0pmwjEeepHO1SD
	6Wlmsk+5CO52Op31Tmjr7W8iO+bqZgH+GCTLAshPVLhTTqIvluFTNn7lzylKjb1KFRb+RhJ/myo
	MWqXgH1zEujTKlaLT7RJ1lqJ/abhL7C9+FM3LHdEbAuO5ACCLMU0d0o4QW5KfEyA7P01Voki2tD
	Q+hrqug2FIGEcWHramTtw9qbzjOlT6r4DqMfpJXAESwh9vox8Wq1hsoAJlaqRM6EYHzgl30YgbG
	1PcpUWhI/OliM9jOachxPEg1WixRWwJ0o6i/+bexdbezcU4PfRi1z8OF1Q5uKlv6SAq9KUKt4H8
	v+vV9A/t9LpGaVbM2H
X-Received: by 2002:a05:6402:c511:10b0:6c2:a9a0:a69d with SMTP id
 4fb4d7f45d1cf-6ce638d4e7emr347019a12.19.1797677101705; Sat, 19 Dec 2026
 02:45:01 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-b4-ovl-fixes-v1-0-96b0ddbee4fc@bacik.io> <20261217-b4-ovl-fixes-v1-1-96b0ddbee4fc@bacik.io>
In-Reply-To: <20261217-b4-ovl-fixes-v1-1-96b0ddbee4fc@bacik.io>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 19 Dec 2026 11:44:50 +0100
X-Gm-Features: Aa3M54ophDRhXFE3YhVjesD3nYPGoNoWTHYcYqAS1lOM4i4qFqol6gzu4nLjobo
Message-ID: <CAOQ4uxg3Z-ZRcjpVfP6z8MtpujrNPj6Bq8byfGF-ghug2bEDuA@mail.gmail.com>
Subject: Re: [PATCH 1/5] ovl: keep the file handle constant during copy up
To: Josef Bacik <josef@bacik.io>
Cc: Miklos Szeredi <miklos@szeredi.hu>, Christian Brauner <brauner@kernel.org>, linux-unionfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 9:31=E2=80=AFPM Josef Bacik <josef@bacik.io> wrote:
>
> With nfs_export=3Don a file can get a second file handle while it's being
> copied up.  To an NFS client that's another file.
>
> The handle normally comes from the lower file, so that copy up doesn't
> change it.  Only files that were copied up before nfs_export got turned o=
n
> have no index, and for those ovl_check_encode_origin() takes the upper
> file.
>
> Copy up publishes the upper dentry before it sets OVL_INDEX, and
> ovl_check_encode_origin() looks at both without a lock.  In between, it
> takes the file for one without an index.
>
> Fix by looking at OVL_CONST_INO instead of OVL_INDEX.  With nfs_export=3D=
on
> ovl_get_inode() sets that for every lower file that has an index or gets
> one on copy up, and it never changes.
>
> Fixes: b305e8443f3a ("ovl: encode non-indexed upper file handles")
> Signed-off-by: Josef Bacik <josef@bacik.io>

Nice catch!

Applied in my tree.

Thanks,
Amir.

> ---
>  fs/overlayfs/export.c | 7 +++++--
>  1 file changed, 5 insertions(+), 2 deletions(-)
>
> diff --git a/fs/overlayfs/export.c b/fs/overlayfs/export.c
> index bd998a3d8b95c..2a6b3c3fade55 100644
> --- a/fs/overlayfs/export.c
> +++ b/fs/overlayfs/export.c
> @@ -203,10 +203,13 @@ static int ovl_check_encode_origin(struct inode *in=
ode)
>                 return 0;
>
>         /*
> -        * Upper decodable file handle for non-indexed upper.
> +        * Upper decodable file handle for non-indexed upper.  Copy up se=
ts
> +        * OVL_INDEX after it publishes the upper dentry, so test OVL_CON=
ST_INO:
> +        * with NFS export, ovl_get_inode() leaves it clear here only for=
 an
> +        * inode that was found with an upper and no index.
>          */
>         if (ovl_inode_upper(inode) && decodable &&
> -           !ovl_test_flag(OVL_INDEX, inode))
> +           !ovl_test_flag(OVL_CONST_INO, inode))
>                 return 0;
>
>         /*
>
