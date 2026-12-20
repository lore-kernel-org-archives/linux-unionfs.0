Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797779729;
	b=AlvEazpsDq8o+lEAG5SCAKudGNBfmo72N5T98QxFsbtIb52uA404obYX0rFY3R2j8War
	 X1SG4bFw7sOZahwwbNW92k11Xek+r2tLagf0GkAKzjgbF9+EJnGCwJVNT3EZZ335E4NfK
	 FdTJVyHvdsVpGFpYyrllFrYdXQl9nv5OLtwwT7p0iXcKHxrXdN8PD5vyjtpjMmhveJwZ2
	 LCPI7kYsdN+66d5eZbrSfbitdtupCJyACPrz0Ut6XRuQotuNuy3A2TOWAy0kGw9cFhgGM
	 jiUrNtBSA4Ej8WgdxOKgAdlNqab2AUqnALXt/fImGwCG7r5hfawRxeXxdQ1VlXgbemQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797779729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DAkxv+/VwVFZ6rcD1CoK+19jxQZSswhJn5823D9J8ik=;
	b=R6NEzYeX3wFHcKkfJmTGoFI6QQgd+Y03gNeXO4nURBeXiiCYPr+hgSZp2o6R07nHnlPR
	 cwe/r7sgLEIVF5IAn+noq8Gz/XQfY8qE/snx6AkkbfGrBPOoIQmYMk5X7zLDJE0zS8JQk
	 vPaUPCgQui1ec3IT0cN0q5dI6u4+EnsGWo4wzuvmRRISwe5BT5mwupbkjfPhzk2jM3wNq
	 Vun+cpAYPwCVFr6EevkisX+PXXGSMb0GNBXB5PztrT7Yk1dbN4vC9Yo7FqGnh+ugLcVan
	 usQ26VYGMb0iKMPZsHn90X5Z5e3Mg4EaCvB8BSWu0Pwk9zLNYqm9cO2PPWMEldAiriQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="WA/mAeei";
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DC23606A31A
	for <linux-unionfs@vger.kernel.org>; Sun, 20 Dec 2026 15:15:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DC23606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WA/mAeei
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5552e47aa3so477686466b.3
        for <linux-unionfs@vger.kernel.org>; Sun, 20 Dec 2026 07:15:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797779727; x=1798384527; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DAkxv+/VwVFZ6rcD1CoK+19jxQZSswhJn5823D9J8ik=;
        b=WA/mAeeicUySLwXIiXDmfkhpnGUYARHIW6A8Bb0CVEJ/YsYG5JVMLqH16gPSIR+8jJ
         PyGJ8bTlQMNK0d+Ppz3LqNJs4xbmHahLM4r6p1n0yYwuRLyIuChh2w8bjs8GD0l4G8xF
         IBrznfinpmCuhFv0a59ODOqoQmDYETB88PYDfOJ9Cjxl52PMPOHA431nYRCCDsM2lt+R
         OCYLuBcUE8cUtfWFE89TjHoZ3DncF7orwiQZMKdtUgj1oZqPGbVjXb+w27Xa4w/Po05v
         ARexNN364bW7g8ogFjE4+Tdm+FRiLy3EJqQMtLhklbmzhc2BtHqrmS5kgZNeUrayedFB
         PHAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797779727; x=1798384527;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DAkxv+/VwVFZ6rcD1CoK+19jxQZSswhJn5823D9J8ik=;
        b=ard1+e6ZKHTg7gnuQrlLi0WvxCYufsRpmkDIMxJXjcKUatmpuhXcSWAVlMtZmv3VLA
         lVCqEM5fzU246YEIGp8kqm7AdopBzsfHVX2YdaejAWFPxyLkcpCsxmdIcF1i1r5ES/DX
         XIzCMSpzHFXKSxVZTCH+Ug6f2F4uJPIkQXycANdPebl4X9GsesYVFsjzbksibUpi6zCm
         KpjftXhDSLlIyIsnvMbi1x7rYF0lT0DBP0QnBbJXE8VsZTbufzCfytwxLvkH+2+raTb5
         pSAklXqAAXPAMQI7aSmB+abOK0AVgPTmgX0KLNdQbfFArBY8nEBo3MC/Wc/xCUxJgaj0
         F+HA==
X-Forwarded-Encrypted: i=1; AL+hErH0ZHHXx7tjJYtxG/QntRiP3xhc5k7C04JL3j3DGfaWFwSinGVC8fpTsWMVdb8uWiYC94n9sCe54lMD6Ana@vger.kernel.org
X-Gm-Message-State: AB4q+uFzZ8n2/iq/yC8c//gyB0y/e9O4+QyhI5x54o5/4zr8nhOKWehp
	JCVv5lCFMeREuGlOXb3FBawAroSwR5clL+xK6OFQvKmT0VrLYvMF+PiV
X-Gm-Gg: AZFdTZesD4GT4npREzQ13Q+CDJuJzdstL5AKfmJXsNBaRi2ZtOFj+f/d2Jvv3Zsr+Zk
	swb+0QyC97TWIYPBJH7mri1hB/C7x7VUjsVbLGo8urWUkag9Mf3a0UjOv+MOzVnJcUY+BotQ2XF
	0+LiZWPSQe3GqhPQg2QBsUvJJVqsivhS7qA/wKiFCKDtBSDtmEAIHT3i9ZutrqvzoCa2x1GG+Dv
	rHLtMwP9yEwTGZu23Pw104sJ2V7szcTf+wZCmKrq5OrhHcNyoAq+Got1QYxS/mHW3x5Q4CCTvJb
	l+h0WiH/83UOmx/MaC49wwz2+KWKGxiJbOazIJfXbald0XGnUYQq9jAzltPzXOVQmjXvcmfY0X2
	m8Qd91vrQ/qfgqnCveRaijmiXT5pmKL1tVwwdRZu94OZVFr4ejIO50sAh8YY5JDlJzp5qe+zuWd
	3B+X0orw9alLPCfQOmf6Oj5/PWdDBKXLzLT1oJctunBzd6OvGs35gwXURCPWSiw1PRl5osgGxpp
	+ZKOOOaqxxk4ih6+OXxcpTda3MrSUelRAv9grD+WCgpxq7oFe85qbUNbVp5Le3h+pzFCFubB+xj
	2oHCsk63xoBbgcnt3HVb9OUj/wDF5qgu53bBTGjORCWO/Wr67Dc7ZikiaZIrQsa6/bXCX8XiJB6
	Ah/Se8pc7t3wbkNV9xW1XrtHDNbN07CuX
X-Received: by 2002:a17:907:9628:b0:c40:80eb:c543 with SMTP id a640c23a62f3a-c599c20d798mr256820366b.4.1797779726945;
        Sun, 20 Dec 2026 07:15:26 -0800 (PST)
Received: from localhost (178-84-201-199.dynamic.upc.nl. [178.84.201.199])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a438e45sm113786166b.4.2026.12.20.07.15.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:15:26 -0800 (PST)
From: Amir Goldstein <amir73il@gmail.com>
To: Miklos Szeredi <miklos@szeredi.hu>,
	linux-unionfs@vger.kernel.org
Cc: fstests@vger.kernel.org,
	Zorro Lang <zlang@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	Jori Koolstra <jkoolstra@xs4all.nl>,
	Gao Xiang <xiang@kernel.org>
Subject: unionmount-testsuite: update required running fstests --fs overlay on v7.5 for-next
Date: Sun, 20 Dec 2026 16:15:25 +0100
Message-ID: <20261220151525.158578-1-amir73il@gmail.com>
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

Hi All,

If you run the fstests union group (-g union) on linux-next or vfs.all,
overlay/100..102 and overlay/110..113 now fail with:

  /vdf/union/m/a/dir101: Unexpected error (expecting Is a directory): Invalid argument

This is an expected result of kernel commit 4593e2ce0ca6 ("vfs: return
EINVAL for O_DIRECTORY opens with write access"), queued for v7.5,
which changes the errno of O_DIRECTORY opens with write access from
EISDIR to EINVAL.  It is not an overlayfs regression.

Please update unionmount-testsuite to the latest master (419fc7c) [1].
It moves these tests to the skipped weird open dir tests, so the suite
passes on old and new kernels alike.

Since the last announcement in 2020, the master branch also gained:
- Support for user defined mount options (UNIONMOUNT_MNTOPTIONS),
  where "userxattr" implies --xdev
- Support for an erofs lower layer (thanks Gao Xiang)
- Skipping of non-reliable tests and tests whose results depend on the
  kernel version, which are not overlayfs specific

Thanks,
Amir.

[1] https://github.com/amir73il/unionmount-testsuite

Amir Goldstein (11):
      Relax layers check for older kernels
      Add support for user defined mount options
      Let "userxattr" mount option in UNIONMOUNT_MNTOPTIONS imply --xdev
      Allow user provided options with or without -o
      Auto enable xino also on kernel < v5.7
      Skip non-reliable tests until they are fixed
      Merge pull request #6 from hsiangkao/erofs
      Skip weird open dir tests
      dir-weird-open-dir.py: adjust to upstream kernel
      dir-open-dir.py: adjust to upstream kernel
      Move write access open dir tests to weird open dir tests

Gao Xiang (1):
      Add support for lower erofs

 9 files changed, 182 insertions(+), 108 deletions(-)

--
2.50.1
