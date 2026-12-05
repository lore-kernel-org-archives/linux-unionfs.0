Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796505283;
	b=DVPfSswMHmT7RxA0du6gtjEZXiTdOJnj5WytNO95dje5YxPdGuGJnwvHCcUZiFMMLDde
	 //ZCiikhy2JygBNQjEpIs/ieDcsBd298/tigfyuzRTNDA6FHH6WG+qEExmzDq/jsVP0xt
	 xnEJIUMtC9WfC/WZsKLptt6JUJ2MnW06Znn9UW3wDir7tGjcZbHoJsnzlkJPer7d60SlX
	 vx+V1Q3izZNWEIh05pl29q70Ucfk94l2GO55lKtusQ9WJBT1nMk87rQs0xRwbomsG8Xoi
	 LYi9GKBxCMbc1q4AAstvlefoo5gA8Thrm9ujGDS4dn2H+yXKH6JcmkCCH6RtmiOUytA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796505283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XNj8i0i4Xn8zTXQKt6Z54FLHHI0HXeuVlEJN/Vua7lg=;
	b=TcpvN9rCXqsbEwSh4Gyo4v5Og6xQNEtxEntILzbKTqG4XpRPADfjhPV0JNoyu9+d+cnj
	 ccBgCpfsurKutzneGROuWrVs5wlUAHxmJWZW3t5KDzooJKj/pwqqPstBalI7dBBvJtZpf
	 a695szHKz85DrJCUCnMh1hDqeybxXrREF4ywot+qcT8Jb6kdHbF4q87n9Xir6rWaDMzje
	 +8l9l6fKrOc0k+n66bcThzfYvw+ew5DRcRkOc1xcZYMdaEppm6eWW/mOAuf/jL/MA9m28
	 DJpzc3jvloJ1/eK34fRIuM4RXK+KqRP2z2568YDvoKwsBZZ5BsHx0b4HlND5ks3P43w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wq9qlez2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D91E606A337
	for <linux-unionfs@vger.kernel.org>; Sat,  5 Dec 2026 21:14:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D91E606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wq9qlez2
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so2668254a12.0
        for <linux-unionfs@vger.kernel.org>; Sat, 05 Dec 2026 13:14:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796505281; cv=none;
        d=google.com; s=arc-20260327;
        b=T6IsAC/spa8LL11ro6CKClrrKIW5bya7X94JnhB6Hs1G3Ox7RAYwuqOGMWDrzXi2AY
         sFscR/wQu1fKYFPL+oo8Oi3OmiTPLOx+yDG1E/4aYPvrBcZ+2TMQd9l6nL9wXHF6I79X
         B74yRGOgCuYFUsnaNzckeKWl8YGZ1t280rD4x2dV7yffZ2HkDfa6hSDe69ocxId/+TZo
         jHnU/TN5gmu3gLIh2i2omGmMmuXSTkWJugwseGSD8YeYYPPKLXXEb4IbmnTS5aSlQXGm
         ITh0ndzS+yf8V6CaSNPEvf+0nqmXdVVyHS2gCVlu2OUbsimivC7SEyDPbc6+mF/Hzuiq
         mQXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XNj8i0i4Xn8zTXQKt6Z54FLHHI0HXeuVlEJN/Vua7lg=;
        fh=uADO6FqbDc6AofeQnHWTVxlob2KtiLDoKOSzWwbjKOw=;
        b=k87YSvNmD3IPlu3Jac7xEPUpFIt6HAoZFyGyK2IKKjvtq60MvcaJgTmU8LCRpdJR1u
         06RpJvUBMFCUPYIY3l8Rxc+vWGljsX2dKk4fuU+X2IKtx3V9lWbYXNjB4+Vv2CjAQVe/
         iredmxEZhrr+FcR9gfmJr7RGLOTw6e5t9dv719TvSKNonBfuQe4Cl5uAJJxrxJVN9gaX
         sv21N+JI0kclKSn+4KCCMaTMPOmrdmz03jdfob4VOZy7T8ESbu/v7JbageXvlh9Yx3f5
         5h40EW1yZFmGPfhvmN+Kuuk08bEjSauLLEecTTJnu9M5CPM7iwYhA147RFJb5iC1v5dh
         Z2Fw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796505281; x=1797110081; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XNj8i0i4Xn8zTXQKt6Z54FLHHI0HXeuVlEJN/Vua7lg=;
        b=wq9qlez27K8c8fSkVefQIMfBYtnxNwhB/2WDpE7/Ng2B40RZBGZjd26EaepdnBcWTs
         RCXuL4TJ6UrdGVVhFQQCWqmST5jG2su7Nb10PpGLcT5rzS8vcuYLLaQ00eTC9VJ4uzW5
         PbNYhdWJLvXrhgvESLdPI0LwIl+jFhUKWKeunHmZPuQeJG9s2vCynIzHOzmkMNcAmY6K
         qCiJYCyY+iALzHuyyC8ig+k/8wUCs8Jv27zjUS9UzY40oz30LS/f7pBdh7wpfd53eMag
         Db02qjZimpIP41TpwIdNlqexcwOMw01qVdiMcqR1a/cF9wFw6cL3RF0byE9HjY/8Q13Q
         UFqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796505281; x=1797110081;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XNj8i0i4Xn8zTXQKt6Z54FLHHI0HXeuVlEJN/Vua7lg=;
        b=gSCOv/CLhckT/5h1kF9yN4Wae/Ho6tbzxMJk4exFF7GlJrzs5RUu50exVI2maPPIhC
         sqoKR/O8AjHqujTwgH8hP4hG4v6yOnigXJpCnkezHHnfyGFHraqzmdkBb2incAkj8VPV
         LMQlny5zO6iQDSlFEOIBzJDTkvztLgzF5Y5hp0R3DIfDnHyis4Eje37ICYC9kakYE3qs
         hhRsviEi2lOtn64sVAkKuPkbQLANs0Z5Pmz/sEFZs+537YeBklHcJ7WTCQtGCgqcCqMx
         XJh0p6orv2cZTn5fzOb+lkBPRvzv2cjVC2WDlshnDgmW/kFZwvVvfRRH0MEjfSmZLsHA
         WMug==
X-Forwarded-Encrypted: i=1; AL+hErHclFi1XR5TZPncp7sc7RLxqsNM3BQ6yttijxAmXG620CAQCSVsojkSlQs4i4HPwxFSHWpYNuOSaPbO04ag@vger.kernel.org
X-Gm-Message-State: AB4q+uEzGsgQf4aQucs9T2Gpgm1JOHlqQqDhgELvRKEANUbWiYl4Bk88
	quZpjHiy2MqdV1wX49pVkP9b1+0WhYHsFRI9sMxIo71JrV/MjfKy4BOvxtPXQBA5gsh/tQtvIdg
	K+5Jk8fq3hMS4Y3NhlxJ8QYNtYOmHZgQ=
X-Gm-Gg: AZFdTZeSJvj8bYmGUxFp5w8yk9KImY5khLDjbxWQb4qv+x7E40ny63dKgowYcToO1EN
	hiPOrBrheuALBKA0C68moYneZ6eyj1ra/iTOxUnnRuQqvUhAslWtZTikd5aHH/ZMIFn9Oo3SVZw
	Yib41gX8FokXJkV7Al5gwurkxN+oUtCX1BwbvR7fNFWj/7RVPE6lFhz4gZ+8ke/4GNcwTmTFkXy
	Hl5m7GgkRZTl9sN3cvfDeZrZT9JSejzbtmwdQjmZfeB/eGKxA2URjOcXDCezvPo7vnEci37JOPu
	o7BWAK6VUgIUHh9vwdSiGfWMm6qZibcNJoS+LdIdX9zYHA+O0QBKc8NfRH3XJL1CGecSm5XEWvk
	bPHB6mOL1eiRw9/B5Q3sDgaZ3IGBdBNrsKaT2CiagX1MRidxIaa4F0/vnBHMVl80em2r9GA==
X-Received: by 2002:a05:6402:4445:b0:6b8:8706:8e91 with SMTP id
 4fb4d7f45d1cf-6bcc125d385mr3629923a12.12.1796505280866; Sat, 05 Dec 2026
 13:14:40 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-13-koray.fra@gmail.com>
In-Reply-To: <20261205142411.164484-13-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 22:14:28 +0100
X-Gm-Features: Aa3M54pNGVRXgsfGqlQQBN02EOg0vfhsnYdyE0tGJyjb9jK61l5c2zysIiD3hzc
Message-ID: <CAOQ4uxjtk4co38fiRQY_7TQ2vJwUgGHA4xsrLtaoQ6Orr0+cgA@mail.gmail.com>
Subject: Re: [PATCH v5 12/12] docs: add fileattr API documentation
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> Add documentation for the fileattr API.
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  Documentation/filesystems/fileattr.rst | 465 +++++++++++++++++++++++++
>  Documentation/filesystems/index.rst    |   1 +
>  Documentation/filesystems/vfs.rst      |  19 +-
>  3 files changed, 477 insertions(+), 8 deletions(-)
>  create mode 100644 Documentation/filesystems/fileattr.rst
>
> diff --git a/Documentation/filesystems/fileattr.rst b/Documentation/files=
ystems/fileattr.rst
> new file mode 100644
> index 000000000000..dc52edee0ecf
> --- /dev/null
> +++ b/Documentation/filesystems/fileattr.rst
> @@ -0,0 +1,465 @@
> +.. SPDX-License-Identifier: GPL-2.0
> +
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +Fileattr API
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +Overview
> +=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +The fileattr API provides a modern way to query and modify file attribut=
es and
> +it should be used instead of the older ``FS_IOC_[GS]ETFLAGS``
> +(:manpage:`fs_ioc_getflags(2const)` / :manpage:`fs_ioc_setflags(2const)`=
) and
> +``FS_IOC_FS[GS]ETXATTR`` (:manpage:`ioctl_xfs_fsgetxattr(2)` /
> +:manpage:`ioctl_xfs_fssetxattr(2)`) ioctls.
> +
> +The "file attributes" that this document refers to are an overlap of the=
 ones
> +reported by :manpage:`statx(2)` in its ``stx_attributes`` field (e.g. im=
mutable
> +or append-only). Not to be confused with "Extended attributes", which ar=
e
> +the ones managed by :manpage:`getxattr(2)` and :manpage:`setxattr(2)`.
> +
> +.. note::
> +    For usage by userspace, see :manpage:`file_getattr(2)`,
> +    :manpage:`file_setattr(2)` and :manpage:`file_attr(2type)`.
> +
> +Userspace API Summary
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +struct file_attr is versioned by size:
> +
> +- ``VER0``: The base structure, equivalent to struct fsxattr.
> +- ``VER1``: Adds the ``fa_xflags_rw_mask`` and ``fa_xflags_ro_mask`` fie=
lds,
> +  see :ref:`Masks <masks>` for more details.
> +
> +.. kernel-doc:: include/uapi/linux/fs.h
> +   :identifiers: file_attr
> +
> +.. _fileattr_flags:
> +
> +Flag Reference
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +This is the full list of currently implemented ``FS_XFLAG_*`` and ``FS_*=
_FL``
> +flags.
> +
> +.. note::
> +   Each ``FLAG`` name in the Flag column corresponds to a ``FS_XFLAG_FLA=
G``
> +   and/or ``FS_FLAG_FL`` macro in ``include/uapi/linux/fs.h``.
> +
> +   The ``Flag`` and ``XFlag`` columns show how each flag can be handled,
> +   respectively, through ``FS_IOC_[GS]ETFLAGS`` and
> +   ``FS_IOC_FS[GS]ETXATTR``/``file_[gs]etattr()``:
> +
> +   - ``RW``: Read-write.
> +   - ``RW/M``: Read-write only with :ref:`masks <masks>`.
> +   - ``RO``: Read-only.
> +   - ``-``: Not supported by that API.
> +
> +   Filesystem support may still vary.
> +
> ++-----------------------+-----------+------+----------------------------=
----------------------+
> +| Flag                  | XFlag     | Flag | Description and Constraints=
                      |

Flag |....| Flag |

That's weird. Maybe | Attribute | ....

Also I wanted to say last time and forgot - might be good to add a Value co=
lumn
where fsx_projid and friends are documented (?)

Either way feel free to add

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

Thanks,
Amir.

> ++=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D+=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D+=3D=3D=3D=3D=3D=3D+=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D+
> +| ``IMMUTABLE``         | RW        | RW   | Inode cannot be modified. R=
equires               |
> +|                       |           |      | ``CAP_LINUX_IMMUTABLE``.   =
                      |
> ++-----------------------+-----------+------+----------------------------=
----------------------+
> +| ``APPEND``            | RW        | RW   | All writes append only. Req=
uires                 |
> +|                       |           |      | ``CAP_LINUX_IMMUTABLE``.   =
                      |
> ++-----------------------+-----------+------+----------------------------=
----------------------+
> +| ``SYNC``              | RW        | RW   | File writes are synchronous=
.                     |
> ++-----------------------+-----------+------+----------------------------=
----------------------+
> +| ``NOATIME``           | RW        | RW   | Do not update inode access =
time (atime).         |
> ++-----------------------+-----------+------+----------------------------=
----------------------+
> +| ``NODUMP``            | RW        | RW   | Exclude file from dump/back=
up utilities.         |
> ++-----------------------+-----------+------+----------------------------=
----------------------+
> +| ``DAX``               | RW        | RW   | Direct Access (DAX) I/O (re=
gular files and       |
> +|                       |           |      | directories only); mutually=
 exclusive with       |
> +|                       |           |      | ``FS_XFLAG_VERITY``.       =
                      |
> ++-----------------------+-----------+------+----------------------------=
----------------------+
> +| ``VERITY``            | RO        | RO   | fs-verity enabled, read-onl=
y (set via verity     |
> +|                       |           |      | ioctl).                    =
                      |
> ++-----------------------+-----------+------+----------------------------=
----------------------+
> +| ``CASEFOLD``          | RO        | RW   | Case-insensitive lookups.  =
                      |
> ++-----------------------+-----------+------+----------------------------=
----------------------+
> +| ``COMPR``             | RO        | RW   | Compressed file flag.      =
                      |
> ++-----------------------+-----------+------+----------------------------=
----------------------+
> +| ``ENCRYPT``           | RO        | RO   | Encrypted file flag (fscryp=
t). Read-only.        |
> ++-----------------------+-----------+------+----------------------------=
----------------------+
> +| ``PROJINHERIT``       | RW        | RW   | Inherit project ID on newly=
 created files        |
> +|                       |           |      | (directories only).        =
                      |
> +|                       |           |      | Updates require ``init_user=
_ns``.                |
> ++-----------------------+-----------+------+----------------------------=
----------------------+
> +| ``PROJID``            | RW/M [#r]_| \-   | Project ID value flag (``VE=
R1``).                |
> +|                       |           |      | Updates require ``init_user=
_ns``.                |
> ++-----------------------+-----------+------+----------------------------=
----------------------+
> +| ``REALTIME``          | RW        | \-   | Realtime volume storage (XF=
S).                   |
> ++-----------------------+-----------+------+----------------------------=
----------------------+
> +| ``PREALLOC``          | RO        | \-   | File has preallocated exten=
ts (XFS).             |
> ++-----------------------+-----------+------+----------------------------=
----------------------+
> +| ``RTINHERIT``         | RW        | \-   | Inherit realtime bit on new=
ly created files      |
> +|                       |           |      | (directories only; XFS).   =
                      |
> ++-----------------------+-----------+------+----------------------------=
----------------------+
> +| ``NOSYMLINKS``        | RW        | \-   | Disallow creation of symlin=
ks (directories       |
> +|                       |           |      | only; XFS).                =
                      |
> ++-----------------------+-----------+------+----------------------------=
----------------------+
> +| ``EXTSIZE``           | RW        | \-   | Extent size allocator hint =
(regular files only;  |
> +|                       |           |      | XFS).                      =
                      |
> ++-----------------------+-----------+------+----------------------------=
----------------------+
> +| ``EXTSZINHERIT``      | RW        | \-   | Inherit extent size allocat=
or hint               |
> +|                       |           |      | (directories only; XFS).   =
                      |
> ++-----------------------+-----------+------+----------------------------=
----------------------+
> +| ``NODEFRAG``          | RW        | \-   | Disable filesystem defragme=
ntation for file      |
> +|                       |           |      | (XFS).                     =
                      |
> ++-----------------------+-----------+------+----------------------------=
----------------------+
> +| ``FILESTREAM``        | RW        | \-   | Enable filestream allocator=
 (directories only;   |
> +|                       |           |      | XFS).                      =
                      |
> ++-----------------------+-----------+------+----------------------------=
----------------------+
> +| ``COWEXTSIZE``        | RW        | \-   | Copy-on-Write extent size a=
llocator hint         |
> +|                       |           |      | (regular files and director=
ies only; XFS).       |
> ++-----------------------+-----------+------+----------------------------=
----------------------+
> +| ``CASENONPRESERVING`` | RO        | \-   | Case not preserved in direc=
tory lookups.         |
> ++-----------------------+-----------+------+----------------------------=
----------------------+
> +| ``HASATTR``           | RO        | \-   | Inode has extended attribut=
es (XFS).             |
> ++-----------------------+-----------+------+----------------------------=
----------------------+
> +| ``SECRM``             | \-        | RW   | Secure deletion.           =
                      |
> ++-----------------------+-----------+------+----------------------------=
----------------------+
> +| ``UNRM``              | \-        | RW   | Undelete.                  =
                      |
> ++-----------------------+-----------+------+----------------------------=
----------------------+
> +| ``DIRTY``             | \-        | RO   | Dirty (reserved for compres=
sion).                |
> ++-----------------------+-----------+------+----------------------------=
----------------------+
> +| ``COMPRBLK``          | \-        | RO   | One or more compressed clus=
ters.                 |
> ++-----------------------+-----------+------+----------------------------=
----------------------+
> +| ``NOCOMP``            | \-        | RW   | Don't compress.            =
                      |
> ++-----------------------+-----------+------+----------------------------=
----------------------+
> +| ``BTREE`` /           | \-        | RO   | Btree format / hash-indexed=
 directory.           |
> +| ``INDEX``             |           |      |                            =
                      |
> ++-----------------------+-----------+------+----------------------------=
----------------------+
> +| ``IMAGIC``            | \-        | RO   | AFS directory.             =
                      |
> ++-----------------------+-----------+------+----------------------------=
----------------------+
> +| ``JOURNAL_DATA``      | \-        | RW   | Journaled file data.       =
                      |
> ++-----------------------+-----------+------+----------------------------=
----------------------+
> +| ``NOTAIL``            | \-        | RW   | File tail should not be mer=
ged.                  |
> ++-----------------------+-----------+------+----------------------------=
----------------------+
> +| ``DIRSYNC``           | \-        | RW   | Dirsync behaviour (director=
ies only).            |
> ++-----------------------+-----------+------+----------------------------=
----------------------+
> +| ``TOPDIR``            | \-        | RW   | Top of directory hierarchie=
s.                    |
> ++-----------------------+-----------+------+----------------------------=
----------------------+
> +| ``HUGE_FILE``         | \-        | RO   | File size/blocks use huge-f=
ile accounting        |
> +|                       |           |      | (ext4).                    =
                      |
> ++-----------------------+-----------+------+----------------------------=
----------------------+
> +| ``EXTENT``            | \-        | RO   | Inode uses extents (ext4). =
                      |
> ++-----------------------+-----------+------+----------------------------=
----------------------+
> +| ``EA_INODE``          | \-        | RO   | Inode used for large EA (ex=
t4).                  |
> ++-----------------------+-----------+------+----------------------------=
----------------------+
> +| ``NOCOW``             | \-        | RW   | Do not CoW file.           =
                      |
> ++-----------------------+-----------+------+----------------------------=
----------------------+
> +| ``INLINE_DATA``       | \-        | RO   | File data is stored inline =
in the inode.         |
> ++-----------------------+-----------+------+----------------------------=
----------------------+
> +
> +.. [#r] The project ID can also be changed with ``FS_IOC_FS[GS]ETXATTR``=
 (or
> +   ``file_[gs]etattr()`` without masks), by passing a modified ``fsx_pro=
jid``
> +   directly, because ``FS_XFLAG_PROJID`` was added in ``VER1``, while th=
e
> +   ``fsx_projid`` field was available before that.
> +
> +.. _masks:
> +
> +Masks
> +=3D=3D=3D=3D=3D
> +
> +In ``VER1``, the fileattr API introduced the ``fa_xflags_rw_mask`` and
> +``fa_xflags_ro_mask`` fields, to enable its usage without needing a
> +Read-Modify-Write cycle like ``FS_IOC_SETFLAGS`` and ``FS_IOC_FSSETXATTR=
``
> +require.
> +
> +To use this feature ``AT_FILEATTR_MASKS`` needs to be set in the ``at_fl=
ags``
> +argument of file_getattr() / file_setattr(), otherwise the normal behavi=
our is kept.
> +
> +.. note::
> +   For filesystems that don't support masks (and for userspace without
> +   ``AT_FILEATTR_MASKS``), conversion between the two formats on set is =
handled
> +   by the VFS as described :ref:`below <conversion>`.
> +
> +On file_getattr()
> +-----------------
> +
> +- If the filesystem supports mask reporting, file_getattr() populates
> +  ``fa_xflags_rw_mask`` with all xflags it supports modifying on this in=
ode,
> +  and ``fa_xflags_ro_mask`` with all read-only xflags it supports report=
ing.
> +- If the filesystem does not support masks, file_getattr() sets to ``0``
> +  both ``fa_xflags_rw_mask`` and ``fa_xflags_ro_mask``.
> +
> +.. caution::
> +
> +   Passing the result of file_getattr() directly into file_setattr()
> +   like this (e.g. in backup/sync workloads)::
> +
> +       file_getattr(file1, &fa, ..., AT_FILEATTR_MASKS);
> +       file_setattr(file2, &fa, ..., AT_FILEATTR_MASKS);
> +
> +   is a change of behaviour compared to the unmasked APIs, where unsuppo=
rted
> +   flags were often silently dropped:
> +
> +   - on filesystems without mask support, file_getattr() returns
> +     ``fa_xflags_rw_mask =3D 0``, causing file_setattr() to fail with
> +     ``-EINVAL``;
> +   - on filesystems with mask support, file_getattr() returns all suppor=
ted
> +     writable xflags in ``fa_xflags_rw_mask``, so file_setattr() tries t=
o set
> +     all of them on ``file2`` and fails with ``-EOPNOTSUPP`` if ``file2`=
`
> +     doesn't support all of them, instead of silently dropping them.
> +
> +   With masks, the program can inspect ``file2``'s masks first and decid=
e how
> +   to handle unsupported flags.
> +
> +On file_setattr()
> +-----------------
> +
> +- Userspace populates ``fa_xflags_rw_mask`` with the xflags it wishes to
> +  change. If ``fa_xflags_rw_mask`` is ``0``, the request fails with
> +  ``-EINVAL``.
> +- Any valid flag outside ``fa_xflags_rw_mask`` is ignored and left unmod=
ified.
> +- For boolean attributes:
> +
> +  - Setting the xflag bit in both ``fa_xflags_rw_mask`` and ``fa_xflags`=
`
> +    enables the feature.
> +  - Setting the xflag bit in ``fa_xflags_rw_mask`` and clearing the bit =
in
> +    ``fa_xflags`` disables the feature.
> +
> +- For value attributes (like ``FS_XFLAG_PROJID`` and ``FS_XFLAG_COWEXTSI=
ZE``):
> +
> +  - Setting the flag bit in both ``fa_xflags_rw_mask`` and ``fa_xflags``=
 sets
> +    the attribute, taking the value from the corresponding field in the =
struct.
> +  - Setting the flag bit in ``fa_xflags_rw_mask``, clearing the bit in
> +    ``fa_xflags`` and setting the field value to ``0`` unsets/clears the
> +    attribute. If instead the field value is left non-zero, the request =
fails
> +    with ``-EINVAL``.
> +
> +- Validation:
> +
> +  - If the filesystem supports masks, requesting modification of any fla=
g not
> +    advertised in the filesystem's writable mask fails with ``-EOPNOTSUP=
P``.
> +  - If the filesystem does not support masks, requesting modification of=
 any
> +    flag outside ``FSX_FSXATTR_SET_MASK`` fails with ``-EOPNOTSUPP``.
> +
> +Usage Examples
> +--------------
> +
> +See :manpage:`file_setattr(2)` for examples.
> +
> +Behaviour without ``AT_FILEATTR_MASKS``
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +When not using ``AT_FILEATTR_MASKS``, file_getattr() and file_setattr() =
behave
> +in the same way as ``FS_IOC_FSGETXATTR`` and ``FS_IOC_FSSETXATTR``
> +respectively.
> +
> +In-Kernel Filesystem Interface
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D
> +
> +Filesystem Operations
> +---------------------
> +
> +Filesystems wanting to implement this API, need to set the ``fileattr_ge=
t`` and
> +``fileattr_set`` functions in ``struct inode_operations``:
> +
> +.. code-block:: c
> +
> +    struct inode_operations {
> +        ...
> +        int (*fileattr_get)(struct dentry *dentry, struct file_kattr *fa=
);
> +        int (*fileattr_set)(const struct mnt_idmap *idmap, struct dentry=
 *dentry,
> +                            struct file_kattr *fa);
> +        ...
> +    };
> +
> +Internal Structure: struct file_kattr
> +-------------------------------------
> +
> +Defined in ``<linux/fileattr.h>``:
> +
> +.. code-block:: c
> +
> +    struct file_kattr {
> +        u32  flags;              /* FS_*_FL legacy flags */
> +        u32  fsx_xflags;         /* FS_XFLAG_* modern flags */
> +        u32  fsx_xflags_rw_mask; /* Supported writable flags (get) / fla=
gs to set (set) */
> +        u32  fsx_xflags_ro_mask; /* Supported read-only flags (get) */
> +        u32  fsx_extsize;        /* Extent size hint */
> +        u32  fsx_nextents;       /* Extent count */
> +        u32  fsx_projid;         /* Project ID */
> +        u32  fsx_cowextsize;     /* CoW extent size hint */
> +        bool flags_valid:1;      /* Legacy flags valid */
> +        bool fsx_valid:1;        /* Modern xflags valid */
> +        bool has_masks:1;        /* Struct has valid masks */
> +        bool use_masks:1;        /* In-kernel callers need to set this t=
o use masks (set) */
> +        bool get_only_masks:1;   /* Transitional: fs supports ro_mask on=
 get, but wants an unmasked request on set */
> +    };
> +
> +Fields of struct file_kattr have the same semantics as their user-facing
> +counterparts in struct file_attr above.
> +In addition, struct file_kattr has:
> +
> +``flags``
> +    Bit mask of the ``FS_*_FL`` flags, used by ``FS_IOC_GETFLAGS`` and `=
`FS_IOC_SETFLAGS``.
> +
> +``flags_valid`` / ``fsx_valid``
> +    - get: hints from the caller indicating which attributes it intends
> +      to read, both may be ``true``.
> +    - set: indicates which attributes were filled by the caller (``flags=
`` vs.
> +      ``fsx_xflags``/``fsx_*``).  Syscalls/ioctls only set one, in-kerne=
l
> +      callers reusing the result of a ``->fileattr_get()`` may pass both=
.
> +      Masked requests always have ``fsx_valid =3D true`` and
> +      ``flags_valid =3D false``.
> +
> +``has_masks``
> +    Indicates whether ``fsx_xflags_rw_mask`` and ``fsx_xflags_ro_mask`` =
contain
> +    valid masks.
> +
> +``use_masks``
> +    Indicates whether the set request uses mask semantics (the in-kernel
> +    equivalent of ``AT_FILEATTR_MASKS``).
> +
> +``get_only_masks``
> +    Transitional flag indicating that the filesystem supports
> +    ``fsx_xflags_ro_mask`` on get, but still expects unmasked input in
> +    ``->fileattr_set()``.  If a filesystem wants to accept masks on set =
it
> +    **must** make sure all of its writable ``FS_*_FL`` flags have
> +    ``FS_XFLAG_*`` counterparts, otherwise ``FS_IOC_SETFLAGS`` will fail=
 when
> +    setting a flag without an xflag counterpart.
> +
> +Filesystem Contract for Masks
> +-----------------------------
> +
> +When a filesystem accepts masks on ``->fileattr_set()``:
> +
> +- ``fsx_xflags_rw_mask`` is validated by the VFS against the ``rw_mask``
> +  returned by ``->fileattr_get()``, and ``fsx_xflags`` is clamped to onl=
y
> +  contain bits within ``fsx_xflags_rw_mask``.
> +- For ``AT_FILEATTR_MASKS`` calls, ``fsx_*`` value fields are ``0`` unle=
ss
> +  enabled in ``fsx_xflags``; for unmasked calls converted by
> +  fileattr_set_to_masks(), unchanged ``fsx_*`` fields are preserved (exc=
ept for
> +  ``FS_IOC_SETFLAGS``, where they remain ``0``, but in that case they al=
so
> +  won't be in ``fsx_xflags_rw_mask``).
> +- After validation and (if necessary) conversion, the VFS passes the res=
ulting
> +  struct file_kattr to ``->fileattr_set()`` with ``has_masks =3D true``,
> +  ``fsx_valid =3D true``, and ``flags_valid =3D false``.
> +- The filesystem should validate the request with fileattr_fsx_masks_ok(=
)
> +  and must modify **only** the attributes selected in ``fsx_xflags_rw_ma=
sk``.
> +
> +VFS Helpers
> +-----------
> +
> +When implementing ``->fileattr_get()``, filesystems can populate struct
> +file_kattr using either fileattr_fill_xflags() or fileattr_fill_flags():=
:
> +
> +    void fileattr_fill_xflags(struct file_kattr *fa, u32 xflags);
> +
> +    void fileattr_fill_flags(struct file_kattr *fa, u32 flags);
> +
> +This way filesystems can handle flags internally either as ``FS_*_FL`` f=
lags or
> +``FS_XFLAG_*`` xflags and let VFS translate the common ones (defined in
> +``FS_COMMON_FL`` / ``FSX_COMMON``).
> +
> +New and mask-aware drivers should use fileattr_fill_xflags() and set
> +``fa->has_masks =3D true`` along with their supported masks, while
> +``FS_*_FL``-only drivers use fileattr_fill_flags().
> +
> +Drivers that only support ``FS_*_FL`` flags can check for unsupported
> +xflags in ``->fileattr_set()`` using fileattr_has_fsx(). Drivers using
> +``FS_XFLAG_*`` can validate supported xflags and values with
> +fileattr_fsx_ok() or against allowed masks with fileattr_fsx_masks_ok():=
:
> +
> +    bool fileattr_has_fsx(const struct file_kattr *fa);
> +
> +    bool fileattr_fsx_ok(const struct file_kattr *fa, const u32 supporte=
d);
> +
> +    bool fileattr_fsx_masks_ok(const struct file_kattr *fa,
> +                               const u32 allowed_rw,
> +                               const u32 allowed_ro);
> +
> +See :ref:`Flag Reference <fileattr_flags>` for the ``FS_*_FL`` to
> +``FS_XFLAG_*`` translation mapping.
> +
> +.. _conversion:
> +
> +VFS Conversion Helpers
> +----------------------
> +
> +With fileattr_set_convert(), the VFS bridges differing caller and driver
> +capabilities automatically using the inode's current attributes retrieve=
d via
> +vfs_fileattr_get():
> +
> +- fileattr_set_to_masks(): Converts non-masked requests (``FS_IOC_SETFLA=
GS``,
> +  ``FS_IOC_FSSETXATTR``, file_setattr() without ``AT_FILEATTR_MASKS``, o=
r
> +  in-kernel callers with ``use_masks =3D false``) to a masked request wh=
en
> +  targeting a filesystem that accepts masks on set.
> +- fileattr_set_from_masks(): Converts masked requests (file_setattr() wi=
th
> +  ``AT_FILEATTR_MASKS``) to unmasked format when targeting a
> +  filesystem that doesn't accept masks on set.
> +- flags_to_xflags() / xflags_to_flags(): Convert between ``FS_XFLAG_*`` =
xflags
> +  and ``FS_*_FL`` flags.
> +
> +Adding New Flags
> +----------------
> +
> +When adding new xflags or value attributes:
> +
> +- New flags should target the ``VER1+`` syscall API (``FSX_FILEATTR_MASK=
``)
> +  only, keeping ``FSX_FSXATTR_MASK`` and ``FSX_RDONLY_MASK`` frozen exce=
pt
> +  when exposing xflag counterparts for existing ``FS_*_FL`` flags.
> +- When adding a ``FS_XFLAG_*`` counterpart to a ``FS_*_FL`` flag, add it=
 to
> +  ``FSX_COMMON`` / ``FS_COMMON_FL`` only if it has the same read-only /
> +  read-write behaviour across both ``FS_IOC_SETFLAGS`` and the xflags AP=
Is
> +  [#excomm]_, add the counterpart to the :ref:`table above <fileattr_fla=
gs>`
> +  and move the line up so it's grouped with the other flags with counter=
parts.
> +- Filesystems that only want to report new read-only flags on get withou=
t
> +  converting ``->fileattr_set()`` to masks have to change their
> +  ``->fileattr_get()`` so that it:
> +
> +  - sets ``has_masks =3D true``,
> +  - sets ``get_only_masks =3D true``,
> +  - sets the xflag bit(s) they want to report as read-only in
> +    ``fsx_xflags_ro_mask``.
> +
> +.. [#excomm] For example ``FS_XFLAG_CASEFOLD`` and ``FS_XFLAG_COMPR``, w=
hich
> +   are writable via ``FS_IOC_SETFLAGS`` but read-only in xflags, must no=
t be
> +   added to ``FSX_COMMON``.
> +
> +Mask-Aware Driver Example
> +-------------------------
> +
> +An example of a filesystem that supports masks can be found in ``fs/ntfs=
/file.c``.
> +
> +Locking
> +-------
> +
> +- vfs_fileattr_set() takes inode_lock(), so no external locking is requi=
red.
> +
> +Permissions
> +-----------
> +
> +- Inode ownership or ``CAP_FOWNER`` in the owning user namespace is requ=
ired.
> +- Modifying ``FS_XFLAG_IMMUTABLE`` or ``FS_XFLAG_APPEND`` requires
> +  ``CAP_LINUX_IMMUTABLE`` in the initial user namespace.
> +- Modifying ``FS_XFLAG_PROJID`` (when ``fsx_projid`` changes) or
> +  ``FS_XFLAG_PROJINHERIT`` requires the caller to reside in the initial =
user
> +  namespace.
> +
> +Error Codes
> +=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> +
> +``-EINVAL``
> +    Invalid structure size, ``AT_FILEATTR_MASKS`` passed with non-mask s=
truct,
> +    ``AT_FILEATTR_MASKS`` passed to file_setattr() with ``fa_xflags_rw_m=
ask =3D 0``,
> +    non-zero masks passed to file_setattr() without ``AT_FILEATTR_MASKS`=
`,
> +    unknown flags in ``at_flags``, unknown bits in ``fa_xflags`` or
> +    ``fa_xflags_rw_mask``, invalid inode type for the specified xflags,
> +    incompatible attribute combinations (e.g. DAX on fs-verity), invalid
> +    project ID or changing ``FS_XFLAG_PROJID`` / ``FS_XFLAG_PROJINHERIT`=
`
> +    outside the host namespace, specifying xflags added in or after ``VE=
R1``
> +    without ``AT_FILEATTR_MASKS``, or clearing a value attribute with a
> +    non-zero field value.
> +
> +``-EOPNOTSUPP``
> +    The filesystem does not implement ``fileattr`` operations for this i=
node,
> +    or userspace requested modification of an attribute not writable by =
the
> +    filesystem.
> diff --git a/Documentation/filesystems/index.rst b/Documentation/filesyst=
ems/index.rst
> index a556084c8858..71a1ae852e5b 100644
> --- a/Documentation/filesystems/index.rst
> +++ b/Documentation/filesystems/index.rst
> @@ -28,6 +28,7 @@ algorithms work.
>     dnotify
>     fiemap
>     files
> +   fileattr
>     locks
>     mmap_prepare
>     multigrain-ts
> diff --git a/Documentation/filesystems/vfs.rst b/Documentation/filesystem=
s/vfs.rst
> index 9ab182dbbd73..01fddb2dacf3 100644
> --- a/Documentation/filesystems/vfs.rst
> +++ b/Documentation/filesystems/vfs.rst
> @@ -621,16 +621,19 @@ otherwise noted.
>         the end.
>
>  ``fileattr_get``
> -       called on ioctl(FS_IOC_GETFLAGS) and ioctl(FS_IOC_FSGETXATTR) to
> -       retrieve miscellaneous file flags and attributes.  Also called
> -       before the relevant SET operation to check what is being changed
> -       (in this case with i_rwsem locked exclusive).  If unset, then
> -       fall back to f_op->ioctl().
> +       called on ioctl(FS_IOC_GETFLAGS), ioctl(FS_IOC_FSGETXATTR) and
> +       file_getattr(2) to retrieve miscellaneous file flags and attribut=
es
> +       (see Documentation/filesystems/fileattr.rst).  Also called before=
 the
> +       relevant SET operation to check what is being changed (in this ca=
se
> +       with i_rwsem locked exclusive).  If unset, then fall back to
> +       f_op->ioctl().
>
>  ``fileattr_set``
> -       called on ioctl(FS_IOC_SETFLAGS) and ioctl(FS_IOC_FSSETXATTR) to
> -       change miscellaneous file flags and attributes.  Callers hold
> -       i_rwsem exclusive.  If unset, then fall back to f_op->ioctl().
> +       called on ioctl(FS_IOC_SETFLAGS), ioctl(FS_IOC_FSSETXATTR) and
> +       file_setattr(2) to change miscellaneous file flags and attributes=
 (see
> +       Documentation/filesystems/fileattr.rst).  Callers hold i_rwsem
> +       exclusive.  If unset, then fall back to f_op->ioctl().
> +
>  ``get_offset_ctx``
>         called to get the offset context for a directory inode. A
>          filesystem must define this operation to use
> --
> 2.56.1.dirty
>
