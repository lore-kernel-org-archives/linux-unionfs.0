Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795960642;
	b=PFp479w9xDVgyxwlz68yzDg2Zg6M6G/yJ3b+MxeetolIeZE32uw4Gd+jsQOkVQbvsJOF
	 KoKh1WdIB7E66IvBSY1BfOBfS/Pws5lG6miC9hf1A1CwqoXTwx3ABgjEyjRQZArrB6Yxx
	 sJEycjDPehyg63iOMKtYNIywn7y4x95EuwXcmtDv6U7odJNt5WtRI4/HMeIDCuaM+aARu
	 oQa6TkmH9KbmZLQu3UuAIvsVwiEyvepMdwUs623Ym5pI71GoTF1+CX3T8E3L+ehyI2wRB
	 EssjEEGFesAjfFb5uqV3WHnoALc2TDO/TyP01cGN2oC4rT4CV3PMKV7CxOHHg9s1iMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HJsl7e0YnWCTeV5rS8milg4a40CL+IpzAZCckGsC1+M=;
	b=pbpXfXz4C5nn8T5HFSfW4xcoQ3N+YGIs/aP3cyLLxBYplS6oa+KXTmO+mz0KRflgZeJm
	 5HrpZai+rDDtpnwtkj8nHSCRY6Qn7/QxZn3KtM4JmT0UsmQJgt6Kyxw2p8aKUlzs+9i04
	 Q4JdVRQh7CgYCbMwfGsVi18akN4dFK5+vIgX11P/h/oWDtBQVsXKQ9BVWigl7UiZ0UiU+
	 fH1PuFBodwwPzFUq9HWXAdl99SDX0wmnRBlbEHiFUobAgTCsFjDcIl6ywA4ULoOv2+p7w
	 gHFawVcQoG1cssq0Z8IMPAm3wJoTCe3ZgCZkmk05sujs9gSuiyCh+cGxT4ko4wNzN5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ULRfkc/y";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A65E606A31C
	for <linux-unionfs@vger.kernel.org>; Sun, 29 Nov 2026 13:57:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A65E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ULRfkc/y
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b887ca9f5cso13709707a12.0
        for <linux-unionfs@vger.kernel.org>; Sun, 29 Nov 2026 05:57:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795960641; cv=none;
        d=google.com; s=arc-20260327;
        b=W4ht8chtHuWsbW6vzSyOiuzcJ3hxdPZCptEngS364v7V2zXB9oTl1wrrc/5qr/jWII
         UNeVjZZRGxtkiypCr96B8vGeVmSvTmX350J1PBPw1uzwO0iuezAdT/+34ZnrIizemT56
         TQz0SUz3O2k2T6oAD5y59lI47tujz/ggdUrFGEhE7X/lx+u6WHK5MHl+rENgkGNLOF1X
         8engJbPhLbhzZCckXdXVatDQ7xzFLkFd4XtVdeAhuk4FAphPx8hblWNvOrSsW3UugjLz
         XpuUkqFyDthEf/OM+hUK9FBYedRVtWGsPZYHJXqDFbpPkrqh9PuXk+W+iKLjP21gyBpQ
         o6Kg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HJsl7e0YnWCTeV5rS8milg4a40CL+IpzAZCckGsC1+M=;
        fh=tyqyfKTESoCWVDf4ZP6hJHglH8bXYZl6QXTce7CH7k0=;
        b=kVgmtOL0uNXy/zLQW93PdxI6c2TKAyfc1xRXaqsL2SGl0gldDgfmbuUwkcKbwyAfgA
         MWp0oWUN8+Zap9u3ZIsFz2FYsdKF7NSpTEGWq5rznznAESLxsPcAIII5s0Dv7J31annp
         XZTlewB1S9nFZ1I7vJ9t8lGrnD4lYx9WmW/FtaSydwNRjyjqzZHyh3AckKDM0PmzMItc
         UP6IEFDohFy/dvhbUrvtgOlM4Ls5y0lb8/j3pkVTyA5OUz8CQ7nn5vb/3Hnk2wVDkbfh
         YAbpNYErwKhxZEyDMLy0s0Cd71jbgmXH0L70udCVUfxVP6/q1ulmDItukXlKQ5ogWvyf
         Dcng==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795960641; x=1796565441; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HJsl7e0YnWCTeV5rS8milg4a40CL+IpzAZCckGsC1+M=;
        b=ULRfkc/yprt4cPizXPbn1+ZF5m7dAmXQunO1IIdgDwsPt/S1SYTjKCiD9OMAmWs/6A
         nUNtRA9hOikNr+LIzTjxV+pJ+xaV0ys4pUQ0etPaB6lSW97JOdgDedaH/qRhi5Qg+Ps8
         KLLEpaJlCZukRUdLq9jjYLwHAxt7xIpnGD+2SCi8HDQZadOGBf8mQFkz0pdOtT+i1nR3
         j0P0RPcDcxjPrKhbvxjj0QnzvfGHnSYNjkydWiwyysdkNhAe12qj+nGo+qrQLO2XGCae
         +sHM+q/ORGibk8SoVX8YNtiBMyKRr3JfQ+i6nIfatF9JKQnI3lnQMDS7oQNmnsZfHQ2j
         2dtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795960641; x=1796565441;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HJsl7e0YnWCTeV5rS8milg4a40CL+IpzAZCckGsC1+M=;
        b=MuDcNZVQUNqXSoT4UcFVMnLLPOaKu9EsBgpaXsOtVVwLD7YYha6hExXKRSYEqpRd+T
         9WzTpvkPwD1lP6T0Vo/0jUApElXIZ2LUmHSz9pUo+fAP1louSraKbeXcJffC0NWGS2XA
         o9DwK1462KQEnh5cSGaoiDoaLqyAeq79g2L0/+E5yFF4d5mEl/wov3YddCcVd2/Hgzj3
         cSom+VLnZ7V83qg+JHHsvErkMLbb6heApqJAFVWKiL03p9CujYVh3dmsfyE0VZbAJ1Cn
         FY/W3hFVzL4BJlo7Cj1a+eX6cK/Cwh1tV0JvkjCnuZks8Mg2PJxGM+JKkUQbrrAi549N
         +66Q==
X-Forwarded-Encrypted: i=1; AL+hErEWhGbgAfOB4uga7gXxRuR8depGAaPL7yThN44QihgCvbkWGsmNV2ridW98e3gEmkNVDzpfBgOPxtowz45+@vger.kernel.org
X-Gm-Message-State: APuU4Z8aikA3lcili4bJsEjciFl2u9Nmk53KDBAg1qNOiAjwz3ucFT+r
	pVCWvYcCtXspQCDx1+iklONaC2hEIrF9RQ1aL863nhJ7XGqVDbAbriUN2j9c3xKmYrkeepZkWyr
	KQF0OralS/wUBBS6A8rPjEU8GSWwMu7/f8gUQxYYCwA==
X-Gm-Gg: AZFdTZclCXQqYk7ucWAf3rzxB+KP4qoZcOBMNlHooxerc0EZ3k2u4KrGQtbrKKLNACQ
	lk4qLGnKP/P6i5r2OuYVe7ins+yDe31ZwZ4mJm/w5aAB/vR+qDo/k697f6OAvECVYr12IvG12g0
	uJu+cylWx6C8v0XjJzKXOqhQ4gJreJVNu2zOb6kbQCwIo5lUYEojLG8vhsujy6Hc2JPz7b9nAlt
	7uLWL26zPYsWK9S77Ry+hmFxhAKyLhTbcg9sd4n2Eh3E0T9XB/E6euW/NGvyN+69NwVgXw4m5pM
	z2kLl7jaH2jv3Q1+DPcP/mmcDRXsR5+wW0W61up80eTWUDhn65kw4BiyHbAH5hFOIHXK/8bDcXm
	s92yVqPRS5WZQ69c5YSAqeVvjBBVPGw2CBLrj+hHxSxwuatb+WG3BI6PVPnfHtcRRSTwCqQ==
X-Received: by 2002:a05:6402:1cc3:b0:6b8:7816:8735 with SMTP id
 4fb4d7f45d1cf-6ba37cc09f1mr20377394a12.3.1795960640584; Sun, 29 Nov 2026
 05:57:20 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-3-koray.fra@gmail.com> <20261129131024.92875-1-lauri.gates@gmail.com>
In-Reply-To: <20261129131024.92875-1-lauri.gates@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 29 Nov 2026 14:57:09 +0100
X-Gm-Features: Aa3M54oCMbgFN2NfTgTyoNApo8YYPTVG3vsoCrBfZWsG7k91DlDQfzcMcW86CyM
Message-ID: <CAOQ4uxjP+RoLg15gnijBUE666fvK3WJW+-=GgVOjZSSMSwuyRw@mail.gmail.com>
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
To: Lauri Gates <lauri.gates@gmail.com>
Cc: koraynilay <koray.fra@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>, 
	Hyunchul Lee <hyc.lee@gmail.com>, Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, linux-btrfs@vger.kernel.org, 
	linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, ntfs@lists.linux.dev, 
	linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 2:10=E2=80=AFPM Lauri Gates <lauri.gates@gmail.com>=
 wrote:
>
> On Sun, Nov 29, 2026 at 03:42:30AM +0100, koraynilay wrote:
> > +     if (fa->flags_valid) {
> > +             /*
> > +              * Assume that if the filesystem supports masks it suppor=
ts its
> > +              * writable FS_*_FL flags via FS_XFLAG_* and fsx_xflags_r=
w_mask.
> > +              */
> > +             changed =3D fa->flags ^ old_ma->flags;
> > +             if (changed & ~xflags_to_flags(old_ma->fsx_xflags_rw_mask=
))
> > +                     return -EOPNOTSUPP;
>
> I would like to ask for a change here before v4: let FS_IOC_SETFLAGS
> keep working for flags that the rw mask cannot express, instead of
> failing with EOPNOTSUPP. A sketch and the reason follow; would you take
> something like it?
>
> I ran into this assumption while putting the may-share flag from the
> FIEMAP thread [1] on top of v3, in a series I have not posted yet. The
> flag is read-only, so it is reported through fa_xflags_ro_mask, which
> the VFS fills only when the filesystem sets has_masks. My series
> therefore sets has_masks for ocfs2 as well as xfs. On ocfs2 that broke
> FS_IOC_SETFLAGS for six flags it accepts today. Five have no FS_XFLAG_*
> counterpart: SECRM, UNRM and NOTAIL on files, DIRSYNC and TOPDIR on
> directories. The sixth is COMPR, whose xflag from 3/5 is read-only, so
> it can never be in fsx_xflags_rw_mask. Each set failed with EOPNOTSUPP
> (QEMU, v7.4-rc1 plus v3 1-3 and my series); without my series all six
> work.
>
> ocfs2 is only the first case. Of the filesystems in v3 only ntfs sets
> has_masks, but ext4 (DIRSYNC, TOPDIR, JOURNAL_DATA, EXTENTS) and btrfs
> (DIRSYNC, NOCOW) have the same kind of flags, so neither could set it
> without losing chattr for them. COMPR on btrfs is the case Amir asked to
> footnote in 5/5 as "RW only via SETFLAGS": with masks, chattr +c would
> fail the same way, and the footnote would no longer be true. With the
> fallback below it stays true. FS_IOC_FSSETXATTR is not affected, since
> it has never been able to set these flags.
>
> The sketch, against v3 2/5: when an FS_IOC_SETFLAGS call changes a flag
> that the rw mask cannot express, give the filesystem the full
> read-modify-write request it got before masks. The check quoted above
> can then never fire, so the sketch removes it:
>
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ static int fileattr_set_rmw_to_mask(struct file_kattr *fa,
>         if (fa->flags_valid) {
> -               /*
> -                * Assume that if the filesystem supports masks it suppor=
ts its
> -                * writable FS_*_FL flags via FS_XFLAG_* and fsx_xflags_r=
w_mask.
> -                */
> -               changed =3D fa->flags ^ old_ma->flags;
> -               if (changed & ~xflags_to_flags(old_ma->fsx_xflags_rw_mask=
))
> -                       return -EOPNOTSUPP;
> -
> -               changed =3D flags_to_xflags(changed);
> +               changed =3D flags_to_xflags(fa->flags ^ old_ma->flags);
>         } else { /* if (fa->fsx_valid) */
> @@ static int fileattr_set_convert(struct file_kattr *fa,
> -       if (old_ma->has_masks)
> +       /*
> +        * A masked request names only flags with an FS_XFLAG_* counterpa=
rt.
> +        * FS_IOC_SETFLAGS changing any other flag (e.g. FS_DIRSYNC_FL) g=
ets
> +        * the full request below, which the filesystem handled before ma=
sks.
> +        */
> +       if (old_ma->has_masks &&
> +           !(fa->flags_valid && ((fa->flags ^ old_ma->flags) &
> +                                 ~xflags_to_flags(old_ma->fsx_xflags_rw_=
mask))))
>                 return fileattr_set_rmw_to_mask(fa, old_ma);
>
> With it, all six ocfs2 flags set and clear again, and nothing else in my
> xfs, ocfs2 and overlayfs checks changes. The cost is in the contract: a
> filesystem that sets has_masks must still accept a full, unmasked
> request from FS_IOC_SETFLAGS. Every ->fileattr_set() does today, because
> has_masks on set is new in this series, but the documentation in 5/5
> would need to say so. The other way I can see is to keep the masked
> request and pass the unmapped FS_*_FL changes beside it, which needs a
> second mask. That seems like more API than the case needs, so I would go
> with the fallback.

I didn't look at the sketch, but I agree with the request, it makes a lot
of sense and for the context of FS_XFLAG_BTIME, it will also allow simpler
conversion for all the filesystems that only want to advertise read-only bt=
ime.

w.r.t describing capabilities, we need at least three different properties
instead of the single has_masks:
- filesystem can report masks in get
- filesystem can accept masks in set
- caller has specified masks (AT_FILEATTR_MASKS)

The single has_masks in v3 is probably the root cause of most of the
reported v3 overlayfs bugs.

With those properties, I think it is simpler than your sketch:
ocfs2 can advertise read-only flags in get without accepting masks
in set, so its legacy requests are passed as is.

The long term goal is for all fs methods to be converted to deal only
with the canonical masked format, so they don't need to carry legacy
code and all conversions will be done in the vfs.  A fs should accept
masks in set only when all its writable flags can be expressed with xflags,
which may require adding new xflags first (e.g. DIRSYNC).

Thanks,
Amir.
