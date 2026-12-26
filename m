Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278433;
	b=4V74iK+0ZcrLVYBUeBhLsmxOh/rkQZqQA7c8vFUImvM6q8HzlrQYDU9Vqmre4BO8EiBz
	 arLZVbOl1Gyy2EtPWgvenJ+3aMAzV1A1so7rBqTFC9yXFJhrTNUfvmj8H4M96cJDijn0a
	 /IsJx2drArIX1QZFtMAYRTs3UxPNv9wQZTruIHxz51EoaxHaugYZql5CpKCU5wub+ByRB
	 rQTy3qI5iTxp502G948pbPF8a5xwf8KgIsYFJYSdmxbiUnTnAzQ1mu74WDaoo/dpC5abL
	 o14+W0Ssk8lUpmHJpmWxRWNG1/nVqDUJJpOCHGPyOmLThRgq4yc6ONx2ugmmOkXZF8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278433;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=mU4qEyYaRUyqx7e1rfBx6ePbjjik2wWJV3ulF8WIH9U=;
	b=T/h0AXr5STon0e5hV7z1nYCOKmpNU6lf8QvmHms0WppeOcj4wNzMfeoR2uSpv1rFyDKh
	 3MNECpmdMiJypbW8g2mCtn1ZiQgm8gs2xUx+lrrYzmY/7hafTg0MEdpEBpp+vQCkuDxh9
	 /4nlnGqlDd3297q0oOgY7cEUe16wEaMvpBGCwV7B+o3r0Gpg6eCljjoUJI3rCpccDmGUA
	 vGoolN2laUCnWH8CaWXI4y7o9kABYCSlLnOzl1zMN5jlK2etEGTungYST9mbQqV6fdB1b
	 aNzRSkChMQKX8pT9o1FVBYr8vo2+rnMQhyAHTIVfQ3Jdyplf1WKq9ID56cA6KMqKNBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n1xnaFoq;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C80D5606A31A
	for <linux-unionfs@vger.kernel.org>; Sat, 26 Dec 2026 09:47:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C80D5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n1xnaFoq
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c599178442fso594128866b.2
        for <linux-unionfs@vger.kernel.org>; Sat, 26 Dec 2026 01:47:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278431; x=1798883231; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mU4qEyYaRUyqx7e1rfBx6ePbjjik2wWJV3ulF8WIH9U=;
        b=n1xnaFoqHO+/PPx9TC0oVW1kvCb2bOb2KHebAjI/n5a6LSmMRRaUPXNekEl9tYufNz
         mbMTxZkQ/PWgQklkSzZcZn2kKzr7t3yZEIJZmJDYJUOtBRIGaCoJG6kE2AfyH3jPh6+R
         RoyI5FGKGOUS0E8iEdv5I2cUxwsdQ8KwBO5kOWISVe5HJk1X4nqercBL9bqjF2CHDVal
         NgT0REUIDw6N/tN9d1IakVpyLkpuyNTWyR3MOIzuS0q34efFzjetB8iUVKNv+cnOmezf
         TVyAv/4Xg2VJ6FPVWcYF0aXrcOT3MGMvHPyL594rUXYPGWWDnnfLPfPA6qjNsRc61RgD
         aR/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278431; x=1798883231;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mU4qEyYaRUyqx7e1rfBx6ePbjjik2wWJV3ulF8WIH9U=;
        b=jBymUnu0xMMTWV7A6vVHpaD3a/83fvbaLbFAR3c0FCe5Y7OiI1RkbPWRPGMmXzqSsF
         53yzjIgzJt2npOd31D5JPC6Fhy4rsfW8+dDCBJnkQmaroiI5AWQ54Fjt0AG+XjTVQAAS
         qfPJ0xfScmC0ZsXYAXwoCS+uapUWVxFSmXxdr79CJoy7WctMqH3BvKAJoGhh40spT6Xn
         If2XLVDbwQnsLXcKk+m0R6bAbgjbRWxTtA5GHhL3LSYcX1gRtAk8/hVxMnNPQKcGPkN1
         U537PkndTj0dCmxbyS0HGk523DfUAtm/Yv+aPv4dZ6dCOixYZeAa4VnZmGrHHi+5lCh5
         yv/w==
X-Forwarded-Encrypted: i=1; AL+hErEwRFLTaFGAOFQlJsPuZAgROlEfh6shefCcgODJgZy4azdjLHCr67bIz0M/3XrqjDxu7ZgOhqSKkBdZXRjb@vger.kernel.org
X-Gm-Message-State: AB4q+uGZPuRfa1GpdU2NpZ5jWco4kXvo1+3rLG4stVs+Wl2y7MCYan4q
	a+59Efh8UhhxMs8M5+FTL5LIt6fswOOukPkSUSmbH5cctLtNmR4qa3lI
X-Gm-Gg: AZFdTZevI6JIy2cwnyT4rp+WfW9PdY9NaghvHVSpCp7FcjrIyU+u/vWEi8XPPWLCKWp
	GxI4JKUQWG5z71afAHkkIID3rcVPDCHYBgaUZShIfOGaG/eDdsN9wDBmhjcd2PX99WozH2yAUbR
	D8L1NHFo4fK/v4loCJzdbjjJcjdWVYb+6uYGPEzvRc+70zNlzJ1hduvf1B2g0axMQahvSm4xyBM
	FUd3kTmzsuEtZjLTTJOFRVwMFFND0la0ZguqIH50TolwyoF3VNRqej40l+ztqngyC8uclBpJ7Vu
	nffqZgiR0PHLAmGRwE/lFhzRx1AJnh2OmpyDwGKewTXHr1WHgPWFoEY66noV2xH7qr276bfV2Lz
	C/F0gOt7QmMJQ8v/t3dePPFHLjTnK+1i5CEO6PHS3QcYpoEi+YxJurAr+9iXJ2GUMF8/Kg/t+w+
	vutA9n5A9WqDVuvbwTplnX8EroMtH9bDVdh8T1bamutv6TuZQgJwQUJoq9RV//MlOpfjKxS1Stm
	/V8ZlSsbHOfgGHDTGzS7u0DlJzFB13+jVt/xGZlW9rGF1+hUIYMrMIQ5aS6k8pAdIRBujBFkKkh
	4J9GKrcF5+iFaSozGG7E1WsJgVHIK6TO6GXhsOCUOu886mj37/NRK2eyWBMG6aI1V5h1rVSP3z3
	H8S+0sNxAJFFqeNePvhD1tXPfUAiWvHZP
X-Received: by 2002:a17:907:940f:b0:c56:5714:9b79 with SMTP id a640c23a62f3a-c59ea82bfd7mr863694866b.29.1798278430952;
        Sat, 26 Dec 2026 01:47:10 -0800 (PST)
Received: from localhost (178-84-201-199.dynamic.upc.nl. [178.84.201.199])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a7739e0sm585438566b.86.2026.12.26.01.47.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:47:10 -0800 (PST)
From: Amir Goldstein <amir73il@gmail.com>
To: Qijun Xie <xqjun0315@gmail.com>
Cc: linux-kselftest@vger.kernel.org, linux-unionfs@vger.kernel.org, shuah@kernel.org, miklos@szeredi.hu, brauner@kernel.org
Subject: Re: [PATCH] selftests/ovl: reopen a file handle across idmapped mounts
Date: Sat, 26 Dec 2026 10:44:39 +0100
Message-ID: <56a24674c3d54525bc6f54a607455644@gmail.com>
In-Reply-To: <20261226045622.122904-1-xqjun0315@gmail.com>
References: <20261226045622.122904-1-xqjun0315@gmail.com>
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

On Sat, Dec 26, 2026 at 5:56 AM Qijun Xie <xqjun0315@gmail.com> wrote:
>
> The lookup in name_to_handle_at() can leave a cached overlay dentry
> for open_by_handle_at() to find. In that case the test never exercises
> ovl_obtain_alias().
>
> Unmount the overlay after the first open and mount it again with the
> same layers and idmapping. Reopen the original handle before looking
> up the file by name and check that the uid and gid are still mapped
> correctly.
>
> Made with an AI coding assistant, reviewed by the submitter.
>
> Link: https://lore.kernel.org/r/CAOQ4uxjPmHrfkHx55dDcFTkfoCD3s=AvBjg2b-4hOCd26g-bjQ@mail.gmail.com
> Signed-off-by: Qijun Xie <xqjun0315@gmail.com>

Applied.

Thanks,
Amir.
