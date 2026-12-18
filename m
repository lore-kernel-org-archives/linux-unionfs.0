Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628343;
	b=mm3KPCaDkRsk68CCSHDLwuzi/eWPQnyhOABLhUKuISbn8UvYYt3HjYqUS4khfOiFcX7G
	 hfNM2gruS2efV5AVBUte7gw2osXVrLFe9HXOpAjZNQ/U7p/s5mkeliXo89MTZI6gaUFub
	 6eJOMZMQmsd31V8FOnFamOPVgUfbkNU76lUmNB/BEKifntek8tytsss62XM6V4AyBxcpd
	 Z60T69tWKkSXW7I/Kafym4qEE82CN+4g+qD9OFhSvQqCEV1NMj0ML2iHEwzX9Xxipge1N
	 72Cf1wrptgsxksm6nSicdFwfYkhJVGZY5uMMTab5Y0Y8kXMr4rty8aZikMYY1zEuHiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=rgQxglEw4ZCRDHCZOQxSwSblOnUQw+orOZRZl837YJ4=;
	b=Q9DupSEoZsEC0Opp8TRUhjE6Ncy6K4xraR/Zvqu3gkSAgd7UiVfYJzdF139x4rtKkH3Y
	 j1rZf0bHTwCmJQ4jFUazZLsLBtzob0v7wG0Kj2XPCMZxSBa7jhOhfln6hY7+Att/gfGgy
	 SozNbyRLIl9xObk5qcoj6klqL8Q7n4HTRw/7KQxyAuY/bSnwHGqIZur0cwhtcgbn08uM6
	 k3HnmwqVy4FEL8oAN0z9w0MrQ+CQTNa0ShoqIByjXD/do1jvdXIZt4NpJBGKMCB80vPKW
	 ffpCJ0x8hgikQUK2P6UjEz8MX4AUBhplRAM5k3ywzaG7TYv4wviVbKEvjtbuVb2MCFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=LtTmG+gN;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 555E2606A336
	for <linux-unionfs@vger.kernel.org>; Fri, 18 Dec 2026 21:12:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 555E2606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=LtTmG+gN
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c566eb60272so404064766b.1
        for <linux-unionfs@vger.kernel.org>; Fri, 18 Dec 2026 13:12:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797628341; x=1798233141; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rgQxglEw4ZCRDHCZOQxSwSblOnUQw+orOZRZl837YJ4=;
        b=LtTmG+gN4qspf3kQmYaMDRL2boWD0DxBF6sIkCx8vukyrDBzk2aRYUePfhddnEJGO3
         w8FYONU1M8MmmDy+k2Ewqh9KtfesKc0D9xUrD0tt4hedr7eZzU0wtd+CBQFrCBW3tGP9
         ng127MP0TUl0fWaH8Hlf4FljX/odGt2gusO6I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797628341; x=1798233141;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rgQxglEw4ZCRDHCZOQxSwSblOnUQw+orOZRZl837YJ4=;
        b=Xrons0KLAasDdK+iWYLRMFfpCDTo145keXLzFSWZ0sPzFRPrlidcxe8dF54O63OyZa
         NyJobnqy+er9YNrIqYGyf7TA+G41akMHkizYDNiOUyxksmgnHgsPSVCD3UroehMRz8ig
         A5CRXXil3BuOkfpvdIX1ThlmAJ8OO82+6ro8gOP13xHprr7hI82P18nk5f5jHH79TEte
         /KOnVdGlpHPemIx+y/mR4+QnN7o4+RH/NNLH3mX9HimHg5H1snYEorjUq4FdJaxM5EC+
         NsmmIW4H/GF9Cmh233o4azMy8BzH0veQNaWVZCcfAWge+qkZRIkBp6lhh+rD8FNDFcL+
         ISBA==
X-Forwarded-Encrypted: i=1; AL+hErFI/ryQn4YFggrt9nQVKuedJUA0WnIwru5AM9i4HKElXD3bte2XFMlW5LU54vs7M3myyFu3V6p29IrZW5Dx@vger.kernel.org
X-Gm-Message-State: AB4q+uE0kRrtrad/DyeKslAociyudpl38ZxvtrVcLajEGfZ6X27U0Zyr
	VpXVVmY6WAF2jaNzD/oZYpgII6k/jQ+yTXKdZ9pe/F/8ijlwoCmdUswbjCkl9Ocr4u45yqo4I3V
	emzZa8ws=
X-Gm-Gg: AZFdTZeF0uuatYj8ey/UM6UQIlnoOCOQEodkymzmQzq+cgjFm8/kdOhxFFGHp0aZLfp
	397xIqpzWX7mASaehBM6O1sEJeXUpEi8Km/swvqgzOPLJm2p3iPCHkGg4ZZ4fpgbsxNXfJU12TB
	fqZf3v9TklCD3Gl5YbAUplxIW8cg4UPELpIK7G7QoTLttgwcZbU285zC4cYCA/1UUJk5UOrce2k
	vyEsIhshlY3+FTc3GOQ7GNBa95qFE5TYBfcBi2AM2phyYewngIpvCVL8AhaWsrXAaXWwbeoKIz6
	OEVVtRgRhiiKdZkfK7AyXTU5sNsdh5dwyQg2lLWsZGsn9HvTjayfEyc/M2nfhF/24ow3EiXN0TP
	8N0ifIy3E/nyBGHz+dO7r3C1SjLEDKwHoC9t4yP9UcNrT04lvfKsje1CTN+cFLZp1vgu8i9KHI8
	RsWNASZQDGshXKLcKYVOe3EQ279R/dLIyJpRKQ7Y/bdY7Pp4mpMhNDwocCK5R4rqkLtCnE6pS8M
	6MCeFEzpG9YG1LyUEWntvc6EEns3yvojo1n+QnIMmnAEqzyrCCsX83pleCgeB5IR3T+Xx1DNIks
	9jEVVZtIPDKasyWuva+jGXPjF6p82QxBviAaiVsSSV8SttXqJFsdWKDAT3Pe3e66fJRUEOfXiV/
	RyWNtORd3ptfkgfZb8QHooDqT
X-Received: by 2002:a17:907:3d9f:b0:c56:397a:cbdd with SMTP id a640c23a62f3a-c56a35bce92mr470721266b.23.1797628340671;
        Fri, 18 Dec 2026 13:12:20 -0800 (PST)
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com. [209.85.218.45])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae31csm293904866b.12.2026.12.18.13.12.20
        for <linux-unionfs@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 13:12:20 -0800 (PST)
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c566eb60272so404063166b.1
        for <linux-unionfs@vger.kernel.org>; Fri, 18 Dec 2026 13:12:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFxU2/CCZj5aDLbP4QHMrIA1uFR6Qc9IodQ9aKF87NC8c03qbYhTf7GCNCV562L7DS0XjjlHar3cVfXPzMF@vger.kernel.org
X-Received: by 2002:a17:906:99d2:b0:c52:701c:eab3 with SMTP id
 a640c23a62f3a-c56a3781140mr474633766b.43.1797628340420; Fri, 18 Dec 2026
 13:12:20 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-38-363587629cf2@kernel.org>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-38-363587629cf2@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Fri, 18 Dec 2026 13:12:04 -0800
X-Gmail-Original-Message-ID: <CAHk-=wjMxktsdQ=_9e2pT4V814rPpK4eM6Y4s-SznC5qgBFCyQ@mail.gmail.com>
X-Gm-Features: Aa3M54o95HNiAYG1zexdfcRGdsuHP8w27qUlDj0SQ9b4LELZMjN_mhH_6d3haMs
Message-ID: <CAHk-=wjMxktsdQ=_9e2pT4V814rPpK4eM6Y4s-SznC5qgBFCyQ@mail.gmail.com>
Subject: Re: [PATCH RFC 38/83] splice: don't hold the pipe lock across ->write_iter()
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Jeff Layton <jlayton@kernel.org>, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
	David Hildenbrand <david@kernel.org>, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
	netdev@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-unionfs@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	bpf@vger.kernel.org, linux-mm@kvack.org, Jens Axboe <axboe@kernel.dk>, 
	syzbot+002fb7b2d0bc53bf7e75@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"

On Fri, 18 Dec 2026 at 11:22, Christian Brauner <brauner@kernel.org> wrote:
>
> +static inline unsigned int pipe_end(const struct pipe_inode_info *pipe,
> +                                   unsigned int end)
> +{
> +       /*
> +        * READ_ONCE() as a watch queue adds to its pipe without the pipe lock.
> +        */
> +       unsigned int head = READ_ONCE(pipe->head), tail = pipe->tail;

This reads really oddly to me.

If you need to read the pipe head once, then read the pipe tail too,
and use the

        union pipe_index idx = { .head_tail = READ_ONCE(pipe->head_tail) };

pattern and get that head and tail atomically like they are designed to be.

                Linus
