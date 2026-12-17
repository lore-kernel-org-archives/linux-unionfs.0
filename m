Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526678;
	b=M7ufnP24FU0dB3/8yJPhW9x5DIKzGpAwrta9XwqK2J2oE5zwJMyd5cnJG/SjszQV175W
	 h5PRB3HanV/cMYul7RfuabgUPV7rgmWuk+C/AhLnyCYn0z8Mj4HR2xdr0Lvuul5TBRI/W
	 f316Sa83vnSqLVKmsTK6407EHMz8YDyHpiCMmMOXU3Ica8wochoCuEp4MxfcOIhrzypGj
	 w5tiT0p23/9fgLnpkqvmHwrVE13VZlxZWFZ/yLH3VlkspynQ5nw4Tgelq7dZocWWAEsHp
	 6w4dsC7UVfAdoiQQ1PDUFGcT6gDD5H6lZ8/6V62UbV05Dlm9/tk4KklVRbmxs0+aAOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526678;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=A/KRcPfKxlDGHkBln2PluSpcy4tlVQU+rT0KproMP1c=;
	b=Qyv2ODMSDrsoZs7be0QCE4kyxALU6+QOUN23XZuQPC0jPciSqOIX2g2nR5DLYiNwzmc7
	 utLUe1Xc7Fk5epdwvFqJC0lsTjSz+bg2tXeYvm7QjakWCBKUiyrbpkAHu79cmcOd6D4mU
	 nQikPNlaHnh3qUObEmo1xx85b5X+beyCnHZOpW2HvgsmioEj8tsgAwVvBCGbaTQ12Ur+U
	 JECAKWmpPJIjRhfMtXEZmzxUh1sQENmSwdMp4dHOaVHuPLJ/lahoojJ5JXCNZptMlpKq+
	 mXHySA4d2jUjTRSDcwyvI00xXz+azAEJsgWXPR9dTufO8FBrmkqxjsvQOunh5DmwoqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=PAqi8Vbs;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="At+64o/A";
	arc=none smtp.remote-ip=202.12.124.138
Received: from flow-b3-smtp.messagingengine.com (flow-b3-smtp.messagingengine.com [202.12.124.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31075606A332
	for <linux-unionfs@vger.kernel.org>; Thu, 17 Dec 2026 16:57:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31075606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=PAqi8Vbs;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=At+64o/A
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 80A4F1300298
	for <linux-unionfs@vger.kernel.org>; Thu, 17 Dec 2026 11:57:56 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Thu, 17 Dec 2026 11:57:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1797526675; x=1797530275; bh=A/
	KRcPfKxlDGHkBln2PluSpcy4tlVQU+rT0KproMP1c=; b=PAqi8Vbsf7Wx7OT+nY
	AldSVNZgQsW4CavWWdOSmJXGPwSJNLLRbArOTGmzoer5LiwuFY/kZgm+7xCE9/ck
	bqbpxUlkyd1HDt40K6LgGp9cL5lA4iKPW08BXdDOwdX957r1dTVMqgw1f8poymAn
	Qc0HN5SaGwurfVXBJrHqbaCEpFL749gUOMFuJ8z4Rp+k7ta54CLHZv/GBQck863T
	X8jhHNccpx1OYK7b3/MyeP6EW8RmjMV62bUG/wKWF4uKH3bOIVPtkJsZ7ue4x+a4
	l1De+U82kYGiOziFMaDx9Yr30/9WsY/ntGOvNwiCM+xRRKFY4cnC1cVUYzGpTPZc
	lTtA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797526675; x=1797530275; bh=A/KRcPfKxlDGHkBln2PluSpcy4tl
	VQU+rT0KproMP1c=; b=At+64o/AW9oH6NW8EhjTlVWKpGOBV2FHpD9WSoYAiAaF
	wV8UxicPVmJovZm4PheutrOFqvJnfdLWo/cCm3EDlFGATKxt5Jt7jF9ziOGm4y6z
	sBJi4VGZUnwfaKjfLUfWi5iwG27LhHjMK6KDHE3QNiWtwrZPJayLeB7GmfJkWfxt
	8DtV//mMpJ2jQTZwBbR7s9rxoIW0IbYBIDl1Ko0Mt9qGCNiUnJbN+QrJR+j14jJO
	LqHU64iNI2NQWuJ4VtIoeCS34vHkDutgKTwt35f0jgieSHEuUIAakY60XR72PAyR
	mDxffpDzA2/+4x7HmV5Etcxz8n0DRhDB/a55nnN/LQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797526675; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LXVuaW9uZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:VMMvviJ1vM1p36DAEK5bd2NOWa6zAv6oZIsYTogCPJFHYnO
	CQ9/l4GRfXeFvarLG5TuwB/0CoOpVsrpGjOgm3pInm7X6k+j/FOXoV2to7Zec8Z6
	9Y5g73cFd2kpqn6slHtiMyjChiKARPtEFeu4x7j40xmR0mHreruk7kL1Hk1/AE8w
	clPpG0BKl3YCbW4w5iDO18rKa0t5UbBUvnSvsjrl/kVT85CPoUSzT82AgBhX47EA
	IXpFVeU5s73Bna6iRZW5psBwguaoZFcedrVo0PxOzyYUkX5usyZHzxDKAd7QQwpa
	wC3p0bkaqXkULXmyPTC6osVTLHfA8/i/h2s5zdQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:xGwT/9FyANsPzpRsSykIeAcBdroqt2kldnWrd/EWCoM=:vLzl/5TXywTAxZz2BAzsMH6XnsqdsRJ6GSM6o2En9no=;
X-ME-Sender: <xms:kxQka_9859ezLyqULuL4egPHif3_eW48DGmLRU3_4Yx-V8lFtKkuMA>
    <xme:kxQka2gmgCBCU3XGH8aPjHcOW_X3ymUVAhz6Xx9LuVhc29Nxu5-WN6LIbPYzmbJg0
    -n76LR9nVEpq2J78lCMYDCxckwH_BISpp1nBdXVqQVyHinY5CaMJ3nt>
X-ME-Proxy-Cause: dmFkZTGvmrVOOp1oJRhUmArbKTNgyHaw2C5iffGEtZzydG2M1hlQo/rnAyPK5IlrdPcj+T
    djj/nHekYHva8Dz8j7b+FG0LQqul+aSasDou0EUXRkj7osLLbRElf/VAfSiXjRPXpAFFbE
    0bZsJZMhwq87cFVJwlAK7/yugKIcW3JJVsqjl2fZoLsq9FSjxoga7ZoxheokL3XbYhU6Dk
    K9wgCKB+rUxDebVGGbZswa/apPMDziqQYalzbamrj9COh/rGsw0MSLbwgLiZoyRar/H4mz
    s0BQi26FcmdQK8dEvFbwWIp4tdwnzOluVjAKntCarOJa5JjCbGrh2ajiCbridxlEV1SbH8
    ZBmFM3H2dAXwjIcwhAXKMwS24ua27+oQxRpqOTkiOKSoidw42fV3A1oBCe/sDRo0Yk232d
    rqcFXtooDJPRPcZJHXEATT4ZA+bDw2H6fzD7FE5I9uNCSYlBTqzD+jEcgTOiQ94CStrbHf
    cK2keYUSe1PbvcpMjUgF3HAUXqxyOXLymjfPo2vIJ8e8A1qp2uw3vGKqd0+gOvdHkVB1IA
    U+UZeEmEF6ZqgBWv2KQatuw/La/jQl3AiTaK8dm8iywU5l+hSQ4m/Q3WdZLM6/P1C8o80p
    gokhrm2WmBMsd5WdVQXy2WITCKhYI+UqWljtM1blmI3CqHVCSqiB5WuLUgKw
X-ME-Proxy: <xmx:kxQka0FhnBuJVtwwz7EyLQQqWmwxIb4OfQbL-Pa4KQHzmzW_L6tjOg>
    <xmx:kxQka4wceJWvu5mlCZ4JRP9xXQ8fU-A78TEeQ2yYcjmkxVBEqQF7bA>
    <xmx:kxQkaxoDxc5igM3VgxFGEErleSZjc6RX48T80iR6Yf14TAneSzbN7Q>
    <xmx:kxQka6iU0I0-oi4wCp9Uskza4-40WlRiATk_0GHWBp4BpiEpS4ZIPw>
    <xmx:kxQka-1B9mgujXG16M_WnuP_4Gxa8hPXHhDLOgLEHLQ2ZKfG_CsFqrOF>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 9A674B6006E; Thu, 17 Dec 2026 11:57:55 -0500 (EST)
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
X-ThreadId: ADD7lmHi0Yww
Date: Thu, 17 Dec 2026 11:57:35 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Zorro Lang" <zlang@kernel.org>
Cc: "Amir Goldstein" <amir73il@gmail.com>, fstests@vger.kernel.org,
 linux-unionfs@vger.kernel.org
Message-Id: <20261210-b4-ovl-untracked-warning-v1-1-2a6b629b8576@bacik.io>
Subject: [PATCH] common/rc: catch inodes that overlayfs fails to track
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

A test can pass although overlayfs has missed a modification, so that a
crash after syncfs(2) or unmount would lose it.  With fsync=relaxed,
overlayfs only syncs the upper inodes that it has tracked as modified,
and few tests shut the filesystem down to check what is on disk.

overlayfs prints a warning when it evicts an untracked inode whose upper
inode is dirty:

    overlayfs: upper inode is dirty and not tracked (ovl-upper/file)

That is a pr_warn_once() instead of a WARN_ON(), because a direct write to
the upper filesystem can cause it as well, so _check_dmesg() does not
match it.  Since check writes to clear_warn_once before each test, every
test can print it again.

No test of the overlay group or generic's quick group prints it.

Fix by adding the warning to the patterns in _check_dmesg().

Suggested-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: Josef Bacik <josef@bacik.io>
---
The warning is new in v8 of "ovl: only sync what was written through the
overlay".

 common/rc | 1 +
 1 file changed, 1 insertion(+)

diff --git a/common/rc b/common/rc
index 750a8d836ccd7..036520105d0c5 100644
--- a/common/rc
+++ b/common/rc
@@ -4992,6 +4992,7 @@ _check_dmesg()
 	     -e "BUG .* remaining" \
 	     -e "oom-kill" \
 	     -e "UBSAN:" \
+	     -e "overlayfs: .*is dirty and not tracked" \
 	     $seqres.dmesg
 	if [ $? -eq 0 ]; then
 		_dump_err "_check_dmesg: something found in dmesg (see $seqres.dmesg)"
