Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796724492;
	b=Qo1uwDGbB0zBLeXhRiEdQfF9Ncc9wuZt/6lKwbE1ggKkpw3s8HRX1YUNc4RqPHl5QrfY
	 iB3YUw10xxucvawHWKRg0TeOa5C8uVbsW089w+76GOkcpum3O6wDjUKR2B9dzz2yX8xOc
	 J7JO5K10ZhSr7kEbUhO59Uag5lNuP8eh5FhKgfj9cbCxuBfGkv6y1nmZXx/35fEh6bclJ
	 Ieegsvng4tNE1zeK54iPt2Z5JXbDUk+nXorf1j6kDVPjIWS3Xy1H72pO27zL0lnBoM0RJ
	 F4K8QqQQOdhxIhQUhWU92T8Bj+e6/fykaUXkKczYm+QvmKlHgrwcX9m7WZ+WF5HrPXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ox+JepPyqJSxKP4edFiCEuAGXM7zyGJ8uC719m0Zs9M=;
	b=ucRFWn2PMh45pNfRhxkz0o9g6RoLTJptrWNNQ5PoZAqSL9PzgFKA9cJJ8NuaeKWiwXj2
	 2YNxWDq8lvWNrtikGZJNv7VlL3S48HrAOq7SSxMLLT7TnpZl7zKCQNTr8RbQv1bzQEzD5
	 vWtsZPfN7Jp4hBP9arAQPpqIf5FRLntMBAM+6BxT3Td8IymDgISW/n1Aq4SYPRDF8wJPS
	 3fDdPegH6kFzHSLdJZ8n66qwBrxKdA6OLOUVzXyRYtBuYdHcwA6NqKBqyJXfX7fIeq5PL
	 hx65M2fiC3UbB9gjlOUWoFoCx62s2nwSFUnY2FKmefkWTyizVn4vOgJvSofCZxyausQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wxTkIbqA;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD12A606A32F
	for <linux-unionfs@vger.kernel.org>; Tue,  8 Dec 2026 10:08:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD12A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wxTkIbqA
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-490d59c3edaso479616f8f.1
        for <linux-unionfs@vger.kernel.org>; Tue, 08 Dec 2026 02:08:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796724490; x=1797329290; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ox+JepPyqJSxKP4edFiCEuAGXM7zyGJ8uC719m0Zs9M=;
        b=wxTkIbqAob3Zb+H8I8BgzL/pfz4AL/wOXLbE9hvZ2HrrCd6vaJ1d2Gfu2VVlrNRinQ
         AHUf5UHpQPL4H88onoMolwdz5dGHsgb5Cqs/qozHfhpZQTUtrD8Z+AjxDHvikpcLPzZ1
         dxEdljVoAKwGyQBi6nfQWITClrfZGpWS1wGRIpFra4xAgEjsj7H/DZQYmwATS78DuPcv
         6Ow0TrXDbt5bk9/C++ucKtCEXvGHKJFtHATBdOe+NPeoMviCxHPAdelkAj8IpHWEqrIC
         WzoOklLRUZBZmNF5isy1fejI2HsMTMrOjEvAlkn5sayvrNE16XdxJARfWE43qasmKCbo
         IKpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796724490; x=1797329290;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ox+JepPyqJSxKP4edFiCEuAGXM7zyGJ8uC719m0Zs9M=;
        b=abZsPUQBR7+MOZIBMdX1F2d80yKetS8/2ptC3KzgXrSenVnCIqakc5BXho9D/VYjKh
         D3jhm0jLZIx1OdC0V2/TVxgHmjEhVmtejYk6d/FVO1R3MgrGj+oN1oKonc9tVR4PAGSx
         d5gylPWodZHL/Y7apexMCDSJUKN+s265Fl0pWXiPiHznVpX3ctRsgPzXTdZVQx2uxQNJ
         KA9XO4Ph9SXaMUm/rU5hWNoud9QNkpiGDc1gRPu9s049UArOhvZAVpxkIQAZzLPplkCw
         F6RCsSkQIXH5rB70bYjeRwm53Dfmh/OCKP3uaumnRrk3G7zpxJRSqCAvOW5bSM/zVJ49
         L/UQ==
X-Forwarded-Encrypted: i=1; AL+hErEB+55Pskmhm7T5MuvFsbM92IXI5zCy6utZ3aFRQ8Ab42L04+z3Cw8kmZ+3Pbw1GptrDoWIBWej9X2Gh6+m@vger.kernel.org
X-Gm-Message-State: AB4q+uHAaUrjmRWLj3o1440WYCk0cRaDKCeVln6d8yU1D8vGEd3XsQ83
	W1SNdoOxY1aS4EwmiWT9Wre55Jl07t83E1Kvh/aSLGnBAjnucylsgeA2
X-Gm-Gg: AZFdTZcFNJXb/z0zi3Uweghd7BMzVjE0kM+Xdi05QnwcHTbFu0FMvSnY4NoH3mCK4CZ
	vtGPjOx51OlsERG9e22rvfpcQao32BdDhYTr+aujGhFGmY07ldrENbWEZDTjvw9/z9LXgwpoc58
	kvzT9tch+kiGYrr9fzv9l9N/TgWIId60bv2QnONsskBkYCVPUwcXWT7b16BjuXrRsgbSj62z2h2
	FNz6AIJo1HGgS6nmavMkrSyG0h5gMwmQ3iYfK1snZWWrljCn63kuQiZXjgh9T0v7VXdXf56hBgf
	xIPCgPhhiigneKCtGeXbRHve1P/3JQnnXqqrz8YgZ9merMidpcxD2ny+oXywdS5a4IOr8yjmspY
	XCqbwcIYtLKxX4xfRjyk1DSdgXrAhljI1ityQR0yLlRnNWSQjaVU3xeM0qSdhtQGN6fRa5Tl+fq
	9JN4UGt2g02Oh8mj1gF84NK2KmrlzNw54+GpWXIH2v0iCOFikqOYmSC1KmvzYmrx6ITHRoXFVfK
	vLB/nrC1ntWa+mqnrF7qs/rxlJXNYtJtbkAG0p5kLyXq8MrYF76TGFHM/N7HSsiijUQAOIqyx3G
	p6Vwkut60uGyl2vH+IM6yNu+7Rc3HP/arkK4N+lMEvUKWxkqT0NZ6wqpSvL0y4sYJsu6U/bePL0
	MCyyU7I4lr4Q=
X-Received: by 2002:a05:6000:4310:b0:4a9:6c58:178a with SMTP id ffacd0b85a97d-4dd81a59c7amr4538574f8f.12.1796724489829;
        Tue, 08 Dec 2026 02:08:09 -0800 (PST)
Received: from localhost (178-84-201-199.dynamic.upc.nl. [178.84.201.199])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e0b0c9bsm30986017f8f.3.2026.12.08.02.08.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:08:09 -0800 (PST)
From: Amir Goldstein <amir73il@gmail.com>
To: Christian Brauner <brauner@kernel.org>
Cc: Miklos Szeredi <miklos@szeredi.hu>,
	Giuseppe Scrivano <giuseppe@scrivano.org>,
	linux-unionfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH 0/2] ovl: fix lower idmaps check regression
Date: Tue,  8 Dec 2026 11:08:05 +0100
Message-ID: <20261208100808.1221072-1-amir73il@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Christian,

The check for same idmap of all layers is already in 6.18.67 and it breaks
podman --userns=auto [1].  Podman idmaps each lower layer with separate
mount_setattr() call and same userns, but we compare the idmap objects.

I was worried about exactly this when I applied v3 [2]:
lower layers with the same userns idmap, but not the same idmap objects.
That is why we only fail the mount when index or nfs_export are requested,
and suggest mounting with index=off,nfs_export=off in the error message.
But some distros enable index by default, so the users don't ask for it.

Patch 1 adds mnt_idmap_equal() and uses it in overlayfs.
Patch 2 adds a selftest, which fails without patch 1.

The helper is in mnt_idmapping.c, so please take it through your tree.
Patch 1 has to go to stable.

Thanks,
Amir.

[1] https://github.com/podman-container-tools/podman/issues/30442
[2] https://lore.kernel.org/all/CAOQ4uxgZag+6MrkJsCXucUBWDaKWptkoZOStZ6Ns4+17Lw+=hQ@mail.gmail.com/

Amir Goldstein (2):
  ovl: compare lower idmaps by their mappings
  selftests: overlayfs: accept equal lower idmaps on same fs

 fs/mnt_idmapping.c                            | 37 ++++++++++++++
 fs/overlayfs/super.c                          |  2 +-
 include/linux/mnt_idmapping.h                 |  1 +
 .../filesystems/overlayfs/idmapped_mounts.c   | 48 +++++++++++++++++++
 4 files changed, 87 insertions(+), 1 deletion(-)

-- 
2.56.1

