Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621849;
	b=URTIRpNygD+4poxBl9FaWFmjDg0wbEDa3SaOYUpz0IbFNPhYqApdDqUcyqh1oYJumCxJ
	 TYNaWL/ymwOGoJTqp5WKA+R/xqf2mpc/IyJxigrFe0naxPUquhTGG/+HRo3hZ+7CL9lZP
	 Ag4plDTazA7X9e4p5zodaGKCW9dY8a+8E5e7Fx/8kF1HSFA6C182atqttv/dbH8vV2DKA
	 e1T4OwRW3QOmODXiJCUopNKJ4HWvV3vTkk5RHDABXrthq+IElmJiyRBbIE3F6D3ceqg1D
	 3VzhCRpQRwgpd5aUrzrB8iitWQ5+BDgFIVV+vFtqS7wATD8YLL2EPQiq1YmkMW9wLuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621849;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=LWtfNzI9lHL6VRhenG50+Oykz2HewLtf4tUM4yKvzww=;
	b=RUAWpR5itRDcgKvQbIVOZ98pGXoRysqJ5+w50bze5o5F0+/uUG7U++DvtVYUwp1VChk7
	 b4hBucr5Mg+KQAcFKaIHk54SUe5ILMRI9sDKHq3NgZ3AIhsnjb7F+SV1t7tXWqLpFUylE
	 tUrQwC9o5NLeY8w3QldRkL0LinNC+d3r5Engj/kGWKQwTNiRt87zfdtd5OVBRUhF4Y1Km
	 JkUJlKj9mavGZ5dJVr7/4dIlbhouLfe8TCFPgePhFvl1NQ8PSirQWR6m6ybPWlHmyuiT7
	 cvbDyZmFMEumKfDgDyyalurgYzklq55VrVhL3HqAX2yc7PRCxQl1jA/40pRwhEs+Fwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PITJKVsX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 286B1606B9E3;
	Fri, 18 Dec 2026 19:24:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PITJKVsX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91F591F000DA;
	Fri, 18 Dec 2026 19:24:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797621848;
	bh=LWtfNzI9lHL6VRhenG50+Oykz2HewLtf4tUM4yKvzww=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=PITJKVsXre/jKHgBP4WsHInAZ/etb2OqoUK+NhJdfvUkGA/fKV9yr+XsL75Z3BmaF
	 pgNAkUSIliYcmVBmGP/P5bv6ZIpLbH7AqDHEB3pZ8r0nGUqsarStbZd6jZlt3Mq1PC
	 jtaYBeylGCmATK0XN1bOIWi/o38lUHbUuki64v041PWcO3FEgWqH/JINhjIMWvtPiX
	 BG0dc5wp7uN1/RVD+4Fnda8yHJxfP8S9yYPaQNKKkxgmxKudfYfejuHv/LdLrorLeS
	 qEY0cRCMnpPoa4FzBpJ1dY0ZGQfZrZXqO4MpzeGAcoi0xq5DNp5ZbGnsfjoJPwW6Wp
	 LaoiLShBeUNbA==
From: Christian Brauner <brauner@kernel.org>
Date: Fri, 18 Dec 2026 20:17:00 +0100
Subject: [PATCH RFC 62/83] watch_queue: allocate before locking the pipe in
 watch_queue_set_size()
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
Message-Id: <20261218-work-pipe-mutex-legible-spinlock-v1-62-363587629cf2@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4567; i=brauner@kernel.org;
 h=from:subject:message-id; bh=lWF4+hfSGe7V8uIN9wB/uZ9LtiwNlj5Vlvc1Ve1Pq48=;
 b=kA0DAAoBjrBW1T7ssS0ByyZiAGslhwLIibvTKOIEvYArVaESankMlW+hPISD0EVpZ7d598uUp
 IkCMwQAAQoAHRYhBO27a3LjkS29V1IRMI6wVtU+7LEtBQJrJYcCAAoJEI6wVtU+7LEtyswQAIgC
 zsQeOzGEbF+upjB7tyD3fDLj2wQxs8ybqrcRQxu91MghX7mBaZwSmOOv6LxDzndFPwZvsDUCAWp
 4OFKK0qmt15GCd2DLa2RixDXohzHWUf7mW1irTNYmzT2nG0mhdh2YVIlJcFjTEYH+eyDE8esXOd
 2i2LJjFdAZmLAMTa3WSTCrOdm3z+bvvlXbvrEDEsXBe/ZiDjs+O6HKEm8ImAP7qZlgDQ8Tmq0SH
 92yx0f2rsYfma8+mXQx4wQ2kSaiLMuKDYiSPWcERralSxHHnpeCJy2r9YhrCXNEyPUXMvAcLIAk
 OkJIUHGCr1uKrTwNdOsieq0LD9zOMdZRsPIOaWTbA7rMWcRKBSAPvW0RnBsBKBuKgyRLjDZ0pdz
 ZF5ZPk6UeHp/d6Hl6vLiRy9M06b6zrL8Kh/cQR/D3GNMvP2NDcY0YgaGBVVW0tIMKgJOEeG+1GJ
 BMMoHxPBn6HrI2BxKi3ExtSGOd+sdr2K7+6M/F5rNX0qyAo2EaQqwhFEYpJ0mG4Rcyo+Tkqbr4U
 iqofN+UposlMm0byXdOe0hMtt13PaS1uFucdXUG2StrcAMiTImaRJL6K6s9JOe9jxArNsGiNA/E
 MtxZB1tAg5PVMRUM8Bhl/ai3bFFBRcJrr56Q4/YOZ4EFbf50nymDuEpmdtSxQtLFkw+JUlvBxN9
 cWqYJ
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

IOC_WATCH_QUEUE_SET_SIZE calls watch_queue_set_size() with the pipe
locked and it allocates the ring, the page array, a page for each page
of notes and the bitmap from there.

Allocate all of it first as it only depends on the requested size. Then
lock the pipe in watch_queue_set_size() like watch_queue_set_filter()
does for the checks and to put it in place. An allocation that failed is
reported after -EBUSY and -EPERM as before. Anything that wasn't used is
freed once the pipe lock is dropped.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 fs/pipe.c            |  9 ++-----
 kernel/watch_queue.c | 70 ++++++++++++++++++++++++++++++++--------------------
 2 files changed, 45 insertions(+), 34 deletions(-)

diff --git a/fs/pipe.c b/fs/pipe.c
index 8d60b0af080d..e91b27c1dc2b 100644
--- a/fs/pipe.c
+++ b/fs/pipe.c
@@ -1638,13 +1638,8 @@ static long pipe_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
 		return put_user(count, (int __user *)arg);
 
 #ifdef CONFIG_WATCH_QUEUE
-	case IOC_WATCH_QUEUE_SET_SIZE: {
-		int ret;
-		__pipe_lock(pipe);
-		ret = watch_queue_set_size(pipe, arg);
-		__pipe_unlock(pipe);
-		return ret;
-	}
+	case IOC_WATCH_QUEUE_SET_SIZE:
+		return watch_queue_set_size(pipe, arg);
 
 	case IOC_WATCH_QUEUE_SET_FILTER:
 		return watch_queue_set_filter(
diff --git a/kernel/watch_queue.c b/kernel/watch_queue.c
index ffb28b9ba69b..9ed5e47c5fb6 100644
--- a/kernel/watch_queue.c
+++ b/kernel/watch_queue.c
@@ -243,7 +243,8 @@ long watch_queue_set_size(struct pipe_inode_info *pipe, unsigned int nr_notes)
 
 	if (!wqueue)
 		return -ENODEV;
-	if (wqueue->notes)
+	/* This is checked again with the pipe locked. */
+	if (READ_ONCE(wqueue->notes))
 		return -EBUSY;
 
 	if (nr_notes < 1 ||
@@ -252,6 +253,33 @@ long watch_queue_set_size(struct pipe_inode_info *pipe, unsigned int nr_notes)
 
 	nr_pages = (nr_notes + WATCH_QUEUE_NOTES_PER_PAGE - 1);
 	nr_pages /= WATCH_QUEUE_NOTES_PER_PAGE;
+	nr_notes = nr_pages * WATCH_QUEUE_NOTES_PER_PAGE;
+
+	/*
+	 * Allocate without the pipe lock. A failure only counts after the
+	 * checks.
+	 */
+	bufs = pipe_alloc_ring(roundup_pow_of_two(nr_notes));
+	bitmap = bitmap_alloc(nr_notes, GFP_KERNEL);
+	pages = kzalloc_objs(struct page *, nr_pages);
+	for (i = 0; pages && i < nr_pages; i++) {
+		pages[i] = alloc_page(GFP_KERNEL);
+		if (!pages[i]) {
+			while (--i >= 0)
+				__free_page(pages[i]);
+			kfree(pages);
+			pages = NULL;
+			break;
+		}
+		pages[i]->private = i * WATCH_QUEUE_NOTES_PER_PAGE;
+	}
+
+	pipe_lock(pipe);
+
+	ret = -EBUSY;
+	if (wqueue->notes)
+		goto out_unlock;
+
 	user_bufs = account_pipe_buffers(pipe->user, pipe->nr_accounted, nr_pages);
 
 	if (nr_pages > pipe->max_usage &&
@@ -262,12 +290,10 @@ long watch_queue_set_size(struct pipe_inode_info *pipe, unsigned int nr_notes)
 		goto error;
 	}
 
-	nr_notes = nr_pages * WATCH_QUEUE_NOTES_PER_PAGE;
 	ret = -ENOMEM;
-	bufs = pipe_alloc_ring(roundup_pow_of_two(nr_notes));
-	if (bufs)
-		ret = pipe_resize_ring(pipe, roundup_pow_of_two(nr_notes), &bufs);
-	kfree(bufs);
+	if (!bufs || !bitmap || !pages)
+		goto error;
+	ret = pipe_resize_ring(pipe, roundup_pow_of_two(nr_notes), &bufs);
 	if (ret < 0)
 		goto error;
 
@@ -280,36 +306,26 @@ long watch_queue_set_size(struct pipe_inode_info *pipe, unsigned int nr_notes)
 	pipe->max_usage = nr_pages;
 	pipe->nr_accounted = nr_pages;
 
-	ret = -ENOMEM;
-	pages = kzalloc_objs(struct page *, nr_pages);
-	if (!pages)
-		goto error;
-
-	for (i = 0; i < nr_pages; i++) {
-		pages[i] = alloc_page(GFP_KERNEL);
-		if (!pages[i])
-			goto error_p;
-		pages[i]->private = i * WATCH_QUEUE_NOTES_PER_PAGE;
-	}
-
-	bitmap = bitmap_alloc(nr_notes, GFP_KERNEL);
-	if (!bitmap)
-		goto error_p;
-
 	bitmap_fill(bitmap, nr_notes);
 	wqueue->notes = pages;
 	wqueue->notes_bitmap = bitmap;
 	wqueue->nr_pages = nr_pages;
 	/* Pairs with the smp_load_acquire() in post_one_notification(). */
 	smp_store_release(&wqueue->nr_notes, nr_notes);
-	return 0;
+	pages = NULL;
+	bitmap = NULL;
+	goto out_unlock;
 
-error_p:
-	while (--i >= 0)
-		__free_page(pages[i]);
-	kfree(pages);
 error:
 	(void) account_pipe_buffers(pipe->user, nr_pages, pipe->nr_accounted);
+out_unlock:
+	pipe_unlock(pipe);
+	/* The old ring, or what wasn't used. */
+	kfree(bufs);
+	bitmap_free(bitmap);
+	for (i = 0; pages && i < nr_pages; i++)
+		__free_page(pages[i]);
+	kfree(pages);
 	return ret;
 }
 

-- 
2.53.0

