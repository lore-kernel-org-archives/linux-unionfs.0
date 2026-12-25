Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798189532;
	b=V56xl/LQ2FEPyr+dlAeeLGqsPinBihj762gonX31pKRDqED3205IFQhnjyDk9i0CmlD7
	 rnO4Nttybx1/VmcgBcVxdVt9Y+4Xs/NxGyqHqxA8bYz6CMqygVDXFiKbfL7IfdOwpeSNJ
	 58teDWsjHPZkJlYCPPg1GkCzB6wYAl3KE4Cfq3sb4EP+zwE8gYuMqcWGeBv4CsuH/LUhJ
	 bHwDpFdHRihOI1Apbh0wx7pz/GaoXD2+/By7LXWuD5MYKvgxij2qU/chbiIwXYvKMlrjh
	 DDZLLQoJRclNfLaaNzoigSi+uexJO/ZiHVyUqGwCaw0j/JGc/+8XVYB/F6XgfWG4odQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798189532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=LlYXe8xhCZxmLwQn7n9dF7k4h5IhYvH4pmDFWkn/0Es=;
	b=RK4GIQSSFLQcSJdHHSx797nuH52UnUr7S/FAPk6hSU51SKxuoyl9UBslmAH8Gkw9330U
	 VAssklgPFwBoB9SwCaQ/P0fEDFt1p5QhSInKS188tpsag/p6mBTcE7k542kiQhVpX35Lf
	 Mxt8OqTDb+5wOYKnXccUEx6DBGixg6MhJDoGLDqPCrLXeSQa784UqI62f/n0GBwsDVFPP
	 ID8Mx+HNzIA7oGZn+qBT8952coSdnkz/h20C7FComaVsrwHxdY6USnI9dMVbHoT2kgp3q
	 ioqdKL6866cJFylm/iwNEQYvFAd3FXZUDMt20ZOZypw2qxNpwrjxxFHd7P6lw/1OOZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="sCpdTQy/";
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09ED3606A31A
	for <linux-unionfs@vger.kernel.org>; Fri, 25 Dec 2026 09:05:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09ED3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sCpdTQy/
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f743644693so20894505ad.3
        for <linux-unionfs@vger.kernel.org>; Fri, 25 Dec 2026 01:05:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798189531; x=1798794331; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LlYXe8xhCZxmLwQn7n9dF7k4h5IhYvH4pmDFWkn/0Es=;
        b=sCpdTQy/HNjlXWCPNB74AGT90d7EVYT720uaVyIwyJaDFaPavBKQ6hozFkBgQeNbIF
         oMf/61fGM0O02ELOSW02yJjzr3pna1m2gTdSR97PyPTD+DJXgwz/Kf8hTjGTIMrfYf/i
         IuYW5QiA+mfPtrCAuUGwpEiQCR/sTFCzhbairdURcn1mP0ki0ylnVddwfcnv7CXnrlT3
         XNxhkm352XxphKS4wgPpkPYwuUZLWmP+awQgbn9X8GODxEMFFZLVegxkPkAa3Wd2DVcM
         L9OJl5xLDHVNg340HRUUdTet2pfhX76tT3L5mE6Kjlt7JjWyx9ZS8jaftHnE9wRpUv2M
         gczA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798189531; x=1798794331;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LlYXe8xhCZxmLwQn7n9dF7k4h5IhYvH4pmDFWkn/0Es=;
        b=AYUzoF7FFWE8FYWqXl1F/jkzvn3omER436IRY28wX9mdkMFPRz7ex/Fu6wfwvQFfHn
         wNnERrVHrj3TRycMof6LKUsgCmFEWcoPilnvg/+tu1BZ1jTfgda9h0hX2/aDHxsdMvNW
         mrhjlrlXk1F3RSXuql5nwZuNZpCW9VhOAuE1WGc5YrPCgzQNwaklDrZmms6vEV+YzD6T
         0qhuunJKCx50Yk1AHAUqmHsgFTLYLxByBrCpZOysInCW9cE1k57H2soy3ydsCva+Bn0h
         iQLjLQWPRUxP5BDuEWkYXeqLvja8iUi4o5eYPz2Ky+quirO/lmtEgWaA7NG8yg4W51LC
         1vww==
X-Gm-Message-State: AB4q+uHEJBwRtXxSnwB55p6s33qA7zzmUalbFxPZTYHZ8MX5O8hZJOzh
	RCqQ9SQ0ZT1SDzVJ2vIQfuoX7MPOgxIoxhxXZ7TLG4tcMHnKV5XJZPhP
X-Gm-Gg: AZFdTZcPraN/abOjDmeSx1GuKp5to7ahOJa+WQfWoqa9eiwWlCDyScr9FeVx1do7+NM
	ccT0SGo+oQZ45FXkAx/k7MfjDSY42iUxTEw/MdZRIQZMgFDXGGh2b98zeF+QjtAcyIN3nxdV53O
	zRLWBwjloFslTckCSg+JJCCfPR5eRHUj8/eg3L04f1jEsq67FsOq+c+Jva9lxMUtGR8gvYAyiVx
	Oa7ehlQDw01T756pvVHg6UOMxKs4hi7XULxk8hwDVnAxcv/Vzlo+7xbbQaKjyfAvC9OsS6KsAP3
	48Z4F3bCPCmjqe5lSlk4pmqJiVj02x2aU2MXvLuL2KNvtKAPa4l+C6Uvb1pbd/CNW/2IXW/CQnz
	cQxa0+QoHghCwApr0yaox53xv67mAQQ8AAITl2HQ6hOb/xW4vHsf38oGVQLqEGqK0Z/+kI2qNSb
	KG45USyLGPzfE6CpqayLO3gN3O/k2yDwL2DPoz5ds0SUSDNo6pQl8dvwselj5J6cmaOTAOjSdXZ
	EUwpjBXddl2rfgC0gzPuRBzOzOeMZlghcDxirZaf+VHnMDCxaQYmuBzqCkSlMUrEL8FReClS7Ew
	DCpJ39iKXMaXdbzSb7r5myay7T3Aiyl5FG6KkY/ZrsBDkA==
X-Received: by 2002:a17:902:d54f:b0:2e9:3dd2:a8fe with SMTP id d9443c01a7336-2f7722e886emr102084225ad.21.1798189531281;
        Fri, 25 Dec 2026 01:05:31 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm131096235ad.19.2026.12.25.01.05.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 01:05:30 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>
Cc: linux-unionfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC] ovl: converting ovl_iterate to shared iterate_shared?
Date: Fri, 25 Dec 2026 16:05:25 +0700
Message-Id: <20261225090525.468519-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

Hi Amir, Miklos,

fs/overlayfs/readdir.c still uses WRAP_DIR_ITER(ovl_iterate) because
ovl_dir_cache(inode) is shared across open directory files and relies on
the exclusive i_rwsem held by iterate.

Is converting overlayfs to iterate_shared (with a dedicated per-inode
lock protecting the dir cache and its refcount/entries) something you
want, or do you prefer keeping WRAP_DIR_ITER for now?

Thanks,
Cong
