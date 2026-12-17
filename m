Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536794;
	b=CAwoB7sHtDiV4RQDv+F8lWVojLyjMY66A1TRaNJkT4dZllniTXz8HLreQEA9fUJYlnZP
	 t0ruE/zBbpTYMneSs7Pzea61XHWUKD+cW7EDJ0goHnnYBXAiA9QVP1+nSGuW5/qcKl1jx
	 exJazZrjZRtAl7lUein+Iq/nPaACTwnQkGvnYaGd4aIHpNqF5xQMLIIBoUMhaBLCLw+bw
	 p5dogrwBaQeUDTAG4yjd13gnUQEJrxv1QyTtt6bqS/QU1wXqkx2F4seHEH2zkhNAsYkXq
	 08QTEgwGOWNIgMAl0OUPsbMDLDrTjKJXEbrFWIySk+CV/G+EbX5OkfYoCAM+5i/HxhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536794;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=dAjduQYBnHBvllI2PMxwbPrt4Hp5IpogeVPvR1qNL3I=;
	b=XQetkpqAK3LRuzYanB7JMKI34BzZ0V6zRXhYkP7XFe+7LnEYBuTE/g/YkRnUge0R3DSP
	 qD40/icuKI998xmTnZsCUbCLRGWok5/9AfIpfhxndCLshvhRdq9/oBFwTLyLPjPCVG/mV
	 Z2xOBF+6EWw4FtUpfI8oZUVuZUXJv55XhmbeF+SdaPgA6RrdG93wQRHUEEvM8q9y+42O8
	 SLVhEXhoUB5XomS2R5FaQpW9hk2PLhvOkDj+qOCckGZHr1vW5T5VYb0/lFt3yO9Zbix+c
	 R12JjYksBSFTM89+4eOUD4vNk3D+jmUNKll2PoAz+ksRa18VaNuUKFRWImYM5YLOrag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=hSWxne4z;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=hvQaQlk1;
	arc=none smtp.remote-ip=202.12.124.139
Received: from flow-b4-smtp.messagingengine.com (flow-b4-smtp.messagingengine.com [202.12.124.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63617606A31D
	for <linux-unionfs@vger.kernel.org>; Thu, 17 Dec 2026 19:46:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63617606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=hSWxne4z;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=hvQaQlk1
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 9A23C13004AF
	for <linux-unionfs@vger.kernel.org>; Thu, 17 Dec 2026 14:46:32 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Thu, 17 Dec 2026 14:46:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1797536791; x=1797540391; bh=dA
	jduQYBnHBvllI2PMxwbPrt4Hp5IpogeVPvR1qNL3I=; b=hSWxne4zhFgp80MqGS
	uEWtbtIfb+dcXvMJyvJXn5ahAyfrEP/6bTMX0HeZ9i5OqnCTY9pOcnK6Ub14HwB+
	UJfVmdEG/U4mvQXiYMR3Jw1pXjqXieU5Mqf8QnJTzHbqLDBiYcjgt6vq20H8nMLU
	ezgdKbJGKdYaFV8aDqO/gNIaMbPtVqHvzF9lizPrtLDnVYZVz4Igap56CanHs9ma
	zh8oFgBY50Qqe8kqbIPMXpugLf11EUY2mmbi66qCnkPOMiVZWn9/jrWwOnseSPze
	Mg9EWQ+NYTizFJim0T8D2J5iFREGS5nwc1TIcc2yvtWco8wZZFRPYxPJz/1ak1pt
	Qb6g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797536791; x=1797540391; bh=dAjduQYBnHBvllI2PMxwbPrt4Hp5
	IpogeVPvR1qNL3I=; b=hvQaQlk1TIfw3k0CjWINqIATHnpJmiLs8mmcUDt4tG4G
	/VIDTNalBRBj0f5I73EFs2uTWIjXIdWJcGUHhgLNz0eA9dFF/+PwCBcLMBDXQ/O7
	W47LFYudAGIyLsWuVGKachgSNIIYP46vRCvzg0CgKsN50uW1JeKLYjMb45/afQPM
	zFS/2iD0CvyjgYpqz2DrSKRqCgkPaRkP8Q+v0DXlxSecfw4hy/+iuD09qHhYdUyc
	Q7e3qlPvcc9Fdf612DLhbmU9GsVCkEAM5B0kEgxibOLl5CzJWK+IWISxkXStHdVQ
	PRB/cQdRQcSjIi4jXrob30i+GrDv8Ms4s+uBZdVDyg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797536791; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LXVuaW9uZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:pqjchWge4xcP4uawsf5PgGReK7Xxkqm37wjg3noMmEiYEzl
	52VEllIuxZb2WTRKe4GYZTR7JapehW7RCGwM60DZKtRMDVbZywVlKyUErOIc2JS7
	HGlJz1fVXK2X9G+MSVrn4V9aO304YTquurPtm+zFsnUwbRMWkQd7Lg05LqQ0dViX
	WZGypWarR71eW9dyA6n0l4GuVUOtc5ko2yp6Meq3ZkqRUy8VVLsP4AQSF8dNuzTo
	qnrjYMlLw7+vwG38lWGeppBofPsSaTo/XmhTMI361aTwr60IWEyQzEXERXhdhO2K
	URra9DJDhfjH4uTdDvy36N1P+z4BSQKHdyySQIw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:gBx8cj56q0LzAwpIxnQdca7WSFrKHpiUyVJCvkklEi8=:sPDVmdMfbXKUYBt+J1yzDzXAYv1+SMtibS+Ps8Y0EdQ=;
X-ME-Sender: <xms:Fzwka6qrawErSiAsekD0m081ByAdd9eSh0eUaJSu948SA0Phj5zkIg>
    <xme:FzwkazenWd-ETNPfKYl9vmNItBqWORGY_lm7l35t7HGlmzz-UWhYy63RtJzxPU4Bx
    YgZEMLqFfn6jnSnBEPSBU3KGXYxQvgydqH9de_F4d65mXWJ3aLZscxb>
X-ME-Proxy-Cause: dmFkZTF3Tv0uGGihPSlDRMcnQglwl7jcWE/kchZw5NagQEg6fM53l5J345U7ljNb02+hG8
    WIXv2p5h9FzFw25YEe3OjwEPgbe4GAIJibZQy10hsRpgtbr4hC1R6f6LqFqPJBztlPps83
    OHRYa7OlGoIuZIYw9uO0sOiSXhIkFV2B4kORp0/lOXgZZL6MlBosn8LMOrxZ0njMKsH3ar
    +CobObDoJPNaLDh/G64/iJA6imuG1kibDW3SVrxxLX/k8vHPa2TzGhVQAZ6Kvwp3f9L62+
    bYp59K5TI8DVGFsxWcgQYFpoWQfJfluhPUEzm1QApJkVBu24tkYfvCQDbA+BfwYyG6pRd4
    7kOd/HOZP6mP+9DFs2UCIwsY2J7TwAh2vvI7o7gcDXWXSyBfcgDTLIS8zYnZiWZLOoiZY7
    kIWIS7qHw3QwA52cqjTdaYQRZ6g07E/uRE1jBS0Q8EHiD/PpayB7Sz9+ZypRTLgUBZvXCk
    WITSJlM04/O9I99beY+jb4p2eRR5SKb0/XA//3vAz7zEYp3V95mgKheskBIpktvwk5dKur
    w8lN2oxnx328FXzr0g9pTqQtteFCC43KZi1XZkWSlCkbF122Zabeu57WX33BnH2HwFw8OD
    cLMjchE4zZCpsPeDFhiy4hNNk96bFzXm9eO+/d/wAaKifxHXTr1BiMKoci5A
X-ME-Proxy: <xmx:Fzwka1q-i5fDgetQUymfshyJr7gdVrLeA0TUXIMJcA3AhVxG78PL6Q>
    <xmx:FzwkaykHrSnAkX5VUrB93b3ced_jIl5sNfD0wfkzgPjOC3cXRsKTAA>
    <xmx:FzwkaxNZ72hYyR725HnN9er3TvJvxXclN9BKJbwjRtV6sB5g4WfdxA>
    <xmx:Fzwka2MDQk6wlI-ubwEhWX6jsYagM3zYkhrkKIGJg010oqX8mg1HRA>
    <xmx:Fzwkax_e2ASWpJq32nyF88yfWOXfbZjLfjdB0K5i1Suz2K2ACG1ZWtR9>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 3A0D3B6006F; Thu, 17 Dec 2026 14:46:31 -0500 (EST)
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
Date: Thu, 17 Dec 2026 14:46:11 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Miklos Szeredi" <miklos@szeredi.hu>,
 "Amir Goldstein" <amir73il@gmail.com>
Cc: "Christian Brauner" <brauner@kernel.org>, linux-unionfs@vger.kernel.org,
 linux-kernel@vger.kernel.org, NeilBrown <neil@brown.name>
Message-Id: <20261217-b4-ovl-fixes-v1-0-96b0ddbee4fc@bacik.io>
Subject: [PATCH 0/5] ovl: fixes for readdir, chown and NFS export
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hello,

These are five small fixes for overlayfs.  They don't need anything from my
sync series [1].

Patch 1 is for nfs_export=on, where a file can get a second file handle
while it's being copied up.  Patch 2 is for override_creds, where chown()
can give a file an owner that the mount's credentials don't map.

Patches 3 to 5 are for directory listings, which can leave out files or show
deleted ones.  Each of them has a cause of its own: an idmapped mount, a
reader that gets killed, and a lookup that fails.  Neil has a patch that
replaces the lookup from patch 3 [2].  If that goes in first, patch 3 isn't
needed, but 4 and 5 still are.

I tested each patch with a case that fails without it.  The overlay and the
quick generic group of fstests give the same results with and without the
series, with ext4 and XFS as the upper filesystem.  overlay/077 tests the
code that patch 5 changes, and passed 40 times in a row on ext4.  The
overlayfs selftests pass too.

This is against vfs.all.  Thanks,

Josef

[1] https://lore.kernel.org/all/20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io/
[2] https://lore.kernel.org/all/20260929034158.1455429-8-neilb@ownmail.net/

---
Josef Bacik (5):
      ovl: keep the file handle constant during copy up
      ovl: refuse chown to ids the stashed creds do not map
      ovl: don't check permission for readdir's own lookup
      ovl: don't cache an interrupted readdir lookup
      ovl: don't hide an entry because its lookup failed

 fs/overlayfs/export.c  |  7 +++++--
 fs/overlayfs/inode.c   | 12 ++++++++++++
 fs/overlayfs/readdir.c | 34 ++++++++++++++++++++++++++--------
 3 files changed, 43 insertions(+), 10 deletions(-)
---
base-commit: 838485fb8d920d6117e1e7dd0be03f17582ae092
change-id: 20261217-b4-ovl-fixes-0b45608141dc
