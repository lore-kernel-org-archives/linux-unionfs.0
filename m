Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536806;
	b=tgi9RcA89EUAzQt1XBt5x1nlxyWvEiosYmvzHJDLognuwzDXD+43SM4Zw2+hdi97WFV7
	 JZLNTk7RfIS5IO3ZLvCOaLtwC1FUUwwzjprr81I3U+kMo+7Ul6ySWBj8GYDByuSPdxbBr
	 4mEpLkpT08jcM+yh/vYcJrxxEBh0hNMAisWDaGtgpN6f7BF+/RCW2hTtLrnx1vXERGFoq
	 EGi5ugqvrTBSWZrtkVCELu5qYRvpBJJMzhqdqk9UEgVXv8rrTLu4wJZWlmSUKvQMRveND
	 x4GOFmTpABOSrhia5DbDDBEh7oSR9VodDcnyODQRgkkK7RmYcnFZS9VsUZON33tmpVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536806;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=kpmRgUzv6li0Ct2n7Y1EuGR58B970TJUHLnckBTPHxg=;
	b=kLwcVuLjeO8fn9Fn7SqyOruPA+TTggbTXGNDS5JAD4B+f4h0FmgYQJYIpyVx1VhdORMG
	 1iM1ip1ktpqTR06eq6s9juUJWgjBx90BOoq6iu41DDX9gcjOeGEPZonN0V3kn/VrMq5Zg
	 MzV3e9DtjIDqC3+WZd4+ogTNy11Lc2AQTg9rb3YeQTrVwVvjVhCdHXk/yrv2OYLb681SJ
	 mJ0r4opY/d1kLCOznMKly/1mh+VZa3dFz4JczCDtcfY5TEsadL0Lf6oJ7xk8MOC5roV9D
	 /8r4m7/LmL5OiqhqnHDN1zGlvy3ZC2RUVGasKjK0ZZ0yoCLVSSXAwPrrJtGL2Wva+EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=aqmoB5q4;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=o1R2++16;
	arc=none smtp.remote-ip=202.12.124.139
Received: from flow-b4-smtp.messagingengine.com (flow-b4-smtp.messagingengine.com [202.12.124.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C9D4606A336
	for <linux-unionfs@vger.kernel.org>; Thu, 17 Dec 2026 19:46:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C9D4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=aqmoB5q4;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=o1R2++16
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id D2739130053E
	for <linux-unionfs@vger.kernel.org>; Thu, 17 Dec 2026 14:46:45 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Thu, 17 Dec 2026 14:46:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797536805;
	 x=1797540405; bh=kpmRgUzv6li0Ct2n7Y1EuGR58B970TJUHLnckBTPHxg=; b=
	aqmoB5q4+7ywOq4v1buOTPq4zS+x2TNSgiQcmbPXwHHRsVXiZRVxQa0ylvAQFdg2
	26ZTcjTBSsvNvio/ztJsTEpRM/04qnFs/hWx1EHqBa0X/5UfdTlg5oz3VpRo6ep/
	N5qVKShWWbFGw6TXL87u1YTqiFYdkglbvsIAfk60nH0FrTPdBliKgqozFZd9uVR2
	7NNKVgELvX7Gbv6z+0mc2N6D9OjteLUEN64B5e3eeK9Irmyc+GAHnRPv2yCexKe8
	Zl8OBJ4tY2OOELz55yuv1RLXAXS21dCmbFSVjy3MY/AN6ILQq4DfcVdW52zoy/sY
	0IX2iZRafUA3gJB9PSG2lw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797536805; x=
	1797540405; bh=kpmRgUzv6li0Ct2n7Y1EuGR58B970TJUHLnckBTPHxg=; b=o
	1R2++16+BZ8ZiESgggjH+4CaLFE+wQaXqw+W13tAO1LTWHa7bm9xcCZ0Pi+Cg7Ja
	KRVkhOENlMSxRQNSRqSZlY2sPkL4GDTg5hRQ+Sn97EXwkrwcNzQIbQ4is/tIS8lu
	ylXVJeCziCSe4Qx9zAugmvSq4OXZGhKefP0At2J1H2wOoitgfYQ8+ipQRdA1Nj9A
	qDV4nahKO3/EarQe1QUiEIoZpu1Ftnc/2JJJCobQNR4JvnPqjteQiJA53TfRkNQ8
	/Cg3fqRPZl2kdP300N44VDgFqdvjtQ4YtQhCiUYyMDoYhP8d+QNJma3Bjtl7LHem
	aDYshbf4alH3jKx+tFcNg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797536805; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LXVuaW9uZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:CB4EJnDbGG40flCOeW8Bn5j/keUiRYli+eJLmPOZfbGqo6d
	pMRJ7LfsK92FhYp4NIIfjqAdsaZdYKfzQoRTJttIqHI+e8GCCXXN3zS+C1toCA2s
	DjEIC8r4gFPwYvb2iy9jI38T2Qhx68E9aagGSnqlflWiOgc3ezI1SUVqzcCfN/6w
	KxdoLrvI0XSLvTPXmSMes3a20dcST/XO8/ZTlAFeB7w/WgCVOtxW7HK68VTVtnzU
	0I3RC3du9lbArt+i59pmeAEkWxREZxTqogZd57LfAUOI1cnCUYpqoMJqsYjmqjfk
	/CdIkFzuUIIosxy1f7b/EkJrjOEOCcKdc7e4/LQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:cuwvTBjqkFgOa3jgv/h1qlM5UeKysFVNluwEnfA273o=:TlXZxjETKnyboJ7VWNbNID5YaRRk6LgnTcwIcU9Ax1w=;
X-ME-Sender: <xms:JDwka-uM4t-Pw4CoGdIyi2AlSgsWco04dXpJ2VvNAYuCi4o8g6WZYg>
    <xme:JDwka-T1Q2wCy0Z1M2aXQtVwDHWd_OFJCjL64LtEUliT3pBBMmsgEnmD2pwbhGrgF
    WgE8bqTECRufwPSb4p2VBY3qnt0R_YMe98qH-SrtOqXGL3r9OFT-rHI>
X-ME-Proxy-Cause: dmFkZTFRWS5Aj+V8GBq7rZEGMAExJ5SD98xUgaZpEhdLqbYAiPRYzyc4/OpNPFxWogpyXl
    FYiAFzB4wplqMRJsx2NXIICQz/W+SPqS1b8iZxiXgasXAAdvhdLjvj0if7p9RqQtRrVI/7
    vuFsvx65duqHIpqx7nPAsdsOLVFyoWAclLtGMOoGzo5+LV2f0TxdnkgHTKTfsKIhoLotoP
    fUpJRtiWxEh5LRQX/8WubXxYfQfn5zKYNYl+Mq8Glyq418dXt3uT76sJowp9Z+fMN7kE8P
    3dfERaVBLWgD0ssBWu5WIxe9dagMgvMIFEnHAWuyCajxVuv4uFkmG3kZA303ZRDM5KWrZ0
    raU3XetXm2OnZ4sgJj+EcA9c0OXRVVsTdOQ4Brn6KSoEFuZeOe7uPvDxcaVoDccuzBI7T1
    uf2R6C3EePAJ8FgtJ40AoyY9lzYLO1rze1CUBOhQyUDJb6WZSTU4iIMmxkfXpI5CEMpw/F
    6AL8AdGSId9ZeGJ481pgZAOudQYqSZ1BENBnM+UwCwELUkcHRLjWvBIRiES03xS9lA823f
    WCOxBVlMN9DvEKkulaNaGObZza8LT8kn06y0/KFRDbCQ2GAsO0SSm9Jhirgmz3svWMgKkr
    hp9NqxanIIy4Nnr2XwUY7xgx8AkOO/etIHCgu8muNE5d7HqsjtovZPxSRG3w
X-ME-Proxy: <xmx:JDwka45bRjoLZlvCyT7pbUgSLn8QLjO9fuioiKBxxoEUx9wpWvzgiA>
    <xmx:JTwkay3pGpWzfvyczqqJOLFoN83kG_1f9NpQ23COOocNuMsmRpNoTw>
    <xmx:JTwkazD-qPsO8y_60jl_Bw-4bUf1e5hj2rS0aESAMtQRVU_lJbOKVQ>
    <xmx:JTwka9ObBOfMuJgbr52u2b41HqqJ8GUryneVinM3Xe471noZ9SCbFQ>
    <xmx:JTwka1wCSZNtoB-ioDhccAtiYoJsnLnGWArk-XtPf6-YFjrpqXt7MoOA>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id E2CCFB60071; Thu, 17 Dec 2026 14:46:44 -0500 (EST)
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
Date: Thu, 17 Dec 2026 14:46:23 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Miklos Szeredi" <miklos@szeredi.hu>,
 "Amir Goldstein" <amir73il@gmail.com>
Cc: "Christian Brauner" <brauner@kernel.org>, linux-unionfs@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <20261217-b4-ovl-fixes-v1-4-96b0ddbee4fc@bacik.io>
In-Reply-To: <20261217-b4-ovl-fixes-v1-0-96b0ddbee4fc@bacik.io>
References: <20261217-b4-ovl-fixes-v1-0-96b0ddbee4fc@bacik.io>
Subject: [PATCH 4/5] ovl: don't cache an interrupted readdir lookup
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

If a process gets killed while it lists a merged directory, everybody else
can miss a file that's there, or see one that's been deleted.  A failed
allocation can do that too.  The wrong entry is in the readdir cache, and
stays there until nobody has the directory open or somebody changes it.

Overlayfs looks up character devices to see if they're whiteouts, and some
other entries to get their inode number.  On NFS for example that returns
-ERESTARTSYS if the process gets killed.  ovl_check_whiteouts() only passes
on -EINTR, and after any other error it takes the whiteout for a file.
ovl_cache_update() hides the entry for good, whatever the error is.

Fix by returning the error and leaving the entry alone if the lookup got
interrupted.  That's -EINTR, -ERESTARTSYS and -ENOMEM, and everything but
-ENOENT if the process got killed, because a layer can turn that into
another error.  The next call looks the name up again.

rmdir() and rename() read the directory the same way.  They took the
whiteout for a file and failed with -ENOTEMPTY, and now they fail with the
real error.

Fixes: e9be9d5e76e3 ("overlay filesystem")
Fixes: 9011c2791e63 ("ovl: skip stale entries in merge dir cache iteration")
Signed-off-by: Josef Bacik <josef@bacik.io>
---
 fs/overlayfs/readdir.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/fs/overlayfs/readdir.c b/fs/overlayfs/readdir.c
index f7ad63c92582f..8f68a6d28f9d7 100644
--- a/fs/overlayfs/readdir.c
+++ b/fs/overlayfs/readdir.c
@@ -15,6 +15,7 @@
 #include <linux/cred.h>
 #include <linux/ratelimit.h>
 #include <linux/overflow.h>
+#include <linux/sched/signal.h>
 #include "overlayfs.h"
 
 struct ovl_cache_entry {
@@ -350,6 +351,15 @@ static bool ovl_fill_merge(struct dir_context *ctx, const char *name,
 	return ret >= 0;
 }
 
+/* True if a signal or a lack of memory may have caused @err */
+static bool ovl_lookup_cut_short(int err)
+{
+	/* A layer can report a kill as another error */
+	if (err && err != -ENOENT && fatal_signal_pending(current))
+		return true;
+	return err == -EINTR || err == -ERESTARTSYS || err == -ENOMEM;
+}
+
 static int ovl_check_whiteouts(const struct path *path, struct ovl_readdir_data *rdd)
 {
 	struct dentry *dentry, *dir = path->dentry;
@@ -364,8 +374,8 @@ static int ovl_check_whiteouts(const struct path *path, struct ovl_readdir_data
 		if (!IS_ERR(dentry)) {
 			p->is_whiteout = ovl_is_whiteout(dentry);
 			dput(dentry);
-		} else if (PTR_ERR(dentry) == -EINTR) {
-			return -EINTR;
+		} else if (ovl_lookup_cut_short(PTR_ERR(dentry))) {
+			return PTR_ERR(dentry);
 		}
 	}
 
@@ -599,6 +609,8 @@ static int ovl_cache_update(const struct path *path, struct ovl_cache_entry *p,
 	}
 	/* This checks also for xwhiteouts */
 	this = lookup_noperm(&QSTR_LEN(p->name, p->len), dir);
+	if (IS_ERR(this) && ovl_lookup_cut_short(PTR_ERR(this)))
+		return PTR_ERR(this);
 	if (IS_ERR_OR_NULL(this) || !this->d_inode) {
 		/* Mark a stale entry */
 		p->is_whiteout = true;

