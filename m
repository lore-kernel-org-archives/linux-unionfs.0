Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536799;
	b=dZZ/QHZmwd4nOvFxG51X7j+9Z16uoPp1FTuqi8ehjv6KN6DafSPLgTB2pl4pw9JKuaJR
	 bIRLfJagTbDchXBUUM+jvnG8LmHctqePNoZcCrMfEgzLtNuPDvufYRwVrer+zu9kuI6gg
	 jnQ9Of7PPz9ihaJ96ebNXrzsq8QbHYwgemDvzXapF87wvCbfkFTtFlI6rFgOmSwjIY1MA
	 /S/DAukdKqV1bOVZoj4vUEOXpUeUI2qAcDIrixJOQS/illGy7OCb74L0Y/1uJ8AbWZx4M
	 +XSpV2pMGdl772ktWNkDCbcYxqdWE2+i1FL6hr0Ldl+ekJrob8wDF/6xAQmunTOL/ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536799;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=Xi2TP7Ncsn3wGTwE9SAVhrv8r7NsgyMyL7Q0fdOpz6s=;
	b=jRV08WYY2jp49XUL6lBtKhhH52tGW+w1De2Aykd7kaO6NtFrafrx5hCN+DkbMWrehOeO
	 u1pxZZHefnoe9dchFsrx8sXrdc2H7Q5KrG3qDHKZJjNbao6fVDTvUXI6KnmtTek6N1HNg
	 k6hi8e7tJ6jDYtm7Qc/Cam8FK6ILw6783XuG1v8Jt3ym6v5rJ4eHlZeBb/A94E5tJKL5I
	 ZkP7gBSrV4bOYbqvx2h0SsWwooRueBcxzf6fr7jfuBiRTsI/I4UWBMYzN0Z+4A1ZoHGaj
	 j4x/0ewpIw3qOMe7oOnIX47olAPH0nA5kSl09zP5EXf7E+GGKfxv2g03UICZs9jzfDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=BoPBtm61;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0EEItujn;
	arc=none smtp.remote-ip=202.12.124.139
Received: from flow-b4-smtp.messagingengine.com (flow-b4-smtp.messagingengine.com [202.12.124.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C8A9606A32C
	for <linux-unionfs@vger.kernel.org>; Thu, 17 Dec 2026 19:46:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C8A9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=BoPBtm61;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0EEItujn
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 8B47113004DC
	for <linux-unionfs@vger.kernel.org>; Thu, 17 Dec 2026 14:46:38 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Thu, 17 Dec 2026 14:46:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797536797;
	 x=1797540397; bh=Xi2TP7Ncsn3wGTwE9SAVhrv8r7NsgyMyL7Q0fdOpz6s=; b=
	BoPBtm61GkJiYFtrHv5WMOqwo69LiMEfgsAjx21gz5OBWGFfBDVtijQYFIHyzHqX
	ASWtEp+qoZtS/zsMrSlDRRr9KSzyQgrDwY08D28398UqG5TkpgV0trEYjkfE7KUz
	bgy2oEcNH+24o117U7MXZUIWY5OtKfvLppjqVopkFSMnd4qbQUkEQKT8sDzQ3XcN
	tQAxf0JW92slMMM68KtFGyMak3vrO5B1gMG3WARlgo6CIOoezOMnQmfyEsvbMGhJ
	4t1h3xnbpuNyoFNj0NYhwDUlfxOVeziyZTozZbBCyM4XSNilK+PUOpArP0xZHdyc
	8x4EgYHY2lP8t0N1t3y3og==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797536797; x=
	1797540397; bh=Xi2TP7Ncsn3wGTwE9SAVhrv8r7NsgyMyL7Q0fdOpz6s=; b=0
	EEItujndEA2wk8+3m0iFKNTd2jlT/00SdWK60dFY0akrr9qP5SI2EZtYIrQA0y3s
	sfohGuTQDLq+6eAWNRkHcyGWAKa2+oowlgwdpn/a+HRn9sHmQc4+PNJ201q+uv4e
	zN/lC2/+JKqDHuhkbReqKvT0I8RhAKSM360yEXGZ++fSmCoAwJxh5Lqzvolpyijg
	u48PMi9W6cdUXtlQKZUhzRgOoScyM0ALr8sUoC0NxtqgWfJZuFoI802zo3t6R6S0
	hl9zd2jvGKlzoLcXE1xCehnxPimZd/4y54fbyrw/YBwEaoMQMveKait0rtdtkoKF
	53VmPIzcoptFpfcf1BVSQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797536797; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LXVuaW9uZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:gdp+BpUhthsZmhCFo/ABIr2KzoqZLX5C1kLvBXQacxePJ1Y
	OLgeknCRtlOGJzM3sRjx7bmJpH0ZGowgM+jYEEtMG2WxQ42aV4rtZMJnB4vNfw/t
	K/g2x6eRkMI3PqSX8AWkXMMZ4/ylLRtYAHdOH+Duzx7Z8hJaPWEaRXlBpoPH9Z8v
	UP0B4m6BJzsa2E2K0mqg0juEGtNFcwa3OtV07nJdRC571jpeoWNzRAJCwhk5l74d
	8kS8iUaYDztZxgj0Q+B7pyR14vYEoqOeI9eOazDUSFUR1hvw0de3g0CDZq+p2KfX
	Ms9MypuA71fcsRhcoO2Kf7w/1iSeK9JhsX3tKiQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:um12XDS47wR61+VzuvY0gbFS4JJR3S66/feKbDowXAc=:V4ossIIL5wC+RwUnm/NzW7FCa/7kD4X6L1cryDrIm9Y=;
X-ME-Sender: <xms:HTwka67iSEVfRdy8mwUO53MTIlmRythjaDxknIYzkP4jR4Hb0kciTQ>
    <xme:HTwka-urp7PPd5V0xYoJzLh2cUTufLB9_EegQwPhwaDSjdURKIBi0gsy7bEKUuwyX
    MUjPFmZD6ejUUfWShyPg1cuyq7xQXygndw8MhbCVFs0708DH8yWNvM>
X-ME-Proxy-Cause: dmFkZTEophxs3bIuStlwejR9QYki5TXpW15gE65caZxHqnVhqhdeiizppKynPGtkdvIQdP
    BMXtPliDuN9SgADEWIPnnbVzcwsHfjs/MMo2CpfwJlJu4Wys6ISIDUFnH815Hz0Al/WY+M
    FPu+JHqy5Lh1XTRElDmZA1m/bmA9BzJTbh3iE7kQIsBX67QWC7+n8Vp6gZhSW/F7XheLPz
    em1zu6Em9pYdi0d+Xq3d44OLr1M6NIWDUkm/DK3+vnsnAp/hgbazv6agoGou/cf2O2ONv3
    YMtc5s4eF8+0hGWnoCWMIoP9aO99dR/gOUEXb3ma+Gk43OcLf/Av5EOCng4+MjEFQc9XM2
    uvV0nnJ4tgejJJj6mHMuK7hnPEnWqeFOgH3ImwDh6SVn951I3WRyZ13V79VWVP80wUI7Wp
    r7Gx+9EUUWf9UAIL4pXSA/SSvhOa4SaGOIvQmn9D2TL5pg7Qq5xQTC4/uRbO+oBrw1JAtv
    AWlICiGIIXbB9NeSKds7zZ4tR8Tclb8wdJNMqgfix2CzQER3VwrXimXrOigcpVVNnjNiXU
    oxe+7a7kJFelyt5DtWPMYoGaow//pR5Jqn653OiA3NyKsZzFGEfOeBtrUeVuk6a0VLXsgL
    MpzhRxuYFjZCRwKqYlOXpasPWrtffxB/0bCniKrf89zU1emeMYCSFcWCLTVQ
X-ME-Proxy: <xmx:HTwkawHgErZrWWSJDXRZ1ziTQO-o8g5Fnt89_U_gm2W0E2LBH7Pedg>
    <xmx:HTwkaySgMt5cbggNJX-xF3LJHDBhStEmFCGrJrLedcKsyz6oFIvJ0Q>
    <xmx:HTwka1vP10bNOF2DZuTX9chKkT0tQr-c4ixyNt2w_gS17NbkbeUNFw>
    <xmx:HTwkayJNhBcJBvS49d0BB-dEocsfGc9W3ECeXrM3UkfcW20VRu1y4A>
    <xmx:HTwkazNfpb7HpdDuDMc_9JC2QrwIc9GsZcd6kFljEmk7RXEXm_J3_mQ8>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 8E874B6006E; Thu, 17 Dec 2026 14:46:37 -0500 (EST)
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
Date: Thu, 17 Dec 2026 14:46:17 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Miklos Szeredi" <miklos@szeredi.hu>,
 "Amir Goldstein" <amir73il@gmail.com>
Cc: "Christian Brauner" <brauner@kernel.org>, linux-unionfs@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <20261217-b4-ovl-fixes-v1-2-96b0ddbee4fc@bacik.io>
In-Reply-To: <20261217-b4-ovl-fixes-v1-0-96b0ddbee4fc@bacik.io>
References: <20261217-b4-ovl-fixes-v1-0-96b0ddbee4fc@bacik.io>
Subject: [PATCH 2/5] ovl: refuse chown to ids the stashed creds do not map
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

With the override_creds mount option, chown() can give a file an owner that
the mount's own credentials don't map.  After that nobody can chmod() or
chown() the file through the mount anymore.

Overlayfs uses its stashed credentials to change files in the upper layer.
With override_creds they can come from a child user namespace, which maps
fewer ids.  But notify_change() only checks the new owner against the user
namespaces of the file systems, and nothing checks it against the
credentials.

Fix by returning -EOVERFLOW for such a uid or gid, like copy up does for a
file that already has one.  Check it before setattr_prepare(), because that
can remove the file's capabilities, and they'd be gone although the chown
fails.

Fixes: 539a0879de47 ("ovl: allow to specify override credentials")
Signed-off-by: Josef Bacik <josef@bacik.io>
---
 fs/overlayfs/inode.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/fs/overlayfs/inode.c b/fs/overlayfs/inode.c
index b2cf151b10886..a95746033db45 100644
--- a/fs/overlayfs/inode.c
+++ b/fs/overlayfs/inode.c
@@ -23,9 +23,21 @@ int ovl_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 {
 	int err;
 	struct ovl_fs *ofs = OVL_FS(dentry->d_sb);
+	struct user_namespace *fs_userns = i_user_ns(d_inode(dentry));
+	struct user_namespace *cred_userns = ovl_creds(dentry->d_sb)->user_ns;
 	bool full_copy_up = false;
 	struct dentry *upperdentry;
 
+	/* "override_creds" can stash creds that map fewer ids than fs_userns */
+	if ((attr->ia_valid & ATTR_UID) &&
+	    !kuid_has_mapping(cred_userns,
+			      from_vfsuid(idmap, fs_userns, attr->ia_vfsuid)))
+		return -EOVERFLOW;
+	if ((attr->ia_valid & ATTR_GID) &&
+	    !kgid_has_mapping(cred_userns,
+			      from_vfsgid(idmap, fs_userns, attr->ia_vfsgid)))
+		return -EOVERFLOW;
+
 	err = setattr_prepare(idmap, dentry, attr);
 	if (err)
 		return err;

