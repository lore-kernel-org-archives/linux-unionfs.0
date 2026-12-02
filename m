Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796235016;
	b=RL1T8nC4suA1xwK7d06T6z8uBi70WNE5F/Va802pDWwzGLzuOtZn1XVTAeJdz7x4CJ4g
	 RLhOvrOT2tZ0eZtu6hB93svk6VEwYZYtsbcztBgAAbcJEGPl3aGq0SPM8+mqwpX49s6JF
	 a7ggiU0BCbIl4h+aQVi02zqMdlz5IcA9Rh1w4h8ubTZSnYt+KPmFuPRZnWaQheBBG3XI/
	 YVX/i5YiWU20JPpO1ysS5rxy5yWAobcXQg93z1DBWS0HppHndAOvv3P/g4MVJ0kmytYWZ
	 vRlUxm6aM6zWdQ8RqYJlXNRdjwlSPymUzm+WHIzxSj8PDL32dsq97aSn23MSXgqsT5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=4vcpGiflHERa7iG2uljmi0EHpZALiNCEfPeAgbDBuJg=;
	b=JQ57zDFhf7nv27q8NLLt8SNPELAksZuwHWk38DOVd4gR0ye/vHjSdpzf5uMV7ny/136x
	 IObUt3a3aP/6zv+TcDINbRFmCZYi5hkwTWtT3bVXns6UHm1riN6lSi854pNlysugwzHcm
	 zh0bDg/SLuWbWXnvuzqgVvkrPkIthhldD+t1R9JZtswNhYN0LtoLg5vK3pSZ+FpAABdQL
	 pSXFHjKySZ27qO84H+XIov6l5razc4PNpIAiryWpH2O0I03TjoABP8LkzFPD/06tigi4G
	 kTNp7mjKDqX/KBpFceyM0MTNxNtgDdi6LXGa5hbXPTsG9lRITSJwJ4D4ZN01FBihjQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o1OxrmzE;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74428606A685
	for <linux-unionfs@vger.kernel.org>; Wed,  2 Dec 2026 18:10:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74428606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o1OxrmzE
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4b467581b98so124621075e9.0
        for <linux-unionfs@vger.kernel.org>; Wed, 02 Dec 2026 10:10:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796235015; x=1796839815; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4vcpGiflHERa7iG2uljmi0EHpZALiNCEfPeAgbDBuJg=;
        b=o1OxrmzEZRQxyk3dAZUZ52usq9wXVnTDf3T8RFyfG6KNMLCaBDaTIg1o4P0C1YuOqd
         lpF4CMTE5cSWmx6V4onDxTPWYC0B601tJD3+4CwE/1sGA71+A3+TpF+jGWUZPY8FJz7H
         IEe6PK549aqNv1gO8xHEKWSyu2D0UiWTv/OPEz6HvONskaeDIJIxejVC6lpqU4OG1rkZ
         096KhDpt+7yM8Bv83Z36siIouSgifPmwQNHZwwbcBVFOZujgZFPYW/pSYHw/R9U/5tSJ
         sVARNNmjMiunWLzqKHYXe9axTUgOTvFpTC2ge0opR/X0TSir4WLQqDSG+5tIpLMvxTqo
         oYvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235015; x=1796839815;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4vcpGiflHERa7iG2uljmi0EHpZALiNCEfPeAgbDBuJg=;
        b=Shg1OCVoAUO232CXIQkV0cXoXQebDdG3VA7a7kMv6zFfXRTDr19j3hJZQ15N9NDf+Q
         rjAUCoo1mtSSpLsaMYNRXxc1vZmENzEIwL87XuItptsnxUjhTWDsFeeRlxcqOQoFQlq8
         nZUSr8JRllika4ITfQ9UoQHmsieF1qq+pN05IcttPPe2Ku0GppGW092O9IOCoDyRfAS8
         rhMKFdkICb2q0ohvmwHWv/l94XUST9L6mg0K0zwb2+7qipuA/KbvbxZ0ZmuZmq8N91n9
         D8KFJX+CKmK5uOxh8kZcrVsuuEPZ4PrLR0sS+P8pc0y9E2cMV/o+zpqSRlPRkO6qFwiI
         rM2Q==
X-Forwarded-Encrypted: i=1; AL+hErFeHYbKnpA8MHytLqEzLzml2s+R2ApRoXCu7OUD8U1yERj2uOWdMbjOj63AnIIvqusot3aghZ8Dqw2jSZQb@vger.kernel.org
X-Gm-Message-State: APuU4Z/04tJc3/aqgW5EJcJD/91+AxqMfJ3DrrdWMC/eeScBbpi82ytJ
	4UU6xMVQNjdXzbiH9ZoV0gQGz+m/DJc8LCsBXYwrVD+UvNzlKzPo2e4udT4W7LGk
X-Gm-Gg: AZFdTZdbJDjWXv0ZSkD3AwzZHBq9zk3MryMogekvg9atRU8nxhFJviiLnGd4VCHlEel
	LfkpA8ydxMzFa1kT5gfeyx1+EYZ6ve20Kno+nlA7rupoBzQ55SHg0iFsZJexPT0btTdWvF0xbkA
	xcX1iNguHbjRasPfaFWO5PSL9V71mlcglOxUtXq4wcu6p+jKxyfJxRgHT9EmlKuSF6zXu+ZUYFl
	SwfppzYEOLZ3pb81fI+8aUB57+y7rhVNUpYSqMKl6+Ais9ZI6fCDRx6tjLf5PmKSW0QZ9PQh+dN
	aFeNOtC1JYXHlnNsJ7TTsif2h9gZlt61BtIp6WdQBEKzD0NiinqmV50nyQAmD1aD2Op36MCWghK
	PxmJtuJjTDlmPPj3Njmi/tVzzrJRA+UD4yxVqTU2m7+oojsvq0sv73Dj3d2N65WPnfJ6R0YFxvO
	bMB84yS77VzGwBHZVKHapNNcCb8uVL7Lg9bBGnn5swcL3NJKy6xqkAmCqay0goq1JOejIpj02aC
	nbt+G/+NNzTso7usNSOI/mPfwRRn7EXy1y54kfMr8q+hRLPbujtgt0albwMIuXjdoKwUdP6CbGu
	h2cTkxYl/EmaTNTiCCBnqlgD/OECgL705JOk
X-Received: by 2002:a05:600c:6298:b0:4bb:6375:aa41 with SMTP id 5b1f17b1804b1-4bb88934652mr805332225e9.27.1796235014764;
        Wed, 02 Dec 2026 10:10:14 -0800 (PST)
Received: from localhost ([2a02:1210:8229:bc00:30f4:3c72:467d:59f3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9067846esm839701715e9.4.2026.12.02.10.10.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:10:14 -0800 (PST)
From: =?UTF-8?q?Bj=C3=B6rn=20B=C3=A4rtschi?= <linuxsatellite@gmail.com>
To: syzbot+52aa59fd5e3cd8a19dd7@syzkaller.appspotmail.com
Cc: amir73il@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	miklos@szeredi.hu,
	syzkaller-bugs@googlegroups.com
Subject: Re: [syzbot] [overlayfs?] possible deadlock in __d_alloc_parallel
Date: Wed,  2 Dec 2026 19:09:13 +0100
Message-ID: <20261202180916.1232506-1-linuxsatellite@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <6abfe422.7503fbd6.2d3f6.0023.GAE@google.com>
References: <6abfe422.7503fbd6.2d3f6.0023.GAE@google.com>
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#syz fix: VFS: per-fs-type lockdep key for dentry in-lookup locking

This is the false positive from the single global DCACHE_PAR_LOOKUP
lockdep class added in 59492f9991dc, seen with overlayfs on top of
another filesystem. NeilBrown's series "Fixes for dentry lockdep
tracking on stacking filesystems" (merged for v7.4-rc1) addressed it;
syzbot has not seen this crash since the series was applied.

I checked it with the C reproducer on v7.4-rc5 (overlay on tmpfs):

- with 9f611778a273, 11f6be214ba3 and a5478f5c226b reverted, lockdep
  reports the same DCACHE_PAR_LOOKUP vs. i_mutex_dir_key cycle, with
  ovl_lookup_single() -> lookup_slow() in the dependency chain;
- with only a5478f5c226b reverted, and with the series applied, the
  reproducer runs clean.

The analysis was done with the help of an AI assistant (Claude); I
reviewed the results.

Björn
