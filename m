Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797686195;
	b=Sb3Yg66kqNOaoJy2uHIQbqNSpsO4d/DAnvKc2MmBr/4GPCgZAmSmRpdziIfC+0jmlIsS
	 7f1CcqoMSCXxUlT0e9/cOFshi4sqke3/w0OZfeBwKUrA39gjT5sz1Q5T9fFJcNpRXVMD5
	 uhpjeBU6jvcEcLS+mwsmKlySP2XCp4XL7PdO0BOLGylSy4O/2wZIJrsLQNrh/YHPPwXrP
	 jcz4MDwB+NC6avxXEUaw5tpzj9PYSfcTr0/dxfnDhZU6Oa83gqCz2nKsbO7Z1vaM0KNWr
	 M3qiiLZYRZ3C6CxxjpJFesLTvt20K6OcXAhosB/Tn9Lj26gZ3paefYh1EfUMc+gDrXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797686195;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=4bACTNP/dyjHsGAbMXDnpTq7VYMnnKrKZcF8NGS089U=;
	b=RX1Q9tn8JRtnKrYpeXmUzfxwWHgC/XiHXgyk4aJjLxugmGttUFjdfFvvm81aXPLiPsLX
	 TxC0AhhfgYe532ihflhRNnhD6ZWesCsLHkkAkdSs79NBgpASdzQMgY4r5cBHXztT0kYMO
	 799RxADRLwlpRComFmSdAXH2sQYmeBkM3uEVHbm/zJLCOdipc/Z5djbp63Nf0qtjV2D9p
	 8FQ/MMxWuVWpkwxd2xGiMNCLX3aHTyu/PcldegbXAGktU1KH2UvWEgaMWoR+1GGgIY3VN
	 5n9O2UnQRDSCRPXnoM2zOP0XJtKb3kloWdH0B506e1On9wbSPbrS0miBb90tisBsAtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iX6Cklw2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7E07606A32F;
	Sat, 19 Dec 2026 13:16:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iX6Cklw2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E7291F000D9;
	Sat, 19 Dec 2026 13:16:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797686195;
	bh=4bACTNP/dyjHsGAbMXDnpTq7VYMnnKrKZcF8NGS089U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iX6Cklw27Ioa8Py8L9VsC/8fQ+cfj6o8Dfm0Z54JAZ+cFqMbcj/3i0V5oPue2o57A
	 pPKx92+Uxnn4Kg8eFVxrA+UFFGyquFzWBqjg8M9+iKVLj064nflTZfbSc2FpJCMIVF
	 dsRDxIb5tjgXV7DkgfQCXm38suh8kRFmwlFvJ9rCP07OA3FfvRibFxsIV02RJUtz/h
	 nvU2iDkgiUooxXv01xUVYxmTLNEdHn/MuTLtPccPGOKHhAMXKBP7e2CeoE1bmVQef3
	 e4ZZZ3sBKKoJHbfQ+DwRPNpKUqCzTUYVzX6ynbdHfu3AZXCJGCJVD1q0MltWe94yvc
	 PIVb/kho7BDwg==
From: Christian Brauner <brauner@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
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
	syzbot+002fb7b2d0bc53bf7e75@syzkaller.appspotmail.com
Subject: Re: [PATCH RFC 38/83] splice: don't hold the pipe lock across ->write_iter()
Date: Sat, 19 Dec 2026 14:16:24 +0100
Message-ID: <20261219-kopfhaar-unstimmigkeiten-etikettieren-485bac9c8362@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAHk-=wjMxktsdQ=_9e2pT4V814rPpK4eM6Y4s-SznC5qgBFCyQ@mail.gmail.com>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-38-363587629cf2@kernel.org> <CAHk-=wjMxktsdQ=_9e2pT4V814rPpK4eM6Y4s-SznC5qgBFCyQ@mail.gmail.com>
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=934; i=brauner@kernel.org; h=from:subject:message-id; bh=XSuEBZxPpIrmk8w79oaHJReiePVa3cm1HuTSKAhZVjA=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoOq7CLvA7yhzvhQv214EI3ruYdzowXP0dfdC KZl7VmZzy6JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaDqgAKCRCOsFbVPuyx LQOID/9XiL+q90ReXXYemZdxEm7lCguHQweOfiTCSSzvs52PWCKGpmEL3W2VjhR+YfnyKhU97vn 6uvpsJXsVgzuy3oth2JIJdCeLIx1sBUPVMEBoqoy0/Ra8Pbqcn98WmMoW3XIv2ERc7qCUI1jzLk vhxag1NfBc02YoIT1YMQ883jbcVjA2r7nIT6pq+JawCQZ/+bt3G8w6drpWzZ0UNal0PC+UaPslV HCSVe+AIfiLMWAo/dbMi7nxRyqVvaFi6a3AsuF9ONai9kjtN4ESOANk+244cNa/DzACZdQ+I5LT PFMClASq3KOzDjX0vgm41cBC1EICZkL4G11LO3k4TgOaddqZeM0uxa2ywrevKSt7+iDXDm/ir0B SMkLq+gVAqkVksI428bbH9E6tKNHc6za0/42xQo5PXgaa6CkY0EED7hnAjkbty/kFZgivW8J8mf bHc/HOsEknyI4w4X3rUk7Mz81dy3/j3gR30MtBIRko4HemyHfQAmIFbwLwKfrBIV8tunoUghZzG n1G1GaYFFcSNA0oOFOMyDeFdyPj1gTJDlvHXkfn9nZTRL4eNhYioufgsUm6KCELp0KAPSHWjbsl jr4BkG3VV1vHb++bent+9fK6T3OV8lCNJuDkbwwrKpZBt7n4dJJyZNC7Za2DWGmlIJkk5yEJ28h 8LO9dDlspZi
 uu8g==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 01:12:04PM -0800, Linus Torvalds wrote:
> On Fri, 18 Dec 2026 at 11:22, Christian Brauner <brauner@kernel.org> wrote:
> >
> > +       unsigned int head = READ_ONCE(pipe->head), tail = pipe->tail;
>
> This reads really oddly to me.
>
> If you need to read the pipe head once, then read the pipe tail too,
> and use the
>
>         union pipe_index idx = { .head_tail = READ_ONCE(pipe->head_tail) };
>
> pattern and get that head and tail atomically like they are designed to be.

Agreed. The READ_ONCE() is only needed until 68/83 where the watch queue starts
posting with the pipe locked and then both are plain reads. But I'll use the
head_tail read here in the meantime.

I sent out all the replies I collected to all the other reviews in one go.
So there's a bit of mail unfortunately.

I also reported some odd memcg behavior. That whole codepath is wildy expensive
on big machines.
