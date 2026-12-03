Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293888;
	b=2BSDFd3QW0z9rTzUnGvUpAr5B8kECz/UAo7+W5IYd3gZv47CG1Mj5kLR8Vgi1N45IO8o
	 TcWJMbn+ckPcUfpXyubh81oJDnEGwfrYBV5l6taiFw7zih5WVzaAN2l0qlEwm4RpiMeyF
	 UxTmSqjhcUfD9ZHh9Sdpqy8/ZMzkodVHnYLp4nLDaobmW4+nd9sNNZLrkI+7VqkNme/uf
	 oie2WkTeEbQONezN8mnEgvK4h4EEioRPnkMzTr7XzXo4y/LMlyX7T6lqmw9zdMJBQjAZI
	 qW7PAUH085RDpPJsjuPlFx0l7z6fryNwhQZspCP/AxNdGdkflYUX0Al2XWOZ84AilCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SlsmHcR4LuMzCx4iYhuWwuWPF30m2oVXxzQAT+vNa+0=;
	b=CMnMGMuOECVb5r2OpjolvplJgcPv16fqVxZP9/fl4ZW6bsTx/z5DesHW5aiIAoVlNQGT
	 NZPTRmKaBIAD6NyRzIJn9hVgRTSvP2dT+REHBfKE7cbXwF/RMYf8FpISIMyPWmT2i7Vii
	 cD5kVDIXOlDce5WUyqzE4ovDdSbEygv8JLyp74CZw4++407TTh9RwUdo04Pdr7A7Uos0A
	 d0cP4KX9csYT8Q2bySAx4LrvmhAjIBdsr0R9xhDqpj4JxxkR7635ZodBjn3ephoLNESLe
	 kO0ccEz4WFroFiWdHWLIG+Pix5xq7NHZVR6hHpDVMs+AtatFRA2b0wU8jj+GXjSSa/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=04qVEuHP;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F17FF606A32C
	for <linux-unionfs@vger.kernel.org>; Thu,  3 Dec 2026 10:31:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F17FF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=04qVEuHP
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so116440255e9.1
        for <linux-unionfs@vger.kernel.org>; Thu, 03 Dec 2026 02:31:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796293886; x=1796898686; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SlsmHcR4LuMzCx4iYhuWwuWPF30m2oVXxzQAT+vNa+0=;
        b=04qVEuHPwQCjgQJvH+rpsO+mOHf9/9I31Swx1wU20nO8jzVbq+ITiEXS/E4VcV1En9
         +Q7J0b4pp5tan9fRAXQNtpt5t3Bwi7d96OP251V3vs4uxvv/VqGL8OZncI5veD9J80Vy
         nt8wGUdqqoXh2f5Hd2kYcVxoQiznjgz30sIYDqAfOU4Utf3lwjcMrnLyx3y6unabXpdY
         OP8BoJqX9eTNjNmFzN70JcK7wSyrADnxX5fKMI9YpP876euXzX/yLN8t/oJTJtBHhQn3
         EXyUy6nlmQ1tLRijagMlmXZl/nqzL+bo9KyCPeCFU6qU6foz9IdzVdZzo6UcV/p3y5pN
         q2kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293886; x=1796898686;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SlsmHcR4LuMzCx4iYhuWwuWPF30m2oVXxzQAT+vNa+0=;
        b=Flry+PzztWrtj2EgKk96wDSsvgU2oy9IrmDs6VW2PixDsX9H9gnDVJXEQA8inLKizm
         rJmbD+//2IR5qyUhuEXGCUsZ4iwK0hMrDU+xiqKgkNdCZC9YCEG4RvPfzdvWNRF0s7b8
         ZfUJEx8xofHmGL2aThnZciq1ijQepqR/Sk2KSwht6kBJS3a2ODSlJ8qQAgikhSg/NyMR
         kiqUAg8M6X9jl955o533aqCaCEvRm4ezahvQ4n99WsmqaFfDT0p2kydwW4QC7XO3btuh
         Jt8td/d9ldIYi6T6FK9eUgnRsl0wX6ptZAf9M2e4YOmmcywYbL4N/1ndXOfNEbYRd7SU
         LJEA==
X-Forwarded-Encrypted: i=1; AL+hErG74prcvSvCfG9IrjTOpRgnKI06qxx2tsoLrRS9IDuFcWP4awqVzW1VWfqrUELPKdKsCaf4wV826yNBxw3U@vger.kernel.org
X-Gm-Message-State: APuU4Z+GMInvh/MVcpsFhAxy2dL6dM6M+xmIoe7TC3LKPnJaAEaE4L6b
	VbXbfkjQPPY/lslQwv6Zj4zl7SHSoUxSYx7/3jN37q+U3CflY+za9RW5
X-Gm-Gg: AZFdTZevGbueHSxnHJ9OfqJL172qrK0//WWGaSXfsYdYx7ASkYixpMNkD+eSN9UoIvn
	gU1ePsZbpYYAfO7gtkbAYUtuY+l3UOrX8157lugzXg9IEuczLG6jplNuO4WEikiHq91bMHZ3ekr
	6xgonvmWPgH4Y73u1qYalpmLEHBXgXwWRM4rVwnwwxpal+jMXxcDQGEHMx2EwZgHQlFaSWhI+4i
	ycLYw4/6swrPAIPPkCpbnVuzTm8oiYtoum7OuZtx+3VUsc2fA0Eh0M59VEUz0H7cPooKVZkneOe
	aD2l40ydWPgFwdvuZiznNJdB6l596uAEM1y552osIHRqdLNHdChXxdzzgVbWlHeD/mpLrLl3g5d
	JBLBxdUv6SWQMoHIHetubmXLVjcJl6J0rANE7X1T89fbxua7znDW9U2P8lx8UyOYGi7+yopNmLl
	HRf1PfB++18KkPtThK1uu2NZj5SEwVtWDbAoFNH+7/b8ngQnIPVcIT3cU1iRKEFdIolY+QjJwoh
	giAm1uo8+SnKrnncEOHregpcQboQe+ZbHxMO1b4Bsgkcn8f2f+JhrWDKzZz6iIaNq/ghh0jNMiT
	fK5p1zycJsU7wn98O27/5bO0uYqk3MdcixkednhJcCYKfq0feP1M8KHVx99KlN+CQlNGcg==
X-Received: by 2002:a05:600c:46d3:b0:4bb:5c92:ce12 with SMTP id 5b1f17b1804b1-4bb88812200mr924684205e9.17.1796293886220;
        Thu, 03 Dec 2026 02:31:26 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe005f4bdsm58924375e9.9.2026.12.03.02.31.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:31:25 -0800 (PST)
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: Miklos Szeredi <miklos@szeredi.hu>,
	Amir Goldstein <amir73il@gmail.com>
Cc: Anton Protopopov <a.s.protopopov@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Vivek Goyal <vgoyal@redhat.com>,
	linux-unionfs@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ovl: put the copy-up credentials when the copy_up hook fails
Date: Thu,  3 Dec 2026 10:42:43 +0000
Message-ID: <20261203104244.1015716-1-a.s.protopopov@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The security_inode_copy_up() function calls the inode_copy_up hook of
every LSM in turn and stops at the first error. SELinux and Smack
allocate new credentials with prepare_creds() and return them in
*new. If an LSM which runs after them fails the hook, for example a
BPF LSM program which denies the copy-up, ovl_prepare_copy_up_creds()
returns the error and the credentials leak. Nobody puts them: the
cleanup of the copy_up_creds class skips error pointers.

Put the credentials before returning the error. put_cred() accepts
NULL, so this is also right when no LSM allocated them.

Fixes: d8ad8b496184 ("security, overlayfs: provide copy up security hook for unioned files")
Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
 fs/overlayfs/copy_up.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/overlayfs/copy_up.c b/fs/overlayfs/copy_up.c
index c147ad155b79..6195e5d47174 100644
--- a/fs/overlayfs/copy_up.c
+++ b/fs/overlayfs/copy_up.c
@@ -732,8 +732,10 @@ static const struct cred *ovl_prepare_copy_up_creds(struct dentry *dentry)
 	int err;
 
 	err = security_inode_copy_up(dentry, &copy_up_cred);
-	if (err < 0)
+	if (err < 0) {
+		put_cred(copy_up_cred);
 		return ERR_PTR(err);
+	}
 
 	if (!copy_up_cred)
 		return NULL;

base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
