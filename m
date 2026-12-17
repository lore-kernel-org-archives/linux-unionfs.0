Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524019;
	b=WSTMdP17dhwkWRQ5kmro8BDGXcYrwhD7WeGiq/L7InIAJYXHvqNxLzNHlxPKjLNmZ9Ew
	 v6rXbJcXUqZGfgD6pLDa9KHx7frGer5O/dj0OkIizPyups/3AMen8TYpXb24VYanzuo/z
	 bsCBHvZa14kEGnejnODO/ucnN7kizIzMbvwifHoC4TYa8dL553uIbN1bnrzf8BhomTZqK
	 CooINAog/nST/Rbp2Ki8J/sRK/HnbfdsNuT48AYLtwYZ0RN4LDLAhnmtFQIukxSZ3cMNC
	 Y4e1Z+E5neIMdX1p3nBuosEEgSuquZexeAQf+Exz8SON1Lp3cYMfK5uMrvPcPWydASA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524019;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=k9RLygEbh7mMzr2wr1icNF6+PRqIW22c98OWvHYIW8o=;
	b=hC/x30MbVE4HbwmX2ghIGFB+AhsmY4LRAPJDTMzDZZ4oyzWjl19H+al8MRQXedpuNPpU
	 HXe51hkzO6npU8T0KU722/ibg1gD/vJ0rh1KiZphPrhVD07KJq5kaJGRTIjebc8xVmJzC
	 ArAXnlZaS5BcyIzBLA5ThMtJqQghTIjgG2tU6dJsrPuyjJoE59yVfpc/jDCL+Toqz10Ot
	 S4orcWZmdykjcQLhXfC0l17FlKd7U6uCEdvjzCJPDbVUFg/MjN5RnlnFvqqMRxXo4I/OK
	 RByDI7w3JHIsZggGDXOfW2jGkoK9Gj+NCyk0xo/vLH9x7Vva01Am/nnEkz2u0O05j6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=LmmU9tlz;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="Ts4YNSF/";
	arc=none smtp.remote-ip=202.12.124.141
Received: from flow-b6-smtp.messagingengine.com (flow-b6-smtp.messagingengine.com [202.12.124.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56DBD606A329
	for <linux-unionfs@vger.kernel.org>; Thu, 17 Dec 2026 16:13:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56DBD606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=LmmU9tlz;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Ts4YNSF/
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id D51061300187
	for <linux-unionfs@vger.kernel.org>; Thu, 17 Dec 2026 11:13:37 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Thu, 17 Dec 2026 11:13:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1797524015; x=1797527615; bh=k9
	RLygEbh7mMzr2wr1icNF6+PRqIW22c98OWvHYIW8o=; b=LmmU9tlzALlGSSPtGv
	4wZm1qy6c+Lw8qkwPnlScmUMdqXlq73Pp+7BHMz2oSxfi+d8rAR88AkCA6q30M6m
	aaOL5xcrmv71KeVbxzOe3rzmp4KgENZPqnUfVYaNeTW16wBRy7z9jrhwL/I60qNz
	/tJEiKpXHxjAT12DCsp4FgVi2gSREP3Xc9+uquS0uegU/x2gfR79xKoeFDDW1l4i
	vcgPhKPLg1thb8BMfRyZFpQkrkMuAxuaGlSrVlW1vG9MmY8uzvAQ1QZQ/GwpG/Iq
	5u4NExBXsA0WZ2VOOnzvFg468xVydpUFb98SJs30Hqzde4BoTYUhhTi0B2/Qgcx6
	+v1Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797524015; x=1797527615; bh=k9RLygEbh7mMzr2wr1icNF6+PRqI
	W22c98OWvHYIW8o=; b=Ts4YNSF/53e5y3NeXcO3JbS6ijnGB2mRGg/M/Smsi1Oh
	HtT+G/j4dcz1e6qEt+3fuXAEQ7QTKWVd3Pya35mlPXvJfyxnEDvIPl5aYVCHg0xR
	tSmW8djZ3YkwwZD8Mv4+00cMLRdKLyZhs2HlcWTn9c73aYeb1bZxGhBfkoJlSIy3
	BCWyYuhWaOT6a2CkuxtePEH0TeYQc0XZHpwAZTFllkIHQn5yu6NyjVH1zORfocxg
	0mshRvyQjyaPyQdN9nXxc3VjmCtzTkADSatkXfhAlCbjs1GuFhrSn+Y4I1tn5xev
	lmXrynB5ETJnd1FvuMJTgXAnUtYWwvFhpQvM9z0Iuw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797524015; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LXVuaW9uZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:CVF1BeAQbYWL9vJjQMArX4N+om2g1eJpHLEz+sVVN2qfIuC
	4WVDzC4lnFTfyUJbL3apK6I9LoQGjAjepQrlUW8UZ1jn1g0drNM8cDURuMefLJ3/
	X4cJJipCGNVikQCf/nlIO9EOsDKtmNSJmRwddlyTJ54bGaD+Mf3/vWl1seK2oCen
	XyPY3ze0lLPDoqH0oNQRvx5KvohPJkRcsdgXDPGOD7RMjgWKfgtnvupgQn4ES/fw
	aLNoQIEK5SYuHJYiUylD+Mai6Ofpzh6B2/z9UYd8TvnAiTu0WVn1dkUGsqlMjSgF
	nunCnna8jSEo882LGIUu/WbX9fR99c1zKYbBEsg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:LP/JJ9gYEJEYUEcqMgeRNHBsTkKJj08ofWmnPyPHISE=:ndUJW7WsSpVhjKtTQZAFQayKzBkhL4kF1ep1t1Eqz28=;
X-ME-Sender: <xms:LQoka0lGt0JHCAlQzCVJrSZ4m6OF6aznUqx2pkFfojeFfaq_0J8RTQ>
    <xme:LQoka-pWCQa8BuC1SGX4Rp8jwVzWmw3NxY-z1PXM7MI5hUbGMEjkXw_fg2Numsm2I
    OrJ2Q9usAcT0xJkiGFrLYuroWkckxciHRh6VnzoJfZRuPcFCVrtWtui>
X-ME-Proxy-Cause: dmFkZTFWGx0P0C5ptQM0Bu36V6qr2jQ72yScGDF2Nj9c0cuUSiHwnhncyis9q8ZdmqJniK
    HGawm4v3zOPJoHyNlZ+ykCrPHWrLC8DtkksHmQApVhwOHZ9siiE8yAWcoUnKylaB7KkE5t
    ul8OOvozWKSLbQ1SRR9LvTW4tF8zYnSyqpoxpy7zzbR0TSg8WVEI6uFa3dGYYztxMkZZQZ
    fb7kghiaSuKS2hZ4K0XTQMVTYHok4nafW9y4NtNBbmzTA2CWkz8wQXutV22g1vQ+KwzwYb
    aExOH0bYEkC7exf2xq9JM4izeG3oIk4RpXQjBvXVxUDWLFR4MV+kv+laj8Awjv5XEjAMb5
    GDx8pIlQhoyhgXRNjG65G9cw1r7+f7X+DknhptTYZJl1C+zvVF13bF88PU74W9EfiVpaJe
    joGCOSOOkyh1E6Ii9YU+HN5IZymBvvjJAwBmMkymc2Q+5za6RQVHWAe/KzO/wMZAQEfCIm
    olCLShFhTBs/SHSNSxR8GUoGkXljnTDX5A8woymh4F73XiZwhJreSOlfVz7K5D0Yw9bSKD
    4+RUOxk+w05Gy/bh2KZ88/rHjCE62tKFdHGslVOscjTfHfkD2PSBhw00ou/AnKd/r15rQo
    8E0PMDlc+FJoHRhqU3yV2EDlIDQscDKOF6ixQLwlm8H/gKYeP03RH+CuiPTA
X-ME-Proxy: <xmx:LQoka7M9SJix7PyzTx710U0YLjBT3dnH7zsRrN2tZUIJpB1GLMMaAw>
    <xmx:LQoka0efn_grOxW9cO4YdEy_O4R16jsANDpACAnHLG5Lczrm9JaOiA>
    <xmx:LQoka1zaokqct1QHgzp3y5Q0PkWNxqhw1dt7lc1YGJuax7-9CToaGQ>
    <xmx:LQoka5000Q61uKT45Hqy7o3LJXbceMu3sCMGF0JIsGKCHlGAT89k5g>
    <xmx:LwokawSL_pCcG4zEFo3CdZha2u_jX0OmXRXCv0U_1_rIkwusy7HPFQEV>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 82DBEB6006E; Thu, 17 Dec 2026 11:13:33 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: A9ZMF3vZ4Uro
Date: Thu, 17 Dec 2026 11:13:13 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Miklos Szeredi" <miklos@szeredi.hu>,
 "Amir Goldstein" <amir73il@gmail.com>,
 "Christian Brauner" <brauner@kernel.org>
Cc: "Alexander Viro" <viro@zeniv.linux.org.uk>, "Jan Kara" <jack@suse.cz>,
 "Christoph Hellwig" <hch@infradead.org>, "Chris Mason" <mason@kernel.org>,
 "Chengguang Xu" <cgxu519@mykernel.net>,
 "OGAWA Hirofumi" <hirofumi@mail.parknet.co.jp>,
 linux-unionfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io>
Subject: [PATCH v8 0/9] ovl: only sync what was written through the overlay
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

v1: https://lore.kernel.org/all/20261027-b4-ovl-containerized-sync-v1-0-802e512379a6@toxicpanda.com/
v2: https://lore.kernel.org/all/20261029-b4-ovl-containerized-sync-v2-0-4e9f08e4a052@toxicpanda.com/
v3: https://lore.kernel.org/all/20261104-b4-ovl-containerized-sync-v3-0-8daa20144f53@toxicpanda.com/
v4: https://lore.kernel.org/all/20261106-b4-ovl-containerized-sync-v4-0-6ddde0b7dd8a@toxicpanda.com/
v5: https://lore.kernel.org/all/20261107-b4-ovl-containerized-sync-v5-0-d34b4ae57fdf@toxicpanda.com/
v6: https://lore.kernel.org/all/20261110-b4-ovl-containerized-sync-v6-0-43d1be16a4d6@toxicpanda.com/
v7: https://lore.kernel.org/all/20261118-b4-ovl-containerized-sync-v7-0-54f45743fe55@toxicpanda.com/

This is the design that Amir picked, a single list of the inodes that
were modified and one sync of an overlay at a time. It's on top of
vfs.all, and patch 1 fixes something in there and doesn't need the rest.

v7->v8:
- The xarray is a list now, and an inode is either on it or it isn't.
  The list still holds a reference, and the shrinker hooks and the work
  item still drop the clean inodes. (Amir)
- Syncs of an overlay take turns on s_sync_lock. A fatal signal ends the
  wait for that in syncfs(). Unmount and a read-only remount hold
  s_umount exclusively, so they never wait, and a signal doesn't make
  them skip the sync. (Amir)
- A sync holds s_umount of the upper file system, and does nothing if
  that's read-only or frozen. That replaces the trylock for every inode
  and the fallback to sync_filesystem(). Only SB_FREEZE_COMPLETE counts
  as frozen. In SB_FREEZE_WRITE freeze_super() has dropped s_umount, but
  it hasn't written anything yet. (Amir)
- A sync checks the link count again before it puts an inode back on the
  list. (Amir)
- ovl_drop_write() and ovl_rename_end() track the inode, which replaces
  some of the calls. (Amir)
- New patch 9: warn if an inode is evicted that isn't on the list while
  its upper inode is dirty, so that we find missing calls. I'm sending a
  patch for fstests that catches the warning. (Amir)
- New patch 1: in vfs.all, syncfs() on an overlay returns 0 after an
  error has made the upper file system read-only. It used to return
  EROFS.
- What counts is the link count of the upper inode. The one of the
  overlay inode can get to 0 too early, and v7 didn't sync the file
  then. New patch 6 keeps that one above 0 as well, because an inode on
  the list that has no links makes a read-only remount fail.
- A sync writes all of its inodes before it waits for any of them. With
  a task that keeps rewriting 1000 small files in the overlay, syncfs()
  on ext4 took 4.1s with v7. Now it's 0.1s, like without the series.
- The walk plugs like the flusher does, so a lot of small files don't
  make a sync slower any more on ext4 and xfs. On btrfs 4000 of them take
  153ms, and 112ms without the series.
- If the upper file system is frozen, the work item still drops the
  clean inodes that have a link. In v7 it didn't drop any, and a task in
  a small memcg could get OOM killed.
- All of the sync code is in sync.c, ovl_sync_fs() too. (Amir)
- Dropped the patch that adds write_inode_for_sync(). vfs.all now has
  writeback_inode(), which does the same. Its comment warns about file
  systems that rely on a later ->sync_fs(), and a sync does call that.

v6->v7:
- Redone without a flusher. An overlay inode has nothing of its own.
  What is dirty, under writeback or deferred by lazytime is the state of
  the upper inode, and nothing tells overlayfs when that changes. Up to
  v6 the dirty bit of the overlay inode mirrored that state on a bdi of
  the overlay, and most of what the reviews found was the mirror being
  off, or the flusher acting on it. The worst one: with 3000 files open
  for writing and the system over the background threshold the flusher
  of the overlay took 79% of a CPU going over its list. (Sashiko)
- Now the overlay only keeps a set of the inodes that were modified, an
  xarray, patch 5. Only syncfs(), unmount and a read-only remount walk
  it, and they ask the upper inode of each. Periodic and background
  writeback is all up to the upper file system, like without the series.
- The xarray has the marks of the page cache and a sync uses them the
  same way. ->sync_fs() without wait tags what is dirty with towrite,
  starts writeback of those and marks them writeback, with wait it waits
  for what is marked writeback. The one difference is that there is no
  completion to clear the writeback mark. Whoever has waited does, and
  only if the upper inode is clean, another sync may have started it
  again.
- The set holds a reference. An inode leaves it when it's unlinked, or
  when a sync or the shrinker sees the upper inode clean. The shrinker
  part hangs off the ->nr_cached_objects() and ->free_cached_objects()
  hooks. Nobody who walks the set needs a lock against anybody else.
- Gone: the bdi, ->write_inode(), ->drop_inode(), the lazytime patch,
  "ovl: report failed upper writeback in syncfs()", and the special
  cases for the root and for unhashed inodes. 7 patches, v6 had 8.
- syncfs() waits for the writeback of its own inodes, whoever started
  it, and for nobody else's.
- New patch 4: write_inode_for_sync() in fs/fs-writeback.c writes one
  inode the way the flusher does for sync_inodes_sb(), WB_SYNC_ALL with
  for_sync. Up to v6 I pieced that together from sync_inode_metadata()
  without and with wait, so that ext4 wouldn't commit for every inode.
  (Sashiko)
- Deferred timestamps are handed to the upper file system in a sync, or
  when memory is needed, so lazytime keeps working in between.
- syncfs() also reports writeback that the upper file system did earlier
  and that failed. The overlay inode remembers where wb_err of the upper
  mapping was when it entered the set, and a sync compares. An fsync()
  in between doesn't take that away.
- A freeze and a read-only remount of the upper file system are held off
  while an inode is handed over. If one has already begun syncfs() syncs
  the whole upper file system like before. That closes what v6 only
  described in the changelog of patch 7. (Sashiko)
- New patch 2: an upper file system with SB_I_NO_DATA_INTEGRITY, which
  is fuse, doesn't get relaxed. A sync doesn't wait for the fuse server,
  writing the upper inodes one by one does. (Sashiko)
- The helpers that set the impure, redirect, opaque and nlink xattrs
  track the inode themselves, and so does ovl_clear_empty(). A link or a
  rename that failed after them left the inode untracked. A setattr that
  fails tracks it too. (Sashiko)
- Rebased onto 7.4-rc1. v6 was still on the base of the earlier
  versions, and patch 4 conflicted with 4f61ff2ebfb3 ("ovl: use the
  pinned upper dir in ovl_fix_origin()").

v5->v6:
- Lookup marks a merge directory and its parent when it sets the origin
  and impure xattrs on them. (Sashiko)
- New patch 8: if somebody else writes the pages of an upper inode and
  that fails, syncfs() on the overlay reports it. It's best effort, the
  limits are in the changelog, and it's on its own so it can be dropped.
  (Sashiko)
- Left alone: if the deferred timestamps can't be handed over because
  the upper file system is being frozen, the sync of the freeze can miss
  them. They are written after the thaw, it's in the changelog of patch
  7. (Sashiko)

v4->v5:
- Added sync_fs_and_bdev() to fs/sync.c for the ->sync_fs() and block
  device part of sync_filesystem(), so ovl_sync_fs() doesn't open code
  it, patch 2. (Christian)
- ovl_instantiate() marks a new inode and a new hard link dirty.
  (Christian, Sashiko)
- Copy up marks the parent as well, and the inode also when it only adds
  a link to an indexed upper inode. (Sashiko)
- Dropped "ovl: make the root inode appear hashed". A fake hash stays in
  the slab object when the inode is freed, and the next overlay inode in
  it looks hashed. The root isn't tracked at all now, ovl_sync_fs()
  writes its upper inode every time. (Sashiko)
- lazytime got a lot simpler. The overlay inode doesn't get I_DIRTY_TIME
  any more, deferred timestamps are handed to the upper file system when
  ->write_inode() finds them. That takes care of the I/O from dentry
  reclaim, so this doesn't need anything from Jan's deferred inode
  reclaim series. (Sashiko, Christian)
- ovl_sync_upper_inode() could lose an error.
- Left alone: fsync=auto still goes by RENAME_WHITEOUT, no flag. What
  that leaves uncovered is under "Things I know about". (Christian)
- Left alone: if somebody else starts the writeback of an upper inode
  and it fails, syncfs() on the overlay doesn't report it. It never has.
  (Sashiko)

v3->v4:
- Patch 1 is v2 of Amir's patch. It has ovl_tracks_dirty() and picks the
  mode for tmpfs at mount time, so I dropped my version from patch 2.
  fsync=auto stays auto if it doesn't become relaxed. (Amir)

v2->v3:
- Patch 1 is Amir's, it adds fsync=relaxed. Only an overlay with that
  syncs just what was written through it, everybody else syncs the whole
  upper file system as before. fsync=auto, the default, picks relaxed if
  the upper file system supports RENAME_WHITEOUT. (Amir)
- Dropped the fake inodes and the calls in the ovl_do_*() helpers,
  patches 7 to 9 of v2. Upper inodes without an overlay inode are left
  to ->sync_fs() and the block device, like in v1. (Amir)

v1->v2:
- Dropped the superblock flag and the ext4, xfs and btrfs patches. This
  is all in overlayfs now and works the same on any upper file system.
  (Christoph, Amir)
- Upper inodes without an overlay inode get a fake one that goes on the
  dirty list, patches 7 to 9.
- The periodic flusher pass doesn't write the upper inode any more, and
  syncfs() doesn't make ext4 commit per inode.
- Record write errors in s_wb_err of the overlay.
- Make the root inode appear hashed so it can be on the dirty list,
  don't mark unhashed inodes dirty, read i_writecount with acquire.
  (Sashiko)
- Left alone: dirtied_time_when isn't set for an overlay inode that gets
  I_DIRTY_TIME from ->write_inode(). It only matters for the 12 hour
  expiry, where the upper file system writes the timestamps on its own.
  (Sashiko)
- Rewrote my commit messages. (Christoph)

What it does now:

sync_filesystem() writes every inode on a dirty list, calls ->sync_fs()
and writes the block device. Only the first step is expensive, because
of other people's data. With fsync=relaxed overlayfs does that step only
for the upper inodes of the overlay inodes on its list, and does the
other two steps as they are.

Whiteouts and the work directories have no overlay inode, so nobody
writes those inodes. That's fine if ->sync_fs() or the block device gets
all metadata to disk, which is what relaxed asks of the upper file
system.

Things I know about:

 - ext4 without a journal supports RENAME_WHITEOUT, so it gets relaxed.
   It's fine there, its metadata is in the buffers of the block device,
   which we write. I tested it like the others.
 - f2fs and ubifs get relaxed as well and I didn't test them. f2fs
   writes its dirty inodes in the checkpoint. ubifs_sync_fs() doesn't,
   but the only thing overlayfs leaves dirty there on an inode it
   doesn't track is the chmod of the work directory to 0 at mount time,
   right after creating it with mode 0. fsync=on is there for anybody
   who needs more.
 - A default mount that gets relaxed shows that in /proc/mounts.
 - A tracked overlay inode, its upper inode and the dentry of that can't
   be reclaimed while the upper inode is dirty, like a dirty inode of
   any file system. After that they stay until a sync or the shrinker
   looks. The shrinker only queues a work item that does the looking.
   The reference it drops can be the last one to an unlinked upper
   inode, and file systems allocate memory under locks that deleting a
   file needs. Deferred timestamps count as dirty, the work item hands
   them to the upper file system.
 - When a sync reports an error it marks it as seen in wb_err of the
   upper mapping, like an fsync() does. A file that is opened on the
   upper inode after that doesn't get it any more.
 - syncfs() looks at every inode on the list, also at those that the
   upper file system has written by now.
 - A file that is open for writing stays on the list, it may be mapped.
   That doesn't cover pages pinned through a mapping. A direct read into
   one that completes after the last munmap() and close() dirties them
   when the inode may have left the list.
 - An atime update puts the inode on the list as well.
 - A read-only remount of the overlay syncs it, so it now fails once
   with the error of writeback that has failed earlier.
 - The error reporting has gaps, in all of them syncfs() returns 0 like
   it does today. With the upper file system frozen or read-only we
   don't look at the inodes, so an error is reported by the next
   syncfs() that can. btrfs records an error after it has ended
   writeback, which can be after we looked.
 - Data that an earlier mount of the same upper directory left behind,
   with fsync=off for example, is only written by a syncfs() of a later
   mount if that has looked up the file while it was still dirty. Today
   it's always written, along with everything else.
 - If the origin of a copied up file can't be decoded, like in a user
   namespace, a later lookup makes a second overlay inode for the same
   upper inode. If the first one is tracked it pins the upper inode
   after that was unlinked, until a sync or the shrinker looks.

Tested in an emulated guest with KASAN and lockdep. The tests from
before, see the v1 mail below, pass with ext4, xfs, btrfs, ext2 and ext4
without a journal as the upper file system. There are new ones for
linking and unlinking a file in a loop, for a freeze or an unlink in the
middle of a sync, and for a fatal signal in an unmount or a remount.

fstests with -overlay, the overlay group and the quick group of generic:
nothing that passes without the series fails with it, and the new
warning doesn't show up.

Unmounting an overlay that has 4M dirty next to 192M of the neighbours,
with the disk throttled to 100M/s after a short burst, without and with
the series:

  ext4      1896ms     28ms
  xfs       1881ms     28ms
  btrfs     2957ms     99ms

With a neighbour that doesn't stop writing large files, ext4 goes from
5.7s to 1.2s, xfs from 14.5s to 11.2s and btrfs from 25s to 1.1s. xfs
doesn't get much out of it because our writes queue up behind what's
already submitted.

It isn't free, a sync spends 31 to 55ms on 10000 inodes on the list that
turn out to be clean.

--- Original email (v1) ---

Hello,

This picks up Chengguang Xu's "implement containerized syncfs for
overlayfs", last posted as RFC V6 in November 2021 [1].

syncfs() on an overlay and unmounting one call sync_filesystem() on the
upper file system, so they write every dirty inode on it no matter who
dirtied it. We run a lot of containers on one upper file system, and
stopping one of them writes out the dirty data of all the others. That
can take a very long time, and s_umount of the upper file system is held
the whole time, so anything that wants it exclusively queues up and then
everybody else queues up behind that.

With this an overlay only writes the upper inodes that were changed
through it, and then has the upper file system commit its metadata.

The V6 discussion ended with a direction but no V7, so that's what I
tried to follow:

 - V6 kept every overlay inode with an upper inode dirty for good. Jan
   and Amir didn't like the cost of walking them. Now an overlay inode
   is marked dirty when the upper inode is changed, mostly from
   ovl_copyattr() as Amir and Miklos suggested.
 - It never looks at the dirty flags of the upper inode, Miklos pointed
   out that they're cleared when writeback starts.
 - ->write_inode() goes through write_inode_now() on the upper inode,
   and keeps the overlay inode dirty while the upper inode is open for
   writing, which covers shared mappings.
 - V6 marked the inodes DONTCACHE, which Jan was worried about. This
   goes back to the v5 patch that keeps dirty overlay inodes cached.

One thing is new. V6 called wait_sb_inodes() on the upper file system to
catch writeback that was started but not finished, which waits for
everybody's writeback. Instead ->write_inode() keeps the overlay inode
dirty while the upper inode has pages tagged dirty or under writeback.
The tags don't have the problem the inode flags have, the writeback tag
is set before the dirty tag is cleared. So a clean overlay inode means
its data is on disk, and syncfs() only waits for its own inodes.

That takes care of the data. Metadata is harder, a lot of what is
changed on the upper file system has no overlay inode that could be on
the dirty list: the root of the overlay isn't hashed, and whiteouts,
index entries, the work directories and their parent have none. File
systems that log their metadata don't care, ->sync_fs() commits it. ext2
does, there a whiteout was gone after a crash. I first had overlayfs
write all of those itself and kept finding more of them, the last one
was the link count of the shared whiteout when a whiteout is removed.

So patch 1 adds a superblock flag, SB_I_OVL_USE_SYNC_FS, by which a file
system says that ->sync_fs() commits all of its metadata, and patches 2
to 4 set it for ext4 with a journal, xfs and btrfs. Without the flag on
the upper file system nothing changes, no inode is marked dirty and
syncfs() and unmount call sync_filesystem() like they always did.

Patches 5, 7, 8 and 10 are Chengguang's with changes noted in them,
patches 6 and 9 are new. I dropped Jan's Reviewed-by tags from V6 since
the patches changed.

lazytime on the upper file system needs its own handling. The flusher
leaves the timestamps in memory for up to 12 hours, so the overlay inode
can't be clean, but it can't stay dirty and pinned for that long either.
Patch 9 gives it I_DIRTY_TIME like the upper inode has, and forwards
->sync_lazytime() to the upper inode.

Things I know about:

 - An overlay inode that loses its last reference while it is dirty is
   kept until it has been written and then sits on the LRU, like with
   any other file system. Clean and unlinked ones are still freed right
   away.
 - Every overlay on such an upper file system gets a bdi.
 - I haven't measured syncfs() with a very large number of dirty inodes.

For testing I put several overlays on one upper file system and dirty
192M next to the overlay under test, through another overlay and
directly. Then syncfs() or unmount the one overlay, copy the block
device as it is at that moment, mount the copy, and check that
everything that was changed through the overlay is in it and that the
192M aren't. That passes with ext4, xfs and btrfs as the upper file
system. With KASAN and lockdep on, syncfs() goes from 239-284ms to
45-48ms and unmount from 126-234ms to 39-44ms. With ext2 and ext4
without a journal the 192M are written as before.

fstests with -overlay, the auto groups of generic and overlay, gives the
same results with and without the series on ext4 and on xfs.

[1] https://lore.kernel.org/r/20211122030038.1938875-1-cgxu519@mykernel.net

Thanks,

Josef

---
Amir Goldstein (1):
      ovl: expand fsync mount options

Chengguang Xu (1):
      ovl: implement containerized syncfs for overlayfs

Josef Bacik (7):
      ovl: fail syncfs() if an error made upper fs read-only
      ovl: no fsync=relaxed without data integrity
      fs: add sync_fs_and_bdev()
      ovl: add a list of the inodes that a sync has to write
      ovl: keep i_nlink above zero while the file has a name
      ovl: track an inode when it is modified
      ovl: warn about a dirty upper inode that is not tracked

 Documentation/filesystems/overlayfs.rst |  48 ++-
 fs/overlayfs/Kconfig                    |  21 ++
 fs/overlayfs/Makefile                   |   2 +-
 fs/overlayfs/copy_up.c                  |   9 +
 fs/overlayfs/dir.c                      |  18 +-
 fs/overlayfs/file.c                     |   7 +-
 fs/overlayfs/inode.c                    |  19 +-
 fs/overlayfs/namei.c                    |   9 +-
 fs/overlayfs/overlayfs.h                |  40 ++-
 fs/overlayfs/ovl_entry.h                |  15 +
 fs/overlayfs/params.c                   |  34 +-
 fs/overlayfs/params.h                   |   2 +
 fs/overlayfs/super.c                    |  91 +++---
 fs/overlayfs/sync.c                     | 561 ++++++++++++++++++++++++++++++++
 fs/overlayfs/util.c                     |  28 +-
 fs/sync.c                               |  52 ++-
 include/linux/fs.h                      |   1 +
 17 files changed, 872 insertions(+), 85 deletions(-)
 create mode 100644 fs/overlayfs/sync.c
---
base-commit: 56589e3389746fbf5a2661295d5df6905cb9e35f
change-id: 20261026-b4-ovl-containerized-sync-149bed1afe9a
