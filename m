Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621571;
	b=3erzcNbduqNwxD+AsmopkVMJnbcGl6T/9teMXY+XqbL74oPSOVdQqspM3FQkrHW83klw
	 DIYbZibApwv4kZHYQzw+Xe5PJc+GMnKNCXlkiU2xcm41SHzCUDhzhtfgtyko06Nn6yk3V
	 nJfbDuaOP5PQyMTgyxLCSQdQoA6Pg7mpYg12o0z4OXueZX1Jo/eGF3uZ+ATyq4sSjiCXy
	 1+aFW/8Xl2GWAn3rUT2wYV+KrWS/fbUKsh5FNqlAilOfw0QdH3SNufjBadJB8KKgG4lLN
	 Nv8YRxz/yEjLwGwG2Kwz/nQ6GNpy9E9PrTIQitHNTtnrwLcbRrvmWT3CCCfa3m73EiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621571;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=6Ss9Xr0Z0JNtTTCqTWpbgCJo5dziVyNyTtFH4WfPweU=;
	b=g1xO+05RyDNk8Qh9wmR6rCPv2k/T18hrk51GA3CLNqWK4ewTcajUZFLuQmLj5t+1Bgwy
	 G3GoC1ii621lrhXnF6++FUu4CRrcxQACzknrl2gysBBC+GepV8r6u2QJVUzjVKlSY//jr
	 wBUUBpm+iaejoX0B+7RNExCHvhSBu4AsjlixJqLr1oe6dMuNOxaXgPi+dfmOmr5ALckBf
	 L0vKBmHWXJ1Ybks2xgU17iT/bqObuBAdQmpEIoJzRxUOLoGyYmtZIWLMmSb2UYF7nKKbh
	 lxt6iJf+cO3VZAz7caFBtuI581CvyU5520MwPx3Xq2ZWjqDYm1AYbz/M1YGQ2vH7nCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=opX23Z0X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CCEA606A32D;
	Fri, 18 Dec 2026 19:19:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=opX23Z0X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98A3A1F000D9;
	Fri, 18 Dec 2026 19:19:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621571;
	bh=6Ss9Xr0Z0JNtTTCqTWpbgCJo5dziVyNyTtFH4WfPweU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=opX23Z0X46dgdiNSb53QkeJCWaEuJoa8+U4Q2zC1jE2pDICN68cHvRDTlU/BhD8mi
	 qJXGI7pfJN21T+I/vTaU+ymW7jZfRAeO1I1+Vv+rPYqO5V7vMHNNeJIHKWvJcfhsm0
	 mQbWNzzsIkhE5QVeZr4qTaErybf/XJPe8pCDpKVCaCwt19u4HrEtWQ4dF5YlyoT8oL
	 OtJnRQP1EkX7wLoL4QdLS21eTjEfEJHBF/tXgzTuRR0sDoSInHRal5Fqhun+BUijO+
	 8JYKE+3RIMY97XNGiPmx5F42LSTVl/7Y8TCa1lPt+/83+5fN6j39NZuDOQh4eS2Zu1
	 O3TtXqcdOi+jA==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:16:02 +0100
Subject: [PATCH RFC 04/83] net/smc: account for the first chunk if the
 second fails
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-4-363587629cf2@kernel.org>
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
 "Christian Brauner (Amutable)" <brauner@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=2484; i=brauner@kernel.org;
 h=from:subject:message-id; bh=xpatf8yRgxCLm/W2D2NoG8j2FGZq3kRYhj7JIqQLasM=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJYakBgIsRJmSndHgkFPb8a1AZxS7161SG7+W8
 Bv3Pqmjz7GJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayWGpAAKCRCOsFbVPuyx
 LQKJEACK/R7/Xoq76RpASQmIrFKcAbSNRswMboe/kDJT4wNXdov+y4VdbuLp412e+Orks7MLPCF
 VzR/o9fnX7qJycCXPwGp3eIxyqJc+1tD/rpEiaBCv9TI9xylRlQt7qWcaD6WBUJCL1fRpWRcy4N
 MX4UwSh93MHBCuN36plf8B2Ama0eJH4p1tONnH0cd96iAi3qDb8+DeXzY9C6KUHitwV0OHAB/+w
 h28H2osa+CeK3eNtIKNgg1Zi5HF2riOgM2526oreJhwWmLAjs4nNu4+9MP+WNuCINAgrl8LiFPZ
 gIrM6z7Vw87PZLXuxhrB5isYDUI+AG/U0cBqZOp922f/R+jb5HwztXG2MfISXj0+u7sRhwIUPkW
 mFKOLzK9Pt0hEtHLsMsaNR9GqMr4P0VBT8peyYZWdPsUSzS7GkcUWHa722JdCxulCJdoY+HyG87
 U9PUBcoXcnhlaOAQ8xqVguwjkgLxrhatOIyrnX0nyCGdBTsxI5eREZZTHHWcKHkLftiUDIvTS/e
 QdIk+jJN6wLbI+S9u5G4VIDq5CLGL7Lj9TnMZ2Jh7R88M1VNsx+HuQPahlwgPSKyf5dOUIdFtvg
 uYTSrQHa5JQ691zDFTj2U6N/uYWMcdT8u22Nv0wlrDsnMVqxUJAsFHLtvrArW3nMqPcAJbYCfTi
 DmDTzA3xubZSslg==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

When the data in the receive buffer is wrapped around its end
smc_rx_recvmsg() reads it in two chunks. If the second chunk fails it
returns early. read_done counts the first chunk at that point but
conn->bytes_to_rcv isn't reduced by it.

For a splice() the second chunk fails if the pipe only has space for one
buffer. The first chunk is in the pipe and conn->splice_pending counts
it so the next read starts behind it. But bytes_to_rcv still counts it
as well. So the socket has more bytes to read than the peer has sent and
it hands them out as soon as the reader has taken everything else. These
are bytes that the peer hasn't written yet. And once more bytes are
spliced than the receive buffer holds the next splice() starts behind
its end.

For a recv() the second chunk fails if the copy faults. Neither
bytes_to_rcv nor the consumer cursor have moved so the next recv()
returns the first chunk again.

So if the second chunk fails we account for the first one. We reduce
bytes_to_rcv by it and for a recv() we also move the consumer cursor. A
splice() returns right after that and a recv() returns what it has when
it faults again. This is what commit c0703534b223 ("net/smc: queue the
copied chunk when smc_tx_sendmsg() faults") did for the send side.

The selftests for splice() from a socket that are added in a later patch
have a case for this. It sends 1 MiB in pieces through a pipe that has
space for one buffer. Without this patch the splice() behind the end of
the receive buffer returns 4096 bytes when 33 are left. With this patch
it returns those 33. This was tested over the SMC loopback device with
KASAN and lockdep. SMC-R wasn't tested.

Fixes: 9014db202cb7 ("smc: add support for splice()")
Fixes: 952310ccf2d8 ("smc: receive data from RMBE")
Cc: stable@vger.kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 net/smc/smc_rx.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/smc/smc_rx.c b/net/smc/smc_rx.c
index 4fc91a42f973..55cb224b9058 100644
--- a/net/smc/smc_rx.c
+++ b/net/smc/smc_rx.c
@@ -527,6 +527,14 @@ int smc_rx_recvmsg(struct smc_sock *smc, struct msghdr *msg,
 							smc);
 				}
 				if (rc < 0) {
+					if (chunk) {
+						/*
+						 * read_done counts the first
+						 * chunk so consume it
+						 */
+						copylen -= chunk_len;
+						break;
+					}
 					if (!read_done)
 						read_done = -EFAULT;
 					goto out;

-- 
2.53.0

