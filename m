Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795947133;
	b=NElaJStj1jrTGvT/85VRfijBlAn6z8vjVDARbThbVQEa/uovnIYDpSmMs3yNzr7r/HX4
	 M+EkzjweTQhbveInvyiETX4ayr5xGm10Raw8/s2IKmYX3f5d5UBRR7NPutaIvkr6J/rQ+
	 ellZZwDlfsTzi5eMxiJz5Ahv/fGdobc+ynBOY+lh+Eknh0xQFJwza6ycTW2anGz/0dX/3
	 vQva3boNS+Cl9igzevtD5fHaiDN2xnfv1QxNwRGH6OVgSiOt5lRs9Km1te6uJ4M0FGc9k
	 4csbdOQll4TNPVV0bXzf9BEwNAWMCXpWLmFkOw+3g7EyvxpCKZumwhVuCoHWOJFY7YA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795947133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dtcpntOEZTD6/xOY23+Rd6pHpBM4NzcJKTWtfYKiF5M=;
	b=lo/Vg0IHO/Ht3MLwe4CDHJGT0N75clvOrw3R5TKxwDgPtcA5vu6QNGnWPl0JyHg6pe1M
	 PA70+LGwEV0wLFAjwUprVRfEIkBqzyOHq/pJq73pVVi84OvKfoYusJpes0IWfkmvALqbM
	 RiKURcFWiPg+VgAscOcsm49jF2OVVwA1MeGNQ9Jz95P5cTjbvIUjP+WKB8UIFj2HsnJH6
	 zf3f47YwlkQefcXoReal+7YHJPAsa8cFY0NrMzCTWjQ3jhuDQZT8GMWR0CR9R6WG9gqaA
	 N4GmMUb1z/glMLuxyJQ0xErQFZUN/+X6DY42FTBHLJ4FqiWkQ483rsa2SNCS8l2ti1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ost049hh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4466D606A337
	for <linux-unionfs@vger.kernel.org>; Sun, 29 Nov 2026 10:12:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4466D606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ost049hh
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso11609348a12.1
        for <linux-unionfs@vger.kernel.org>; Sun, 29 Nov 2026 02:12:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795947130; cv=none;
        d=google.com; s=arc-20260327;
        b=doS+Oew3mWbu3tc68TmZgTocwh+3/BOAWprx1Oa1AF43PRgrPcS9M0AO1FXwwapBhe
         MP34bklHHnLFd6cINqtzRFXKvOSRX2Bc8D9ujI3zddi0sRh6JoBkxmJHC0f6O57YNHVK
         eS+U5JlGLCMRIcwUBZDT3l5T4O1chcYjfKa9H9TZwgq73COgWUsNWHs3ROOpJCcEe2TK
         77YjhFx3/ZCc9zJeD9q30J9xO/ktL1tRE9fSStCGdxWttWvjkGEG/+kDE7m+/Q4birIl
         w/4d85yhDc1KKhO7oiE7cSs9YG9P/sijSV8zBIXLQH8BZNvxoj5iFZWaAb+uwipKMy/4
         uAcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dtcpntOEZTD6/xOY23+Rd6pHpBM4NzcJKTWtfYKiF5M=;
        fh=gIP0h+xVVNz01DhwNKy6e6vngJhYWVc92ftXG7yEUhQ=;
        b=X4f05Rtr715lUtXlQMVJycMe8ISBE8KeTyTWDcGdeKehoUF82YnUpo4Y4WxEujfCDN
         vSoxrI6bBSk7+0xTFcJXUTKCqkPZu+zRqqbazyPUSzS5imWRtYey+z9Md/qUnsuK65m7
         8A2IlyFMauKn2gTw+oKBZZ1sFTq2pwjwgb+N/sYmxzUsTfIV3oFrsTjDNWkxQv470pw0
         OIglNpqHfelVEyDea//2UT7biDtTzWYGd7mvbTMVIhVMw7AamX64O6cEBV8kAc9Yr1TG
         AxrzkNv75rxTS5NH6th/CpW3r11EFfJEHpQyutK/t+pZ0xpNmcW3/PyKLijUGNk/Wl3i
         k19A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795947130; x=1796551930; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dtcpntOEZTD6/xOY23+Rd6pHpBM4NzcJKTWtfYKiF5M=;
        b=Ost049hh13Y7XUgV0vy3aUjTIBqEWCQNgQ2Dl0Kj5KPCjPMb/KJGSxERdTG05lYb16
         PUCVV6TSnH1kskNR8faj/V2QqZ3dFTsMmyOxqI5gg5AcAwskWWfmDhufqbILI9xhEjf1
         LnSgy24vjUiOto6iNxIui6MTSMtLoJfNwVrrMt1+5s9NvFTSoeC72NVPptYIA9UdmJD2
         7XBQF2HdF3Op8ZpgTKR3hvhniBVMOQmHH4Ees+qLHx4gRVRVR23PWOEOILa5oLfH4Nv7
         ibwMvX+wd+9E4gyRa1dY9ITQppOPxb9b4htFNSvOLxvqpkW/1t1jyeJhDwBQYnUK/Z1t
         4xcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795947130; x=1796551930;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dtcpntOEZTD6/xOY23+Rd6pHpBM4NzcJKTWtfYKiF5M=;
        b=vvZ3ULNJywvQnRZiARIiaOax32capySO/mMxDzvkyrJrieyy2HPKD5CgtZkqoLxPSM
         rjGKuZMzt4fwcB6QksPTU6+mUSQ+xGVtDtvmdffugA06hnvTEWngD1tWfdBmD4Kbh5vf
         dw9uLTIldXqrBoD/52zG8htkb0uaApTP1BeF44J7V0JzbKfB5fRKtDaEHgBilbkunEmv
         ecGJZe6ZYKg73gW3LkAQj8AgPLG+K71IAVtnPik3k1/UnrSeYLaERqF0Q1YDTqWW0HJW
         pwEd8j9uWhSgHkedARbQUEZz0rfbv7JPj3mE1hpSbFZDEU+UwSQDrsR3aPVr6IlDkhIe
         gJ/Q==
X-Forwarded-Encrypted: i=1; AL+hErF5rp9wsgCxlE+HokuZQFxsfA4rMYNzbXNbIdnq84AJudz42i0n6npjJMzHL755GH7evEFWU3nlfgnapWxb@vger.kernel.org
X-Gm-Message-State: APuU4Z8zsJbY+1sE95PSFoQD7mIrFi4IKzo9BMWT8fSPnd0iruDRUTPD
	bZrevhdcGF/j+aMdMvLUkkq3WClSVXAPnnoDElGCRl8rKdlfrsi7O4QweN36axlzgjY6t/NEruO
	D8BL6GJiTAaNA5PD9hvKPWKDZLmGKqwY=
X-Gm-Gg: AZFdTZcwZi5G66NDT4hqwlDqwAlESSvHIvoOTWaa5iEPsFzgZp5QzBOavpqnNiF6CRl
	7yBOqIPC4JTxG5VTbCyjjahx+PuP/yW8RyyNQLRNGVLD5fLc540VZcgb185ldBaIaCfI1OrFtZQ
	p8XFbCu3RER2VeaakqLkSvv/VI8aBxBD8OBiG9nnYTpqFDU9XW5YKHGGcEO1veQ6om8FwXiXhme
	rP2So0DCDFjHtCRIrApwXwgxS6B4uk7kYVYsE2qwcNcmo3Ud1MCa7OqbDNzmy909vmK+EPuj+hg
	nUGLPNtpRIJrh2Eec29qfFNXU0T/4eGKtpSa0UeQnV0wr0r2GBKqndeh/H1C+axaPO5Za9fKRXR
	GJpVUvIuFivuwGpqrrkoaiAAk8cSZ+1eYdaFNwCvDtTwmUEzwg4ayrPCjggE0bS+eUPmGlm1E1p
	g8pNJ8Q9r41LBtoq/t
X-Received: by 2002:a05:6402:1e92:b0:6b5:87b1:ba05 with SMTP id
 4fb4d7f45d1cf-6ba37ed95c8mr20726566a12.39.1795947130192; Sun, 29 Nov 2026
 02:12:10 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-4-koray.fra@gmail.com>
In-Reply-To: <20261129024233.2361718-4-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 29 Nov 2026 11:11:58 +0100
X-Gm-Features: Aa3M54pBYVC0O8SwhUgrGPIzNG-WkF9MnzZAINXdFdqCd93ragdZFmkN5O2wwNI
Message-ID: <CAOQ4uxhizfmELpBDVN2d8J_yABXTrvZEAAVPatixVj99cH_LMQ@mail.gmail.com>
Subject: Re: [PATCH v3 3/5] vfs: add COMPR/ENCRYPT xflags from FS_COMPR_FL/FS_ENCRYPT_FL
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

"vfs: add COMPR/ENCRYPT xflags from FS_COMPR_FL/FS_ENCRYPT_FL"

This is not the best description of this change.

A better description would be

"vfs: advertise COMPR/ENCRYPT xflags in file_getattr()"

Which is exactly the behavior change that I asked you to spell out.
You spelled it out in the cover letter, but not here.

The commit message should also mention FS_IOC_FSGETXATTR
but for brevity the subject above is enough.

> Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT to be used in the vfs
> _masks API upgrade for fs/ntfs ([1] and newer versions).
>
> Following the FS_XFLAG_CASEFOLD example, put FS_XFLAG_COMPR in
> FS_XFLAG_RDONLY_MASK but not in FS_XFLAG_COMMON, since it's read-write
> for some filesystems and read-only for others, to avoid breaking
> existing filesystems.

This sentence is very hard to understand, because it is missing some
important information.
The CASEFOLD flag (and now COMPR) is only read-write via the legacy
SETFLAGS ioctl and read-only via the xflag apis.
Also in your documentation patch, you list them as RO/RW which does not
fully convey this meaning.
Don't forget why you started this patch set - BTIME is also going to be RO
on some fs and RW on others, but in a very different category than those tw=
o.

>
> Following the FS_XFLAG_VERITY example, put FS_XFLAG_ENCRYPT in
> FS_XFLAG_RDONLY_MASK and in FS_XFLAG_COMMON, since it's read-only for
> all filesystems.

... in all the uapi flavors.

>
> Also update vfs fileattr_fill_* helpers to convert these two flags as
> well.

That's backwards. It's not the "Also" it's the main dish, as my comment
about the patch subject implies.
There is no "Also" in this patch - it does one thing.

Thanks,
Amir.

>
> Link: https://lore.kernel.org/20261122000856.536902-1-koray.fra@gmail.com=
/ [1]
> Assisted-by: Gemini:3.8-flash-high antigravity-cli-1.5.11
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/file_attr.c           | 8 ++++++++
>  include/linux/fileattr.h | 7 ++++---
>  include/uapi/linux/fs.h  | 2 ++
>  3 files changed, 14 insertions(+), 3 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index 5d3834f4405b..314d779e41d6 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -39,6 +39,10 @@ void fileattr_fill_xflags(struct file_kattr *fa, u32 x=
flags)
>                 fa->flags |=3D FS_VERITY_FL;
>         if (fa->fsx_xflags & FS_XFLAG_CASEFOLD)
>                 fa->flags |=3D FS_CASEFOLD_FL;
> +       if (fa->fsx_xflags & FS_XFLAG_COMPR)
> +               fa->flags |=3D FS_COMPR_FL;
> +       if (fa->fsx_xflags & FS_XFLAG_ENCRYPT)
> +               fa->flags |=3D FS_ENCRYPT_FL;
>  }
>  EXPORT_SYMBOL(fileattr_fill_xflags);
>
> @@ -71,6 +75,10 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 fl=
ags)
>                 fa->fsx_xflags |=3D FS_XFLAG_VERITY;
>         if (fa->flags & FS_CASEFOLD_FL)
>                 fa->fsx_xflags |=3D FS_XFLAG_CASEFOLD;
> +       if (fa->flags & FS_COMPR_FL)
> +               fa->fsx_xflags |=3D FS_XFLAG_COMPR;
> +       if (fa->flags & FS_ENCRYPT_FL)
> +               fa->fsx_xflags |=3D FS_XFLAG_ENCRYPT;
>  }
>  EXPORT_SYMBOL(fileattr_fill_flags);
>
> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> index fb158269b4ea..9a8de4190133 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -12,17 +12,18 @@
>  #define FS_COMMON_FL \
>         (FS_SYNC_FL | FS_IMMUTABLE_FL | FS_APPEND_FL | \
>          FS_NODUMP_FL | FS_NOATIME_FL | FS_DAX_FL | \
> -        FS_PROJINHERIT_FL | FS_VERITY_FL)
> +        FS_PROJINHERIT_FL | FS_VERITY_FL | FS_ENCRYPT_FL)
>
>  #define FS_XFLAG_COMMON \
>         (FS_XFLAG_SYNC | FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
>          FS_XFLAG_NODUMP | FS_XFLAG_NOATIME | FS_XFLAG_DAX | \
> -        FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY)
> +        FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY | FS_XFLAG_ENCRYPT)
>
>  /* Read-only inode flags */
>  #define FS_XFLAG_RDONLY_MASK \
>         (FS_XFLAG_PREALLOC | FS_XFLAG_HASATTR | FS_XFLAG_VERITY | \
> -        FS_XFLAG_CASEFOLD | FS_XFLAG_CASENONPRESERVING)
> +        FS_XFLAG_CASEFOLD | FS_XFLAG_CASENONPRESERVING | FS_XFLAG_ENCRYP=
T | \
> +        FS_XFLAG_COMPR)
>

The addition of FS_XFLAG_CASEFOLD in FS_XFLAG_RDONLY_MASK and not
in FS_XFLAG_COMMON left the code in a very fragile undocumented state which
took me personally a lot of time to figure out.

Let's please document the meaning of these macros better.
I propose something like:

/*
 * FS_COMMON_FL/FS_XFLAG_COMMON are preserved through RMW
 * cycle via either uapi flavor.
 * They may NOT include flags which are read-write via one api flavor and
 * read-only in another (e.g. CASEFOLD, COMPR).
 */
#define FS_XFLAG_COMMON \
...

/*
 * Read-only xflags via FS_IOC_FS[GS]ETXATTR and file_[gs]etattr().
 * The respective flags may be read-write via the FS_IOC_SETFLAGS ioctl.
*/
#define FS_XFLAG_RDONLY_MASK \

Thanks,
Amir.
