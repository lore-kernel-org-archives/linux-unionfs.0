Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524023;
	b=C36C2WDZzRo95j0vypYKZiJRB8Tx50M0dvCqPDSXuhGKmnO5NRiXcrNYuR1waEBSQVf3
	 ecFzitRsa9ZUyfOfgTtdCXogS6mvfXj+fRxc8pFVy/Z9a41di2AnyxDTbga9imcN4xCSk
	 7GsH6u/mObmcQohD2jJneeT14kl3+YKZYM3BgqCWyVjCzjYIneOVWFZNmnGbrjkwk+jWC
	 KarZifVa5Hu7MbO52ol7BWBXR4XW/ldSOU339V3M5TO3ze2DKFBbr1pq4hqMaRDpKcKAk
	 EHt5ZYEy/rDlBT+S2Ovr9BbW7ATyqeCDSP+gnDL+Okjs20U00WPZEwRPPZS8FQkEbhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524023;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=hrskZYDnzbpW6r96+ovE2uPANrPAx6WJMl5DY2hTTTc=;
	b=o5Dz7nA1Uvrkvoun1b6sMCRVEYXXCnr9MVgq0X6m9P/Zr5OMsOrEozp5jrKGscENfI1B
	 WHZbpUH7B+8tJaNLTekhhU15MQ16D+9qWGmRGSlc/755MqjHFrOOJOYcLbyuQbNOzf4R/
	 rCIIKA1HG01iv99Budr70FhZrKy3UNQ6HoQX7peB6N6ymNdy2L15Pjw0kJmmLG7uAaN5+
	 3coLhJvFwR07RFS3cFMqrBz8bHIXXJVO3ArmiomTtqvTPbK13lxm81eeydUgUMfoRF3ik
	 zuS0+qzfgdoXk8cgnP78tH2SILBaUOeUpotc6BCgT8Yu0KfenBWsXqARtxteGY66zug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=mEnZvKHP;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="hCn1Sb/+";
	arc=none smtp.remote-ip=202.12.124.141
Received: from flow-b6-smtp.messagingengine.com (flow-b6-smtp.messagingengine.com [202.12.124.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B81C8606A693
	for <linux-unionfs@vger.kernel.org>; Thu, 17 Dec 2026 16:13:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B81C8606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=mEnZvKHP;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=hCn1Sb/+
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 0D146130018C
	for <linux-unionfs@vger.kernel.org>; Thu, 17 Dec 2026 11:13:42 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Thu, 17 Dec 2026 11:13:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797524020;
	 x=1797527620; bh=hrskZYDnzbpW6r96+ovE2uPANrPAx6WJMl5DY2hTTTc=; b=
	mEnZvKHPpqo/6JS4C2w+DUFxKQPgag4xLHlGwTrDI5xhay7mBlzE66sUV3drWZ8s
	scD66mqhb8bGYaHYV2rqxLsogj8TmBrvlO6SghojFDOrxJXeCS9njgk/CvmU6MGT
	SSylg6KuCdzZJfUu0C+SeaZpgKg1YOzcMs4rBO6qsQCoPLbvkRZ8HWSExTx18atD
	o4L7d3yJzboqt4En9bgD4XcPwCLHPVBZXtNrku4WvQTHNaR4wxrw2xWIGRLDazrZ
	e+yYmAWiEJxc9uQ5Ru5ya6tpdKvcyoRxmP+Imr/6Ib9MMPunzCKSJlNKkk1rvBvZ
	6uqVLGqp5PW0YwQqIxImdA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797524020; x=
	1797527620; bh=hrskZYDnzbpW6r96+ovE2uPANrPAx6WJMl5DY2hTTTc=; b=h
	Cn1Sb/+JRWAV4/cz7IJy1mR3Vibf9CWrpkV9rrPJZIrSpP0d0o4M+cGhhMnPFe1v
	LU+0ru9b/OQe/Kq2aXkpkg0PKIefrG2xAK29zwJ0xEO/yQ1j9orr2jF1ceB66LWI
	WOPLsjVTWvQyHLcRbzNZh9E57MnUYdHgmMhWz2kq7v/Wp9is0KkRp+T2oJdUFqpM
	VrqAScsqIVQhhG4M05K56nH5wt1mdm9JL3TlbUXS2dAeJg6zZnC43JEJhiudsL+f
	9Zg45M1ZQ9074sigSeYVYkoD2bgYEWHGMlbBRfrKMUf5bmyCI1yzma1CJYoxadux
	qXP0zVN7ECGZfQUR0MjBw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797524020; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LXVuaW9uZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:jf7hqQW1YQzstqMmJjG7mu11GInRN/Ro6REtIq5L4/h6uER
	CQETSuLNIVaD8PVXxl+Rc6YLAbzhovUde1eHrhuJrf7hJFLNfvY10JHJPYX6TLCo
	vhpgVW3OCC0TBUpP/lYPvNZjf2cNPxvHn0bNp5lWpJA2sL2SJdsPic7EiVg7oM8o
	yld2cLkQL8UEFDy2qjuT8uQDV4Sr6Kt8PBy2GPjB7CQKAiY5etjSTNmlTgEjNei1
	BIZ4XaAXCuDLpoqNzCJ3mJR2itTQgm39aIm+eskAZyLOaawFPAJo1Bv5D+Mh+WHM
	N65+pFXzPpVVMUZJo9z3DkDSPXpQ8PzH2b1E0cw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:bV1V8m50fllny1SVGXdbtZyWt5O9em1rOyIEOPGyAfI=:l0xJ/lEdfb1aALd1h4yuRypUrvwGdkBDckb6wrP5u/c=;
X-ME-Sender: <xms:NAoka2qag5S5gcBVgzKeG4R8n8aqq8xHfLD1YAINb5vPBfhuDfdC2w>
    <xme:NAoka_fOCpr7Pw6Cdo2K3qv3gXoJ2wTBS766vVsqzkfByAbL_C7QVG3zwQGKvbhXC
    q--C2dNIjOhUeBBmBZn6VGvEdDxP1nyFprFHs1ZBjqpCdBep4i_YJc1>
X-ME-Proxy-Cause: dmFkZTGCfsspkvcXvue0he5GCY0Kg+6acgyKHlyJ+FwKmVM4+q4m7T1RB+uH8Bi1KW60VI
    teTtJcJCOPTrkSaJLo3h8JiJwJA2EKEWiIFSi3UK51XFmjdg88yf9gtsx6br2NtNU1Co0r
    VkueMUHS5SSksHJ/rI66xqblY9bWJnNScAluBWmuiAyZCK85fDo6+hK6yq1dnL4CoRVeTw
    JmVDbPGg1jSogfqW9tGUNlM+sQDtejTitX3Ld1czIqEHKfYxdKpjcsxCoY01jDHS0wMZXh
    hQDMQpOtwblNthYG9uvzjK90djJrg8fImB+UtG277s8WeXvfBS7ilZ9z0fMxuj0oZUJXPf
    wxlXLeW9DDirthz7S5T431ziKNT5C+79R5+HZsZ9EyoGt5KC5T8GrWpfpA5qMJ1ibkzamY
    wD+dGvgAR+CF2v71RYbD+2lHYZC2MOsv8lrxbNOL6sbv/rmQSFSmIdOz1DrwXfOWRqMKLt
    H2anVvYDdnhhG4gOi3mYNl4APJdjDvQmguBFZDlM9LXGejXidbtP5zvgWns7RZwu4N/eXM
    aHNxdgKcxlWynzNMyB87EI7os4uHM/uPYo9IOXilKdjfiklk0R4WL+gDmYk+rRB6eBiOFF
    UEZnyNiGhGZ97h72F1YPdXXt+bDOyLK8yF1/fe1qmMgm5f6NtlX1kzJbcJ7g
X-ME-Proxy: <xmx:NAoka5neKncu2U-mQrwcfeX79IpTlZI9Kj14DPykUWJqwS8dDcqW-g>
    <xmx:NAoka6CEylSJOetqY12Hd3hoPhefYI1dcjEP7HmqByJWEYnpvE9e5w>
    <xmx:NAokazDATDDwuoK-iaTGmvuaIWl42Y6C-uev5DF1xoD8bZAZ5j31qQ>
    <xmx:NAoka5Ezt--ytIhODxfTEi2H0xas9GzD80Qffz1fIn137GdzA7mChQ>
    <xmx:NAokayk1NkAygyureZ7sytXxQDwC7Ru9e0Y1ZX_hVO1QKWQEhj_dAX2Q>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 130D0B6006E; Thu, 17 Dec 2026 11:13:40 -0500 (EST)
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
Date: Thu, 17 Dec 2026 11:13:19 -0500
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
Message-Id: <20261211-b4-ovl-containerized-sync-v8-3-38df60ef4bec@bacik.io>
In-Reply-To: <20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io>
References: <20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io>
Subject: [PATCH v8 3/9] ovl: no fsync=relaxed without data integrity
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

A sync does not wait for a filesystem with SB_I_NO_DATA_INTEGRITY, which is
fuse, so that a server that does not answer cannot block it.

With fsync=relaxed, syncfs() and unmount of the overlay are going to write
the upper inodes one by one and wait for each.  fuse_write_inode() waits
for the server whatever the sync mode is, so they would wait for the
server once for every inode.

Do not resolve fsync=auto to fsync=relaxed on such an upper filesystem, and
fall back to fsync=on if fsync=relaxed was asked for.

Signed-off-by: Josef Bacik <josef@bacik.io>
Reviewed-by: Amir Goldstein <amir73il@gmail.com>
---
 Documentation/filesystems/overlayfs.rst |  4 ++++
 fs/overlayfs/super.c                    | 13 ++++++++++++-
 2 files changed, 16 insertions(+), 1 deletion(-)

diff --git a/Documentation/filesystems/overlayfs.rst b/Documentation/filesystems/overlayfs.rst
index 00ad301a1addd..61d6180c9e3d2 100644
--- a/Documentation/filesystems/overlayfs.rst
+++ b/Documentation/filesystems/overlayfs.rst
@@ -880,6 +880,10 @@ The default is "fsync=on" instead of "fsync=auto" with the module option
 "fsync_auto=N" or with the kernel config option
 CONFIG_OVERLAY_FS_FSYNC_AUTO=n.
 
+An upper filesystem that cannot guarantee data persistence on sync (fuse)
+does not get "fsync=relaxed".  "fsync=auto" means "fsync=on" there, and
+"fsync=relaxed" falls back to it.
+
 If the upper filesystem has no writeback (e.g. tmpfs), a non-default mode
 falls back to "fsync=off".
 
diff --git a/fs/overlayfs/super.c b/fs/overlayfs/super.c
index cf8ec6e6a3884..56a802cd23aca 100644
--- a/fs/overlayfs/super.c
+++ b/fs/overlayfs/super.c
@@ -768,7 +768,8 @@ static int ovl_make_workdir(struct super_block *sb, struct ovl_fs *ofs,
 
 	/* fsync=auto that is not resolved to fsync=relaxed means fsync=on */
 	if (ofs->config.fsync_mode == OVL_FSYNC_AUTO && rename_whiteout &&
-	    mnt->mnt_sb->s_bdi != &noop_backing_dev_info)
+	    mnt->mnt_sb->s_bdi != &noop_backing_dev_info &&
+	    !(mnt->mnt_sb->s_iflags & SB_I_NO_DATA_INTEGRITY))
 		ofs->config.fsync_mode = OVL_FSYNC_RELAXED;
 
 	/*
@@ -1535,6 +1536,16 @@ static int ovl_fill_super_creds(struct fs_context *fc, struct super_block *sb)
 			ofs->config.fsync_mode = OVL_FSYNC_OFF;
 		}
 
+		/*
+		 * A sync does not wait for such an upper fs, whose server may
+		 * not answer.  A relaxed overlay waits for each upper inode.
+		 */
+		if ((upper_sb->s_iflags & SB_I_NO_DATA_INTEGRITY) &&
+		    ofs->config.fsync_mode == OVL_FSYNC_RELAXED) {
+			pr_warn("upper fs does not guarantee data integrity, falling back to fsync=on.\n");
+			ofs->config.fsync_mode = OVL_FSYNC_ON;
+		}
+
 		if (!ovl_should_sync(ofs)) {
 			ofs->errseq = errseq_sample(&upper_sb->s_wb_err);
 			if (errseq_check(&upper_sb->s_wb_err, ofs->errseq)) {

