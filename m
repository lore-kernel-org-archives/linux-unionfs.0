Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796522497;
	b=ZLdf8izfBe/0Rj0zJC9lXCAYYGyLbiJ/CYd6zjdXm/RlWZi5QyJ0RKDQb8jZIumnIvP1
	 LF64BtUcGiHMSdoVM3fdAkLRhvLu9VNMGQeenX775h+u8Y2JDivmMUaV8oWxMV4+ODSp/
	 J8aesNPdgVA8+7d9dEEfD0BPFzbsoZZzM1AlUPukPOEg/haEfRd7udaTAYjbaYFnpsbUG
	 +OZzrknUWiI841YIG8+bnT6c0xnoGqbhYRUMncIdlvL2v+oQdo/edqVEUNjmHs/Xi5Cy4
	 zHrjFOwcM/+oxyMs50674HtGUZ2/TU+jQyhRgpl/HPvGQ52WDLF98y3EHhZWu219rsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796522497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=aYQXwJn6Vc8unSy89KdY9c2CvAG+olHHXUtgIu5HdLw=;
	b=v6AIMOBkRxAfzXLjsdPN8iNZ/rSezB1OpwO6ebePYI44tPTv78bdhXKjfEI8RuzxLa8u
	 Ov8tHEpU506WlDUSnA0Q7T/M5I8x/LSeTUOa4HvkHngQ6j0xSuWhM2xzROv/gTGBl8F2o
	 2DlxeMP5omB4wsOOC5zTAX/cwy16eTCE0jauEVuSySvt7im5ZrBlZ47TUfAgNS0ixhYOv
	 dMrx+tv0q6C/aFp11sKY8lNOVX8oNMFkCYtrQWlEYNpdnviklX08ld2lOYlszcjqUAuZ9
	 XIv0pFzREP+4Fdzsb/+Yg/3eVmEU0cuYxJFGT9P0D6cys3MOPqDf+lsUv5J1UmzgTQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=imfkgC+t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B86E4606A31F
	for <linux-unionfs@vger.kernel.org>; Sun,  6 Dec 2026 02:01:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B86E4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=imfkgC+t
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c3683264fcso1491186e87.2
        for <linux-unionfs@vger.kernel.org>; Sat, 05 Dec 2026 18:01:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796522495; cv=none;
        d=google.com; s=arc-20260327;
        b=SQlCbdoU8JFC4q262CPNWOzmZA8VuK85bzn/PLRcyf1whFsrb6evzuvFJewGIw/P9B
         A92rZSuL0Zvsg6CJOIBGniUXE80ECbIfcjedUzOoNNr3xxKUrPhdNbLUq0cn1IXpEHq8
         APgRqQ1jR9IzclPj6aB9ZBRdB1YZtxVPiQa9/gxM8n1/fBJk+EDhBRdOyshjOO9p9B/Z
         WNKMh1/wlBxEgU/TM6K4tWT9X1sX3hwG7xIoQH4ZjubxRnxjdSbNeLxoksCSocEJKdmT
         abR7c1dtyySTxoV7jddjZWSgHEhHURR6xCBhMlkXy7MF27mrElu5vmcSmgGYlu3qlsNs
         /TUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=aYQXwJn6Vc8unSy89KdY9c2CvAG+olHHXUtgIu5HdLw=;
        fh=9mYZJsaAw6/oL1mAcEvHy1aqmhy7b7DK8RHbKau8lqc=;
        b=Wn3DNXvl59NB2HyMa1GWqhJRoYP2FY+RI8E5+N1sfI/TA2JkUW3cF+NMWS2Sg9Dr44
         lp84jFNUi6fVuwT1CfsC334eyBFBvyhNbYIf1VYpgY7GVmoGjGXQMkH/JrNzujVTWjYf
         2s2lvoQtBwL8uYZ0zj4bemvITXe+lGp5EA94AYH0HHAUQw7rSLi8CzTTjS7HDwaCg5w4
         n6qOkCtFJK5LsKUU+4oZE+mfYkxuMTs0fDUvnDBcdaQxUwNhqIWNUV41VUqrkp0dzsr+
         0HoxiUq9xlDm+DcsUq6XNNnNr/I19BanccMYoupadUAZv73OR15NJ6UX4ZEaFB1kYC5S
         w2Bg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796522495; x=1797127295; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aYQXwJn6Vc8unSy89KdY9c2CvAG+olHHXUtgIu5HdLw=;
        b=imfkgC+tyOpHIRkLTSjGMWW37ig5JmUzPgkm1O9tby3ceUMcCDsBixWrppVXq3iPa6
         IK3uhjlzq4TqSelX6I5YFl0NJ2Yhhx67wsWWeRlGvyASXwE0J9iLt/1ASDHbLIusI2jQ
         E+yLexe8vGHSKs+ogTQzMb9QzpQWAUk6U0wyiPIksB9InQl7ND++3BUi7Gsr1l8+if/4
         LB/3tXg7mDdZ2AuHdZpm6AnIg0XHcEr7PFCUl3IYDN8PH4Df3v7N7kL0TUgN5TTEiZD3
         Jx3ohTU4mcN1tUA08tQU9arH/EnCU2lkjkwmJrOn0ozlpt4S5zeddQe6aDVsnNy9R9Ly
         YeXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796522495; x=1797127295;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aYQXwJn6Vc8unSy89KdY9c2CvAG+olHHXUtgIu5HdLw=;
        b=styPlTopnZzdNTICAJrzExV7OHTy/nCiJVYB4SsSNErz4gHuo3VVtlK1PkR4ZYmvK3
         27l9uO9fD4TKRQvgG+NC33Zo66e2WeNNl54QD3n8JPHvJSnaWj8YIO1gqX+7fL+IJpq0
         a6yXeRzkvYk6P15DE5gHTsiYw3lTxEzwXVSkJW39vNhvZywq1USLBf/0z8KNaCzEgzDS
         JDpkftrSs7WrqMxi4TrC//jpC6JfRhB+32Dx0+EJytbWHAlr3yd/hqIra920Hg/JurJZ
         QRF6B0gOBAVkEs+AdNM1kInJYKO5yAxshovgtlgINt9q1NnrABdDDE9EkC7J0z0RiJf4
         fGqg==
X-Gm-Message-State: AB4q+uF5ypqmEOe9HiCOsdHS+0k+sH+9xhpO0ussf+yBxpcbMS91+9+8
	XY/clfNuxBS+EXk/rl2MjnmNZxqeVUEmh0Ib/FLkzdRaieUGm4eiV2TQhhDypz2cfSc6x2/xn80
	9FifvSrR8fCOrjNpLcxyRo0tEFmsWT8SShKf3iH0=
X-Gm-Gg: AZFdTZcAKH6sEpGO7MZLY5Y010rX2PdEOD5XS+bJmm1Yy99B0vAuBP08rDaffp21OnC
	2bJX5P/PgQ26yXnnwdGR6PnkXYQAbkRXWj2hAGGlNFxWkprxqVQT9pDhz9mvD6SA0eAgOm8dKM3
	ztltBb4B+mFO0w51HPv+tvGE7y5H6HQCrHwQu2J89GPTsWC2sJ+ZxB8BRyKUp3s1FOvK6JypfTO
	lZWGBUFmlnCm25LnWoybxwdQwrdMCpoq8zj7Zk6rdHYIcwpVRLpxkCrd/NcjZZap9Gm9biPKBcc
	n9uewHc2kbW6Nsd8lQbDOUitDWgubYyzczbM3DtazcYTntf3zuzK6Yrk+pKHK/tCbINIvcXpXmP
	Q+FqoIPgf+8r40wC4u9SEHBuxiPid/6pLYS3+oNg=
X-Received: by 2002:a05:6512:3f05:b0:5c1:49fa:a741 with SMTP id
 2adb3069b0e04-5c3861f4118mr1365667e87.51.1796522494387; Sat, 05 Dec 2026
 18:01:34 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?44GY44KD44Gj44GP?= <rinkairinne2.28@gmail.com>
Date: Sun, 6 Dec 2026 11:01:22 +0900
X-Gm-Features: Aa3M54qh_T_6TklGVM7rZN-pUsN6XFmx-QOuvP4TJhi0mvODFgqxpYVqX7X2gfM
Message-ID: <CALKwNC8aXi+piJnC_FKdUcF+j_N24Ujq5V=JnsOGmxYFUjtEYA@mail.gmail.com>
Subject: overlayfs: hardlink of a copied-up file gets a second inode in userns mounts
To: linux-unionfs@vger.kernel.org
Cc: Miklos Szeredi <miklos@szeredi.hu>, Amir Goldstein <amir73il@gmail.com>
Content-Type: multipart/mixed; boundary="0000000000001bff4d0661ed7dc6"

--0000000000001bff4d0661ed7dc6
Content-Type: text/plain; charset="UTF-8"

Hi,

On an overlayfs mounted from a user namespace, a hardlink to a file that
was copied up from a lower layer does not share the overlay inode of the
original name.  Both names are the same upper inode, but stat(), statx(),
fstat(), test -ef, find -samefile, inotify watches and the ETXTBSY check
all treat them as two different files.

I reproduced this on 7.0.0-44-generic (7.0.14 base) on three VMs and on
6.18.58.1-microsoft-standard-WSL2.  The relevant code is unchanged in
v7.4-rc5; the comparison is at the end.

Minimal reproducer, from an unprivileged account (tmpfs works, btrfs or
ext4 behave the same):

  unshare --user --map-root-user --mount sh -c '
    d=$(mktemp -d)
    mount -t tmpfs none "$d"
    mkdir "$d"/l "$d"/u "$d"/w "$d"/m
    echo AAAA > "$d"/l/f
    mount -t overlay overlay \
          -o lowerdir="$d"/l,upperdir="$d"/u,workdir="$d"/w,userxattr "$d"/m
    ln "$d"/m/f "$d"/m/h        # ln itself triggers the copy up
    stat -c "%n dev=%d ino=%i nlink=%h" "$d"/m/f "$d"/m/h
    test "$d"/m/f -ef "$d"/m/h; echo "test -ef rc=$?"
  '

Observed on 7.0.14 and on 6.18.58.1:

  .../m/f dev=90 ino=6  nlink=2
  .../m/h dev=90 ino=11 nlink=2
  test -ef rc=1

  upper: .../u/f and .../u/h are the same inode (11, nlink=2), and the
  upper f carries user.overlay.origin with a zero-length value.

Expected: the same st_dev/st_ino and test -ef 0, like on a mount made
from the initial user namespace.

Other measured symptoms, all deterministic:

  - 20/20 copied-up pairs mismatch; 0/20 pure-upper pairs mismatch.
  - fstat() of descriptors opened through the two names reports different
    st_ino.
  - flock() and POSIX fcntl locks do not conflict across the two names.
    While m/f holds an exclusive flock, m/h acquires one; an ordinary
    tmpfs hardlink control blocks.  The same for fcntl.lockf() across
    processes.
  - inotify: watch on m/f gets wd=1, watch on m/h gets wd=2.  A write
    through m/h produces IN_MODIFY only on wd=2; the watch on m/f does
    not see it.
  - ETXTBSY: with m/f executing, open(m/h, O_WRONLY) succeeds while
    open(m/f, O_WRONLY) fails with ETXTBSY, although both names are the
    same upper inode.
  - du -s counts a 4 MB file as 8192 KB, and du --inodes counts the two
    names separately.
  - cp -a and rsync -aH drop the link (f is copied separately, h stays
    linked to d/h); tar stores f as a regular file and h as a link to d/h.
  - linkat(fd, "", AT_FDCWD, "le", AT_EMPTY_PATH) on an O_PATH fd of the
    copied-up file reproduces it too.
  - The same happens with a btrfs lower and a tmpfs upper (cross-fs):
    m/f ino=18945 vs m/h ino=9, same upper inode 9, zero-length origin.

Analysis:

In a user namespace ovl_can_decode_fh() returns 0 because
capable(CAP_DAC_READ_SEARCH) is checked against the initial user
namespace.  Copy up then stores a "null" origin: ovl_get_origin_fh()
returns NULL and ovl_set_origin_fh() writes a zero-length origin xattr.
That is intended; without an index the empty origin is only used to tell
a copied up inode from a pure upper one.

The problem is the lookup of the new link.  m/f keeps its lower stack, so
ovl_hash_bylower() is true and ovl_get_inode() keys its overlay inode by
the lower inode.  m/h has no lower stack (the empty origin cannot be
decoded), so ovl_hash_bylower() is false and ovl_get_inode() keys a
second overlay inode by the upper inode.  One upper inode ends up with
two overlay inodes, and ovl_getattr() reports the lower inode for one and
the upper inode for the other.

For a mount made from the initial user namespace the origin fh is real,
the new link's lookup decodes it, gets its lower stack back, and both
names share one inode.  I verified that the same image gives the
opposite result on a root-made overlay (/etc/host.conf copied up and
linked: both names dev=42 ino=9223372036854776411 nlink=2, -ef 0).

Code state, compared with v7.4-rc5 (fe6ff8d5d675):

  - ovl_hash_bylower(), ovl_path_type(), ovl_verify_inode() and
    ovl_can_decode_fh() are identical.
  - ovl_get_origin_fh() gained an "index" shortcut in v7.4
    (!ofs->config.index && !ovl_can_decode_fh()), but in a userns mount
    index is disabled at mount time (ovl_can_decode_fh() returns 0), so
    the shortcut does not change the null origin.
  - ovl_get_inode() and ovl_getattr() differ only in the nlink argument,
    a casefold assertion, and idmap mapping; the inode key selection and
    the st_ino choice are unchanged.
  - None of the 34 ovl commits in 7.3.2..7.3.7 addresses this.

Possible fixes:

  - make ovl_hash_bylower() key by the upper inode when the upper dentry
    has an origin xattr that cannot be decoded, or
  - in ovl_lookup(), reuse an existing overlay inode for the upper real
    inode when the origin is a null fh (ovl_iget5(sb, NULL, upper_inode)),
    or
  - re-encode the origin fh on ovl_link() so the new name gets its lower
    stack back.

Any one of them restores the "one upper inode, one overlay inode"
invariant for the null-origin case.  I am not sure which one fits the
index and NFS-export rules best, so I would appreciate a hint.

The scripts I used are attached (hldet.py, hlid.py, hlnotify.py,
hlexec.py, ovl_lock_split.sh).  They run under "unshare --user
--map-root-user --mount" and need only python3 and util-linux.  A related
ESTALE after a lower rename of a copied-up directory is in a separate
mail.

Thanks,
JUCK(Kohei Shimo)

--0000000000001bff4d0661ed7dc6
Content-Type: application/x-zip-compressed; name="attach1.zip"
Content-Disposition: attachment; filename="attach1.zip"
Content-Transfer-Encoding: base64
Content-ID: <f_mxb735yn0>
X-Attachment-Id: f_mxb735yn0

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
--0000000000001bff4d0661ed7dc6--
