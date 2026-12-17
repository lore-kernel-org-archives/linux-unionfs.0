Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529865;
	b=ZjCckcg3wF5bbwKwUFHwt/60/AmEv3/zveddbVFv2/qznqMUpd/Mn3u2wgriZU2MEmT7
	 w97UuPKlqFQsEaE/v7k1Su/U/ZubyYMrVRrrNteuYV+wXlBO+cHtBknNjYjAVLL3jjtxd
	 qQVVJJB2c1xhsBxmop8L/p8McVcMtRBLPG8CI+vN1PNhgkDKs0k4Nb+WykOL8tEhZa7Nn
	 Fp0fjRb6LVAkPD6A0C6Up8mPIO4WtT0ncRB7MWlSeEBBUaptS+xhU/5XOI4momtnIwnfp
	 6CWiei1WZxJY/Ye7scS/NxF/tBt0xDMd0EoSVNMXFfnDTSJN2BtOwrgVLxfLrZCGqIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Tkgu0Qf0Yeb3FqzdOkEkLB7V8ATPQxqRWtTTC0PSXlY=;
	b=ybac3tTm1JuZBaXLlQKbvsQaQaCSs41cyb5MviWC4vPkhXHv2ae5L+jQjG0BXiIaDNbQ
	 oJH4tzelL66Zh6WxqTTlbnlKJ1kqnXa1mY1urYrm3X5OCKTehP52yR/Mb/7dPRCFdNuul
	 XMfTzUvjN6saT+bBLk3nih/m2OKnrqIUWncQ4OWMLxPzHWAh2EIISAjG33thO0yiuulUB
	 xKF5qdcbMQbTp5qwzRVQiZxlSHGq4OK3bY7EBLtbefaoVJdc/qaJntoycUmPvFA/CPVp+
	 UMVCF2kD5ZE8Mawl657MlqV1vT2bcnpMrnYCYu92reXaLEwtgT/0h5iDg7HIvUEBKAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="amQ6z/3u";
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DFA0606A323
	for <linux-unionfs@vger.kernel.org>; Thu, 17 Dec 2026 17:51:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DFA0606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=amQ6z/3u
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso748949f8f.0
        for <linux-unionfs@vger.kernel.org>; Thu, 17 Dec 2026 09:51:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797529863; x=1798134663; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Tkgu0Qf0Yeb3FqzdOkEkLB7V8ATPQxqRWtTTC0PSXlY=;
        b=amQ6z/3uwO90dnQc3N+Us8KaAdWOgQm3UWfKBV2wXKMH5+LAk4i/N4GGvJwHRaxXqW
         Db/fHt8bQvDq848AoIHbAhUhAURdaiaCqCdTiS19rpE+BzTNFQchdWHORtJZSJqvENfN
         zuwLyzTxSEXf2aaVMnPVsVO95ojHTbAtcnl/xj9KfBCRkiXe3q7wEFWQn1G3SbNAe4xB
         q6zVd0Oc1rizoe1HlaaugvSn4H67exxalVjaCsXvJKljBucHe3xYJGjb1hnYtPDXeP0o
         KmFG2ekt5Ww/DtZaEgxJCzEA7ijEaftCRWJmopWwuqbUlSZ3vsgDqR5s4jNzF3QoNgE7
         mX3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529863; x=1798134663;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tkgu0Qf0Yeb3FqzdOkEkLB7V8ATPQxqRWtTTC0PSXlY=;
        b=Xl7vDDLRnwlgsFrzSRKu0qcZyiD6dVrK2Bqz1E2JgkaKRREn+i1kW6C9BUtK9PZAt7
         gTvHbYFYGJCWeWEQO0HjY3aStm/CZINqF6b6buUuAFFDW3sbOBOyZUtXLTrNj1bemEav
         L2LmGKJYDVDx4c3WTuNpIyXy1CYvznIBbPeIXkdqGNsR7lcqzqvpoE5Ctmqo+Wn9Tetm
         K1n4aEmcdKt26U514g+Oa3zzv+7hgiA6AcBOycW+dTgIKaWC6tK2gNHF8YojDmqNu1Cz
         hAQ16ROFr496k+KkegYhw4qLgPcsqeOyivhzT+l4StOenGKrmRogZ+Ms1nXXcaz09ir3
         iJGw==
X-Forwarded-Encrypted: i=1; AL+hErHxvd/dPRAKtoMcd2RGBDmIZm0O323xsFjRNUNEoRXHZWTUR6QTvxrj/tgKEGM3K/h8yeDp2/r0i0iefxOP@vger.kernel.org
X-Gm-Message-State: AB4q+uHbwwwOC5JdB9UR4lZaHAUwHfycW5/vcvZolvd1qvLDD0HjiI4H
	bY6o0O/hDfei1G6ivg9E1DitLHIVUImKWYXcs/FsN/OinUcKEIYnQtRjLuVf1vCVRtg=
X-Gm-Gg: AZFdTZeRVnNGzEDH6mQP+mdVfTt4YtSo2oMtw0bKVkpBXPcWOW2qITMql/ZnFXsSRzM
	PyTdS+Y9djidNanaqEj3tw2Dup1zaA7uB+g27nMpn2/yapLdpD/YqB+L3EXbQxsc9jVfOnAhF6S
	1gkdW2uaSpedtEeFmZ5O2KdRv3hLNXgDVlC8o9IBM520XRxlQDvpvyEImdBVOuuWntEQlJf77xx
	rCC0ESG12F92KtaJ5BNlzj1pLmol2bTLIi30czuVGp0wSWj3WvROkLObvilHm+uoquCUMOJ2+kj
	hCu/QjpqtgU87m2jccAXxYTnA3CzPpANFz3yTZwXZ1eV6WKmsrxXb2xa/93Q1cr/THBSOhrHwIY
	3D0bJRm+EazSDaD4ID3leI0IWWIvBWjyMxKK7Hx4z9QY3+kzhv0cGapCPuZdmM2BIizJ0xuKOOo
	wfsSx+KQ74vAvxAZqAKD9kMF27tfG878Cwz7Pau7lMoELDKiyJpNZB33XPz1ZjkO7Zycsbq1MUc
	F45b7qE+TZPv6EMJ/rYyhvSV7QTBvVhocSQ3g6AuGk1uyuLLMzqbJU+PrE9FwlDXNfNT5+SQ8Nw
	xO3302U/P/XF7mMJmjTSwpP265EYR8VdY22sxpDW4Jd9s46zHi8d8oOMPP827O2B+D/RCNMJ3Z3
	jw4ucuDehDnmyjbv5P8YOyBRHBhxy6i0iFg==
X-Received: by 2002:a05:6000:22c6:b0:4a6:e1ed:771 with SMTP id ffacd0b85a97d-4ec1d5ac680mr4479069f8f.34.1797529862751;
        Thu, 17 Dec 2026 09:51:02 -0800 (PST)
Received: from localhost (178-84-201-199.dynamic.upc.nl. [178.84.201.199])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb41f07ccdsm9621199f8f.3.2026.12.17.09.51.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:51:02 -0800 (PST)
Date: Thu, 17 Dec 2026 18:51:00 +0100
From: Amir Goldstein <amir73il@gmail.com>
To: Josef Bacik <josef@bacik.io>, Christian Brauner <brauner@kernel.org>
Cc: Miklos Szeredi <miklos@szeredi.hu>,
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>,
	Christoph Hellwig <hch@infradead.org>,
	Chris Mason <mason@kernel.org>,
	Chengguang Xu <cgxu519@mykernel.net>,
	OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>,
	linux-unionfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8 1/9] ovl: fail syncfs() if an error made upper fs
 read-only
Message-ID: <ayQhBOP-jIU_fgCz@gmail.com>
References: <20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io>
 <20261211-b4-ovl-containerized-sync-v8-1-38df60ef4bec@bacik.io>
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
In-Reply-To: <20261211-b4-ovl-containerized-sync-v8-1-38df60ef4bec@bacik.io>

On Thu, Dec 17, 2026 at 11:13:15AM -0500, Josef Bacik wrote:
> syncfs() on an overlay returns 0 without writing anything once an error has
> made the upper filesystem read-only.  With an ext4 upper, dirty data and a
> write to trigger_fs_error, syncfs() returns:
> 
>                     on ext4    on the overlay
>     v7.4-rc1        EROFS      EROFS
>     now             EROFS      0
> 
> In the generic emergency read-only state, which ext4 uses since commit
> 0f366307f44b ("ext4: use the generic emergency read-only state"),
> sync_filesystem() returns 0 instead of calling ->sync_fs().  syncfs() turns
> that into EROFS, but only checks the superblock that it was called on.
> 
> Fix by making the same check on the upper superblock in ovl_sync_fs(),
> which still lets a read-only remount of the overlay succeed.
> 
> Fixes: 0f366307f44b ("ext4: use the generic emergency read-only state")
> Signed-off-by: Josef Bacik <josef@bacik.io>

This is not specific to ext4.
Both the early return in sync_filesystem() and the EROFS check in
syncfs(2) come from commit 1e05d7077d1e ("fs: add a generic emergency
read-only state"), and the overlay misses that EROFS with any upper fs
that calls sb_set_emergency_ro() (btrfs, ext2, ubifs, ...).
ext4 is just the one whose own ->sync_fs() used to return EROFS before.

So I think it should be:

Fixes: 1e05d7077d1e ("fs: add a generic emergency read-only state")

Christian,

both commits are only in vfs-7.5.super, so maybe take this as a fix
for that branch, independent of the rest of the series?

Thanks,
Amir.

> ---
>  fs/overlayfs/super.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/fs/overlayfs/super.c b/fs/overlayfs/super.c
> index 7268391894c29..1a5efb2d07800 100644
> --- a/fs/overlayfs/super.c
> +++ b/fs/overlayfs/super.c
> @@ -286,6 +286,10 @@ static int ovl_sync_fs(struct super_block *sb, int wait)
>  	ret = sync_filesystem(upper_sb);
>  	up_read(&upper_sb->s_umount);
>  
> +	/* syncfs(2) only checks the superblock of the overlay for this */
> +	if (!ret && sb_emergency_ro(upper_sb))
> +		ret = -EROFS;
> +

Style wise, it would be nice to keep this before up_read()
for line by line parity with the syncfs() syscall code
which ovl_sync_fs() mimics.

Otherwise:

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

Thanks,
Amir.
