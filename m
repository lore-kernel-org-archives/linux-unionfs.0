Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831227;
	b=Hn/N4KkCWPfzdRIb7op1nEcFO+qD9mWrFOix/lPQjbEslU0WmgRedcT+b8ORQpI3S58/
	 LnlrRLy+N3UUSATyIqlF31FVdseYO18DBViw6QonWGoHGEfb+W739vmjY8ZSwtJ8bW876
	 tAUG4+gTNUEJzmRTuFeEreAoQuF17QHbldFUJcTr9XDKDAe5LPbovnOl/dNFbmJK7lBah
	 bU17Hsp1affbOzRAG131xmgyquyd3DU/+WIvsEx1qzIdWW89qtDKpBzvtdJc4Afpb79vX
	 9xHmtPyCV+aitaLKsGCEa3iUVUti1gRNrxRyVyEDK9jNnNH7VpCR7OKwds4cZXRD/8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831227;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=Q2G1rlXfVI1qALEh7aMZd4Ml59Ao/GrP0C8Q64CFtQ8=;
	b=21efGZVDB04st6G+C8HLt5itRp4kN+k0qSk0RssaNGr/K7O3aAapvRCGHRreHK6xlGif
	 D6mGywQk82h0k6ZEqvNT0mOjvjk9++P1Snvwa5tz1nIc5drSnjlOSsOy58565S2C19HrR
	 sA3U1mbAqCykRx+eVR3M8XwXJD0fPUNoAWn+6xVAx/QZxWMt+8Bd86hSfQuOn464Fa9hA
	 JzMcv80iInMgxBSmHi9XzRh92GuOzxGmDbKSyjpZIAUb8Omu7oRwVXK5Kjh7K9l1rejXU
	 jAQ77CqmZc4r57UAbyWs9+XsnnwTVrS+jrmfjWeFxGVbyxU8NAtURs4hXyQii+JbOzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b="ofwpnR/X";
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAAD660A2636;
	Mon, 21 Dec 2026 05:33:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAAD660A2636
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ofwpnR/X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=Q2G1rlXfVI1qALEh7aMZd4Ml59Ao/GrP0C8Q64CFtQ8=; b=ofwpnR/XQDI+J6QzA8NL0HFdxE
	1T5jogepfvFq5Oc2xZYDSSIima3H0Q4GoLa5JXjs8wjKQokbAv67GyOWjxO/Yn9B17UZAq1D2cXBa
	8IyaSwBTa/bPiRC7O+4u3Ya8S8HLFUKa6vJoDruX28X8EOw1+fDCaSv1ZfQqHyjQwDMvvEcZqDJ/v
	EdSJ4D5OXDVQ/00p9+ujCTqvbx4VjXzrBy98nRY5c4lacLRDnih80ovD+ZxRnwDAfi/IsZiDGYbb2
	AEgdjaaX8uzT4gCz4elDlGx20yyiyKMWaCzWMNAbV2ToHmw2pSzqsJy5f46l/LKfChSK79p31tRHa
	RLjWcUaw==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfW1g-00000007DLT-2E7c;
	Mon, 21 Dec 2026 05:33:36 +0000
Date: Sun, 20 Dec 2026 21:33:36 -0800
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
Subject: Re: [PATCH v8 4/9] fs: add sync_fs_and_bdev()
Message-ID: <ayi6MCDKEdkiFMih@infradead.org>
References: <20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io>
 <20261211-b4-ovl-containerized-sync-v8-4-38df60ef4bec@bacik.io>
 <ayTpkLeUIG_TBoZb@infradead.org>
 <1797587813.06cf7a727f504fec@bacik.io>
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
In-Reply-To: <1797587813.06cf7a727f504fec@bacik.io>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Fri, Dec 18, 2026 at 09:29:25AM -0500, Josef Bacik wrote:
> > While we're at it, shouldn't this also get a write count to the
> > sb vs just doing the racy readonly check if we'd want to get it
> > 100% right?
> 
> The caller holds s_umount, so this can't race with a remount, only with
> an error, which seems fine? Or do you mean something else? Thanks,

No, I missed that we must be under s_umount here.

