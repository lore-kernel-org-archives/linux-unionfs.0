Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797629077;
	b=3/117fB3vNfcdzjiyvFlVu4O1s8mYAdoc5/qpbpA6eahK7to0cmXJ1/Dy17GZ7smpP3G
	 0mpZP2PwW6GByXNLzOfqgirIv/vNE/iJ+84dF9mEWFbBy9yq8GDF4ZCnSMOelZ2TuAedS
	 VV6ahwbDHI4znLBiaeoUF4et1I6aYUS/OxsVWhb0Uqq7XLe16hctmW67sxtcIq1aoxyUG
	 8oNqAv+vf7Foz1Xa1V+fvhaAM1EfbAnj50tF8XeXUbR6ZfM59BIclIk34btdjj7jav1AX
	 ejstHLBpOcaD4cO027ijhxpZdkIGTOz6VKHit4mk5hYx0FUIk++YpQeMlA6buISwb4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797629077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+uyIiy1IX+2DG33GUha/vfIAtHZC6vAqOCYOd9ikqLU=;
	b=dbvS+++UNjdckB/8DiQ6gXTYvVQOgacWW4tbFZ9l4K4Si2gIH+ox43N15Pdcm8C/kEt3
	 pDuqWt0987KfVyMUX34grGFlTuy27e/Ae5MXzmoirZ483LctEe6GcGKIB5z2BtW2loY25
	 xoI9JQJOWJScoLlRIE0JIQxGJd2eXBSdu/tUAIu3RG4MvLF64m//4du3w4uGigyEGkfFl
	 2Adg3TEM2PIg5e2et1ksbmJtZhq0btOK6yABQPeweQYiyD/KJYfWg5i5N+b3KalFPEnpn
	 2iVvSgV3ZLoNNZc8bwPhnKAicnaNhgoAFK7REzi6CEqSa5cFvHPNc7y6srbwZXWA0kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=R3ZVvfnz;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69177606A32E
	for <linux-unionfs@vger.kernel.org>; Fri, 18 Dec 2026 21:24:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69177606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=R3ZVvfnz
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5552e47aa3so341260466b.3
        for <linux-unionfs@vger.kernel.org>; Fri, 18 Dec 2026 13:24:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797629075; x=1798233875; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+uyIiy1IX+2DG33GUha/vfIAtHZC6vAqOCYOd9ikqLU=;
        b=R3ZVvfnzO8qAdsDwYtQLOCKmepXLXuxppSujctg9C2vt4l+RGKkWKcx7DGZky1Vyk+
         u479fpcylMFOePyYaL6ouwEF5J+v5Fjk3tQBVrF8DjtmDSc9laUlrzMi8qaDPx3CK6N3
         C3q9gu/JyrmCa4n1iMTu5DA09mbMC3a97kAT0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797629075; x=1798233875;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+uyIiy1IX+2DG33GUha/vfIAtHZC6vAqOCYOd9ikqLU=;
        b=q0vZKs28JY2KxBJS65T5e5gZmTkbpnYCSpDuuwmZxnxB5uE0Z1ZMoNDFRBVEX8eiQU
         JtxTGX/lLoEaYKoQEDwF26BGah/S8+7a96Phdsuar+/yalFmlwUXXnQbTHv9DLmSWPSC
         VVWDCFj1i6ZcWaAY3xpJZME8lt+wBRTXskQ2pKqIL+FJ/R2UC+hDJGDVcr5RGUX8AcHk
         6t2Nh35qji7iiMm+/8XiFbFaBSJ/rZyfgiG3ZnvjykYTH+PkQhgPd54HQOx33u5mf40j
         xZsHMJxnaSbuRvnocXGmKoOABhQOKvA6G50pmg3qZSnj247ukjoy39UZY2i9k6wr+fBJ
         ECxw==
X-Forwarded-Encrypted: i=1; AL+hErG4TFtebWJd+tlqrwKpArAt9yH+YQDPdEn1dMGV+f4Xq9Hha0O/1KBPZtknoFDtKmdH7YVrQ8BPnHZOlSxZ@vger.kernel.org
X-Gm-Message-State: AB4q+uG4jpmNrnspKdfGij65nQqibsl7AayTHIjHbtnaHr9e235FL25/
	NqZRYcw7DBiAqwYkthmPjilTFyGz3hMI+fQOCibtnLdPbKSVMJagzMxKRF69QX9m2fOcpPlRt+R
	CSb0NPK0=
X-Gm-Gg: AZFdTZdeoaRDgd+hU3cccs55ddQRYAYvzr1C5x48xopUSJYJt3OmJ9ML3+56eACYaqO
	6jW5s9elq/esIrL4mtW8dB8V2YNjw7GQ9084LkmkeZAbVqU+ymW/xvideMvI+Yyq5STvMO8MPhw
	qrUJZQXY60OKftFhDr4aCTodCp+A+AeINBWSfYYJTxkDuBYcwj4SdrasimpbFNs+gPwFcZLFlcI
	NLL8bHJqJyo+kkN+7EKt0EZYJR6NhAtXkooMezCTmpD97/m2GUntimpHa09S/VlcKPLaYzTHmYD
	swa+4XQI2dYuaR7ArhbdBRjwQ29RlWEgHvWjOSDJMN+s8kf6/SejXVzEPW4MBmvQ6CExSUdCO1Y
	pndWq/l6QRpP4OACNOQDYKiRfVGwlrZdkaxP4tex5M6gZWpaEc6qRUyRbcCNRV+mfv4Q8RC92pD
	tdYuCdFmC0XlO5TtjNvkpYCypYbaPWItMOlXWz0coVjzz2EDY9osx4mr1/faY4oLBmyPY+psdkA
	YHaCIEoOkMQ1dO9Jgah2HJfA9scMqOqCQ5RrRCu2AiRnHpEzBD7S7fM9aMMPfMugUBQAQpyCFg4
	06hlEac5//DOkW7VPxl2TTEFJsMoUrM1dKvSIF2BJOUtZLz9m30TWgfJ7HnhDvss5fUfCzjH7U6
	pJgDzLQgDZkyxA5pM0MwLggRN
X-Received: by 2002:a17:907:658d:b0:c55:7046:e095 with SMTP id a640c23a62f3a-c56bf43f35dmr295091066b.2.1797629074760;
        Fri, 18 Dec 2026 13:24:34 -0800 (PST)
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com. [209.85.218.42])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c567895047bsm270521466b.51.2026.12.18.13.24.33
        for <linux-unionfs@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 13:24:34 -0800 (PST)
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5235be7be9so345031766b.2
        for <linux-unionfs@vger.kernel.org>; Fri, 18 Dec 2026 13:24:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHYkbU3jSDN2oCDiKyFNFuKuQmXwn3G5hD3Pt9QQD8OceSvi5OFr9KVKxOJWTt4BlEpuklxGl+8yvz2w5bz@vger.kernel.org
X-Received: by 2002:a17:907:6611:b0:c55:8f4d:238a with SMTP id
 a640c23a62f3a-c56bfb6d884mr301170766b.20.1797629073768; Fri, 18 Dec 2026
 13:24:33 -0800 (PST)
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
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Fri, 18 Dec 2026 13:24:16 -0800
X-Gmail-Original-Message-ID: <CAHk-=whK4EJaJQ1KbJyA0XcqAaPSOL3K4brea-aaN5Cc=AXQrQ@mail.gmail.com>
X-Gm-Features: Aa3M54oq-DiUr7NryTE_EqPtk81NjhyN9a2Qm-RbfbKQCzHEVkyxFz70_Zha22o
Message-ID: <CAHk-=whK4EJaJQ1KbJyA0XcqAaPSOL3K4brea-aaN5Cc=AXQrQ@mail.gmail.com>
Subject: Re: [PATCH RFC 00/83] pipe: don't sleep with the pipe locked
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Jeff Layton <jlayton@kernel.org>, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
	David Hildenbrand <david@kernel.org>, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
	netdev@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-unionfs@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	bpf@vger.kernel.org, linux-mm@kvack.org, Jens Axboe <axboe@kernel.dk>, 
	stable@vger.kernel.org, syzbot+1f49e6ed8370198296d4@syzkaller.appspotmail.com, 
	=?UTF-8?Q?Ahelenia_Ziemia=C5=84ska?= <nabijaczleweli@nabijaczleweli.xyz>, 
	Kir Kolyshkin <kolyshkin@gmail.com>, syzbot+002fb7b2d0bc53bf7e75@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"

On Fri, 18 Dec 2026 at 11:19, Christian Brauner <brauner@kernel.org> wrote:
>
> But anyway, I'm really done burning my fingers on this and I think it's
> at least worth throwing it out there.

Me likey.

I noticed one small oddity, but even that was minimal. I obviously
like the pipe lock being a spinlock (as discussed earlier), and that
nicely cleans up the watch_queue side too.

So I'm all for this.

            Linus
