Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797708095;
	b=gWUi3TAAMdatGJ/nsH3Peh3JeJ2PbWP4JEURMGOx0NcHFU9yRh2VeoAjwO7hf/PPbBNN
	 j3ZlScW2fNM7XPJ3fYirBDiJ9FIimrwmaZKQXUTEMn8GtQEKnQZbJvUmW3cpg4+vGwG0r
	 74ksgwliD8iI++h202OhVn10ndLqejPaXBGdXpSXdwA6qUjRoe8AqDj2wf2bAhf426Dj6
	 2d0ry3wJn888ovkSj7sRS/UrfeQnuFV9q/c3ckLMxVpwJ38KTqxTIJGRPrR92ChDT0ifL
	 qZZd2RUjzb257uviSnrTMQ3xw2zBmnQ5bnKwuWZ7qKiMTA4R71O0eFW7epGxlq0tWwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797708095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+w9Xm7ASkGwQpr69cFSNNU6EwDxG4xRW/QaaSykUO7U=;
	b=jP+zvufCjKb+fylnNkUu73ML5ePzoxPtvUU9wVJLwoYuehgs6SBhXtwnycCCwQ8+gPjF
	 hOgFmRiIVF7Umip0//q6XWojU9jw/2dHb9sWf43ir92UCT21f423kt/3fB2f30260WQI5
	 n6LPUi+PHtpKXKLdHo9HxTfVDlsWZAj7QB1YiZaEnpQ6yUhztLWpsoEO5uuMPE75ihPtQ
	 2HdebvfNMmWROYl1CcjFLmLQ8/2LgCJHs5efi0efxR9Qzq2sJlbuyAFKMY9bTuKGvu8WN
	 e/TLKvFeIfC8LM4a7yAAmD3bxIRcRgOaEdbCflz+6fAyFPjOdeYR+sJuxxIbXkSyJ9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gtp1neQA;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38515606A32F
	for <linux-unionfs@vger.kernel.org>; Sat, 19 Dec 2026 19:21:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38515606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gtp1neQA
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ee4098b973so683714f8f.2
        for <linux-unionfs@vger.kernel.org>; Sat, 19 Dec 2026 11:21:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797708093; x=1798312893; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+w9Xm7ASkGwQpr69cFSNNU6EwDxG4xRW/QaaSykUO7U=;
        b=Gtp1neQArf1fLYPZzTKRvKogyfnRIshQDzd2DOSTSU61iVxUsAVWI9OqN1F1x3gUML
         xDa8KZ5xke6xWmvFUDYzYLpV0oTRud0MMYYBZPc+63gi8VzbbTqpHH2kq9cFduEuiEYd
         R2ehCeUgmrcyWPodrV7RLXFk58fiY5OkgXLNl9EokkLUNbkrwolWwFXxXMzgr2RcuTjA
         Rx+yL5nA3JPlqHGCzrDJYlkmrzy2DFhhbJhno7ACLDNkPtbFCM3VM6QfIGxbc6Swr6bu
         WvsbM4dCTd7v0k0KeoeSLI/iWWiuAKo1gTOdrShd4hAwLVLgmo+MAwwFMD6iI7tKZlej
         y6DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797708093; x=1798312893;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+w9Xm7ASkGwQpr69cFSNNU6EwDxG4xRW/QaaSykUO7U=;
        b=JDqzsNxZzMns6XpFxNxi1qSniCnapU1DrTIZCoaDeMlbCgI9MBBcpfGBpW8anXt8Mp
         f+l1euq8IB/4nytnwS1LvlSgsq5DH1dGj9jzf5P5UWq/REbwkDxc8iMXHiNyZlaQYG26
         cH4pXyNGrfye4HFyL77BLVksHbM2xqwxAJD/YHf1c4PR+mk8U3j2n1tx6A2cWvldwlDv
         1TKo9+/B70UWMl/E6ryjRxWKdycfnZcqvXJXJtDWkvOlCYOv4StqJonLPHhaAh/5ZEBI
         d+ybjXHn6+MQFBfX4fOeVT8PHPJfWkk7ub7QqtbMG8XwPRbdrW9dOZdyTt9tNsif3HRA
         fYBw==
X-Forwarded-Encrypted: i=1; AL+hErGrMe+z4vMGkpYluNHC1deRK2aBw4sWTOlluiDn6J7llRnSBv2maP00UJ9wTXgZ4nNg6nzgsuuem1s4h8MH@vger.kernel.org
X-Gm-Message-State: AB4q+uHucPyTf66xWPlBDF260yuGkTpttByw+jjGUXSsCjQBTIUuGGcS
	lKJ4R8ZjECGXz12sKz7FscWFqMIvVad+5i6ISEnxQa0iZTPaD+fikix7
X-Gm-Gg: AZFdTZdMxJ0YxzuNhd4zVyEdS2BAEj0UkqAuQJI1zOlCqE64dFcCfHuWLlitzuMbnZY
	SyErKuw2qvZGcOAhyG60ds8l8gAT0QImoF+O4p9t1j/C1rWgUnlWmU8Od0pCMNx+FV33pKwAzFN
	LvsGbypMpH4FO6dDF8JQVsH91eZ8QQn0TKTKgpEWMgnW2wFa8xCiovFpMdazcuITrQq0RRBGwyd
	MITfnoZf1rY2F/iiGJYpl7GMaF3/dROkd5aSAiSg1BlKUfXzGpHg1oljOLCBI9+GI/RAP+yQbwN
	PQE+SArv+rZnOlziNnmWrFxbpzOW9zFFl477gVbSSEuT3F9VqtHG9qe3plULURstsYiwsm7OfRS
	1bWsIgNT//FJqzCc3YBvsneQxgHIKdctmJgsgLB5w064K0wolh5qABinRPiIdvH2epkURvgRlq8
	rtP9lmobS9Km3zHgkhbVvi2KrEnQcFKgrrDeYmKci+kVlLfKD3WwJWCF7Izw9LXUw7Yro69GMur
	fvmocXMZ0Oa+lW57vvV7T7K1npZ6k6XQzLptucJYBCLHbX6eM7a/j/RYI1bLmj9FHhYsUzNTUJC
	ED9VyOR1NYQh9wsh9FfsaL+IbUslGlvMg9ZuU9V6xa/tEIX4xjiwqwX0wXGl4grrZRI2Ir4Edy5
	g2eFuhv2t0Z3hxHk2DyK9kJcNCkwD1qgQ
X-Received: by 2002:a05:6000:2009:b0:4e3:4950:313 with SMTP id ffacd0b85a97d-4eef5e2db6fmr3940658f8f.31.1797708093318;
        Sat, 19 Dec 2026 11:21:33 -0800 (PST)
Received: from localhost (178-84-201-199.dynamic.upc.nl. [178.84.201.199])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f45fa5sm5458775f8f.12.2026.12.19.11.21.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 11:21:32 -0800 (PST)
From: Amir Goldstein <amir73il@gmail.com>
To: Josef Bacik <josef@toxicpanda.com>
Cc: Miklos Szeredi <miklos@szeredi.hu>,
	Christian Brauner <brauner@kernel.org>,
	linux-unionfs@vger.kernel.org
Subject: [PATCH v2 0/4] ovl: fix override_creds with ids the stashed creds do not map
Date: Sat, 19 Dec 2026 20:21:28 +0100
Message-ID: <20261219192132.26827-1-amir73il@gmail.com>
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
Content-Transfer-Encoding: 8bit

Josef,

With the override_creds mount option, the stashed credentials can come
from a child user namespace that maps fewer ids than the overlay [1].
Your chown fix [2] covers one of three ways to give an object an id that
those credentials don't map.  Creating an object and setting a POSIX ACL
are the other two.

This series replaces the open-coded check of your patch with a helper,
ovl_creds_has_mapping(), and uses it in all three places.  You are still
the author of patch 1.  All three fixes have the same Fixes: and
Cc: stable.

Patch 1 is your chown fix, now with the helper.
Patch 2 refuses such an owner for create, mkdir, mknod, symlink and
O_TMPFILE.
Patch 3 refuses such ids in ACL entries.
Patch 4 adds a selftest, which fails without patches 1-3.

I posted it as v2 of your patch 2/5, so that b4 doesn't mix it up with
the other four patches of your series, which I staged from v1.

Thanks,
Amir.

[1] 539a0879de47 ("ovl: allow to specify override credentials")
[2] https://lore.kernel.org/r/20261217-b4-ovl-fixes-v1-2-96b0ddbee4fc@bacik.io

Amir Goldstein (3):
  ovl: refuse to create files owned by ids the stashed creds do not map
  ovl: refuse ACL entries for ids the stashed creds do not map
  selftests: overlayfs: test override_creds with ids the stashed creds
    do not map

Josef Bacik (1):
  ovl: refuse chown to ids the stashed creds do not map

 fs/overlayfs/dir.c                            |   4 +
 fs/overlayfs/inode.c                          |  21 ++
 fs/overlayfs/overlayfs.h                      |  20 ++
 .../overlayfs/set_layers_via_fds.c            | 227 ++++++++++++++++++
 4 files changed, 272 insertions(+)

-- 
2.56.1

