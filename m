Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278429;
	b=fvNZ7iGk4cIbL03+KKtFATIvv+6SPoAI2VnKCtx8rV1k4kDzv1WiKXkpeVYbu1WHmxVD
	 +dLKj4XLLXjGqr7cHGRtlhkhh+3YYef7+FVJWgHf0yPRoPwAW10z0hYzD9jo/xw7HXJyU
	 8Kqlutv7szwNhBGqKmeYU3ILcwj86b1nBDeKJWIkONhw0D8kY3LbVdeu5utYUL02SHunw
	 l291oLRfBOY1a90O5AcQQHZJBTWIohQYYldPgSisU5+mrhdGpyub00Tf17xNFljCvo/Jk
	 6YNMYPiaApC9zTir5fNmkdOQdB+SaZ6+OHW2JXC852zx26oy6X6phXWh0ZvBpq6e/HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=ClHf3GEjMKxOZurlBurxTgv5/2iwx0wFHIdkOXDSHro=;
	b=H/6+Vah6MsbHFXbQRJRyjgTBKeCT5ocTNrhvci8K/n0h4o9MJJ4E3EUR1rY+BmpJM9Td
	 2KjNs0ICrrblV2ZVkVwtsQW/dyGHBMqeJmHWzzUmZCVsh+8SAiugxlRVDQGNxNejiYOz1
	 +cFHROW73oyECBmp92Ans35GSN4oHR6O+6nS6XpomRB3S7YXIQPGKMEtiAs3f+ai7INSU
	 bpb2bkrvn7rqRX1naEdjieq3i/+PcK89x6OZp9e3nu4KvZCwR9wTPshiDQlYqbg3jOg65
	 zf2LPvr9lQaLUsfRfp5pHDTieGti1b1vCBWm1AP95E+fGMp5zCTrcZmol8VjICRgRHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yiYTNdZQ;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66571606A31F
	for <linux-unionfs@vger.kernel.org>; Sat, 26 Dec 2026 09:47:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66571606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yiYTNdZQ
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c567aacc198so581486366b.3
        for <linux-unionfs@vger.kernel.org>; Sat, 26 Dec 2026 01:47:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278428; x=1798883228; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ClHf3GEjMKxOZurlBurxTgv5/2iwx0wFHIdkOXDSHro=;
        b=yiYTNdZQg2TnCu4aShqvOgFLSQXaJXAGZlSOIPupxZMO76QTWHe0KRBw2DwTSYJHXk
         P0FWHxtFcMaavl+VdEgX9jqe80nOwutFd9bceFwXj+g/MHLHtPZ4MVughw4ZYPcRR7Bw
         epHMhDbLgB9P3EFbTNYK/FyPvLPy2OqsvsOh737+K/6gu/FOdoSdJ0tKBfboQEZgptp9
         fwVsXQEBXNPkKFS0FGs0wqElZ5l3uK5wdU8M1snz+a9+DmiAswlmbh3PNfoB0Pgt4j5g
         RydD0TfkSQV6cq0qmM+TbeQ0tMrfKFFYZZEQiFxRUIsb03NULQJHF2e3xIzpDjrebR09
         UI6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278428; x=1798883228;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ClHf3GEjMKxOZurlBurxTgv5/2iwx0wFHIdkOXDSHro=;
        b=nIsL3w02gU5ZnBZr+8zSt+kx8djt3JmNghFVYKP5TMTiMAN+bAd6rQEmR2oFVX6T7f
         McU9yvB2JeTZuEKA7UI81vAZaHKsGuWniY8lebiR+A7zNrsH6GtU8GnnzUuul4EJOmvp
         wN8+WHGyWzVAM7tCvZV+XbhHb8Hk84l/ABznBY/sVa5re0kC5b6zg8XHYfhTcnt1uj5t
         PhB//7/tkDTY/K7H1/qqr3hW7DsvR3hLPmU9HM8tQnaw8T60q45BcTSFTeGNldl7rq3b
         fb/zm3ySL/boOrzpL5bk/xfloZayZQq0/7rZEeQnCaxE4Z3e+CMse7g9EFVY8T8VTpyl
         Djmg==
X-Forwarded-Encrypted: i=1; AL+hErGKhDE2lvTUXMHa3UPcGgri32naNmrelinu44URclSzUSAUB8/4e8LZ0rgoQA7veuBfzQXxHzeJcXmVRQa9@vger.kernel.org
X-Gm-Message-State: AB4q+uFo0oodzXAMDN85tLfTDZmjWr5jNNZ0MFoSggykZuTHySOQ2+tx
	yb0QLJzIAme+S+4TLofX6kUT0knIZFNXwSE2CiLHtdIxlUwpriTTt+Xh3+oCBXbAf9fU3Q==
X-Gm-Gg: AZFdTZfZ+5f7eNPhTvvOb+a9XOXbOiE6ty4r1mBO7viXzdFh5yijPtGZCkvc380f4iT
	izdJNgKDWQ8Hl0PWVOAXbWGAYm4YoCoA1QYW7M1zSs94OAjKTUNyn8E7FP1w2tvBKsfIHj5d1TE
	UqLYV86kmJfaoPe1bp7yOzgYHT/8wDV0vOn7hVokUtz/j4qHqE2mBYEi+UvNXEZzjdfa7ccHB1s
	jAbzvbwWhOBLCMUBY6mFBPH2JqYAjtnjjc5UOovp54lDdgLjRjxE7XL2isGqlyVdL6sfuQEz71E
	EP2ZO7agvACTXE0IZx7LdvEajQ51jkXW63GpGqVX3gqYQakviYi7BNYUAfJvFhYuXn74zKVmw+w
	he4Pu8eVNFf8ZR6oOEioGN8P6oLxDqFhdbhc4uSrMFKhyk8/enwdUZX7N7vb0nwS3OUvMvoypHP
	ti3kKT7Wcg9oyCS0oR+VY1/iMIbNfttYoIO/H26rSCPMqn8l8b2jcYh2kLHXtKfFDcBSvqGXL3i
	CbHwdITJJUM21I7FftbMbGq2bwfzQH4jxgi4yiUAEHlIX7qJxLJLQwcDQoKEzSaQZtgO1ktUEs9
	IbRiRtRxihzbXFsd9DzDQWepa34bs6M6U328TG2cqlX+Thwxu5MTouLRapFZdil6YUZ1Iu7LQPn
	cAxzNYjOLc+GQpG9yHDtpBLD4Kf2qsK0Sk7DBfnb0OOCKnhhNsqzAyAQ=
X-Received: by 2002:a17:907:9281:b0:c55:677c:aa17 with SMTP id a640c23a62f3a-c59ea80ccddmr837094266b.32.1798278427467;
        Sat, 26 Dec 2026 01:47:07 -0800 (PST)
Received: from localhost (178-84-201-199.dynamic.upc.nl. [178.84.201.199])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c59d2ab1ae7sm452513966b.56.2026.12.26.01.47.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:47:07 -0800 (PST)
From: Amir Goldstein <amir73il@gmail.com>
To: Qijun Xie <xqjun0315@gmail.com>
Cc: linux-kselftest@vger.kernel.org, linux-unionfs@vger.kernel.org, shuah@kernel.org, miklos@szeredi.hu, josef@bacik.io
Subject: Re: [PATCH] selftests/ovl: test readdir on an idmapped overlay
Date: Sat, 26 Dec 2026 10:44:05 +0100
Message-ID: <c98a3ac15677425791e0c4aede6cc4e0@gmail.com>
In-Reply-To: <20261226052352.212691-1-xqjun0315@gmail.com>
References: <20261226052352.212691-1-xqjun0315@gmail.com>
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

On Sat, Dec 26, 2026 at 6:23 AM Qijun Xie <xqjun0315@gmail.com> wrote:
>
> Reading a directory does not require search permission.  On an
> idmapped overlay, however, readdir could silently omit a copied-up
> file from a merged directory.  The internal lookup to get the inode
> number checked search permission using the reader's mount idmap and
> failed when the directory owner was unmapped.
>
> Copy up a file before applying the idmap, then check that readdir
> lists it even though the reader cannot search the directory.
>
> Made with an AI coding assistant, reviewed by the submitter.
>
> Link: https://lore.kernel.org/r/20261217-b4-ovl-fixes-v1-3-96b0ddbee4fc@bacik.io
> Signed-off-by: Qijun Xie <xqjun0315@gmail.com>

Applied.

Thanks,
Amir.
