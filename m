Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798181928;
	b=YG1TJiBFB/zhPXUHcpCJfctMev/BnvjY62gjDRsoBvVf+l3XX6kkR9jguogyBnzD3KsO
	 Xx9Tb/7azdi2lyf65jdKbdYXnPFUyGynHI7MBZt0kdaXmmic/ediQv9CbXT0mdUG1XmGR
	 K4FmBBWkG1HP6xl2OWOgG+dWUchS6qxJpovZDjB73/YZD/QNxbQV0mdPSUtwY8S03BGwc
	 Hu0nN/lFGA6FC245TQ38k0j0zMy6GTxwrSTlrit+wMLV9aKlAZb8aCfeAeWrMgcSMbhDh
	 hXnCb2ZCaYkV9d6HxbK+dwpUR8YPGEP/z6+sVI8YmTDuHRAbPI0Gbqy/swfJQ6XjwbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798181928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=26j886R82dgM/eS25D17pNZ1Stjcl8pU9K9wVpRojv0=;
	b=Z2QJtTLcrO/PdFhQDEgSQ6A0SBA80Fl8/NsZgKH4dv2tEdGkQDC/fh9DZKbbYdM0hY3n
	 H0MYThJSGnT5H+u/IOrj9f20Nk3xnpT+nTqLEvaQpZPofJve+ipal9qe+A3uphEfFuyYO
	 9ZK/L3QJ0MRNqSLqq3D58Y5Y58RMfDLE434p1587yzzI/6AXErhKOZjrmqgcKQgyc54Q2
	 wULNgTzSmqN4udw1POnvV7gfyV+P94/f2OFWh6bh67R2IeZalf5oJo3aTyxl2ZGohDirw
	 ucKRI4K1An1DQIpmo5vQ2JT9GOYndTpL6yIZT3YyHYPXJsrpNOtK2+DsX1dFJrmlcOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hZHPE1DE;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 888A2606A31A
	for <linux-unionfs@vger.kernel.org>; Fri, 25 Dec 2026 06:58:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 888A2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hZHPE1DE
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38af265f23cso6884372eec.1
        for <linux-unionfs@vger.kernel.org>; Thu, 24 Dec 2026 22:58:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798181927; x=1798786727; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=26j886R82dgM/eS25D17pNZ1Stjcl8pU9K9wVpRojv0=;
        b=hZHPE1DE9M9f6miQiN+5owfC9B7/ZVU0vEVMT3C1BKgHaIdKqWNfYj5+gwi4G75mKu
         RQ/0MJ0FyTh9LNyYrMqZICesrC6cxDZsyXI4H0sv+slg2VzTKbB7KdvNNR197FK17rCg
         kMY9bR+7U76MH897aMUjOoCX+xV2bj61Uiw4hE5xROhUaX1Xa3FayFG50kriYk3Oym4K
         HxHD3xEQFjOX7RCO/nIhkVOptqcOa3TMtKxiTvIirtGOpSdedbRTEVwKBV2jDFZu7dHx
         k4gmS6aUy/d7xhTdTImemx7IiKp/930k2lCYZgBINtNtb5D3Rk4Tm0hf5N0fznUwWXGw
         Vxcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798181927; x=1798786727;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=26j886R82dgM/eS25D17pNZ1Stjcl8pU9K9wVpRojv0=;
        b=zc6SHlV/zgLYCwQsGl0QGdzMq22xemUNQikhJf5sN81W0R95z0bKyDr0jCl4qChSG0
         rtT2MCDAWcQ76ImC814xYEiIVNA0tXjC80C9PChE9DEkwEIIAoLD2v2qG6FZ15B9iTe7
         /eOYXY8/G/xmFMIPRgqO805DlRIDlMQIjLpSSGqkJDgo3TIscNGV9V0f4RZri0ajGn4Q
         srPeVkxOssbsr21+z/nyEcEIv79tjUFFhpsE7vDbbPm4q0uRGTZVX3qUbrY73eRYlSO0
         LoUSKOR6NEo9FbPHUDc1jIqv2LAAyehqWCT5N55/ctOzcg6p7XvU+oiI0QeEJfjeK2+0
         FNIg==
X-Gm-Message-State: AB4q+uE2BEvxa+VX2RuBupSD0bAUWSqdamZEWsrTsXe+kld/s4LTJiaX
	jcD0RX8l+W7g4tjwMlRgYlCF2TxTLa5GpB6jf/A3ZXe2ZntW64i1N5UUgTh2au3Fx7M=
X-Gm-Gg: AZFdTZcfRx54PTN/V/uKJIAAqWLx3CF1b58/Gn4O41JpGSWhACoDFN115Lrp8sHSdit
	D/kfGrYu7BFItuRNzkVgEeIe3k9DMpkBRn6ZmxbKgzk1X3PcBCC1uizhnjbGCCb/45lysXfb/JU
	3VeDJ9y9cxC7w8nUO4bpVlUVLk818oyR6K/XBzdbt8FYgKkE8+G3h9uc2C0tCL/mwBQ6JqY0MG7
	kmytJ2djI2h/HLk+ZaoQnBe3MR3YT/3qnrBvhf5Y4xi6rqneQ0cHMbaMxTBLvW53O8u7vj6AnEh
	vbYOPpAOkZ4pqjlaOKtejWiT9PC/FBub0P2uxn3VTBYGmF47iAjDDcoKCHaV9x8oy6a5VOJVJvH
	tVJRR6deH4g/IEjcSHTsCmMYJeeeJzG0HTRYZ4T/dQawVXeN2BUT1/ficV7gAeV9s/c4O9+P6iJ
	BsuWGS2SldOrw29eLvk/gHRsTEVkN143oceJnWWfyhM709iedLYHZlurdGHxQM1MbklBTBgrbIP
	2VX6BG/FjsWoRBa1xRq3VCvxzQgDXfd9LtErTu07ANnmO6CgWCNoIIFczMDiq8Wx6T0TZZ5R8DG
	0qyzzLI4wWuLXUtU1xk9MLG3LOZNYr0NafvFyZtED0Ze597D2zMQqWlMTpQ0/UlhayiewDCysoz
	pmCsIUUzljkxaS3mtkPca7G5RMYztxPRBRw+tGeeKvqlhMQ==
X-Received: by 2002:a05:7300:7312:b0:369:1401:c5c2 with SMTP id 5a478bee46e88-38b27835644mr14254704eec.26.1798181926445;
        Thu, 24 Dec 2026 22:58:46 -0800 (PST)
Received: from LAPTOP-NTHRMJ1N (dot1xs1355.14-192-19.wlan.ms.dendai.ac.jp. [133.14.197.75])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a363e7csm57222872eec.17.2026.12.24.22.58.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 22:58:45 -0800 (PST)
From: JUCK-Kurohasu <rinkairinne2.28@gmail.com>
To: linux-unionfs@vger.kernel.org
Cc: miklos@szeredi.hu,
	amir73il@gmail.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	"JUCK (Kohei Shimo)" <rinkairinne2.28@gmail.com>
Subject: [PATCH v4 0/2] ovl: keep one overlay inode per upper inode after copy up
Date: Fri, 25 Dec 2026 15:58:29 +0900
Message-ID: <20261225065831.1110-1-rinkairinne2.28@gmail.com>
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
inode, when a lookup of the upper cannot find the origin of the copy up:
in a mount made from a user namespace, with a lower fs without export
operations, or with a lower fs with a null or conflicting uuid.  The names
then differ in st_ino and do not share flock() locks, POSIX locks or
inotify watches.

Patch 1 does not hash such an inode by the lower inode in the first
place, and patch 2 adds a selftest.

Please do not apply v3.  Its patch 2 can lose data.  I reproduced it by
adding a delay before ovl_get_inode(): a lookup of another hardlink of a
metacopy file reads the metacopy xattr, the data is copied up through the
first name and new data is written, and an open for write through the
other name then copies the lower data over it.  With the same delay, the
new data stays intact without the series and with v4.

v4:
- Do not rehash a hashed inode, which was not RCU safe (Sashiko).
  Treat these files like a lower hardlink that will be broken on copy up:
  they are hashed once, by the upper inode, on copy up (Amir).
- Keep st_ino constant across copy up in these cases (Amir).
- Also handle an origin xattr that cannot be stored: noxattr, and
  symlinks and special files with userxattr (Sashiko).
- Drop the metacopy patch.  Patch 1 fixes that case too, because the key
  is the upper inode before and after the data copy up.
- selftest: fix the review comments from Sashiko (detection of overlayfs,
  use of enter_userns(), leftover directories in /tmp, a config file,
  explicit metacopy=off, skip without metacopy), and check that st_ino is
  constant on copy up.

v3: https://lore.kernel.org/r/20261214121529.1640-1-rinkairinne2.28@gmail.com
v2: https://lore.kernel.org/r/20261209140952.883-1-rinkairinne2.28@gmail.com

Two corner cases are not changed by patch 1: a metacopy file from an
earlier mount with an origin that does not decode, although the lower fs
can decode file handles now, and a symlink with userxattr,index=on.

Testing: v7.4-rc7 under QEMU (x86_64), with lockdep, KASAN, DEBUG_LIST
and DEBUG_OBJECTS enabled; no kernel warnings.
- The new selftest fails 6 of 13 tests without patch 1 and none with it.
  As an unprivileged user, its 3 user namespace tests run and the others
  are skipped; 2 of the 3 fail without patch 1 and none with it.
- The tests from v2 (index=on, a lower with a null uuid, a userxattr
  mount made by root) and the reproducer in patch 1 pass.
- unionmount-testsuite passes with and without patch 1: --ov,
  --ov --samefs --verify and --ov --meta, and with a ramfs lower (a local
  change in set_up.py) --ov, --ov --meta and --ov=1.
- Not tested: fstests, and the cases where the origin xattr cannot be
  stored (noxattr, symlinks with userxattr in the initial user
  namespace); I handled these from reading the code.

Tool use: the code changes, the commit messages, this cover letter and
the selftest were written with an AI coding assistant (Claude), based on
the reviews.  The test results above come from runs that the assistant
made in its own sandbox, not on my machine.

JUCK (Kohei Shimo) (2):
  ovl: do not hash non-dir by lower inode if its origin will be lost
  selftests: add overlayfs copy up inode identity test

 fs/overlayfs/inode.c                          |  54 ++-
 fs/overlayfs/namei.c                          |   3 +-
 fs/overlayfs/ovl_entry.h                      |   8 +
 fs/overlayfs/super.c                          |   2 +
 .../filesystems/overlayfs/.gitignore          |   1 +
 .../selftests/filesystems/overlayfs/Makefile  |   2 +
 .../selftests/filesystems/overlayfs/config    |   5 +
 .../filesystems/overlayfs/copy_up_inode.c     | 319 ++++++++++++++++++
 8 files changed, 382 insertions(+), 12 deletions(-)
 create mode 100644 tools/testing/selftests/filesystems/overlayfs/config
 create mode 100644 tools/testing/selftests/filesystems/overlayfs/copy_up_inode.c


base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
