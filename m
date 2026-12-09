Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805898;
	b=5PBNKricgd+7gtY0jS37BYLutUNvYeXnmV41jWC1/ObwOKKiGAq4ZxV+IkXXvOgHUBIp
	 kkfVgKfo5sW9x0UvHpmypCZzXNX6V17CYaiiQEoh/25Wjs6Sl2OxKaUbvbLR8e0EEocad
	 IRb+Pk379uF4hoMTiQAhdJnRT5g0A3n8Us9CWO63mKEIazl53Avi2YZ19o2H8HBU5lBA6
	 1vemiaJ/EKweoA7grJOwGTPca9FBRMfs7E4yQkp/I4Bt6fGwR+grq9c0BQaOMMAdo/VOS
	 pLsXLB+1/SA9uq8JtOllN745lpfMZI79lqlGpc751E9Ol7EWXdmA61cpvLqdzi4TaiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805898;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=TOXy9YzVBsFAMeQu8I1zEPYhDWYlV2VepdynnYnYX94=;
	b=JOQZVmYgHuCObxp2NJaUeDTAw9GTJQRFStb6yOybsMvABZtykZ6l/q5yoxQMFZ7t8cYH
	 zzSxv2Ac2ScEHM3lTrU4j43JS9aT+ZjE4ttXYjorkvmbZChJFH+yYTGCMzmlt0y+D/YZn
	 AKLYvhS4QkvTfJLpYSKerPB4V8SfBKvIKw8gAiXP0YLNzlmJkA7SMR23uhDIfmJEMlyw6
	 h/06o8g65zWgizWr/jUQETaKvVKQJ/bvsbZyDBWvZMCVDOvMxKGcByfaPI6r1wKcooCLL
	 rDdHOQmDwhpuN8ShG7uHfCt1Qn2dX/JSww8dZxDDd7/83C05hYW3FjI3H6bcZbLgNrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=scrivano.org;
	spf=pass smtp.mailfrom=scrivano.org;
	dkim=pass header.d=scrivano.org header.i=@scrivano.org header.a=rsa-sha256 header.s=fm1 header.b=LZa7pNKX;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=dK0eItH2;
	arc=none smtp.remote-ip=202.12.124.152
Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 438DD606A339
	for <linux-unionfs@vger.kernel.org>; Wed,  9 Dec 2026 08:44:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 438DD606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=scrivano.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scrivano.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=scrivano.org header.i=@scrivano.org header.a=rsa-sha256 header.s=fm1 header.b=LZa7pNKX;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=dK0eItH2
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 804CB7A029D
	for <linux-unionfs@vger.kernel.org>; Wed,  9 Dec 2026 03:44:56 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Wed, 09 Dec 2026 03:44:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=scrivano.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796805895;
	 x=1796892295; bh=TOXy9YzVBsFAMeQu8I1zEPYhDWYlV2VepdynnYnYX94=; b=
	LZa7pNKXEq2oY2k3vfpQvygp19vmfOaFkVsrKPUjeXHehhYKYoIzwO5NrsVSs+lE
	MDFDsJNdK5NwTbq37ADPtlnkSYRkdt5zq30rJCv0gmyi7Fw6lnjMdSvwHpi9sCW2
	/Vu8pw5DLLBm7qmIOI/DqDs5iX/eYz1hJDsBD4cFyqfLueJqFj0IqxKaXPLQVwmV
	lzl9BqkDXBvAgxc9V0ukPHFy4E7a/GNneiVrH4uvMjVsQNa1mgEkJ2Q9XKvaje2a
	lu+JJ8JoMx41gAPKSkeGAwUoPyzUxRmtdU37xN6WHyA/ggRU/bgk7C2tcJ8nogq0
	w/1DLWL7iszJliaq+PSJbA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796805895; x=
	1796892295; bh=TOXy9YzVBsFAMeQu8I1zEPYhDWYlV2VepdynnYnYX94=; b=d
	K0eItH2r18QEwXzykv1qj0xfGYcueqS86CWzWThQbDZAESq+QjUcMEc5RL0ykL2u
	D2ConLtQ5XChK/B5LXb0DvMkosozj95jC2FNm3dxJVHnqXLWC6CPq/FSdNLX0OC0
	uneMVNdTU595GEBqigV4yGaFLDjJqlzjJJR1LRhkXzeGEc21V7hd/NM21FIds20E
	q92PGhkipnTIlKN5l257YXgY/xeJOBO3gv+RSUrHmSk5Irg7sDxNhYwivJGN66Yr
	FP3ENPl59059C7bDd+DwSCnDE9PTYzaxyNUjyYzZMkodwJyqdMbVllEueumHNQPT
	LNIq3avC7DZeczPkhoPFw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=scrivano.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796805895; d=scrivano.org;
	mf=PGdpdXNlcHBlQHNjcml2YW5vLm9yZz4=;
	rt=PGxpbnV4LXVuaW9uZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:gPHyj2Fs5NdcJLJ0+fRsCvTda0Sz47KCn3yybyppvGcgvqr
	Kcf9SlFd6Odg4hvoKJ/GAjPXwsqX0IsxG//cCHQ57bescRMI91nr0/APuEpIFY43
	/c3zX2xSEGbJUu9Fc6RXK9X9cCDeF2BRZXi5SCMhmmDxkAR6GsEKkJ/hihVstPsR
	rEu7Vk7P9ev/6SGKnsNiQAa3P8j1T2CTvt/8/cU2PMEWXlr56LavN2juw7LYOCCa
	I/B8X5zBZtW/TMdbocP4M0ev+B5Ez9A5daUsExLQcnlRpuMUWtqUQ7vl/UOgu5li
	Q5cZEMNXo9ha8+c20Cdbr1LwYyhwPWiioxxtazA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to,
	user-agent;
Message-Instance: m=1; h=sha256:MyWrKqTqEA8qSOQCpUtUqJe3UZWMxjm+817tIfZ3+Bg=:7rdLS92kFCMM9ZXUb3lIgY71PhEkg/avsXaQgXdImxM=;
X-ME-Sender: <xms:BxUZa1StxDa41Xyq2Xsx4bI7U8e1eugARxPvcnmO5neTgughhfOi8A>
    <xme:BxUZazv6c7QZAmGHD3gq3Rhj5YKMBf-sY1YdOmeIfY9W4fAy63basscevtgdPunMW
    ClDZHNl2FKDjHSLO1kFd9Vg1AMTMlG5TLW2C5BaurRpmyMEo9jNyjM>
X-ME-Received: <xmr:BxUZa_G8FmJ-Y4fYzqeCy3ELazsiwqI41ww8wBzK9IYYg_o6YfG8kG2qWll_8FEP7bDgovAf_zMhzLqBurUBbX0ODhV8>
X-ME-Proxy-Cause: dmFkZTEz4hpnFGZcdBBT7pVEXK1e26jlFky916xRWbHZ5yWsI4dTufAYN57gdHthkZ2tp9
    i7/+xyzuiN80JAqd1o9a8/yenNXLq7GfNIAQQRdqNdmWbWLJk+smANPTEPwpU9AgoP0va/
    U2YRDqAS9QpCgvNGjT5Qd0MJN9TZw2Bvp10IzdbIPlRMsBUz+UBPjaTU+/jTIbkqUr2fm6
    mGGFFklvwhzGVGR8s89DGxB52wprgQE+yMm7XNs83H1Z9pBUES1vwIl/EOOLdJ6QxPt6I4
    IzI6g60tanXCKK2/ycpLO3CntQc0RqHhgMdkgA+lxmt6t69clqVYYcbrhi+7znSdrG7yhL
    7iJx5eDYCC6wGbj8rPojAp387CIVi9zqTACdoq+6dGYMLgeUtxU6tUaE2p8Q2f6+eagq2S
    etZZW2U9KgBJ5v4+nydv3NPmCFwnOcA9oC7FdQoNxnlmWRIkwNb1kJ5Zmp2Dc0pcm8000l
    TT7iMV3r/GxX/psjFVTeoy4nsxGS2vLzS0IHQbLcPfxUCMyEBKvhaVxKdd8CQCFo21CkS6
    7WGcaNmJmQE+2z61AkjBLsf4uC1A04qOt2kS98X+uNZqcoztwfUtev2ZQTxflmsWv8VZbj
    yVpmRapHw96EFuBLWJpe/ue0bnTZX940hmW7Ekt1nWVkRmxobN9aMllAU00Q
X-ME-Proxy: <xmx:BxUZa8yuPG-7rKBC-7VM2HN43d-4ArKa5kP5p4i2yDBi4Hbcid5scg>
    <xmx:BxUZax2x-LZG3QCVUWwLjmtUqjdYzwSADPkHX2clSnx4IZXwCX0mWA>
    <xmx:BxUZa0peizsu9n4-vL7g9z_eMU4sqvmQA0kQsrvtRs_wiBQ3zs8D-Q>
    <xmx:BxUZa2Xa6xzJXYixKjDVv8KaEiBVn31KFftIADUnK-nxApisxYuXuw>
    <xmx:BxUZa7zIGciiCXN-5qZScCaiBGeipylvtdT2cZMpeuhVyzvMnlq_T_p9>
Feedback-ID: i8e6e4897:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 03:44:54 -0500 (EST)
From: Giuseppe Scrivano <giuseppe@scrivano.org>
To: Alexander Mikhalitsyn <alex@amutable.com>
Cc: Amir Goldstein <amir73il@gmail.com>,  Christian Brauner
 <brauner@kernel.org>,  Miklos Szeredi <miklos@szeredi.hu>,
  linux-unionfs@vger.kernel.org,  linux-fsdevel@vger.kernel.org,
  =?utf-8?B?SsOpcsOpbXk=?=
 Jean <Jeremy.Jean@oss.cyber.gouv.fr>,  stable@vger.kernel.org
Subject: Re: [PATCH 1/2] ovl: compare lower idmaps by their mappings
In-Reply-To: <1ff67cb4b6cb49a4b3f988a8ae44bc8a25b62147.camel@amutable.com>
References: <20261208100808.1221072-1-amir73il@gmail.com>
	<20261208100808.1221072-2-amir73il@gmail.com>
	<1ff67cb4b6cb49a4b3f988a8ae44bc8a25b62147.camel@amutable.com>
Date: Wed, 09 Dec 2026 09:44:52 +0100
Message-ID: <87h5gmx2pn.fsf@scrivano.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Alexander Mikhalitsyn <alex@amutable.com> writes:

> On Tue, 2026-12-08 at 11:08 +0100, Amir Goldstein wrote:
>> With index=3Don or nfs_export=3Don, overlayfs fails the mount if two
>> lower
>> layers on the same filesystem have different idmaps.=C2=A0 It compares t=
he
>> idmap objects, but every mount_setattr(MOUNT_ATTR_IDMAP) call
>> allocates
>> a new idmap object, even for the same user namespace.=C2=A0 Container
>> runtimes, such as podman with --userns=3Dauto, idmap each lower layer
>> with its own mount_setattr() call, using the same user namespace, so
>> their mount now fails, although all the layers map the same ids.
>>=20
>> Add mnt_idmap_equal(), which compares the uid and gid mappings of two
>> idmaps, and use it to compare the lower idmaps.
>>=20
>> Fixes: 720f40c05b27 ("ovl: reject different lower idmaps on the same
>> fs")
>> Closes: https://github.com/podman-container-tools/podman/issues/30442
>> Cc: J=C3=A9r=C3=A9my Jean <Jeremy.Jean@oss.cyber.gouv.fr>
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Amir Goldstein <amir73il@gmail.com>
>
> Hi Amir,
>
> LGTM, please feel free to add:
>
> Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>

Thanks!

LGTM.

Reviewed-by: Giuseppe Scrivano <giuseppe@scrivano.org>

>
> Kind regards,
> Alex
>
>> ---
>> =C2=A0fs/mnt_idmapping.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0 | 37
>> +++++++++++++++++++++++++++++++++++
>> =C2=A0fs/overlayfs/super.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 |=C2=A0 2 +-
>> =C2=A0include/linux/mnt_idmapping.h |=C2=A0 1 +
>> =C2=A03 files changed, 39 insertions(+), 1 deletion(-)
>>=20
>> diff --git a/fs/mnt_idmapping.c b/fs/mnt_idmapping.c
>> index bed57094cef00..70c3ff74933f7 100644
>> --- a/fs/mnt_idmapping.c
>> +++ b/fs/mnt_idmapping.c
>> @@ -340,6 +340,43 @@ void mnt_idmap_put(const struct mnt_idmap
>> *idmap)
>> =C2=A0}
>> =C2=A0EXPORT_SYMBOL_GPL(mnt_idmap_put);
>> =C2=A0
>> +static bool uid_gid_map_equal(const struct uid_gid_map *a,
>> +			=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 const struct uid_gid_map *b)
>> +{
>> +	u32 nr_extents =3D a->nr_extents;
>> +
>> +	if (nr_extents !=3D b->nr_extents)
>> +		return false;
>> +	if (nr_extents <=3D UID_GID_MAP_MAX_BASE_EXTENTS)
>> +		return !memcmp(a->extent, b->extent,
>> +			=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 nr_extents * sizeof(a->extent[0=
]));
>> +	return !memcmp(a->forward, b->forward,
>> +		=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 nr_extents * sizeof(a->forward[0=
]));
>> +}
>> +
>> +/**
>> + * mnt_idmap_equal - check whether two idmappings map the same ids
>> + * @a: the first idmapping
>> + * @b: the second idmapping
>> + *
>> + * Each idmapped mount created by mount_setattr() gets its own copy
>> of the
>> + * idmapping, so two mounts idmapped with the same user namespace
>> have
>> + * different idmapping objects.=C2=A0 Compare the mappings themselves.
>> + *
>> + * Return: true if @a and @b map the same ids, false otherwise.
>> + */
>> +bool mnt_idmap_equal(const struct mnt_idmap *a, const struct
>> mnt_idmap *b)
>> +{
>> +	if (a =3D=3D b)
>> +		return true;
>> +	/* The nop and invalid idmappings have empty maps */
>> +	if (!is_valid_mnt_idmap(a) || !is_valid_mnt_idmap(b))
>> +		return false;
>> +	return uid_gid_map_equal(&a->uid_map, &b->uid_map) &&
>> +	=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 uid_gid_map_equal(&a->gid_map, &b=
->gid_map);
>> +}
>> +EXPORT_SYMBOL_GPL(mnt_idmap_equal);
>> +
>> =C2=A0int statmount_mnt_idmap(const struct mnt_idmap *idmap, struct
>> seq_file *seq, bool uid_map)
>> =C2=A0{
>> =C2=A0	const struct uid_gid_map *map;
>> diff --git a/fs/overlayfs/super.c b/fs/overlayfs/super.c
>> index e61aab1999d36..36a9d7e1372b9 100644
>> --- a/fs/overlayfs/super.c
>> +++ b/fs/overlayfs/super.c
>> @@ -1157,7 +1157,7 @@ static int ovl_get_layers(struct super_block
>> *sb, struct ovl_fs *ofs,
>> =C2=A0
>> =C2=A0			if (!fs->lower_idmap) {
>> =C2=A0				fs->lower_idmap =3D idmap;
>> -			} else if (fs->lower_idmap !=3D idmap) {
>> +			} else if (!mnt_idmap_equal(fs->lower_idmap,
>> idmap)) {
>> =C2=A0				pr_err("lower layer '%pd2' conflicts
>> with idmap of another lower layer on the same fs, mount with '-o
>> index=3Doff,nfs_export=3Doff' to override.\n",
>> =C2=A0				=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 l->path.dentry);
>> =C2=A0				iput(trap);
>> diff --git a/include/linux/mnt_idmapping.h
>> b/include/linux/mnt_idmapping.h
>> index 78eeef4c29965..79f159ae20e34 100644
>> --- a/include/linux/mnt_idmapping.h
>> +++ b/include/linux/mnt_idmapping.h
>> @@ -123,6 +123,7 @@ int vfsgid_in_group_p(vfsgid_t vfsgid);
>> =C2=A0
>> =C2=A0const struct mnt_idmap *mnt_idmap_get(const struct mnt_idmap
>> *idmap);
>> =C2=A0void mnt_idmap_put(const struct mnt_idmap *idmap);
>> +bool mnt_idmap_equal(const struct mnt_idmap *a, const struct
>> mnt_idmap *b);
>> =C2=A0
>> =C2=A0vfsuid_t make_vfsuid(const struct mnt_idmap *idmap,
>> =C2=A0		=C2=A0=C2=A0=C2=A0=C2=A0 struct user_namespace *fs_userns, kuid_=
t kuid);
