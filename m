Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994685;
	b=ZXKxawm5QzrKIz71AryHjDqynwvwuU64g5mW8Js1tSiJpeKPLstNIUDlrC5I+0xI9hah
	 8/EPNoA1XV9EpISHpSKlB11xJZyLK+cjiPbNZFBGf+sO8Qaj0lLF9PACT8taomYvHa3Q7
	 WVHiosco8TvLoRzPcV+sYB+AN8K7MEimG0xHKqJ4yDITSomjMuJ7TG+6pzWCmR5Y8iU3S
	 l0THqwkXn6vLVXUNFNLkn4vo6I7gVE3en+CNHCgkUcHV1eF6iS7FhQbiJj67+wkslDhMj
	 IMxCQSzJcSAORPSJ2VmrPvR1fggfPw0yvqy7AnEOWbjB3wyudDLwzaGbeItsCotkV6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994685;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=TtMd6EvpW69OHlEBbK0EUYZF6tP3x8iqM8kartBhklY=;
	b=r92gwelzrcr1laayZxJfJFM8sYt//9GRr60QF/kvG4FDK/zXqbmmb4AC5tCVK9mdD3CI
	 CgbZxX+cGG+A6BoiDHpYgvq3rahJC4aIy4XM8VpPcprulyWb7f3Z+aVIxOKq4VFhNW7if
	 fwXRGQ1xHvHmlUGnZOUJSArtIcwHYXhCi1T81JyC1xPE+JmUBQRSByaQ0YaapOCwBMGDM
	 QQ8AMaQjNS0m7rJ20xJ7Xfcq2pQLa73jk0IcR8HhBfUQqQA7rpEEdBa/y5IyqlIWrRNu8
	 +4nWibltukW29vMddVNSjgBIYweXnpTgCCkspoZpslhVl1mcygSNC04eieCsdQCeLsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="T/PSWmbF";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A1C1606A31D;
	Fri, 11 Dec 2026 13:11:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T/PSWmbF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C6461F0093B;
	Fri, 11 Dec 2026 13:11:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796994685;
	bh=TtMd6EvpW69OHlEBbK0EUYZF6tP3x8iqM8kartBhklY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=T/PSWmbFImTnvLOwBetCv9kbyvc2MbFok+xyO+PIITDLHdit8Hx58XLK5Yea+/XXR
	 uqOJ2BQqsSZLmZ32Kw0Qa02Cw0IkZWJaH+MehXRBZfGNRTfiwpOrkKvYMruwjSKqDj
	 gmXxhpj2xA3gq7zDuruxeZOB9e5g5pbOcTBjk+a+Iq6JAuWe1U0J6/RiijTHChGiCM
	 iRa4eX7lnU20ZDBoFglBpyK9wNRAiD/xmLQPyQW7pJuGFpnxmH5IL7NGf2PBnsnqT2
	 MrQfEe1SOLqBFhK20+t3Z1r54BBJqw79Hdm7wOsCTKAp6NAZOUxXd/dzZ+dYogJ84w
	 1vWjs3AjMckOQ==
From: Christian Brauner <brauner@kernel.org>
To: Guilherme Pinto Barros <bxrrosbusiness@gmail.com>
Cc: Giuseppe Scrivano <giuseppe@scrivano.org>, 
 Amir Goldstein <amir73il@gmail.com>, Miklos Szeredi <miklos@szeredi.hu>, 
 Shuah Khan <shuah@kernel.org>, Chris Down <chris@chrisdown.name>, 
 Alexander Mikhalitsyn <alex@amutable.com>, linux-unionfs@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-fsdevel@vger.kernel.org
In-Reply-To: <20261208134131.381639-1-bxrrosbusiness@gmail.com>
References: <20261208134131.381639-1-bxrrosbusiness@gmail.com>
Subject: Re: [PATCH] selftests/filesystems: expect EIO for missing
 overlayfs lowerdata
Message-Id: <20261211-ermitteln-verruf-anwohner-44ca9a84f350@brauner>
Date: Fri, 11 Dec 2026 14:11:21 +0100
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

On Tue, 08 Dec 2026 13:41:31 +0000, Guilherme Pinto Barros wrote:
> fuse_passthrough_overlayfs_metacopy_file sets up an overlayfs metacopy
> file whose data in the data-only layer is missing, and expects the
> lookup of the data to fail with ENOENT.
> 
> Since commit 0d5e729c515f ("ovl: return EIO if the lowerdata is
> missing"), overlayfs returns EIO in this case, so that the file does
> not look like it does not exist. Both fuse_backing_path() and open()
> now fail with EIO, and the test fails on next-20261207:
> 
> [...]

Applied to the vfs-7.5.lookup branch of the vfs/vfs.git tree.
Patches in the vfs-7.5.lookup branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs-7.5.lookup

[1/1] selftests/filesystems: expect EIO for missing overlayfs lowerdata
      https://git.kernel.org/vfs/vfs/c/56f89b10b15e

