Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946058;
	b=HVSnkWnXHQGFsykXJpJyJyYXjJ0TWv6xvAdnkZoZ5d+Ai8vWkOAlXtAZn852hN7S7DHR
	 djt5PShiH+If+lajT/rqKaPxsaopeHRFzUAjRzNAZ8yRaoqVjcN8QYX+6BeNaA0pGZPNi
	 Lp6H7K//pmVScbGSNEn26JT79Y8T63TSXxI/5aAB32bEwQmf9Dy5gI8yEIMDsb8WPRu5W
	 9OhBU32QSq/kzRL1SKNCMWbhe869qK0fOk77zamVvRSJo+RbqAd0sJ660t7ra5jXLq4If
	 eOvjKZO4WCR9WlX/1hO9dUy88rYNI3AZiRSZAIXraJtPfZrXueugSxXuUvgzu1BNwlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946058;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=n6Hug8W1Vw5uYLntJ5S9c2tXFyhMmSg8cc1cyP2h2ZI=;
	b=BbNsl96gWrVemHQwDdIZqxAJ3g8oLiQj/Tnf2cg+K4xQlgAYFyAxNU5SBTPPMg3omwkh
	 pSVm+qSk2kdE4sML6Fd4ksmlDPuFy8mv3IenEfUmtxQsgubHSx2y9UERHJYDKA7EzvwgI
	 /U3aLxvQWRSACDVXf3mhvZWyZZaFc6DmFomQOQfX3jeqNpN8NH4Q41/K8lmeT0w+k0FDE
	 SX1onFjBlWgFN3OEgydGuTntBbvKbUNX03O5sPVE6eFQykvp+1PYW0o/2ZtSpeEdSk8Ug
	 799Uy/8tBoV6fcmlg6cOhZngR7g5yw3G12y1MWg+mmdly9pEU5BOI4Iu494kMUsKvNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IwHi5MAH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4D13606A31A;
	Tue, 22 Dec 2026 13:27:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IwHi5MAH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3CE11F000D9;
	Tue, 22 Dec 2026 13:27:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797946058;
	bh=n6Hug8W1Vw5uYLntJ5S9c2tXFyhMmSg8cc1cyP2h2ZI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IwHi5MAHoY/i4RIgdxZ9igO37Cugf3ZQqanIRzGyPF9wG7sp+Ip3PIJv7zFKiB24U
	 c3Ln71t+2z6aQie8JDkAH0qEMcaHarr2YK2XI6ipB1q1/QzxN42nhfSzhU935L+WLU
	 5ZsHlEbcooxTOzEX0MSrNduCyPYaiWdE8cKWa8PnAEGuKUMGyv5ODPymgHGNQS0MFc
	 SjqhDKq5HbfGs6Hym/iIhwlA7DQiF2ItzoivsMVXiDEBuBf1u7dE0fJGAbB1JVUnH6
	 IfQiS95u3a2KAfqMRiqIgZGg4XTEM3w3r8RQoYeeo4xQM3I4sGdgMkV+KH4BpcaQbZ
	 HpU6DYcOvI4TA==
From: Christian Brauner <brauner@kernel.org>
To: Christoph Hellwig <hch@infradead.org>
Cc: Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Jeff Layton <jlayton@kernel.org>,
	Chris Mason <mason@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	David Hildenbrand <david@kernel.org>,
	linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org,
	netdev@vger.kernel.org,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>,
	fuse-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	virtualization@lists.linux.dev,
	linux-unionfs@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-mm@kvack.org,
	Jens Axboe <axboe@kernel.dk>,
	stable@vger.kernel.org,
	syzbot+1f49e6ed8370198296d4@syzkaller.appspotmail.com,
	Ahelenia =?utf-8?Q?Ziemia=C5=84ska?= <nabijaczleweli@nabijaczleweli.xyz>,
	Kir Kolyshkin <kolyshkin@gmail.com>,
	syzbot+002fb7b2d0bc53bf7e75@syzkaller.appspotmail.com,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>
Subject: Re: [PATCH RFC 00/83] pipe: don't sleep with the pipe locked
Date: Tue, 22 Dec 2026 14:27:01 +0100
Message-ID: <20261222-mundtot-schippen-besoffen-56b61d1756c6@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ayo6Ae6-AHGdb2pY@infradead.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <ayo6Ae6-AHGdb2pY@infradead.org>
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1188; i=brauner@kernel.org; h=from:subject:message-id; bh=ZK9/XBK8pJVzdIQSCW5xjzDIPWNC1gbZwAbg/DWn3Bk=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrKnqmOn253tdP9xO38HFdFAIE5m9oU2cGreHmR jRXXYWjohuJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayp6pgAKCRCOsFbVPuyx La8pD/0T/ya1wWdIuyPHruzWtIOKf9mynUU0KZEhziyHR2aEzhb5GvkPOoYq7tcugGxZeY+u2mX 0e6ckbqRdAVLU2V7VuYVZniPd2cw7MUicKVwSEJhL7b9dIy8ho/4R2R06LG1JKf1XRbmKQLf4Qp PiLkcsj4JhR8km4EfnBtLq1vR6DYpMze6sQ3m8PC15+Y0k4A8g117n5ua2SPS5yEJTJO25SNIMO 9ioVQ5It9nC4OcKJp+FG9ydU7BWu8ECTCXYPXvJ2LCzUxlXHge4CUG9Muj1MOcC24ojyJv+aory ZZFU9p3cky4ul9uOj0Hc6QFkANJHBROkQPNbHyXxJCrpLcriUzVoQQM7KnvR+AVTeILP4vTcOFP BAOGGpec7bwH8Cau4vIMuCjc7xRbzLrjo2yri97WDDp4RDQQKpI0BqSpyL9BsbIZqXv57p7hL0m 9alqnbVvJcT09eAT2hwoqExAFIB9foh1BFppg3VFs26pDhPWQpp9Oo6idS3/6k6y6eDvNnFtwLn WrBATJ0Jaip3+NNikZqnzfxG+LfnwB3RlvrHUZldBco3dusvT00tFuNUs6Tuqz5KujsqgGmLo2N 1HyrXmXtQgqGMhYkJvKRkG3Q2gEOuHgeA1+eu4rCx1UrwOzvmhr7K2UbpxlyKIekWHcfLsZSmML KoW2qGZeu7
 82ujg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Tue, Dec 22, 2026 at 12:51:13AM -0800, Christoph Hellwig wrote:
> One thing that springs to mind is that the historic reason we require
> a ->splice_write because the pipe_lock contraints were considered a
> blocker due to lock ordering issues with file systems locks, and this
> series fortunately removes this.

Yes.

> So with this it might be a good time to finally make
> iter_file_splice_write the default fallback and drop all the
> boilerplate.

Yes, I already started on this work. It needs care. If we just let
iter_file_splice_write() be the default fallback then every
->write_iter() suddently becomes splice-able. That would include a bunch
of random devices, procfs, kernfs etc. So we need an FOP_* flag to
opt-in to this.

The one remaining problem will likely be fuse_dev_splice_write(). A
reply has to go through fuse_dev_do_write() in one go and
iter_file_splice_write() writes it out in chunks. I really don't like
that fuse has splice support.

But fuse_splice_write() and ovl_splice_write() do the same thing as
their ->write_iter() so we can get rid of them as well.

I deliberately didn't do it on top of this series right away (length and
all).
