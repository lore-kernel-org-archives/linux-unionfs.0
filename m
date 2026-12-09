Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816344;
	b=gFtoxPgqu2wmGHWGFXNi9oYdLTS0+klhRrZm0+Ggp0AhpVGiRXxaMFBT+J2PCTVdSIwZ
	 aVcxsGEy01JLCC/ZwjnM1a8QNtqCMnxKHbOYBpCk/al3JZNkbN8phEyggNmgMQkngUvGe
	 ZUO6LQgwJ6A0ObNsm0PjpjGfKasDHQdKgmr/66kJdTgZOI618EL6YOccEFOQ9Ht/Vv1h7
	 wKZhKxUuVVd36968tfLG3tfJAyKxcnfR4oQXaufHf6UnIprG47jc+sMqe+vkgVqBUkQZO
	 QXwRdSO24Ht9vz3e3ZLjMnrMzkcFtW4cHhfinbFvGva3jj8fnVKcYHeotLok5M8Ym0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816344;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=qaNABY3wZl/7TzPaaiztA77EqUilg5nIwdY99eHzDc0=;
	b=L3MBYchVlV3G9l3CMDzL0mjR8VBv3FQdvhHVgJ+JYH9tzzhOpKPGZwj9Ygb0+ThbVj6f
	 avTYtUxkStFfOfMGUBU76XG+H+n5GlI3tQzVWJpjuP3KnIjcvI4FIEVJVrvf+f5Mcvdqq
	 9ejKU210NnZaRYHOAk5i/P1cDv2zHlXL7eFR0UTCHSD5IGZWfKXk13uBiQCp7vNhbsFr7
	 IMRGMewbail+BvutYwKQqJl1/kFYxXcSPRrQiaChCYMg+CYkFptVRN9gPfHOQ8O8i/Q17
	 w7rhRyVJ+nqhjkYxXR4JSCMpKkkI8bZ2tL/F8vbpaCHpoX6VArQVIq8Vk+cWEdjm3AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=idEgaYL6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16DBE606A31D;
	Wed,  9 Dec 2026 11:39:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=idEgaYL6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D14191F0092B;
	Wed,  9 Dec 2026 11:39:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796816343;
	bh=qaNABY3wZl/7TzPaaiztA77EqUilg5nIwdY99eHzDc0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=idEgaYL6pIzS/WUTeukHwLneix4/Ro/fBQuHUWNyWjgo7gUwp2+da5WAjdMsWwT5c
	 zD1BA8/OBjMRjxRAh7PtrVYZ9WEGsr9vN5+aXH9YZvQAWzGR1Mg7nP47kJp/4zk+zZ
	 8serkS74GU6l1OwImQTQ46UjNxAYxR1XxUqPKX/gRBsivKjGMhtgGq7pmbkS1t3V6Y
	 2mG2JAvY4sqZc3o4r8hP16E/ECyKyqDTpRHUEjMWCNDmG5XMo5abrapJ2k84LPKpUS
	 LgvTGmYZX6tsmGBmlxPRxb6P3HedwtpPG1bd4DslmjHihT1MyvFSFvfTtgrmD6rtxf
	 Ki14Tk/Yz8SVA==
From: Christian Brauner <brauner@kernel.org>
To: Amir Goldstein <amir73il@gmail.com>
Cc: Miklos Szeredi <miklos@szeredi.hu>, 
 Giuseppe Scrivano <giuseppe@scrivano.org>, linux-unionfs@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org
In-Reply-To: <20261208100808.1221072-1-amir73il@gmail.com>
References: <20261208100808.1221072-1-amir73il@gmail.com>
Subject: Re: [PATCH 0/2] ovl: fix lower idmaps check regression
Message-Id: <20261209-schusselig-altgedienten-anprangern-c6c59f7a4aa5@brauner>
Date: Wed, 09 Dec 2026 12:39:00 +0100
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

On Tue, 08 Dec 2026 11:08:05 +0100, Amir Goldstein wrote:
> Christian,
> 
> The check for same idmap of all layers is already in 6.18.67 and it breaks
> podman --userns=auto [1].  Podman idmaps each lower layer with separate
> mount_setattr() call and same userns, but we compare the idmap objects.
> 
> I was worried about exactly this when I applied v3 [2]:
> lower layers with the same userns idmap, but not the same idmap objects.
> That is why we only fail the mount when index or nfs_export are requested,
> and suggest mounting with index=off,nfs_export=off in the error message.
> But some distros enable index by default, so the users don't ask for it.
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

[1/2] ovl: compare lower idmaps by their mappings
      https://git.kernel.org/vfs/vfs/c/2eaf29389c66
[2/2] selftests: overlayfs: accept equal lower idmaps on same fs
      https://git.kernel.org/vfs/vfs/c/d37767c54db3

