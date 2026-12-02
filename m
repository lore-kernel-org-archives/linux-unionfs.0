Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199567;
	b=xDuD1dLGAUThbaKqMzoJYU0/jlSBPSNSLNu2peEDcwMS0uGa9oe0lwYKs59vDipfBROo
	 aNfeTZVgdvv5x/CXcYyXEY6jshHGcBk8vv8TZBfb4RqdvHdJQdPYXsPkRpSgiGGk9bQjn
	 +xv7ZkG3TC+/Pkk8PGierGLZssAAv5ygZ9YXwYhliv0dKTYzhmOkGKUux5m3JXSAqO4L+
	 ZreHMewcnJ6RHLolWM+6a4H0GPH65XtAyIKX4DjNDmHnZdUVkkc4GRJ9n+oGGMi888dfH
	 tOESMxZgWSC65hAHodm6bW+IAZpm98036RsUlYeomcVkAgnHUNg5tPrL7tWd0HeGlSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199567;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=TJPw1Hx3O97TQIYChv33XIMEwUsQZIXtMK80dT1xUME=;
	b=YdChIuIv+JxzOjDi/0QbDVUiAW730Nbep6OqHtvlYw2AWSRX8fiI5yflYS43qLG5jPBr
	 /jUo5yG1ZCDK405X9MEHCBYmCYDSv5is5BfoHVTg6nOH3Wjk+z5iIexGMKEijqSP4C50a
	 7CZSm0G0j/+wx4RUIcsWiFGgg6mCX/PNzN31kuqxyuF9SJge3XiSjdliTJS00KyK7xIuH
	 UQG6/7e6CxIBw5VOaM6AUIG0l1EyFDO8PJBKr2L/gnPFsQLg+BvRng/GelY6RK/pJS9Q+
	 TqBxO5Up3rzK/I8Gfh2q/OWhEsBn7xMooVL/XO5FN9fnnT/vg6/Fez863NuIcPSbZ7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DRKV/S3I";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7445C606A31A;
	Wed,  2 Dec 2026 08:19:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DRKV/S3I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6E2F1F000C1;
	Wed,  2 Dec 2026 08:19:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796199567;
	bh=TJPw1Hx3O97TQIYChv33XIMEwUsQZIXtMK80dT1xUME=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=DRKV/S3I5+Pb0jzDgoaJNRvdTqLZInS5y5iqA0gmjsiRAtq4WOECfYQXczbmN6RGv
	 5cNjVdGZG9j4bKaljpoksR+kz7JatBhbSjTXwY+unXT8KGxOzacb/TQg8SiZ+3HzIJ
	 ZUTvVT7dPXuwRoBN9Ko59Q55SqnM7d/OXdKQnqT0V4H6QwUNGWGb6ZAWhMB63qc6As
	 PyuE4tAq7A1cNZaTKn0Iyns0GzbMR89eRNu3IReJscFdgmMhFEwDOCTutQnPLEeTmG
	 G4oEM809Qr7wvYF+zLTdwZ7ci3kCvMvYT5VaS+7A5EWDBwwT6J0YfS17tiCemsLPI1
	 XFFqByhrqvL7g==
From: Christian Brauner <brauner@kernel.org>
To: Ihor Solodrai <ihor.solodrai@linux.dev>
Cc: Amir Goldstein <amir73il@gmail.com>, Miklos Szeredi <miklos@szeredi.hu>, 
 Giuseppe Scrivano <giuseppe@scrivano.org>, 
 Alexei Starovoitov <ast@kernel.org>, Andrii Nakryiko <andrii@kernel.org>, 
 Eduard Zingerman <eddyz87@gmail.com>, Jiri Olsa <jolsa@kernel.org>, 
 bpf@vger.kernel.org, linux-unionfs@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org
In-Reply-To: <20261121004638.2973704-1-ihor.solodrai@linux.dev>
References: <20261121004638.2973704-1-ihor.solodrai@linux.dev>
Subject: Re: [PATCH vfs v1] selftests/bpf: Match overlayfs open error in
 uprobe_multi_test
Message-Id: <20261202-wogegen-ernannt-entbrennen-c9cfa835836d@brauner>
Date: Wed, 02 Dec 2026 09:19:22 +0100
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

On Fri, 20 Nov 2026 17:46:38 -0700, Ihor Solodrai wrote:
> The attach_api_fails_ovl_no_data subtest expects BPF_LINK_CREATE to
> return -ENOENT. Overlayfs commit 0d5e729c515f ("ovl: return EIO if the
> lowerdata is missing") maps the lookup error to -EIO when a metacopy
> file exists but its backing data is missing. This fails the assertion
> in aarch64 linux-next CI with "actual -5 != expected -2".
> 
> Check that the overlay entry exists with O_PATH, then attach the
> uprobe before opening the file for reading so the attach still
> exercises lazy lookup. Compare the attach error with the error
> reported by open() on the same file.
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

[1/1] selftests/bpf: Match overlayfs open error in uprobe_multi_test
      https://git.kernel.org/vfs/vfs/c/519a0eb18d22

