Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524021;
	b=zZf1RApVjYYBmVC6+oKJE3LDpmB41DignJOUifPZ+tmhzXHcUW4Gnk/zxLmUsIrrgY2a
	 fecdbTET2gPkMS96wkOuSwtwrh8b6D65FPksI9QHY3UqVnR55EQVBwzKrqtDkRaIApI1a
	 n2FCxBLs4o6YtLoMsASADqB+TFCDYeA0ZlnH7GmrGext/ZVPGsHhTXEbUbrI4xIm9QED/
	 FHrJvKuDPVevREer6A7mXTDFXBUl/wALp09KkN5k8T/O6Hk3cn/AdmnXu/KmU/4pfN/RB
	 g+P9cR0KVpwXB5xURKFAzyRO0V2oa+4+TLyTTKF95MlCu0QsjTS1azo3efJo6UMnxAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524021;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=nAaBW3Z4PvcK7Y/xsanguS00jRP30a3IqIKzU02eFzA=;
	b=DN8QcI/DlZa1uY4tshr7OYnS8C8c1ttn+tUr0dEIoeb9VRYLjl3SwwXKeumt56K2yU1H
	 XKZY4qBTpQaSSA583lyT9ZvNFmrrjhigVBZueyCLhdPlRgtLTYIaNCxmpq8uEy5UCUnXH
	 QAWSgEoPq2vC0RKW7fJxaq6KquqCBVkBxne5+kYSAugT7GRDpn5qVLs2FYY7WiqBV4RPg
	 8tlB69AID885CxHqbinYRnWaH9UZrxOuNxYzuc+0VcWR5lDW/LZT+kcRHXhSAfT4A/NVB
	 H0GSFRkW1qXgU/jnQohUR4AyAd9p+2U3dSf1zqoyaHBDfn4UfB9GhDkik39dNtjx4pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=OSu3DPSh;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=10lVj+Zn;
	arc=none smtp.remote-ip=202.12.124.141
Received: from flow-b6-smtp.messagingengine.com (flow-b6-smtp.messagingengine.com [202.12.124.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EEA7606A697
	for <linux-unionfs@vger.kernel.org>; Thu, 17 Dec 2026 16:13:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EEA7606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=OSu3DPSh;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=10lVj+Zn
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailflow.stl.internal (Postfix) with ESMTP id A30DE1300191
	for <linux-unionfs@vger.kernel.org>; Thu, 17 Dec 2026 11:13:40 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-11.internal (MEProxy); Thu, 17 Dec 2026 11:13:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797524018;
	 x=1797527618; bh=nAaBW3Z4PvcK7Y/xsanguS00jRP30a3IqIKzU02eFzA=; b=
	OSu3DPShAhrVS5z9wOCEOH2oetSwYoF2uxDzSNKPj1knohvwGPZq/HDHE2GOhh5Z
	Kd8t7nhM3VJAMuybbppddBHqB+eq8ivufrg1D9DuxFJAWoNBa1MBl+VtQyUB6mKm
	XEkEEM8konJnaSp1SoQgxc5K+wX5vtO8f/QCRykC+EAtMKmA0fM9LqYVMPwQLg2Q
	agluT929RmZo5C4YWPLoJXZ3jj7SJA4ZZ4MDBB2ZAhIRV7gaDqKAjRnytDFjVKmA
	e/04rhNl6/TEKN4kjnFbKqb68/EYM1TkTSzQ040yuWNSbPQH2HjtR152Vhs3xgBu
	DHC0UWmjP9YePwijbVghnA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797524018; x=
	1797527618; bh=nAaBW3Z4PvcK7Y/xsanguS00jRP30a3IqIKzU02eFzA=; b=1
	0lVj+ZnwGWt8wwK8qrlfKU7Pv1CXtT0zDkrekNdBEh5oAY8o0DEr89bYXxDLDCCh
	O11nZujEguzPQITrxZs5uLqfiEt1ndKXHcDyME1C05P55uA2j+gAJTREfTXf5E57
	YquYQqT/b5REnOtH2BievZyq8iCVOGkb9g9NCbW2rpRtm94weCF+ET7Yogrs5L9l
	MyFjgyn0ByHH9TvWrEmQhC0HnXSHQqpaLNNCFwLhxWE48MYVeO8AqCv9LAG0P2QL
	O5AulpEPlZa/+rhBNmF4a2FiaKzfohS7am+kp5+z8Uuuply2ICGWg7in/h+Mb/0K
	x6g5jRJZ3zkzHFCPn9F9w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797524018; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LXVuaW9uZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:BlGXdpIX73HBpBWl+1KDrF/Kq/MlwGavLV5t2WC5F6lrLnH
	01akVGfcg0JHm5WwroQlAhwHv6q6LwRDcuMemZZ20yYDmwuJglgCBYodwqRgZnVQ
	Zm4aHXI6dJaAhiO+jbLJQrdxhNEcH4h2gFwWB+iTQY2kYCmIKClrqbPLM1uxQnIq
	qmKU6i21XObNGT1GjAOOiB1+U1PTeBDelKf4LQvtGds1ZM/RpkoRVpL9kK8/TGTx
	2bIl2g2tZuY6Ko8MonyLK5YHtLecY2DnrjRGKM3AxDJpAL8dVovMb0LVpXWtYDzC
	s1r4xqY11++lDCQ/EDOdx7ZNSqUua5TclV1C+lQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:J4bB8txFqUvW6I36Vfi7e8OHD/OWJgfkufO+gNLEp8I=:iyRKvg/gUN7bxDpuiPBDgk5SyILDZPq19zOjnWAY84M=;
X-ME-Sender: <xms:MQoka7GWsv-HdZo8SeC7Nbk6dZew8Sr2Thndk125fu7DihtluKYJOw>
    <xme:MQokayVNgjAyChHpg1hSDYD7GsGUEf1VQVhs4E8WZUXTJ4C4lK-0kYRyMvmXzZz3Q
    5wz4bgi4N-1WaadooDAnEA14M39UvGjStABBi9NJDZE57zKzTkJH9tr>
X-ME-Proxy-Cause: dmFkZTEUv+1XuPXsfnnHB9JRFYkmC9bY+cHHMzEjGIgIRVkrJcXhoLweCWVfszjuKm1j4E
    PFaIg+O6CYZVJYNuPuZHa5wE14+a8/malyBShKjHydRdVjnr6kzgcUcZkiznnpeiOtKrxy
    HmPRRc1Bca7sJE5l36g1rr4fllMpEyGKqvGzjPLpCf+g3iQUMyNYU/O/3IcLPKZiCmWXXU
    w2ZSdb56elZnVtIgB/E9KpRkzh41ef4PjxNhbZOwkv7cd6/RDtFyNhiUpHFyBXHMjQ/PbS
    /XRrchhM06HEo5fH7dIFNGlMkLWtgfy895F6qjsQ26xmLYKb8qO8awybonzG9g/z++TOb5
    2YFb77y+yp/e2hH9ylBd3QQUz2cuCgK5ISkVy1O+W6BuuW2F+Mif6zztfbLJgvAlUSVUGs
    7zOwDdXiQE3ZFkK5rrmZ71q8IywlUTj45kQMP9+Hb7D83YRsFVvzhVv8SUVS4NExT82m1o
    ZiEuNaTecA6kvQKUT1LRSVCDF7yybbxKmp0Ef/4QSYzesM+1QW15vu8qgHdDtsV1xq0rRE
    4TBOU/uU0uU0NKBg7B0zU+DcenSV3pNtAqQE0DQsvm9xvpMZAkmOgifqiM7YJjZVAh/8Zm
    Umm4qzc7Ct+0gbBpm7MYY9b7WtfA7qAFXa/m+lSaWnYOehaDP79047L4Jfkw
X-ME-Proxy: <xmx:MQoka4gO9HpFieFqA9fHSclLPiu8dpuHR0AuMlVl5t6InZCSHLVzvw>
    <xmx:MQokaxcnxQ9HYAwaExma69rPyPu6tcg5kLAKj7kex8BjiSV14YDDOw>
    <xmx:MQoka1iSAqgWYxUCZ1KUnoqxoZASoaQIk0AxDSIVq5Va_viR_AqFlw>
    <xmx:MQoka3O26ycgZuaim5OFygwljt7v_fiuSANOs8HGdesBKu1vY_n43Q>
    <xmx:Mgoka3hLQ_ISYiE8dS5oxCLYSTMZTyIb1nUjSeMRDFMtClUbAIEcsCs1>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id DC44EB60070; Thu, 17 Dec 2026 11:13:37 -0500 (EST)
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
Date: Thu, 17 Dec 2026 11:13:17 -0500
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
Message-Id: <20261211-b4-ovl-containerized-sync-v8-2-38df60ef4bec@bacik.io>
In-Reply-To: <20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io>
References: <20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io>
Subject: [PATCH v8 2/9] ovl: expand fsync mount options
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

From: Amir Goldstein <amir73il@gmail.com>

The fsync mount option currently accepts three values:
"volatile", "strict" and "auto".

All other "enum" mount options have "on" and "off" values and this is
used by the generic _check_overlay_feature helper in fstests to probe
for support for enabling overlayfs features.

This commit adds support for values "on", "off" and "relaxed" and makes
the value of "auto" depend on a kconfig/module option fsync_auto.

The value of "off" behaves almost the same as "volatile", not
persisting changes to upper layer, but it does not create the directory
"$workdir/work/incompat/volatile", which prevents a mount cycle of a
volatile overlayfs. Some users requested to opt-out of this guard rail.

With upperdir on tmpfs, overlayfs now falls back to "fsync=off", because
the other fsync modes are futile on tmpfs.

The new value "relaxed" is a preparation for not syncing the entire
upper fs on syncfs(2) and unmount and instead tracking and syncing only
the upper inodes modified by this overlayfs.

The value of "on" is the traditional overlayfs behavior and it behaves
the same as the current value "auto", releasing the value of "auto" to
differ by the kconfig/module option fsync_auto.

By default, with kconfig/module option fsync_auto=Y, the meaning of the
value "auto" is that filesystems that support RENAME_WHITEOUT default to
"relaxed" and filesystems that do not support RENAME_WHITEOUT default to
the traditional "fsync=on".

Signed-off-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: Josef Bacik <josef@bacik.io>
---
 Documentation/filesystems/overlayfs.rst | 36 +++++++++++++++++++++----
 fs/overlayfs/Kconfig                    | 21 +++++++++++++++
 fs/overlayfs/overlayfs.h                | 24 ++++++++++++++---
 fs/overlayfs/params.c                   | 18 ++++++++++---
 fs/overlayfs/params.h                   |  2 ++
 fs/overlayfs/super.c                    | 22 +++++++++++++--
 6 files changed, 109 insertions(+), 14 deletions(-)

diff --git a/Documentation/filesystems/overlayfs.rst b/Documentation/filesystems/overlayfs.rst
index 235dc06c83a3c..00ad301a1addd 100644
--- a/Documentation/filesystems/overlayfs.rst
+++ b/Documentation/filesystems/overlayfs.rst
@@ -836,27 +836,53 @@ The fsync during copy up only guarantees that if a copy up is observed
 after a crash, the observed data is not zeroes or intermediate values
 from the copy up staging area.
 
+Traditionally, syncfs(2) and unmount of an overlay sync the entire upper
+filesystem, including the dirty data of other overlays that share it.
+Overlayfs can be told to only write back the files that were modified
+through the overlay, and then ask the upper filesystem to commit its
+metadata.
+
 On traditional local filesystems with a single journal (e.g. ext4, xfs),
 fsync on a file also persists the parent directory changes, because they
 are usually modified in the same transaction, so metadata durability during
-data copy up effectively comes for free.  Overlayfs further limits risk by
-disallowing network filesystems as upper layer.
+data copy up and the persistence of other upper changes such as whiteouts
+effectively come for free.  Other filesystems (e.g. ubifs) require an explicit
+fsync(2) on the copied up files and directories to persist their metadata.
 
 Overlayfs can be tuned to prefer performance or durability when storing
 to the underlying upper layer.  This is controlled by the "fsync" mount
 option, which supports these values:
 
-- "auto": (default)
+- "volatile": [*]
+    Prefer performance over durability (see `Volatile mount`_)
+- "off":
+    Same as "volatile", but does not prevent mounting the overlay again
+    after unmount (see `Volatile mount`_)
+- "relaxed":
     Call fsync(2) on upper file before completion of data copy up.
     No explicit fsync(2) on directory or metadata-only copy up.
+    syncfs(2) and unmount only write back the files that were modified
+    through the overlay.
+- "auto": (default)
+    "relaxed" if the upper filesystem supports RENAME_WHITEOUT,
+    otherwise "on".
+- "on":
+    syncfs(2) syncs the entire upper filesystem.
+    Copy up behaves like "relaxed".
 - "strict":
+    syncfs(2) syncs the entire upper filesystem.
     Call fsync(2) on upper file and directories before completion of any
     copy up.
-- "volatile": [*]
-    Prefer performance over durability (see `Volatile mount`_)
 
 [*] The mount option "volatile" is an alias to "fsync=volatile".
 
+The default is "fsync=on" instead of "fsync=auto" with the module option
+"fsync_auto=N" or with the kernel config option
+CONFIG_OVERLAY_FS_FSYNC_AUTO=n.
+
+If the upper filesystem has no writeback (e.g. tmpfs), a non-default mode
+falls back to "fsync=off".
+
 
 Volatile mount
 --------------
diff --git a/fs/overlayfs/Kconfig b/fs/overlayfs/Kconfig
index 2ac67e04a6fbe..f1b2f3784c761 100644
--- a/fs/overlayfs/Kconfig
+++ b/fs/overlayfs/Kconfig
@@ -108,6 +108,27 @@ config OVERLAY_FS_XINO_AUTO
 
 	  If unsure, say N.
 
+config OVERLAY_FS_FSYNC_AUTO
+	bool "Overlayfs: auto select the fsync mode by default"
+	default y
+	depends on OVERLAY_FS
+	help
+	  If this config option is enabled then overlay filesystems will use
+	  "fsync=auto" by default, which selects "fsync=relaxed" if the upper
+	  filesystem supports RENAME_WHITEOUT and "fsync=on" otherwise.
+	  With "fsync=relaxed", syncfs(2) and unmount of an overlay only write
+	  back the files that were modified through the overlay, instead of
+	  syncing the entire upper filesystem.
+
+	  If this config option is disabled then overlay filesystems will use
+	  "fsync=on" by default.  It is still possible to change the default
+	  with the "fsync_auto" module option or on a filesystem instance
+	  basis with the "fsync" mount option.
+
+	  For more information, see Documentation/filesystems/overlayfs.rst
+
+	  If unsure, say Y.
+
 config OVERLAY_FS_METACOPY
 	bool "Overlayfs: turn on metadata only copy up feature by default"
 	depends on OVERLAY_FS
diff --git a/fs/overlayfs/overlayfs.h b/fs/overlayfs/overlayfs.h
index 943291da8b7fe..4749979b4ebea 100644
--- a/fs/overlayfs/overlayfs.h
+++ b/fs/overlayfs/overlayfs.h
@@ -108,8 +108,11 @@ enum {
 };
 
 enum {
+	OVL_FSYNC_OFF,
 	OVL_FSYNC_VOLATILE,
+	OVL_FSYNC_RELAXED,
 	OVL_FSYNC_AUTO,
+	OVL_FSYNC_ON,
 	OVL_FSYNC_STRICT,
 };
 
@@ -681,7 +684,8 @@ static inline bool ovl_xino_warn(struct ovl_fs *ofs)
 
 static inline bool ovl_should_sync(struct ovl_fs *ofs)
 {
-	return ofs->config.fsync_mode != OVL_FSYNC_VOLATILE;
+	return ofs->config.fsync_mode != OVL_FSYNC_OFF &&
+	       ofs->config.fsync_mode != OVL_FSYNC_VOLATILE;
 }
 
 static inline bool ovl_should_sync_metadata(struct ovl_fs *ofs)
@@ -689,9 +693,23 @@ static inline bool ovl_should_sync_metadata(struct ovl_fs *ofs)
 	return ofs->config.fsync_mode == OVL_FSYNC_STRICT;
 }
 
-static inline bool ovl_is_volatile(struct ovl_config *config)
+/*
+ * With fsync=relaxed, track the files that were modified through the overlay,
+ * so that syncfs(2) and unmount only write back those.
+ */
+static inline bool ovl_tracks_dirty(struct ovl_fs *ofs)
+{
+	return ofs->config.fsync_mode == OVL_FSYNC_RELAXED;
+}
+
+/*
+ * With fsync=relaxed, syncfs(2) and unmount only write back the files that were
+ * modified through the overlay.  Otherwise they sync the entire upper
+ * filesystem.
+ */
+static inline bool ovl_should_sync_upper_fs(struct ovl_fs *ofs)
 {
-	return config->fsync_mode == OVL_FSYNC_VOLATILE;
+	return ovl_should_sync(ofs) && !ovl_tracks_dirty(ofs);
 }
 
 /*
diff --git a/fs/overlayfs/params.c b/fs/overlayfs/params.c
index acc3391231bfd..3e503d0f08608 100644
--- a/fs/overlayfs/params.c
+++ b/fs/overlayfs/params.c
@@ -28,6 +28,11 @@ module_param_named(xino_auto, ovl_xino_auto_def, bool, 0644);
 MODULE_PARM_DESC(xino_auto,
 		 "Auto enable xino feature");
 
+static bool ovl_fsync_auto_def = IS_ENABLED(CONFIG_OVERLAY_FS_FSYNC_AUTO);
+module_param_named(fsync_auto, ovl_fsync_auto_def, bool, 0644);
+MODULE_PARM_DESC(fsync_auto,
+		 "Default to fsync=auto instead of fsync=on");
+
 static bool ovl_index_def = IS_ENABLED(CONFIG_OVERLAY_FS_INDEX);
 module_param_named(index, ovl_index_def, bool, 0644);
 MODULE_PARM_DESC(index,
@@ -161,8 +166,11 @@ static int ovl_verity_mode_def(void)
 }
 
 static const struct constant_table ovl_parameter_fsync[] = {
+	{ "off",	OVL_FSYNC_OFF      },
 	{ "volatile",	OVL_FSYNC_VOLATILE },
+	{ "relaxed",	OVL_FSYNC_RELAXED  },
 	{ "auto",	OVL_FSYNC_AUTO     },
+	{ "on",		OVL_FSYNC_ON       },
 	{ "strict",	OVL_FSYNC_STRICT   },
 	{}
 };
@@ -172,9 +180,9 @@ static const char *ovl_fsync_mode(struct ovl_config *config)
 	return ovl_parameter_fsync[config->fsync_mode].name;
 }
 
-static int ovl_fsync_mode_def(void)
+int ovl_fsync_mode_def(void)
 {
-	return OVL_FSYNC_AUTO;
+	return ovl_fsync_auto_def ? OVL_FSYNC_AUTO : OVL_FSYNC_ON;
 }
 
 const struct fs_parameter_spec ovl_parameter_spec[] = {
@@ -704,9 +712,11 @@ static int ovl_parse_param(struct fs_context *fc, struct fs_parameter *param)
 		break;
 	case Opt_fsync:
 		config->fsync_mode = result.uint_32;
+		ctx->set.fsync = true;
 		break;
 	case Opt_volatile:
 		config->fsync_mode = OVL_FSYNC_VOLATILE;
+		ctx->set.fsync = true;
 		break;
 	case Opt_userxattr:
 		config->userxattr = true;
@@ -932,8 +942,8 @@ int ovl_fs_params_verify(const struct ovl_fs_context *ctx,
 		config->index = false;
 	}
 
-	if (!config->upperdir && ovl_is_volatile(config)) {
-		pr_info("option \"volatile\" is meaningless in a non-upper mount, ignoring it.\n");
+	if (!config->upperdir && set.fsync) {
+		pr_info("options \"fsync\" and \"volatile\" are meaningless in a non-upper mount, ignoring them.\n");
 		config->fsync_mode = ovl_fsync_mode_def();
 	}
 
diff --git a/fs/overlayfs/params.h b/fs/overlayfs/params.h
index 3a514a21b14c4..880ef52e2692d 100644
--- a/fs/overlayfs/params.h
+++ b/fs/overlayfs/params.h
@@ -15,6 +15,7 @@ struct ovl_opt_set {
 	bool redirect;
 	bool nfs_export;
 	bool index;
+	bool fsync;
 };
 
 #define OVL_MAX_STACK 500
@@ -44,3 +45,4 @@ int ovl_show_options(struct seq_file *m, struct dentry *dentry);
 const char *ovl_xino_mode(struct ovl_config *config);
 const char *ovl_redirect_mode(struct ovl_config *config);
 int ovl_redirect_follow_mode(bool follow_lower, size_t nr_data);
+int ovl_fsync_mode_def(void);
diff --git a/fs/overlayfs/super.c b/fs/overlayfs/super.c
index 1a5efb2d07800..cf8ec6e6a3884 100644
--- a/fs/overlayfs/super.c
+++ b/fs/overlayfs/super.c
@@ -15,6 +15,7 @@
 #include <linux/seq_file.h>
 #include <linux/posix_acl_xattr.h>
 #include <linux/exportfs.h>
+#include <linux/backing-dev.h>
 #include <linux/file.h>
 #include <linux/fs_context.h>
 #include <linux/fs_parser.h>
@@ -765,6 +766,11 @@ static int ovl_make_workdir(struct super_block *sb, struct ovl_fs *ofs,
 	if (!rename_whiteout)
 		pr_warn("upper fs does not support RENAME_WHITEOUT.\n");
 
+	/* fsync=auto that is not resolved to fsync=relaxed means fsync=on */
+	if (ofs->config.fsync_mode == OVL_FSYNC_AUTO && rename_whiteout &&
+	    mnt->mnt_sb->s_bdi != &noop_backing_dev_info)
+		ofs->config.fsync_mode = OVL_FSYNC_RELAXED;
+
 	/*
 	 * Check if upper/work fs supports (trusted|user).overlay.* xattr
 	 */
@@ -819,9 +825,9 @@ static int ovl_make_workdir(struct super_block *sb, struct ovl_fs *ofs,
 
 	/*
 	 * For volatile mount, create a incompat/volatile/dirty file to keep
-	 * track of it.
+	 * track of it.  fsync=off allows mounting the overlay again.
 	 */
-	if (ovl_is_volatile(&ofs->config)) {
+	if (ofs->config.fsync_mode == OVL_FSYNC_VOLATILE) {
 		err = ovl_create_volatile_dirty(ofs);
 		if (err < 0) {
 			pr_err("Failed to create volatile/dirty file.\n");
@@ -1517,6 +1523,18 @@ static int ovl_fill_super_creds(struct fs_context *fc, struct super_block *sb)
 			return err;
 
 		upper_sb = ovl_upper_mnt(ofs)->mnt_sb;
+		/*
+		 * An upper fs without writeback has nothing to sync and nothing
+		 * to lose, so every fsync mode behaves like fsync=off.  Keep the
+		 * default mode, which is not shown in mountinfo.
+		 */
+		if (upper_sb->s_bdi == &noop_backing_dev_info &&
+		    ofs->config.fsync_mode != ovl_fsync_mode_def() &&
+		    ofs->config.fsync_mode != OVL_FSYNC_OFF) {
+			pr_warn("upper fs does not support writeback, falling back to fsync=off.\n");
+			ofs->config.fsync_mode = OVL_FSYNC_OFF;
+		}
+
 		if (!ovl_should_sync(ofs)) {
 			ofs->errseq = errseq_sample(&upper_sb->s_wb_err);
 			if (errseq_check(&upper_sb->s_wb_err, ofs->errseq)) {

