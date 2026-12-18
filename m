Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621630;
	b=AxInITsrX9z6FPuO81SpS2+CFCijWf3i3XhSMfRp6X3MGaKTwZgojlOKecove7KIuTXa
	 qDgJG3OVBmpmQLBu5VDxozQOh0XiCaMEUVl8LTjKMkRONr6KBq75Gm/mTO1hSe+txnyzb
	 GreF7k6Z5uFYgaHmve6FvBR2b3zW0lTPaXEm/NvIRAaff/lOXptIrWMwYEOH6pVVWICsJ
	 IgUQ1P1ZGGq/UG3cMk8TN0WWQ3xxLAQeyXHPRc2xLYQiKqy38JJnu04bokcw5ztDBGEF0
	 ykSSOFur51ycPMMfwfzWhXxbhM+B5Y0AE7xJNyPnzxHPUlN6lLysmnKBI6huXn8ROgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621630;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=BBKiJlA5mDynmUrfWzD5EbSlI3oQubpyMrGxMeNRE3I=;
	b=SEruhEl1CJkhkX4V2gSLg2QN5R+Kgl4lxAZmhosLpRhHEl0YY0Ww+Fvx5D23k6XeCvJ7
	 7gwBrao/B73AS2VaBeLI4hP08iFTx2dHodXcDWqtCy6B2KhAJb2PwjmadUwRnixgzQ61j
	 mlYkhv5nihQoe4llQmGVWzMGLxiCsGiZZqZr6V+/ZgkowBBZkZQHpBpjhdX1P/83CV7g2
	 Elc1s1h0S+xJ9/amxw/JwQ0ISjuSdnRe8lVLOxYgzuPPUU+nfTWoyMEYCz6r9gwd9SxcK
	 nuiZ6Ow1NwdE47LCQVnq77MtOEuhcDMM90s7yRRz6XDmHE2HqyZsg/GUbaTWcpudjkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mLt0sm97;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5779606A333;
	Fri, 18 Dec 2026 19:20:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mLt0sm97
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CDBE1F000D9;
	Fri, 18 Dec 2026 19:20:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621629;
	bh=BBKiJlA5mDynmUrfWzD5EbSlI3oQubpyMrGxMeNRE3I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=mLt0sm97DwTcx8tHR747DozE7BqLJh42JybVEaseMVI+epndjffN5MHBZcIp25sfd
	 KTdJM7mk+D4MGKeOgRxl1Ifk5EdqtKlJ+VikzxtvI0Nv23SSjqSamlBChoh4V7dMUZ
	 FPzgkmSxkZh8lACakQ7i4ItCWeyW0m+XRYIdSMGcPfDKVtaTIRKzZIpBqSk8pHv6QG
	 ivZYtzbMjCMv8vZ24NhstnSmgVYQzTxLkYehU3qz/sGqx7ZQ/qPuZa5HOguUCnGNld
	 m0WEbDOCC9e8GB+DdyZrkk8ThgAwTXv5AWP+pwmBXFJjhyMcx6PlM2aSZitRDUuiVz
	 62RefaqAcrynw==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:14 +0100
Subject: [PATCH RFC 16/83] pipe: add pipe_double_unlock()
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-16-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2538; i=brauner@kernel.org;
 h=from:subject:message-id; bh=BDOtGyxu0qvKHKHwq5a0gbXRHDqltKLGDDyOaf1U3Ww=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYa3diIQFiAPBho4efv+dhApMFAarq0siFDju
 lTJdLiPCZWJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGtwAKCRCOsFbVPuyx
 LWIeEACyya9fYGQUx0FEFIf8BqGs/lfBXLn5kkKWu8G9OyU+0RZtoZfNMJ0w4draDBuSb6HusRD
 g9THCfvvPnbBeL4xlyVQ2T4b0L6DRleT9/Qy365fgkmTdGuWuhyYUimzOy7wZmujHckVTZPWMku
 aVGA86nMmCPshsRHcL5+A+t/Tm2M4wCCyyMCDowkg60IW9HogkIXIy8bYmnaUTCIfyvr8W2Hl6e
 Cst2ZtPGFiM8wSYY3ELZdSBe6CDf55knNhJGoBRtzjmkWeBF3JFpF2SlfzIo6/DboQzgZt+/yKD
 19ydYKXPONIm2FKXIUZye77DmuPeeI4oCFBnUNCv0x+lA2mqBQsEO30FBZgKB/5IqVuVTUj9EBA
 04fry2sNvM8NCmJdjINurTieYCDnKm26+6VWdD5UiIsF2wTxzZ92TgoVxJK6zYDYfGa8e/9a+PR
 i8PC2zBGqniGx9MygodcbaLzitxcN3au+18Dppvdqy5v5+X7iVtO/ScM8LxohEgZnNIFQ8Xm0lM
 Zbksv6MbsJWxDWEB3A3jkCd+jvNXGy6qfxtnEj/4vU4MBFYX/bNATSaGywpfqD1RBbMqjZM3QvZ
 5OX4LMjVXjd+1ODu5b64qf3T6ZRY8NJMF5flkpaerES/gQE5PXi7hHWRjk/5YJct6Kxjm5OLtEN
 uEQ37xDVLG5Ciww==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Add a helper that unlocks the two pipes that pipe_double_lock() locked
and use it in tee() and in splice() between two pipes.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c   |  8 ++++++++
 fs/pipe.h   |  1 +
 fs/splice.c | 12 ++++--------
 3 files changed, 13 insertions(+), 8 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index 87eb1bc4dd19..6cf7c995a6f3 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -112,6 +112,14 @@ void pipe_double_lock(struct pipe_inode_info *pipe1,
 	pipe_lock(pipe2);
 }
 
+/* Unlock the two pipes that pipe_double_lock() locked. */
+void pipe_double_unlock(struct pipe_inode_info *pipe1,
+			struct pipe_inode_info *pipe2)
+{
+	pipe_unlock(pipe1);
+	pipe_unlock(pipe2);
+}
+
 static struct page *anon_pipe_prealloc_pop(struct anon_pipe_prealloc *prealloc)
 {
 	if (!prealloc->count)
diff --git a/fs/pipe.h b/fs/pipe.h
index 3035206c703f..dbb4f2b666e6 100644
--- a/fs/pipe.h
+++ b/fs/pipe.h
@@ -5,5 +5,6 @@
 #include <linux/pipe_fs_i.h>
 
 void pipe_double_lock(struct pipe_inode_info *, struct pipe_inode_info *);
+void pipe_double_unlock(struct pipe_inode_info *, struct pipe_inode_info *);
 
 #endif /* _FS_PIPE_H */
diff --git a/fs/splice.c b/fs/splice.c
index 455c4e33ae82..104573339537 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -1702,8 +1702,7 @@ static int splice_pipe_to_pipe(struct pipe_inode_info *ipipe,
 			 * managed to process any buffers.  A zero return
 			 * value means EOF, so retry instead.
 			 */
-			pipe_unlock(ipipe);
-			pipe_unlock(opipe);
+			pipe_double_unlock(ipipe, opipe);
 			goto retry;
 		}
 
@@ -1748,8 +1747,7 @@ static int splice_pipe_to_pipe(struct pipe_inode_info *ipipe,
 		len -= o_len;
 	} while (len);
 
-	pipe_unlock(ipipe);
-	pipe_unlock(opipe);
+	pipe_double_unlock(ipipe, opipe);
 
 	/*
 	 * If we put data in the output pipe, wakeup any potential readers.
@@ -1827,8 +1825,7 @@ static ssize_t link_pipe(struct pipe_inode_info *ipipe,
 			 * linked any buffers. A zero return value means EOF,
 			 * so retry instead.
 			 */
-			pipe_unlock(ipipe);
-			pipe_unlock(opipe);
+			pipe_double_unlock(ipipe, opipe);
 			goto retry;
 		}
 
@@ -1860,8 +1857,7 @@ static ssize_t link_pipe(struct pipe_inode_info *ipipe,
 		i_tail++;
 	} while (len);
 
-	pipe_unlock(ipipe);
-	pipe_unlock(opipe);
+	pipe_double_unlock(ipipe, opipe);
 
 	/*
 	 * If we put data in the output pipe, wakeup any potential readers.

-- 
2.53.0

