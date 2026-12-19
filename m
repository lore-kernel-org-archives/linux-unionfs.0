Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720618;
	b=Kt0+P2llAfv8vGx0taRScz5DKFqmJAYdJkq4JGqTv9AkVPuPbAS1ORyQKaPYiihnj3Qd
	 woD19GcbAHzKV/mbZrc9Apnd5jEs9Tz2oebn5GwqCWuJ2Vp+RzDlGDbO2yJgu4TZXtDv7
	 lrMpMr7c57zrHhHTsWCTGU/FQDYRAFu36msFI3c43CLVVGnwUC0+dU/rDSrGgpKWsqZ7X
	 TE8cM12V5zXQwaxNVedRHvBX/a6vRH9GrhJFdTHlL1BuRX88vJMC0wYozRVp+c4NknCMF
	 IzahxtsLQPYLRwIYSCFIJfLAV0LVCfe0UF7hPmw3+1Fg/yC+PC0VdKwH0cU/oO2lh2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720618;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=USbPV7J33KwXZDJm6rm2gnPksWjZRV4SeAu+MhQo10E=;
	b=a6MEgoWkn2PnCdtluaYTNI8ITCThC+2lnLoS0eqL6cTxO3TAn7O9J4UL2XzMdUNOFP5Z
	 KJgc3uC4x2pIu3cs46b0cC16kOd/Rjv2WCt4d2bnkU6axlUoa5KTH5R1NsI8c0Q7WjB8c
	 VPQMH0m40XfqDUhdYdGOHzpRTvXejb5ucYTt6CrjqJe1eExIloGGMI7xYR1qFtEK2YfzN
	 sXORcomH0BqmzLcZXqu8SbwHqFnYqiN3bkXUc3Exl9n+7lzRwu0Tw3hpMw2KMjn7rdAUV
	 9zEyFU1UUxzZxntmHBpjLdIX6cMSQYvfxxHapkn/y12Xrj9fQx5GTN/Ru8ZF60zFbGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cpDzhEyp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B454606A332;
	Sat, 19 Dec 2026 22:50:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cpDzhEyp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD27C1F000D9;
	Sat, 19 Dec 2026 22:50:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797720618;
	bh=USbPV7J33KwXZDJm6rm2gnPksWjZRV4SeAu+MhQo10E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cpDzhEypIoKHjHec1z7312la4KFWlRRd4kHIpHa+ioBEixwwAli/G981ecV0kHiDS
	 fTIJiwH9A2JMV566y9+YkeVZ7VmzmYkIRAl2C3zXOSIiwFiSGOe07JVPTPPUMm7VLk
	 IQWU9VaQWQQ/q1d7iaWXhK2/m/JQb1kUTlx5YzuiOVCkM3gnOYgdBr9riXWre+bY1v
	 jYGd1CEBwUh7WVG8I7hxku8QGqvqC9PPFnbcg8aaI5F3REqZgpJ33MG5q/ZUaq/clg
	 Ku43zpCdr8tnPV+ApkUBjUUGehTilyiL0Atz5EG+z60+IpvpmP+fK55kMokUzpTIWL
	 GOqpooA/ISPcA==
Date: Sat, 19 Dec 2026 23:50:13 +0100
From: Christian Brauner <brauner@kernel.org>
To: Amir Goldstein <amir73il@gmail.com>
Cc: Josef Bacik <josef@bacik.io>, Miklos Szeredi <miklos@szeredi.hu>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, Christoph Hellwig <hch@infradead.org>, 
	Chris Mason <mason@kernel.org>, Chengguang Xu <cgxu519@mykernel.net>, 
	OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>, linux-unionfs@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8 1/9] ovl: fail syncfs() if an error made upper fs
 read-only
Message-ID: <20261219-eichenbaum-gewand-wortkarg-231e68c13f70@brauner>
References: <20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io>
 <20261211-b4-ovl-containerized-sync-v8-1-38df60ef4bec@bacik.io>
 <ayQhBOP-jIU_fgCz@gmail.com>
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
In-Reply-To: <ayQhBOP-jIU_fgCz@gmail.com>

On Thu, Dec 17, 2026 at 06:51:00PM +0100, Amir Goldstein wrote:
> On Thu, Dec 17, 2026 at 11:13:15AM -0500, Josef Bacik wrote:
> > syncfs() on an overlay returns 0 without writing anything once an error has
> > made the upper filesystem read-only.  With an ext4 upper, dirty data and a
> > write to trigger_fs_error, syncfs() returns:
> > 
> >                     on ext4    on the overlay
> >     v7.4-rc1        EROFS      EROFS
> >     now             EROFS      0
> > 
> > In the generic emergency read-only state, which ext4 uses since commit
> > 0f366307f44b ("ext4: use the generic emergency read-only state"),
> > sync_filesystem() returns 0 instead of calling ->sync_fs().  syncfs() turns
> > that into EROFS, but only checks the superblock that it was called on.
> > 
> > Fix by making the same check on the upper superblock in ovl_sync_fs(),
> > which still lets a read-only remount of the overlay succeed.
> > 
> > Fixes: 0f366307f44b ("ext4: use the generic emergency read-only state")
> > Signed-off-by: Josef Bacik <josef@bacik.io>
> 
> This is not specific to ext4.
> Both the early return in sync_filesystem() and the EROFS check in
> syncfs(2) come from commit 1e05d7077d1e ("fs: add a generic emergency
> read-only state"), and the overlay misses that EROFS with any upper fs
> that calls sb_set_emergency_ro() (btrfs, ext2, ubifs, ...).
> ext4 is just the one whose own ->sync_fs() used to return EROFS before.
> 
> So I think it should be:
> 
> Fixes: 1e05d7077d1e ("fs: add a generic emergency read-only state")
> 
> Christian,
> 
> both commits are only in vfs-7.5.super, so maybe take this as a fix
> for that branch, independent of the rest of the series?

I'll put it on vfs.fixes but I'll route that after the prs for 7.5 land.
