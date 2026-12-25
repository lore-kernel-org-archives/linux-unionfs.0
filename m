Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798182242;
	b=tHtFPoi13slTc11JMd8zMyqPTaZXhZSkI2D5FlvVSCzETwpP1wCCMkZcy5Xv0Oh7tiU9
	 LhZlrzKhUV9p0S/ukmv24k4RzoBRhl9QLQbG+xy2dEwWmsZsrRSfgYQsykxeKkZ9iaw75
	 CmpuIWpsaiBVkhwmSblPU6I//kVOv32dMy/CpKcvMOyRWSXbWqitwbK1ptWKMpgM+fkTl
	 X6ZjN6TSEznSlOhQoJ4BbwtyEjJDTb1e1nTxLhC3bWsvQkhxsK/zCuR4wK1jSGI6Rw2tJ
	 jav0ljskOWUi7pU9q/aSelMeE3guuo8oP5lSe4474CM8RjENkwv3ZroGPGV0QVXi2Lg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798182242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=p3fGqKtjV7t7hk7ORE6+fJrvPx/5OmGNbBdGbitAHqo=;
	b=v+IO3leXsg66gPEnyWv2/fUjReXIE/X1XPn5FpY19tWVqAroJ0WLoNV9ll2lxe4yFM6J
	 QYuZqGIiqjhglvI+VafV6IUTdggfnn5FeLYD2u+JjqPfL1CPzP7Gj7YZqGDsleSicmcRD
	 GEwQyGF2epGgtL5MgzyET+NRMenCOLmIO+ujtFL+/MEuc7+20fTjTb0AQlzqIDJrOC8J/
	 vcSnBk0XdI96bxW4VGIn1XKmG0ZCDHxIPCcTMgR4xp17mASni6NBz11WX6iPCj8LMzUzo
	 dM51mOCQWc/TY0ZVvlVYuy+Rte/2hC3NP5vVzGmZDu/osVgKET1df8xadBIFF+GNtGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G8BXXzBd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEF52606A33C
	for <linux-unionfs@vger.kernel.org>; Fri, 25 Dec 2026 07:04:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEF52606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G8BXXzBd
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c5ad0c9d86so2205543e87.3
        for <linux-unionfs@vger.kernel.org>; Thu, 24 Dec 2026 23:04:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798182240; cv=none;
        d=google.com; s=arc-20260327;
        b=Wdqiu+rhf+9DMgOqs7jFA1ZoqlDRfEMxM3bvib4euhnGfYt9b/+HIaarXQS9iin5Ja
         Vs1nCgBKN8+HgN3nXixBjHWy1ufSrri4TynKNGPyUe4eeiZgeaBgproBTeKXSX2zI5hc
         YG7JUFoEQtNvWZ3z/cno8KhSVAwZtxiuycC9M4lcomcA5U+Eo04Bwll2rCC0qoNXI7R7
         d4t4rHVZZ9syoYHRQCjIge5q/rrSaGdpDb1Bbm2XLIaAiVJyKI8R7TzWUIWu3MG8d/0s
         AuzkhM2qDiFpWhvRwj4lbNIkecJCbwyhFk8s+x7G0WvXQOpXJAXYi8OJsWujXhifRmUI
         XkWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=p3fGqKtjV7t7hk7ORE6+fJrvPx/5OmGNbBdGbitAHqo=;
        fh=qApBJ1Ed9FGKtF+lChez9pwGyS/7Ly+jPCdaP8c3vcE=;
        b=Kalsdea+cxZoFYwcPM5qLYdKVPDdXHaA3zYIM88bkUPYZHC3mspFOHuLLjjJtyIj0K
         blAilsvHmRHlqbiAE+k0Q2gjjkZ2HOrdyCiWT1SET+HVqhgYpHidIV1zg/dqHSWd6QgK
         anI1uldAmY4C7bdVlUhAvCgHNZYcIBOaTWEzREQbe54GMJ7kCYMxLu3IyvTH5GvoxVba
         vj4GURCghJ13Mm4Zpv0RbXxevtWYFRZucizl/XulfQBRuV9QXb0Yxkv7v/xSA3+0H9gI
         Ohnx8xGJzJNtC52r+EzeHQpmCnZ1odmCBDqYNuZDmPzSS8k+BwNbOcjhchNdMD733+k/
         1meg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798182240; x=1798787040; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p3fGqKtjV7t7hk7ORE6+fJrvPx/5OmGNbBdGbitAHqo=;
        b=G8BXXzBd3U4S4lnQiRyqzdMrUxNwBPKKHNBP8+QeCaG/1JXFVW3WJeJicHCUmw8rzh
         iN+sYndc+ajwhKi1BjjdfSiLt/8G4t1ie8WdxoBc2H3UOV2M+FhOudQetcs8c9GyMNZv
         /crn06bSeimsy0ctQ+CzNBRV2MZ5RHiuWm6uu1Lugw0rPytrgv2OMf9d+8aoAyTT66Sz
         6jrq35XWv58t0VfYTQxeY8dWGE5r6Yo7yuZ82zLXJ3eLcqWYW6co66ZVW9rwew+zdmi9
         +bj7fGZQAnZW0KKpxTsIgXFpOahradcApJID1H6IEm0Xd6pKPGB/5ANKJM6d60dBJmrl
         GdjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798182240; x=1798787040;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p3fGqKtjV7t7hk7ORE6+fJrvPx/5OmGNbBdGbitAHqo=;
        b=Op4L/G9zMV7kKeta6BJbZQXiCQt2k78Ezsa14KL5YujnoMJ2LjlbvyrMdChP8oKqOP
         oA6qy9b3WSBoZseCRJZoYHeea7lWOBiTBjGoObXXnfuGKAVXNyXs5YgtoDg/kGtDhrvm
         KIE68yiDzuaSCWy+eTUcCZYcJXnm/WHZWIFYeg6eohtD/LDh52Pov5Yemot6YfhpMkaa
         Bhilh6UBlSzC/czlxxQuMkTd3HY6k0vifadW8tsnM7+GoRZi0w10/mWIe6fogXF8vNz5
         aCD9JFU6uaa1JmEjNvqox9MXeURnj7RiOCTu/sBWvGofsRwLQGOo+964NWdrlKuTJ6+z
         y8bA==
X-Gm-Message-State: AB4q+uG77wyqBUYUxxb8KR2VPEI7AFyXsLImUb8MC3/8OTsUuX8AjLS3
	HVZyaO1AZtWhjf9X0bXlWQXAorFLP24Vcmt5uliCGVJnET1+Z9pU5IEdHhcJv8Q6oVFDKY+Lha2
	GhC7sHMoAwECg4rdOtMZx9ddYzfhvWptMfnLEKdBHqQ==
X-Gm-Gg: AZFdTZc4g2Nb+sqUtnEG8p8NKTe8XuSGx0VGCim7Upn52Lebu/+i907rmuG+5EF6Z3b
	lWBz0vds/bQPVfDqBG2NTfRG48hHg3GoU5CHcKFiZRMTMykypVr9BtuKDeOT7CfvuM4MD+A2Xw2
	KFQGTBvrfELPASdYCcNWB3CVb/AnH0XPWRJ/TcXwKp78OLj+r5LhaFB1hoZpRAPiMw7Va6eUjX6
	D/9STRxuuGT+bcwxv25eUcv7APW4YDA7mflICF4gFbNGtKeKJ30MsR0gLoMK6LZh7/sPa1CPmuR
	dKHIB/LuFpXP8UZ2eGpNwu10f2baszU+aIxwYq2M0eWLJpSjJWPWuQECuReZCpIvgTYWu3V7C2y
	NCHeVBqKoUteJ6ziraxRFYMBdwNfkHfU37rSRtFBUc9w+dqL2XTCe0UJ3t5g=
X-Received: by 2002:a05:6512:1109:b0:5c5:1c97:6502 with SMTP id
 2adb3069b0e04-5c5a3ae5926mr2600151e87.2.1798182239310; Thu, 24 Dec 2026
 23:03:59 -0800 (PST)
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
 <CAOQ4uxgRbve07+RH5TvY6Re_pFh2x6DkA=+LxAXq4pqN6THhHg@mail.gmail.com>
 <CALKwNC_2oB51LUGQLRSs5igN6Ah_uvU_QuET=APbZdCD3xrFXA@mail.gmail.com> <CAOQ4uxiKDq49ionmR-S4Pfs-x5eSF6hv7E2bs3H4ZjPa-GNVdQ@mail.gmail.com>
In-Reply-To: <CAOQ4uxiKDq49ionmR-S4Pfs-x5eSF6hv7E2bs3H4ZjPa-GNVdQ@mail.gmail.com>
From: =?UTF-8?B?44GY44KD44Gj44GP?= <rinkairinne2.28@gmail.com>
Date: Fri, 25 Dec 2026 16:03:46 +0900
X-Gm-Features: Aa3M54poyQp6gFYCIvejkUiiskTJO6e8C8U11ik1pz2BLDEo9B6hid7cUePHoho
Message-ID: <CALKwNC-Cftn1XPe9D8e1fFupxT0+-kFMvv_JowVebcug_w-kBQ@mail.gmail.com>
Subject: Re: [PATCH v3 0/3] ovl: keep one overlay inode per upper inode after
 copy up
To: Amir Goldstein <amir73il@gmail.com>
Cc: linux-unionfs@vger.kernel.org, Miklos Szeredi <miklos@szeredi.hu>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Amir,

Thanks for bringing it back to the list, I replied only to you by
mistake.

> Go with (a) please, because it meets an important principle:
> Corner cases (*) should not complicate the code.

Done, I posted v4 with (a) and with st_ino kept constant across copy up.
It also fixes the metacopy case without a separate patch, because the
key is the upper inode both before and after the data copy up.

About the in-flight lookup issue: I have now reproduced it on v3 with a
delay before ovl_get_inode(), and the new data was lost. With the same
delay, v4 keeps it.

> assuming you do not find any flaws in this plan, I will be happy to
> get it as patch 2.

I read the code with the origin xino plan in mind. I like it, and I think
it covers the metacopy case too. I found no blocker, but I have some
questions:

1. i_ino is not always unique. When a lower hardlink is broken on copy
up, the overlay inode keeps the i_ino of the lower inode, so several
broken hardlinks can have the same i_ino. The same can happen on xino
overflow. What about using i_ino only as the hash value, and still
comparing the real inode in ovl_inode_test()? The lookup by xino origin
would use another test function, which compares i_ino and the real upper.
Then a collision only makes a hash chain longer. The other users of the
real inode key, ovl_lookup_inode() and the trap inodes, would need to
compute the same hash value.

2. The mapped i_ino depends on the mount. The fsid depends on the order
of the layers, and the number of xino bits on the number of filesystems.
After a mount with other layers, a stored value can match an unrelated
inode. Comparing the real upper catches this for a cached inode. But if
no inode is cached, there is nothing to compare with. Should we then
ignore the xino origin and use the upper st_ino? In that case st_ino is
stable while the inode is cached, but not after eviction or a mount
cycle. Or do you want to report the stored value as st_ino?

3. xino=3Dauto falls back to xino=3Doff when a layer cannot decode file
handles, or has a bad uuid. These are the cases that need the xino
origin, so without an explicit xino=3Don it would only work when all layers
are on the same fs. Should xino=3Dauto stay enabled in these cases?

4. A symlink or special file with userxattr cannot store any origin, so I
think it has to stay with the solution of patch 1.

I would like to finish v4 first and then try this as a separate series,
with fstests based on the existing xino tests. I will look at userns and
idmapped support for the unionmount testsuite after that.

I used an AI assistant to read the code and to write this mail. The
points above come from reading the code, I have not written a prototype
yet.

Thanks,
JUCK

2026=E5=B9=B412=E6=9C=8819=E6=97=A5(=E5=9C=9F) 23:01 Amir Goldstein <amir73=
il@gmail.com>:
>
> On Fri, Dec 18, 2026 at 6:18=E2=80=AFAM =E3=81=98=E3=82=83=E3=81=A3=E3=81=
=8F <rinkairinne2.28@gmail.com> wrote:
> >
> > Hi Amir,
> >
> > Thanks, I went through the sashiko review. Most points look valid to me
> > from reading the code. Two of them affect the approach itself, so I wou=
ld
> > like your opinion before I write v4.
>
> This discussion has become too important for the public to have privately=
.
> There is nothing private in here so I took the liberty to bring it
> back to the list.
> Below quoted my "redirect_dir=3Dorigin" proposal which is needed for cont=
ext.
>
> > > > On Thu, Dec 17, 2026 at 2:08=E2=80=AFPM Amir Goldstein <amir73il@gm=
ail.com> wrote:
> > > > >
> > > > >
> > > > > Note that this approach has potential to solve another issue,
> > > > > not only the two inodes after copy up, but also stable st_ino
> > > > > across evict and mount cycle, which origin is meant to solve.
> > > > >
> > > > > In theory, granted that admin opts in to preserving st_ino on cop=
y up
> > > > > when decoding origin is not possible, treat non-metacopy copy up =
similar
> > > > > to metacopy copy up: with the opt-in we ALWAYS write a redirect o=
n copy
> > > > > up, we update it on rename and link as we do for metacopy files, =
we DO
> > > > > NOT remove it after data copy up, and lookup continues to follow =
it to
> > > > > the origin.
> > > > >
> > > > > Lower hardlinks are not solved by this; same as with origin, they=
 still
> > > > > get the upper st_ino unless index is enabled.
> > > > >
> > > > > All this is very much hand waving and I did read the code to conf=
irm
> > > > > everything, but the basic concept stands - redirect could be a re=
placement
> > > > > for origin, when decoding origin is not possible, same as for dir=
ectories.
> > > > >
> > > > > The implication on users is probably minimal, unless the unpriv c=
ontainers
> > > > > maybe becomes more commonly used, so I would not want this to ove=
r
> > > > > complicate the ovl_lookup code. But perhaps if the code is writte=
n
> > > > > nicely, all pieces of the puzzle should already exist for directo=
ries,
> > > > > so maybe it won't complicate the code too much. I hope.
> > > > >
> > > > > For opt-in I would choose a new redirect_dir mode, stronger than
> > > > > "redirect_dir=3Don":
> > > > >
> > > > > Mount options:
> > > > >
> > > > > - "redirect_dir=3Dorigin":
> > > > >     Redirects are created and followed to the lower origin.
> > > > > - "redirect_dir=3Don":
> > > > >     Redirects are created and followed for directories and metaco=
py.
> > > > > - "redirect_dir=3Dfollow":
> > > > >     Redirects are not created, but followed.
> > > > > - "redirect_dir=3Dfollowdata":
> > > > >     Redirects are not created.
> > > > >     Only redirects from lower to lowerdata are followed.
> > > > > - "redirect_dir=3Dnofollow":
> > > > >     Redirects are not created and not followed.
> > > > > - "redirect_dir=3Doff":
> > > > >     Redirects are not created.
> > > > >     Which redirects are followed depends on "redirect_always_foll=
ow" in the
> > > > >     kernel/module config, on data-only lower layers and on the "u=
serxattr"
> > > > >     mount option.
> > > > >
> > > > > Good luck!
> > > >
> > > > Forgot to say, if you do decide to follow up with this improvement,
> > > > Please keep the fix for the race in patch 2 independent of the new =
mode,
> > > > so it can be merged first.
> > > >
> > > > You can also defer this work to another patch set.
> > > > For this "new" feature you would need to also update
> > > > Documentation/filesystems/overlayfs.rst and write some fstests,
> > > > both very important skills for a newbie kernel developer.
> > > >
> > > > For an example of what that looks like, see the test that Giuseppe
> > > > wrote for the recently added "redirect_dir=3Dfollowdata" mode -
> > > > overlay/090 and the
> > > > _require_scratch_overlay_redirect_followdata() helper in common/ove=
rlay:
> > > >
> > > > We might also consider auto converting redirect_dir=3Don to redirec=
t_dir=3Dorigi
> > > > in current situations where default index on is disabled (e.g. user=
ns)
> > > > similar to auto enabling followdata in some situations.
> > > >
> > > > Thanks,
> > > > Amir.
>
> >
> > 1. Rehashing a live inode (patches 1 and 2) is not RCU safe.
> > remove_inode_hash() uses hlist_del_init_rcu(), and __insert_inode_hash(=
)
> > right after it overwrites i_hash.next with the head of the new bucket.
> > ilookup(), find_inode_rcu(), find_inode_by_ino_rcu() and iunique() walk
> > the global inode_hashtable under RCU and do not retry on a miss, so a
> > reader on the old bucket can be diverted and miss other inodes, of any
> > filesystem. So please don't take patch 1 as is.
> >
>
> I never had a good gut feeling about it anyway ;)
>
> > 2. Moving the key while the inode can have other upper hardlinks races
> > with a lookup that is already in flight. If a lookup of another hardlin=
k
> > reads the metacopy xattr before the data copy up and calls
> > ovl_get_inode() after the rehash, it misses the inode and creates a
> > second one without OVL_UPPERDATA. A later write through that name copie=
s
> > the lower data up again, over the new upper data. I think this also
> > applies to the sequence you suggested (remove metacopy, rehash, remove
> > redirect), because the lookup computes its key from xattrs it read
> > earlier.
>
> True.
>
> >
> > For the metacopy case, I would like to try your approach without the
> > rehash and without removing the redirect: set an absolute redirect on
> > metacopy copy up when the origin cannot be decoded, keep it after the
> > data copy up, and let lookup follow it for a non-metacopy upper with no
> > origin. The key then stays the lower inode and nothing moves. If the
> > redirect cannot be set (redirect_max), fall back to a full copy up.
> >
>
> OK, but there are some caveats.
> Following an absolute redirect costs, so it needs to be opt-in e.g.
> redirect_dir=3Dorigin.
> We may choose this mode automatically for fs without origin support
> but ONLY if the user hasn't explicitly specified another redirect mode,
> so there is a way to at least opt-out of this cost.
> NOTE that userxattr do not allow redirect_dir=3Don nor metadata at all,
> so the metacopy case is narrowed down to lower fs without fh or bad uuid
>
> > For the non-metacopy case, including userxattr mounts where redirects
> > are not allowed, I see these options:
> >
> > a) Do not hash by the lower inode at lookup when copy up will not store
> >    a decodable origin, as for a lower hardlink that will be broken. The
> >    inode is then hashed only once, by the upper inode on copy up. The
> >    cost is that in such mounts an inotify watch on a lower file that is
> >    not copied up can be lost after its dentry is evicted, which is what
> >    764baba80168 fixed.
> > b) Keep hashing by the lower inode, and add a per-sb map from the upper
> >    inode to the overlay inode for these cases, which lookup checks when
> >    it finds no lower. Nothing moves in the inode hash and fsnotify keep=
s
> >    working, but it is new code.
> > c) Wait for an RCU grace period between the remove and the insert. That
> >    adds a synchronize_rcu() to every such copy up, so I don't think it
> >    is acceptable.
> >
> > Which direction would you prefer?
>
> Go with (a) please, because it meets an important principle:
>
> Corner cases (*) should not complicate the code.
> If we can deal with them as an existing case (lower hardlink) this is bet=
ter.
>
> However, please take care about this:
>
>         if (bylower)
>                 ovl_set_flag(OVL_CONST_INO, inode);
>
> Today, bylower means two things which are always aligned:
> 1. node stays hashed by lower
> 2. st_ino is const across copy up
>
> For lower hardlinks (no index) both are false.
>
> For the new case, 1 is false, but 2 SHOULD remain true.
>
> Consequence: inotify watch still broken, but applications
> that rely on stable st_ino of an open file do not break.
>
> (*) Now let's say that rootless containers are not a corner case and
> people do really need this to work.
>
> After a simple patch 1 with modified (a) with Fixes and cc stable,
> we can consider an improvement, a simplified form of (b)
> upper to lower index -
> unique st_ino is promised with ovl_same_fs() or with xino, so in
> case of ovl_same_dev():
> - hash ovl inode by the ovl i_ino instead of by the real inode
> - without origin support, we currently anyway store a null (empty) origin=
 xattr
> - define ovl fh flag OVL_FH_FLAG_XINO,which implies that fid[] is 64bit i=
no
> - ovl_check_fb_len() on old kernels already treats this the same as null =
fh
> - compute i_ino with ovl_map_ino() before hashing ovl inode
> - if by_lower is true, store i_ino in origin xattr instead of null fh
> - on lookup we anyway always read the null origin, so we will
>   also *consult* an xino origin for existing hashed inode
> - we never trust xino origin so we can allow it with userxattr
> - we lookup and inode by xino origin and if we find one we compare
>   its real upper to the upper we found on lookup
>
> > I will fix the other points in v4:
> > the origin xattr that is not stored for a symlink with userxattr or wit=
h
>
> near zero consequences not hashing lower symlink with userxattr
>
> > noxattr, the origin check in patch 2, and the selftest issues.
> >
>
> I'm not sure, but I think the origin xino plan also deals with
> the metadata case?
>
> Having written this plan down, it doesn't sound so bad,
> so assuming you do not find any flaws in this plan, I will be happy to
> get it as patch 2.
>
> XINO_AUTO is almost always a good idea.
> The only reason it wasn't enabled by default is:
> "The mapped 64bit inode numbers might not be compatible with applications=
 that
> expect 32bit inodes. If compatibility with applications that expect
> 32bit inodes is
> not an issue, then it is safe and recommended to say Y here
>
> Once we have implemented origin xino, we document the benefit that
> it brings to rootless containers in Kconfig and in overlayfs.rst  and it =
is
> up to distros and container runtimes to pick this up.
>
> > These conclusions come from reading the code with the AI assistant; I
> > have not reproduced the RCU or the in-flight lookup issue.
>
> It's always better to have code for which we do not need to prove
> that there are no data races ;)
>
> I like the shaping solution. I hope it works out.
>
> For the simple patch 1 fix a sefltest is probably the best
> as you sent in v3.
>
> For the origin xino, proper regression tests in fstests are needed,
> probably variants of the existing xino tests.
>
> One thing I was thinking about - adding userns support to
> unionmount testsuite, which has a setup step and run step.
>
> Then it is a simple matter of cloning the fstests that run, e.g.:
> _unionmount_testsuite_run --ov --xino --verify
>
> To something like:
> _unionmount_testsuite_run --ov --userns --xino --verify
>
> And we can easily get test coverage for all the test variants in
> rootless containers.
>
> Apropos containers, if you take on this task, please consider
> also implementing and testing idmapped overlayfs:
> _unionmount_testsuite_run --ov --idmapped
>
> NOTE that this is idmapped overlayfs, not idmapped layers.
> Those can already be tested by setting IDMAPPED_MOUNTS=3Dtrue.
>
> Thanks,
> Amir.
