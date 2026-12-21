Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854316;
	b=XOklOONkaGvVRp+Wp0JiQwt4zCyi6InV8DNFfZnnquajHRD0yN/Q1ZkdVUNl601Sn/Gm
	 YJtV+jvcLIb6AuAo7Sou09VulRYzaFccR4KGayU/QL0in9IAgZCKfRDcRB0ghJq9UQKkZ
	 JW/TIKC+WcvdVMLuTMPuUDrDDooPOEDVf26x8av5BsoL936IWReBFvBiLTE0Iq7nw0ZXe
	 oFrp7c0f2tOmtOE9AHHe+lDu4l94JSNky2vfpFyqQzmg+V7lF+Wy9yuiRlNh7rvIWYqSu
	 30tabZS40tTrcNCgmlymkE+zO102VXArM8zsTBbgiLXPQKQ6yEKXwPKxRcfx3KFYDDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=fW9aOK0sKrWIFLPY/+NtA69JmT/9oBQ1/wBWxRWKUJo=;
	b=eAGlXU+rbuCuU8lUtBVW+pWqCMPt1Ng714N1gn+1ahr1Ht1HYERyYUyTovctFO1b4ID6
	 KzkN6F6AE78h/iGzm1ziPekuPMq6Ezuqgtx8jCD4eKJRK5c7m9pWwMvnTryatcvfp4i2i
	 y7n39fdpXXHKHXcD4O6jFQQLoJzH09sqBTRwEnKGsKh1WAY7ECy7EIvSxAqY39hUr6Yjw
	 HVDcsIWZ0Twf2GhYBGcZQgHBd/BYt6vmZtTBpAfOxaSHwZufTSCRukKgeVe+9xCrtZgYs
	 3NYOkZIDHrtBCl9Y1FpnnMKP0f/G18AsmS037mQLZRktFp93B1RyCS6CQA0tWRXde2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=aFLmFrWl;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8585C606A332
	for <linux-unionfs@vger.kernel.org>; Mon, 21 Dec 2026 11:58:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8585C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=aFLmFrWl
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so32202835e9.0
        for <linux-unionfs@vger.kernel.org>; Mon, 21 Dec 2026 03:58:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1797854314; x=1798459114; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fW9aOK0sKrWIFLPY/+NtA69JmT/9oBQ1/wBWxRWKUJo=;
        b=aFLmFrWlUZSfQ9KnikONiR5p+A/byGQu2vE+yiDHLoHQu1yRB/LgKUZ0XyqbJjuNBp
         OqZMDSNMWgMyy2Q6ba0mUfRITpx++jHajDgVtsJzunrkwN10iHImZ8qWffyKERGpln/J
         kLRQ4MHNVgEa00MkV2zu6Od/uGIqTj2fyipIzsVWc3kcXWwc52Fn07pAlV4xB9+qUpU5
         EmGRvoOFhHqRwwv9N8bkoYSHJpaMsUEV71GD1twTanQXmjLZKjtdquLgjgfL6v0dEXvf
         Gl1FA9G2EwxCO/t6B0+QiM7ab4Jynu9wXndcyn4eBvurpsXi1WfmXM0hps7Hs1fpCkA3
         I6DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854314; x=1798459114;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fW9aOK0sKrWIFLPY/+NtA69JmT/9oBQ1/wBWxRWKUJo=;
        b=U9G4NOoY9G+UlXBjXvN4rJ5QK8A++O0IltBvjr7PgMfqLwNJejatN6kzv/Dq7/of1F
         ATFqZo6001/i9FIysoGoQQlwN6qVWrt3CsrU93ukaZF1xCy6EwpjaJWT2HFDchWmu17o
         hmF0894QN3JA+hVzBrHt5IZ1O0aGeruJtKbZkomnJ8DPPBh1Ssos7tMeX/qZhn1pcZf0
         AqfzTd8k2nDWaNDKes65wdP9j99HMpmqRtmI3mPHYv2MJD6AsKalmt1pAqvtJ555e/Uw
         G3rCxWOYNVawGaNLzAYJ43CWn9UbSCuyyRaPNPmT2k5QLVGykxWHfOsCwz/TrzuXRnd0
         dSCA==
X-Forwarded-Encrypted: i=1; AL+hErGOJl8q65zmNG4/+iBP0w3aqfz53n5hhoRDPeOLsT5deVNWS7PPEixKN6o7irjQQKYZfKAF5JpbKC22Nw83@vger.kernel.org
X-Gm-Message-State: AB4q+uGmrlqzcd6vg+obBah9UFuu1QoK/l4AWkKUDzDzkh+hEVIv9LeG
	sv5fLnNIeQpLtsKk1aDuZK52Q/3H6QM6bCEtN19lkvYIoEOPhZXbTAblBsRSXJzWDxrc
X-Gm-Gg: AZFdTZedaEzX+X3UVMdMtqVE5Wix6T3mNX32D0Wh9IzVJq3OYrwHP1iM6dKKC9FDYUQ
	F4g2v2Pd8S8XtiqI/naxcWHJ77Bxzoge7IRvT3Xf8x+MDyx6uJIbiJDrQu1mkl8mcqoWVbF2/+o
	lN9tNNMxDrWLqqlUDbU4gcEaPnjbv4f7wwqbUDoPYS68wz1jXcNXodFjTXRmsr9KOLq1YwYHQSG
	vjqr1IC/bUR+gplX9Jg8FsT0Ln56+t1wCuAv5Vyaswpr0klVt06ekm4tixY1kRq/Q+ztHU4XGZQ
	DMEwF7ErSm387AphmrWJf0RxEhVoUWc2zxrXQd5yOb1d854kQScqfzKjgs1KQnfpE3kM2705WzC
	MuHqsa8EhkDU2V8QdqZZsD9Wi57Xk8Mca/aIqZvWMCpY5e25lJzPvgke65gCENyktIcp0nuslQG
	3AbpR7a42Bnw8h3muR+ymoC4t/QEMwNrtvU2mLepLSMnOLECW6/zn+vvywkIlFk7ZZqV/QcHzfQ
	lVptZwyEYH012sDB8CcvVk4fkpOufF6KcZeHDZ9tn2yYn/HBNsz/wMg4LpA8xokTTZn9NioayAM
	3ewtlnupVLJf1b4BiCIpu//i4GYeXTL0ugHCFTP4RhHz3A53JWgBVoUAVmi6rGTxhOKh9c84E6J
	D8d78qYcw
X-Received: by 2002:a05:600c:621b:b0:4bd:ca5b:aa59 with SMTP id 5b1f17b1804b1-4bdca5baae2mr17052365e9.32.1797854313752;
        Mon, 21 Dec 2026 03:58:33 -0800 (PST)
Received: from [10.0.0.233] (tmo-074-49.customers.d1-online.com. [80.187.74.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm210049315e9.3.2026.12.21.03.58.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:58:33 -0800 (PST)
Message-ID: <514aeae1f2ffe189fde2ec485d4e2d6c0678b7dd.camel@amutable.com>
Subject: Re: [PATCH] ovl: check ownership before changing system.* xattrs
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Amir Goldstein <amir73il@gmail.com>
Cc: Miklos Szeredi <miklos@szeredi.hu>, Christian Brauner
 <brauner@kernel.org>, 	linux-unionfs@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, Chris Mason	 <mason@kernel.org>,
 stable@vger.kernel.org
Date: Mon, 21 Dec 2026 12:58:31 +0100
In-Reply-To: <CAOQ4uxgvR8BFUC26pJrRoH2YV6PmYfzZZ4CkCFCx=+QrJABEEQ@mail.gmail.com>
References: <20261218112032.4010454-1-amir73il@gmail.com>
	 <94d1fa3b92a60cdb317efd610935d81845ff3bd4.camel@amutable.com>
	 <CAOQ4uxgvR8BFUC26pJrRoH2YV6PmYfzZZ4CkCFCx=+QrJABEEQ@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, 2026-12-18 at 19:57 +0100, Amir Goldstein wrote:
> On Fri, Dec 18, 2026 at 3:32=E2=80=AFPM Alexander Mikhalitsyn
> <alex@amutable.com> wrote:
> >=20
> > On Fri, 2026-12-18 at 12:20 +0100, Amir Goldstein wrote:
> > > From: Chris Mason <mason@kernel.org>
> > >=20
> > > A missing permission check for system.* xattrs can let a task
> > > copy up
> > > files that it doesn't own, and change xattrs that the upper fs
> > > reserves
> > > for the owner.
> > >=20
> > > overlayfs works on the layers with the mounter's creds, so it has
> > > to
> > > check the caller on the overlay inode first. But
> > > xattr_permission()
> > > leaves system.* names to the filesystem, and only the POSIX ACLs
> > > get
> > > a
> > > check, in ovl_set_acl(). ovl_other_xattr_set() passes the rest
> > > on:
> > >=20
> >=20
> > Hi Amir,
> >=20
> > > =C2=A0=C2=A0=C2=A0 vfs_setxattr()
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 xattr_permission()=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 0 for system.*
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ovl_other_xattr_set()
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ovl_xattr_set()
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ovl_copy_up()=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 as the mounter
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ovl_do_setxatt=
r()=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 as the mounter
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 f2=
fs_xattr_advise_set()
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 inode_owner_or_capable()=C2=A0=C2=A0=C2=A0 tests the mounter
> > >=20
> > > The copy up stays even if the upper fs doesn't support the name.
> >=20
> > nit: Isn't this something we want to fix too? For example, by doing
> > probing via vfs_getxattr() before going with ovl_copy_up().
> >=20
> > We already have "if (!value && !upperdentry) {" case in
> > ovl_xattr_set()
> > to fail early with ENODATA (I guess for this :-)), right? We can
> > catch
> > EOPNOTSUPP the same way to avoid useless copy up, no?
> >=20
>=20
> The ENODATA check is for removexattr of an xattr that does not exist
> in lower, so there is nothing to remove. Whether the upper fs
> supports
> a name cannot be answered by lower and there is no upper inode to ask
> before copy up. This is also not specific to system.* - setting
> user.*
> on an upper fs that does not support it also copies up first.
> After this fix only the owner can get to this copy up and the owner
> can
> copy up the file anyway, so it is not a concern IMO. Not stable
> material
> in any case.
>=20

Right, my bad. Thanks for clarifications, Amir! ;-)

> > >=20
> > > The fix used here is to require the owner or CAP_FOWNER on the
> > > overlay
> > > inode first, as ovl_set_acl() does.
> > >=20
> > > Other tasks can no longer set or remove these xattrs on a fuse or
> > > NTFS
> > > upper fs. Where their calls failed with EOPNOTSUPP, ENODATA or
> > > EOVERFLOW, they now fail with EPERM.
> > >=20
> > > Fixes: 1175b6b8d963 ("ovl: do operations on underlying file
> > > system in
> > > mounter's context")
> > > Cc: stable@vger.kernel.org
> > > Signed-off-by: Chris Mason <mason@kernel.org>
> > > Signed-off-by: Amir Goldstein <amir73il@gmail.com>
> > > ---
> > > =C2=A0fs/overlayfs/xattrs.c | 8 ++++++++
> > > =C2=A01 file changed, 8 insertions(+)
> > >=20
> > > diff --git a/fs/overlayfs/xattrs.c b/fs/overlayfs/xattrs.c
> > > index acc54f6138ef5..8f3d3f51fbeeb 100644
> > > --- a/fs/overlayfs/xattrs.c
> > > +++ b/fs/overlayfs/xattrs.c
> > > @@ -222,6 +222,14 @@ static int ovl_other_xattr_set(const struct
> > > xattr_handler *handler,
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 const char *name, const void *value,
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 size_t size, int flags)
> > > =C2=A0{
> > > +=C2=A0=C2=A0=C2=A0=C2=A0 /*
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * The VFS leaves system.* to the file=
system, and the real
> > > filesystem
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * only gets to check the mounter's cr=
eds.
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 */
> > > +=C2=A0=C2=A0=C2=A0=C2=A0 if (strncmp(name, XATTR_SYSTEM_PREFIX,
> > > XATTR_SYSTEM_PREFIX_LEN) =3D=3D 0 &&
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 !inode_owner_or_cap=
able(idmap, inode))
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 return -EPERM;
> >=20
> > just in case: For XATTR_SECURITY_PREFIX we just want to rely on
> > security_inode_setxattr(), right?
> >=20
>=20
> Right. It's just system.* that is not checked by vfs.
>=20
> > Despite these 2 questions this LGTM. Please feel free to add:
> >=20
> > Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>
>=20
> Thanks for the review!

Happy to!

> Amir.

Kind regards,
Alex
