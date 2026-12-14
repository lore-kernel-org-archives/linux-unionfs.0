Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797252813;
	b=ZUluC1xMSF2J4zM19IN/qv0pcEprVZ7P0U+W5dNq79LekbxH/PZXqF5oi3C0KVi3oBMa
	 95BrIFs1aPBCIKn4kdVomaAs49FMMCuxpDs4N5sheT5vyxNTxJ1amnyTT5D1nTQ7nllLp
	 hLvsREQxd4yDsjxhhrIwbRHzYIjZeNPAmpFxNIPxbXFrvcUwKTfE/3UlEjNCokZLE5heV
	 iVgPVWyzEhxjIdiSY82dREQYVrR65nsRWHqCbepqC2FD6+ft3x0uXVI+/z7vElMZlSgAR
	 vIsDkRfcVEIHMjGqWON/nM5A9FxOM73Gxp1F6rNjJrnR0d46vhiZuIclqeUn3SlFsCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Mailer:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=G1At+ypWQiwQHJ2l0etsK/wJZefubhhL5k/1fGv/HI8=;
	b=KGmNIOfKTSd4F92GcJmAMmO0DAern7rwNIoVBEs7UgvLP1CfWmKJTbk8LlcQfVvVvGfN
	 5PoltH9y5eESs8+RKK7hYNffAbDmsCxz9wz/xAHv2P5CY1ZqNlcm1/zn8dfQkZRQ9jXeZ
	 MptdvOKUzADipU3Nq3/RiC7IlE+BdBlioabPVaU1OuGeVnZis6BNK10bMKSWWVUJ4Q4eS
	 nQ9YC8u/kpqH9UuASFTNQoc7a23oK+W/9bknQPEpZ9CqUw5K2mf+k34tpiS2+oFdQCE2J
	 4+hbhxX8d/CFWQruhCpDUNBgnAGH/El46ciUD67v+oEcu6xWzI/dC0vgYWaavEPBYsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=modal.com;
	spf=pass smtp.mailfrom=modal.com;
	dkim=pass header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b="f08H/1Qk";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53358606A329
	for <linux-unionfs@vger.kernel.org>; Mon, 14 Dec 2026 12:53:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53358606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=modal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=modal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=f08H/1Qk
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-8629fc8ad64so1963821a34.1
        for <linux-unionfs@vger.kernel.org>; Mon, 14 Dec 2026 04:53:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797252811; cv=none;
        d=google.com; s=arc-20260327;
        b=bRhMdD2sSYefD1JUJrE3b/Y2/4d+93IzUPNiKPuMrkfhoJmn9tXDfe2Su+qI3/7aOK
         L3uM3NPZykvHTR7BfaG81WxScqCu4OnQB9fBGp+5B5/kF1Ki3XKBeNyFwaP1Ve7DNFeJ
         Yh0+1US/uYwWnMEPyvmb12mbIGHWK7fmCjEag4L/vcdL+EH2VI3iPvn24mXrofShr0HI
         QBW9DjBO5y7qHLWBXEiIaU9VA7Yl/h7eUrNPr8X8OVZYQBhJmVfpKQT8vrveZ9TShc7i
         fmc2lCCTzcrPXAhtHr6eGVZH/4NuRXo8rBgPzlF0U6hmE0McZ78pAG9F+JfwqV3roi+b
         Ob2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=G1At+ypWQiwQHJ2l0etsK/wJZefubhhL5k/1fGv/HI8=;
        fh=09Btj/o0Eger6/ksKWJdDdV5i1tOs/ZkiA6VOTs6DL8=;
        b=sd9dL3Qh0FaE+DFqb6BCUvJNiQkYdD2KqVh3K+iZgX1dgIGh9Unf4CTMSwWT1JAccE
         Tx8tDy5JYfmTeV2JpM9xSy21W+r9z2V+Pj03XP6ddHaUIX1KzteTitIQgfVI698HUhe+
         Mw0dvKahEWzzxybGWZhKmM5yar4BUZUwoeYbRv167KlkQX4QKWzwaJ7UIwSnpzck7l1j
         wd3cW1+zGbEH+HD8k34cOkwoN5XPAcoVUMvcZxQb+nQgQQwiiS3oyWW+MlaeZrjHS5LF
         ijT8f0IJ/unrLMbDvTxkLIhR6Tba5/K2mFKhyc2qV56iNyY1KWZb5eifCcFc8U+9T5EA
         XGUg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=modal.com; s=google; t=1797252811; x=1797857611; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G1At+ypWQiwQHJ2l0etsK/wJZefubhhL5k/1fGv/HI8=;
        b=f08H/1QkXj2Kly1vInU5GxjKYk9rYcoJb/dqXXFoPgm1G9x+CZuHI+XL0MS+vDwaj+
         nEqW6+YWO6EhkmjP6IlWAZrtLgx/j2IW7QjiQDb6jLD9q4RW2M79k9WuAYEEXIl5mHqm
         5zyDzXz+mEfUATHKbbI7yuMunmAPPBORv+TQcR3bfeuVanhR7pOMgxGHDuUH6ZepRIkP
         g7Q91kTUpWSu89B0lQ46hOhFynHeNnnQqJyQVItNWjzCc09t7wa/iahxKO/3m5PdVkCl
         jNMVx29fPgwdrh05vMJkLEdI/r3jjRKSWoDX1Hx0RrFlI3Ms39pcl9zEDHRl+afnhaNR
         b1qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252811; x=1797857611;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=G1At+ypWQiwQHJ2l0etsK/wJZefubhhL5k/1fGv/HI8=;
        b=uLYoF93IiRzocSo8Y6dhiFEHwr7HQqsILflOkH9G1mV9Pl1smPYEHLWjLh06Fg1x5x
         0FtwWbUZYVmLJpDURngWHpko6oKOj5R1PT1vEwSpOksW7CnVYDee89P74ZpN8VtJ26vZ
         zasjrLEHdvrBXN5CpcwryigUlZ6uXmp90w/IOMJkMC5WrK1Z7VMce7l+Fl2Vl6kA5eGy
         yH0VvTMBbKHC/JQA07tM2XFzTMUmbwJgkIXVptiub5WFSIN+9Ce6Iu8xpTINXXuAuAKF
         G74h/2G2ybUd6BMai1KVGqVR/RY7ySfE5LfgXGIUlANsLAV4uVPyzQs9e9KEK2aJ8LHU
         MIQw==
X-Forwarded-Encrypted: i=1; AL+hErHUPQNrL5UAHfpYa4zqjskzJs8/VtOdHSgEvE+Wg3gt8wF6kjuEEDRhiGqGiDEJtpQyT9npkcPSV+H32HOp@vger.kernel.org
X-Gm-Message-State: APuU4Z98Vsb6L3f/IHCPISTgol+DvG1USaSZGDQ0LP9cr/YRL+yGTwmO
	/Om5Eag5mumavsa73/15MTmmVZhFMJmgonGNaPZtHE9wG0Ztw1BlLo8o4Kz0u07RGrGty5l6tsC
	fFvrjt2hnAjsYSODo1CfD1BCK81gkPzNnST4x0rOaH7G1SmGC7u4vvcTg0A==
X-Gm-Gg: AZFdTZfalefq6j6cNqyQZ/3w35HRMfAVkgqWTr4wZYjqHZY6kVGJki3TeAQDnKoIaK5
	jR+Guzzbn7S6QxglOtLLKn+EyxvdnYXssH+dugFK5cnEm+3DIrJdbYbzu6faHCK0vVQaB2+Joqk
	z+ZQJfri/apuZw3qlZHZLTX+ZsSVH1MLZ28sCE7Z1O8usA4C94yCCd//Gre4HLWR/HZUV8/tlKi
	zwQxnf+WkEjM4MjtPKsjd7hhFjbT55TPahkKG6Yk4R3QBoL8NcIjwhqSmtTaW5tSsH+mpU0FSaj
	dPF38b+sEuEhj2/1lF2Oi+G0kK7cKYdyaHT3Hv/oCjOMCT4cP8KfQNYg9zdPqpl0263bCHBYs7j
	9w8loHak9kriidCRzHA1FEe6Ng+8h98vLDC2mJ93h9gtAl8z6SpQvRRVkFSkdvku/+al5fgVpEz
	2J/nNhcGOLaWjD+vY=
X-Received: by 2002:a05:6830:4422:b0:862:cae6:db61 with SMTP id
 46e09a7af769-86474fd0ba4mr7139891a34.20.1797252811086; Mon, 14 Dec 2026
 04:53:31 -0800 (PST)
Received: from 28045428014 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 06:53:29 -0600
From: Daniel Norberg <dano@modal.com>
X-Mailer: git-send-email 2.52.0
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 06:53:29 -0600
X-Gm-Features: Aa3M54oNTvSn79MQs9oT-SV5jqt9WqJYHkYZelWOPcvw1gmMplNNbuYrF_4SHGU
Message-ID: <CAEh-714PKm5K4SRxn2eV=bNY2++-8-A4kTrKMz2+AHefDHadiA@mail.gmail.com>
Subject: [RFC PATCH] splice: avoid blocking filesystem freeze on an empty pipe
To: Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Miklos Szeredi <miklos@szeredi.hu>, Amir Goldstein <amir73il@gmail.com>
Cc: Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Andreas Gruenbacher <agruenba@redhat.com>, gfs2@lists.linux.dev, 
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>, ntfs3@lists.linux.dev, 
	linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

A pipe-to-file splice can sleep in pipe_wait_readable() with a
superblock write reference. FIFREEZE waits for that reference. If
the pipe producer needs to write to the same filesystem, neither
can make progress.

For regular files using iter_file_splice_write() directly, let the
iterator drop the reference before waiting for input. Do this for
both do_splice() and backing_file_splice_write() since OverlayFS and
FUSE passthrough take a separate reference on the backing file.

Probe the pipe with SPLICE_F_NONBLOCK. Only retry an empty-pipe
-EAGAIN on a blocking splice. Return EOF or an error without waiting
for thaw. If data arrives, release the pipe mutex before reacquiring
write access and recheck the pipe in case another reader drained it.

Keep the locking contract of the exported iterator unchanged.

OpenAI Codex analyzed the hang, wrote the patch and changelog, and
wrote and ran the tests.

Fixes: 14da9200140f ("fs: Protect write paths by sb_start_write - sb_end_write")
Signed-off-by: Daniel Norberg <dano@modal.com>
---
Could GFS2 and NTFS3 use iter_file_splice_write() directly? GFS2
would keep only the per-write allocation hint. NTFS3 would defer
its restriction check until ->write_iter(). How should remaining
wrappers recognize callers such as copy_file_range() that already
hold freeze protection?

Checking the pipe in do_splice() races with other readers. Retrying
every -EAGAIN could spin. FUSE returned -EAGAIN from a write with
data still in the pipe.

On v7.4-rc6 with CONFIG_PROVE_LOCKING, FIFREEZE ran while splice
waited on an empty pipe. Stalls fell from 10/10 to 0/10 per path on
ext2, ext4, XFS, Btrfs, F2FS, OverlayFS over ext4/XFS/Btrfs and FUSE
passthrough to ext4. Closing the last writer let the pending splice
return EOF before thaw. New calls on frozen ext4 still waited.

On both kernels, GFS2 (lock_nolock) stalled FIFREEZE 10/10 times.
NTFS3 and fuseblk reject FIFREEZE but stalled device-mapper suspend
10/10 times each, including fuseblk with passthrough enabled.
No lockdep warnings. A reproducer is available privately.

 fs/backing-file.c |  7 ++--
 fs/internal.h     |  2 ++
 fs/splice.c       | 86 ++++++++++++++++++++++++++++++++++++-----------
 3 files changed, 70 insertions(+), 25 deletions(-)

diff --git a/fs/backing-file.c b/fs/backing-file.c
index c601b27f0..3a720408b 100644
--- a/fs/backing-file.c
+++ b/fs/backing-file.c
@@ -356,11 +356,8 @@ ssize_t backing_file_splice_write(struct
pipe_inode_info *pipe,
 	if (ret)
 		return ret;

-	scoped_with_creds(ctx->cred) {
-		file_start_write(out);
-		ret = out->f_op->splice_write(pipe, out, &iocb->ki_pos, len, flags);
-		file_end_write(out);
-	}
+	scoped_with_creds(ctx->cred)
+		ret = splice_pipe_to_file(pipe, out, &iocb->ki_pos, len, flags);

 	if (ctx->end_write)
 		ctx->end_write(iocb, ret);
diff --git a/fs/internal.h b/fs/internal.h
index 3f2fbac40..f58b6c191 100644
--- a/fs/internal.h
+++ b/fs/internal.h
@@ -269,6 +269,8 @@ ssize_t splice_file_to_pipe(struct file *in,
 			    struct pipe_inode_info *opipe,
 			    loff_t *offset,
 			    size_t len, unsigned int flags);
+ssize_t splice_pipe_to_file(struct pipe_inode_info *pipe, struct file *out,
+			    loff_t *ppos, size_t len, unsigned int flags);

 /*
  * fs/xattr.c:
diff --git a/fs/splice.c b/fs/splice.c
index 5397ded64..df9d800c8 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -568,23 +568,10 @@ ssize_t splice_from_pipe(struct pipe_inode_info
*pipe, struct file *out,
 	return ret;
 }

-/**
- * iter_file_splice_write - splice data from a pipe to a file
- * @pipe:	pipe info
- * @out:	file to write to
- * @ppos:	position in @out
- * @len:	number of bytes to splice
- * @flags:	splice modifier flags
- *
- * Description:
- *    Will either move or copy pages (determined by @flags options) from
- *    the given pipe inode to the given file.
- *    This one is ->write_iter-based.
- *
- */
-ssize_t
-iter_file_splice_write(struct pipe_inode_info *pipe, struct file *out,
-			  loff_t *ppos, size_t len, unsigned int flags)
+static ssize_t do_iter_file_splice_write(struct pipe_inode_info *pipe,
+					 struct file *out, loff_t *ppos,
+					 size_t len, unsigned int flags,
+					 bool manage_freeze)
 {
 	struct splice_desc sd = {
 		.total_len = len,
@@ -603,6 +590,11 @@ iter_file_splice_write(struct pipe_inode_info
*pipe, struct file *out,
 	if (unlikely(!array))
 		return -ENOMEM;

+retry:
+	if (manage_freeze) {
+		sd.flags |= SPLICE_F_NONBLOCK;
+		file_start_write(out);
+	}
 	pipe_lock(pipe);

 	splice_from_pipe_begin(&sd);
@@ -614,6 +606,23 @@ iter_file_splice_write(struct pipe_inode_info
*pipe, struct file *out,
 		int n;

 		ret = splice_from_pipe_next(pipe, &sd);
+		if (ret == -EAGAIN && manage_freeze &&
+		    !(flags & SPLICE_F_NONBLOCK)) {
+			/*
+			 * The producer may need to write to this filesystem.
+			 * Wait without freeze protection and return EOF or an
+			 * error directly.  If data arrived, take the locks in
+			 * order and recheck in case another reader drained it.
+			 */
+			file_end_write(out);
+			sd.flags = flags;
+			ret = splice_from_pipe_next(pipe, &sd);
+			pipe_unlock(pipe);
+			if (ret > 0)
+				goto retry;
+			kfree(array);
+			return ret;
+		}
 		if (ret <= 0)
 			break;

@@ -696,6 +705,8 @@ iter_file_splice_write(struct pipe_inode_info
*pipe, struct file *out,
 	splice_from_pipe_end(pipe, &sd);

 	pipe_unlock(pipe);
+	if (manage_freeze)
+		file_end_write(out);

 	if (sd.num_spliced)
 		ret = sd.num_spliced;
@@ -703,6 +714,26 @@ iter_file_splice_write(struct pipe_inode_info
*pipe, struct file *out,
 	return ret;
 }

+/**
+ * iter_file_splice_write - splice data from a pipe to a file
+ * @pipe:	pipe info
+ * @out:	file to write to
+ * @ppos:	position in @out
+ * @len:	number of bytes to splice
+ * @flags:	splice modifier flags
+ *
+ * Description:
+ *    Will either move or copy pages (determined by @flags options) from
+ *    the given pipe inode to the given file.
+ *    This one is ->write_iter-based.
+ *
+ */
+ssize_t
+iter_file_splice_write(struct pipe_inode_info *pipe, struct file *out,
+		       loff_t *ppos, size_t len, unsigned int flags)
+{
+	return do_iter_file_splice_write(pipe, out, ppos, len, flags, false);
+}
 EXPORT_SYMBOL(iter_file_splice_write);

 #ifdef CONFIG_NET
@@ -863,6 +894,23 @@ static ssize_t do_splice_from(struct
pipe_inode_info *pipe, struct file *out,
 	return out->f_op->splice_write(pipe, out, ppos, len, flags);
 }

+/* The caller does not hold a write reference on this file. */
+ssize_t splice_pipe_to_file(struct pipe_inode_info *pipe, struct file *out,
+			    loff_t *ppos, size_t len, unsigned int flags)
+{
+	ssize_t ret;
+
+	if (out->f_op->splice_write == iter_file_splice_write &&
+	    S_ISREG(file_inode(out)->i_mode))
+		return do_iter_file_splice_write(pipe, out, ppos, len, flags,
+						 true);
+
+	file_start_write(out);
+	ret = do_splice_from(pipe, out, ppos, len, flags);
+	file_end_write(out);
+	return ret;
+}
+
 /*
  * Indicate to the caller that there was a premature EOF when reading from the
  * source and the caller didn't indicate they would be sending more data after
@@ -1300,9 +1348,7 @@ ssize_t do_splice(struct file *in, loff_t
*off_in, struct file *out,
 		if (in->f_flags & O_NONBLOCK)
 			flags |= SPLICE_F_NONBLOCK;

-		file_start_write(out);
-		ret = do_splice_from(ipipe, out, &offset, len, flags);
-		file_end_write(out);
+		ret = splice_pipe_to_file(ipipe, out, &offset, len, flags);

 		if (off_out)
 			*off_out = offset;

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
