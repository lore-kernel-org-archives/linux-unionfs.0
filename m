Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797514238;
	b=jzSFOSjWRWcRR7AYRG4flnyB5pcR5ll7qjrvx4tpt+s+RP+FJVuC+SYK6ZPbXnvDQHBr
	 INsUX4d11MQ9g8YRt8i/i9io361PHw3iQ6FbMqZgY2J3zENb/nMaJp1PYDUAsAafvb6zU
	 V/WU1OgEqgHYmzJj5zc0gncGt8ynzsRdM3eFb4WGYGb5fLrXNUN2rchxsRGF1sIckPOzg
	 m0uRFlXsoKCMvo7biTXgS3SP4cUw6sUAu1wF2eX9up0K8n6kP+4RdsTficbQJ/B+TSfiO
	 hIlcQL6E6A3+QcHvpy3nprXSF0lrUI2Za2CnEh1n+/+ejs4/t0I8fR/BNUCC3dh36Qg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NZ4PlmiiwGng7T6L2kVea37UED7tjcoKUvH8iXy5bTE=;
	b=h/0e4lG6hWxz9GMAT3P/y9hLa2ekQfs75yWIC5X+7Kx0a0LeD/IRm/UgsdkIx3HV2luo
	 kh1sOvT0PleYetxaTbgKJf91s/HH4Ut5Rztq80pnubhjrg8OCkgIdlJ0zADBbIPi2i8xj
	 QeGyKHgEBR9lObTngloIP8CMSN5a3sagp4gXRDrUHrH6c0zh/0NDYA9gBNOLoyzjiVTVp
	 ikMqEf4zEXhBazbr6VjynNvOKRUBXr/Ga07se9yjZjKsJ4it9G/dF9J7xd0SR0vhw+xmb
	 +eNEFaIig8XNzH1qtPNshG+cLHdAcb248Dv4zZ24YXLaAa97ezpmUoUqnqgTuv8TIwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="J/iFSt5D";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 692EB606A323
	for <linux-unionfs@vger.kernel.org>; Thu, 17 Dec 2026 13:30:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 692EB606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J/iFSt5D
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so809215a12.3
        for <linux-unionfs@vger.kernel.org>; Thu, 17 Dec 2026 05:30:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797514236; cv=none;
        d=google.com; s=arc-20260327;
        b=NoCQuXWigojGV4acxXJgI63LzsqwlwvbzZVHajGK0BSo9nN3mdTXZskB7liKuCrhMk
         IIRxf0aw877rTTwBegah8TdmORCP4smyq/ewv6k7UJRzVsO4ExKxf8+whj14uWtI2how
         IZ6hTWg2irCjWnVD5uSlxmsxJaAVSWVWfMpUFjTNbiemECv0LijFA5YRHKqXKPoxegBn
         fbsIuX7XHJYoliWQO+vZCo1RXUDf5fZbSrFeFGfi7KIY9HgodiJre2tYRmDdvl6Hw5sL
         nAwQsqukx+GXbvmQ+h2nqO1Kgkwh3unaW9mCmwZmtj1VYJDWFy2WqD79bGL1fB+ANanq
         HW7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NZ4PlmiiwGng7T6L2kVea37UED7tjcoKUvH8iXy5bTE=;
        fh=s4TcbK2DcATl6Ejxr23ABKbwjp6yU70k6nmoUDvje/I=;
        b=bfGqASzy+WiKlk5vbDic6XCpIitsl3KC7QirbdR8pK2DMpxx77b9ppsfSpS68fRZG9
         K+ADE8H6P+Mx4T/7gMh7EAWR0AExDp4NEFnGiHJyLwZXaa3Jrv2PpGIYRnnb7CLy2Xxz
         7FMzYYXQxO4tLu21Lc3oWAgFJHvh/rqq9ixLMu0zV14koG1oZl/BArRexxtGsdkamcEv
         UDrVksYEY27PgjkzqehL6C3hjyULg+OdQHfHHDMmiDQrgyeAappFqRq3S9AL5p0x9KHi
         yh0s3OCWWnjRDhS1RUk3mrk5JcG8ybw2wtXGLqGJQfpO7sqw+jPKvyE1lHLyQ67PIPco
         HaEw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797514236; x=1798119036; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NZ4PlmiiwGng7T6L2kVea37UED7tjcoKUvH8iXy5bTE=;
        b=J/iFSt5DoTOIBMEiHw4kAMG9Tk+A8zlyfFeVI8C/o7ItBbDfPkZc7V3Dj4HVz+LwNR
         Xyc5B6SiRAZpcomU7FKD3KSP/ZkAiM2a9VavYrGVgj2teuXnRTv5gg+UpGWLsGV+zzgd
         fBQcR0qOwGqwPXqtSdlQDMZwqZo35jGke/hoFdBuFtXt/r9ydEckWwzVzpYAwHc/baQ3
         LAhd+/Nn+Szcz7rKq3MJRoZ1Y37CrIL+XTfB3N8Jk6tItf2X+YAGwYnFHd6EdNYT2LiT
         JjG1IUTVaWEjy/ttg0ztl6123ozGOik9/+YLXfsbhnrZFL7faQdHpxbhIoeavxQwm2Qz
         u7wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514236; x=1798119036;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NZ4PlmiiwGng7T6L2kVea37UED7tjcoKUvH8iXy5bTE=;
        b=g4ylArOyllMfbznvCZTUT3D83Xx1Y7GPYpzIOFeJKaZhOxeJ1XELeVA+Zj0/LS4RpC
         yQp0uBqmRIEiJM6RhjLf+3I/ZHGITv5jO2G8zHeceTL9c1veVOv4szO+qaXiG22x2Hqy
         KVbgTEkAJ4kHR3/wpkmQUd9uqekhbTojSZkDUbWC4RnpAbLy6haQruX3IqLDhk8rvoCT
         B62fKMdKj6A25eVKdUTqerfLOojan56M1QEgpRbVIirD69Xt7bghpBMIiB/rDPEw1fPO
         x602/EkWJnsafF1Rjt+1in3jOmyDZzudyGJJ0DYVtHgxAoYF7eEHd6NskFKRWrENkUeS
         /9EA==
X-Forwarded-Encrypted: i=1; AL+hErHCaG6QqAPlIAh6cFVYwYwA4JfxY7kh3/xKtbfGsz6vZYxBalKUH+a78UGJWQFQhx1WPGTLfOBLX/Jdv93O@vger.kernel.org
X-Gm-Message-State: AB4q+uF1KazPvD4/VyyYtgioOkSSDvGi7HK6u9PK6uixDF4GtoqyK0O8
	nJpBsCSBryf71sq6OS6JknRXuVozDkUQIDz+ESewPWyUPIpgtpxnMFd6yT323jiX/KyZbo9IrR8
	ztYBePTrvG/5ZaHfhjL5j7UdFVsOnNP0=
X-Gm-Gg: AZFdTZf3mycroZOXSAeKxgJ+odRAw8h/0E72/SiXQznmEMQ97kOI8YLSmX0bZDRuu0u
	8ufdfwC2+iSRz/Z5DsdcnZDzSNgDZcmMlg4byYXIpz0dzRMKn8dRvky4gX89/o2TVGCqx0AlpYZ
	FtVyn4SqiE3kJOZDIX+cSwJxLgT/Ni/Buf+edYy55yAQm5CQ+rpC/2XHnvJPoIaCXR4ofV46IRL
	rbVBTTngu9VBLXcRhCbirw4ybFfG4e+OOjkhqj2gy191EPmROMFDIsXEQocdCibDIsKvrFs/dCO
	PE7FcidNCj7TO0pP81OoRFtpdgXVvENkuNJZRwDOntGYJ1fmXHYTdbwfm4Knl4V9909bfzod3W4
	X3WxrNxgTIlDkE759wZ91lotNSbuhlnzpIdKagQ3U+5Y3JUy8NcCvc7BatZobTiRU/uK+VcxdmM
	KvsDi/cR8WA+tj1EA=
X-Received: by 2002:a05:6402:2489:b0:6ba:12e2:46f2 with SMTP id
 4fb4d7f45d1cf-6cb339213aamr1276558a12.8.1797514235263; Thu, 17 Dec 2026
 05:30:35 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214052929.3854084-0-zlang@kernel.org> <CAOQ4uxgf8wR+kvPNPoDy2mmXREqc2CsPKsc7tnhqeTaKjneOcA@mail.gmail.com>
 <ayPKWRLsooCE3HGs@zlang-mailbox>
In-Reply-To: <ayPKWRLsooCE3HGs@zlang-mailbox>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 17 Dec 2026 14:30:23 +0100
X-Gm-Features: Aa3M54oyXVZga5Q65Jy79gw7OkY64_kKBsAXNU0ZjtFr2qukCFfWJUW0cvSRG2Q
Message-ID: <CAOQ4uxgpWSEmBS=VTg+psVLowv9oXuc-=A9mByGBnoSR1_G-Rg@mail.gmail.com>
Subject: Re: [PATCHSET 0/3] fstests: generalize overlay base fs architecture
 and add nfs support
To: Amir Goldstein <amir73il@gmail.com>, fstests@vger.kernel.org, linux-nfs@vger.kernel.org, 
	linux-xfs@vger.kernel.org, linux-unionfs@vger.kernel.org
Cc: Theodore Tso <tytso@mit.edu>, Luis Chamberlain <mcgrof@gmail.com>, Jeff Layton <jlayton@kernel.org>, 
	Chuck Lever <cel@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 1:04=E2=80=AFPM Zorro Lang <zlang@kernel.org> wrote=
:
>
> On Wed, Dec 16, 2026 at 07:50:17PM +0100, Amir Goldstein wrote:
> > On Sun, Dec 13, 2026 at 10:29=E2=80=AFPM Zorro Lang <zlang@kernel.org> =
wrote:
> > >
> > > fstests currently supports managing an underlying base fs only for
> > > overlayfs, hardcoded around OVL_BASE_* (OVL_BASE_FSTYP, etc.) and
> > > FSTYP=3Doverlay checks.  This patchset upgrades that overlayfs-only
> > > mechanism into a generic upper/base fs architecture and uses it to
> > > add managed nfs support ('check --fs nfs').
> >
> > Zorro,
> >
> > I like this very much.
> > The generalization is so much nicer than all the scattered if overlay
> > conditions.
> >
> > I won't really be able to review the patches one by one, but I skimmed
> > over the diffs of each patch set and they look very nice.
> >
> > I also ran a quick overlay run and found no regressions compared
> > to the baseline, so feel free to add Test-by and/or Acked-by for the
> > overlayfs parts.
>
> Hi Amir,
>
> Thanks a lot! Generalizing the base fstype is something I've been wanting=
 to
> do for a while. Initially, I planned to fully abstract out the base fstyp=
e
> layer with BASE_FSTYP, BASE_*_OPTIONS, and corresponding helpers, complet=
ely
> symmetrical to FSTYP, *_OPTIONS, etc. However, during development, I real=
ized
> that approach was overly complex, had too wide of a blast radius, and wou=
ld
> break a lot of existing usage.
>
> So for now, I'm trying to preserve existing behavior as much as possible =
and
> keep the changes manageable, and we can revisit further refactoring later=
.
> Since overlay is the most affected by this change (followed by tmpfs), ge=
tting
> your confirmation is a huge help.
>
> I'll wait a bit to see if there are any review points from the NFS side o=
r
> others, and if not, I'll look into merging this into mainline with your
> "Acked-by".
>

One thing to note about the blast radius.

This change also affects test runners which are built around fstest,
such as Ted's fstests-bld.

I had to apply this minor patch below to fix it.

I imagine other test runners such as kdevops might need minor adjustments,
but this is worth it.

FWIW, both fstests-bld and kdevops already have their own support
for testing with local nfs server and AFAIK the nfsd maintainers are using
kdevops for CI nowadays.

Thanks,
Amir.

commit 0a2d0d6045949399aa39739df9893f126ed9370e
Author: Amir Goldstein <amir73il@gmail.com>
Date:   Wed Dec 16 19:03:47 2026 +0100

    test-appliance: export BASE_FSTYP for overlay

    fstests is generalizing the overlay base fs config into a generic
    upper/base fs model and renames OVL_BASE_* to BASE_*, without
    transitional aliases. Such fstests ignores OVL_BASE_FSTYP and only
    finds the base fs type by probing TEST_DEV with blkid.

    Export BASE_FSTYP as well, so the base fs type stays explicit with
    the new fstests. Keep exporting OVL_BASE_FSTYP for older fstests,
    which never read a plain BASE_FSTYP.

diff --git a/test-appliance/files/root/fs/overlay/config
b/test-appliance/files/root/fs/overlay/config
index f252a70..422f78e 100644
--- a/test-appliance/files/root/fs/overlay/config
+++ b/test-appliance/files/root/fs/overlay/config
@@ -100,6 +100,7 @@ function setup_mount_opts()
     fi
     export OVERLAY=3Dtrue
     export OVL_BASE_FSTYP=3D$BASE_FSTYPE
+    export BASE_FSTYP=3D$BASE_FSTYPE
 }

 function get_mkfs_opts()
@@ -136,4 +137,5 @@ function reset_vars()
     unset OVL_BASE_SCRATCH_MNT
     unset OVL_BASE_TEST_DEV
     unset OVL_BASE_TEST_DIR
+    unset BASE_FSTYP
 }
