Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604243;
	b=EA6v318ej+Ivd9PPbZWeJus1VkCDzbu+WvvHZOf0T9D6APcmPygWAIMBOrUkXR2cx5qA
	 RmtcfqsPaogTjS2oRo7jlEF1w2hpM6OTvjDC+LRSqSv/8ysiP6zbUbOcc8uyyTnrgBByv
	 K8GCbjjRFzJOTyGISIPH1VU1CEk9kHA2tJYmMKLtkgQSZcYeFSd+pygHzfh2Jt82OwYUu
	 dURlCxtWgip8+yWifOztozpFlhHvQx2aSMXnJSzs07lf/mWKnLH3OAMEiH+P9FvlWYTQR
	 2U8dGHs1U37HruFpIasq74f5acR2UhuESoj9UaOTpyOMlUDgnL049x1nala6KAEP3+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604243;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:X-ThreadId:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JoN3ES5g5V68aF1DqYT7WfAtEuO03RQLdTL0knC+hDc=;
	b=Phf+1u04Fv3shF0TcGxTrHyi6eo8huenYiaHXO3J5ImWjsTP7OLvmIDeehhKMfiFvRxX
	 An5pi2TI78RV0Wxcjvp7STb1/tkRycjgQbFXmrN4hrw/6nWUofKM0+YqwywN989CzaRLQ
	 6tYABUbE+mwWNjmD/xcJ0Og/84kU7t/4+pToLBD9e1JCIS19Sd1ATEaaxLqvbn1BJcIFL
	 ttH55CKUB1KBKMwZ3Kj3KEyhwpRJ3/3HyLBVTlJ9LXNzvdKqhfm3PvsQKsdfUUHrY84H/
	 +hD9mC7yGg63l4EzVjIemSLFh9z5ZRST62tGiG4YEs7QXeW0hzCj2WGQSMNcium868Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=temperror header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b="nYkCn/b2";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ycEde5Vz;
	arc=none smtp.remote-ip=202.12.124.136
Received: from flow-b1-smtp.messagingengine.com (flow-b1-smtp.messagingengine.com [202.12.124.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA5D2606A32F
	for <linux-unionfs@vger.kernel.org>; Fri, 18 Dec 2026 14:30:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA5D2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=nYkCn/b2;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ycEde5Vz
Received: from phl-compute-12.internal (phl-compute-12.internal [10.202.2.52])
	by mailflow.stl.internal (Postfix) with ESMTP id 3A0491300752
	for <linux-unionfs@vger.kernel.org>; Fri, 18 Dec 2026 09:30:37 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-12.internal (MEProxy); Fri, 18 Dec 2026 09:30:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797604235; x=1797607835; bh=JoN3ES5g5V
	68aF1DqYT7WfAtEuO03RQLdTL0knC+hDc=; b=nYkCn/b2YUEs/K/KKMbq7AodUd
	CVs790YA70VSQnXUfrKqJNmkMba8sCTp4rxs8a0ykyCNJy2jdLb9qNV/TctkDrO0
	AABoXm+t2WFbe+xyhKn7RDYtokh6D10bV5Q/ilrg6uE1Kmf1EOYRZCOvXQhj/qC5
	CKNiaSVdLlzxRiGM7pFTjnHzz8m53i6Ddn9BJI/71naIqazMrxtKP8I8CW89ygDP
	uc9SIjCVyA95JmMUfX68KGcqx2rY3nRv31jipjThgK9Is14yMuQNxkZcBC2QtIxV
	5cqx98r43livmvMoyYajPPfOKW0sYzmfIwiwo8FNpBIiIZO++vEywJMUVGIw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797604235; x=1797607835; bh=JoN3ES5g5V68aF1DqYT7WfAtEuO03RQLdTL
	0knC+hDc=; b=ycEde5VzLLTa0ZVkR1LTX8E+tY/YXnrlcGiwsD0o9+OGE5dkPpN
	gBmFHALCMysOagZkCO95tDigHN4tR7DZy1MYTaE2XLOP/HuBGygNb1lwWyXecelu
	pUYfowVT0hba0aAkc9iqyccIBgwedsTGzyHrT1FY59352MOWh/Q2X9CFMmz10oM/
	pApJ83h+RH5ZTYtwcxgqdmAFV2xmDVKRpWhOaxvPc377aCYCTIaPanKacy3JOAQH
	oUr4mxScwGDcEnxfhSssN7Q5/AS5p3b7+OckKdbQ5V9sqBr4lk5j9ocZ3ptnbTEl
	ZKyTp2C7OsYLGvnn1OUejzu6q6yqLR3E/9Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797604235; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LXVuaW9uZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:D4O3UV4SKG1sctcQprLnPJw4OynLDJa70mjLAvusBQzQ6UC
	jG+F3ZWjn/eiXbUE6MeLp7fhIexfXDitZl2SgDwaxY44l/BnQI/fHfV0i2WYFZxq
	YAURxBWnBtlWbvvtLC5oqiM9P0F8+29W74SXtzQmiaBs3UJ1zY1/6pmsexQ86XdD
	TtakqiZ0z+GPrtqNpYyCRCxRfgj1mR6fcHuYsY2bgg0nDXqPTK63MDkDr3Nlvzmh
	gNzBN/2cvVHKI2bA+Hg84r/FaqQg3l2NgEp3vJ0DVS7o/q9RKF0KC7SJy2BVnYRQ
	Sau1I/PVw+8Nwl8/AJ3wFEvCQFbBGwL8nYUbB0w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:VNlQ6+u4Asl2VgvzmGVu2EYLouE1w2NVX960ow5/BJ8=:sieOf3eeXAl/97tczvWAKjPVwZB3qsgKig4YM6s9uhU=;
X-ME-Sender: <xms:i0Mla6x8aGh5bLYYnl2epW2QafKdiEEAu0eRNxtg2yn-1_VbgCH7JA>
    <xme:i0Mla5-Q1Qg-h1yBIC-HWb6DyN2E2FSvs8mioCC2LPor05cCZWWsWkVwDeTvuIW9m
    E-X_n29zU4pfeu3Tlah9JPrZaz-lpvb1Mwhvsa_76Lkn11b6eTJ8JRB>
X-ME-Received: <xmr:i0Mla0-76J6SaImE92hU4_IrOiUqWelhlDA_UFfmURrTmibNEgRFhiLm6JH9_aZ_do6WxUTm>
X-ME-Proxy-Cause: dmFkZTEAu6sS3qdDFGhxF6lNk2JhNdI0vDOn+++KMZqLxTyaZvvxVQ6lC5ZqX+aVp6A+42
    BiGSht978oyDlbNpnNeYn45cgTi9Jd8Nfiq5liwlZu+J9a70RMSxXNubtJL1kxrQReFu9m
    agJoxdxJZSoO29Qw6gMB+C52L84xxncT2DIt5Ftf+5r70grFCTYWpGczQQlSVyn563Q+CE
    zBIXrMjxK7riEIo/qpeO1Kyj8Vv7wZWLgxsgJu5cMp0yrc9Vn9OJREnO88pOndiDNUZ1sj
    luZIedRDLtBw5AbeBl9ZEohzjDa1nEQ7fxJE/KuEOTcZyCYmBAx7hp4qAhCdNC1mqNgGLg
    yoKjJYeyXOfvbePWcY8KzSavUOmZlQW1jbrUDIMTJcuoeIlSprGMqyQ7fs5SDUCm3f7BCr
    o2732uQwrBxryLVVvYdQNDeHpVyaSBVdD8y847CejKsJs/HHYug/mEUs6tJMjlUKCAxeA7
    +tZeiTmkQK4bWBXfApTNhQrGSlbdk/GLV+6nI83tXtATbc1SO+49fLQmbVkLMJX/Rb5vJM
    FwuH1wYsjCfOEYjVBNKCdpZR5MtFf7NEdnqzwjLZckvJTcSnfcr0qchXIzPAm5oqfFGebw
    /LGuNcaL1JPmUI6Deg2rmql7dS1EiTWQrSslPPiPvIpekCz5BKqSyyqcwm2Q
X-ME-Proxy: <xmx:i0Mlax4CtSC6LwgZfAwT-88vUZ7BI5FOIuP9HgXrFBkDc2TChW9t-w>
    <xmx:i0Mla9ZiC6TBzH5g6vC1AI9gM0x2saFWH-IY7EDlLvaRqLawgKzqvw>
    <xmx:i0Mlaz-YC2PTVJKaUkTeZL5E9TGCtDvmu_2RkkvRkNNAI2sSq4U37g>
    <xmx:i0Mla0QASHUx4i46V53Ra6IBJ3C0XVWs9X-Evav8u6uUVpeO3OV_cg>
    <xmx:i0Mla3fUV_K0ODhSv10jpZMqfjbsjg4XSvfr9th3IAbwZQLSTH7jygup>
Feedback-ID: i236e4a9b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 09:30:34 -0500 (EST)
Date: Fri, 18 Dec 2026 09:30:33 -0500
From: Josef Bacik <josef@bacik.io>
To: Christoph Hellwig <hch@infradead.org>
Cc: Miklos Szeredi <miklos@szeredi.hu>, 
	Amir Goldstein <amir73il@gmail.com>, Christian Brauner <brauner@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, Chris Mason <mason@kernel.org>, 
	Chengguang Xu <cgxu519@mykernel.net>, OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>, 
	linux-unionfs@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8 2/9] ovl: expand fsync mount options
Message-ID: <1797586802.7e8df8ff7dcb51c0@bacik.io>
X-ThreadId: AZaLsQhKsvlZ
References: <20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io>
 <20261211-b4-ovl-containerized-sync-v8-2-38df60ef4bec@bacik.io>
 <ayTp19lVds3Ih1lF@infradead.org>
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayTp19lVds3Ih1lF@infradead.org>

On Fri, Dec 18, 2026 at 12:07:51AM -0800, Christoph Hellwig wrote:
> Leaving the knowlede of file system implementation details that can
> change to the users is a horrible interface.  At very least there
> should be a file_system_type flag that the auto behavior could be keyed
> off on.

Yeah, we had this conversation a while ago, and sort of ended up with a
"play stupid games, win stupid prizes" thing, since encoding "this
syncfs does this specific thing" felt kinda silly. But I'm happy to wire
that up and we can argue about that first, then come back to this.
Thanks,

Josef
