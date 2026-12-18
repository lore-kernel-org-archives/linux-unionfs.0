Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592836;
	b=TaaDYHBuIRNK0S400kVwqA1Qn34OAteGjlC1ArMjU3UpGGozC5t+VQz1/j59EicQScTM
	 36RNoujXxI5Rcl1UEJVgF/40ILFZdwPIScZ4sXQf2/94JgN8bC7KzSqYCpbgx27uHxn65
	 lLC1qFQmZuRg5mOzYPfWLcFxW9Yc1finqUEqYFqIHQpklBq77Pi9jcfl7fcKujy29s/Qr
	 MFZXmOj1is6Ixuq1trfQCoKmextrfKCjTtejiUIdtV0epbhXPjXmRujsBeLBA1ggKdlKw
	 +QhvBcO3Y9byG82+fHKvbvOxJNTJH+FEazBJR/x2mO5qKCB/YdTzS4c4ki6Xf7QSIAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2tD91WQkginQhAUte1Anf3Q6Yh9UHxur7uIOtMnDANM=;
	b=I5kuGdpntGtAMcufP8FvaGBYvPuU/om5LJYICdmG4dnS5kug9C432xgCuqNMm48dQgRr
	 3vPa+PIYjbBpPaA6YzV51aJwTBItb2tBAh9hTLpj4HkVwmA2FDgHxnWQ7BUbzDnkcWVw8
	 IKL0dnUaDZmKR8Uf6qYyRF5g5cTDBIvuwOPOTbGFxEVUUoyw4M9PI8+kodDh7BRaUszzY
	 08pUdXGE9GCggdGgOKdlzksLmEHBy8ltnAGBQ70QfedyVFA+Y67bmwgqE5w0jWZ2TkEqc
	 MUWn4B4V5fOwTjzUkTgkP8vC0ZL3chroNbg6FOQcl6xspPLH4ynSlKbj6x7NtGt0qTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="WDL/3A/b";
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D43BF606A32D
	for <linux-unionfs@vger.kernel.org>; Fri, 18 Dec 2026 11:20:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D43BF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WDL/3A/b
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so13406555e9.3
        for <linux-unionfs@vger.kernel.org>; Fri, 18 Dec 2026 03:20:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797592834; x=1798197634; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2tD91WQkginQhAUte1Anf3Q6Yh9UHxur7uIOtMnDANM=;
        b=WDL/3A/bU5CcHDvygLSW7J3nSxs38QCcR++ylz9sI2F8XLk49PBn3JGAosw27bywgu
         dx+qVdf++eY0Rzbg8SmMNiO7lpPpijIUGuw8AD6k1gTnnGSvitclzm6KTZ+JrSSZGtcz
         6B6Tej0kp0HQxsszpQG35xNXmQeli8QZ9uj94fR5ItsD2uJ9yZ6VyIOJ80085+Fg4TaM
         7GLTbgI0vH/BFB+kKW/XuJJYt9eJCnFlNjwqtTL5CqpPwNtXaD3sbUhhYBMYm+uLz77t
         up4N3rU/CKg24CEyTnwmoMIY2acVDXdBPlR2udo1bKrBbCv99Qib7g5C8xdtyA4P1MRe
         wfLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592834; x=1798197634;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2tD91WQkginQhAUte1Anf3Q6Yh9UHxur7uIOtMnDANM=;
        b=FQ9D2elIwrplBWmgLMKEfJ9Ekwioen0JIWLx4JJd69oTV/BWs28bFtduwE/194tnUq
         OVMI9qvpHHzJbPnBJpnbZbWvd9TRfN7pRRf7YW37qahL5avpNWxSIdG9dq8W4dOG5z70
         QOozT39+hpJ56NdjISPl57TAKIYVSDOqWNYgdTnYMXZ7UHpgG8jRvY8XBuThHTXTAQdk
         XPjTEVYL5CcnAUXnyKYyjFivGjIo0Sn0bSBBSzyVucGJ6aYs8zbSKSD1yFbCgCz7KQbE
         DavitKysLPLS2zTWJ8H9rMwvlBbmZhlzC5AYA45MXgRmYpBXH0DPYW88JEve/YRDuRww
         i0Vg==
X-Forwarded-Encrypted: i=1; AL+hErF11ky8xOdJ6f6N67UaW2zZidwHTSvNsgQkYXVGBhFfBmFosg4h/84VPihvCFY6dCJ/5BmqbnBzw2QrXRLD@vger.kernel.org
X-Gm-Message-State: AB4q+uE3bxFEjp7Bl4uyLtfr7nS4slqBPZrr01Cd2sOf19NLt5QoBTbx
	J15dtUyD+rlKw4e0+7jppxIVUUNcIvnuTWqYzRxU6YeoV4+kJXCaMD2P
X-Gm-Gg: AZFdTZfu8MUurDrZk4fl1jvWxi9+eYJK/0+JupQrGr/L3BSNrqzD12BEF9gLCgJnlsg
	9u87O7JW1DtRgeTlZ8lG8TvMIahQYyQJyOO1DPZzKWMaKkIoiV55mwGotHjzUdVXHDCu8a7r5Xu
	5jg3zo+bclps4tnYWm++B771Vt8jUbs8lRc5RXgmfu+QLmKxIU8opMt/wDtT7Fh0t6LrK2eT4pm
	dJyREYoYkyGoZCdcYypkafsIiS9l/HjYhHV3uiUhqwmbA+b+HDj6zv+iZYiy21wnAQTXqIZERaT
	GKe10vCISnFtVldISRlH6KPo0WxLRjEgU4Rtjo+uf9SbWdUGhS5iF+4unD9PPo77YGk45LUBSf6
	uJMeGvI270zX0r+w3t/0hZ4N/PvOok5YVg6sUmN+azQ/eXepcaF/DTI4kGWnCo693qKVTZ7jgCJ
	GYc9+INMtwX8/3y0cMUmqNU3WD/au740NB5G0v2bHYwrkbD9cmZpchkmblhFb9eYwtInWhJmrPa
	D8lEt+8i838cKu2LmDIHVnH1mHDMoZQDUbqoz2CdQuMmKGSEVX5kFZKyOLtAKfRvRk14GWw+V4P
	UUPAG1dfqztlk0rZOkT0by/g4nrPo1Jggy9XrEcrtwCVKweXWa3AlYJV+sbInY8EGuM/dkzSogV
	HYo5X1fkk65w72Imxqw==
X-Received: by 2002:a05:600c:3510:b0:4bc:d9d:530b with SMTP id 5b1f17b1804b1-4bd9e0ced10mr92754775e9.23.1797592834036;
        Fri, 18 Dec 2026 03:20:34 -0800 (PST)
Received: from localhost (178-84-201-199.dynamic.upc.nl. [178.84.201.199])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8c775a68sm288433705e9.9.2026.12.18.03.20.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:20:33 -0800 (PST)
From: Amir Goldstein <amir73il@gmail.com>
To: Miklos Szeredi <miklos@szeredi.hu>
Cc: Christian Brauner <brauner@kernel.org>,
	linux-unionfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Chris Mason <mason@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] ovl: check ownership before changing system.* xattrs
Date: Fri, 18 Dec 2026 12:20:32 +0100
Message-ID: <20261218112032.4010454-1-amir73il@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Chris Mason <mason@kernel.org>

A missing permission check for system.* xattrs can let a task copy up
files that it doesn't own, and change xattrs that the upper fs reserves
for the owner.

overlayfs works on the layers with the mounter's creds, so it has to
check the caller on the overlay inode first. But xattr_permission()
leaves system.* names to the filesystem, and only the POSIX ACLs get a
check, in ovl_set_acl(). ovl_other_xattr_set() passes the rest on:

    vfs_setxattr()
      xattr_permission()                  0 for system.*
      ovl_other_xattr_set()
        ovl_xattr_set()
          ovl_copy_up()                   as the mounter
          ovl_do_setxattr()               as the mounter
            f2fs_xattr_advise_set()
              inode_owner_or_capable()    tests the mounter

The copy up stays even if the upper fs doesn't support the name.

The fix used here is to require the owner or CAP_FOWNER on the overlay
inode first, as ovl_set_acl() does.

Other tasks can no longer set or remove these xattrs on a fuse or NTFS
upper fs. Where their calls failed with EOPNOTSUPP, ENODATA or
EOVERFLOW, they now fail with EPERM.

Fixes: 1175b6b8d963 ("ovl: do operations on underlying file system in mounter's context")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Amir Goldstein <amir73il@gmail.com>
---
 fs/overlayfs/xattrs.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/overlayfs/xattrs.c b/fs/overlayfs/xattrs.c
index acc54f6138ef5..8f3d3f51fbeeb 100644
--- a/fs/overlayfs/xattrs.c
+++ b/fs/overlayfs/xattrs.c
@@ -222,6 +222,14 @@ static int ovl_other_xattr_set(const struct xattr_handler *handler,
 			       const char *name, const void *value,
 			       size_t size, int flags)
 {
+	/*
+	 * The VFS leaves system.* to the filesystem, and the real filesystem
+	 * only gets to check the mounter's creds.
+	 */
+	if (strncmp(name, XATTR_SYSTEM_PREFIX, XATTR_SYSTEM_PREFIX_LEN) == 0 &&
+	    !inode_owner_or_capable(idmap, inode))
+		return -EPERM;
+
 	return ovl_xattr_set(dentry, inode, name, value, size, flags);
 }
 
-- 
2.56.1

