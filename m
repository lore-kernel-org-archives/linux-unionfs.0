Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621896;
	b=L4TETu7NQp6Rexvcz620A+BKvdP+l8rSd8Kp9JfT1uixX01uMXX9qcps7hrrI147eTqU
	 wJlMxhaAosLGBWTMWfoup9qF3Rgngd9StPmbjYU0/6RVGiLdMPuQz9mP/LnuaeHzLzgvI
	 C9MbbLakiOOqnqrg7z7vW/1s2v5pj13OH8iP1XtAZcEMoF5uFt0hWMd/R16aFjYLeulUP
	 bwEXTUu82ktm+Fl19QpXxNR1kZGyTxdnLSEILOqlXj6ozug4DZyjiHENabq/xlVn2w7Lt
	 ixCpDc0Rg+bLQBlMWrj8XfDFiv2XyzW8J0WAKOVUdFOjsST7F6enHceRV+/TBz1JQWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621896;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=ea7NIo56NPKSAT4tOGDT6H4tTHPlR1/47vuEYFGVLxE=;
	b=cpHLvtaujuWt9m5y9neei2T29F/XEWBzjHAVWTPrNi5xtrLS96AmpSo+zwUU1ZYrS5X5
	 7Z7u08x2Dg9WhOc6JWnIFaxole80nt44PBVy6t2SnKHnpp2UUCTwr0Ka+o0Wa3EE24sG6
	 BCERQYLuaqYepaNofC3abWUtllRy20I680Kd7JR33sJWQtPg9REjorVtBdtz43BoGEhVa
	 x4rLwnkn28TCXLxDINiAIu+kCzvG4w/WtMJ+4AvoN+qHiC98tQGRxnP7+3DAA3djvaqwB
	 lQ5X17Pzh6qQBGvc6kYpBNy0bMNK4xDwsF2BkfchDqEj2QwAZ5TuP33pFw8wEvEDu1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hPU3hSTF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39581606C699;
	Fri, 18 Dec 2026 19:24:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hPU3hSTF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 164DB1F000DA;
	Fri, 18 Dec 2026 19:24:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621896;
	bh=ea7NIo56NPKSAT4tOGDT6H4tTHPlR1/47vuEYFGVLxE=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=hPU3hSTFxE+Bb95Xx+q/bdFghCXxEqwriOhM9ddAVVLolbRhINOXUxYTZPuXs1a9t
	 X6eXSxD4EUJojpQ28RhPb+Uh7t1I9DK6aW8LE/rPKFWbZEZu3/Dpxmv6hcle9JCKxT
	 98tVzyyP2I7SiYcpcxA9h7NJg4nsOv2uTQ16DZX7mE21CyJTaeAfxUGVhI0t19zbPm
	 u+q2QOzI5aAczcrZDbRvRxiBXTegZUGp45vyUMAp5sYJI0tDdF+ADXa+9MZffJN8mU
	 LVw6GdbVgBNGyO9N/w+kJYarvJFxKYR95rMhTvh6a+rgTwgPyaJtEGXsnA5GW/lsot
	 hxg40Y9OBBzsA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 09922392ED4C;
	Fri, 18 Dec 2026 19:24:56 +0000 (UTC)
Subject: Re: [GIT PULL] overlayfs fixes for 7.4-rc8
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261218181622.4088583-1-amir73il@gmail.com>
References: <20261218181622.4088583-1-amir73il@gmail.com>
X-PR-Tracked-List-Id: <linux-unionfs.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261218181622.4088583-1-amir73il@gmail.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/overlayfs/vfs.git ovl-fixes-7.4-rc8
X-PR-Tracked-Commit-Id: 355f76d45b4bddf95e15aab6f2ea9a036450386c
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: f9a8dc781b306222ea9e46d9128d067befdded7b
Message-Id: <179762189485.1892317.1586732398534374115.pr-tracker-bot@kernel.org>
Date: Fri, 18 Dec 2026 19:24:54 +0000
To: Amir Goldstein <amir73il@gmail.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Miklos Szeredi <miklos@szeredi.hu>, Christian Brauner <brauner@kernel.org>, linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-unionfs@vger.kernel.org
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Fri, 18 Dec 2026 19:16:22 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/overlayfs/vfs.git ovl-fixes-7.4-rc8

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/f9a8dc781b306222ea9e46d9128d067befdded7b

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
