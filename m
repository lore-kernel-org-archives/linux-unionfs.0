Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729876;
	b=goEAJ+fipmmytx66oT8S/m1D6Mh5kIT7SGa/72wtPNWeAmOw+ebvcIgOZvYu7Xwnkkz+
	 YFuxjvQ5Ak/kJoHEM43F0ovIfOg3IFtTaitlCMIlypOYXDNEAqFdz3p78ZxONnIouOxZ8
	 QiRgaRpFxGpGtvbT1JI+9F41OAiDo18N+ATrusfpJwEIPBj+LaQFdoEXyVXNikpp5IcfU
	 s7tQNVPUlx2NdFGR4iUrTqROpOF5eh+2KlB3oHufK/mEz2flVtDbyAbVRsd1I03Hn/nUA
	 by0OD+arv2r/zT63pj2aOd3d357L0potBKGKwKeG0gtjxatVwy04uaq13ZwbeCGY1Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=qb6tAg/zZAVqONiTZOMJmVN8vpr+FP3xAVPdf/CAWpI=;
	b=g1Vd5cm++nZ8D2Tput5+FIuVeM5h1TDPDcwE5dQKpUYVIIwrtV+sFjh+bnIvcyvOp/3n
	 k9/T7EbJAbFUQ5/1Xfie7QSB1dN3j1wDrCKBotvOhbjezp+sTcRCbncJmHqva8w3/fGFv
	 0aXsI0RbL0uFWBlKcUHGlAf5HikVjVdv2+5jRa6cW5CJ5rVZcgPFtE+dNjHguElgC7/6K
	 YdNlN8Hex+7k/fbmyVrQlB04unt8WHN2N4yD79eQncxVAwrx1sw+STn5f8laCCMY8oxFW
	 cFD7LUomzeEnJrWzC+YvCWH0icGxprnJmMB3/FdVz7ioFRBOQqqFKb1SrLzXl2h/pGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nDp3qcOM;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CACF606A330
	for <linux-unionfs@vger.kernel.org>; Tue,  8 Dec 2026 11:37:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CACF606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=nDp3qcOM
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so43578705e9.3
        for <linux-unionfs@vger.kernel.org>; Tue, 08 Dec 2026 03:37:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1796729874; x=1797334674; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=qb6tAg/zZAVqONiTZOMJmVN8vpr+FP3xAVPdf/CAWpI=;
        b=nDp3qcOMsgfestDpWvNUiXMRPoH7tgfsxJT2bjGHAL/u0EOsEzI9su7u3sApMx/HgZ
         WikTk8b2iFojFGRqN9PIQae6OiWgvu4Kn1b+Hj5gRENphrMScmT2aQYHwTR1FpmL02zs
         63aw3m8fbCojIr3Vp6ts7/zfh8FY0OtwKJL+ZjLBr+80TSyVKKvboG4HWsggDGpKqfBq
         7+/m9SFgR+xnPz2sIJ0NmJtCSVlB4NT/u+oXVnbdze5vrtm70Lswon+i7jPBZYIlKLOL
         U3jDHXQemgGlMpVjnQ0jjUA2yAF5PphKlzheoJQJxlIne7qrhyLpccvDlNwsGL3XLDuk
         oRqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796729874; x=1797334674;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qb6tAg/zZAVqONiTZOMJmVN8vpr+FP3xAVPdf/CAWpI=;
        b=JmFbwjZyBlk+lVI9Hx88pbyFMxFt9Nzq4GdqJoP+qSsC6dRmrhgzzBwXcFbY0LQ9Qo
         ceuHjqyk0ludxQ9M5C7UBSkS/8o5JpHbJFQHSEUml5UdgSN2mBaDKlTbhJrVBHK8Bq+s
         bCceOgJgvAk9b3uzpFAGN1t+9UPwunNMSCA9HHtmrWFWd/j/x9OCvNPjq687Ire56gFP
         sY+onW0pLYIhNnfXdJk/LYJjMqpW+1WlHWmrRPe0uwfu1wejcXqr5sdlo17UNB/N0kVF
         7br2qWVcnZgYf2ep4OBfbTvwOF12fy/c2K/TO1ZwKB0t9XkWRTUl8xZiPvMXbM3yQQHP
         BE5g==
X-Forwarded-Encrypted: i=1; AL+hErF8CJdxl+o5+CM49q4XXj/BVNWuSuQ5Aex37UTnGV/0437JKX8+2rh9rxUgRjHMiN1eFxfj6pwf7o405m5y@vger.kernel.org
X-Gm-Message-State: APuU4Z+MIAQi1i/zMvNLX6Xu0ntWwiaoOol40/NyS3lyFVXLJBzX0Q6l
	LWhX+O9ETmj0waoPlUXo1pi3FdXaS1Ihwi2bhh65Z9YegSKekOK3z9fHkvZSrru+ZwP5
X-Gm-Gg: AZFdTZfP7mjOUEzmjpd1jSXvYj9kPhkIlxpjR64uGno0xkR8HcmAPYyTb/bDf5fbbHu
	/haDgY6nX+lVQ5V1ofk31wxonvXJNx0J/GBD//hsGe+NaMrf0tw1QCMVzQ01t+wrYkD6QMBt7G2
	P5dQtKt/8aEPo7Nsk0e4Ej5jRmJTfUEZ3CRYRsYPrOzpOhuOHfQTZNUTZ+0wKoOswT/t1Qg+lmz
	GA+45HlVfK0Ks4n7o888WwS5fRuepwLP91ktIgQQtae16zr1SXgojCNCYKJ2Ii/8KXnux96CIG+
	T7wdrosCBjPEXpVWOo8uP25iT4eg4nAWFntCKR7uiMRkC5cfDtgIKCA2AXEyvJuZv2vfSFQfXKu
	l/p5XhNuEOVbaPnZHga/0kEwzjVIVzGCvPXmWNX8XlPYefc6Mcg09sEVNCXR+FmtScM3/6NY/Wj
	g/23MNLNAD+HJSMd/KpFsd22ip/BSqb/iE78kyF9TTo25J2NP9GB4F2ygCvspqdn4GRoi08Mp6O
	gpcsxy6mF0k5H3zrVhW7PPYHmzgq2ky0IGiVJe4lDPFoL5W+v7d/Z9qltRrBDool1ZnTYzY0ATp
	s4Pp31U0gkaRhEJZX72jD2HiiRy7y8IAbPM12vT3JkRHgM0V7PR8HKtSiJELYHpt7pdgHHjtU8M
	mVbHXl3Xx5MYRg35+1wvA5x4TL88LQeRiYDiaFI0N7i2naOvC1aFw2ME/
X-Received: by 2002:a05:600c:3e17:b0:4bb:679a:86ee with SMTP id 5b1f17b1804b1-4bbeb8ecbf2mr262742135e9.29.1796729873947;
        Tue, 08 Dec 2026 03:37:53 -0800 (PST)
Received: from ?IPv6:2003:cf:572c:2800:5a3f:82d4:2be8:561d? (p200300cf572c28005a3f82d42be8561d.dip0.t-ipconnect.de. [2003:cf:572c:2800:5a3f:82d4:2be8:561d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d22sm32784269f8f.39.2026.12.08.03.37.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:37:53 -0800 (PST)
Message-ID: <dab203dfc7fdf6b9aa172aefb17def50ec23b565.camel@amutable.com>
Subject: Re: [PATCH 2/2] selftests: overlayfs: accept equal lower idmaps on
 same fs
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Amir Goldstein <amir73il@gmail.com>, Christian Brauner
 <brauner@kernel.org>
Cc: Miklos Szeredi <miklos@szeredi.hu>, Giuseppe Scrivano
	 <giuseppe@scrivano.org>, linux-unionfs@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, =?ISO-8859-1?Q?J=E9r=E9my?= Jean
	 <Jeremy.Jean@oss.cyber.gouv.fr>
Date: Tue, 08 Dec 2026 12:37:52 +0100
In-Reply-To: <20261208100808.1221072-3-amir73il@gmail.com>
References: <20261208100808.1221072-1-amir73il@gmail.com>
	 <20261208100808.1221072-3-amir73il@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, 2026-12-08 at 11:08 +0100, Amir Goldstein wrote:
> Two lower layers on the same filesystem, which were idmapped by
> separate
> mount_setattr() calls with the same user namespace, have equal
> idmaps.
> Verify that overlayfs accepts them with index=3Don, as container
> runtimes
> like podman with --userns=3Dauto set up their layers this way.
>=20
> Cc: J=C3=A9r=C3=A9my Jean <Jeremy.Jean@oss.cyber.gouv.fr>
> Signed-off-by: Amir Goldstein <amir73il@gmail.com>

Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>

> ---
> =C2=A0.../filesystems/overlayfs/idmapped_mounts.c=C2=A0=C2=A0 | 48
> +++++++++++++++++++
> =C2=A01 file changed, 48 insertions(+)
>=20
> diff --git
> a/tools/testing/selftests/filesystems/overlayfs/idmapped_mounts.c
> b/tools/testing/selftests/filesystems/overlayfs/idmapped_mounts.c
> index 5df42cf3e6883..bff3bc47451d0 100644
> --- a/tools/testing/selftests/filesystems/overlayfs/idmapped_mounts.c
> +++ b/tools/testing/selftests/filesystems/overlayfs/idmapped_mounts.c
> @@ -543,4 +543,52 @@ TEST_F(idmapped_overlay,
> reject_same_sb_mixed_idmaps)
> =C2=A0	EXPECT_EQ(close(fsfd), 0);
> =C2=A0}
> =C2=A0
> +/*
> + * With index=3Don, same-superblock lower layers may use idmaps with
> the same
> + * mapping, even if each layer was idmapped by its own
> mount_setattr() call.
> + */
> +TEST_F(idmapped_overlay, same_sb_equal_idmaps)
> +{
> +	char lower1[PATH_MAX], lower2[PATH_MAX];
> +	char upper[PATH_MAX], work[PATH_MAX];
> +	int fd_lower1, fd_lower2, fsfd, mfd;
> +
> +	if (!ovl_supported())
> +		SKIP(return, "overlayfs not supported");
> +
> +	snprintf(lower1, sizeof(lower1), "%s/l", self->base);
> +	snprintf(lower2, sizeof(lower2), "%s/l2", self->base);
> +	snprintf(upper, sizeof(upper), "%s/u", self->base);
> +	snprintf(work, sizeof(work), "%s/w", self->base);
> +	ASSERT_EQ(mkdir(lower2, 0755), 0);
> +	ASSERT_EQ(chown(lower2, ID_HOST, ID_HOST), 0);
> +
> +	fd_lower1 =3D idmapped_layer_fd(lower1, ID_HOST, ID_NS,
> ID_RANGE);
> +	ASSERT_GE(fd_lower1, 0);
> +	fd_lower2 =3D idmapped_layer_fd(lower2, ID_HOST, ID_NS,
> ID_RANGE);
> +	ASSERT_GE(fd_lower2, 0);
> +	fsfd =3D sys_fsopen("overlay", 0);
> +	ASSERT_GE(fsfd, 0);
> +	ASSERT_EQ(sys_fsconfig(fsfd, FSCONFIG_SET_STRING,
> +			=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 "source", "test", 0), 0);
> +	ASSERT_EQ(sys_fsconfig(fsfd, FSCONFIG_SET_STRING,
> +			=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 "upperdir", upper, 0), 0);
> +	ASSERT_EQ(sys_fsconfig(fsfd, FSCONFIG_SET_STRING,
> +			=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 "workdir", work, 0), 0);
> +	ASSERT_EQ(sys_fsconfig(fsfd, FSCONFIG_SET_STRING,
> +			=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 "index", "on", 0), 0);
> +	ASSERT_EQ(sys_fsconfig(fsfd, FSCONFIG_SET_FD,
> +			=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 "lowerdir+", NULL, fd_lower1), 0=
);
> +	ASSERT_EQ(sys_fsconfig(fsfd, FSCONFIG_SET_FD,
> +			=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 "lowerdir+", NULL, fd_lower2), 0=
);
> +
> +	ASSERT_EQ(sys_fsconfig(fsfd, FSCONFIG_CMD_CREATE, NULL,
> NULL, 0), 0);
> +	mfd =3D sys_fsmount(fsfd, FSMOUNT_CLOEXEC, 0);
> +	ASSERT_GE(mfd, 0);
> +	EXPECT_EQ(close(mfd), 0);
> +	EXPECT_EQ(close(fd_lower1), 0);
> +	EXPECT_EQ(close(fd_lower2), 0);
> +	EXPECT_EQ(close(fsfd), 0);
> +}
> +
> =C2=A0TEST_HARNESS_MAIN
