Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536814;
	b=UYUcrj6CVTYLfSv8WgaEG3jmnrSnNHo5lInxjup+1Sor0PzUJBCEr2mdH55c6EQ9u/an
	 FzEDaQAWZlVOvdIGx+Pj2Q5gxBy+ugqlasTemtAMAxPIqtxmESzV846H7aHF1cHTWOM8M
	 QYBXF4cEyMiG5Ed4zaeoWakWpPd9mdFrufwsUckK2DwEbxX6TMpYZJfRpn74yVtrZnyVU
	 8dI0Nu3blneX3lXBfPnSWMZ4I/0ZJUdGOaDGnStAEI6Mnc+sXT1hrUcp3J0+vw2jmv58P
	 eRDH5HLoF/6OlcWle4tXXAlYp8mllmcoUYLp7vjXNJbQz1joRS++AONH9yj1ne+k3Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536814;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=Bm5CjEHUvZ6Hw4lRR6oe+Rrr64vZIy1y/kWFX6QlPWg=;
	b=tpVacTZH4LKKsyLUNu3z07n9+Ti9kIkCKTcQaJATKr24iFi37yNmqJsgUvl6RBu/dkV2
	 MF/tNZpShNJmBWYPfyu6t9xhWiBH2lvCF8oKTGpE+bfRazpouN1t5Pl3cX+7+6mn4Pw7j
	 XI0eK43rtBNouX4Rg1k/V6wlAEtxn0NEFIuik5FsK0vmx3mLodDJu2Sx8QTm9EF4JDm9M
	 xeVpCDxdsmpbezvL43utWRyaXycvm4Few32+mD0KsdSHdkbl6zS+KDtxaQ0SQdvHc4jiX
	 F1z9l3SFE5LkNfDdKrc0vdGermtiO/G8sMGZiUvXfmO25FOQ7HsZN9BqWGI8Ybds4dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=PETO+9wh;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=zyzU6FUC;
	arc=none smtp.remote-ip=202.12.124.139
Received: from flow-b4-smtp.messagingengine.com (flow-b4-smtp.messagingengine.com [202.12.124.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A551A606A32D
	for <linux-unionfs@vger.kernel.org>; Thu, 17 Dec 2026 19:46:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A551A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=PETO+9wh;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=zyzU6FUC
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 303691300549
	for <linux-unionfs@vger.kernel.org>; Thu, 17 Dec 2026 14:46:53 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Thu, 17 Dec 2026 14:46:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797536812;
	 x=1797540412; bh=Bm5CjEHUvZ6Hw4lRR6oe+Rrr64vZIy1y/kWFX6QlPWg=; b=
	PETO+9whYU4Ijupw5W4k9eNYhD66QjdS2GkntvZmT+SRmsqu1r26pjKvD4uRCNwy
	38QgOj6nYI+hrAAfiRubtQgI6bOOUrQVXryqQiHWavuMY8522U+99YH9EsM2v2Zg
	fm5zBDPN+pNqVW7A3hrcl3pe5h+hjz/u/4mtxrxoAh+VPMqo7SOrO07QoC7Y35J4
	o3NljkZg2af/iV2x9sGbLbe77igvnzn+ExC+DXcJLcabUdi3k7Vg1fQxFqwEPfGq
	Gxeme5wU65DlgADVy6VndNzdo+J0efcwjMoTP/LBoL9Hq5dEkZRcwrFt22+L+xmi
	CaZF1Zfbg8HhZDSLwP5frw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797536812; x=
	1797540412; bh=Bm5CjEHUvZ6Hw4lRR6oe+Rrr64vZIy1y/kWFX6QlPWg=; b=z
	yzU6FUCI/VbTAPbabfwG8dDb5EmLe1rw9rWlr8WUESuWv1DQUXt0w29MBtl7EAhb
	epyToWrwxJPK6EE0JBbfqv7EOWWxsaK0z2Qhh0XFSPtFhHAhBbmm36VGOVqVzdIF
	av6bVQwvfSLeMVVWLTu6F7qrWwscBch4epDf9OAYluOyrZfVMgYChzqp82TZ2BEY
	Qs4ve50x6XXsUuI484CLmF11Ne49v8AX3ioaazGXHXjLP085J7+7QcCyZW+7gxuh
	Bmczg2EPKnZ7BZKXxulJUaZAoEW51XJBTtmI4PjpzSjpd1C7L84JtMqO4tOYfGCt
	oOzSbtMTJeV+2RPvKwPWQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797536812; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LXVuaW9uZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:GS2ocyLRyS9d1aZ9mDp68ZN/ZseKQMxB9BV6eYd8k8YFCrN
	VlWkG/5ARgzJqnrqiMezBwHntfOaO6SPlR2E2TD83peXgor0f5hX5S5/Pz3k11jn
	yGj2zVU7louOZQ3ngQCHLObFUj1fj7C0QevcLvsSYHlTx2v8ywdPywjkcICiUp6N
	Tn1RmsxQ2z7oWQGwtEQf6Drd0NvWVzh0XtHJ8YMBKfhNkagKXbCHapcnrOINjdOB
	WsHxQwL6XeMCD4RRwQq1CrDYhc5m3ffDSsiZ9YjusTXoWLQltjAiulN3+SHkJ1VZ
	YJm6NH9VPKpGkeZs8L/NmykQAAkRhxZiCaOTyFg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:eQSH0aynCKxmCpM8dqzwOR45GgEKFqXHMoPiMfWkOPY=:cGVtmxnirKxI2JAY7Hqgh6evrpChqAwG0+LOgd49FIE=;
X-ME-Sender: <xms:LDwka0PHHcHDERNxOhJBiNaxurFaYtgRrzIzNbNpAV9zOHCl9rW4zA>
    <xme:LDwka1zdBqKcur4V-UrBCxRf2rX0Tg96Q4ZUbO3R6ou_Ct98tRkT97ymge1CWjVpr
    bAOwkRkS2_tNezFLmkAyikABAcS3Zn09jnOqIUzorzwrnU2Z9NRfYnx>
X-ME-Proxy-Cause: dmFkZTGO7IooigHMWEqf4Ug146byo7PEY3AFfJLgsVzvbwW9vMinS1NjgtCmgPN+KaMij0
    MwfZpTuCuNuLw2AsZicNTsWtRczt7mONj6/I4kzWwtsm2cjCQ2QMkXk/esbqMjdWpmQoEi
    5Ks/pEA/l4hr1qsde0YXKjCyDuocz3nnO/2kx4RmilNrXH/tUtB83FAHIQWg01CFVtqr+G
    Mn8qjmCI7myt3MHTEh5fMtg29G2ikTgjwEaAbFJAwYO1EtgHiPykwKxS/JZcIg6PfpP6x3
    Zqj9yAdN2XFdGqLSjJ4QnDs1FZrE/7z6eW8TDmGry+S5CmhueOYwMj8/h7vFM+vatITILW
    jUW4Ax0gloX7NhzRpyIa5ZKeQf8Mxt2UYw+8osvfkaA0XrUN+qmBcu6ZulAtiu+ygXPqdo
    SJtAqpMaTtdu6qSdMo/yC1r7WzSpcDlbfX7rBeEToGEGEWf7uVlsA8AQsmwiobzdSTqHNS
    sb6EQodBa7TVDgUee2DnUipI4JWiQolgl7ZYKcORA+bH4NKwMjim67JIx92hA2fj73r32Z
    fRf1GVcpjT2svwlV0QMg3f9/wCU74reIJYxvQbYykJYe7J+lRc0Gyh6C1rUkO+pR81Yj9n
    XXrE54HH9TmtGBge47z+Cg4BWQmyiFqxzc2rfo9oFkRQVea9N1lEP0JnlyvA
X-ME-Proxy: <xmx:LDwka2avVNUHfRxq0aV40pdfekUSiOSP41m_JPjQhIL7yqsN2esenw>
    <xmx:LDwkayWsqBTg0sobCFYXqPbdmN8czofsCUUFgwF-cneykgHn4aKThw>
    <xmx:LDwka8jRz3RlcgoyILAp7v-WMSCx_tJNTH9A3Vw00StvHfrbak1uqQ>
    <xmx:LDwka4tDxz45W5ExzU6Li5dXADxAqGX8cBfBBXizEWYHYaHfZOKReg>
    <xmx:LDwka1SchNbff8wGXzxPzixVBuWXqDACsbJr9r5Kh4RVY5c8BckilJMR>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 1BD7CB6006E; Thu, 17 Dec 2026 14:46:52 -0500 (EST)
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
Date: Thu, 17 Dec 2026 14:46:31 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Miklos Szeredi" <miklos@szeredi.hu>,
 "Amir Goldstein" <amir73il@gmail.com>
Cc: "Christian Brauner" <brauner@kernel.org>, linux-unionfs@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <20261217-b4-ovl-fixes-v1-5-96b0ddbee4fc@bacik.io>
In-Reply-To: <20261217-b4-ovl-fixes-v1-0-96b0ddbee4fc@bacik.io>
References: <20261217-b4-ovl-fixes-v1-0-96b0ddbee4fc@bacik.io>
Subject: [PATCH 5/5] ovl: don't hide an entry because its lookup failed
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

If the lookup of a file fails, a listing of a merged directory can leave
the file out and still succeed.  For example, if the inode of a copied up
file is damaged on ext4, cp -r copies all the other files, prints nothing
and exits with 0, unless that file comes first in the listing.  On ext4
itself it says "Structure needs cleaning" and exits with 1.  With this it
does that on overlayfs too.

ovl_cache_update() looks up files to get their inode numbers.  With all
layers on one file system, those are the files in the upper layer if
something in the directory was copied up.  With xino it's all files.  If a
lookup fails it returns the error, but it also hides the entry for good.
getdents() drops the error if it already has other entries for the caller,
and the next call skips the hidden one.  Everybody else who has the
directory open misses the file too, because they share the readdir cache.

Fix by only hiding the entry if the lookup says that it isn't there, or if
getdents() would refuse its name anyway, like one with a slash.  The call
that gets the error still fails if it has no other entries yet, but the
next one lists the name.  The inode number is the one from the layer then,
which can differ from st_ino.

Deleted files are still hidden, because their lookup doesn't fail, it just
finds nothing.  But if the lookup does fail, even with -ESTALE, a deleted
file can be listed now, and opening it fails.  That's still better than
leaving out files that are there.

Each entry is only looked up once now, and not again for each reader in a
directory with xattr whiteouts.  So a file that gets deleted there is still
listed for those who are already reading the directory, like in any other
merged directory.

This needs "ovl: don't check permission for readdir's own lookup" and "ovl:
don't cache an interrupted readdir lookup".  Without those a lookup can
also fail although nothing is wrong with the file, and a listing could then
show a deleted file or a wrong inode number.

Fixes: 9011c2791e63 ("ovl: skip stale entries in merge dir cache iteration")
Signed-off-by: Josef Bacik <josef@bacik.io>
---
 fs/overlayfs/readdir.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/fs/overlayfs/readdir.c b/fs/overlayfs/readdir.c
index 8f68a6d28f9d7..b0925c2e3d25b 100644
--- a/fs/overlayfs/readdir.c
+++ b/fs/overlayfs/readdir.c
@@ -29,6 +29,7 @@ struct ovl_cache_entry {
 	bool is_upper;
 	bool is_whiteout;
 	bool check_xwhiteout;
+	bool looked_up;
 	const char *c_name;
 	int c_len;
 	char name[];
@@ -200,6 +201,7 @@ static struct ovl_cache_entry *ovl_cache_entry_new(struct ovl_readdir_data *rdd,
 	p->is_whiteout = false;
 	/* Defer check for overlay.whiteout to ovl_iterate() */
 	p->check_xwhiteout = rdd->in_xwhiteouts_dir && d_type == DT_REG;
+	p->looked_up = false;
 
 	if (c_name && c_name != name) {
 		p->c_name = c_name;
@@ -611,11 +613,15 @@ static int ovl_cache_update(const struct path *path, struct ovl_cache_entry *p,
 	this = lookup_noperm(&QSTR_LEN(p->name, p->len), dir);
 	if (IS_ERR(this) && ovl_lookup_cut_short(PTR_ERR(this)))
 		return PTR_ERR(this);
+	/* Look up only once, so that a lasting error can't stall a listing */
+	p->looked_up = true;
 	if (IS_ERR_OR_NULL(this) || !this->d_inode) {
-		/* Mark a stale entry */
-		p->is_whiteout = true;
-		if (IS_ERR(this)) {
-			err = PTR_ERR(this);
+		err = PTR_ERR_OR_ZERO(this);
+		/* Hide a name only if absent or getdents() would reject it */
+		if (!err || err == -ENOENT || !p->len ||
+		    p->len >= PATH_MAX || memchr(p->name, '/', p->len))
+			p->is_whiteout = true;
+		if (err) {
 			this = NULL;
 			goto fail;
 		}
@@ -908,7 +914,7 @@ static int ovl_iterate_merged(struct file *file, struct dir_context *ctx)
 	while (od->cursor != &od->cache->entries) {
 		p = list_entry(od->cursor, struct ovl_cache_entry, l_node);
 		if (!p->is_whiteout) {
-			if (!p->ino || p->check_xwhiteout) {
+			if (!p->looked_up && (!p->ino || p->check_xwhiteout)) {
 				err = ovl_cache_update(&file->f_path, p, !p->ino);
 				if (err)
 					return err;
