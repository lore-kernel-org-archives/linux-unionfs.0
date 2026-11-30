Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048619;
	b=o0Bu3BG40tfXJV1OFpdTGZO4lsg2JxQblKYPK5uo2r67nwSLqJbdneUpA1eLwl3U1R+R
	 DufdI/fTJfRTpFeeWChGTe7fdgdEQMPksbEzldcmSX/EOpCd2tLQIyODRlJVnLQ55Q1jW
	 Npb7GRpweHZYrOJONjnxrAK4n9Pdrw/5hJPQu8hOCsOQ0waskO2F5Qw11US9UH6X2t0qE
	 c44zrpBf9EJs6tG9bFifzn9iYxi3VEdQwFAgZvf5JjEJ7vwwubIHGGvLJiCY8L3EvVQR6
	 iQq300lNBAWOMtCQnB2qBC6OEccIK0JLhITwrey2g3dSym5FaQj0dGAVIX3RNU6RLrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048619;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=c00hy2rbj3T1nGFpyb7xBRgLH+sLwGRJyt0W0TDnqdU=;
	b=Zt1sGM/FALn488+ZaWsyBKcWCFvPe8LLwknA8SrgBWADu1wUyzlW2mb0lPvVm+5a+Foy
	 AEB/u7gfdbORxzCg5BvG88TkLPVFeqCoY6e3nxMk5pxd5F8XuyYKmu/CW5u2zMXkVgaow
	 o1LBviwMPNO1U8ZsxexwZ4fO0j7uFebLjdPGtPcF3JIsCp8W+8NwEYZC0jcS9uGY8gMfR
	 ewtMuidJgPC1WOMNcvVN9iSIujwzB7Ba8HBZjWF99rd/7GpbNpCRjrL+R81Jvnq3cwwNt
	 qGvMfjm1Hbi+SFAQ95cT6khigwgYTGwsCgA8c1EF6LZoyx+bJYM4iC99kew9BQxtGjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eNKS7upq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0532606A32A;
	Mon, 30 Nov 2026 14:23:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eNKS7upq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5674E1F00897;
	Mon, 30 Nov 2026 14:23:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796048619;
	bh=c00hy2rbj3T1nGFpyb7xBRgLH+sLwGRJyt0W0TDnqdU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eNKS7upqiyvN8ZQ4f0DV2DtPfGbEm+ebM7fdzUEw2zt4HscMcLwkUBHhWu9G2XhFX
	 jdEbu0rSmLBwM3lgH/p906h9kBwTdQEug3kMrcdBoswR4xfQV3/gT2qPoB4DoLFGMu
	 cHBLYl4E70iWVk+5262B2bCFqcq9hYL1rrnt6N5jx4GRNCn++mAXsg3En5EZuecJTn
	 H3ygcPEKNjITXaljQhfKBUbST6/aSBw715YJ3Pf/nKorhWGi7cxEX24cH4JglDKmIx
	 5uPjv6Cu3t2pZ/4R30X9EiQY5azCBCH/hBr4HRbyAsIjHQBZGwj7+Lw2mTXUB+sEIl
	 +KrdPoZmidFKw==
Date: Mon, 30 Nov 2026 15:23:33 +0100
From: Christian Brauner <brauner@kernel.org>
To: Amir Goldstein <amir73il@gmail.com>, linux-fsdevel@vger.kernel.org
Cc: Chris Down <chris@chrisdown.name>, 
	Miklos Szeredi <mszeredi@redhat.com>, linux-unionfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
	bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-integrity@vger.kernel.org, linux-security-module@vger.kernel.org, linux-mm@kvack.org
Subject: Re: [PATCH v2 06/13] ima: handle errors from resolving the real inode
Message-ID: <20261130-tresor-jungtier-stabil-0d2400376d46@brauner>
References: <20261116-work-ovl-d_real-v2-0-90564c4ae347@kernel.org>
 <20261116-work-ovl-d_real-v2-6-90564c4ae347@kernel.org>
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
Content-Disposition: inline
In-Reply-To: <20261116-work-ovl-d_real-v2-6-90564c4ae347@kernel.org>

On Mon, Nov 16, 2026 at 10:44:03AM +0100, Christian Brauner wrote:
> Currently, if overlayfs fails to resolve the data of a file it hands
> back the overlayfs inode. process_measurement() then sees
> real_inode == inode, skips the detection of changes in the backing file
> and returns the cached verdict.

Ok, Mimi asked off-list whether this is limited to overlayfs with an
fsverity backing file because she couldn't reproduce it on a simple
overlay. Answering here so it's on the list and because Mimi said that's
ok:

It's not limited to verity. ovl_d_real() can only fail for D_REAL_DATA
and only in ovl_verify_lowerdata():

(1) lazy lookup of lower data

    For example, a metacopy file whose redirect points into a data-only
    lower layer (lowerdir=...::data). If that data file can't be found
    then the lookup fails.

(2) verity=on/require

    If the data file doesn't match the digest stored in the metacopy
    file validation fails.

On a simple overlay without metacopy the lower dentry is the data. So
d_real() can't fail because nothing has to be resolved.
