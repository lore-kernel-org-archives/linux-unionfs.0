Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536802;
	b=LpTs893hqqbhW9/lGOTg9DXaRRutRnGFpwONV6ZoYXUSucmazOvnXfDTlkLMDgVqBcXS
	 lH+KixrbtKqP+uV0q2zRL8WaH6ZIKkGxp1ZCNlzL5u6zpk5MoTSJkAr+5M/NKFE/aW5lu
	 YX506jidhc7nYcDtkKPRspYUG6GuaCBr6yi1t9Zx2PY7M6markqmh33eAjTQimhoSOt07
	 DTa2jjVgT732kxHnyc4CUkfuzkD61wJF+oEaz4syxwybUyEt8/LND0XPK9iYBHQNuZNq6
	 V/zvTm0DwBpprIFcrLeqBehWGLla1ngd7F3G8c7Qp71pnVtlM8yGdc0fccOeAoCnbRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536802;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=upI2MIzSNx/oJeEz8P4YNS+9ik2Af4omHyE5sekEHg4=;
	b=p3AQr1bfxpy8WCL6pPZw+qOgQF3r1kOpnucS8Cr5WBBBUMXvG7S0SGMYXil8IqDJez79
	 OaxNhNeV6pJREjdWcy4rl7G/lRPxs0mVK7ic3nRo6mnBzP5BYJy+SkbNGKeLcXkzOGg4U
	 HFDUOEGcn9TST/ryPQMiq469THsr8WRogv0R1iaWntNTSOuXPlOUAVvvtHiiCZB/yLcH/
	 nW0rmm2RltdGqabSBxhFnp1LWPPr9SR1bU/eW0rEfmjERXiI0ivagmOBQRZvE0ukzw9dL
	 lXv7YCw10kn4epJt7nd9365Unx1eTRowq6a8dKwZergfl+mNxsBsXIj6zimUGSSMuoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=EGYZ7E60;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ToPwEA9x;
	arc=none smtp.remote-ip=202.12.124.139
Received: from flow-b4-smtp.messagingengine.com (flow-b4-smtp.messagingengine.com [202.12.124.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 656F4606A33C
	for <linux-unionfs@vger.kernel.org>; Thu, 17 Dec 2026 19:46:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 656F4606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=EGYZ7E60;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ToPwEA9x
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id D8DC31300522
	for <linux-unionfs@vger.kernel.org>; Thu, 17 Dec 2026 14:46:41 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Thu, 17 Dec 2026 14:46:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797536800;
	 x=1797540400; bh=upI2MIzSNx/oJeEz8P4YNS+9ik2Af4omHyE5sekEHg4=; b=
	EGYZ7E60OUAJgdlrBmrmvtGuJSPumHLIJnLdwPP4zvn8FrVXlR6Qp4Kg5lezI64W
	LuUIeXsTxds7XjqjvkN3N4D8xPxmNPs6sJQRERP39thonTYbryKeVlqX+awnPN27
	8lqDTBdY84Xvs/ir3bg5drjv9t9WSutiX+cOSfmXKLqNhpdAhkm9Z7H7rIMDni9Z
	7V1LWHGT3rtR47/eRGZm4VdfXw7djSPmRTvbeTEKaRRl/u1ZalqPf7mSRqIH+GLm
	zAXkAw6yDhKGaCzz3M6eJnBewx/zFjl2egB8hzJ2aUS7RS1eQV1kIBWPchUYaHQ5
	dBq82UYUXqrDdFY4J/fYrw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797536800; x=
	1797540400; bh=upI2MIzSNx/oJeEz8P4YNS+9ik2Af4omHyE5sekEHg4=; b=T
	oPwEA9xdoxgPJED69GJd88bcasoEnvkyEZUpOkJF/TQi7Q2BAywpDtL74GZyGPIu
	QXRhaeZGPyT3sKmvK7wugu/7D3eJileL6gpPNgL9/vwY+3abQsbGCoiE7h6QfKgp
	NX02Me13acYQttsGPf+Rt7sCda56gyanmVmbrhveRuL72Gpf/1ZWTMTZJdd9aGi8
	Ei7cnWpFuOrZ+WUuk7c0aomvLNL0RiTBNPvepOEH0DGvQYP7OXQ39agwaXJJdkMf
	hRoD+HA4j2gUPZpFd3M3eYcZOrwbKEU1hZ8IQtFuxwfLoYinutwuNAW1ESerSpjA
	ipxD1mXbyExMZN/bB2KxA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797536800; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LXVuaW9uZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:EKCPDC69RkpJPHLc6WS1NTkUYjSSbJvP/opfgZUqFCe18G7
	Aund51Cp6I+HEGaRjH395SrtdMdh45q3iUMZS9VzLp4ZVXg3Vz0okdTU+xCV/o/5
	GhreQWWaf5oFdPPjp7VvCH7LGZVYWBwkqzfs3h0JJMxzygJ3au6uErTbd+TP5avq
	4+pBP+uObRA8eSw2oc9GE7cQK7u9xjsAnD1oIVtyVYW1xDYnlc7m0LYWEMUFDJRM
	BMEVSyPBTjpSQlNFozAOcjZv3WPDoaLg8i9+T/zLOo8pyIvkLpnoPcGzJzIJRdtD
	1EBcbAzDiSXNgRXuueT4Iwm/Ov+XeAjhsO3jJLw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Dye9CB6fqa09v1nFRYaWxfn1ylJWQpxbCDiRe+y6USo=:jrEZ/1y6mMduwe+w7lTtgFFcHySyjb2SmYbzmJLFxrk=;
X-ME-Sender: <xms:IDwka-AEOvpsNdeUSRLwu8LF9GLiPhFIMFIahP3cZZW-MAB_pE60NQ>
    <xme:IDwkazUnJEXo3v0-FEjbnQFQmg6HyvyaXcN5fyMC-GALfZWnNKmP1Cc95gmnAg8G3
    FOAGGGrKcsWiP-ZmszQ5vA_LS0JD9fy7vnNHOAk3Hr-5zDgvWUOJ_IP>
X-ME-Proxy-Cause: dmFkZTFRWS5Aj+V8GBq7rZEGMAExJ5SD98xUgaZpEhdLqbYAiPRYzyc4/OpNPFxWogpyXl
    FYiAFzB4wplqMRJsx2NXIICQz/W+SPqS1b8iZxiXgasXAAdvhdLjvj0if7p9RqQtRrVI/7
    vuFsvx65duqHIpqx7nPAsdsOLVFyoWAclLtGMOoGzo5+LV2f0TxdnkgHTKTfsKIhoLotoP
    fUpJRtiWxEh5LRQX/8WubXxYfQfn5zKYNYl+Mq8Glyq418dXt3uT76sJowp9Z+fMN7kE8P
    3dfERaVBLWgD0ssBWu5WIxe9dagMgvMIFEnHAWuyCajxVuv4uFkmG3kZA303ZRDM5KWrHZ
    KJmavyw2VlceLwUsgodkW5R79XJoql1tx6M3WsTK5+Wh0ylU0YXfWqmDWT3j8OtpSLC4m0
    kuz5HanxIEgUPE2UdsgEq7iHd/M7KOwdP8kj6OuoTu4VB7cQV8tA2ifwzjo9ynR08fFGtM
    jbUYRSnQqYOK8H4O9YFPG4okVk1tfTT+eEkM/WVqecSsAhfk6etia8X+0bHpxG4XYtHkQl
    RAYSKtSXxKbjX3+bL9dTNcf+nd8WSgXvfCBl0ohRdln4vucF1stTSzA0NyD/25/ySkf1XK
    geu/UgfoiIN/kD1619bEWJ6UYRHRoXEfLVAYBaI+faesTofXmmmvxomvVPRQ
X-ME-Proxy: <xmx:IDwkaxd5wkclW94xJcHk7IUqGcGLzgBlMDw0FVHPrvoCLHRpEufKEw>
    <xmx:IDwka2mv1OeLqBvQiUlWFbtBaKx9eZWD9qUnUx_Dnx2qsgx_hm5epg>
    <xmx:IDwkawEKwYxx8a7v_G9kERz9ITtH5V38FRhOpP2UuL3Joa_9TMuelw>
    <xmx:IDwka24EXl_PE-IYvNQJRy1TtadgE6lIWwun7P8x59Uhc5QRwuVMxQ>
    <xmx:IDwkax5bstmT_Vix_Nt4XQEYHRS6-2EsyER_yBbjCoOYbSUeLMVgkNqi>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id B8677B6006E; Thu, 17 Dec 2026 14:46:40 -0500 (EST)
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
X-ThreadId: AChj1XitQUDN
Date: Thu, 17 Dec 2026 14:46:20 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Miklos Szeredi" <miklos@szeredi.hu>,
 "Amir Goldstein" <amir73il@gmail.com>
Cc: "Christian Brauner" <brauner@kernel.org>, linux-unionfs@vger.kernel.org,
 linux-kernel@vger.kernel.org, NeilBrown <neil@brown.name>
Message-Id: <20261217-b4-ovl-fixes-v1-3-96b0ddbee4fc@bacik.io>
In-Reply-To: <20261217-b4-ovl-fixes-v1-0-96b0ddbee4fc@bacik.io>
References: <20261217-b4-ovl-fixes-v1-0-96b0ddbee4fc@bacik.io>
Subject: [PATCH 3/5] ovl: don't check permission for readdir's own lookup
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On an idmapped mount, a directory listing can fail with -EACCES.  In a
merged directory it can also leave out files.

ovl_cache_update() looks up some of the entries to get their inode number.
It does that with the mounter's credentials, but lookup_one() checks the
search permission on the directory with the idmap of the reader's mount.
That idmap says nothing about what the mounter can look up.  So the lookup
can fail although nothing is wrong.  In a merged directory the entry is
then hidden in the readdir cache, for everybody who has the directory open.

Fix by using lookup_noperm().  The reader doesn't get the dentry, and if it
isn't cached ovl_lookup() still checks the mounter on the layers.

Fixes: adedb6a00a1e ("ovl: allow idmapping overlay mounts")
Signed-off-by: Josef Bacik <josef@bacik.io>
---
 fs/overlayfs/readdir.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/overlayfs/readdir.c b/fs/overlayfs/readdir.c
index e15a3fcb256df..f7ad63c92582f 100644
--- a/fs/overlayfs/readdir.c
+++ b/fs/overlayfs/readdir.c
@@ -598,7 +598,7 @@ static int ovl_cache_update(const struct path *path, struct ovl_cache_entry *p,
 		}
 	}
 	/* This checks also for xwhiteouts */
-	this = lookup_one(mnt_idmap(path->mnt), &QSTR_LEN(p->name, p->len), dir);
+	this = lookup_noperm(&QSTR_LEN(p->name, p->len), dir);
 	if (IS_ERR_OR_NULL(this) || !this->d_inode) {
 		/* Mark a stale entry */
 		p->is_whiteout = true;

