Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621615;
	b=Ur3+e3B+c+p97Z2RoqnyQTcDZVdKb6OeE4iyyiIuAFkh/h23OuajomiCUqkg20xr0p4o
	 wswi7p6uJ++lPKrE4tkckkdxhbSc5i11aZ5b23ndgr5GIZvbccdMfml7E/dE/kd42mdCb
	 obMpxhY+4mAWb1M1FPXRRcPMIW2BolMmYguM7VYHX4Zz6v13KwupIyugBkI//0+prVWBr
	 +DhlF2yg0kSEqNigUciJvNgdaT3ULcCMGwtC7iTWnpETmU6uauKvhBhgHP8EFULDNUx/r
	 wEtH2vru/oS8SnACZRWytijH8S7aAdM/CZtF6xJn96H+U3HlqkPvxcL+BFvusCvHFOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621615;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=1z8GMHmudZ1mCgDuN7HMhSqOdnc+b2Ec4DdBaOUy7QA=;
	b=h+E4Kw3JppIirivmAJ+wAfLNmQ+6o6QnzU2zn25750aGW2JytI1JacgbqZ/q15xMYsZp
	 rYZwMvWfa7r4Xc4SdXNlLrHmkUzPJbhRMkVhItM5ATRS+RaiNuKiQh7y/LSXSf1gA492K
	 y60hca8jCNB4jUPZMIXe3EENxR8JUwJmNZqIxrzSu2rTSRO2QmtZ3K7WpQUskCheF1GZD
	 EsVRTWQ6mbHobBitNzuUsu2EnxPyQcpluAzv2WDQJrgcwZCd/h3XJsNWrAspHQM/a7Foj
	 YXYDycGaYnMy9UfyRPY5ultnQp4GALGmiEXdUIkX2OHRLhI4yVEodWyZdbGQ5+1H9ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c9l5BIQD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E45F606A33D;
	Fri, 18 Dec 2026 19:20:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c9l5BIQD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12CFE1F000D9;
	Fri, 18 Dec 2026 19:20:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621615;
	bh=1z8GMHmudZ1mCgDuN7HMhSqOdnc+b2Ec4DdBaOUy7QA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=c9l5BIQDMj4Ft+h4Mp/WYOkw1miA0YgfAKNVuERVVOz4sPhilYcueoxw4Jy5mMt09
	 +/O1IkA/i872PvgXSp3odu57suorHCyzoE4szwG20qeYhLX19yS1LWwfiCxk5SJrpA
	 jfh71hWNZL+qMEH+JhQZBR+fZ5Z/gWv0cg8S91lWxf0MN876KTf6PBXfxkSi138gCw
	 /B3rvNWj/NylmO0KwJOdglBJUPbHZnAMbC6o3yANvE8h/SQoKPq9UlVS/KmJClnAgh
	 C3UD1uqO5bwqIaSExG4YjogMamxng646HTlys0KreOoqYkyXz29gYV4KpuBXpvzqNb
	 tAQSNDYosQbVw==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:11 +0100
Subject: [PATCH RFC 13/83] pipe: don't request a full page when less is
 left to copy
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-13-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
 Jeff Layton <jlayton@kernel.org>, Chris Mason <mason@kernel.org>, 
 Josef Bacik <josef@toxicpanda.com>, David Hildenbrand <david@kernel.org>, 
 linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
 netdev@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, 
 Jan Kara <jack@suse.cz>, fuse-devel@lists.linux.dev, 
 linux-kernel@vger.kernel.org, virtualization@lists.linux.dev, 
 linux-unionfs@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, bpf@vger.kernel.org, linux-mm@kvack.org, 
 Jens Axboe <axboe@kernel.dk>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=1555; i=brauner@kernel.org;
 h=from:subject:message-id; bh=65lvmLotluxzf4UlSyJKvfvyAHlw9WsCzEo0G6JUC4Q=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYazqQgIYbrz804b2tp35VCOPC9knMjiIGrSm
 US9+HNpGpmJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGswAKCRCOsFbVPuyx
 LSO7D/458Hv7YhMa4xfJKMkxF79aVgN5tHBeJm/+czIhpRldAMuxM+9jj9cWwj/PVUpKnV0Zx8K
 JyRKa/9H5qYQT7+BWeGtaUdVmCejxioWpqmU15F7lRjLgILA8DXyRpjQenVix//2KnVRohSkK9C
 vyAxFjSCLlFOxujOpAUeXb9iV3TvQYqYVrNFb4XHzQ6dzKgbV/Vlr6tnacIQcVWAaU4+rN2+lGF
 /ifXgcvrjgZOvNuDWdQj47nar3+ahN1+aILi9l4vKUPOu4XKKY8nNtFxcBE3UDCz+nq64HoNU0u
 UI6LBZq5lcGcQkZsToZHXI1koDFosfQu+YJPXbysYaoi9cDZ2Jy4/+CQX2gLZHPY+SJgwp4MoNq
 YKN56jYmQkgRmLYOSzGktH3oEQzGtdFM1LSWLmERal7qwBv2SgYR11oQlCuez+XVf+LAPdmKqxf
 RDG4Z/g+YuYKznS6SFPSZkKrdudU3kiARcyvJLoKkPlUvCaYgxyC+pbe02rNJvN6CKZAC5xuw4l
 H4LeaodasdEn3t1wX/oV0uROOIWPdHY6g3QE3G9BQ7/Lc//Oi5e+dqDKsgqPwYmKXcrhjdGwOhZ
 MIZBRU4iTsBo45YH1clIAie3aZmc6FRWU0o4mAaJ7vi+ZFAfwIgaSNe5aeH+uX1vMYgOWVfpFAC
 Wlf9YKMmB8dHBMQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

anon_pipe_write() requests PAGE_SIZE bytes from copy_page_from_iter()
when it copies into a new page. If the write has less than that left
the helper copies what is there and then loops once more for the
remaining bytes. It maps the page again and calls _copy_from_iter()
with nothing left to copy. Every write that doesn't end on a page
boundary does that.

Only request what is left if that is less than a page. The check for a
short copy stays as it is.

This gets rid of 50 instructions for a write that doesn't end on a
page boundary. The min_t() adds 3 instructions for each full page that
is written.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index d0903aa16a84..1517cc492381 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -543,6 +543,7 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 		if (!pipe_full(head, pipe->tail, pipe->max_usage)) {
 			struct pipe_buffer *buf;
 			struct page *page;
+			size_t len;
 			int copied;
 
 			page = anon_pipe_get_page(pipe);
@@ -552,7 +553,8 @@ anon_pipe_write(struct kiocb *iocb, struct iov_iter *from)
 				break;
 			}
 
-			copied = copy_page_from_iter(page, 0, PAGE_SIZE, from);
+			len = min_t(size_t, PAGE_SIZE, iov_iter_count(from));
+			copied = copy_page_from_iter(page, 0, len, from);
 			if (unlikely(copied < PAGE_SIZE && iov_iter_count(from))) {
 				anon_pipe_put_page(pipe, page);
 				if (!ret)

-- 
2.53.0

