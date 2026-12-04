Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796421748;
	b=5CYQzYPDkBIBALM4TlQD8vNbo7T1jhsIYANVH2xvebsxtlCvCCbS0IPVGNEoXjkxjN3j
	 FfcUl7csGrab1Yqfo55GLvDziiexwT8x7djvVckNwFSUKnj6LdSlmKkXUkKSUMIPZJDHd
	 ihRF1ss9MvCh6fqCRCSp5r42ff2ZmDzx/lVzfH9kWF/yyIDu9MCVD0HxtH5dAxT8Jsdvp
	 pLTaomvLrtxrEM4tTmSpIsHXLfdo43ORG/Eps9OOrs3i6Cw3uJm8GxvxlrVWCe8yhSSii
	 baTOTyZ+RgCLedyRBtDdRvwpiAUCnPfcq/rBAAfln/si19NU8t8sFQIfwkwzXDa3xBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796421748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Jv3ytGk5PrjG0DhoZBlL5F59X6dTntLhsBrKOrNN1yQ=;
	b=ZRDhRaPL082w8G2yixZ6cHaQM8hs5jvWkzFz+gwtx6AMSoAZDwAhIHMuOeTWeO/OvAd4
	 ZfEDAXSvIavMfC+kOlvadqlFDmnygfZ/1ezU1a0je7lurfwBLrMRQJ6AY+EdtEroz6O0i
	 DXVFYECawsbxAd71VcI5xntbH7J8CnlEJVks85ZZKu9q0Qgycl4evqjtUSU0cELjjl21R
	 Ko0oUWZBcyaOwfJ0vMOS/9OMEPJKwXQ3vtBhkX9u3BTiXZBV/18qJnyRTE1vvt+otAGLV
	 Pdc2JdGOleBuvOagkNWrYehGfdQ6OJdG3DXQmNeO2HZfqBoq3S/mVzW4Ai+Xddpf28w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=northecho.dev;
	spf=none smtp.mailfrom=northecho.dev;
	dkim=pass header.d=northecho-dev.20260707.gappssmtp.com header.i=@northecho-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WB97tqcB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC097606A332
	for <linux-unionfs@vger.kernel.org>; Fri,  4 Dec 2026 22:02:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC097606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=northecho.dev
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=northecho.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=northecho-dev.20260707.gappssmtp.com header.i=@northecho-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WB97tqcB
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-71ac8129d95so27307eaf.2
        for <linux-unionfs@vger.kernel.org>; Fri, 04 Dec 2026 14:02:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796421747; cv=none;
        d=google.com; s=arc-20260327;
        b=A+onmCx0e3mYy5WVdb+swhheSsXx/purTnia2iCMvGeLwieAH3f24h3+m6MifkQy4+
         l2VjqQAYKDU/jyDcKTtFe+EykJo3rcOKXwHAKvpM/29wnUscY5oEoghQXdL+NY98Xv2H
         1UHGgdtrqfEsyji89paAOPH8l4Mfn+Qu5NwZ+U/61zH+GzSnwldJObT+SQdiQlGfqfyh
         Ee66w+Liez1GZQuI2K01HXsOgvIHSNLnKE1Wqz/iG2GemAMzqFTjHXJZVjyOlJWqabZq
         OYl1b3ay1eBPk6ImQeYdH6nqvwJ9SK0RoEIoFndJQFzMY88wF9OQrDMIClCI/rBOSOql
         2VBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Jv3ytGk5PrjG0DhoZBlL5F59X6dTntLhsBrKOrNN1yQ=;
        fh=DLhO/oJ4J4PLgLsNSQrsGmAF3kBzOSJzJVlWl0xFgrE=;
        b=GW0v8zxn/7mDZrYk/QaDHeDLgIN0vS+PbM/AfoG7OyqXOahOchSS+ZDaSrR/PMUzQl
         kRk4lkj9O7XGmvYzJ1jLOG5ZqH23MSTQ1xX5QqeOv9uVNGqBPsmy8Jw8uj73iRZ/HQI1
         oQGmXCH9oMtQRzCYuYsou/RHcZK5h51cVum7jTVlFDGQG+yLTcR5SC7wnKlkrsjF5Zkq
         uKhWjHKSuTTzoB3TzgRyIzQv9IRkaxt9638x++2MAbizhFmf9NnT6tbedph8JkHVtx3T
         GgAccNbzyH5dpp5UBAx3Yuy8sVRjfZl/WkBw+lqAdQQ5C1qS/VwmPkSs0FF0gTm9wAp0
         SuxQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=northecho-dev.20260707.gappssmtp.com; s=20260707; t=1796421747; x=1797026547; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jv3ytGk5PrjG0DhoZBlL5F59X6dTntLhsBrKOrNN1yQ=;
        b=WB97tqcBj8CxMBgyINhOb67owyQ6I7nuPunTZ1tJpondVoo4DgYMMHRmhXBoi5e4+C
         ZSZX9xzEx7ueBqnIfMVRBJIhgy98fy+iNXxRPmSq/4v5XVxaw+ZHkPpbbQxg2+Rd4lAK
         CiaWQaNFzXwazr4EKN5Y3wYywPmLre0nyfGPl+ZaO30e77DICOpN/iMuqhYGufRBaV1j
         j4I2PdM79JKIxWR4HOApWZfcQNvM/ibOsCoJjdOfnukoyOcogap0hVLUUZXeriFnG7sQ
         16w6XB1zmFiL1wcjn5FqfKvM2bu5/Ekx4lH+C8OryHuANIekhy13BWDXBb+Hy3nCRThx
         VuEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796421747; x=1797026547;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Jv3ytGk5PrjG0DhoZBlL5F59X6dTntLhsBrKOrNN1yQ=;
        b=AD5Z3YSsLAvo2rjsSKCal2IZnsjpJtzXbBVTLieK4q5UtAbkow2hDzKy3l0uVLVnaq
         qEWT5cu1mCiSkzFOUrzdlUj20F1JHTURLzxQ0Rwb0JVc66MwCiOVJu9RclWBlx6JhIMf
         QdolcwTo2JorvTPjh2735Bau7E5ElcPu4PXy1ACqAoutYOt1gEL46rYC2xEh6dWCbETA
         0GhCivXHxfOEbJ0E+x6IAEL9AnZrkF3HMIvO7QsTqnQliFe8zgn4la16myFajGfIDVVK
         18nkgkq63UK4vp9uHsmmwKfjkgLlWcqWZEIarTowbxMjN4CCMgGseXcoi7sXupyF42SO
         g+MA==
X-Forwarded-Encrypted: i=1; AL+hErFgpt3t4yuUZ5e4I0CyWBsvKapNGtiwTvSW5J9eHUzHDRruu8KuipJTiNIL0CKRuE70zYKrboYC8dZYcB4Y@vger.kernel.org
X-Gm-Message-State: AB4q+uEy3LIRS3AS0HORpqN/F3ChX+WQMA/MrcldadDnnwXQA7tNAPTg
	T9Ara0ZYcZc6Ltrb0mn2GhZOl+Zii5H6RNoN3M5MK5TtRj5nFWV4YIzmLsGVmC6Qcy9cfwRAdvp
	24i/O1SQAj9FbvL2VmcS+6GfQIpRjUhr8XCEQ5MLddgk=
X-Gm-Gg: AZFdTZfYeO4UGJ7fUQ0IbTBFm5jOaTscija3URLkd2nRQ7EJmv54IrjqZdSCArGqvAl
	XVMgtZ4dLxhJN88yAOrCsDHA5nhRANtVodcPt9ilx9T69EXo2/iuoo0s8cgKZSK8FF4XvjVUz+n
	gPRRb0oDtRt+186sZs+Cs/HW2NSepBvgMDwB2Xg+G0cDqMGWvQaFxxte/vcliO+HbnY+xQ3WRiw
	c1KSHCg+ynkyA2xDgu3l5layyyS3EqBun+86YDOu8AygR6T67j7L1FfO4mhu9Ok8ZHZRTNKlSK3
	+AhJTqhbvzjJGXRd9U1yqIdussnoFzJfewcqBz6BiQ7FA+1fWcC7Z88ili1phItlauLR4DyLVdd
	CkN9O1OPvwOwMbVlDBDqfi4CO7WaZdSFQBiM=
X-Received: by 2002:a05:6871:eb18:b0:449:f4c7:c297 with SMTP id
 586e51a60fabf-4e5fbe59145mr1234373fac.3.1796421746584; Fri, 04 Dec 2026
 14:02:26 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129-tomoyo-file-getattr-v1-1-b922309ea61f@northecho.dev>
 <CALgo1C9hz-qgT40vU04zDZ+F19wjVFycJqFghpsWLbA=bnQRaQ@mail.gmail.com> <4f0930f3-393e-487b-87b1-338d3a499753@I-love.SAKURA.ne.jp>
In-Reply-To: <4f0930f3-393e-487b-87b1-338d3a499753@I-love.SAKURA.ne.jp>
From: Christopher Lusk <clusk@northecho.dev>
Date: Fri, 4 Dec 2026 17:02:15 -0500
X-Gm-Features: Aa3M54pylatvwF8NtTlil_x-9b23OYWXIVrLoWkUc2HlbU68JPd3xcail42KvYU
Message-ID: <CALgo1C_z2g+TH1g37_g-J8a4=aRzoEJFvE9nLGqRU06P1WNV9g@mail.gmail.com>
Subject: Re: [PATCH -next] tomoyo: check file getattr permission in file_getattr()
To: Tetsuo Handa <penguin-kernel@i-love.sakura.ne.jp>
Cc: Cai Xinchen <caixinchen1@huawei.com>, =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
	"Serge E. Hallyn" <serge@hallyn.com>, Christian Brauner <brauner@kernel.org>, 
	Andrey Albershteyn <aalbersh@redhat.com>, shaos <shawnq1@163.com>, 
	linux-security-module@vger.kernel.org, 
	"miklos@szeredi.hu" <miklos@szeredi.hu>, "amir73il@gmail.com" <amir73il@gmail.com>, linux-unionfs@vger.kernel.org, 
	Kentaro Takeda <takedakn@nttdata.co.jp>
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 2, 2026 Tetsuo Handa wrote:
> In TOMOYO, "file getattr" permission is for calling stat().
> TOMOYO does not check attributes that are not in "struct stat".
>
> Therefore, I don't think TOMOYO needs to implement path_file_getattr hook.

Thanks, Tetsuo. Understood, I'm withdrawing this patch. That also
settles the overlayfs copy-up issue from my follow-up.


Thanks,
Christopher
