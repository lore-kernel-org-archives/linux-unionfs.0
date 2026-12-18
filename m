Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797581273;
	b=IRXP5Br5KlZObEpAcLH0cim9cQZ57oElgK5yd8BDjRI3g+loyGqbeJrUhNGgPUAV277q
	 r7P6H/A3Vdcaz348AROhF19YUihlBalGUp5FiCGaY9s/QGF6c1eEMMmNbZMvEawkktXLF
	 qH224pVLyFuOz3U29Zuh4yWIJKF7bms1AQagIuAOb7kjSqVvO3HMNvPrPz3n7c6b/W0Ps
	 zP0gjPM9OK6tRdNPYv4Mk7DzUgLesOiZM3klPeDdm7tIGgoyaJAVRrEY6BBoaS+IDqbi6
	 dclgU1G8JQIcAplYXTkbrJ9PkiLvzIjFp1DtnV5QmQbupttPrInk3KIo0W7YTbetIbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581273;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=gjKv6OJTZy+J5SPzuPklQ0Skg6/mwxfwSUXJozYemRg=;
	b=FjWxBMkHlXlsyw5JF0qujTHPv/0DHEIRjGvHuNI/C3N7zWpMV3+4X7D0SkY3tD/bN/vv
	 E7O6U7fb00OKMPmxiSgWwdaGps8B+zUYkZIhdX9ftQW7ZM1zs5Pm6IzA92ePEL3N2vXlO
	 S/ve5eyODENS05QljdJuLnSAadK1HNnSlU30SEoblNy47b6kO8gl5tC/zXG6in2+/A7ih
	 mdmf0ejRfE0U9L8jOkYqsrnrDSGqRSvSNv+mjfvFFsTP4oJaTlUXh/KiANN/5PHCToT/l
	 LsyE5aWetlLi/yJXOYKa77qwL+jtHIHecap7fGIrl/KZSiWEWJbFogyx9gZGLHV2D8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ma40BUC3;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C994606A32D;
	Fri, 18 Dec 2026 08:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C994606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ma40BUC3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=gjKv6OJTZy+J5SPzuPklQ0Skg6/mwxfwSUXJozYemRg=; b=ma40BUC3bn8y26U5jQiNCTQ/z/
	VplSbpukReLDJAsOSHvBXouczfZSeUvDGyUUW0tNBZ0H8eEVtYI/6O7vtG3ByDmwht2BW8VE4hc7S
	rcBKy52PjEmJfx1NAV+wg0UA3yzwp9B6KSLaqNhNHTQIm07yW412EUyb+AQIrNB7bGgjAMU02dTqp
	B9nkiTq1lKJ3zJnFT6B05tNFSJyyQPOF5nl5tGRM56blcV0gXInA8T49uZHOlhdctyyfY/IGQOT67
	WaipdtPvkXCLFzd2LOfeBepQRxxxcHURMxDdf4fvg7fkoSA7avBeB5OOkoConqoxR4PYxojtxf/lf
	rkmAIqgg==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeT0J-00000001Xo4-220A;
	Fri, 18 Dec 2026 08:07:51 +0000
Date: Fri, 18 Dec 2026 00:07:51 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Josef Bacik <josef@bacik.io>
Cc: Miklos Szeredi <miklos@szeredi.hu>, Amir Goldstein <amir73il@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>,
	Christoph Hellwig <hch@infradead.org>,
	Chris Mason <mason@kernel.org>,
	Chengguang Xu <cgxu519@mykernel.net>,
	OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>,
	linux-unionfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8 2/9] ovl: expand fsync mount options
Message-ID: <ayTp19lVds3Ih1lF@infradead.org>
References: <20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io>
 <20261211-b4-ovl-containerized-sync-v8-2-38df60ef4bec@bacik.io>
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
In-Reply-To: <20261211-b4-ovl-containerized-sync-v8-2-38df60ef4bec@bacik.io>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Thu, Dec 17, 2026 at 11:13:17AM -0500, Josef Bacik wrote:
> From: Amir Goldstein <amir73il@gmail.com>
> 
> The fsync mount option currently accepts three values:
> "volatile", "strict" and "auto".
> 
> All other "enum" mount options have "on" and "off" values and this is
> used by the generic _check_overlay_feature helper in fstests to probe
> for support for enabling overlayfs features.
> 
> This commit adds support for values "on", "off" and "relaxed" and makes
> the value of "auto" depend on a kconfig/module option fsync_auto.
> 
> The value of "off" behaves almost the same as "volatile", not
> persisting changes to upper layer, but it does not create the directory
> "$workdir/work/incompat/volatile", which prevents a mount cycle of a
> volatile overlayfs. Some users requested to opt-out of this guard rail.
> 
> With upperdir on tmpfs, overlayfs now falls back to "fsync=off", because
> the other fsync modes are futile on tmpfs.
> 
> The new value "relaxed" is a preparation for not syncing the entire
> upper fs on syncfs(2) and unmount and instead tracking and syncing only
> the upper inodes modified by this overlayfs.
> 
> The value of "on" is the traditional overlayfs behavior and it behaves
> the same as the current value "auto", releasing the value of "auto" to
> differ by the kconfig/module option fsync_auto.
> 
> By default, with kconfig/module option fsync_auto=Y, the meaning of the
> value "auto" is that filesystems that support RENAME_WHITEOUT default to
> "relaxed" and filesystems that do not support RENAME_WHITEOUT default to
> the traditional "fsync=on".
> 
> Signed-off-by: Amir Goldstein <amir73il@gmail.com>
> Signed-off-by: Josef Bacik <josef@bacik.io>
> ---
>  Documentation/filesystems/overlayfs.rst | 36 +++++++++++++++++++++----
>  fs/overlayfs/Kconfig                    | 21 +++++++++++++++
>  fs/overlayfs/overlayfs.h                | 24 ++++++++++++++---
>  fs/overlayfs/params.c                   | 18 ++++++++++---
>  fs/overlayfs/params.h                   |  2 ++
>  fs/overlayfs/super.c                    | 22 +++++++++++++--
>  6 files changed, 109 insertions(+), 14 deletions(-)
> 
> diff --git a/Documentation/filesystems/overlayfs.rst b/Documentation/filesystems/overlayfs.rst
> index 235dc06c83a3c..00ad301a1addd 100644
> --- a/Documentation/filesystems/overlayfs.rst
> +++ b/Documentation/filesystems/overlayfs.rst
> @@ -836,27 +836,53 @@ The fsync during copy up only guarantees that if a copy up is observed
>  after a crash, the observed data is not zeroes or intermediate values
>  from the copy up staging area.
>  
> +Traditionally, syncfs(2) and unmount of an overlay sync the entire upper
> +filesystem, including the dirty data of other overlays that share it.
> +Overlayfs can be told to only write back the files that were modified
> +through the overlay, and then ask the upper filesystem to commit its
> +metadata.
> +
>  On traditional local filesystems with a single journal (e.g. ext4, xfs),
>  fsync on a file also persists the parent directory changes, because they
>  are usually modified in the same transaction, so metadata durability during
> -data copy up effectively comes for free.  Overlayfs further limits risk by
> -disallowing network filesystems as upper layer.
> +data copy up and the persistence of other upper changes such as whiteouts
> +effectively come for free.  Other filesystems (e.g. ubifs) require an explicit
> +fsync(2) on the copied up files and directories to persist their metadata.
>  
>  Overlayfs can be tuned to prefer performance or durability when storing
>  to the underlying upper layer.  This is controlled by the "fsync" mount
>  option, which supports these values:

Leaving the knowlede of file system implementation details that can
change to the users is a horrible interface.  At very least there
should be a file_system_type flag that the auto behavior could be keyed
off on.

