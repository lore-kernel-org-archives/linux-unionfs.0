Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797782115;
	b=DkHusp+FnQhGldzRbvL43bbFOojEI/LjzRjm8X2gEfLlIT4qLlWVGjxOKk7TqPid73V1
	 Rym7M508G7n0xarKoQx654SgPwAAoDNLR6norkcIulw3KKaWsTQQyEob3MWDkIpBO69Xh
	 BZVZBZDMWn+MqgASA1h0dmWiZXkiWERYXqvdp8aLk2rzYsfUBpQwCoKxZBmC78gTbNHgK
	 vjESQeHLfK6RkxWeAeXh4ouknnP8EPet7TLTNwGPGE7biy23rswW9WwFdrD19rbjmSb38
	 fDILRNKGD0e4LH/Kuj2Lc8KWLZkhurEcxhkvyzRyyUuYGWnvciA6Ceh3YP02MWFk3Xw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sqGJyBLNZsO2Zd448NAKcl/YRY3QrKUXBKQ9Bc4+Gk4=;
	b=MZo0zt9ibV1c/onXFgS6VGmgKmR033iPpDNxVV5iymPHcaeUTAagFug1QKC4SIXrQdva
	 4nbBBnhy3zla8Re830thdWrknbICu8+EDYhUblKOXvSblu+nBmZzerpIU//dgWWJlMOjx
	 iGB6kyDl1NvN1V3rKUlo2mL01zBFGxQ64eGtOYAk0cVyiJYYhMbXlZTePwEpLHEp+A6Ra
	 9ZdwJ8PsZzMGE9ZuQpPMpinUrHxrHlJuFxHBBp4rk2mGsT1ZZiRFAtdwptcTFZogCQE7J
	 3OaHeNDxVg/RFUA4ojyjhHjqoK1GiyQLzKxVk3K7KyMpit2F4fuQeTNZA+tUEKoVZKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bBZo2k/w";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AFE3606A332
	for <linux-unionfs@vger.kernel.org>; Sun, 20 Dec 2026 15:55:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AFE3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bBZo2k/w
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6d02bc3dc44so569778a12.0
        for <linux-unionfs@vger.kernel.org>; Sun, 20 Dec 2026 07:55:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797782113; cv=none;
        d=google.com; s=arc-20260327;
        b=kBDH1zZAMHHbx0/Cekw3DcYKyF4decxATJKl+GMHXnFRMkuuW2kaiHFP3Ee0mrWFlg
         do1DKPlHEeFxGyVBtga+ZdvRoqZYx/AWj1yhOaFs3ODHw61dXzy8bTUYjm8S8D2VarAz
         Y9kjUHvgYPFK8PKj1jE3zvkNqJ/URVqeDy6FMg/nXkmhFCiQXUPngzZEQS2F7QL9tRtf
         jxgJlJqnFV2qn+bY9gk20Bd51l5BlnnW9zraxlsLojdM0WzC3GYRZkJZ6MCNz+ankpH0
         zAE/pH7d2V0m3zr6c938NH71G65N47167WPM1McX/TGvRXeZDzhd8pgV7EEGZluhEd+B
         Rfhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sqGJyBLNZsO2Zd448NAKcl/YRY3QrKUXBKQ9Bc4+Gk4=;
        fh=AWNxCKC9MQWTQ8M2zEZvr7mVvytHXvCtksjtzQ2dTz8=;
        b=ESt3sTcBjlGlGPJjwjVbB+IS34T7xxt5QYCaerbk9/I5hrh23eLkGevwhES37BEEDV
         as3mJBUOZ8e095JvNiLEUB0AoYY64iQut2lPaL4z/xKE82u/qze7M8too+Ku6NfmwmRR
         uq1IyuuP3D1vFbxFc9nnyNuwDdGO9fDlvUQp8n0l9PY2yZrlr2j8ozi/FxCnIWGRGLGC
         YTVohfW4NYslbqDKb/vJD+ImvcYQSRGWVfZ0QxC5mkBcAv/PNWna0/qj5PbPiBel26Gq
         eDZiJLoAK1ydbR82pMk1VCtPgKZvF5AecLEaEbP5SaSxc9cSWQJQN+U7ENV+iGfqyqpU
         pgbg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797782113; x=1798386913; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sqGJyBLNZsO2Zd448NAKcl/YRY3QrKUXBKQ9Bc4+Gk4=;
        b=bBZo2k/wQ3XfKLXBH+0igtYXour7pXanZy0AhSlfoYmDRcpurBpAzTyjbaBDhL+dfV
         kXdC0W2K48ZvXDqFO4gwBFukVvYHUmMp6vP447hSG1qHMIwl/yk/iiLKNVh93H2vZ0AZ
         w9WCoQxvaFpmx/xUwv61jsxHUMhjNwJqkKFXUgEJ6XqpBolNzm97RGl7njCJprjz5vhm
         heb0VK/HDAWd+xtw4wSGRn6FKIWyYtURnT4xx2XUYW8R7+700uZW4DWCrokZkKYUTkTn
         ERwzhQUyuO9VY9+ERciaxNMZPi45GcTNcD8VcCgLWIzV4QttNLBVV+TFIHFb8k+bb03s
         74jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782113; x=1798386913;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sqGJyBLNZsO2Zd448NAKcl/YRY3QrKUXBKQ9Bc4+Gk4=;
        b=AGvPqZE/nLQaYfbtUvzg/XC7PsQ5GHnlxpYqXdoK8bwU1Jbg0WZz/++/ILFuQTbNYN
         Sn54n4EWkmgQLTCIdkjoyGTAkMdMvBQwt2EFSFLLyPhTEiPnhlC2OOKCu/FqYb0uZBEt
         FmPePfF7CkU4mZ+waDR4SCrHpLSQxG7CFh6munfeb9ZUt4gNyv4PujK8aHY5Jp8x824l
         eOqNp92EJayfVdRZOqQFNss8eI6+P8EpFwBc8a9Vx4HBdWpkZSqUpAvGOpnoIn6nF7TH
         2VcR/6IvJ9aiaFfTTCBWl+CO1Dge09w87H8pjTAMH2t+OROlofYAatjNyxaDBUFwuZ1o
         IbFg==
X-Forwarded-Encrypted: i=1; AL+hErFc1a1mdyF0mLC+vTUxXL6rq0y0mE1vS2ZlJKltkS2/uYf37jpwzeKlawSMbQpoFMeRP6NuIrNxbFK1Vr8j@vger.kernel.org
X-Gm-Message-State: AB4q+uEL7DkDf9hrfQ9Co05M8NjmrlXgqjqt7Eol9+0AaTga/iw8hzmO
	OOFG4MTBk5hfak7hmGMYtBxPCXbBWQfO0QGIokZTODrI1peqDQ75gqPipNrgmntOHWUCl1w8zvD
	M76Xyj+vxguMEGvDkTAnqsqxJqYjg/V8=
X-Gm-Gg: AZFdTZeNgKvjTS2eWix3np13/BD6kee6WoCZ8+WVUIVLkeVUWx8AxDWtHGopKPka/Lj
	C3D4MSUIrg7KwEv4vwTWRuh5OglychCdWuvXYIJsq1AMfG8nDoEh51178GfL/wss3XmzHnyAobf
	e5dWc08gTXjFmnoKPdhuV3lR/2nkuprJEzwdXcHYwWDtKvAY4LxFyWfubMs/E3HAU33fDYTQu09
	ahj7r0xqsIZLHkO+mLfrua48W9/EIXXMXYJmGvS/ScuHHkhojsPv2re9V2FXPhTRCbVTRo0g8SQ
	WjOIaPmvltUqrYIpe5qmkGdP8ESASw0kZ2j3hEWOK8dCzd/XwDnA9G2UyUjrOnOwkhqGqnluFel
	OtNT7aGEhhnH0sGTvSm1UYZLVxqMK6/18bizl9bsMcPULMLIDxjI27MdsVv+UegfY311/+zk/5c
	3g+SK5PuQdg92/8sGfpZkfgoQaK8BPxQCym4OD
X-Received: by 2002:a05:6402:5d92:b0:6ca:c338:6f with SMTP id
 4fb4d7f45d1cf-6cdb886f3e1mr2351979a12.19.1797782113051; Sun, 20 Dec 2026
 07:55:13 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAOQ4uxjdLphPPsm2zC24d-OACctuH5AiULkDiQWAM=6WuvDSxQ@mail.gmail.com>
 <20261220144900.4052319-1-tnealt@amazon.com>
In-Reply-To: <20261220144900.4052319-1-tnealt@amazon.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 20 Dec 2026 16:55:01 +0100
X-Gm-Features: Aa3M54rrqefkmqTUZE0rXeR5HFBoriaziTO7tuaxfGcnYPG91fAH9i83KV7hGsQ
Message-ID: <CAOQ4uxj-eNFs=KrUb4M0Hv2YDfJg5SajMOgnqPpX_0T-YYmFRg@mail.gmail.com>
Subject: Re: [PATCH fstests v2] overlay: test ACL changes on files from a
 ramfs lower
To: Todd Neal <tnealt@amazon.com>
Cc: Zorro Lang <zlang@kernel.org>, fstests@vger.kernel.org, 
	linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 3:49=E2=80=AFPM Todd Neal <tnealt@amazon.com> wrote=
:
>
> Set and remove POSIX ACLs on files that have not been copied up from a
> ramfs lower layer, which has no ACL support, and from a tmpfs lower for
> comparison.
>
> Without the fix, setting an ACL on such a file fails with EOPNOTSUPP,
> because overlayfs checks the lower inode for ->set_acl().  Removing an
> ACL that is not set fails with ENODATA, or EOPNOTSUPP on a lower without
> ACL support, although it succeeds after copy-up and without overlayfs.
>
> On both lowers, cover setfacl -m, -d with inheritance, and removexattr
> of access and default ACLs that are not set, before and after copy-up.
> On tmpfs, also cover setfacl -b, -k and -x and removexattr of ACLs that
> are set in the lower layer.
>
> The fix is "ovl: fix ACL changes on files from lower fs that can't write
> ACLs".
>
> Signed-off-by: Todd Neal <tnealt@amazon.com>
> ---
> Sure thing, thanks for the review Amir.
>
> v2: use tmpfs and ramfs lowers instead of erofs, so the test needs no
> mkfs.erofs (Amir).  ramfs cannot store ACLs, so changing ACLs that are
> set in the lower layer is now tested on tmpfs only.  Drop
> MKFS_EROFS_PROG from common/config.
> v1: https://lore.kernel.org/fstests/20261219203443.625742-1-tnealt@amazon=
.com/
>

Very nice!

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

> Kernel fix: "[PATCH v2] ovl: fix ACL changes on files from lower fs
> that can't write ACLs", applied by Amir:
> https://lore.kernel.org/linux-unionfs/20261219144355.3107633-1-tnealt@ama=
zon.com/
>
> Tested on v7.4-rc7+ with fstests for-next: fails on unpatched mainline
> and on earlier versions of the fix, passes with it.
>
> The test and the changelog were written with an AI coding assistant
> (kiro-cli, claude-opus-5.5) and reviewed by me.
>
>  tests/overlay/092     | 155 ++++++++++++++++++++++++++++++++++++++++++
>  tests/overlay/092.out |  53 +++++++++++++++
>  2 files changed, 208 insertions(+)
>  create mode 100755 tests/overlay/092
>  create mode 100644 tests/overlay/092.out
>
> diff --git a/tests/overlay/092 b/tests/overlay/092
> new file mode 100755
> index 00000000..81362ad0
> --- /dev/null
> +++ b/tests/overlay/092
> @@ -0,0 +1,155 @@
> +#! /bin/bash
> +# SPDX-License-Identifier: GPL-2.0
> +# Copyright (c) 2026 Amazon.com, Inc. or its affiliates. All Rights Rese=
rved.
> +#
> +# FS QA Test 092
> +#
> +# Set and remove POSIX ACLs on files that have not been copied up from a
> +# lower layer that cannot write ACLs.  The lower layer is a ramfs, which
> +# has no ACL support, and, for comparison, a tmpfs, which also has ACLs =
to
> +# change in the lower layer.  Setting an ACL must copy up the file, and
> +# removing an ACL that is not set must succeed whether or not the file w=
as
> +# copied up.
> +#
> +. ./common/preamble
> +_begin_fstest auto quick acl attr copyup
> +
> +# Set before any _notrun, so that _cleanup never works on an empty path.
> +tmpfsdir=3D$TEST_DIR/$seq
> +
> +# Override the default cleanup function.
> +_cleanup()
> +{
> +       cd /
> +       local m
> +
> +       for m in $tmpfsdir/mnt $tmpfsdir/lower $tmpfsdir; do
> +               mountpoint -q $m && _unmount $m
> +       done
> +       rm -rf $tmpfsdir
> +       rm -f $tmp.*
> +}
> +
> +# Import common functions.
> +. ./common/attr
> +
> +_fixed_by_kernel_commit xxxxxxxxxxxx \
> +       "ovl: fix ACL changes on files from lower fs that can't write ACL=
s"
> +
> +_require_test
> +_require_acls
> +_require_attrs
> +_require_extra_fs tmpfs
> +_require_extra_fs ramfs
> +
> +# Upper and work dirs live on a tmpfs.
> +mkdir -p $tmpfsdir
> +_mount -t tmpfs tmpfs $tmpfsdir || _fail "tmpfs mount failed"
> +touch $tmpfsdir/probe
> +setfacl -m u:1001:rw $tmpfsdir/probe >> $seqres.full 2>&1 || \
> +       _notrun "tmpfs does not support ACLs"
> +rm -f $tmpfsdir/probe
> +
> +# Print the named entries of the ACL of $1, or "no ACL".
> +show_acl()
> +{
> +       local out
> +
> +       out=3D$(getfacl -cpn "$1" 2>> $seqres.full) || { echo "getfacl fa=
iled"; return; }
> +       out=3D$(echo "$out" | grep -E '^(default:)?(user|group):[0-9]+:')
> +       echo "${out:-no ACL}"
> +}
> +
> +# Print whether $1 has been copied up.
> +show_upper()
> +{
> +       [ -e "$tmpfsdir/upper/$1" ] && echo "copied up" || echo "not copi=
ed up"
> +}
> +
> +# Run a command and print its result without paths.
> +run()
> +{
> +       "$@" 2>&1 | sed -e "s|$tmpfsdir/mnt/||g" -e 's|^[a-z]*: ||'
> +       echo "exit ${PIPESTATUS[0]}"
> +}
> +
> +test_lower()
> +{
> +       local fs=3D$1 f
> +
> +       echo "=3D=3D $fs lower"
> +       mkdir -p $tmpfsdir/{lower,upper,work,mnt}
> +       _mount -t $fs $fs $tmpfsdir/lower || _fail "$fs mount failed"
> +       mkdir -p $tmpfsdir/lower/{dir,dir2}
> +       for f in file noacl noacl2; do
> +               echo $f > $tmpfsdir/lower/$f
> +       done
> +       # ramfs has no ACL support, so only the tmpfs lower has ACLs.
> +       if [ $fs =3D tmpfs ]; then
> +               mkdir $tmpfsdir/lower/dir3
> +               for f in acl acl2 acl3; do
> +                       echo $f > $tmpfsdir/lower/$f
> +               done
> +               setfacl -m u:1001:rw $tmpfsdir/lower/{acl,acl3}
> +               setfacl -m u:1001:rw,u:1002:r $tmpfsdir/lower/acl2
> +               setfacl -d -m u:1001:rx $tmpfsdir/lower/dir3
> +       fi
> +       _overlay_mount_dirs $tmpfsdir/{lower,upper,work} overlay $tmpfsdi=
r/mnt || \
> +               _fail "overlay mount failed"
> +
> +       echo "-- setfacl -m on a file"
> +       run setfacl -m u:1000:r $tmpfsdir/mnt/file
> +       show_upper file
> +       show_acl $tmpfsdir/mnt/file
> +
> +       echo "-- setfacl -d -m on a directory, then create a file in it"
> +       run setfacl -d -m u:1000:r $tmpfsdir/mnt/dir
> +       show_upper dir
> +       touch $tmpfsdir/mnt/dir/new
> +       show_acl $tmpfsdir/mnt/dir/new
> +
> +       # Only the tmpfs lower has ACLs to change.
> +       if [ $fs =3D tmpfs ]; then
> +               echo "-- setfacl -b on a file with an ACL in the lower la=
yer"
> +               show_acl $tmpfsdir/mnt/acl
> +               run setfacl -b $tmpfsdir/mnt/acl
> +               show_acl $tmpfsdir/mnt/acl
> +
> +               echo "-- setfacl -x of one entry of an ACL in the lower l=
ayer"
> +               show_acl $tmpfsdir/mnt/acl2
> +               run setfacl -x u:1001 $tmpfsdir/mnt/acl2
> +               show_acl $tmpfsdir/mnt/acl2
> +
> +               echo "-- removexattr of an access ACL in the lower layer"
> +               run $SETFATTR_PROG -x system.posix_acl_access $tmpfsdir/m=
nt/acl3
> +               show_acl $tmpfsdir/mnt/acl3
> +
> +               echo "-- setfacl -k on a directory with a default ACL in =
the lower layer"
> +               show_acl $tmpfsdir/mnt/dir3
> +               run setfacl -k $tmpfsdir/mnt/dir3
> +               show_acl $tmpfsdir/mnt/dir3
> +       fi
> +
> +       echo "-- removexattr of an access ACL that is not set"
> +       run $SETFATTR_PROG -x system.posix_acl_access $tmpfsdir/mnt/noacl
> +       show_upper noacl
> +
> +       echo "-- removexattr of a default ACL that is not set"
> +       run $SETFATTR_PROG -x system.posix_acl_default $tmpfsdir/mnt/dir2
> +       show_upper dir2
> +
> +       echo "-- removexattr of an access ACL that is not set, after copy=
-up"
> +       touch $tmpfsdir/mnt/noacl2
> +       show_upper noacl2
> +       run $SETFATTR_PROG -x system.posix_acl_access $tmpfsdir/mnt/noacl=
2
> +
> +       _unmount $tmpfsdir/mnt
> +       _unmount $tmpfsdir/lower
> +       rm -rf $tmpfsdir/{lower,upper,work,mnt}
> +}
> +
> +test_lower tmpfs
> +test_lower ramfs
> +
> +# success, all done
> +_exit 0
> diff --git a/tests/overlay/092.out b/tests/overlay/092.out
> new file mode 100644
> index 00000000..b3b51fa1
> --- /dev/null
> +++ b/tests/overlay/092.out
> @@ -0,0 +1,53 @@
> +QA output created by 092
> +=3D=3D tmpfs lower
> +-- setfacl -m on a file
> +exit 0
> +copied up
> +user:1000:r--
> +-- setfacl -d -m on a directory, then create a file in it
> +exit 0
> +copied up
> +user:1000:r--
> +-- setfacl -b on a file with an ACL in the lower layer
> +user:1001:rw-
> +exit 0
> +no ACL
> +-- setfacl -x of one entry of an ACL in the lower layer
> +user:1001:rw-
> +user:1002:r--
> +exit 0
> +user:1002:r--
> +-- removexattr of an access ACL in the lower layer
> +exit 0
> +no ACL
> +-- setfacl -k on a directory with a default ACL in the lower layer
> +default:user:1001:r-x
> +exit 0
> +no ACL
> +-- removexattr of an access ACL that is not set
> +exit 0
> +not copied up
> +-- removexattr of a default ACL that is not set
> +exit 0
> +not copied up
> +-- removexattr of an access ACL that is not set, after copy-up
> +copied up
> +exit 0
> +=3D=3D ramfs lower
> +-- setfacl -m on a file
> +exit 0
> +copied up
> +user:1000:r--
> +-- setfacl -d -m on a directory, then create a file in it
> +exit 0
> +copied up
> +user:1000:r--
> +-- removexattr of an access ACL that is not set
> +exit 0
> +not copied up
> +-- removexattr of a default ACL that is not set
> +exit 0
> +not copied up
> +-- removexattr of an access ACL that is not set, after copy-up
> +copied up
> +exit 0
> --
> 2.50.1
>
