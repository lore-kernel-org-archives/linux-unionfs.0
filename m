Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635152;
	b=xU8tAT0jHHitBv/H335jDf2kRvHOUHMZJtEgfT/gqtwQgZo/CVSsHjgI+pypPIcEUHgK
	 0LtrUcZcdmvAPWhErfIkb+LLOC/syVKarWFWbawjgah6gOZ+udp3JMeC0AL5t2em+wYhX
	 G4hIXNOhgSzVY7hJY6OlBp+o3LCUgjGLCzXxwgpbvUBID4aJIRelxtpDPv/JKiRQexZNW
	 zOFO4T6uGMhjRsOkqv9Z1kVbPZ4ZdRF2Oyc/S8Nt4zDylR/IODUZ+wMcX4jExpmnEG10y
	 2JQFZjVW8fbpdHRZ08+UZUPPT6KKKrtz714B4dhA39J34Uj5E3g9ISUf4BKROV9r0Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635152;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=3v7wHDNIAtzG3229OTIZQuGOf4CEhloP6z3L4aEu9yU=;
	b=h6BlEBq7rH0DMgXBlW78UZDUm9Pk73E1wp3Ileg4VkOnIFCTGjekq4hUztfrLHclnNJS
	 HwDxDvSARwErtqGSNU+DmErp94HFWNa0NVkOccJp6b3TsLZHeJuKU9ixdAAgwIqj6cuvs
	 xGbFcuvYPMoIbArmt8RYlCAZ0Q1zCp00LfTy7YxC5gw67az+Y6E1cTfUvHQZ19RYeDgpd
	 gJVGwZFI4KsOdBfkKdgU++UbPB7HD2UicU0DbOqP4BlCR2PnT5b0Ovtc6+aeEaQqsNF8h
	 YxZRaYVPjSG9iU9yqfn3Ms+iviHNRBMJt5N3EK1TKdAUfh8cJnYuZcMhl7k79yTWO7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RoFqlHEA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68DEA606A31F;
	Mon,  7 Dec 2026 09:19:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RoFqlHEA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04ADB1F0093B;
	Mon,  7 Dec 2026 09:19:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796635151;
	bh=3v7wHDNIAtzG3229OTIZQuGOf4CEhloP6z3L4aEu9yU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=RoFqlHEAdNuNBUIWOKvXQRIjI7QE/mQ2O33j/3TjI3inw+9jEN3IQG8TtyiWHUgTf
	 BVPgOJdij2A31jiDXIwhwEy6lkRI5ZJWznRWIcofTdlq70cCp6libFVQPc6lr90INa
	 W0Qqjjn9KpFaWTHVNxHY2p28EOARarSjyZA7+857NFzqG6F6jLDGCFgfILKReIKsJo
	 BlCkVZhCbSHtio/LBXjCqNtFH9qaaccQwI40eGbYn+iMaYqDEPWqzdObhOsfPBQlM1
	 afszn2Q7ViDCYoraw888ECWOHmFGkVLn1fxAT1Zjb92RFw+oYuVt5jMZMg97nxHT1Y
	 8xG3hjC41AAIA==
From: Christian Brauner <brauner@kernel.org>
To: Miklos Szeredi <miklos@szeredi.hu>, Amir Goldstein <amir73il@gmail.com>, 
 Song Yan <imeoer@gmail.com>
Cc: linux-unionfs@vger.kernel.org, fuse-devel@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261205-b4-ovl-disconnected-revalidate-v2-1-29c6dbd484c6@gmail.com>
References: <20261205-b4-ovl-disconnected-revalidate-v2-1-29c6dbd484c6@gmail.com>
Subject: Re: [PATCH v2] ovl: do not revalidate disconnected real dentries
Message-Id: <20261207-ortszeit-suppen-biobauer-b7df9b14cba4@brauner>
Date: Mon, 07 Dec 2026 10:19:07 +0100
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
X-Mailer: b4 0.17-dev-79e7b

On Sat, 05 Dec 2026 07:14:28 +0800, Song Yan wrote:
> When looking up a copied-up non-directory file with a lower origin
> after dcache eviction (e.g. drop_caches=2), ovl_lookup() decodes
> trusted.overlay.origin via exportfs_decode_fh() -> d_obtain_alias() and
> stores the resulting disconnected dentry (d_parent == d, d_name == "/")
> in oe->lowerstack[0].dentry.
> 
> On the next cached lookup, ovl_revalidate_real() invokes
> d->d_op->d_revalidate(dir, &n.name, d, flags) on that disconnected
> dentry, passing d's own non-directory inode as dir and "/" as name.
> VFS never calls ->d_revalidate() on IS_ROOT() dentries, and on a FUSE
> lowerdir this fails persistently with -ESTALE: since v7.1 (commits
> 2396356a945b and 5a6baf204610) the d_obtain_alias() dentry has epoch 0
> while fc->epoch starts at 1, so fuse_dentry_revalidate() returns 0
> immediately; on older kernels fuse_get_dentry() invalidates the entry
> timeout and fuse_dentry_revalidate() sends FUSE_LOOKUP(file_ino, "/"),
> which fails with -ENOTDIR.  Because ovl_revalidate_real() turns 0 into
> -ESTALE without dropping the overlay dentry, subsequent accesses keep
> failing until the overlay dentry is evicted.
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

[1/1] ovl: do not revalidate disconnected real dentries
      https://git.kernel.org/vfs/vfs/c/c2531939d5b9

