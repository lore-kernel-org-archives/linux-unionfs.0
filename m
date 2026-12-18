Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797581207;
	b=jFKQx/5s+G0yB73Q8ZCqKYqfZ82YvJ/D8EzF17x3r0e1AUW+AKXg0H0H3GuadQSOU3TF
	 HG2kc7zWwPNAKVJ7gmlpB1ORD88JX7G3eGG5xIf9O8w2WaxSXtmG0wRP95QNDmriFBkTb
	 gc9X1lkcATts6Yk8l1m2qCY1q3NUUzPMOPaDi7GDkqxzvOwYXUW8beDBn6jjexB/5yDS4
	 kK2W4y91tqM3L4Ch2bPpSgrhx1g0QnOcx4rGL8SnHAhoceY5o3Rsqglb7ot7WLcjUTn9J
	 Iy1Y8vdmBRQqGZy9k/vpDrwk4C0jGvVaVfWQP9SfJ+Npwk4l20V42F7t8TNaTtnO8GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581207;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=gshur7Bj2UnhMiwYvxBvC0nn7vhgwycl9V7BrDm0rgc=;
	b=c7N+ZovpH7uqturWgcEnTfftDQp+3m/83sY5oEzIYfFA8ZaaoJmB5T6LiuASNVagmmDN
	 OiSylR+EB4zkKzlDlYljw/2gYPI2vH4drkmLQExw7iY3B44MCTXbvu2k2HI1pnbqMeQSV
	 V3f+RwPn4/6zoAEy3QXLMDLVSPn6nCbFLra25xvk5TL2ErbuupAVQtBKmuUy+ZxessZpN
	 XedhjpAR55Y7g/+4fIICGinRQ0lbFGech53tpSiw80h3FfnM8IUgvh/ysYI/y23OpgqNh
	 lm5p73fWcfMIHYqCCuI3tYnZniSGASokJkqdjdcEOhrICU0cZbKwDNq1EvopdTLHNOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gEH5ZqDI;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CAA5606A684;
	Fri, 18 Dec 2026 08:06:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CAA5606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gEH5ZqDI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=gshur7Bj2UnhMiwYvxBvC0nn7vhgwycl9V7BrDm0rgc=; b=gEH5ZqDIN/B26wVmYxbsokPpKg
	AeYkzLO6asyVQsEws13a/AsXf2jqn6U1mK0J63G01CBfw6uLADepzhVKulUT6qO89GXD4vC6bE6/z
	sdUuKV7GTlDPbhI/g6hThLilswCxG7Ta4mRUANdEsXnSdQa1RuXgKYyV6suJmKgc4DNTSOASNq41B
	fqytNYrfJYNRCE7H5S2UH2Vso0G9DWtROv6L0fmb7vfsXmtzkAO8704H9565+9SSjCEGto8oAtv0R
	SYOEvnjWv8YzYItrjsNay1WcNCKsnhD/YsQ8GhK5FVA3gOkr3pvkBQQGDUfPeWvP1HvG9AP9fsSYA
	jy50FKrg==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSzA-00000001XXT-0nG9;
	Fri, 18 Dec 2026 08:06:40 +0000
Date: Fri, 18 Dec 2026 00:06:40 -0800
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
Subject: Re: [PATCH v8 4/9] fs: add sync_fs_and_bdev()
Message-ID: <ayTpkLeUIG_TBoZb@infradead.org>
References: <20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io>
 <20261211-b4-ovl-containerized-sync-v8-4-38df60ef4bec@bacik.io>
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
In-Reply-To: <20261211-b4-ovl-containerized-sync-v8-4-38df60ef4bec@bacik.io>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Thu, Dec 17, 2026 at 11:13:21AM -0500, Josef Bacik wrote:
> +{
> +	int ret;
> +
> +	if (sb->s_op->sync_fs) {
> +		ret = sb->s_op->sync_fs(sb, wait);
> +		if (ret)
> +			return ret;
> +	}
> +	if (!wait)
> +		return sync_blockdev_nowait(sb->s_bdev);
> +	return sync_blockdev(sb->s_bdev);
> +}

I know it's a lot more work, but this would be so much cleaner if we'd
push the sync_blockdev into ->sync_fs..

> + */
> +int sync_fs_and_bdev(struct super_block *sb, bool wait)
> +{
> +	WARN_ON(!rwsem_is_locked(&sb->s_umount));
> +
> +	if (sb_rdonly_any(sb))
> +		return 0;
> +
> +	return __sync_fs_and_bdev(sb, wait);
> +}
> +EXPORT_SYMBOL_GPL(sync_fs_and_bdev);

And then we'd probably could avoid dealing with this helper.
While we're at it, shouldn't this also get a write count to the
sb vs just doing the racy readonly check if we'd want to get it
100% right?

