Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524035;
	b=HZ7uGcNla6k1Y7+mvAEdxZ+WvC4/1dWAMdyPM/Bsz8p2uofrXulKjp/M0j/df2kIhE7T
	 OmVeMc1JVPePzbE+dwjGk3TWhsw+wndRgwuiaIyp1JR7cr4Rgks2MFAvQYrIwvRUNdmgD
	 lV/KbjiLf9Mh9YeqH38D/4pb0ij1BxyMQp+RvOtjcGrL3jG6zSr6y38ZPJqWFTGHqTIXh
	 L5brLj9xlk2OR1IXc4JAL5VBpLIXUewyaZNjT/DzsihEIOwPUFbF/KebvwXh/S1bqHiir
	 cwTt5SL9BKO+P3eeXjZA0nkzNfeHaYTB4VA+qJqL0KXelb/Y5/IEGo0qvbtc7tL4B6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524035;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=YO+3VdlBDC5S2q7B4u1gPVrWgylW+PK5raPAYhjiz7k=;
	b=X71Dwt4hUyVNE9F1IsAHA9w75EJwlOOm40jUtxDKkuMK95Dw57YSqH7EUjFleh39e2Rz
	 0CjLEKEiRObk4sq0Iqs9BQpos0mRN9NLd5c++EqsgCeqdpxMm5Of9GSW8mFA3BTtkm2zU
	 drL+d3fDh20kLEihfEwms9C/B3byUZmSuJvX5aXaqr6K/mKzvOaJwceesZvmoWb2TjwGL
	 m4pILxjoGfF/oGAXWFhZzNWLtQ9hjhcM17Ckk/xJ1h0TtlBB+TKXd8f+0nz9bCQHOcprx
	 Z9wZlEE0kGIc294mqW2pZMgR7pGYn579/jUShGa10EULRHSS8Lgb7l4XDKv6CXceLNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=BaeYJbnE;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=oaUC8brZ;
	arc=none smtp.remote-ip=202.12.124.141
Received: from flow-b6-smtp.messagingengine.com (flow-b6-smtp.messagingengine.com [202.12.124.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9DA160A380B
	for <linux-unionfs@vger.kernel.org>; Thu, 17 Dec 2026 16:13:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9DA160A380B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=BaeYJbnE;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=oaUC8brZ
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 69EEE1300189
	for <linux-unionfs@vger.kernel.org>; Thu, 17 Dec 2026 11:13:54 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Thu, 17 Dec 2026 11:13:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797524032;
	 x=1797527632; bh=YO+3VdlBDC5S2q7B4u1gPVrWgylW+PK5raPAYhjiz7k=; b=
	BaeYJbnETA/VnCNV6jZqJEMZWuXRauQNBJWfj1CsBfZ6GcxYgeBWtVZ4Qdepxsjh
	+jk9m6jyHUWS5DtZ1ElyX4uIUoLvk0rDGYzlZN12Pi4T8M+O4xY0DECAN9jD2S6u
	sqQN+aAj50tw2BGPKc/Y4zsyJA4iqNiYBz/AYBw33wF6+r5EsDlSKnIjM7agjRTB
	6rgaIyhINLPR/fpPd4yBGshu9NecEP83Y/IwH/cCTC5Jok1ajeWF7TM6nqKUK44W
	MJ+QBNYO1RMoi3vfRItHb58XLROqtXgUlsyU3looY7oNxpjNtahscM+JMUmCzJ53
	6k9uLwhzlxXcEtmsobXQ4A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797524032; x=
	1797527632; bh=YO+3VdlBDC5S2q7B4u1gPVrWgylW+PK5raPAYhjiz7k=; b=o
	aUC8brZFKJKw1KlT/WuiNS1Tzf1t55kJ227iAkTufVap+f+nlfnK7r1/8f//zv4m
	iOH6jAHzVRvjGJBhFWLQPOuzwPPjYYpapTz9mW7jbLFbp+269ibZv+D6Y1uvsN5p
	f3Oa94AoS53DwnDSysjKv5xcV0hlnJPe94FQscA1prEhZoCAccai4WZiyktlbfo2
	1v0U95yWKeieF9j/M37RMXmBF8JroaDK7NTfIZ8AHYBiESVUyZEjXj2QWyQ9PVAH
	3AEmh4XKaY6XJtQTyVw90cTPThfqvQ7VkCshXwjo2qcwV+nPrnJBY3IR+qgYPESS
	HoHBERZ8MWjjziBRDdP5w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797524032; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LXVuaW9uZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:gzIGNS0eNxYRv/Qk2Z3bOWrfc4UxEe9eLYAxOh+JI/+Tb4Y
	K0en4Z2vLfOb7QnIAMns4jEk1ksvW4lLETt4JyEbHxyrrZHC1LY4qQnaSSyf1FRG
	ZJL4IwcAj/e4F+0OxNx2VbSW1JIP8yTT/gSQPdcnuj5/7WLYvCF1AWEBLXGz+fdR
	gN7jsY1trZ+YqFCtLJ4sH7jO05MH1rUvKH1g5Esex/MMSWsTTsf7ptStN1FWMCtA
	UCB8K3rEVXikAzF2ZNUPBEGUXJ93xLU1uVJd8D+zSeu61UEdh4oliU1M4jnyoAhD
	VHylnKGVg9bThk6TIAOWhgKnX07ZGKs54Lkz/jQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:tXXhq/Y82/jmQeJ5uezPvd+ZB9LxeFJuWM2J8+4XfB4=:XZHAO8IGBvWtfZT3uY410Q3CyUIW+Ll6PtmTmbu7dHo=;
X-ME-Sender: <xms:QAoka7C_hMR1SocGInpY80K0YWdIAj0KAaYWN_flIjTn6RkFE6FPIw>
    <xme:QAoka8WRjCKbi9c4grRSqhRgzVJhh7rP0VEpqfuYotJFiAFlplezI5wuqZVdCzN-6
    i81JTquLJ6OSSid2rlZUSsAlPzFrFXViowgZw_LAx6itC0jcV3dpaKS>
X-ME-Proxy-Cause: dmFkZTFjG7i9tIk40+sU4/WMRDO4OJYdyLXXaksjxv6OspiXmu+o8CghAToHwPUx+U9EwK
    mQSL0NHDDy6TmAO9Xd6HXAYjCi8CibbxDoLe9UR9XhE/rilMwP9WqgDvFuKFdkVe4UZck9
    koN4vypZOVMrGgi5X5ski5EUwKxRE6Q572Ef1WKQUQszHXQFWWPEFpmDY5IbnaCKaIHmlJ
    ViBAhaWcLs70v5AmLCPKb2tauM66hRT90pdYgrM+LmfPeuGqOpYOataYj/Wb9tvlERrA9a
    aY8uo8x3b8ZNQDaBQM19J02mzqQ8VbXqoeHVQdHj1Hz4K37QGEOFL26lYTuNphwuSOATRD
    x8b/9opdyTBy+6m2v0+PcfeZ0L3Y6pPCTvqAgPK9T80lTMZ7/6bY5pEhf8gHX3I9ek6/Qx
    gYGtSfDC7H11wZsbLLLT+C4isVdl6tEsNGtQS70M6HH6bTFbzUB1/vzoch/X4atm1swJs1
    1lq1s0RLOC8raYzz4EFlrF7Oyq94xTpjk/5tCryvWz06X3z8uL5Tj9uHy28QpKOFS89zhh
    P3kWrio12qSjCGv3ct72IFmflE2GiBrSFnYVwU92RkI6XsQrlXOseuW67IwNUq4H7usDRI
    PTZW6kYZl+ZXVhjH7yYMEiyYVMK89ZDY2hwefXYEA3NrEthixzC8jvmbNIxg
X-ME-Proxy: <xmx:QAokax8qdzPoQ6ApSYpHz5UEfFZpSm0L2Md4QUEU5mXwVGuXRk7L2g>
    <xmx:QAoka64QqeAGKGvXwo97E8f5xRscWI2595fDfCxZ5iawNf2N5Yu6Ug>
    <xmx:QAokayb2yvB5YR3Gf1t_BK5EH6rOegZdhaY_sTKZIbwxOtOoQHaQ8A>
    <xmx:QAoka08xt1wtBIUFCnhv54NILRpJyzqbEwBSve7SWs7c2D_dHTMLKg>
    <xmx:QAoka1dmnscIdJGOcuZsSc9skFrIx_H7PBRdxzhhVvIKOQvmgR-l7fme>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 7164DB6006F; Thu, 17 Dec 2026 11:13:52 -0500 (EST)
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
Date: Thu, 17 Dec 2026 11:13:31 -0500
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
Message-Id: <20261211-b4-ovl-containerized-sync-v8-9-38df60ef4bec@bacik.io>
In-Reply-To: <20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io>
References: <20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io>
Subject: [PATCH v8 9/9] ovl: warn about a dirty upper inode that is not tracked
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

If a call to ovl_track_inode() is missing, syncfs() and unmount silently
skip that inode, and the loss only shows after a crash.

To find such calls, warn when an untracked inode is evicted while its upper
inode is dirty.  Use pr_warn_once() and not WARN_ON(), since others can
dirty the upper inode as well.

Avoid the two kinds of false warning that fstests runs into:

 - Decoding a file handle can change the atime of an upper directory, so
   ignore an upper inode that only has dirty timestamps.
 - The upper directory can be filled before the mount, so track an inode
   whose upper inode is already dirty at lookup.  A sync then writes that
   inode too.

Suggested-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: Josef Bacik <josef@bacik.io>
---
 fs/overlayfs/inode.c     |  2 ++
 fs/overlayfs/overlayfs.h |  2 ++
 fs/overlayfs/super.c     |  1 +
 fs/overlayfs/sync.c      | 40 ++++++++++++++++++++++++++++++++++++++++
 4 files changed, 45 insertions(+)

diff --git a/fs/overlayfs/inode.c b/fs/overlayfs/inode.c
index 6d4ca6f3dd2a2..02cbd4dd82bb5 100644
--- a/fs/overlayfs/inode.c
+++ b/fs/overlayfs/inode.c
@@ -1330,6 +1330,8 @@ struct inode *ovl_get_inode(struct super_block *sb,
 
 	if (inode_state_read_once(inode) & I_NEW)
 		unlock_new_inode(inode);
+
+	ovl_track_if_dirty(inode);
 out:
 	return inode;
 
diff --git a/fs/overlayfs/overlayfs.h b/fs/overlayfs/overlayfs.h
index 37a810478327b..da35740910a5d 100644
--- a/fs/overlayfs/overlayfs.h
+++ b/fs/overlayfs/overlayfs.h
@@ -911,6 +911,8 @@ void ovl_track_init(struct ovl_fs *ofs);
 void ovl_track_exit(struct ovl_fs *ofs);
 void ovl_track_inode(struct inode *inode);
 void ovl_untrack_unlinked(struct inode *inode);
+void ovl_track_if_dirty(struct inode *inode);
+void ovl_check_tracked(struct inode *inode);
 void ovl_drop_tracked(struct ovl_fs *ofs);
 long ovl_nr_cached_objects(struct super_block *sb, struct shrink_control *sc);
 long ovl_free_cached_objects(struct super_block *sb, struct shrink_control *sc);
diff --git a/fs/overlayfs/super.c b/fs/overlayfs/super.c
index b0a508d812b56..7f0d6d20a4d2d 100644
--- a/fs/overlayfs/super.c
+++ b/fs/overlayfs/super.c
@@ -249,6 +249,7 @@ static void ovl_destroy_inode(struct inode *inode)
 {
 	struct ovl_inode *oi = OVL_I(inode);
 
+	ovl_check_tracked(inode);
 	dput(oi->__upperdentry);
 	ovl_stack_put(ovl_lowerstack(oi->oe), ovl_numlower(oi->oe));
 	if (S_ISDIR(inode->i_mode))
diff --git a/fs/overlayfs/sync.c b/fs/overlayfs/sync.c
index d204daabc1c72..c34eda3894125 100644
--- a/fs/overlayfs/sync.c
+++ b/fs/overlayfs/sync.c
@@ -164,6 +164,45 @@ void ovl_untrack_unlinked(struct inode *inode)
 		ovl_untrack_if(inode, ovl_unlinked);
 }
 
+/*
+ * Timestamps alone do not count.  A read can change the atime with no call into
+ * overlayfs, as when exportfs reads a directory to decode a file handle.
+ */
+static bool ovl_upper_dirty(struct inode *inode)
+{
+	struct inode *upper = ovl_inode_upper(inode);
+
+	if (!upper || !upper->i_nlink)
+		return false;
+
+	return inode_state_read_once(upper) & (I_DIRTY_DATASYNC | I_DIRTY_PAGES);
+}
+
+/*
+ * @inode is new.  Its upper inode can be dirty already, from before the mount
+ * for example.  Track @inode then, or ovl_check_tracked() would take that for a
+ * modification that overlayfs has missed.
+ */
+void ovl_track_if_dirty(struct inode *inode)
+{
+	if (ovl_upper_dirty(inode))
+		ovl_track_inode(inode);
+}
+
+/*
+ * @inode is being evicted.  If it is not tracked and its upper inode is dirty,
+ * a call to ovl_track_inode() may be missing.  This is not a WARN_ON(), because
+ * others can dirty the upper inode as well, like a task that uses the upper
+ * filesystem directly.  fstests looks for this message.
+ */
+void ovl_check_tracked(struct inode *inode)
+{
+	if (ovl_tracks_dirty(OVL_FS(inode->i_sb)) &&
+	    !ovl_test_flag(OVL_TRACKED, inode) && ovl_upper_dirty(inode))
+		pr_warn_once("upper inode is dirty and not tracked (%pd2)\n",
+			     ovl_i_dentry_upper(inode));
+}
+
 /*
  * Get a reference to the first inode on @from, and move it to the end of @to.
  * It stays tracked.
@@ -307,6 +346,7 @@ void ovl_drop_tracked(struct ovl_fs *ofs)
 	cancel_work_sync(&ofs->release_work);
 
 	list_for_each_entry_safe(oi, next, &ofs->tracked, track_list) {
+		/* OVL_TRACKED stays set, for ovl_check_tracked() */
 		list_del(&oi->track_list);
 		iput(&oi->vfs_inode);
 		cond_resched();
