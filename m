Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720655;
	b=L2eddUOpcFVv3OePko4XJp9PX+8aR/8VqNqe048lD1+GvimTN+TO58PqP9WvC5s8TzhK
	 aXMEPEm7QUkEhnsJx7W0dhQQ7cDTKt4Rz+Yt3OPh/yLRLo7XEmezYNxnpE1zxpe+M4EBw
	 IoxUz/Os422ihDqS/m5ovtLlRAwaJ9b4OgXs/1e/E9iD4eeYBqY6tCkat7YBXuuZeSJ44
	 4DFLkKEcgrrT4q1KxA86bUznT9nXFvz0eCVl1p1YBWAlM9aJpSO4f+XJy1IwHZln86wxE
	 s2CZDUOEL35QcWCoufZNwMysFDUKiT0zUUtTvPJn5+b+NQbO+hTZal14ul1q8odYpHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720655;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=kkZ/ENoJushnZax5ilhcuf5auOk2hfnabfwN2dEfr1k=;
	b=0njJNlyOubJcu0HsyMbt8G+PaDgLQu6TMjRmqABU1TRKNBAbbkicGogMHFAdsoU50EtH
	 Ekf2kOg1V4aC5IbwDf5COg3ndYyNMQzbYX7dzVLC+IjnhnAtTz8HPMLUo4tH7nn6beYlp
	 mxGE/IE5BPpYj8nr1BGVrQya55usuwGPWo6PrIYd3TWZ1IWejioSFsihYUepOpansfX5t
	 I0v1kdHKu7hgPdMkNEyVKCjiczR+thz+ehspCOaymU7iRwbapZ8k51SD//hLXhXHG/EjP
	 xAhfXPPXT7oi1N/4tOaq5DyJf+YKoZtPjS1/uh9We4H703tN4vwR5ZBeyhk6bTGkeRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JGEcKUpY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64751606A32F;
	Sat, 19 Dec 2026 22:50:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JGEcKUpY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8898D1F000D9;
	Sat, 19 Dec 2026 22:50:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797720655;
	bh=kkZ/ENoJushnZax5ilhcuf5auOk2hfnabfwN2dEfr1k=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=JGEcKUpY9fxwVE1hi8qh13n3zRYcJUYHXXFXZPHQ3Krbjoe0M1mQS2gxhmj+q6y6+
	 M1kSaRp79smq1tG0tEiPPIBZrZwdNZYQY+FrTGy14t57m97Auob1J3XPUAJ4oM3mgf
	 JEwW0JK5Rbxs9qe2ynyqS34V4rH3skdRna1sLzlIlika8aOKJhHu0fQp4F6nYuwhtC
	 CSbfa/oraWIOG5u6rHzKJIce/aa99WKA5OZPqFDQCnbOK0Ker+a0+DXWISretf7h/z
	 s63hxMO2LthdLVgAOCRfXbBm5kwTC9GEkgIeLa1qnnx6APDJryUB+AIzCunFm3x1ZY
	 6UyHFKiwsLaSQ==
From: Christian Brauner <brauner@kernel.org>
To: Miklos Szeredi <miklos@szeredi.hu>, Amir Goldstein <amir73il@gmail.com>, 
 Josef Bacik <josef@bacik.io>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 Christoph Hellwig <hch@infradead.org>, Chris Mason <mason@kernel.org>, 
 Chengguang Xu <cgxu519@mykernel.net>, 
 OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>, linux-unionfs@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261211-b4-ovl-containerized-sync-v8-1-38df60ef4bec@bacik.io>
References: <20261211-b4-ovl-containerized-sync-v8-1-38df60ef4bec@bacik.io>
Subject: Re: (subset) [PATCH v8 1/9] ovl: fail syncfs() if an error made
 upper fs read-only
Message-Id: <20261219-benachbarten-handhaben-bedingen-db06f52e5aa6@brauner>
Date: Sat, 19 Dec 2026 23:50:50 +0100
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-61706

On Thu, 17 Dec 2026 11:13:15 -0500, Josef Bacik wrote:
> syncfs() on an overlay returns 0 without writing anything once an error has
> made the upper filesystem read-only.  With an ext4 upper, dirty data and a
> write to trigger_fs_error, syncfs() returns:
> 
>                     on ext4    on the overlay
>     v7.4-rc1        EROFS      EROFS
>     now             EROFS      0
> 
> [...]

Applied to the vfs.fixes branch of the vfs/vfs.git tree.
Patches in the vfs.fixes branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs.fixes

[1/9] ovl: fail syncfs() if an error made upper fs read-only
      https://git.kernel.org/vfs/vfs/c/0980b82cf05c

