Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621662;
	b=rkaVVkpCCp5Cowe18/6vOFThCz0snSJk5nNJkrotTwg3GObXAWgaziK94jWMcCk4HfgI
	 Y7g5cljqTEhsZxSK/eqt2AKdh/+ue05c3i3wGeBBP9jm40Qb3C0/cXeypMC1vx8xyLt9h
	 xPPqp5hRCdp27ge3pBLd5u9y8jmtmOLCmM+634Vx0TVf4eO6J9/d30+Fihitj25rwfg8g
	 IREs2kTzMIcOMbW7Gy9ObqT4YA2doEloFjEaYz5J9kFq2EVBVuUKBt7gp3ufEn+z9qiHR
	 agtfwtgBPw9mXdm+I7iRWcxsomGjRQJ7v/wr9ax+1sp7lbeGUIz3yRdN7Us7RUaM57g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621662;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=bniviSYXV2cL+8qs5UEovaYkilsweJoPctmYr+2NqP8=;
	b=Q/aJAUHNooqxkkdFAnJ55pOQu8W6P/6rHnyPVHL1243ySh7tfoy8aT/VzwBuA3IydpE7
	 w1mn6hYD31mYWvHV3i838j8fhx/uVPmMOfivI+Ug94fPLn1d4b+/cM8h88Fu/XLnSfoFb
	 03xc8Rk8zdoVoubazpGaZ7RE37ZiBuJ9ubkyfhUxQz6Mcs8EzPn9XDowIz/jQiSZ2eDR+
	 Jvk8DWRpUZIMA2Dp3IZkJPTQekAqV31ng7hfyOPdRrbSBxAhIq8GdGX2gh6atyvNSpX6O
	 Oi2GoAMI80CI3ZLl53QfHq0+evtxtHsu935GUTbWw0m6oJX000oZHr6mPHylZDlUt1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m7V40viv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B370F606A6A6;
	Fri, 18 Dec 2026 19:21:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m7V40viv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 513AF1F000DB;
	Fri, 18 Dec 2026 19:20:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621662;
	bh=bniviSYXV2cL+8qs5UEovaYkilsweJoPctmYr+2NqP8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=m7V40vivusOeeAXlv+bfQmElzcWXdawftkOXK7Q64Y93PBmZwFGZ7k5Ffx1aYTtNx
	 tY8oYZPpBUgrJ1Lp0KkkTanbh8DNNbV7W3J3fTE7U86WSGQqUXkGhKIhRbK1pmsVl5
	 wtLEj1Bt6u9Wcs1NZJ94TJsQJSLbupbNzwXx6KuNp4iuEX1pmc5NVieYlpFEHaqcRI
	 QnsPalmCombZSmhEdAA76zfkFn12nUvFzojBxYr54Ee2mO1TAGbQBH0FqOZtK8ihaS
	 spZ38/aS27Oz3ipFMhZboew+ccAGjI+i0d5fz93vNCadmnlgljTjuo0HxneEjwtAGr
	 T63kn5uH7bapA==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:21 +0100
Subject: [PATCH RFC 23/83] pipe: move the count of the page pool before its
 pages
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-23-363587629cf2@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
To: linux-fsdevel@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>, 
 Jeff Layton <jlayton@kernel.org>, Chris Mason <mason@kernel.org>, 
 Josef Bacik <josef@toxicpanda.com>, David Hildenbrand <david@kernel.org>, 
 linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
 netdev@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, 
 Jan Kara <jack@suse.cz>, fuse-devel@lists.linux.dev, 
 linux-kernel@vger.kernel.org, virtualization@lists.linux.dev, 
 linux-unionfs@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, bpf@vger.kernel.org, linux-mm@kvack.org, 
 Jens Axboe <axboe@kernel.dk>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=1191; i=brauner@kernel.org;
 h=from:subject:message-id; bh=vaQ5pzu0urhy+M1PZI1zwpVRbuLCGBOz9Bg/XVKlSZM=;
 b=kA0DAAoBjrBW1T7ssS0ByyZiAGslhsOhwyi3Ogs9JycNJ+ZRHh+mNhRPrXFEaCHn+rT3xiDPd
 YkCMwQAAQoAHRYhBO27a3LjkS29V1IRMI6wVtU+7LEtBQJrJYbDAAoJEI6wVtU+7LEtbwIP+gOx
 WznoltuDs9OIk9mDOswsp4nuKLF98UheNy34loiIvt4ANe+F9EuI5AlvC+B7JBENrrGYVKFKtVr
 OjYtfr6G4bZS4NQgmYhOcT1oVYazGprF8LBp3jju8q9Jy50P6TNN+ke4eBEsOQlEVrkEZ+KBmgw
 ERfQmGIMv+MPn6jlKnM0zat1ux9AbYTc8TN4kFK+XYGrNOulDMbC+XYSRPv0/hSHmJIEU5xcKXd
 jkXpV8zPQFYYN9O8KaqxZUYP10GJWfB32VsRInPJZY2EdGbnC7tFUG0ZZReKnTeGXB+BywEKROQ
 N5sLKTLtRclpKOTSXwBkwL/J24+d8mvAnZUGXNK/eGXx4uOhrUNkysYYTkkOk6DSEvJKcBSg25l
 VAlRSebzRXXsh6oKd7qSNZKhOq5lh2PKFfDmjbA84Qk6ee9vRoCguaVr/ZEAblMBzDJuPKD2izI
 L4iePYdps9Qliq+g7lhBL/PFpsDA8IiO3RUOp6cGZ1sVo4t1qhnXee6x7FE9h/Sxk3Xz/uj9Z8E
 jqTAT7H/3khy/tc12BWzm4E3isnVa1ogsX9YK1Wx0j/EdemsawhxCa1MJPTXJK9F7OqdBqWHcyw
 NRhqxvYxL4IUiPLrnLTzDXc40JJNQpiDcXF36fiPP+hZq63GoYxW36gCpEce2q3LZDstTe6rVGi
 j5WVS
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

pipe->flags is an unsigned long where pseudo_edgetrigger was a bool.
With CONFIG_WATCH_QUEUE that moves the page pool of the pipe by 8 bytes
and pipe->prealloc.count ends up on the cacheline of pipe->bufs and the
fasync pointers. Each read and write reads those and most of them take
a page from the pool or put one back.

So move pipe->prealloc.count before pipe->prealloc.pages. This keeps it
off that cacheline even when the next patches add more members before
the pool.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 include/linux/pipe_fs_i.h | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/include/linux/pipe_fs_i.h b/include/linux/pipe_fs_i.h
index 8cb2fc9e8056..a35d8564303a 100644
--- a/include/linux/pipe_fs_i.h
+++ b/include/linux/pipe_fs_i.h
@@ -69,9 +69,10 @@ union pipe_index {
  * and trimmed down to PIPE_PREALLOC_KEEP after a write completes.
  */
 struct anon_pipe_prealloc {
-	struct page *pages[PIPE_PREALLOC_MAX];
-
+	/* Before @pages so it doesn't share a cacheline with pipe->bufs. */
 	unsigned int __data_racy count;
+
+	struct page *pages[PIPE_PREALLOC_MAX];
 };
 
 /*

-- 
2.53.0

