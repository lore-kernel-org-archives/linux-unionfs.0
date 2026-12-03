Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263461;
	b=ncYTv8ReEHNeFKp5x7xPSkoGm0UXn5bSCSzS8uSY9EC48r5luH7filEygems6axzqdRs
	 KX2B9+x8A/63CLVXGrrbNL4gKGdgaNYaYpLYapb7faF3746aofYrhpmSOBwjDUhAL/nHV
	 BOa4gf1gDHBllrvZyCKHLl7FHQPmhQco8gc0rn74+HQIk3sbuDZwcjHwCmeYyS2hp9KJY
	 0yBzxAYOBZgxZQ8/pOpurX6+q+/0rWS6f1fS7tj/ZSVLTywczNH9a3jltS7ckQ/bqjZ96
	 ORQnBC+YZ9aN6nw/yy/FYmUIVYkmkm7bLShTp+MxlLQkh24LIS5seRYeJpmyf0H0uwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=E7+BW2HEdqSFmkQaPXU+Lxd9ZKxjXhAoQGr1OnDgECM=;
	b=FIfseGAPjUebWv1Ffj4zpZjwU+sfWN1JfFlkoChoI0bAL4KO7/erMwu7YB1ljTE91N7B
	 wmiMohobhTWe1A51CzuRfliNF4dLbfKlIc1VpAxl0Of1luVAGfbNHcHtZhxeGtEp+rcdt
	 e1ce3xAIq9R8Hbw89ERK2Q9WDLl4EcSQeZwHcs7jePzDsMEcZZyiVPyYJiQqONRFbw9OD
	 zFWQ43fJlOPMjnvMyg1pFNc5PtYR6zc3YTzgLpV6m5LN5dghqn46SO8E12UzgLZ+Qq//Z
	 cNNPo1c879+4CH3mgD4/xvZYrElFv8vJF6q4InVp1BRPpPbN1jnN+4vnd4eqdCOZrxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmnk.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lA3o+hNN;
	arc=none smtp.remote-ip=209.85.128.72
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com [209.85.128.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D0EE606A322
	for <linux-unionfs@vger.kernel.org>; Thu,  3 Dec 2026 02:04:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D0EE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmnk.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lA3o+hNN
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4a204f135ffso70576385e9.1
        for <linux-unionfs@vger.kernel.org>; Wed, 02 Dec 2026 18:04:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796263459; x=1796868259; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E7+BW2HEdqSFmkQaPXU+Lxd9ZKxjXhAoQGr1OnDgECM=;
        b=lA3o+hNNaxHA2L6M08yO1BtQhUVu/ggxAlVXopPeCys9lQw4SSe0p/PYOymR7N7FGm
         rcwKt8oIEt/z6V8gzUl13YYWW5AOm4bGHTflbwkoeMi0YiW95LbzatKm7s+tAdMEvxR2
         BfVyUC1HsNqid84tjV35q353D+CD8MwTXMVDOkkV/AMRKJBrVlXFs3tMOvKDzC4Op1+V
         zK1W0INdFV9rzN5UWJexsBVBhtahXYV4CEFzTVcX92CguPbMX5RX45fnAXysn/+r/8ht
         YdFsbAHVEC8rgUiKdyPiPSquqpU7M9d/LRangJ/J0bDGpAMuSK5fSbfXG53X8AIwTxEv
         mkNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796263459; x=1796868259;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E7+BW2HEdqSFmkQaPXU+Lxd9ZKxjXhAoQGr1OnDgECM=;
        b=K27wXrhV+3dojIbcKgLju/gOOJxLysFibe4QxqMFNgcKUzTbm8lt3PYW79q9wiA58U
         u6bTYUAJMfmrIJbGxKHZHn3u7jfDQWjJ/PxG4Sd0VOa3BA/lOaKxiiKC1UUAPMlLYya2
         oUdU8jntLNPa/WhJczs47RA4mGBCo6svyLlTlPVygawhU1QJyeyZATZFAjdRV4ziL2IM
         QNdZGhROyM3cniiGB7CuF+Gq2cEvjlGMs1S+UmIpe2tcmlrOM17Ilp2bqa1wqN1OH8c6
         DfZ27OE7wXBR6OtHU9tsJ3z/PeYxzgFif5tsTQ2tEZJ/+b4RErU5Rg/IjhIBri4C832r
         xZcA==
X-Forwarded-Encrypted: i=1; AL+hErHO3nlujoLwIiJFDeup4memKzSfYi9n//K7187os/4jOFkHZ/SKjZ1D/uiFnDM7TU/R2XyOZIANhHcJQkhB@vger.kernel.org
X-Gm-Message-State: APuU4Z9cf+BGWI9BvnreidTzbj6tx/taHv5sDP9xLt1VSOVlCFNqOmh8
	kxwoVlV4j+YsfTANhLhhJZ/huYHvkG6BwGvYDs7tUKCsJBJGp4RFzxdT7hLUgzc9G6/IGRpSgg=
	=
X-Received: from wmil12.prod.google.com ([2002:a7b:c44c:0:b0:4a1:70b0:32e3])
 (user=dmnk job=prod-delivery.src-stubby-dispatcher) by 2002:a05:600c:1389:b0:4af:83ad:8f70
 with SMTP id 5b1f17b1804b1-4bb88924f66mr828608135e9.35.1796263458377; Wed, 02
 Dec 2026 18:04:18 -0800 (PST)
Date: Thu,  3 Dec 2026 02:04:16 +0000
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.663.g77904e546d
Message-ID: <20261203020416.3569911-1-dmnk@google.com>
Subject: [PATCH] backing-file: enforce write seals and writable mapping in mmap
From: Dominik Maier <dmnk@google.com>
To: Miklos Szeredi <miklos@szeredi.hu>, Amir Goldstein <amir73il@gmail.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	"Liam R . Howlett" <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, linux-unionfs@vger.kernel.org, 
	linux-mm@kvack.org, dmnk+artist@google.com
Content-Type: text/plain; charset="UTF-8"

do_mmap() and mmap_region() check memfd write seals, FMODE_WRITE, and
mapping_map_writable() on the outer file before calling ->mmap(). When
backing_file_mmap() switches vma->vm_file onto a backing file, those
checks are never repeated on the underlying file or address_space.

Mapping a FUSE passthrough file backed by a write-sealed memfd
therefore bypasses F_SEAL_WRITE and F_SEAL_FUTURE_WRITE, granting
writable shared mappings over a write-sealed memfd or racing past
concurrent F_SEAL_WRITE additions.

Check memfd seals and FMODE_WRITE in backing_file_mmap() before
vma_set_file(), downgrade read-only shared backing mappings to match
do_mmap(), and re-validate seals while holding mapping_map_writable()
across vma_link_file() whenever ->mmap() swaps vma->vm_file.

Fixes: f567377e406c ("fs: factor out backing_file_mmap() helper")
Cc: stable@vger.kernel.org
Signed-off-by: Dominik Maier <dmnk@google.com>
---
Found with an AI-assisted code review tool (ARTIST) and verified in
QEMU/KVM across shared writable, mprotect(), and concurrent F_SEAL_WRITE
passthrough mmap tests.

 fs/backing-file.c                 | 10 ++++++++++
 mm/internal.h                     |  5 +++++
 mm/vma.c                          | 20 ++++++++++++++++++--
 mm/vma_internal.h                 |  1 +
 tools/testing/vma/include/stubs.h | 11 +++++++++++
 5 files changed, 45 insertions(+), 2 deletions(-)

diff --git a/fs/backing-file.c b/fs/backing-file.c
index c601b27..f0547d1 100644
--- a/fs/backing-file.c
+++ b/fs/backing-file.c
@@ -10,6 +10,7 @@
 
 #include <linux/fs.h>
 #include <linux/backing-file.h>
+#include <linux/memfd.h>
 #include <linux/splice.h>
 #include <linux/mm.h>
 #include <linux/security.h>
@@ -373,6 +374,7 @@ int backing_file_mmap(struct file *file, struct vm_area_struct *vma,
 		      struct backing_file_ctx *ctx)
 {
 	struct file *user_file = vma->vm_file;
+	vma_flags_t vma_flags = vma->flags;
 	int ret;
 
 	if (WARN_ON_ONCE(!(file->f_mode & FMODE_BACKING)))
@@ -385,6 +387,14 @@ int backing_file_mmap(struct file *file, struct vm_area_struct *vma,
 	if ((vma->vm_flags & VM_SHARED) && IS_APPEND(file_inode(file)))
 		return -EACCES;
 
+	if ((vma->vm_flags & (VM_SHARED | VM_WRITE)) == (VM_SHARED | VM_WRITE) &&
+	    !(file->f_mode & FMODE_WRITE))
+		return -EACCES;
+
+	ret = memfd_check_seals_mmap(file, &vma_flags);
+	if (ret)
+		return ret;
+
 	vma_set_file(vma, file);
 
 	scoped_with_creds(ctx->cred) {
diff --git a/mm/internal.h b/mm/internal.h
index 96cb55d..3a8bea6 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -279,6 +279,11 @@ static inline int mmap_file(struct file *file, struct vm_area_struct *vma)
 	return err;
 }
 
+static inline bool backing_file_is_readonly(const struct file *file)
+{
+	return (file->f_mode & (FMODE_BACKING | FMODE_WRITE)) == FMODE_BACKING;
+}
+
 /* unmap_vmas is in mm/memory.c */
 void unmap_vmas(struct mmu_gather *tlb, struct unmap_desc *unmap);
 
diff --git a/mm/vma.c b/mm/vma.c
index c82e930..7a240d0 100644
--- a/mm/vma.c
+++ b/mm/vma.c
@@ -2668,7 +2668,8 @@ static bool map_same_file(struct mmap_state *map)
 }
 
 static int __mmap_new_file_vma(struct mmap_state *map,
-			       struct vm_area_struct *vma)
+			       struct vm_area_struct *vma,
+			       bool *swapped_writable)
 {
 	struct vma_iterator *vmi = map->vmi;
 	int error;
@@ -2687,6 +2688,18 @@ static int __mmap_new_file_vma(struct mmap_state *map,
 	vma_clear_flags_mask(vma, VMA_LOCKED_MASK);
 	error = mmap_file(vma->vm_file, vma);
 	map->vm_file = vma->vm_file;
+	if (!error && vma->vm_file && !map_same_file(map)) {
+		if (backing_file_is_readonly(vma->vm_file) &&
+		    vma_is_shared_maywrite(vma))
+			vma_clear_flags(vma, VMA_MAYWRITE_BIT, VMA_SHARED_BIT);
+
+		error = memfd_check_seals_mmap(vma->vm_file, &vma->flags);
+		if (!error && vma_is_shared_maywrite(vma)) {
+			error = mapping_map_writable(vma->vm_file->f_mapping);
+			if (!error)
+				*swapped_writable = true;
+		}
+	}
 
 	if (error) {
 		UNMAP_STATE(unmap, vmi, vma, vma->vm_start, vma->vm_end,
@@ -2754,6 +2767,7 @@ static int __mmap_new_vma(struct mmap_state *map, struct vm_area_struct **vmap,
 {
 	const bool is_anon = map_is_anon(map);
 	struct vma_iterator *vmi = map->vmi;
+	bool swapped_writable = false;
 	int error = 0;
 	struct vm_area_struct *vma;
 
@@ -2782,7 +2796,7 @@ static int __mmap_new_vma(struct mmap_state *map, struct vm_area_struct **vmap,
 
 	/* Invoke callbacks. */
 	if (map->vm_file)
-		error = __mmap_new_file_vma(map, vma);
+		error = __mmap_new_file_vma(map, vma, &swapped_writable);
 	else if (!is_anon)
 		error = shmem_zero_setup(vma);
 
@@ -2799,6 +2813,8 @@ static int __mmap_new_vma(struct mmap_state *map, struct vm_area_struct **vmap,
 	vma_iter_store_new(vmi, vma);
 	map->mm->map_count++;
 	vma_link_file(vma, action->hide_from_rmap_until_complete);
+	if (swapped_writable)
+		mapping_unmap_writable(vma->vm_file->f_mapping);
 
 	/*
 	 * vma_merge_new_range() calls khugepaged_enter_vma() too, the below
diff --git a/mm/vma_internal.h b/mm/vma_internal.h
index 4f73f0a..71b552b 100644
--- a/mm/vma_internal.h
+++ b/mm/vma_internal.h
@@ -23,6 +23,7 @@
 #include <linux/khugepaged.h>
 #include <linux/list.h>
 #include <linux/maple_tree.h>
+#include <linux/memfd.h>
 #include <linux/mempolicy.h>
 #include <linux/mm.h>
 #include <linux/mm_inline.h>
diff --git a/tools/testing/vma/include/stubs.h b/tools/testing/vma/include/stubs.h
index 9f5b8e9..e15d903 100644
--- a/tools/testing/vma/include/stubs.h
+++ b/tools/testing/vma/include/stubs.h
@@ -441,6 +441,17 @@ static inline void mapping_unmap_writable(struct address_space *mapping)
 {
 }
 
+static inline bool backing_file_is_readonly(const struct file *file)
+{
+	return false;
+}
+
+static inline int memfd_check_seals_mmap(struct file *file,
+					 vma_flags_t *vma_flags_ptr)
+{
+	return 0;
+}
+
 static inline void flush_dcache_mmap_lock(struct address_space *mapping)
 {
 }

base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790
-- 
2.56.1.911.g883d8bcb20-goog

