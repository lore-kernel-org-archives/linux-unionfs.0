Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621739;
	b=00ItJscRQMENAIkafpgBrexYeKNY0u7sJUvYsr3iGDqaucoTZMM4c8AJa+sghBNQYZcc
	 EnkBrd6HoGhNV2EPod+qHxc53PGiVdJIE0UZ6I8NMH3vWnyI6Vm/y9aSZZ7N/FBfSPgdx
	 an+7MGBUoV9vPgviFwflvSVg2vVCrm8dp9VTM3ySbrnr417tJffNdp3potttKaE94nqJh
	 aq8cqRpk0pXjzsqRH1WUuhDzxkZvYSXDE4N9oppJ0Wp5alhFHHpjvYJUQztPnbPWDQJcn
	 SFWeAl0opaXimYDiH+MJ5PmHW2RILsIq0GaLrAVJIk7zXz+2IqXewATUa4DhE+bvq7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621739;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=HRr88cGp0aJ6hkWcsN77WfomiuKofwdfs4HW/t4DLtI=;
	b=t7ZrgpzuFIVwdCCoONqdbvZGysd7UHhL6cKBziFUH52DF5VVCs/h1SqrK2rX1NP5xuvL
	 FLxjb62f35Y0OotVufvLnpift+29gjJYlitpu8im7X0mWfy0z5UGX+zOTKyGoerWbL/yg
	 tcYsrh69A4/IpGOe4/J/p5gGd+TDVhQEolGbPiMk0N+5EOzSN6xz5DXOjfQVxP9J4QpR/
	 Cyh+OzT4CDKOVXa+kSPhNSbfuRDMirq6HvFRgosJAH3ixtf3af+Dj+SisztEgnRA2odaW
	 JUp2evVJ8RD7BZZI2+nwrtCgAffNdzsJxEDgnc01N6ebyNmEnn+FhgYdMDBrTMFtG3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BPisOtcY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 488B8606D8C7;
	Fri, 18 Dec 2026 19:22:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BPisOtcY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E212F1F000DB;
	Fri, 18 Dec 2026 19:22:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621739;
	bh=HRr88cGp0aJ6hkWcsN77WfomiuKofwdfs4HW/t4DLtI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=BPisOtcYGucjNtIMXZdjz4btFftczOloh3vcyml3TM6Y7Pmy6cvMWgEvYvcOBOGa5
	 6szDoKG4SC8lbjhRYPZcJYL9wW8bAAgb9Bd8mxfdX930gyQg00jjfH+rPI/cl8yrNT
	 eMC780sITIqZFzjjawbeMGXYUQpqiXIu9+3L1CXKX0ng+4aTSyvu+L9AnL5AC/lILv
	 qTQxIDPeSdjvn1keDCImOAqDrHEOi2Aq5ceiH7LdLJMM9iz/5s5kI1XLf+f/vs9K9F
	 C0LkS3WLw2YKv9rk3/GtJ+kkyA3/15GbawHnE7iPcjiDwqupU2W4jUBmKndsWxfre6
	 7ZgPEAOhJ+uEg==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:37 +0100
Subject: [PATCH RFC 39/83] splice: add __pipe_consume_claimed()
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-39-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2465; i=brauner@kernel.org;
 h=from:subject:message-id; bh=nRrmY4gsLvC/2O/YcCRLywLQj5MfdYB2hM9gdTpuC4U=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYbdxpKYAT5pFJ8KR6x3XO+4u50qjLBUXfcV9
 /Hzi9HwTDSJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWG3QAKCRCOsFbVPuyx
 LRCUD/9lxqeO/jQC64lF1tqPlnrEgQE5xWEVY+jFu55gwFAPs3yiRdO2F2y4pWmAJi0EkDliGqg
 v86ROcGqNh9Tgfr6Rf5PKQvRIpryJx7PVh7fp81/n9xL9Xb8X433ozvmRoitL493TW4FQ+rThv2
 7fuAwFnjwfPNCa7fhx4faQwDvcUnLApybzLgzZsggn1T68jGTme/O0yK6dOA3ss5kCyHl3JOEy0
 mzxukx5L7IDMLVv2zOpQszE7mL6/LC79PR98wWFlG3DkkaTjg/q5pqKLn1uaXaNjC6zrdRbzUUT
 8M84e0Q5ZTwhyY44rwW//q1jCI9q/gDsAEYqheMXpvh+QsBDIsJK176E3PdUOBlmU7hWj9BIizB
 jQRIXwbitGBJmaRZ5j6t4WDxdypihDEUQhEaWrIOMFan0/LeQl2reOsQ2yBYZtEXGhrhe+vqYSr
 +dxKxD133EwWZ+k+67daTOQT8zWKAppd1NylHSDqWW47A4Qb00mK/A3c1yN+6aQeR3+9AvcHO1u
 qkV1BGTsUYQS7hPmywHPNpskRyNyl7UOZhf2fuse/rkbw+Gvdyu+EzjlRgzR2V2Ny9v4VoilHMj
 sFH/QG5nABqYktEEkZWJsI/NRorm7ElEIkD6oni6scB7JZWf5/lyCVhiAx2QsAXgHL5Y0ogCILz
 ra/B7JQe+KeksEg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

Split out the loop that takes what was written out of the pipe from
iter_file_splice_write() into a helper. We will change how the buffers
are released there in later patches. splice_to_socket() uses it in the
next patch and a splice() into /dev/fuse is going to take its reply out
of the pipe the same way.

No functional changes.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/splice.c | 50 ++++++++++++++++++++++++++++++++------------------
 1 file changed, 32 insertions(+), 18 deletions(-)

diff --git a/fs/splice.c b/fs/splice.c
index 5ced2a8af6df..29b3f80c9211 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -355,6 +355,35 @@ static inline void splice_unlock(struct pipe_inode_info *pipe,
 	}
 }
 
+/*
+ * Take @bytes out of the claimed buffers at the tail of @pipe, which is locked.
+ * The last one keeps what @bytes doesn't take of it. Returns whether the
+ * writers have to be told about the space that this made.
+ */
+static bool __pipe_consume_claimed(struct pipe_inode_info *pipe, size_t bytes)
+{
+	unsigned int tail = pipe->tail;
+	bool made_space = false;
+
+	while (bytes) {
+		struct pipe_buffer *buf = pipe_buf(pipe, tail);
+
+		if (bytes < buf->len) {
+			buf->offset += bytes;
+			buf->len -= bytes;
+			break;
+		}
+		bytes -= buf->len;
+		buf->len = 0;
+		pipe_buf_release(pipe, buf);
+		pipe->tail = ++tail;
+		/* The private pipe of a task isn't locked and has no writers. */
+		if (!pipe_is_private(pipe))
+			made_space = true;
+	}
+	return made_space;
+}
+
 /**
  * splice_from_pipe_feed - feed available data from a pipe to a file
  * @pipe:	pipe to splice from
@@ -703,24 +732,9 @@ iter_file_splice_write(struct pipe_inode_info *pipe, struct file *out,
 		sd.total_len -= ret;
 		*ppos = sd.pos;
 
-		/* dismiss the fully eaten buffers, adjust the partial one */
-		tail = pipe->tail;
-		while (ret) {
-			struct pipe_buffer *buf = pipe_buf(pipe, tail);
-			if (ret >= buf->len) {
-				ret -= buf->len;
-				buf->len = 0;
-				pipe_buf_release(pipe, buf);
-				tail++;
-				pipe->tail = tail;
-				if (!pipe_is_private(pipe))
-					sd.need_wakeup = true;
-			} else {
-				buf->offset += ret;
-				buf->len -= ret;
-				ret = 0;
-			}
-		}
+		/* Take out what was written. A short write leaves the rest. */
+		if (__pipe_consume_claimed(pipe, ret))
+			sd.need_wakeup = true;
 		pipe_unclaim(pipe);
 	}
 done:

-- 
2.53.0

