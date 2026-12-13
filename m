Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797122197;
	b=rNGkhE2KO4cJ5WQgnDdunIuWIzXI4l/3FPHX3S8VeEx9EEORhEVhnWeRzx1FiSJ7boy8
	 Y6I6d8vnKmeEk1XtbuWzGZ+BrmVEY26NW8bzV81d7VxKrvO4JQlnRgQbJvFWdssN0mFVz
	 Dgg0owx2C1vNEDPmbR+7ACBr7VYN9RB9LTZrDDrn9NfId40khObWdXRnAonilSLaSMwtw
	 vA5wcNasVEE+rT9EgB1062TPXVzyT37inopFT63pq0jae7Z+Z8kr1FB/JmKV2b+K9qppr
	 KiIy26a+nONOifkpEDBOEcAwCvYAhq05EdY1m3PTDgu3BLvlnwh1fdThz900Jc9+MaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797122197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J8+p12TFv8chuublNVfJDgBlLhnAOAIcnmPr9T3WguU=;
	b=QORBkcWugffga9x8To7yxW0N0Zk1Zhd55ydJDGyUlcpRrPyXFnTJ/fg84hKMD/Obvat4
	 pYhOjgEU55CO4BemRv/5HRnVa3KDZwwqIX6m45ND4f7FdpSlrnLWRynpMPjCxTPfM5mtp
	 aroIfjIpn0fePYLBueRQHhEYQsuTaZnUDgLQawg49IOJ1OZE9T//Tj6YyX7L3H/rS1pEy
	 zEHbjnaG+yNMjJRw4Pp9MgpgrFqyPVDWo9Sqbq17XsKPZFxUemRZERWRjn7/TV3rDcbkO
	 4gavHPClPppIO1hh386fvZBvKmfhbH95ax2z8+vakHduhG2D0/N36XV6tqO1Ts8HWFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LomtB2AK;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4254E606A330
	for <linux-unionfs@vger.kernel.org>; Sun, 13 Dec 2026 00:36:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4254E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LomtB2AK
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f47b6d9f93so15409825ad.1
        for <linux-unionfs@vger.kernel.org>; Sat, 12 Dec 2026 16:36:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797122196; x=1797726996; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J8+p12TFv8chuublNVfJDgBlLhnAOAIcnmPr9T3WguU=;
        b=LomtB2AKmNQJfqdKuXF+dxmMrjw5QlzA06D3tzQaOPawNCQrgitR2nn9xst/VoEaBr
         hG6kYOxLSTQaGoe2dj90L3gE3UxJWUQ2qNWCjEP0/sRVCadUoV+GUu4f9fmk1MqtsBGH
         J79QcA9OAOA7Uuqj4ohboKXLPwIcNu+NtZY64VPsi8lQHpbGsEm9JdkJSQK/ogo6Lk3H
         bkTW4j0ky/8GBENRrIloDkmnQkiAjcwzyoYzt8j7oAGKgCuNtWWk5kKl5MEHeMO6BOI2
         FjHQ6X2O2UwITJ+bo2NchzEXZhAYbOuzy0IHwe2aznL8OYtl6WBB9dy/LoSgZwIx8K64
         9tqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797122196; x=1797726996;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J8+p12TFv8chuublNVfJDgBlLhnAOAIcnmPr9T3WguU=;
        b=uH+/1ThB1z7mBcZnFXZvLJsSPznaMkf0M71Kyao5H17VNyJWV4rGs++EWaA0Nr6pBb
         IJ96sSlDCu5As8+6eZJnsZ7Swr0kUNDHBIn7CliTVVKLZ/iNnp+3qCIBVuYYXPrGRGCk
         3gkgzwAEbk6JEovemqACJCH1l/8nW3+IOFZr/se3Sgs56DdLoBdikkoqtHZPhNE9BeQq
         PSZqVHqJf1OwRtpP8BcyNP3vHkRJc48brkrVv+Ub57OSNk9fbnqYz81AHIF5qrvC3Avi
         KWq+tF69dA9Z30Zb4GOxN77Dv4a8STUwIro8kJdm628LjBBpc3wIRHHm4hurc03DiudE
         jCmA==
X-Forwarded-Encrypted: i=1; AL+hErHF9JapHLTQhWb6JpY8uaM4DbhZxAxMLBtFSO/n1vu2VzJTk7x3X7PT0Gm2vmHxaUG5BniG7litl1u0FT2B@vger.kernel.org
X-Gm-Message-State: AB4q+uH/4afK+016ELu+OCAfs7vIumi0nCZOrmkzomkEXehj0G/PSySZ
	FejB1PRGqFvb11nY7QlaCmzWmM/n/SivNAvTbxnAh4C/l1CG39BgOiTA
X-Gm-Gg: AZFdTZdow/xVdVbfSRCCnEMg1HQSOr1KuCh7ap0SzBwBVDw8VciaITmuhangtS2b4+a
	Ov4WOHQvsPszRpR7WysTkyvjJpTnUfeziElE+BE6WbwMSYFpbl+dYl8ZPIr6sqRJS5SKVUYP4xs
	J76eQWxvVfy4r/8lEsPONM5Q8ou9Q0oeNkC1hPcZRtqlHQYxjtGkVOOJRBNJ1Pre0328UbgL8pN
	rTQg01VVTR28EQ8stAQzT4Vm8an1V9bWP9t1d+IyBRZgHtC7oH/+UIXLjHSR6mASTOtTddB9mbr
	T5hTIqAc4mtcUa+AeOm/diXJG41jAmiOKkbvtnHipJKAj2hojY/EohGtARke80TCVkfmCvJGktd
	gTJeSlpdoe/tL6tuU22P0DMksIhjbOh301hWeRhGDp6MyeZCmFgO5wc6ely3jm53dEGIOcyYfnZ
	nsZ+OiOY5x1IckU9zDw6+lJ4LZTGG+Unraa2K16rTe9W/Ym3G0WdMmeuGGo/tqmWq2hm6T/tFg9
	UJ5gf81Ggzd7cbq1jTrgeTHwnRO9MxxRotk3XKf2qOJQnspl8qv1fQVGxq1xd+7Mt0iZg6gXXsl
	gUnrDf5VUP7tgGRW4EvGi2bjzuMsuKNZeb4SW6ueJEhAFuqJ73s=
X-Received: by 2002:a17:902:d548:b0:2f4:9703:a118 with SMTP id d9443c01a7336-2f4a93e8df3mr16571885ad.18.1797122196483;
        Sat, 12 Dec 2026 16:36:36 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac5:55f0:18be::277:27])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9c04dsm9360165ad.62.2026.12.12.16.36.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 16:36:36 -0800 (PST)
From: Ding Feng <dingf3ng@gmail.com>
To: Jeff Layton <jlayton@kernel.org>
Cc: linux-fsdevel@vger.kernel.org,
	NeilBrown <neil@brown.name>,
	Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>,
	Matthew Wilcox <willy@infradead.org>,
	Jens Axboe <axboe@kernel.dk>,
	Benjamin LaHaise <bcrl@kvack.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Chuck Lever <cel@kernel.org>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Amir Goldstein <amir73il@gmail.com>,
	Tyler Hicks <code@tyhicks.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Jan Harkes <jaharkes@cs.cmu.edu>,
	Dan Williams <djbw@kernel.org>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Suren Baghdasaryan <surenb@google.com>,
	linux-nfs@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	ecryptfs@vger.kernel.org,
	linux-cifs@vger.kernel.org,
	codalist@coda.cs.cmu.edu,
	linux-block@vger.kernel.org,
	io-uring@vger.kernel.org,
	linux-aio@kvack.org,
	linux-mm@kvack.org,
	nvdimm@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-ext4@vger.kernel.org
Subject: Re: [RFC PATCH] fs: report writeback errors to fsync after a synchronous write
Date: Sun, 13 Dec 2026 08:36:11 +0800
Message-ID: <20261213003611.85837-1-dingf3ng@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <9be145a514f2d784195d978bd2e28ed2613c1fd5.camel@kernel.org>
References: <20261212150819.32498-1-dingf3ng@gmail.com> <9be145a514f2d784195d978bd2e28ed2613c1fd5.camel@kernel.org>
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sat, 2026-12-12, Jeff Layton wrote:
> I don't think you want a separate errseq_t for this.
>
> What we should do instead is just take a sample of the inode's errseq_t
> before doing the synchronous write and then check for errors vs. that
> sample after doing the writeback.

That's better, struct file stays as it is. I'll do that in v2.

I think the sample has to be advanced, though. If nobody has seen an older
error yet, errseq_sample() returns 0, and errseq_check() against 0 would fail
every synchronous write until somebody calls fsync(). With
errseq_check_and_advance() on the local sample, only the first one fails.
fsync() still returns the error, because f_wb_err has not moved.

> The main difficulty is that the vfs_fsync_range() call in
> generic_write_sync needs a mechanism to tell the ->fsync() op not to
> check_and_advance because you plan to do it yourself for that case.

Would a flag in the datasync argument be OK? It already reaches every
->fsync(), and the filesystems could pass it on to
file_write_and_wait_range() and file_check_and_advance_wb_err(), which have
about 35 callers. But many filesystems test datasync as a bool, so they
would have to mask the flag, or an O_SYNC write would turn into O_DSYNC
there. Or do you have something else in mind?

By the way, QEMU can hit this bug. Since 10.0, with aio=io_uring and
cache=writeback, it sends plain writes, RWF_DSYNC writes and fsync on the
same open file. When I made a plain write fail in writeback, the next
RWF_DSYNC write returned EIO, its retry worked, and the fsync returned 0.

Ding Feng
