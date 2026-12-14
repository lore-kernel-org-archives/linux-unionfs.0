Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259508;
	b=uLctbtN6KHiY1AbZ04DeYcZgjYZkUaVFSIgfNTp/SpLuCp4OmZlGWHhrD53wsWFFNreA
	 MRg94kdVgA8YLkS5pigWyFizhhpQHARXW7iIDEx3lJwFVCHuOQsbhHsxhyTl4zw1aotOD
	 H7tzLYSvdmmv9btdkYlejUNHpb90CJvEmGy2i7qX6s6epnubOO4yWftgZUZpNsEilZe1p
	 kU18fcAvrbL4E1310ulbYySyALTUOTpnJ5WNwMu4wlC76/eym67qLOSe19dEGdbnl/CA2
	 eJiph4p1M5n9PD9++So//OyDAu+mXhbpfswXQJ9LiWhE2ikDW38w95G3gn1Vd6iz7Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259508;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=7AosdoYQsKV/U5AL2xF4nqyKid3Ki0mJndS9qUnPiJo=;
	b=12UeEe24aWLf5U3PJebUpwRka6RhUY03z7ddEq2OfVyC4kgkmgv1A7JcqDgpFsINbACo
	 Glq5tWDUf4zV2HTawKHHZzN40SBmYgGYEDuskFwesuAUwewPwuHZvsIk2dpBdXEHwzu68
	 QlplQkduHAalVrL1dEuSzfn7vieE0heDO9FYXUNgjv68QD/oiCGDCaqh6dwgytFCiTTyj
	 IPOGEC6TIpJFQ+GbRQE5QIn2FdD7Q3VbzUI7JnKWw1dR6S1tNRMHVmOo30ZB1hXK3fAqM
	 M8FmgKGYNqXf43yWPPH3xPIAkJfkLaZCGuchXl5S/cPPqv3OQnoD2+Q2XCifVeGs+FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g1GLE5wY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EDFE606A32D;
	Mon, 14 Dec 2026 14:45:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g1GLE5wY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBF8A1F01568;
	Mon, 14 Dec 2026 14:45:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797259508;
	bh=7AosdoYQsKV/U5AL2xF4nqyKid3Ki0mJndS9qUnPiJo=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=g1GLE5wYrvPEpDM/6BPnzEpFh8O1u3JopbAZ6yHzg4hfDdTQQmEOR/7HJMKv7hgGK
	 NZZSz1eGGH8llFoW3MRR26WBcCMHQq0PFfdg6u1drGnMgaZRyyTQVrqkGBiy0IqwRX
	 Etf5I/TNlReolPUzkxVFF9SAboqE5NF2zU/sf0RqkaGxOLN+FjdJwLEZc2ZtYT7Q98
	 b7pcI/r5MLsnB6JcDSaoyqqAUADuwsrghvv5wmtbyvGGw0Wrrr8mmS/fMY4uKGLwlA
	 +XQtX2iQTJa9CGkygAtgke8gq+0rZGGQ62YSmHcoV2wnGr9cnJgbAKsiVgSxEKVH/7
	 KhN/e0mOWBx7w==
From: Christian Brauner <brauner@kernel.org>
To: Amir Goldstein <amir73il@gmail.com>
Cc: Miklos Szeredi <miklos@szeredi.hu>, linux-unionfs@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261214125400.2751010-1-amir73il@gmail.com>
References: <20261214125400.2751010-1-amir73il@gmail.com>
Subject: Re: [PATCH] ovl: do not report atomic write limits in statx
Message-Id: <20261214-flaggen-hackbeil-dahin-3983208875a5@brauner>
Date: Mon, 14 Dec 2026 15:45:04 +0100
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

On Mon, 14 Dec 2026 13:54:00 +0100, Amir Goldstein wrote:
> ovl_getattr() returns the statx of the real file, including the atomic
> write limits and STATX_ATTR_WRITE_ATOMIC.  But overlayfs files do not
> set FMODE_CAN_ATOMIC_WRITE, so a write with RWF_ATOMIC to an overlayfs
> file fails with EOPNOTSUPP.
> 
> fsx enables atomic writes when statx reports atomic write limits, so
> generic/091, generic/263 and generic/760 fail on overlayfs over xfs
> with "dowrite: write: Operation not supported".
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

[1/1] ovl: do not report atomic write limits in statx
      https://git.kernel.org/vfs/vfs/c/f007541641ac

