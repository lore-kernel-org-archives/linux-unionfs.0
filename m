Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796558643;
	b=LMNkPoMkJke+Q6QoEJpzopHNe9u3dCIKtck0SOOq3vDQ6h76DP2Hpu4tr438h0xkpMAw
	 jvn3PUjHHXL0fsbkcbrztl81m2XwJ+4h0CgALp5wHhOiWEyU/vdeMXyeBhpejKz2PLb8t
	 /BUim+N5FBdx1kL68gei+44PSHFP2LdPWsdKTAp1L+cJwFlBJzd3fPtYgB9DdqRvPB0BB
	 AWmunc6i7YuFJspV21yCZEuKx5UaH3KkJ3pNyz4zklOSN2x2vlJvSv5xXqW7okpeIVQeF
	 AFfCohCis3jWhMVg7OCVJ2xQdJH1Z+tZld3Bnj6L07RoRZaR8xEXJXzX6/sI8uoAwIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796558643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=eMz0wmyASi5GBWuVWjh91ID6BnlDh7X0HfscfwWv2sk=;
	b=u2Gu58jFRLIi44cjNP1oOlbOaa4yMUyyGxJb54nRqtZNXVmg+N5XI0BKNXUcvSb+hhfK
	 OQ+WOkuRqOJvMCNRW8OQXvWQ1wHY0n16GRvBdY+1r1qzFnqzPCjyRjATteTQEcegnEd8R
	 K8Ci9ph4KnEZBOO6WVUbgCIql8oLh27fmQOWpFqHeMvlj4W7zL/4uaJttpzyDJlQpCNmQ
	 LMZ2Szt5yYTV0plKYtNUksVCb2rMUXdV7O/Mvg0YzQoHo93VeUmXgvNqZ9TfQD8mzIs/A
	 Tf4k0yZqP79Sm8cAKN5W0NIL0uTTTk0F3q0pdhxh3VEDWcKXl6yTKm1ljjzl9SdKRCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Us/xWB/f";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B84D606A31F
	for <linux-unionfs@vger.kernel.org>; Sun,  6 Dec 2026 12:04:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B84D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Us/xWB/f
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so2688712a12.1
        for <linux-unionfs@vger.kernel.org>; Sun, 06 Dec 2026 04:04:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796558641; cv=none;
        d=google.com; s=arc-20260327;
        b=YJDo9e2WJWLJoSr5ZTS8lCgDO5iWOr2lMAzGWN3FH5njC2D6lwmf1Ccp8KteUvpyqe
         q5L7to2wZOEJpv33VME2rcvIZBkaZ3T7XoF701GtFcMqY5l2HxJmz7ZPrdLcrrCWrEX2
         Z7jtHKrcUrIijlLzSpgqwdJEV3HGzTRGV5UuD2kTT5nrB4mNpjZd3ZmIyoODdsi4D2XU
         yBwkGGZVLArOdFj1StAiMAiGdA7jbU0XBBW23wDVMkRgwKG4OuHbRUZ6N5xohGvsaHt7
         irS17ZTcQAvEP59kRVyQuA/bwa5YjlbRAgxvD5ier9pnbTRZbp5EyPG2oQKveLSpf5VM
         ivqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eMz0wmyASi5GBWuVWjh91ID6BnlDh7X0HfscfwWv2sk=;
        fh=Ka2lL0Y+o0XXXudP+9sFgUUUtIXoN3FMQoQ+aFzpiR0=;
        b=VDkR71Z/WE+YFKtTfRLmrALSUie8iZxrNrzTRFm41YOcHgipIMpaYlrzewuyCPxFzQ
         TAmrB/By0+uOWYeXof8yOXNlNr1DMsAqE373k5LeYKWaZmz3XRGT5nX4t4O4nrBVt6LG
         tabR1RdaaPpM7Ezc1A77W4wmgDFcfVp9ClHTBiHrF0ji7nv/XYtCQLAWyGybPni0s1tN
         ttwY5SLjbFaB4NCcobjyG95dixCsAz55BxG9LQSECWSzBtwtwuq5d/G+9ymF+nnlUmkz
         pLacA3CAESfBthKtaLWpaSmmIVQE8QoFLBYMJ6cmf12T80Pd0KKU/2k8AxOT54ZNHJDd
         P4Mw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796558641; x=1797163441; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eMz0wmyASi5GBWuVWjh91ID6BnlDh7X0HfscfwWv2sk=;
        b=Us/xWB/fuZ+8iDLeuqw1UIJIf9OxkOPJhzeUEhzMr9C5kXRi/X/ZxtKhBain6TarIL
         C+Gn9LnN1338Tq+XIe6qIFGewM7ddLzxS1X5dp6RqsKUCBTtStWdVg8mSIACplZGo5FO
         vCkissDpg9cJr27KYipUOl8Au279WABKn1lJiqoTF90w1pjJnjluafvweB4WSlYG9pAx
         gd2NqEuG7GrXz0j0QX1YvOPKzfJ/vSAiCje8CD50ve2yRFXj98hQ9E/fYTx9d1xzr5qb
         N32A+z3RYHNj5H77EyYrU6+QQ/tD4fcvQw3x3SG8xbuMiIhaa2O0gIBgyimjiB+g6rW7
         cH2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796558641; x=1797163441;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eMz0wmyASi5GBWuVWjh91ID6BnlDh7X0HfscfwWv2sk=;
        b=L6fc/KpoeCNfcV/eabJvombP/nUS7GZFbyVdVbOVyx+db9FNORZQVx1BL1fBsgcB28
         ItXbhN54VZr5CgPXFJ5yBbc1eX+JnzgrxneSX18LiAT+4wIwOQymM9Hdj5P1xxpV+juY
         KmprubyKXSSk+qRgKCy1TfU10H4Qpvbox2v/NJd1f4K+/s6VUzR999S3JQbF6G8dkECm
         jfJZpBmbD4bmm8ZGooVVzk+fgyQtNYP8mJFTJfuuON3sqhC21izbgVFr6J7ud1/7mqQD
         3n3/jiaNVkheYzKHOm/aHulGI0F+ORsS7MxnKiDfZffWuy2V1rqUKocPXsPmhxjR8lR/
         Qjvg==
X-Gm-Message-State: AB4q+uECavTHSx53beU4XD/9R8cRvL8k1qicdHNxn4rwt1ScRlx3xwt2
	eYAKbb9/WFT/Y8wZMXeL+MiEU/sPi5pDqIn4O59Fj+gZ4G7JktzFaQspI7uEw2PWD01uhEw3D7f
	fkOUSaH65S3wRVy/pUx/EyEwKytWZ5lY=
X-Gm-Gg: AZFdTZcrqsoGXKj7NtnZrrGgRj/ZEKuaxX3QAcjIHcdOzFRwrh59W+/gbklf/1QPHsg
	HSyqXXHQBl9y8lX3HF6K1Ze67TZjh+YQn4LgTzW8eqd2ULP45fabLc5OByOJQmOk13pwYDPuDl5
	iNi7zEzeUyBIC2e/xDGI7Hfg9wsmgFXrbJr3Uqca7FNjsENAKEyhYIyzB/89MVTmA26Y3vD5DwS
	Jo5J+ySrAt6n/tK7fidBP71bx8iCoH8JoEh8pWiYrDJ+1wontNmV3rwwEkwwK/5/5kMih5OkTZ9
	JSoScb1ahmkVuOW9WPZyMH4Xfoc/vMlD9Z0yYTkSsQTGRfGCr4A8E/xew5UUoCUHS5RZVXV1zA7
	2cKJtPJAnBXDyVmXkHS8geZr/SnGVBKOxKjUpuwZs9SE/fWKf9PmAkB93z5TmMZ+5X6ZNgw==
X-Received: by 2002:a05:6402:4593:b0:6ba:88b9:71e6 with SMTP id
 4fb4d7f45d1cf-6bcc125cc9bmr3709593a12.14.1796558641032; Sun, 06 Dec 2026
 04:04:01 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CALKwNC8aXi+piJnC_FKdUcF+j_N24Ujq5V=JnsOGmxYFUjtEYA@mail.gmail.com>
In-Reply-To: <CALKwNC8aXi+piJnC_FKdUcF+j_N24Ujq5V=JnsOGmxYFUjtEYA@mail.gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 13:03:49 +0100
X-Gm-Features: Aa3M54o3XzNte1Tvg9b_aXr9_8FNJzrQbEdorKsivBaGXg8Hd7azZ34GWF5Wp2I
Message-ID: <CAOQ4uxjbRWEhnbuhpQ40piyidzq5TFqv=LUzqJw5=ud3RFjHrQ@mail.gmail.com>
Subject: Re: overlayfs: hardlink of a copied-up file gets a second inode in
 userns mounts
To: =?UTF-8?B?44GY44KD44Gj44GP?= <rinkairinne2.28@gmail.com>
Cc: linux-unionfs@vger.kernel.org, Miklos Szeredi <miklos@szeredi.hu>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 6, 2026 at 3:01=E2=80=AFAM =E3=81=98=E3=82=83=E3=81=A3=E3=81=8F=
 <rinkairinne2.28@gmail.com> wrote:
>
> Hi,
>
> On an overlayfs mounted from a user namespace, a hardlink to a file that
> was copied up from a lower layer does not share the overlay inode of the
> original name.  Both names are the same upper inode, but stat(), statx(),
> fstat(), test -ef, find -samefile, inotify watches and the ETXTBSY check
> all treat them as two different files.
>
> I reproduced this on 7.0.0-44-generic (7.0.14 base) on three VMs and on
> 6.18.58.1-microsoft-standard-WSL2.  The relevant code is unchanged in
> v7.4-rc5; the comparison is at the end.
>
> Minimal reproducer, from an unprivileged account (tmpfs works, btrfs or
> ext4 behave the same):
>
>   unshare --user --map-root-user --mount sh -c '
>     d=3D$(mktemp -d)
>     mount -t tmpfs none "$d"
>     mkdir "$d"/l "$d"/u "$d"/w "$d"/m
>     echo AAAA > "$d"/l/f
>     mount -t overlay overlay \
>           -o lowerdir=3D"$d"/l,upperdir=3D"$d"/u,workdir=3D"$d"/w,userxat=
tr "$d"/m
>     ln "$d"/m/f "$d"/m/h        # ln itself triggers the copy up
>     stat -c "%n dev=3D%d ino=3D%i nlink=3D%h" "$d"/m/f "$d"/m/h
>     test "$d"/m/f -ef "$d"/m/h; echo "test -ef rc=3D$?"
>   '
>
> Observed on 7.0.14 and on 6.18.58.1:
>
>   .../m/f dev=3D90 ino=3D6  nlink=3D2
>   .../m/h dev=3D90 ino=3D11 nlink=3D2
>   test -ef rc=3D1
>
>   upper: .../u/f and .../u/h are the same inode (11, nlink=3D2), and the
>   upper f carries user.overlay.origin with a zero-length value.
>
> Expected: the same st_dev/st_ino and test -ef 0, like on a mount made
> from the initial user namespace.
>
> Other measured symptoms, all deterministic:
>
>   - 20/20 copied-up pairs mismatch; 0/20 pure-upper pairs mismatch.
>   - fstat() of descriptors opened through the two names reports different
>     st_ino.
>   - flock() and POSIX fcntl locks do not conflict across the two names.
>     While m/f holds an exclusive flock, m/h acquires one; an ordinary
>     tmpfs hardlink control blocks.  The same for fcntl.lockf() across
>     processes.
>   - inotify: watch on m/f gets wd=3D1, watch on m/h gets wd=3D2.  A write
>     through m/h produces IN_MODIFY only on wd=3D2; the watch on m/f does
>     not see it.
>   - ETXTBSY: with m/f executing, open(m/h, O_WRONLY) succeeds while
>     open(m/f, O_WRONLY) fails with ETXTBSY, although both names are the
>     same upper inode.
>   - du -s counts a 4 MB file as 8192 KB, and du --inodes counts the two
>     names separately.
>   - cp -a and rsync -aH drop the link (f is copied separately, h stays
>     linked to d/h); tar stores f as a regular file and h as a link to d/h=
.
>   - linkat(fd, "", AT_FDCWD, "le", AT_EMPTY_PATH) on an O_PATH fd of the
>     copied-up file reproduces it too.
>   - The same happens with a btrfs lower and a tmpfs upper (cross-fs):
>     m/f ino=3D18945 vs m/h ino=3D9, same upper inode 9, zero-length origi=
n.
>
> Analysis:
>
> In a user namespace ovl_can_decode_fh() returns 0 because
> capable(CAP_DAC_READ_SEARCH) is checked against the initial user
> namespace.  Copy up then stores a "null" origin: ovl_get_origin_fh()
> returns NULL and ovl_set_origin_fh() writes a zero-length origin xattr.
> That is intended; without an index the empty origin is only used to tell
> a copied up inode from a pure upper one.
>
> The problem is the lookup of the new link.  m/f keeps its lower stack, so
> ovl_hash_bylower() is true and ovl_get_inode() keys its overlay inode by
> the lower inode.  m/h has no lower stack (the empty origin cannot be
> decoded), so ovl_hash_bylower() is false and ovl_get_inode() keys a
> second overlay inode by the upper inode.  One upper inode ends up with
> two overlay inodes, and ovl_getattr() reports the lower inode for one and
> the upper inode for the other.
>
> For a mount made from the initial user namespace the origin fh is real,
> the new link's lookup decodes it, gets its lower stack back, and both
> names share one inode.  I verified that the same image gives the
> opposite result on a root-made overlay (/etc/host.conf copied up and
> linked: both names dev=3D42 ino=3D9223372036854776411 nlink=3D2, -ef 0).
>
> Code state, compared with v7.4-rc5 (fe6ff8d5d675):
>
>   - ovl_hash_bylower(), ovl_path_type(), ovl_verify_inode() and
>     ovl_can_decode_fh() are identical.
>   - ovl_get_origin_fh() gained an "index" shortcut in v7.4
>     (!ofs->config.index && !ovl_can_decode_fh()), but in a userns mount
>     index is disabled at mount time (ovl_can_decode_fh() returns 0), so
>     the shortcut does not change the null origin.
>   - ovl_get_inode() and ovl_getattr() differ only in the nlink argument,
>     a casefold assertion, and idmap mapping; the inode key selection and
>     the st_ino choice are unchanged.
>   - None of the 34 ovl commits in 7.3.2..7.3.7 addresses this.
>
> Possible fixes:
>
>   - make ovl_hash_bylower() key by the upper inode when the upper dentry
>     has an origin xattr that cannot be decoded, or
>   - in ovl_lookup(), reuse an existing overlay inode for the upper real
>     inode when the origin is a null fh (ovl_iget5(sb, NULL, upper_inode))=
,
>     or
>   - re-encode the origin fh on ovl_link() so the new name gets its lower
>     stack back.
>
> Any one of them restores the "one upper inode, one overlay inode"
> invariant for the null-origin case.  I am not sure which one fits the
> index and NFS-export rules best, so I would appreciate a hint.
>
> The scripts I used are attached (hldet.py, hlid.py, hlnotify.py,
> hlexec.py, ovl_lock_split.sh).  They run under "unshare --user
> --map-root-user --mount" and need only python3 and util-linux.  A related
> ESTALE after a lower rename of a copied-up directory is in a separate
> mail.

Hi Kohei,

Thanks for the detailed report and analysis.

You are right. The new upper link is found through the upper inode,
but the overlay inode of the copied up file is still hashed by its
lower inode. This is not specific to user namespaces. It happens
whenever the origin cannot be decoded and index is off, for example
with a lower fs that has no export operations.

Unfortunately, none of the suggested fixes works:
- The overlay inode of f is hashed by its lower inode at lookup time,
  before it is copied up, so choosing the hash key at lookup time
  cannot fix this. Not hashing lower-only inodes at all would break
  inotify watches on lower files after dentry eviction.
- Lookup cannot find an inode that is hashed by the lower inode when
  it only knows the upper inode.
- The origin is null because it cannot be decoded, and in a userxattr
  mount it is a user xattr, so it can never be trusted for decoding.

I think the right fix is to rehash the overlay inode by its upper inode
when we copy up with a null origin and no index, so that a later lookup
of another upper name finds the same inode.

Do you want to try writing that patch?

Thanks,
Amir.
