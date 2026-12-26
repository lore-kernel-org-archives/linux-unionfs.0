Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798261037;
	b=UOg6Frx6xlM8zCwGF5DbXBQGyhr96HkDmj2d0qIAFqflif8EWpDfvDRDHS+uGX8vVYdp
	 NJZ0puHnagU8TFG1TadhTiv+tACh+0ZyyiR0EZ7UY6qLd9mbIGxyb1yjb+/yrwPped0I4
	 TjFlVRyi8FJsPpAbnxa47df627MnQrbR1WqWCAY8qqm0EvNUll+JAZ2iP74jM9bxONpfl
	 MRoRMXHnLPqVDr5e1mhOUYNqJQC53Q3z8HrOp6N5Z9abzeSq8Vt8dmwrYG739LEhFckME
	 Kz1W5QRj1Is+NVKKyXqFbOZ5Fwm3kOoWQbAeVvNJUktDnE4FXNNIR+IQ8j8+NzETGRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798261037;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6ciu9eZGyjpD1P9QLrU/KvvVJfJl2Mq0oRufHOCU2T4=;
	b=YRN8/Z1g/Z9qZ2IdRL66nKWrSBeJ09XWSjqC1adgZDnv5Ghj5uanAKrKBf+EzssIKvgI
	 8j+MJjEv4CFvflR7Sn/UDD2/YhNWct+ra1gpLh+XtOPFZI//RPkN3IrxD60UYiyAJZIXV
	 BQbnZv4jmAtcpclmIiXkWSt2/Uukw2asrsh0XCMIqQjFAx+7qfjCL/vf8oUQfxY/YhDNL
	 2mJt0cIQz8ZZuGRzzDiUdC3vx8wSxJ2wiaAwRO3rPRArAiREQLTZAgpujkyOznazN/GCA
	 xRNi568YD/QS+VA9qRKPaKFVyrNMiXX+YDirqs1DUyJ6xQY5VRXAyYufsG+MgupOhPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zE6wKmT2;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A818606A31F
	for <linux-unionfs@vger.kernel.org>; Sat, 26 Dec 2026 04:57:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A818606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zE6wKmT2
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38ab58f2d41so8957591eec.0
        for <linux-unionfs@vger.kernel.org>; Fri, 25 Dec 2026 20:57:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798261036; x=1798865836; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6ciu9eZGyjpD1P9QLrU/KvvVJfJl2Mq0oRufHOCU2T4=;
        b=zE6wKmT21P2GPbsakF5/KiVWIZEvlJgWxMvia3zPPkPmk1GxcGlCz16NzgodMYxGxt
         /KVa8ja4UxbF7t900h0BM38jMy2iA1f1v0acYouuie2enftGLEF69zNO5Zkdbfl1L+L0
         ZIWFScdSSLRb5ayXLhePiyME44DfyX7iK332umLhVUR2fBJpKNC+u0x9KPq5AOAhjGO1
         sxah0P/SfB1ulP3TDKrbMu3Oe1m+iPhApInOK8RL/NESi0pcICLW4QSSHAI6VFa9KmML
         cBbyn93H1UEXZToTOzlzxnxMH9IFOc6g3CxdcTTqJVLqeiL65G3FpjX/MYF2Q6K7eOyk
         yhZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798261036; x=1798865836;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6ciu9eZGyjpD1P9QLrU/KvvVJfJl2Mq0oRufHOCU2T4=;
        b=hd2loD2CBOtY1WbJeRQhC04RXdI7ON07+nV+N8VlpNRcEZpUWT2X+lQwKoNOBfdpfM
         ilam3NbFGZESLj7oMQtLF13KuxRqXzNE6oHdolfuOKq1gmC4bPURDrMHgbxm1pRBPGzP
         IW+YUBV2/Ry7DFkDe+pubkGzoYDro0qE7fbVqDAwacqaStZj9KAkzIqJ+QIBX/gRCGem
         AfUJkeKI5LK1ehV+cgCRh5N7FHaeR3yWO3q33tXsQqii8qLFziixwwRf50zxoSxcYJ+P
         FLrPNwxRDtksupZnsAF7SXt2jpX8haCQMNBqEkoE0XeyUq9YUDe5izp5cBcyNxUUZilb
         0uUw==
X-Forwarded-Encrypted: i=1; AL+hErGoLxmBt/uIbTsRMbIAPbxqvztjY/vXWF/KrF2/BfnUPbHlt1Zanz8FclPeghgM13r6ubLEfhprKeVLhWs/@vger.kernel.org
X-Gm-Message-State: AB4q+uEFG8UtytFPaiAVdK2uyaCqD+Pg22ZAJP92OSNQl/l4ha9B92V7
	yHS5YpFt/aEYtWKofbvDGhTS4CA2yiL4v++c/fBFr6cLEp1juJPzjAVu
X-Gm-Gg: AZFdTZcvXUbr0olG1a/+MABbEHT/3kuEaHObCigi/OYVojcewO6s9/LHqTHR/f2qWCT
	yVH3xgD64y11eN26TjEU2eSzXug1+6rMfekJRGhRwQaZzCNbWB4MP1rmISIguRYXiib+9fVQrMI
	G+kEL1HOVEBZQEHvD4H31CZbpA0kKfxDl3+D7xVioGJoNpqDFwILjQYbK5uvpIo5zRGhU7kRX2T
	A2yCDRH8Os6Z0xSizbU/dkdcDZgKPQ3wUsGRmUzCWrCnXymCVB1r6WlO2rIb8TBZb0e6ifMFIna
	rBLQeKHOfXE8jo6Dnwqal++5HHQ7cEQc4V62CP4pGgRsP71uVw3cvSxEtI/h3Nn0sAWPNajW5EJ
	i/jMAoQAIWfyPhbay4VjA2c9atd2QwFoxa+JxsxLWEXzIRoRXYhi3mYrsxTfuuqtfDdypkjwSuc
	rdrqU5Q0uqWC98Qa2B08xEqFC6nxTtWp+8lnZbz4W46mhHZ1Gu5xHXcdmCX2D8Y+Qv8khZyQdcI
	/G2WWEbCs1kK10yNN6ti1i60ioi+xPs3doibKUr3Kf4MagOOwzuyiJUltHHr/+DteVBqAWdt1cf
	8Lec0lgngrCnHfyQg0vuJcjpxjbdg/shje2p2bNowV+OaNGkCai22mt3lRidsryX/uDoRBdLFj+
	Lll6q/BDSBSc=
X-Received: by 2002:a05:7300:d0c:b0:36c:a154:db1d with SMTP id 5a478bee46e88-38b181e7639mr19188782eec.4.1798261036003;
        Fri, 25 Dec 2026 20:57:16 -0800 (PST)
Received: from localhost.localdomain (104.194.92.52.16clouds.com. [104.194.92.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm30112020eec.28.2026.12.25.20.57.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 20:57:15 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: linux-kselftest@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	shuah@kernel.org,
	miklos@szeredi.hu,
	amir73il@gmail.com
Cc: brauner@kernel.org
Subject: [PATCH] selftests/ovl: check child exit status in override_creds tests
Date: Sat, 26 Dec 2026 04:57:12 +0000
Message-ID: <20261226045712.123592-1-xqjun0315@gmail.com>
X-Mailer: git-send-email 2.47.3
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

The override_creds tests run fsconfig() in child processes. Passing
NULL for the siginfo argument to waitid() discards the exit status,
so the parent can report success even if a child exits with
EXIT_FAILURE.

For example, replacing "nooverride_creds" with an invalid option in
set_override_creds makes the child log "sys_fsconfig should have
succeeded", but the test still passes.

Use wait_for_pid() as in set_override_creds_invalid to require each
child to exit normally with status zero before creating the overlay.

Made with an AI coding assistant, reviewed by the submitter.

Fixes: 96f09432596a ("selftests/ovl: add first selftest for "override_creds"")
Fixes: a1579f6bf657 ("selftests/ovl: add third selftest for "override_creds"")
Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
Tested set_layers_via_fds under x86-64 QEMU on mainline (19ccdec18fd3,
7/7) and linux-next (742bc5bf1c12, 8/8). With "nooverride_creds"
changed to "nooverride_creds_invalid" locally, set_override_creds
passed before this change and failed afterwards on both kernels.

This patch is based on mainline. The new set_override_creds_unmapped_ids
test in ovl-fixes has the same waitid() call. I can include that case
if you prefer a patch based on ovl-fixes.

 .../selftests/filesystems/overlayfs/set_layers_via_fds.c  | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/filesystems/overlayfs/set_layers_via_fds.c b/tools/testing/selftests/filesystems/overlayfs/set_layers_via_fds.c
index 83bbacb25..d58a8b140 100644
--- a/tools/testing/selftests/filesystems/overlayfs/set_layers_via_fds.c
+++ b/tools/testing/selftests/filesystems/overlayfs/set_layers_via_fds.c
@@ -288,7 +288,7 @@ TEST_F(set_layers_via_fds, set_override_creds)
 
 		_exit(EXIT_SUCCESS);
 	}
-	ASSERT_GE(sys_waitid(P_PID, pid, NULL, WEXITED), 0);
+	ASSERT_EQ(wait_for_pid(pid), 0);
 	ASSERT_GE(close(pidfd), 0);
 
 	pid = create_child(&pidfd, 0);
@@ -301,7 +301,7 @@ TEST_F(set_layers_via_fds, set_override_creds)
 
 		_exit(EXIT_SUCCESS);
 	}
-	ASSERT_GE(sys_waitid(P_PID, pid, NULL, WEXITED), 0);
+	ASSERT_EQ(wait_for_pid(pid), 0);
 	ASSERT_GE(close(pidfd), 0);
 
 	pid = create_child(&pidfd, 0);
@@ -314,7 +314,7 @@ TEST_F(set_layers_via_fds, set_override_creds)
 
 		_exit(EXIT_SUCCESS);
 	}
-	ASSERT_GE(sys_waitid(P_PID, pid, NULL, WEXITED), 0);
+	ASSERT_EQ(wait_for_pid(pid), 0);
 	ASSERT_GE(close(pidfd), 0);
 
 	ASSERT_EQ(sys_fsconfig(fd_context, FSCONFIG_CMD_CREATE, NULL, NULL, 0), 0);
@@ -510,7 +510,7 @@ TEST_F(set_layers_via_fds, set_override_creds_nomknod)
 
 		_exit(EXIT_SUCCESS);
 	}
-	ASSERT_EQ(sys_waitid(P_PID, pid, NULL, WEXITED), 0);
+	ASSERT_EQ(wait_for_pid(pid), 0);
 	ASSERT_GE(close(pidfd), 0);
 
 	ASSERT_EQ(sys_fsconfig(fd_context, FSCONFIG_CMD_CREATE, NULL, NULL, 0), 0);
-- 
2.47.3

