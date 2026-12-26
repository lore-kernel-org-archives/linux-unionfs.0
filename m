Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278435;
	b=3dejAgv0v81jmByTeVzwZRAkmVxoogVTLgPGZT+rqwIFOIpw/2hrIzoRygwX80MQWy/o
	 rAmWZaNmRn9lolRhEfB0CTRAjR22Nwzze7YOizr5mSpMV+/EUgg8mE0o2Kzcd/5b9ZfSW
	 2avdEwKsIiD/1A0KuZzqni8+XBuNczch9lf4m1EAvY5Uxg6Tg/058SQbBIU5uvsc8ArdA
	 qVD98mq7Y57wbvelAPOkSnfF3cimEYGecLGUgjr4YN2Vgz4FTa8e1yTXqvbvxwx3HrUg5
	 EdnSzdKw1zu73U4vRGr0BNlHqP1UY4ZL6ql8N2FwuB9URLOilJZvmwh7qToowS36Byw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=ELdPr1vKUFN+T/+xG0Tc/CISqCb8tgFhUCuR3aTgfK4=;
	b=aPHhyNsuxS9ISgwILY+9hrD2PpvwIp311dPH3s1O4BeXs9+20YRJkNU/jLVTUrMRXGf6
	 JQNWEgrPxCILkX9iGcvEx20a2mKbH/G0sInFk44lYm558fjUI8rm4PrHxRsYu1IXOa3aE
	 Z8LjuQVVOAaUNNMAxHtfM3YHqagh5Fu5kJbssH4sXcVAc6vuxc1DZHYiUrMBY+jYqFfkD
	 JS0nQxPUKQxJmYuN8MVvL6crXxcLWaYKia+/L/nhfBduPOeHLnkzv4EWJ49ZUChXHXT8z
	 3hXEvNXv1rUn/Nwxzsp5nAZB5FWq5hm4HF1O0wJqJ/wF+DbJBz3ROHF6Sk7V+dPRGcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=maPlSdJT;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 922F9606A31A
	for <linux-unionfs@vger.kernel.org>; Sat, 26 Dec 2026 09:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 922F9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=maPlSdJT
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso4426527a12.1
        for <linux-unionfs@vger.kernel.org>; Sat, 26 Dec 2026 01:47:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278434; x=1798883234; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ELdPr1vKUFN+T/+xG0Tc/CISqCb8tgFhUCuR3aTgfK4=;
        b=maPlSdJTC1o29mgHtE4P/thNV32XJcQz2UGHV8SdKWPmSRHnbsZmNkp0yyzujNeYr9
         81l2hcBN7nFMopf5ZjLr7ZbIDH06JPFyp1F/VuUz392iYKhIskfmLZ4q9yLReuU7HjPs
         ZcxhnON5qbNwodl4MD98HX7MZSe1mExktea9jkGSV8NbHvjnQ+iUuoNYnHSshiUF2EoB
         ob0ZV+sT1XOKX/zoyLc3p2Zjsbze5V8gGcI15kkKSwLSr8+C5TnDd5AYj5y0Rpkif4K4
         hhVOPvvA15grJeZ3YFzFTOmHpntpWVl2sUjYgauIOaIX5Bg0wvh6v+BLN6o7c47FsAr/
         8PHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278434; x=1798883234;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ELdPr1vKUFN+T/+xG0Tc/CISqCb8tgFhUCuR3aTgfK4=;
        b=uOrGKpk+IAoVtNaA6dzL33W52uNRbfvPBVzjm7UL1MtG5mOUid3w6v3pwYN7ZQW3Hu
         HYhZ6Zt4FraIbbKEHs8KVpNwVuZdlBO1BnVOvvjyo2oogasQGX9j72/spvD4lPCTe6oq
         DwTDYFdLvWP0MU1C6ZoZOnfMdl6uX10Hv0igEfqpWZXVepOIOTiIejSjUvGmK/lMmINH
         XMu423kUJjFmF/XfdBv3VC+6gplfdf/pSW+6uCAeVT9dOyn2ylale7+1/dpG7IXaS6+r
         pi5OEX88JdFy+2eph453qpXYZ7hwrnYE2m8D47u6TLVyIttYH3V71NfsQ9wH0jlII5p5
         LXzw==
X-Forwarded-Encrypted: i=1; AL+hErEbBvULLLsuO2MhfejX9TBvcu0U44NWk0+lJF3XyFe4WFwtqHXjP/V7iv+Ur8VULRwQLcjJl5eDE1iUdqym@vger.kernel.org
X-Gm-Message-State: AB4q+uESLaAPM7/Xb3xH7KedZdXQegpxWAXLeodMpmZYUQTBqMTHLfOz
	0B3QuN+6Mj6ayxG/8WzwwE9QL6eSb9JWlOvXmmTfvAfriFc91V0/2Loj
X-Gm-Gg: AZFdTZdEvgrcYwxgE4gz1O/1elmM3K14zuTt1vZeh4R8Wxu53Cl+T9hTHsLKdJx5fZq
	2tAbLm52rWXrXBsQutLovy7EIfq9TSl1nPmwuR+09ValyhXh/jrSRhfYogXlzHddVX+H29C5xCo
	i9WksZX9C/OdbpRlNuReTCBFuMI77PJ8TxyA67xLiHbYuyWibjBtA2dNhdfOzu5sE+K4hg4chek
	Iwv09e1dbDfuV36QNR9AKchgFp4n7MQczjOKv6vDemYIRN7MEg0sWOGyCv4skhfHE8b7QkW1YjA
	3YHnV0R679JPqzxXGacDuA1S1axHGqYwRVJIy37YrLYZO2YXspaQp5xe9hwEx8DJEjw7wtRJMZd
	0jSsJvyCUe5jNaJfV1qEXGxJkIpI1B5pXjiPCV3UmIoyy9RW7we51LcIpkYhuTz/mAYnefI2/wd
	q+iYUyYh4orAefB3eIgTHjIjoeAoUTbDqzhVNXbPYhtZV6xzimoGlnc6LJu/18pR6PGMzqR7Sgl
	KRNaUsOWMc8opZJLruvQxR5TAyLYutSmNC1V85bTJcTPNuA1GHUpfQqLyVWvjTJNdBMuwXvFl8S
	yMprfA4hFYct3JRhgszVNNzur8JqE+7UcOu6oigBazUH2ZMxW4VmUbM2AxCJfy298/o7uQn5pld
	ajgWA4aFOt73wOfM5jzmgdWud67fUtdF0G6zRvNWsdsmcqFZh9LIp8g==
X-Received: by 2002:a05:6402:1ecf:b0:6d1:e364:414e with SMTP id 4fb4d7f45d1cf-6d2fcc61a03mr7251027a12.4.1798278433688;
        Sat, 26 Dec 2026 01:47:13 -0800 (PST)
Received: from localhost (178-84-201-199.dynamic.upc.nl. [178.84.201.199])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d36e358512sm3781619a12.13.2026.12.26.01.47.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:47:13 -0800 (PST)
From: Amir Goldstein <amir73il@gmail.com>
To: Qijun Xie <xqjun0315@gmail.com>
Cc: linux-kselftest@vger.kernel.org, linux-unionfs@vger.kernel.org, shuah@kernel.org, miklos@szeredi.hu, brauner@kernel.org
Subject: Re: [PATCH] selftests/ovl: check child exit status in override_creds tests
Date: Sat, 26 Dec 2026 10:45:13 +0100
Message-ID: <705ecb655c9f428fb5258a83180c8d1e@gmail.com>
In-Reply-To: <20261226045712.123592-1-xqjun0315@gmail.com>
References: <20261226045712.123592-1-xqjun0315@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sat, Dec 26, 2026 at 5:57 AM Qijun Xie <xqjun0315@gmail.com> wrote:
>
> The override_creds tests run fsconfig() in child processes. Passing
> NULL for the siginfo argument to waitid() discards the exit status,
> so the parent can report success even if a child exits with
> EXIT_FAILURE.
>
> For example, replacing "nooverride_creds" with an invalid option in
> set_override_creds makes the child log "sys_fsconfig should have
> succeeded", but the test still passes.
>
> Use wait_for_pid() as in set_override_creds_invalid to require each
> child to exit normally with status zero before creating the overlay.
>
> Made with an AI coding assistant, reviewed by the submitter.
>
> Fixes: 96f09432596a ("selftests/ovl: add first selftest for "override_creds"")
> Fixes: a1579f6bf657 ("selftests/ovl: add third selftest for "override_creds"")
> Signed-off-by: Qijun Xie <xqjun0315@gmail.com>

I also fixed set_override_creds_unmapped_ids in ovl-fixes.

Applied.

Thanks,
Amir.
