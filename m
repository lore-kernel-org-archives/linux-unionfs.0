Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831379;
	b=2gpkkPQoRFA5fCIHLOsTKRXviIb2AmMTH331h+7t6m2Ya+z88J7p+xwede3l1mCMhAQA
	 BhnoumNYJwT/dCKYHNM7f1ElXrYk+/9zN/VrWofYCJ6R08ZmsC79CUBuAizJMlWpzEaHY
	 O3gHsiW2Q/70WQPbiZYvegca73sjYoOKIcVt+9ilHkNcqJEoV2WeWcnym1+4SZ5MqBapx
	 REvUfcK4xjSEVdlO68kgJGDDhHHZAMPOkU2JetQpW6Z6GSZC3ZgpCVTx9NmgGLWipKcs4
	 +ScaiSXPIV26fss8FY0ZdKLxzYENkDEW1VN2Pu552Wl9X7fj1liyelEBNGA3uXhNtAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831379;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=NM2Iwm+ydtVJEGH1qSa2+ORymiYaclNWrcou4gKUkQ4=;
	b=BJ++cp2l0ufz4uB/4EMyawI5bRxk2NJlBxeCdm4kXXtTBgcpS6EyIr1f1N/ULzR8HhV9
	 QjLSW85OZXr+jnNppFq7xPKC4s6QmZRnoE+W0NImNUV6w7hCQqW0dlfLsiDe+bW7Od4c1
	 inoz7x62LVcuLZTxn2dbF7Yjdtcu1W0bZDBMbsQmZ5UBr/a3F8K/8HF33rn6u+Ub7GwJD
	 /O+mHSBPYw68lHNcheTN4WIUwK50AhXoFRBYKjPi8sIB8rLVJ9tmcfbceLfOhvtAKLwNi
	 R0aEU/gnQhBetwwvUibR85vPfNHMfVTzw91gNNeSrnfP4tfecFhdVS1NQ4aQUYh9OGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jfV41Os1;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF958606A31A;
	Mon, 21 Dec 2026 05:36:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF958606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jfV41Os1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=NM2Iwm+ydtVJEGH1qSa2+ORymiYaclNWrcou4gKUkQ4=; b=jfV41Os1Un3vKgeGlFOUGkTg4s
	TvvaC1wbOtSVmz2ePpExKIQcoSBelimEO+1CyK0zOqmmlCGmACuciACImdZSSwq8zX5+jyCt5DdHN
	upvjsW+rTP271/DGycvFf4P1T+PJ7m6RDgaXUfZjp0kytb/XWy2ot7I6kI0pr/lWR4JG/AF6Zk/x9
	pv4BYzEpWWIE0DwvzfjRBTVEh1ILljBF/x4NwyUcj445wUtZJe1UMEQzefS6SeNCMzQs1mySok+8s
	D9h/KF4d1esL8LQk0fbOEGGYzU5fHLI6jgh3mel2mV+2MVucdHbdevPdqYKyvzikeEmNnyk3xU/Vk
	XtLI18ag==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfW4H-00000007Dcu-0Cev;
	Mon, 21 Dec 2026 05:36:17 +0000
Date: Sun, 20 Dec 2026 21:36:17 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Josef Bacik <josef@bacik.io>
Cc: Christoph Hellwig <hch@infradead.org>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Amir Goldstein <amir73il@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>,
	Chris Mason <mason@kernel.org>,
	Chengguang Xu <cgxu519@mykernel.net>,
	OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>,
	linux-unionfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8 2/9] ovl: expand fsync mount options
Message-ID: <ayi60Salem-ZvNGO@infradead.org>
References: <20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io>
 <20261211-b4-ovl-containerized-sync-v8-2-38df60ef4bec@bacik.io>
 <ayTp19lVds3Ih1lF@infradead.org>
 <1797586802.7e8df8ff7dcb51c0@bacik.io>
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
In-Reply-To: <1797586802.7e8df8ff7dcb51c0@bacik.io>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Fri, Dec 18, 2026 at 09:30:33AM -0500, Josef Bacik wrote:
> On Fri, Dec 18, 2026 at 12:07:51AM -0800, Christoph Hellwig wrote:
> > Leaving the knowlede of file system implementation details that can
> > change to the users is a horrible interface.  At very least there
> > should be a file_system_type flag that the auto behavior could be keyed
> > off on.
> 
> Yeah, we had this conversation a while ago, and sort of ended up with a
> "play stupid games, win stupid prizes" thing, since encoding "this
> syncfs does this specific thing" felt kinda silly. But I'm happy to wire
> that up and we can argue about that first, then come back to this.

I can't say I'm a huge fan of flags encoding semantics either, but
that's still much better behavior that depends on the user knowing
implementation details.  The best would be to define methods so
the presence of them can be checked to deduct semantics, but I can't
think of a good way to do that here.

