Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617785;
	b=Ir/XFZ/UU/MZn4wxQiIH9TLP/QY2vV10N1U8sw6mK1R2UfccdaOTp94G42QgXCmdf/OI
	 h2JhveBRhNO5qz3Ij02emoFAPNG4MYmGE7txS6WShOzhlSO6ACSMYbCnN1nJnPW+Uyal2
	 umVCHGc2XHcYkMAwoBmnnvHSzOdpkLjq0AD8dP6qTVZRyZ+RTPNeKWJP6TJBeAnUuoK4O
	 il3LyI60ZtXCgo1bie4KP4BUYKXS56z5fI4t5dQlyBffwuCeIvGOdUovnNz5nHlQljI39
	 Zb9HfJGg8JYdlF/UJT+lrsjmOsf0Gyi1Fp71jcQLwo375Y8/Eb3pQkTH5k+bV449tBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617785;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xiXTvBhDEptictCQADkFBYAq9NqnDIKZFKLuJ+s/6Cc=;
	b=dbHfyhDkiRI335UL2MDLOaca6t96MKyL0SLkbAbqb2ym3HL5Qcjdz0eXLNc8VvMtWsJk
	 9RpK2yYOo4r1bVr0JKbqNX1Vasg5LmupqHq+hyqTSmHn/J36RoOUZXLJd1seB/dkoE97V
	 4hl+TqzqN2dl4Fup5K4ktd+Au3QzKNqsiW6CDt5gCaY2iyXU2vx4CAWlR9ZfrMVee4/g0
	 vbccz0x9X+Ud2x2o5/jKF3YTlafwiRItLUFGmmni/v/BMGfBdrK+XEU3z3fMlKHVtk86Y
	 pDaZlen+vblHnysVPMMO3NJwcWWvOKPaWPPO1o4+MxcJGFp5KAlsgCC2pNIUm2wCscw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zY2mBFL4;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD37606A32F
	for <linux-unionfs@vger.kernel.org>; Fri, 18 Dec 2026 18:16:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AD37606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zY2mBFL4
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so22593095e9.3
        for <linux-unionfs@vger.kernel.org>; Fri, 18 Dec 2026 10:16:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617784; x=1798222584; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xiXTvBhDEptictCQADkFBYAq9NqnDIKZFKLuJ+s/6Cc=;
        b=zY2mBFL4eOjoZrKtHh0/+PpZaGPtE2b4xwdtev3Mrppb55DbGjopd6zoLKm7Qosp01
         A5S5YLP+pZvq7CljA6ySCeS9AOiXFWMmNOtiA6136tv7RDU5Hyb40wugSIwgyZXXh9NI
         z7DPPoQjZskXk618CssyYMc0bJRKfP6ncN/Ep54L9X2F44RKq2z6vVLjBvw5eZ/X1gVR
         ItKpoJif2Z3h3N8iRnUKD2QRej1uINTl/ejpmZCH/uxgNTCoNYYglTQ2c3G8c6Ouu3+G
         8h/JAtpYh8uFsUx/zyYOwj7SNC7+Vmu9Y8ETACUjoXk2AVrclF6EYie6brmfbVgL+GY1
         a8Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617784; x=1798222584;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xiXTvBhDEptictCQADkFBYAq9NqnDIKZFKLuJ+s/6Cc=;
        b=nTMBQ+6hMGukGXDqsd5Ld7oHr/nglw2nNVX0rndwTAQW5dVqDyXZXkMA9ISNtUfsE1
         ywQevwHSApdiaUM0BkM9n0pYNWFDgSEGOIajE7bBlh6dcj2YlE3DsXzpbIxdUR7cVG2B
         oHx57SZZDSzf6l39TUE+mNJ3Ib1sS6dSnu+4TkGkM5W6wU1DKE60KhbCRs3+k3iVX7RS
         nUtCFAkkp0RxhxGTyXpfORLFunMhwkueSGVcSk6ypdCgHb8Gym91ek0IQigL116u157K
         8EvGLYe8c2P8HdCitR4/Ca23D5btOFc8z5ai+24nK+jzgAV8Ap7GRJej6cOs+svIWiXL
         51SA==
X-Forwarded-Encrypted: i=1; AL+hErEIx4EDGLMhtjdnaVuP3uCqoD1BHMkEWmTOcK5O6xMYl29MVpXbJC6tf/AqueuBvBTy09qUsipPC8hOiRVt@vger.kernel.org
X-Gm-Message-State: AB4q+uFMVd1F91qh6jygnSbPUPTsoXQxKayE6tTYPqpX49njrcJZKRaY
	sW4Mr6MbNUENxVEBeQ2urtgbkTOycPPzAwHOlyz84+yoeFhL2FisHPNA
X-Gm-Gg: AZFdTZcnfrmB6kY/zgLHxhq+his2SEh/GUkeZ3n9mFWfqqghV4Naa4WuCeLneP3rBAw
	fINkoIMQog8kMPaih6cu0ir1eW7zgFzAj/MhQoLTACfV/TyrrrIRidaua1KVbM6lCHeRNcBczax
	unsPTJkEstBmP5M9Xm6+vmjEXv8hXDnoNS36eJpqr8lm2TW3rM48uUYic+R3KoeC1yyaqUrcOON
	86dsQqAmnPMQBA7THvqwPOvU7j1Ux8HnXbCHgaxkRrlu6qyKukv43fQn0apNrkt2n18z3WKM399
	C00XrnjrpHMUKL/UEd4bXnAbXwsykEmgZJKPuXRg8wBdWFEzMewN+fZjZVQgQCfh9wiV+ooOhyp
	SiwmX+7zfS+CJShtEX+7s0+hHuSP7cVCGfnVUhIPnGTsaaaoITBpb9ZdZf4HNnmHVC+I0e6G6E0
	6o121slklRLEqFk+B+sdY0JJbTpslA/P9/28F+DCbcdBNrwtIcFfJprpw0UUYmE/YlD30LUOhd/
	U8S+G4X5ls0NvjO7kwjyI0Sv48zCM2yxK5tMlHB1qhZfh29kI9wVNSBl+CGl8J48Nq4LmVKcJT2
	GQoKOVmU3e1BznfWEea0LswEeIBAD5epff8JzMSavsTfNQ6LS80zoYXi8T97LnDE1FIN1htdMBk
	T0hQvmoWc38ycLFG5HsnXG+o3C6tYgd7p
X-Received: by 2002:a05:600c:1d02:b0:4bc:2e89:8cfb with SMTP id 5b1f17b1804b1-4bd9df4516emr100667865e9.2.1797617783587;
        Fri, 18 Dec 2026 10:16:23 -0800 (PST)
Received: from localhost (178-84-201-199.dynamic.upc.nl. [178.84.201.199])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a0c3dsm11601465e9.3.2026.12.18.10.16.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:16:23 -0800 (PST)
From: Amir Goldstein <amir73il@gmail.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Miklos Szeredi <miklos@szeredi.hu>,
	Christian Brauner <brauner@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-unionfs@vger.kernel.org
Subject: [GIT PULL] overlayfs fixes for 7.4-rc8
Date: Fri, 18 Dec 2026 19:16:22 +0100
Message-ID: <20261218181622.4088583-1-amir73il@gmail.com>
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

Hi Linus,

One more round of two small fixes from Chris Mason for 7.4.

Thanks,
Amir.

----------------------------------------------------------------
The following changes since commit 24f91aae050e10d3744a75bb3c93d357dd54f44e:

  writeback: pin bdi in inode_switch_wbs_work_fn() for root wb (2026-12-15 23:31:20 +0100)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/overlayfs/vfs.git ovl-fixes-7.4-rc8

for you to fetch changes up to 355f76d45b4bddf95e15aab6f2ea9a036450386c:

  ovl: check ownership before changing system.* xattrs (2026-12-18 11:38:00 +0100)

----------------------------------------------------------------
overlayfs fixes for 7.4-rc8

- Fix out-of-bounds reads when decoding a malformed stored file handle

- Fix a missing permission check before copy up when setting system.* xattrs

----------------------------------------------------------------
Chris Mason (2):
      ovl: reject file handles with len below the header size
      ovl: check ownership before changing system.* xattrs

 fs/overlayfs/namei.c  | 3 ++-
 fs/overlayfs/xattrs.c | 8 ++++++++
 2 files changed, 10 insertions(+), 1 deletion(-)
