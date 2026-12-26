Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798262654;
	b=mYZh+NiPcJ/W+o52Vz8nt1U4CsTuF8ZZ0acPfSSpHqN3yDaRaZnyLabhkx7tpKG9OpYL
	 Kpjv7bKKNjSoYK18lpmztbHbAFVCMNw03wJsGEo/VtMh5apjJejVfN6DUl6Rv8PweindP
	 9LaZwbjCHN8CDZ+RvimV3KUuEjasgxn+X26TDugxiXYx2Bhfi/LSJSpqJKqH/KgrGvx7T
	 AwaC3XyXI/MuJzJ2kahl7zWVHx3b3WdspcZvhGK8708dtGp3XCsitLP/3tAUqaB+ZYzwd
	 dR4TmAgQx3mSPQdRxBrGr8x9mkQn6PpveS1Lj8v2JLEW6++I2JnBgJYWEH9z+vAh6BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798262654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=utKMIkK3V0Pz7iVY1qQa02wyB3PcSazz/Eoh0Sl8nJM=;
	b=mfSqZ3Q1KFlKhGbWn1+6uJsn2UCdSGU0RdQ94Lv41YfiYpyv/GQuhdXtxxsc2HxAh7h2
	 AsbyzSnhUQW+c4DYHR6Dx4zS8LERbjnuENv7EU0Rbkvkq3ajpo7156TwKW6WkDX6sGUOc
	 VEpMFnw9qppFTTDFDSAzWUUOS2wiAy2fymCtszxQTMUXUbmUgZcR9XJYXoTIJGLg6prwZ
	 fV4PPLODtBmFikcbsWlYvHJK4TNVH0jvt94bf+VU3vdtTCuDgH1euQLh+1JtuwhxGlmlz
	 ZXeC30rnrUJhXspO3HNwWlK4F0C1/mM/o+YcPw+kQRwp0FyNU1egsB9JHyx075hWE0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zKK5gio4;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7112A606A31A
	for <linux-unionfs@vger.kernel.org>; Sat, 26 Dec 2026 05:24:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7112A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zKK5gio4
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38d387cb0a3so389816eec.1
        for <linux-unionfs@vger.kernel.org>; Fri, 25 Dec 2026 21:24:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798262653; x=1798867453; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=utKMIkK3V0Pz7iVY1qQa02wyB3PcSazz/Eoh0Sl8nJM=;
        b=zKK5gio4aFrshDK1Ony/U8FkQIx8cxwf+bShEU2S4goAzzTY5yePTflEc7olX5HKE2
         BaumEuP09kbTlchkPLRF/C3tvhIIeHeOq+76FftcFGXx+sZNRbb+6Aa3tV8ffYrMFGbu
         KxbPKS8u3HbpUm9bzj+3Ge+GyvSv4vPdz6BgYDZr08wx9Z9zfCyXFquUGxU6B1OxnUbB
         HQjW7VkzKIGAAjqNJg4fhhy14kp/vqVsbwVtQQPAzM0QLS4J8fsXtqY2Yzq4Zt0jl1HT
         j/3dE6G/K1P+vxFboKmhWP6kIbuPDAamlPAwzAPnmmaKxBTSYAu92AEIXBAduaoTDBsc
         iU+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798262653; x=1798867453;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=utKMIkK3V0Pz7iVY1qQa02wyB3PcSazz/Eoh0Sl8nJM=;
        b=Y/XwneKhgJ2Ayd1ZTVI7e1V/g2CwvRaejeG9Bo566lSA5V6ibqkj2pTAA0LQ0+W0CR
         crM6Zx1hSqA6CDatAt257alVWSrIsO49AbkwNExUuXaNxR7RoXse8Al4byCqbay5Gowv
         HTWpDb3kmAoUg4j9zJftOqBFw2c46uNpaV5Oj4LyU0xj7llR15BLJ5xvB+uD2hobilV4
         Pl62jFihJ4IQSeAwy6o2auhrQ9lJVNWbwwvUWkLDgkmHvZrC01JYoSdQRyTcAC84MwQ9
         6qxZqf3mMlhUi8zTCyKrbotqn+Ge6Uc3X/5awKvsMlIIhuyFiQhxg4h8svDW6MJw5mNT
         hxZA==
X-Gm-Message-State: AB4q+uGT0bQzBiGz7nqsJ4V47JoQcqUQHDwnzoyrjyvbS2SkQcLfIiXu
	EAcNfQacXneX9mwVuiOXb0MBoXgE37Uofnc2G7C6PQ72Uxq7g1TytTlx
X-Gm-Gg: AZFdTZem+cPj3nlqjb1f1mH5I3C+DcenIPLGprmqtBh53N+7g3X6k7e0R1gvxqqC1UL
	jy7BfYc62Yl1hSS6vOKI2kEq8G6eLxrT1KCiuc2wcWWSBvQRvNdWdjnPylhD5CdXrL8dgY9nayN
	tXcXQq2iCvXvCzBWjcyOXrjPv07YHzlsyCleKzb63hi4leoMlIVb98jMzdktTPGPdI6Y4GcQvzw
	+FnySckp/G8uby2X5q5ZXyFsHjSta+KN6uq+NoxEeYW1r2EVzBsuOAEDYVYM5OpsP6nipI3wIaE
	4+wRbcQDk6rxvDF3mr2mde4A3tctskvk4aExG8h9iTJJUxrPffCDWjL4z+DA/Mf02u4/tSaCfvh
	Me6XljhlqrNLubACnBzTtEGlv7EhRUsaObZOWVHgaaH7xy4oCGi/q6enfSZaELbJIqPI4XO0Cvp
	jcPDF1TjW7Ump9XqBBnjhwMahWTfARApIquXJJQ04sW53/8744xv3ACmEmDpRydO6Cey+HcQxg6
	9pR9utR37iE7iJwESX0gn/2e+x9DrtW5+Qe5a60xd121nwDn494FqIefMmawtltCu/uTUaFHRUI
	+oEcI0UN2p6lpVv+T0cKluwU2mjHDKOyP8uNanWaJ3Anfrx+GmObYt43UXug6q9WXJ5xSpZob8+
	WVS9IiLfST1s=
X-Received: by 2002:a05:7300:a199:b0:38a:4653:4fd6 with SMTP id 5a478bee46e88-38b27addb65mr21954771eec.15.1798262653421;
        Fri, 25 Dec 2026 21:24:13 -0800 (PST)
Received: from localhost.localdomain (104.194.92.52.16clouds.com. [104.194.92.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm1825725eec.17.2026.12.25.21.24.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 21:24:12 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: amir73il@gmail.com,
	miklos@szeredi.hu
Cc: linux-unionfs@vger.kernel.org
Subject: [PATCH] ovl: share upper file installation between files and directories
Date: Sat, 26 Dec 2026 05:24:10 +0000
Message-ID: <20261226052410.215346-1-xqjun0315@gmail.com>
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

Since commit 18e48d0e2c7b ("ovl: store upper real file in ovl_file
struct"), regular files cache the upper file after copy up just as
directories do. Both paths have to handle concurrent opens on the
same overlay file: only one reference is kept and each losing opener
must drop its own reference and use the cached file.

Factor this into ovl_cache_upperfile() so that the publication and
reference handling stay together. Leave the different open paths and
error handling in the callers. Update the directory comment which
still describes the old temporary file behaviour.

Made with an AI coding assistant, reviewed by the submitter.

Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
Tested on x86-64 under QEMU with four vCPUs, with and without the
patch. For each of regular files, directories and metacopy files,
ran 64 mount cycles with four threads calling fsync() on the same
file descriptor after copy up. Each cycle closed the descriptor
and unmounted the overlay. Both kernels also passed all 25 overlayfs
kselftests without skips.

In a separate instrumented build, confirmed that both paths dropped
a racing open and that an injected -EACCES on open was not cached.

 fs/overlayfs/file.c      | 23 +++++++++++++++--------
 fs/overlayfs/overlayfs.h |  1 +
 fs/overlayfs/readdir.c   | 17 +++--------------
 3 files changed, 19 insertions(+), 22 deletions(-)

diff --git a/fs/overlayfs/file.c b/fs/overlayfs/file.c
index 41a3daf3e..ba86e667f 100644
--- a/fs/overlayfs/file.c
+++ b/fs/overlayfs/file.c
@@ -114,4 +114,17 @@ void ovl_file_free(struct ovl_file *of)
 }
 
+/* Consume @upperfile and return a borrowed reference to the cached file. */
+struct file *ovl_cache_upperfile(struct file **slot, struct file *upperfile)
+{
+	struct file *old;
+
+	old = cmpxchg_release(slot, NULL, upperfile);
+	if (!old)
+		return upperfile;
+
+	fput(upperfile);
+	return old;
+}
+
 static bool ovl_is_real_file(const struct file *realfile,
 			     const struct path *realpath)
@@ -137,17 +150,11 @@ static struct file *ovl_real_file_path(const struct file *file,
 	if (unlikely(!ovl_is_real_file(realfile, realpath))) {
 		struct file *upperfile = READ_ONCE(of->upperfile);
-		struct file *old;
 
-		if (!upperfile) { /* Nobody opened upperfile yet */
+		if (!upperfile) {
 			upperfile = ovl_open_realfile(file, realpath);
 			if (IS_ERR(upperfile))
 				return upperfile;
 
-			/* Store the upperfile for later */
-			old = cmpxchg_release(&of->upperfile, NULL, upperfile);
-			if (old) { /* Someone opened upperfile before us */
-				fput(upperfile);
-				upperfile = old;
-			}
+			upperfile = ovl_cache_upperfile(&of->upperfile, upperfile);
 		}
 		/*
diff --git a/fs/overlayfs/overlayfs.h b/fs/overlayfs/overlayfs.h
index 943291da8..72b0f9dcf 100644
--- a/fs/overlayfs/overlayfs.h
+++ b/fs/overlayfs/overlayfs.h
@@ -947,4 +947,5 @@ struct ovl_file;
 struct ovl_file *ovl_file_alloc(struct file *realfile);
 void ovl_file_free(struct ovl_file *of);
+struct file *ovl_cache_upperfile(struct file **slot, struct file *upperfile);
 
 /* copy_up.c */
diff --git a/fs/overlayfs/readdir.c b/fs/overlayfs/readdir.c
index e15a3fcb2..eff27f0e5 100644
--- a/fs/overlayfs/readdir.c
+++ b/fs/overlayfs/readdir.c
@@ -1012,17 +1012,10 @@ static struct file *ovl_dir_open_realfile(const struct file *file,
 }
 
-/*
- * Like ovl_real_fdget(), returns upperfile if dir was copied up since open.
- * Unlike ovl_real_fdget(), this caches upperfile in file->private_data.
- *
- * TODO: use same abstract type for file->private_data of dir and file so
- * upperfile could also be cached for files as well.
- */
+/* Like regular files, cache the upper file if copied up since open. */
 struct file *ovl_dir_real_file(const struct file *file, bool want_upper)
 {
-
 	struct ovl_dir_file *od = file->private_data;
 	struct dentry *dentry = file->f_path.dentry;
-	struct file *old, *realfile = od->realfile;
+	struct file *realfile = od->realfile;
 
 	if (!OVL_TYPE_UPPER(ovl_path_type(dentry)))
@@ -1042,9 +1035,5 @@ struct file *ovl_dir_real_file(const struct file *file, bool want_upper)
 				return realfile;
 
-			old = cmpxchg_release(&od->upperfile, NULL, realfile);
-			if (old) {
-				fput(realfile);
-				realfile = old;
-			}
+			return ovl_cache_upperfile(&od->upperfile, realfile);
 		}
 	}
-- 
2.47.3

