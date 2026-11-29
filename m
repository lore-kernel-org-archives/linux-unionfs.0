Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795944741;
	b=vIY0H+NbU/lXcxMJMG8dvXKe5BZGuKZH9nVNMZHX9UgaW0qWgP9NIz/qjPWMFg5BUgx9
	 Rpa3rdcva1qSDP9Vze5H21po3FqXPNXaLQ4Iboryjls4jfcRslT83J6uQKIezj7Z7ucLl
	 a9diNXNWSGeir3fUrBA9PJYbYV+Fv2YalLUQGn1Jy4Sf85SlstS+TVt0tzr5J8rx5q10t
	 mXXJA68UJZ7zK5Q+PlWStvS8zfUtuHwXwxxA9WuGNZrIGJ/v1+QVMbct4PmA6ysOCPio5
	 1B8DMP00IBru/SHdx1VHJr09qAYoaBIaEDBLZfEF/+GKJsDXxiNcxLQh0IhHAFIywcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795944741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JcdJNFembJ5RQykv8+h1lvwK16EEtElbEo7/FtONi0s=;
	b=RY/G2h6Xhpn4S9F8RTbU+r8u7mtYuyg6QiJcY1vZUO+Ih3pcJOMAwIOLAbB6pjL3CZoS
	 o73o+pJ1jbzdNXs34ohl8A+4oDR5e3oAq5Lt/yGtJcS778oekqzwTSxvlwa8ABw0vt9ke
	 1mOKTwdB0tfBsOsiP3k+LlaIWjfrkC1xOTUsH6xM0l3h3qT2vQzrtzWBlT4DEy9yQ9JgL
	 7l1IiEAOasvKdTiuiF/xYE7sAKuahZWcb8tI6GGUi195BoIZ2IFGqOcpsHACo17WlYN0g
	 1guohouROcv9OhGNl+Yer9mnyO0MZTZYZgYQPshbu5PY7NoSBXQzeWX/DT5jJmKt5jQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0yAfXi16;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47850606A32E
	for <linux-unionfs@vger.kernel.org>; Sun, 29 Nov 2026 09:32:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47850606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0yAfXi16
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b8a52db5f9so11455482a12.3
        for <linux-unionfs@vger.kernel.org>; Sun, 29 Nov 2026 01:32:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795944739; cv=none;
        d=google.com; s=arc-20260327;
        b=H6MVIV8XtZsIadXeBG641Yq7fpNtTN3Nz1S85ISXDjVAnky98AhoCORk4hWhUe5dy4
         OqkM2cKqZOWp6PH6BlhAfo/hELl3d86VE0E3peQ6GfB5UDlM1DIe2zf5P0EV43BGrNXG
         TQE2DPIcQGqDjHW9S+BajhDWU3YC1ygzRwN6nY1DGG5HLf8n4KM6wWofyFJs0zjOZnic
         0k6hC60WdgV85hH8LsWuJgKB+Y41F996I1DacXCj8lsyEPk6wyk8yQOGUT17OQWi2GIP
         iIaJ0CDmpG3ftTHeihxFQHAdP631k06hA7hOysc5Jr+D2EzFqjZQsEfLeKTNqutDZB3n
         wZ0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JcdJNFembJ5RQykv8+h1lvwK16EEtElbEo7/FtONi0s=;
        fh=z3RM4RZ5nsjexE3E3Jo+n2iVexyBFe+61GIajAfkSOc=;
        b=MELWaXsgaZWYZinj5QKHoSXswE5atv+RGyFleeUCFelAsEPaoCdK1iX6CuByJE7wXT
         HGQqT3/XWUwtfS+gJybJZ/A+J2UPaY/4auRNdnskBc2eMNeMXuLpvahKhCadFYcei9WO
         1efrH5Z8zxOZ5vnxmn50qn/bY3GfZWdU6EJTGke0pxCVuoZZrppr0dPiy0dFmgmiyeiQ
         cqg5Spz2X2xW56pAKuZATxJMdVc5x1/Ruo8E1ZKeqOQVdaK2swDqF94BnijZE474qEff
         1I3yUED7a6UmBiZCXg6MZnj+2S+ayLoAXPrUePTFLhUGGJc1mhTooOR36jmzcjCeMy5k
         KuAg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795944739; x=1796549539; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JcdJNFembJ5RQykv8+h1lvwK16EEtElbEo7/FtONi0s=;
        b=0yAfXi16T0ip+wm5cU+rlwO3cHNLBwQR66WcFvCCNQbtePnArYC/ryROh/Mtd/a35o
         5cAy8hhQowvwgmETs85FnSGdtOGk6YJjl3DLBUa6yzBpwKUGG/Zp9oWZ3Y7Ln7SZI0Ni
         goIA+HhxrkbRW7sceC3/zirPbq0l21xQPnk8mGxkMC/NRfq7mINBdMVi29Ss9wjO5pHp
         tlXg1PlRyeuzMj6V/apEvsDrGDIhnPovhfnB10mXRcMfDP81bUIbB5qMU99QyU1KgSHQ
         Q64pirAkhhgJlydpWoT+u7wTgU6ceaKqTcCt1LdlwOp71+vPwSSo2IpDc+4cecATsJAa
         PtbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795944739; x=1796549539;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JcdJNFembJ5RQykv8+h1lvwK16EEtElbEo7/FtONi0s=;
        b=IVZkahgJV76wbARl96bInG1th9yfZNtlhhCe4H7Ie7GXRJT19GE6fST+rbb4s0cJT8
         JT3iP8MKn4R4O2UA5r3u5XS69XJggrjj4RlP4pzk6BjfSGP8w+exvfqf8AdDNXeldrvU
         9f68uL8yoy8qbAZdNV6PXQBfNQCXYBypKYy+ccilQZDOLtGbV+JWGrpZCLr7TJ2q8aNw
         RKsWPJtPpzvIQP/373+7o5D/F5cx/Ao0mFImolfMnhue2TBsU5JIcVM9aiTqVRZg1nBW
         kpomfopKImyYFT8m/coIWQE997OvgaOQ1Js3dq9F++rlejnFL4sN73IXuNMVmyVm8cVd
         4nKA==
X-Forwarded-Encrypted: i=1; AL+hErE/2FH5sE9D2oo8R6PDGxVMuz7Fjb7OlVp0bYiFrnxcuWWkIUerV547GEeR0wyIIMlnq1uFnCc+ZSDHueI7@vger.kernel.org
X-Gm-Message-State: APuU4Z8xfmFMuBRoTcoUewzyJHEcWB4aBv2MNevbfKE1k14Veg2Pd7kh
	cgFkAhfyzL/sCEdVjMZiB5U7xAI9dVRYv47jfLknQWo+PVwysYsUTvtRWF1OOIe1rJT85WCasR4
	APelSJF3GaQ6CCGsCwiW+QKhO1rdCJ7k=
X-Gm-Gg: AZFdTZeMMSODbXIyUG1ZEwveRWSibxnsbSZcmW3xs32xYb7IXDbwsZtavFYUuDIiQax
	2OOXX4dtPDNWfLnrf9uGHIVurdD+5+HsUVWDlEGnP3nxbnRWc/1U2Z5lzx5S9APdLWrnolV4sYb
	BZSWChOMby5PxEcdlK2v0Bl1FFa7zXPd3fl/U4TU2+YFlgDhqzXw9NV4VDiJb5L3gQQmxHzK6qN
	nmJ6ey9YcYCS6jalE2KAf+CCMvHK4o1DOrMbs/2TtEHGg1D9by84y7vqe93ZbHvO2NsgP0w1hXx
	X9nbdVjZbhDt5ytK8IwinJMyyXzYLOQvt3fTH+5z1naen56xWrLFQc83nvcQJQ8eQ88QnHnbB03
	i6wE5d8CwkyUmUxEHU3hHJIe08PypATnG3di0tmMqxoYcqQvO+S8BHiikvQGmezRDK8NbHQ==
X-Received: by 2002:a05:6402:274d:b0:6ba:92c3:fef7 with SMTP id
 4fb4d7f45d1cf-6ba92c4088cmr18422681a12.19.1795944739176; Sun, 29 Nov 2026
 01:32:19 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-2-koray.fra@gmail.com>
In-Reply-To: <20261129024233.2361718-2-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 29 Nov 2026 10:32:07 +0100
X-Gm-Features: Aa3M54qP_LFyaLbWuE0O3zIQY2ZkbusFexbBIXydIUzSLaQcutdYWVb6KlphxuM
Message-ID: <CAOQ4uxip52JtwALanExgK6Z0H=LTgKq-6fhw7w5c1DuY4NvRfg@mail.gmail.com>
Subject: Re: [PATCH v3 1/5] vfs: use goto out on error in vfs_fileattr_set()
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

On Sun, Nov 29, 2026 at 3:43=E2=80=AFAM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> Switch from using if (!err) { ... } to the cleaner if (err) goto out;
> in the main body of vfs_fileattr_set().
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> Reviewed-by: Andrey Albershteyn <aalbersh@kernel.org>

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

A note about RVB/S-o-b order.
This is not a rule and not universally followed practice, but for me
S-o-b is signing the entire contact of the commit body and commit
message above the S-o-b which includes the RVB collected by you.

If this was a standalone patch and Christian would be picking it up
to vfs tree based on our RVB, the history records will show
S-o-b: koraynilay
RVB: aalbersh
RVB: amir73il
S-o-b: brauner

But if you posted v4 first and Christian would pick the series later
history records would show

RVB: aalbersh
RVB: amir73il
S-o-b: koraynilay
S-o-b: brauner

I think this is a more accurate representation of the change record.

This is definitely not critical at all, but since you are developing your
developer SKILLs, I thought this was worth mentioning.

And also if it was not clear:
- You never need to post another revision of a patch set if all that
  changed in RVBs. This is something that the maintainers pick up when
  applying the patch set
- Please take care to carry RVBs yourself in following revisions, as
  a sign for reviewers that nothing has changed since their last review
- Please do NOT remove RVB for minor changes!
  This rule requires judgement and common sense and the definition of
  "minor changes" may very well depend on the reviewer, so if unsure
  you can ask, or better yet remove RVB and write in notes after ---
  what changed since vX, so the re-review becomes less of a burden

Thanks,
Amir.

> ---
>  fs/file_attr.c | 45 +++++++++++++++++++++++----------------------
>  1 file changed, 23 insertions(+), 22 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index 833e03810b24..40d6518f1d8e 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -285,30 +285,31 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap,=
 struct dentry *dentry,
>
>         inode_lock(inode);
>         err =3D vfs_fileattr_get(dentry, &old_ma);
> -       if (!err) {
> -               /* initialize missing bits from old_ma */
> -               if (fa->flags_valid) {
> -                       fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FS_XFLAG=
_COMMON;
> -                       fa->fsx_extsize =3D old_ma.fsx_extsize;
> -                       fa->fsx_nextents =3D old_ma.fsx_nextents;
> -                       fa->fsx_projid =3D old_ma.fsx_projid;
> -                       fa->fsx_cowextsize =3D old_ma.fsx_cowextsize;
> -               } else {
> -                       fa->flags |=3D old_ma.flags & ~FS_COMMON_FL;
> -               }
> -
> -               err =3D fileattr_set_prepare(inode, &old_ma, fa);
> -               if (err)
> -                       goto out;
> -               err =3D security_inode_file_setattr(dentry, fa);
> -               if (err)
> -                       goto out;
> -               err =3D inode->i_op->fileattr_set(idmap, dentry, fa);
> -               if (err)
> -                       goto out;
> -               fsnotify_xattr(dentry);
> +       if (err)
> +               goto out;
> +
> +       /* initialize missing bits from old_ma */
> +       if (fa->flags_valid) {
> +               fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FS_XFLAG_COMMON;
> +               fa->fsx_extsize =3D old_ma.fsx_extsize;
> +               fa->fsx_nextents =3D old_ma.fsx_nextents;
> +               fa->fsx_projid =3D old_ma.fsx_projid;
> +               fa->fsx_cowextsize =3D old_ma.fsx_cowextsize;
> +       } else {
> +               fa->flags |=3D old_ma.flags & ~FS_COMMON_FL;
>         }
>
> +       err =3D fileattr_set_prepare(inode, &old_ma, fa);
> +       if (err)
> +               goto out;
> +       err =3D security_inode_file_setattr(dentry, fa);
> +       if (err)
> +               goto out;
> +       err =3D inode->i_op->fileattr_set(idmap, dentry, fa);
> +       if (err)
> +               goto out;
> +       fsnotify_xattr(dentry);
> +
>  out:
>         inode_unlock(inode);
>         return err;
> --
> 2.56.0
>
