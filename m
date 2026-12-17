Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536796;
	b=hk5vrWQn0irahC+pPqGJe1svfFSCV2NVbFcYyCTRA8qNY8e13bYAhz3ST2og0H5SzdIk
	 8YX/fWiK0vGbQE4l6wibsvwDNRXcoGgLMkJ4tOsRlY9AE1khXYJkf5XJMLexCOzX5Khcq
	 6lsXxEJRJRQsGIF4Q0GKw03/Aq5o2TR2S3bTGJ+spf9Sa1OaK8xDKD1gjLEkwzo5FgiS+
	 Wm/IN7zgDpdkwdkG5CSIrAL/DQJ2AeIo3IxGGV8JjlDkgRHQwfbsoZ8efGmN/F+esdVKf
	 2ax1fiJ2yR/4210VdMaVUEfakMootHOlZ9/OrPSClLBOblhXN6CL5MvuS5eAOSGYi5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536796;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=iWMUTZX8aXfqyDJ7wtB1zZESedatRTSLrcvpXltfn4s=;
	b=EpwG9rmxNxVY3lZjm3USDbVrfBMxaA1hCZ4Ve+8Y6Y8YHr4GwzJ5UynVb+uMqFkawosR
	 SlVFEFotAayzlvne34I6OfuyUrdpAPUQA2H0ZHCLWCjMN6N1E1WkGCpU/Ec8ZGEITmf+Z
	 DlFDBJkrwvtP+UxVSJ7eQAAN+G55/vZU1FVV17qpaDh5sBFrqb590Gtw/wH4QDlS+neVU
	 7rPwikJ2v9Ix8Jms0yVp7gWbN/oYkjQRfV7Dqn+qzEYs21oTp7xjx9GsYeThsAbQSJYqy
	 5auyqq5RvEKaUf8Jym3k+WXjNbroUP/k4AO49pysjBTvfyADWxN1PXl2gntGcnRwAVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=XrC+zG7+;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Kxkh0n1B;
	arc=none smtp.remote-ip=202.12.124.139
Received: from flow-b4-smtp.messagingengine.com (flow-b4-smtp.messagingengine.com [202.12.124.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF92E606A32F
	for <linux-unionfs@vger.kernel.org>; Thu, 17 Dec 2026 19:46:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF92E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=XrC+zG7+;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Kxkh0n1B
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 5FCFA13004C0
	for <linux-unionfs@vger.kernel.org>; Thu, 17 Dec 2026 14:46:35 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Thu, 17 Dec 2026 14:46:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797536794;
	 x=1797540394; bh=iWMUTZX8aXfqyDJ7wtB1zZESedatRTSLrcvpXltfn4s=; b=
	XrC+zG7+zopq8a07FsClxznWHVE2YDiIT28RKNj4cj/LJZq+3t7VmzZZYOPLmupj
	Ycz+DvA+C3BIA1lUNswu/OZ7qB67AagtDrv6srWfdP0arOeX14QwXkaNRL9DBgij
	10kJ3eSLRjsVFT52GbA5kBJPymdwTNvCG6fZ9lKPLDwy+duAUdbJaosXDHhRbhG4
	1uUf70lRHG5KO6TEv6gmTxzCYeYZgbagYGIlMQvmAMiQPDzX8/DYyqPVWGgPynhQ
	lerBCUUnhNe2V292HBeCpA2Yz5qA5NEecsS6kwlLe/3QZXwgXKuqEOS1nukmq9Md
	ScN22iGApvoYnz30MTE82w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797536794; x=
	1797540394; bh=iWMUTZX8aXfqyDJ7wtB1zZESedatRTSLrcvpXltfn4s=; b=K
	xkh0n1B6mgnNYOHuqRxRPw9bE1SXDR+6rsrvW/xeioYrK5AnplLYHm/4atqYkl6d
	6zNobuL9n2j5BT8GRTZtgVIL+ywX8BZvLW4PuThm/4itPt/atAsdUGC8+W7MoO3h
	5fqC81R+G7a/GK9fLnN1VVlwZQaFGXWHHSs1NzVAvc5PvMwg1nm5juspzSd3Wo9u
	UEIUlsddoubuEWFtKF0hdobXiH+lQehDCHv/ob8AdimJI/UiOeQ3gfCiYB5wwwvc
	IU4AGi4Gk2+MoaKk+j40t+7dY+/Ja/PDBCOX/XIFris+lYWlzDFBY2CVKOthZs2W
	Vs/gylPIsEWBaw7T6jv1w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797536794; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LXVuaW9uZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:Y7/W/6SNFv9mVzM/2Cjd1hBQlKoR+ROpzPaMcqPBsDJJUOA
	l/gR1ravry+q6IYgwy2CMZ1l0cY3J8Eofhb1dtTa/mu4nP2AjPaX3Jo/E0EAFkCr
	8/VANYxl2j6JiRqwmGUhze0dZf3I014izeK7SD89RjzwfYBHr41zItUlqmo7LtoF
	jkk/s/CRPKrITygAqrsriUGRZRLmkoHu3M+UQJfrTBr4X98AOneIf+l+S01wMtAk
	UzpJ8/WyM7b0J0hTT64F/L3TQfrE4sqSIPsepcWiASb/zu52pREtTZUiFh7j/lE2
	KN7xmXG5gSe0oLOO0stwuwKbDtOj5NYz227UBcg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:bOD+TR36Yi31Tzoix8SNtabBrTOt+Nl2Ge4fSABEjWA=:OcIhdnl6D4Klkot7q5XFINL1QQHHAWlPyo1C6OPGd9A=;
X-ME-Sender: <xms:Gjwka5UsraeENunsAFCUabcTNiAkUhayQHjnY9fqCI73lWcA9uYHWw>
    <xme:Gjwka0attCWMqBruur2PZfFVkcpZa76o2tm1NQGEeUrtDnWahvk1AgtRLOEWzXCOq
    YBDluXuYVdO9KygEXZP2mkkXthSWZjIEyhYTHERvaDBeELKzkSuyweU>
X-ME-Proxy-Cause: dmFkZTEophxs3bIuStlwejR9QYki5TXpW15gE65caZxHqnVhqhdeiizppKynPGtkdvIQdP
    BMXtPliDuN9SgADEWIPnnbVzcwsHfjs/MMo2CpfwJlJu4Wys6ISIDUFnH815Hz0Al/WY+M
    FPu+JHqy5Lh1XTRElDmZA1m/bmA9BzJTbh3iE7kQIsBX67QWC7+n8Vp6gZhSW/F7XheLPz
    em1zu6Em9pYdi0d+Xq3d44OLr1M6NIWDUkm/DK3+vnsnAp/hgbazv6agoGou/cf2O2ONv3
    YMtc5s4eF8+0hGWnoCWMIoP9aO99dR/gOUEXb3ma+Gk43OcLf/Av5EOCng4+MjEFQc9Xe3
    x7Licq0Aoqk5NRlBOnlmz9XGrlgno85ZFcyutnNyZ9Qqoaqbr4mTJiFlVKqMCVGelbBe+1
    F6950ZZa1D9hPvTJ8cAbtwsSgtSeZPKezfaXbIfsE0wE0w5eZIMpBrRzRuh9nyEeseWR+R
    O+verNOtsTnf9dUsMLUdxqO4+WE+spEsUu1Sis+aIzk2JQP0j03NvVc1KLRbt5i6eO5pTj
    4H5Haa0GYgsmaDqjKnpYeXjAa7heXOAK8hQXMwVGUN9kzE6JVv0JVGBZe9vF9wlz9P0oZF
    wls7mG/pTg5n+xaeNB72zK/3FDkJqnBFUWbZX6UIiKq4XmShgFYQiXAd7exg
X-ME-Proxy: <xmx:Gjwka9j40rNha7KffJrvTtHZxrXh1H75Kmq4HcoXsKQBrFnSup4Mcg>
    <xmx:Gjwka69dgteGKgEGbWMYAg2kAr5vu-tHTA-22l9O6dpTzmKmFydzvg>
    <xmx:Gjwka4plOlifZ1R_CLlInYJbh48P06rezChQaPfgiaE1ymSRJQ_Qow>
    <xmx:GjwkayV5wEYxdho-e-YFx_sAvF2pWWSx_UC96cQom_ax2fUot8ExHg>
    <xmx:Gjwkax7pYnQdK2nXolDDiseXrb9fZHJthO7dDCgygpLJas7_iWnCVJfX>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 63B06B6006F; Thu, 17 Dec 2026 14:46:34 -0500 (EST)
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
Date: Thu, 17 Dec 2026 14:46:14 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Miklos Szeredi" <miklos@szeredi.hu>,
 "Amir Goldstein" <amir73il@gmail.com>
Cc: "Christian Brauner" <brauner@kernel.org>, linux-unionfs@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <20261217-b4-ovl-fixes-v1-1-96b0ddbee4fc@bacik.io>
In-Reply-To: <20261217-b4-ovl-fixes-v1-0-96b0ddbee4fc@bacik.io>
References: <20261217-b4-ovl-fixes-v1-0-96b0ddbee4fc@bacik.io>
Subject: [PATCH 1/5] ovl: keep the file handle constant during copy up
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

With nfs_export=on a file can get a second file handle while it's being
copied up.  To an NFS client that's another file.

The handle normally comes from the lower file, so that copy up doesn't
change it.  Only files that were copied up before nfs_export got turned on
have no index, and for those ovl_check_encode_origin() takes the upper
file.

Copy up publishes the upper dentry before it sets OVL_INDEX, and
ovl_check_encode_origin() looks at both without a lock.  In between, it
takes the file for one without an index.

Fix by looking at OVL_CONST_INO instead of OVL_INDEX.  With nfs_export=on
ovl_get_inode() sets that for every lower file that has an index or gets
one on copy up, and it never changes.

Fixes: b305e8443f3a ("ovl: encode non-indexed upper file handles")
Signed-off-by: Josef Bacik <josef@bacik.io>
---
 fs/overlayfs/export.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/fs/overlayfs/export.c b/fs/overlayfs/export.c
index bd998a3d8b95c..2a6b3c3fade55 100644
--- a/fs/overlayfs/export.c
+++ b/fs/overlayfs/export.c
@@ -203,10 +203,13 @@ static int ovl_check_encode_origin(struct inode *inode)
 		return 0;
 
 	/*
-	 * Upper decodable file handle for non-indexed upper.
+	 * Upper decodable file handle for non-indexed upper.  Copy up sets
+	 * OVL_INDEX after it publishes the upper dentry, so test OVL_CONST_INO:
+	 * with NFS export, ovl_get_inode() leaves it clear here only for an
+	 * inode that was found with an upper and no index.
 	 */
 	if (ovl_inode_upper(inode) && decodable &&
-	    !ovl_test_flag(OVL_INDEX, inode))
+	    !ovl_test_flag(OVL_CONST_INO, inode))
 		return 0;
 
 	/*

