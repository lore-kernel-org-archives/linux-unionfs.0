Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929478;
	b=SV6o0uDAIXEWsTq4q6nsQZCCuyYx3iwoK2a3TLHqBnpsb3U6dl2cGtPErOnCNjGcSNyg
	 kmfj0s3JRsp1RNxvu2961+Nc4uoXweVk6BW+jfVDFigWa0S+jA2FctAHVpxTuB1ADxZCG
	 rBMCgbwaYPRQLT5gCWnoYdtHxUVAUzKc9nYT1sTleOCLtxJti6ajhApX+Gvp5DBQlWQxS
	 EKHs4Z1qfY2qZNv3qGFSEZQZRF1WzIUhxc3oS5223pTFNXnatfW6XwTiVY41cNKSbVIUL
	 v+rRyy9XQOSeLXKGttFfpm4NvrtmNcZ9KRXzoQF8t2gMUYIisHKccVw91gwepLX9RJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929478;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=AKXgM/g/eTwlQWQRKZ8FQ/Vz+cQjHkBr3Fik3UdxVEA=;
	b=Hmjwwm9ujzROnj766snRxRU3L9ogkSgU6xakfa92mj5xjq2nPwSzupM4AgYwEdL8yUhN
	 WohJ0AnA8GOfHkbM/VsJQL6PlvEV+Nap36ll27H+wkxUzvdqD+kf8j7alLptbx4+NhvYP
	 3yvJ6K004pifYzr3bqBczKFADhzirmFLVVVtOo44vUF5tw8F64vP2rX4RnDZ2Yzx/v3L3
	 Dk153GQuap0EDJfkgd8JOaPcdpUj+iz/hVWHixy4wrOOAkNVZ1lp8jQe52H9R+OLatP2a
	 Z7le2T7DHUIhettGOPHXm9oQmDx0OfDTq0+5e2lnNH11lYJIfaNnibJtJ0f/uBEOegQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b="cW8/dsQ2";
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E39C606A31A;
	Tue, 22 Dec 2026 08:51:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E39C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cW8/dsQ2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=AKXgM/g/eTwlQWQRKZ8FQ/Vz+cQjHkBr3Fik3UdxVEA=; b=cW8/dsQ2WKqOz7h38SvWZ0GUq6
	G5DWu75P30R2o6HIRuD8b6Xf4Ney1OVRpkdF9gF4Rpl88VfvEtnEPsiT1RVskBTKay7ksXD5P7+1T
	6sPBKq54+XkHtK4hn2O1ziSJmyeAUYjv1wWAVsjYnZVkDsqYWnkI2hjQpZ8OeqV+NuicYDbnySHAa
	/RxUcEfp8i6EeOvk6ZBTyMO/5zNtPaR+QAlplld5SbM2blCM2vwE6i788qEZPkXncmg4tXWk3y0p/
	hBlwbaL42rUF6/F6bnuSBRxaLHsonQhR41PFbJnNw373Poa6r0MKABxi4YLSWc8iwEjTNkqcvXbRm
	jIYcVYDA==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvaT-0000000A9Jv-3P2G;
	Tue, 22 Dec 2026 08:51:13 +0000
Date: Tue, 22 Dec 2026 00:51:13 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Jeff Layton <jlayton@kernel.org>, Chris Mason <mason@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	David Hildenbrand <david@kernel.org>, linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org, netdev@vger.kernel.org,
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>,
	fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
	virtualization@lists.linux.dev, linux-unionfs@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	bpf@vger.kernel.org, linux-mm@kvack.org,
	Jens Axboe <axboe@kernel.dk>, stable@vger.kernel.org,
	syzbot+1f49e6ed8370198296d4@syzkaller.appspotmail.com,
	Ahelenia =?utf-8?Q?Ziemia=C5=84ska?= <nabijaczleweli@nabijaczleweli.xyz>,
	Kir Kolyshkin <kolyshkin@gmail.com>,
	syzbot+002fb7b2d0bc53bf7e75@syzkaller.appspotmail.com,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>
Subject: Re: [PATCH RFC 00/83] pipe: don't sleep with the pipe locked
Message-ID: <ayo6Ae6-AHGdb2pY@infradead.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

My brain is not capable of reviewing 80-something series, but I took
a quick look at the rationale and the end result.

One thing that springs to mind is that the historic reason we require
a ->splice_write because the pipe_lock contraints were considered a
blocker due to lock ordering issues with file systems locks, and this
series fortunately removes this.

Based on that I did a quick review of non-iter_file_splice_write
->splice_write instances:

nullfs_file_splice_writend
splice_write_null (including the confusing splice_write_zero alias):

 - these are actually the same, and the only users of splice_from_pipe.
   They exist as a performance optimization to do slightly less work.
   Not sure if anyone actually cares about this work-avoidance, but
   if so the two implementations should probably be merged into
   splice_from_pipe and the result renamed to null_splice_write

port_fops_splice_write:

 - AFAICS this stopped being useful when page stealing went away.
   Just implementing ->write_iter for virtio_console would make a lot
   more sense

ntfs_file_splice_write (ntfs3):

 - this looks like it has always been bogus

gfs2_file_splice_write:

 - sets a write hint, and wants to implement ->splice_write for that,
   but no correctness issue

fuse_splice_write,
ovl_splice_write:

 - I think those were the locking order problems, and maybe not be
   required anymore

fuse_dev_splice_write:

 - no idea, but doesn't look like correctness

So with this it might be a good time to finally make
iter_file_splice_write the default fallback and drop all the
boilerplate.

