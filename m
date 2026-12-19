Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797688894;
	b=LLKojH7CPn1UfQgJlIsVdtg6egiIxo3KZfJLXBYo2bQ8PCk+oBdtWDEWPIHVgThhtBmB
	 yE6Cl9Pv9yMTuBJ8gUlvnfkypPL5cr7bCeWxwQKai9ZQC9OVFZythOe1OiqZBYeD2RkLY
	 0C6rlIecFOlCegCIfiLLzL39R4y+GEZEiY1/CkAdj57n6+r2npA9MlLSw3xiSS7r19Yua
	 lGZIan7P4vpUryl+NQXvQ9mU2ah/pYSqA46TkSzTsMLXaLSokbSrXYZrlk8HMttOEHdqw
	 a7jEA+b3CHynxpGJ7yfnAahTMK7+siNP/nyQFPHjx98A9nv0e89JvpLWv68PJgkDkxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797688894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=2o6pVyj8bjC8YaTJn8acIDGWXfCPh0+JdC5zkMB9yss=;
	b=T/F1k6O07QiRk5HfE+KRm+Eb2Qj5dLS5X1/VZdhngBSqkZ6mK8YvYsguN4cJlXI2eh7A
	 XG7ckQSiJC5Av1kKlmlsVqE3Lm5NJxZUcpqJ/7bpn91Mv+aIZRi9YNGVPtsLEZ4d+R3Xt
	 qLShJaV5bBUsc3dauyvrr3yrlvvMljMnSf0CuxTLDY7Ih0CwFodC2RjM+Wy249DaOWXmI
	 5P5NnfnYYdRX5X+Fz1OBX1Snsg6Bx2vx9F/p/ESOADNuAzgsiIgOFGlqsqrXDfFnE2wnl
	 EMwZderePI8nlMpHFrnPVJNlDHTd3VLJ5lOvJdD3PXYi6pJxTS61cVctvbSW3GOMsZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="P/gFk4yM";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 793C2606A32F
	for <linux-unionfs@vger.kernel.org>; Sat, 19 Dec 2026 14:01:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 793C2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P/gFk4yM
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so3616622a12.0
        for <linux-unionfs@vger.kernel.org>; Sat, 19 Dec 2026 06:01:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797688893; cv=none;
        d=google.com; s=arc-20260327;
        b=fULQWnz3x9t9LMj4YtBi3KHIqXgv5KL2b/ECjy6EWkSts3OHbmw/vEG8snZEzFI03U
         AUnd4WGzmUtmbrInEzrDD5MWaFULbh1AmTIRu/iUm2iQQtFbn4WIPLhqBfCODnz5q3VI
         3X4395UQOtnhgSGw2VrVd4zP/9+eIuN7DtTzwB+1F78G7t8kcTbt9Pa4wzpXVJ68CxKu
         cbW6ma2osHD0pSvd9J1nmRIDeDQ+Sze7qdhA1X8sLU1HfJRnWnKL1DtkX1WerYr8U5U9
         OT47FXK03MEU0wzGxrxe4/f2KXlhz6Wh8zsiQUpzhz2w5WTZQ3RpFmxh5C3tI8weIklA
         gkBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2o6pVyj8bjC8YaTJn8acIDGWXfCPh0+JdC5zkMB9yss=;
        fh=4AO0NR1fXvrtSiiTplvW45S+nhEgGU4t9Z1Aiwk+Xl4=;
        b=iL0Q3halK2CiU/3nFe1UzV9N992O/XOWtAlya1txJ3f/wuv4sC/YJ18oTlvp87yxDH
         u9esw8DrU8ox0rrzx3JGdEyHxjthTR7HI5BNB+atXm2X4s3bABY8Aniy8Q67Xaj3PKN3
         G1t649HaGiJGxmjMRtbPvQO6A12ISnD77WqCMpny+javMt3MGEfDzVVOEaiuREQBb3h4
         M+Y5AMPTvxH8Vajs6NCvORPiy4KGoc18d4O4sSK8ZCTMX+e0ZMJ7Za4m5EQzct+BfF7e
         6TxzTGhr8NN12+xk9EoqnN4/FrLKqELv8P1oVClhs6nxaSQZir/wE/E08rsXlCAsEMu4
         3MmA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797688893; x=1798293693; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2o6pVyj8bjC8YaTJn8acIDGWXfCPh0+JdC5zkMB9yss=;
        b=P/gFk4yMiautnl/2EPCJX6vmpRZ7fymiMZbkOctrQxTDFrPGIZLKsIdVdS5lqNBLLD
         DVomkb0lXFaVigRkOCYxmi7d1NOKVo2W/LUdMa6tK8wRMr4lDW0ghSIVr/Exwv+EMffY
         jFPuGhznJ0q9OSucg7nZl7C8x34Ja8lF0rjDU6ccLsvYEfUYFk5AcW7TPCQguMhacLzM
         BMdVVIb5Bk3npaRG6FM1mvmYz/z9K5kr+YYhU+bRVZhDHrl/m9gr2QJhafdxkymzXNxy
         R4/8ZqUiQhzx+FYxZqtRP+iaGfIQlTn6yZ62qFxRdLdq2MnKYgPmikd6RYp8NCyG84K0
         CUPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797688893; x=1798293693;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2o6pVyj8bjC8YaTJn8acIDGWXfCPh0+JdC5zkMB9yss=;
        b=ta6651kctDylFekUkp5rdcZA5My/4f7lRX1TZ2mAKmEFg3oI5OaGWLwY2MAfFjpN9a
         hOVihVX+RjNAItmQDMeA6N+zMhZwOzOfKFi6dvm0ZieYl+ruPHG9ZV3bv0MUTEXFVRS5
         kbk+01avvFZ4bFjhr+FDkXkkERt2Kdv6jS33snMuIALxkWgFzraQeP4hyjM6HTMfJzjf
         MpiJ1kAsLEA+lXxakOmR8dsuX936m0rHcTHcX5W/ChlSeRUUm095f67kCHmX/WoIZF9o
         CPVG3+XiNwa4psaGCzTH4XK0GUxJgr3f1sCYa/R5nK3MvYchhEwQxbElvk8bDh1QPbXZ
         9lPg==
X-Gm-Message-State: AB4q+uF7M1+IY+dAtfP1KJf0IhzAn0sN0LjQ8xQHpoagJ1kRFR8u5afW
	j8jj7tqaKJwEW73PlEJCdPsbu/2n/BBGPQbeyZUhTIHUDqKYGYilFwBynwPKHAANJW7M0IYHOjz
	g7wE2ylnWYqOzrOtBCipIyywMHYzId6LYij2J5iYg1g==
X-Gm-Gg: AZFdTZd1aBn2VQGJPlNaAV19w8sR2c44qsPH8RvlQd6LP5UEsSXceKcdEVCHrOVkn7B
	EI9fnRHktB/YRUKDDPWqUdC+ZIHaDwUJMEbF6e1rEpTMJ+pACSixfJbqGyJkSJNaaKNSHJxoJA0
	VSC9bOlJO3ta+yI9UYs9Tv2X/f7pCfHfmJwnaAt9JlIHS/mZDumzQs8JX/RdnoFpMXp0gsj9Ru1
	dXo7Fgh92yVfx2HHd8kVyJqtIKWqgKAr2H8pvvnKNB//HyQOB19mu+6OLJOkvZOs0ome0FwRk0b
	NSUxiqxBJRzhQ9IkzUShwQSeRPdyxUUh2sCoHHN866dKBQAJzpzw3p4W3HOrALd4reb6Qydip8/
	yLMXLl6/LY6gSq1F4hdVhwY95J2tBSlk7xUvAmKURdPmiVrScC+bjwuNazBNodg8HoX1cpmvhwt
	6IpL6EtvxePmmgWPM=
X-Received: by 2002:a05:6402:c4c3:10b0:6c8:7f3a:5a09 with SMTP id
 4fb4d7f45d1cf-6ce613e50e2mr514307a12.1.1797688892243; Sat, 19 Dec 2026
 06:01:32 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214121529.1640-1-rinkairinne2.28@gmail.com>
 <CAOQ4uxjo8PWXongNAE+PZA7rD0+OHNVQeeXskA0AZTq8UZ6qKQ@mail.gmail.com>
 <CALKwNC-fjjyg9OgRuZ_+PAXEK-MWr9EM7nEHzdzYootpWVozHA@mail.gmail.com>
 <CAOQ4uxi4YW-PeaK7JUhE7Qg71f3HgYpAg-JiPQ2AnBuYNV4hVw@mail.gmail.com>
 <CAOQ4uxjSZ0ux=whLUvWRNxMD=zRtvUizeiuS2rj6=NTHoGcksg@mail.gmail.com>
 <CAOQ4uxgRbve07+RH5TvY6Re_pFh2x6DkA=+LxAXq4pqN6THhHg@mail.gmail.com> <CALKwNC_2oB51LUGQLRSs5igN6Ah_uvU_QuET=APbZdCD3xrFXA@mail.gmail.com>
In-Reply-To: <CALKwNC_2oB51LUGQLRSs5igN6Ah_uvU_QuET=APbZdCD3xrFXA@mail.gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 19 Dec 2026 15:01:20 +0100
X-Gm-Features: Aa3M54oAPoz6tL-MC7Vvht9iTPvTKJBC5g8SPNvBHPlHc7-RR_4Sq_Jl1o3bCj4
Message-ID: <CAOQ4uxiKDq49ionmR-S4Pfs-x5eSF6hv7E2bs3H4ZjPa-GNVdQ@mail.gmail.com>
Subject: Re: [PATCH v3 0/3] ovl: keep one overlay inode per upper inode after
 copy up
To: =?UTF-8?B?44GY44KD44Gj44GP?= <rinkairinne2.28@gmail.com>
Cc: overlayfs <linux-unionfs@vger.kernel.org>, Miklos Szeredi <miklos@szeredi.hu>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 6:18=E2=80=AFAM =E3=81=98=E3=82=83=E3=81=A3=E3=81=
=8F <rinkairinne2.28@gmail.com> wrote:
>
> Hi Amir,
>
> Thanks, I went through the sashiko review. Most points look valid to me
> from reading the code. Two of them affect the approach itself, so I would
> like your opinion before I write v4.

This discussion has become too important for the public to have privately.
There is nothing private in here so I took the liberty to bring it
back to the list.
Below quoted my "redirect_dir=3Dorigin" proposal which is needed for contex=
t.

> > > On Thu, Dec 17, 2026 at 2:08=E2=80=AFPM Amir Goldstein <amir73il@gmai=
l.com> wrote:
> > > >
> > > >
> > > > Note that this approach has potential to solve another issue,
> > > > not only the two inodes after copy up, but also stable st_ino
> > > > across evict and mount cycle, which origin is meant to solve.
> > > >
> > > > In theory, granted that admin opts in to preserving st_ino on copy =
up
> > > > when decoding origin is not possible, treat non-metacopy copy up si=
milar
> > > > to metacopy copy up: with the opt-in we ALWAYS write a redirect on =
copy
> > > > up, we update it on rename and link as we do for metacopy files, we=
 DO
> > > > NOT remove it after data copy up, and lookup continues to follow it=
 to
> > > > the origin.
> > > >
> > > > Lower hardlinks are not solved by this; same as with origin, they s=
till
> > > > get the upper st_ino unless index is enabled.
> > > >
> > > > All this is very much hand waving and I did read the code to confir=
m
> > > > everything, but the basic concept stands - redirect could be a repl=
acement
> > > > for origin, when decoding origin is not possible, same as for direc=
tories.
> > > >
> > > > The implication on users is probably minimal, unless the unpriv con=
tainers
> > > > maybe becomes more commonly used, so I would not want this to over
> > > > complicate the ovl_lookup code. But perhaps if the code is written
> > > > nicely, all pieces of the puzzle should already exist for directori=
es,
> > > > so maybe it won't complicate the code too much. I hope.
> > > >
> > > > For opt-in I would choose a new redirect_dir mode, stronger than
> > > > "redirect_dir=3Don":
> > > >
> > > > Mount options:
> > > >
> > > > - "redirect_dir=3Dorigin":
> > > >     Redirects are created and followed to the lower origin.
> > > > - "redirect_dir=3Don":
> > > >     Redirects are created and followed for directories and metacopy=
.
> > > > - "redirect_dir=3Dfollow":
> > > >     Redirects are not created, but followed.
> > > > - "redirect_dir=3Dfollowdata":
> > > >     Redirects are not created.
> > > >     Only redirects from lower to lowerdata are followed.
> > > > - "redirect_dir=3Dnofollow":
> > > >     Redirects are not created and not followed.
> > > > - "redirect_dir=3Doff":
> > > >     Redirects are not created.
> > > >     Which redirects are followed depends on "redirect_always_follow=
" in the
> > > >     kernel/module config, on data-only lower layers and on the "use=
rxattr"
> > > >     mount option.
> > > >
> > > > Good luck!
> > >
> > > Forgot to say, if you do decide to follow up with this improvement,
> > > Please keep the fix for the race in patch 2 independent of the new mo=
de,
> > > so it can be merged first.
> > >
> > > You can also defer this work to another patch set.
> > > For this "new" feature you would need to also update
> > > Documentation/filesystems/overlayfs.rst and write some fstests,
> > > both very important skills for a newbie kernel developer.
> > >
> > > For an example of what that looks like, see the test that Giuseppe
> > > wrote for the recently added "redirect_dir=3Dfollowdata" mode -
> > > overlay/090 and the
> > > _require_scratch_overlay_redirect_followdata() helper in common/overl=
ay:
> > >
> > > We might also consider auto converting redirect_dir=3Don to redirect_=
dir=3Dorigi
> > > in current situations where default index on is disabled (e.g. userns=
)
> > > similar to auto enabling followdata in some situations.
> > >
> > > Thanks,
> > > Amir.

>
> 1. Rehashing a live inode (patches 1 and 2) is not RCU safe.
> remove_inode_hash() uses hlist_del_init_rcu(), and __insert_inode_hash()
> right after it overwrites i_hash.next with the head of the new bucket.
> ilookup(), find_inode_rcu(), find_inode_by_ino_rcu() and iunique() walk
> the global inode_hashtable under RCU and do not retry on a miss, so a
> reader on the old bucket can be diverted and miss other inodes, of any
> filesystem. So please don't take patch 1 as is.
>

I never had a good gut feeling about it anyway ;)

> 2. Moving the key while the inode can have other upper hardlinks races
> with a lookup that is already in flight. If a lookup of another hardlink
> reads the metacopy xattr before the data copy up and calls
> ovl_get_inode() after the rehash, it misses the inode and creates a
> second one without OVL_UPPERDATA. A later write through that name copies
> the lower data up again, over the new upper data. I think this also
> applies to the sequence you suggested (remove metacopy, rehash, remove
> redirect), because the lookup computes its key from xattrs it read
> earlier.

True.

>
> For the metacopy case, I would like to try your approach without the
> rehash and without removing the redirect: set an absolute redirect on
> metacopy copy up when the origin cannot be decoded, keep it after the
> data copy up, and let lookup follow it for a non-metacopy upper with no
> origin. The key then stays the lower inode and nothing moves. If the
> redirect cannot be set (redirect_max), fall back to a full copy up.
>

OK, but there are some caveats.
Following an absolute redirect costs, so it needs to be opt-in e.g.
redirect_dir=3Dorigin.
We may choose this mode automatically for fs without origin support
but ONLY if the user hasn't explicitly specified another redirect mode,
so there is a way to at least opt-out of this cost.
NOTE that userxattr do not allow redirect_dir=3Don nor metadata at all,
so the metacopy case is narrowed down to lower fs without fh or bad uuid

> For the non-metacopy case, including userxattr mounts where redirects
> are not allowed, I see these options:
>
> a) Do not hash by the lower inode at lookup when copy up will not store
>    a decodable origin, as for a lower hardlink that will be broken. The
>    inode is then hashed only once, by the upper inode on copy up. The
>    cost is that in such mounts an inotify watch on a lower file that is
>    not copied up can be lost after its dentry is evicted, which is what
>    764baba80168 fixed.
> b) Keep hashing by the lower inode, and add a per-sb map from the upper
>    inode to the overlay inode for these cases, which lookup checks when
>    it finds no lower. Nothing moves in the inode hash and fsnotify keeps
>    working, but it is new code.
> c) Wait for an RCU grace period between the remove and the insert. That
>    adds a synchronize_rcu() to every such copy up, so I don't think it
>    is acceptable.
>
> Which direction would you prefer?

Go with (a) please, because it meets an important principle:

Corner cases (*) should not complicate the code.
If we can deal with them as an existing case (lower hardlink) this is bette=
r.

However, please take care about this:

        if (bylower)
                ovl_set_flag(OVL_CONST_INO, inode);

Today, bylower means two things which are always aligned:
1. node stays hashed by lower
2. st_ino is const across copy up

For lower hardlinks (no index) both are false.

For the new case, 1 is false, but 2 SHOULD remain true.

Consequence: inotify watch still broken, but applications
that rely on stable st_ino of an open file do not break.

(*) Now let's say that rootless containers are not a corner case and
people do really need this to work.

After a simple patch 1 with modified (a) with Fixes and cc stable,
we can consider an improvement, a simplified form of (b)
upper to lower index -
unique st_ino is promised with ovl_same_fs() or with xino, so in
case of ovl_same_dev():
- hash ovl inode by the ovl i_ino instead of by the real inode
- without origin support, we currently anyway store a null (empty) origin x=
attr
- define ovl fh flag OVL_FH_FLAG_XINO,which implies that fid[] is 64bit ino
- ovl_check_fb_len() on old kernels already treats this the same as null fh
- compute i_ino with ovl_map_ino() before hashing ovl inode
- if by_lower is true, store i_ino in origin xattr instead of null fh
- on lookup we anyway always read the null origin, so we will
  also *consult* an xino origin for existing hashed inode
- we never trust xino origin so we can allow it with userxattr
- we lookup and inode by xino origin and if we find one we compare
  its real upper to the upper we found on lookup

> I will fix the other points in v4:
> the origin xattr that is not stored for a symlink with userxattr or with

near zero consequences not hashing lower symlink with userxattr

> noxattr, the origin check in patch 2, and the selftest issues.
>

I'm not sure, but I think the origin xino plan also deals with
the metadata case?

Having written this plan down, it doesn't sound so bad,
so assuming you do not find any flaws in this plan, I will be happy to
get it as patch 2.

XINO_AUTO is almost always a good idea.
The only reason it wasn't enabled by default is:
"The mapped 64bit inode numbers might not be compatible with applications t=
hat
expect 32bit inodes. If compatibility with applications that expect
32bit inodes is
not an issue, then it is safe and recommended to say Y here

Once we have implemented origin xino, we document the benefit that
it brings to rootless containers in Kconfig and in overlayfs.rst  and it is
up to distros and container runtimes to pick this up.

> These conclusions come from reading the code with the AI assistant; I
> have not reproduced the RCU or the in-flight lookup issue.

It's always better to have code for which we do not need to prove
that there are no data races ;)

I like the shaping solution. I hope it works out.

For the simple patch 1 fix a sefltest is probably the best
as you sent in v3.

For the origin xino, proper regression tests in fstests are needed,
probably variants of the existing xino tests.

One thing I was thinking about - adding userns support to
unionmount testsuite, which has a setup step and run step.

Then it is a simple matter of cloning the fstests that run, e.g.:
_unionmount_testsuite_run --ov --xino --verify

To something like:
_unionmount_testsuite_run --ov --userns --xino --verify

And we can easily get test coverage for all the test variants in
rootless containers.

Apropos containers, if you take on this task, please consider
also implementing and testing idmapped overlayfs:
_unionmount_testsuite_run --ov --idmapped

NOTE that this is idmapped overlayfs, not idmapped layers.
Those can already be tested by setting IDMAPPED_MOUNTS=3Dtrue.

Thanks,
Amir.
