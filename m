Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796121464;
	b=3Oi7jbSrHOPonxeKyot3DmvYLPZyWuaoMdp1Nbbclr3uqgyB+y9FeZCQHemJdXtC2gs7
	 wSxuSdp8BnrSo8Aki8HE1eeMQmchEUioe+Kt1aq+hRWpB3aJE3sTBolxn8ArUkf6tCVLE
	 Zu78C9qL4eRX0f3Ymp7lkmtjeWWk3KunHd644QJ9KYJ5B7NbV2N5Gmnhiu5Hgy1keSS0w
	 XXOB/BeY8Qi2pj/xC6+zJ5KW4TrrmW9ugre1P1wIKZh2Wpfd+jPl196f+Xodjvr+bDIwc
	 OEZauSx6qssHuTY1BN/f21kiOmq4VnNPZj6wTN1c9hUJG/c0ejMK3BRNpb0rK61qFFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121464;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=ZUBu1U7WNS/UHcHcg8JdJCyGY2jSX4tWepTFR7yDihM=;
	b=SfiheiWRhrkMN/+fcTYy5IwZ7nAZxoumpSiVeb4BLh6L5huObtrYWVF3+glyy+JPXKaq
	 wZSdn2ya+xYKIzpZonGqi/+87APE0P46CgHCHJEAFogEEvCBlbVRYwH4HIKqRKxN8L0Mw
	 fa/2AmpYE+F/Wl4igzbXkrrfbFW8q5iwZ6Qz4bFPRhPdm3vKEXTfndGPXSbLm42mY0b/f
	 1vu6r/RmXPqjZa2FaHY0SVDYkrS+/4uSmrM862uZqsD+POy83XgU5yBCyYCGgo/0PlorM
	 gav7CLaTNIZZbrgms2SXzlqywRGbRWg8DMTCfZs3+QiIjIjWYD614yO6Ev5RUZCM8KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PXPLokH7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C1B3606A31A;
	Tue,  1 Dec 2026 10:37:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PXPLokH7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4A081F00893;
	Tue,  1 Dec 2026 10:37:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796121463;
	bh=ZUBu1U7WNS/UHcHcg8JdJCyGY2jSX4tWepTFR7yDihM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=PXPLokH7DJh8fjJfZ9DD6gIY8GxdGN1GmKMXuG7JnnpmQLiLLHZ4B9M4PYuhiOtMN
	 UkAmZp/3p7AqgLV0grbsPMk3JO3S9qZTk7gDRzsdor0XFndnN6Q8HBnKGiGvafwU0a
	 KoOSv9sYz2OBn+Sag1xuLK8IBd/r/2hO1gdAl3JRIL4ZaqGPKQ3OacvGnpQwYA6xol
	 PE48qReff2se+sLSAmHVtJUhw8SCvji6wMXDPefkAEjmUDe/2kvjxy6oCOqJhyrONd
	 NyauxLal4fHt0u5F9lMVl1B9uEwv8fYQL0qLMEY6Do3tN6JGost3jeJlc2fX4dYCb+
	 Xl+OjqDmqPXbg==
From: Christian Brauner <brauner@kernel.org>
To: Amir Goldstein <amir73il@gmail.com>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
 Miklos Szeredi <miklos@szeredi.hu>, Chris Mason <mason@kernel.org>, 
 Christoph Hellwig <hch@lst.de>, Theodore Ts'o <tytso@mit.edu>, 
 Carlos Maiolino <cem@kernel.org>, linux-fsdevel@vger.kernel.org, 
 linux-unionfs@vger.kernel.org, stable@vger.kernel.org, 
 Alexander Mikhalitsyn <alex@amutable.com>
In-Reply-To: <20261125055900.2077059-1-amir73il@gmail.com>
References: <20261125055900.2077059-1-amir73il@gmail.com>
Subject: Re: [PATCH v3] xattr: enforce the name and size limits for
 in-kernel callers
Message-Id: <20261201-artgenossen-parzelle-kleiden-a0023608a4e3@brauner>
Date: Tue, 01 Dec 2026 11:37:38 +0100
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
X-Mailer: b4 0.17-dev-04696

On Wed, 25 Nov 2026 06:59:00 +0100, Amir Goldstein wrote:
> The xattr system calls refuse an empty name, a name longer than
> XATTR_NAME_MAX and a value larger than XATTR_SIZE_MAX, but the VFS
> helpers do not. An in-kernel caller may pass a name or a size that it
> got from another filesystem, such as overlayfs copy up from a lower
> layer.
> 
> Check these limits before calling the xattr handler of the filesystem,
> and fail with the errors that the system calls return for them.
> 
> [...]

Applied to the vfs-7.5.misc branch of the vfs/vfs.git tree.
Patches in the vfs-7.5.misc branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs-7.5.misc

[1/1] xattr: enforce the name and size limits for in-kernel callers
      https://git.kernel.org/vfs/vfs/c/7fc0ca625a79

