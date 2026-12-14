Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797250540;
	b=OxbrXLmlorQrOfVb7PGnclAW0ImRAjVTR73MRpYV6EVaUS2akYoUFTUR2D7dMs46AKF3
	 pQWX6izBrwHnjbbeiNrvlg+SapF7KDqfHiWYWZw36qkTuXSS4/7jMl7K2IF+V5uy/cQMM
	 ZinIV6wMCMSx6ShW9PSFVizcO4QeWOu9ZgmqtAlTDv9JjFyjhlt6gW5gOBVY92zfIhIaX
	 Kcri2o3MnyHlrSXeapjtY3B0ZiSfo428jIeDQh2q/kYqUgNR3erc78EcOIW5OXtnAkGLr
	 +DPbjb2tWTT2BYh4xlhBBJ/RYhCqWRHUn7eGl6YtlSIm4Bn23QMDkJVozfN1VNYnFwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797250540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=RJVJAkw91hZxL004nM2a+sjr+R+ggqpNZXTzqu679vQ=;
	b=z0sad1fgSW0m0ftntAUHFliBLtiAZRhm0ncqwcPvn7EK6WnskMOjxu8CHLU1qPlrW8Uc
	 A4lMPedgmVe8u5JPMSvoG83VCKLI50BMaOcDdlTDV1KYWnIWB6GU6ZkFzkNhtyfCb9wiP
	 +F50ZIgCujzJOmbLDgYOW/PuYT9JltOJ8haVrawY9cVaJR/yZIxlo3DGD750xVBJSAwyl
	 4lOo1bMPLcyUt00HcNEWTtBbvtE0kdvUWm3H6Rd7hcjyilC0pOkavr7PdbsR1QP/K7P3E
	 LaWARKKNacPB7BTLSVMu5r4sEYhd888EdE+aUAPLG1DEv+7dClwq9LiIlwCynzBHnhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XcpJtHu+;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE2DD606A327
	for <linux-unionfs@vger.kernel.org>; Mon, 14 Dec 2026 12:15:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE2DD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XcpJtHu+
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-389abda70cbso4252595eec.0
        for <linux-unionfs@vger.kernel.org>; Mon, 14 Dec 2026 04:15:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797250539; x=1797855339; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RJVJAkw91hZxL004nM2a+sjr+R+ggqpNZXTzqu679vQ=;
        b=XcpJtHu+HkZ3PCCk2IE3F5TMEmgndCO88r3w+i6SKK8Tzk3bvLRyg9GhIDHW6Ha9iC
         cYydCazTXsaFVLdZNiQWMw3JG5yxzVgLmMLWD+PuPzuk4187MDglv6jft7IlWoH2b5uv
         pttPwQAPSAi1xdTSC+YhmrVxH8D/qtAtFbiXNjRlmHCNalR95LddDmbM6vTj6bSXSrk9
         id2uAO4S4SrGz73blDr5MUyIYTBBBEzVzDGWoR1s/a69XxZEQv6y41z7uAjCes2cbIfb
         gR5Kw7FhsB/CclN3gOI2v9IsyosGUEW0F3CeNPrBb43smkj4H/eL69/8qKWjosLnlO3I
         WCzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797250539; x=1797855339;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RJVJAkw91hZxL004nM2a+sjr+R+ggqpNZXTzqu679vQ=;
        b=0vNdqmHMyXikYvKLkaO3woDGRn3QxA279ot4ZP+63gl0/j4qQZRePPiT0CuxE20IdS
         TJcz0In4w9ObIFKSPPgUWPXKtQunrT1RDYIl8u03kegGfk0zYn+OBhNqb33cQXHJMBqc
         l8GxE9r56l37CK7AMNmH4YSrZpAk1TzR2zm7hD+gp3n1l+ZoCJaZX4WhVMIQWDKlFx2l
         RmWgUki4ixF2BuF1qnpquhfJ2XQm+D/Lu/C+DEgIz17EBXl7DJZKuhQL9GzMpF2cptLV
         SVt9j608D4GyyBnzxQZzRCNGyHyI42sm2Cc4e4c3Q6CYnmdGp8HvKpedJrXZwFIuthtf
         uI/A==
X-Gm-Message-State: AB4q+uGEjGPCBVtMMSbGfzJ6Jj+8bqpWCCwc9F6VFbB3SvjN/nb+PRSe
	wfR48cpJZcl4WCabNhDjxaXoqZOldpJ6eKXR3mKRbcFAxndxNxjkPfm8cNbVRI0gS5Q=
X-Gm-Gg: AZFdTZfmFob57BOzSzjVJxrmXd37iRJ64CYb1CNMdsMJ5azyH2qLBiqy31vkImTkejf
	ZHgGBxSxfarEJx7QGxSYyzp9z4ufM4g0oomX5dd02flaVEvqiIQppM3Srh9FL0XuLv4lHsj5lN7
	nBAvOHHi2nMS+cfTQPFX/om7gJG6z12XVN6xKAvl4mcJ/lciaH5P7qMSGaNMXeSg0VvelN7B87J
	oO8W3pfSVbTKnap6INQCFm7imOSlbv7qYlL2E9zJH7AGIkKQgorIhlN3lhZD3yd3lGVniFRamU9
	2oeRZVwm4lTMUo7WjKy4HM+relO9OESg+6bLfHdvI0HDKQwx38PGgHxrQho26F36o16DWyBvkZ3
	joORLUrOpgcMLo3el5WeTB+Vsb8Mx3hrXSv3a3Jg8TUTQObirMJr2g8WKHmurO73df4tiED15xL
	RMtL8J88oM7NSzvJ+D8YfivIyvfT6okzY9tPIHo4B9e+ES5vUmhhPFHjBKOTMhzgIE8144Guv+h
	eU4O7MZH7KahdIRK6GLboe8RlarKLYw5f3CEUVav9NbfwmZw0+L1FPJ9lUy7BcNIduKCjlgxsaD
	MYVTj0oVmg8nvhaWZTZUgb9txcWUaZPHsNqD8bdm591DANnTFwqSpJQQ9iYW8yG5xGo20UL5JQx
	eHyV2S57TVBfMBMn8wlTkg7WCro0zEoaA
X-Received: by 2002:a05:7300:b505:b0:387:58bf:9f57 with SMTP id 5a478bee46e88-389f63c86d1mr8332481eec.17.1797250538885;
        Mon, 14 Dec 2026 04:15:38 -0800 (PST)
Received: from LAPTOP-NTHRMJ1N (p13602176-ipxg46401marunouchi.tokyo.ocn.ne.jp. [153.189.178.176])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ab3f0sm24734570eec.11.2026.12.14.04.15.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:15:38 -0800 (PST)
From: JUCK-Kurohasu <rinkairinne2.28@gmail.com>
To: linux-unionfs@vger.kernel.org
Cc: miklos@szeredi.hu,
	amir73il@gmail.com,
	shuah@kernel.org,
	vgoyal@redhat.com,
	linux-kselftest@vger.kernel.org,
	"JUCK (Kohei Shimo)" <rinkairinne2.28@gmail.com>
Subject: [PATCH v3 0/3] ovl: keep one overlay inode per upper inode after copy up
Date: Mon, 14 Dec 2026 21:15:26 +0900
Message-ID: <20261214121529.1640-1-rinkairinne2.28@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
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

From: "JUCK (Kohei Shimo)" <rinkairinne2.28@gmail.com>

Hi,

After copy up, overlayfs can end up with two overlay inodes for one upper
inode, when a lookup of the upper cannot decode the origin of the copy
up: in a mount made from a user namespace, with a lower fs without export
operations, or with a lower fs with a null or duplicate uuid.  The names
then differ in st_ino and do not share flock() locks, POSIX locks,
inotify watches or the ETXTBSY check.

Patch 1 rehashes the overlay inode on copy up when the key that a lookup
would use changes.  Patch 2 does the same when the data of a metacopy
file is copied up.  Patch 3 adds a selftest.

v3:
- Factor the uuid check of ovl_check_origin_fh() out into
  ovl_layer_bad_uuid() and use it in ovl_copy_up_lookup_lower() too
  (Amir).  ovl_copy_up_lookup_lower() now takes a has_origin_fh
  argument, so that patch 2 can use it as well.
- Comment why the window between remove_inode_hash() and
  __insert_inode_hash() is harmless on copy up (Amir).
- New patch 2 for the metacopy data copy up case, with its own Fixes
  (Amir).
- New patch 3 with a selftest (Amir).

v2: https://lore.kernel.org/r/20261209140952.883-1-rinkairinne2.28@gmail.com
Report: https://lore.kernel.org/r/CALKwNC8aXi+piJnC_FKdUcF+j_N24Ujq5V=JnsOGmxYFUjtEYA@mail.gmail.com

Question on patch 2: if a metacopy file has a hardlink on the overlay,
and the dentry of the other name is not cached, a lookup of that name
that runs between the removal of the metacopy xattr and the rehash can
still create a second inode.  That lookup no longer follows the redirect
to the lower, and the inode is not yet hashed by its upper inode.
Rehashing before the xattr is removed only moves the window the other
way.  Patch 2 reads the origin xattr before the data copy up, so the
window is only the few instructions between the removal and the rehash.
This comes from reading the code; I could not trigger it.  Is that
acceptable, or would you prefer another approach?

Testing: v7.4-rc6 under QEMU (x86_64), with lockdep, KASAN, DEBUG_LIST
and DEBUG_OBJECTS enabled; no kernel warnings.  As root, the new
selftest fails 5 of 7 tests without the series, only the metacopy data
copy up test with patch 1 applied, and none with the whole series.  As
an unprivileged user, its two user namespace tests run and the others
are skipped.  The tests from v2 (index=on, a lower with a null uuid, a
userxattr mount made by root, and the reproducer run as uid 1000) still
pass, and a metacopy file with a hardlink on the overlay keeps one inode
after its data is copied up.  The reproducer in patch 2 gives
"test -ef rc=1" without patch 2 and "test -ef rc=0" with it.

Tool use: the code changes, the commit messages, this cover letter and
the selftest were written with an AI coding assistant (Claude), based on
Amir's reviews.  The test results above come from runs that the
assistant made in its own sandbox, not on my machine.

JUCK (Kohei Shimo) (3):
  ovl: rehash inode on copy up when its lookup key changes
  ovl: rehash inode on metacopy data copy up
  selftests: add overlayfs copy up inode identity test

 fs/overlayfs/copy_up.c                             |  37 +-
 fs/overlayfs/inode.c                               |  23 +-
 fs/overlayfs/namei.c                               |   7 +-
 fs/overlayfs/overlayfs.h                           |   7 +-
 fs/overlayfs/ovl_entry.h                           |   9 +
 fs/overlayfs/util.c                                |  46 ++-
 .../selftests/filesystems/overlayfs/.gitignore     |   1 +
 .../selftests/filesystems/overlayfs/Makefile       |   1 +
 .../filesystems/overlayfs/copy_up_inode.c          | 387 +++++++++++++++++++++
 9 files changed, 498 insertions(+), 20 deletions(-)

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
