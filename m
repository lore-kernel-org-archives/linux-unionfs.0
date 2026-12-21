Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831481;
	b=QA0+BhBEcSCOWAbJxlT54bB6849t5PT8jQLJeTnRIrJSz+dZ27//4uzSTUF1RRUgXuxJ
	 Luv98ERy/R3kX6enweGs8CZW01RoTtuJiwyP/UPyf0P60ha9frG/u8huefJydUGUh6LWN
	 UfbGi54dpquZsV9Kliw6AkZhL6td//f8sIdNkRiat9SLGCKAdjJXMrk7cSihlEwsIIDgB
	 JLHXd2Npo4Lb7Tx3XgXc5utgKizn8xd8ofj1B9RoYoZzaYssBwTjRCM/2hq/+GQAoKayp
	 WamOHWWgCY9T9UBQe/CWWpPOmtfBlwCZ2OZtXOpKOnqaNVuCteZ/owW4YnBtZ9mYSGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831481;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=nia+mxYUAfkXD5inxHksuM2+AQjZ9CkMXe3io9MQsl4=;
	b=eGxQhIbm9Kf49SOxx1AxL++1lYYzYDSS2U6mGIlzidJFijAfmoHw0yxvK4nGq1O7Iw6v
	 h7oOQoNGe0GKLaLlXZAvMahkyE2OqJCesTxdjHlXSOyU1oEmHwOtF3GySX906wM0C+0xs
	 ONiQLr8hpvIYztj2J7RScyXVj4Usc2a/X9dF2LhGUrSbBw8G0GcbKWPW7B9m5VYtW3c0G
	 9iWpgiK17gNXCgxUvEeuwFW/6TtGZYE5t2DHPuyqOF+86ie8e+zYQpEna9AILitNdK6RP
	 +g14Gcc28zisaCyu2b4M/PwvEBnsxBnPUHDeCfszmimJQydrlk5ZH83fSw+pOeITIRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1IWU4KRm;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 967E3606A31A;
	Mon, 21 Dec 2026 05:38:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 967E3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1IWU4KRm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=nia+mxYUAfkXD5inxHksuM2+AQjZ9CkMXe3io9MQsl4=; b=1IWU4KRmGdWF0JfjUhCe9pk0vh
	j+5A0F8NJfl9RLTO8oGlLvVzeaR9y+QIL63ta7vpXAvx27yFpwZcARDu/QbxRXuPS1ONo9/u2kdYo
	QzHZOLhr+U4N3wOaFyMq6zn8j8lK7DlXlYqyEl+3XuhqpIJ+HdaSJnosDuuodV50nUsuYecWM4vR1
	cCfEuSzKOmbsD2ze9PPhV57jw7f6i+b+rb374E/13pJtVPtAMZ2TJfmUU6jcOHaPQSfxK+0x5WmD/
	WeOVZp6aFCwu+wf38IOpe07lStutJijzRHyDYaAM4GgSQiGHT749OfBfXShjPLCv3foGTjJf6RC42
	dCwBVgww==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfW5w-00000007Dfr-0ZL1;
	Mon, 21 Dec 2026 05:38:00 +0000
Date: Sun, 20 Dec 2026 21:38:00 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Amir Goldstein <amir73il@gmail.com>
Cc: Christian Brauner <brauner@kernel.org>, Josef Bacik <josef@bacik.io>,
	Christoph Hellwig <hch@infradead.org>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>,
	Chris Mason <mason@kernel.org>,
	Chengguang Xu <cgxu519@mykernel.net>,
	OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>,
	linux-unionfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8 2/9] ovl: expand fsync mount options
Message-ID: <ayi7OFqQVuUh2qcb@infradead.org>
References: <20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io>
 <20261211-b4-ovl-containerized-sync-v8-2-38df60ef4bec@bacik.io>
 <ayTp19lVds3Ih1lF@infradead.org>
 <1797586802.7e8df8ff7dcb51c0@bacik.io>
 <CAOQ4uxizP9yS=yitNphPYmWLO4VveRMO6rL3FcvQC5JMyk40Aw@mail.gmail.com>
 <20261219-zeltlager-distanz-aussicht-d0de8d1354ae@brauner>
 <CAOQ4uxg4_b8kNMacEsm4d=KOvViXbw=9JXraOCoQDYtA_psZRw@mail.gmail.com>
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
In-Reply-To: <CAOQ4uxg4_b8kNMacEsm4d=KOvViXbw=9JXraOCoQDYtA_psZRw@mail.gmail.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Sun, Dec 20, 2026 at 12:36:58AM +0100, Amir Goldstein wrote:
> Unless I am missing something, if fs declares
> SB_I_SYNCFS[_WRITES_ALL]_METADATA, then not only can fsync=auto
> safely select relaxed vs. on, but also for those fs, we do not need to track
> inodes for metadata updates at all. right?

Not sure for what level of "all metadata" you're aiming, but at least
for xfs, the VFS inode dirty tracking is used for relatime (and nothing
else).

