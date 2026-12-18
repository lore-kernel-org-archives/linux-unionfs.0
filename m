Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797620236;
	b=upQJy2YLYXjnzAjq2L3TL+xbSu0hMT2AZt4ZfOpgP8H+W14iSsrhuDtaLv5jp4VWhMPK
	 8DHmHL/nFPL52kc4cbeCbbPBEOLygFenMgumPk55ffWFHJIpRAFJnXfnf+d7I3po7TQGe
	 xuPnUvP1i5JqBA1tfUIMIz7eG2bdjpEegm07I8w0gH5HBtSMhYEXfioTGND6wUlOmSBj1
	 gqrfgKfxkV5R6Wxd8arLDWu/GvcgnD8+DJAEzeaWatB6u24luypVxCWoLH4vDQdBSu6KJ
	 /PA3QvLs1w6UpLwYKaqZ0QVSlNS6v0QYO2wO47Y5EVdr0BxIvOJgrlRmTlaQEr6GfFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eNWCrrdF78Iby4XxCzDleuCxEKW3WL1ukRjCBarUZLY=;
	b=SRzPYvVEMmI1Y+3bkRhvLMAR7rDi7mGq65++wt33ugf5mpObqfqgs3uHSA22yx1W0a46
	 U8O4XGOjp78q/jANhvKu8gH8y3m6M/gNZqO11RFtBk0+OXM1C/EhFYGtJGBFb+lqxau6d
	 wX59eOuvEgWoXAf8RNlvPE1OhFw5lSckvRht89y0ajUMRBKa1Q6aQcixoCmuVVOFbVe+D
	 KZh+hVAxkfQoHtJsrByKSqoqfrQ+kutdyPr4CeUw+Z0r/b/OyVfFcgT47KY6G/unYNKlD
	 beKMw+ktc1mRyaL4Pohi2ie7Hz1M+qWjUu8kP1By1yjeucBOOHvtfMRhQs55JTAL2YQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RUH4ACsh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52A4A606A684
	for <linux-unionfs@vger.kernel.org>; Fri, 18 Dec 2026 18:57:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52A4A606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RUH4ACsh
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1f1so2475979a12.1
        for <linux-unionfs@vger.kernel.org>; Fri, 18 Dec 2026 10:57:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797620235; cv=none;
        d=google.com; s=arc-20260327;
        b=g76yY6q7qKR65GcNeUnzfWcOwa9DGdTiBnaeDlv4DVsDvyaKZARHhXlKm9QDkmkS4k
         KRqA8ANLtNAHoSqA01YyauRnduTScCzkPBDDu3t0W009bjsApZh9ilNSLwQODX6B0aQW
         TzCeFrrIMVoOXWIdmQJ9q6AuP+fMTvxqvsh4v0HflTU3NauuI4dffEuoQJRxtonGdtpS
         M17HpoCA0dR1LuJ2itXWl5lk1qxf0PC7kdSFiWyuRzPSqKRls+PYnLeeU7VXBeqWItrR
         tWl2pg73YiRyYZ7JUPV03jZFx+RdH9Jn0CRRmQwhX8OsqGnjtScZAmtlWQPkoOoL+QMd
         /Jxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eNWCrrdF78Iby4XxCzDleuCxEKW3WL1ukRjCBarUZLY=;
        fh=RaLraw+MDwG9ZyZbB9tvtAveyHaCLU6AKQBldb5Vr/E=;
        b=TzNwwSnbqW8j+iyndv1Vk+GIDttSUjcEDy199u4UOUeN9h8OA9i1yffscmErZsmP7y
         B/at9YqfnlAsgz8aIU9tEpKntgjuykVGEeXNH6CRw0MckRZpQ9cNMNz4SesLxaKlXATZ
         8v/z3PizBNaB8uBSztc8yv7/4oYEu0hGTpvpa6LxUEA8DfDAIyKfqWDUXKKeIDGgVAeK
         iUZ94lOh4xpALcWn8HGyXVD3FxBE1G3dVsbNIl8lSVJsB9WwzUvDQy0LdsU+5yHX+5T7
         YmycpqJiVNz4WLWfWWiMlRqXQYsyyXG3oFmSi7ECmfQhfmXkR+hth4208P0dzr98RBfQ
         AFDQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797620235; x=1798225035; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eNWCrrdF78Iby4XxCzDleuCxEKW3WL1ukRjCBarUZLY=;
        b=RUH4ACshLsJ06N1Br/qiDBnuCCOATOcERYmc6FBwtnX47IlE1MC//vDNLRq3bKN+Ue
         SdzY4WkJK2bN7sr6WGkMiYJh2MHOhTT3HOrCBiGb9Hvdl2NKro+NHhJP/L0DoIPvC3Wf
         WiKluqJQbBnaQWfajPXZVQTG9riqIn8KcMJQZF/UJia8lSmhzwYXXlyVfnCwYltP+b1e
         lH44C1JxY4PVh20CuoMQ91XmTEPWPu7frjFQ5YJvhRa5My0ExwHxROA3Zmw9J8ge28n/
         +VyOovknYWTCsMs6mf+GmpjrThMx4LUqPyFkMX6M8J6mbdg9VUGcyPV9CzK7xA/4CroH
         bIrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620235; x=1798225035;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eNWCrrdF78Iby4XxCzDleuCxEKW3WL1ukRjCBarUZLY=;
        b=kSGbqjAS2ajIV0c5TGeUyjnlhdSW40RIqTdHVNeA9QhMIdVEvuz910pT7vk+mfFYBo
         eJm5Lxy4XH62FhvG04SjYhhVxGw85wOEZVaupC29YSk+O0ILxBUy1P6qeDwWC+yRn9ek
         JL0+dKAHX5/bM7Eq3F+kkpUDhnVqjGXp8GmsxCuBtJIZTN8Wgzp0nwYg4m0CzVieFenY
         zq0GVmtA5fKohNeCQl0kIsB1uLMi03icutrhviwz4v1abu1ViZsd1M9FfTzUZ9XZ07nc
         eWkYqinLwZaXktj/5b2QoxqvuoM3oXOpeUm6gV+3gGeGJxVEJTPGWRbqfrTmtaiFH5JP
         d6Tg==
X-Forwarded-Encrypted: i=1; AL+hErH46CVTqmwCd9K8A+LxEwxR7xcbPV/hNUjSTbpMsxoNxlEV6u4pHIjj71pPNvk46M0drh+LTC5sj/22Q6+N@vger.kernel.org
X-Gm-Message-State: AB4q+uFzUJiA7/sn9KBpd2GbKcoOlkeqHJqgpQBucWvB4k24ZJjnOQnh
	wWo8ZaEomhqrStRlK5XgZY4eE1iRvWYy4YrAU7/L//Ente8aBg4Tk1wFmAmnJDPTVS78BqHKOeI
	HeeorlmN4iLMv8Fn5/X4+NT/lFneePi8=
X-Gm-Gg: AZFdTZdPBJBhoHg95UNTT0XxKYJ+rgAKWSVQXumttw9fF2Dz/sdGfYwhwU664p4qP83
	iSoXJN5s0C61iIXmYNLtSxfBWPHwT4EXRlMz2BbvETxmfAd8MXyVVQGToIQGZMRD6lfVXEU8iHN
	IdutpUrDObgIY+7maTZfNF55i872mavPf4AZfdSctKJXKqeQSYzV7ph1jZhQ+HxSwPYvSXGaZdl
	OV3wHpJcYRxFhXHDUyvdfnN+v3TpqWJ34JzKmLzdZj3+Sm/G07/pKde4FYOqv6qK43xURrqtELL
	6DR5AZH8xUFS3GmXXRnUZx8yZgEW2/y8t+v3fff/g+tZyHNPKLetHuHhNJ8UAN7VTu3RRfK9jfl
	pa3/bbq1FKr92YqrsYwUbqBC8NUCYml1AKp73R/GgKIr23fbsnK8Iowz/qvBXq8wxSbcjOuTTou
	5YgkDwG/T6LIykwtA=
X-Received: by 2002:a05:6402:a2cb:20b0:6ca:3d42:f063 with SMTP id
 4fb4d7f45d1cf-6cb350a21cbmr3414057a12.24.1797620234496; Fri, 18 Dec 2026
 10:57:14 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218112032.4010454-1-amir73il@gmail.com> <94d1fa3b92a60cdb317efd610935d81845ff3bd4.camel@amutable.com>
In-Reply-To: <94d1fa3b92a60cdb317efd610935d81845ff3bd4.camel@amutable.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Fri, 18 Dec 2026 19:57:03 +0100
X-Gm-Features: Aa3M54pPiia88Ut2wnGK7QV3UNlB1aQD5zxatPFibY1ViGrOeeHuoxb4UM7_dJs
Message-ID: <CAOQ4uxgvR8BFUC26pJrRoH2YV6PmYfzZZ4CkCFCx=+QrJABEEQ@mail.gmail.com>
Subject: Re: [PATCH] ovl: check ownership before changing system.* xattrs
To: Alexander Mikhalitsyn <alex@amutable.com>
Cc: Miklos Szeredi <miklos@szeredi.hu>, Christian Brauner <brauner@kernel.org>, linux-unionfs@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, Chris Mason <mason@kernel.org>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 3:32=E2=80=AFPM Alexander Mikhalitsyn <alex@amutabl=
e.com> wrote:
>
> On Fri, 2026-12-18 at 12:20 +0100, Amir Goldstein wrote:
> > From: Chris Mason <mason@kernel.org>
> >
> > A missing permission check for system.* xattrs can let a task copy up
> > files that it doesn't own, and change xattrs that the upper fs
> > reserves
> > for the owner.
> >
> > overlayfs works on the layers with the mounter's creds, so it has to
> > check the caller on the overlay inode first. But xattr_permission()
> > leaves system.* names to the filesystem, and only the POSIX ACLs get
> > a
> > check, in ovl_set_acl(). ovl_other_xattr_set() passes the rest on:
> >
>
> Hi Amir,
>
> >     vfs_setxattr()
> >       xattr_permission()                  0 for system.*
> >       ovl_other_xattr_set()
> >         ovl_xattr_set()
> >           ovl_copy_up()                   as the mounter
> >           ovl_do_setxattr()               as the mounter
> >             f2fs_xattr_advise_set()
> >               inode_owner_or_capable()    tests the mounter
> >
> > The copy up stays even if the upper fs doesn't support the name.
>
> nit: Isn't this something we want to fix too? For example, by doing
> probing via vfs_getxattr() before going with ovl_copy_up().
>
> We already have "if (!value && !upperdentry) {" case in ovl_xattr_set()
> to fail early with ENODATA (I guess for this :-)), right? We can catch
> EOPNOTSUPP the same way to avoid useless copy up, no?
>

The ENODATA check is for removexattr of an xattr that does not exist
in lower, so there is nothing to remove. Whether the upper fs supports
a name cannot be answered by lower and there is no upper inode to ask
before copy up. This is also not specific to system.* - setting user.*
on an upper fs that does not support it also copies up first.
After this fix only the owner can get to this copy up and the owner can
copy up the file anyway, so it is not a concern IMO. Not stable material
in any case.

> >
> > The fix used here is to require the owner or CAP_FOWNER on the
> > overlay
> > inode first, as ovl_set_acl() does.
> >
> > Other tasks can no longer set or remove these xattrs on a fuse or
> > NTFS
> > upper fs. Where their calls failed with EOPNOTSUPP, ENODATA or
> > EOVERFLOW, they now fail with EPERM.
> >
> > Fixes: 1175b6b8d963 ("ovl: do operations on underlying file system in
> > mounter's context")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Chris Mason <mason@kernel.org>
> > Signed-off-by: Amir Goldstein <amir73il@gmail.com>
> > ---
> >  fs/overlayfs/xattrs.c | 8 ++++++++
> >  1 file changed, 8 insertions(+)
> >
> > diff --git a/fs/overlayfs/xattrs.c b/fs/overlayfs/xattrs.c
> > index acc54f6138ef5..8f3d3f51fbeeb 100644
> > --- a/fs/overlayfs/xattrs.c
> > +++ b/fs/overlayfs/xattrs.c
> > @@ -222,6 +222,14 @@ static int ovl_other_xattr_set(const struct
> > xattr_handler *handler,
> >                              const char *name, const void *value,
> >                              size_t size, int flags)
> >  {
> > +     /*
> > +      * The VFS leaves system.* to the filesystem, and the real
> > filesystem
> > +      * only gets to check the mounter's creds.
> > +      */
> > +     if (strncmp(name, XATTR_SYSTEM_PREFIX,
> > XATTR_SYSTEM_PREFIX_LEN) =3D=3D 0 &&
> > +         !inode_owner_or_capable(idmap, inode))
> > +             return -EPERM;
>
> just in case: For XATTR_SECURITY_PREFIX we just want to rely on
> security_inode_setxattr(), right?
>

Right. It's just system.* that is not checked by vfs.

> Despite these 2 questions this LGTM. Please feel free to add:
>
> Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>

Thanks for the review!
Amir.
