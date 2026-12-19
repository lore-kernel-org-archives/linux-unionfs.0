Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720770;
	b=XKSytxzJHTCO8NQ+lO/sl7Mhwg7z+D08GY8ZYRapOr1BxNo0DS95xC7haN4/ugFh2+ep
	 P11dd488MFAWKcViTDW6EwN14/XE2ET9XgMkWMVJO4bel7FHJzE76GnoytGIGYPGTuK+r
	 R/4Xk/VpUTU0QqJPNtJmC1THXXhylThcKN/1j4xz025e9puANyvShDNcc8uWm74XW1/eH
	 62Q5E6y/XXxfgoGH47aAWSAQUtqa+kPwcVpsH2MhG+ca8wRfR4h96krzao6SQLmdi9j0f
	 vX/Zy7pa50z/44B90Sa5n0Al9nh+f57DlwV1jOLI0HB3oTwFMcGjXyc1XEzmBmQ2BIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720770;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=olgFj9AE9TrSFFuz5ALXYpGmX5dJ8x1+B/pHWQTRB6w=;
	b=kR9xQD6wNAveyKWFcG5WoZx1Pz27ZgSMRhe8wB/IO++Tp5J+UIxSiV8bP3+y1rP64R0k
	 rXAtNp2fpUBIkm89YTqqz2GkeFeh0Aat9y3fB3wswAFTYJqdd7cfZ0CivJ9V/6hG+TMP1
	 65c3lymq4w02k3FG2utDjCKzl85B0gEwBdtdpNY/UElctqNB+cP4QAi/iXqXObhBlQyVb
	 FMxBG//d/fVO0CZFpUdH5T9G2jYCUXEICGp+W31DZgOwm4uCr+IOJNB8fwB2fU7qRCBqn
	 A+EKnPVwdGJi0Moi97wi/S2rehV9n/5reMsdOb96o381SnkGvYFmXNCbECwYSLpsVvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V+W7V5jr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16D6C606A32F;
	Sat, 19 Dec 2026 22:52:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V+W7V5jr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0D421F000D9;
	Sat, 19 Dec 2026 22:52:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797720769;
	bh=olgFj9AE9TrSFFuz5ALXYpGmX5dJ8x1+B/pHWQTRB6w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=V+W7V5jry2rkbWSlLd13mYUtUGhzgb8qOfnk3WreBYcSUXqZbRPhjXfLh5IOz4ByH
	 1QyW0eBc3WKeGMRYK/TgulL7eXmny0MQAyokSWOI8Nfjdr2rkYPkCAhaAPgIVstjYm
	 qBvAyM3qLcAbW1dX1+uFzPWbimg+H6nLywNgxKf/P754D65Z2bLFAfZoS766ExkG0l
	 e2i0ZxdOEyoHph1C5BX4M3oI4q8DOyR3vUvQbtNk+mUpxFAkcoVfmuHKJMBINBi6CP
	 iJIzuaFFkchF9s5WYZu8NWaXDa/caoRzB0ooRVGvJ8qyGS/Q4isiXGJn2XmkyDUhHt
	 wsS2Z4z9nHpog==
Date: Sat, 19 Dec 2026 23:52:44 +0100
From: Christian Brauner <brauner@kernel.org>
To: Amir Goldstein <amir73il@gmail.com>
Cc: Josef Bacik <josef@bacik.io>, Christoph Hellwig <hch@infradead.org>, 
	Miklos Szeredi <miklos@szeredi.hu>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Jan Kara <jack@suse.cz>, Chris Mason <mason@kernel.org>, 
	Chengguang Xu <cgxu519@mykernel.net>, OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>, 
	linux-unionfs@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8 2/9] ovl: expand fsync mount options
Message-ID: <20261219-zeltlager-distanz-aussicht-d0de8d1354ae@brauner>
References: <20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io>
 <20261211-b4-ovl-containerized-sync-v8-2-38df60ef4bec@bacik.io>
 <ayTp19lVds3Ih1lF@infradead.org>
 <1797586802.7e8df8ff7dcb51c0@bacik.io>
 <CAOQ4uxizP9yS=yitNphPYmWLO4VveRMO6rL3FcvQC5JMyk40Aw@mail.gmail.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAOQ4uxizP9yS=yitNphPYmWLO4VveRMO6rL3FcvQC5JMyk40Aw@mail.gmail.com>

On Fri, Dec 18, 2026 at 09:01:45PM +0100, Amir Goldstein wrote:
> On Fri, Dec 18, 2026 at 3:30 PM Josef Bacik <josef@bacik.io> wrote:
> >
> > On Fri, Dec 18, 2026 at 12:07:51AM -0800, Christoph Hellwig wrote:
> > > Leaving the knowlede of file system implementation details that can
> > > change to the users is a horrible interface.  At very least there
> > > should be a file_system_type flag that the auto behavior could be keyed
> > > off on.
> >
> 
> A file_system_type flag would be wrong for example f2fs with checkpoint=disable,
> whose ->sync_fs() persists nothing, so it needs to be an SB_I_ flag.
> 
> > Yeah, we had this conversation a while ago, and sort of ended up with a
> > "play stupid games, win stupid prizes" thing, since encoding "this
> > syncfs does this specific thing" felt kinda silly. But I'm happy to wire
> > that up and we can argue about that first, then come back to this.
> 
> Josef,
> 
> Your analysis of why ext4 nojournal is eligible vs. why ubifs
> is not eligible gives the direction for the name of this sb trait.
> Something like SB_I_SYNCFS_METADATA.
> 
> Anyway, if we go that route, which sounds wise, you can
> have one patch to add the opt-in flag and fs and let this
> patch use it for auto instead of the RENAME_WHITEOUT

I don't like that part of the series as I mentioned on an earlier
version.
