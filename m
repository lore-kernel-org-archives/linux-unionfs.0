Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796577347;
	b=wv0hX4wnElT9F66fMUpKHR4o36YyMek88+wWpAu5GwsWlnkiJWwgQn/y4BdCFlYKdaNq
	 4SI0aFV+uB1DrKkm9TEBFuDJDYGQ5zkNv2lq5QsKHYJkbz8u0Bme2jiGa1MfVPXelqxPi
	 7i0R+LAzQYT5Gxm7/ytwpkvtcxR/s24vi2Zs4thu/WlkpRhR6k+Stx7PvXc4KYrTFGmv/
	 Y2+Q/eKFZu9O/ZvOZ3InXyqqe/8mqysyfR2xe9XXiGHx3j3YY0RWOpOmaVtyq8GO6GtTa
	 FTwMO5LU9RvnWJVeBsXh0mNOtyO0KDHzfCvtp6lxqlDR29xXgZqjZR7QX4CMjILS/4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577347;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JHCpiyWrjcepGYMKrqIIzcS5qHnUalUHGsguWh6fwHY=;
	b=U9wP3/em/31r5ZpEkHonfX8K79Nb4y/83zxsHq2bt6OhcKpjCm+JaC1/sROvyBfcbWO/
	 VTpbql2HqJJNiMZIhdBArSrxNFjXOuQJdp9pHbjRwT6e3kAWCYcd9Xc7+zvhrJcOcrqVE
	 z/tLh9w+tPcbysfs01UmrrMO0R0amUfCGfzQD6Q1tWCyBWeXWD8e1t3Ma9tDUjMa2ZJHM
	 lX8/hzVNwTaompXbMiQ0TAa0DrBkY9IZwvksM+xY5EVoipdCFAFnzEGBj7OILIMX4RPGj
	 6lxW6PUzGlgyZAWL8idT9l2HHVmRJuixx3vsoVYZ+zAdXbQPc1ixFUGHhZGZEvcRwGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wy+1GQlF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F233606A32F
	for <linux-unionfs@vger.kernel.org>; Sun,  6 Dec 2026 17:15:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F233606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wy+1GQlF
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso3495095a12.2
        for <linux-unionfs@vger.kernel.org>; Sun, 06 Dec 2026 09:15:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796577346; cv=none;
        d=google.com; s=arc-20260327;
        b=d5ESzOGJNOx9TpZETZ5UuZerLDThJNJ0li1i3xfN429xUrpSFuMufC1YzArLWg2iEh
         3v2cfJ6eNFhbVlbuoi88EwjGfpA08Pw/RS/znLO4RZw5nTsEDYk/bF5Mk//XyY66E5jC
         tsCQyhiqzjy2bj3cONBcd8vaS3mKVDTzztTmKmdCQz8bWz1AC87L2Z+ToJzui7ZQqfdi
         2GT/q94HmbMYdH4HSzNthq/35HqBuGVJ4nxyfhwwBfR2tgvGsjZFRYwLDm/M3tphQzPT
         0tzrbuZW0A95qMsdKsBovLmOZ7LLp8GrqV6iFvyz+X//WoHT8Koly3X0+aWVVaEXWH0e
         qWQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JHCpiyWrjcepGYMKrqIIzcS5qHnUalUHGsguWh6fwHY=;
        fh=CcVDWsEWXxl8FkpNZooLZvHlSydEuspFhys5vKAmykE=;
        b=kSKq5bJm7Ye1rHNLX7QLsr/4FvzMBPBhNudN7lGflt4KdpoqR3IYpt04pUeyXbnzyw
         pTu+60b+YHN9eR1I9jRiK4j0ic8GB54kSinRDiPGvbGfXcl/5T3bJ1Zo6HAmi3ad5nB8
         hfO0tAFHU5bwZmTy3sIBpSXqrQ46v4MBGSGoZHbG32hM07GiGH4KhSW3iMResEzIwG6s
         jB0ttoMNs52VhXkReCbq2bBocWTjpbqYHurkEFnKQsvRK30eGWJPsF7exizpvZo312YP
         4zobWSKX17hRw97nGTOzceqkBQ40IP1J7rXbfs2WP1dS95mF5vHFz3x+xTyxzcJcCKz8
         4/+A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796577346; x=1797182146; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JHCpiyWrjcepGYMKrqIIzcS5qHnUalUHGsguWh6fwHY=;
        b=Wy+1GQlFtnP22VT06xCrIJhajv0RFSmXHPxSf145uGKpb+3t1bFSW7xxtf2Ys24ZCW
         tXYdm7qEMaGMmeZ50vfYY5n/MxSxqZ3jvtA64s6HvbhIsqgjnJBjIgF7lYTchttxsuUD
         mVupgY2vkhZWF7zNZOLU+6dmF23l/6qZ6Uo1Kq9R3yIBfoUW3t465Q5pzClc86OaOTFO
         +wObEqpnVs3TWmQWcYfwnXtEpHLgxcJxSmR98b6T2epKBP+/ndcO+bIaGygyoTc6FwXi
         NM17CzI8keX1LboCaauT4NCZl7T9r7bCgWTcyH24OKgBQEVUwVsy/beUSk7U0ML8FblO
         JpfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577346; x=1797182146;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JHCpiyWrjcepGYMKrqIIzcS5qHnUalUHGsguWh6fwHY=;
        b=Eri+u6AL18x7x6vvbaqelnq6bO10HSFfGMpnuFjHNOnnmXtVL/E1ZaSrlUF7apAROp
         WziCuJmTWjwjbetws6xZLwK0kicoV6bje2wvgFOiYwSKM7buE9rybNxi2xfz+mnwIYei
         gX29AAyw1hST7TsBRcXO6+7uAYPZ3ef8w2lRScPHyDqNhWiLWbYm+zMpYHrzt7JBc1Gg
         H1/MR46SZfR1qtzqhLOONiV1yRk8+sCnfZKjc7HqAC+MjqnHgUsEAlf1SvT7iYVet0O7
         p4DmVxcILAg3t75rqC7CmU9X3coxNM8vwVyOzoWe1ipsCD83hAjm24nveV0UtsgvNav9
         AUbA==
X-Forwarded-Encrypted: i=1; AL+hErESnWaohkD4MCrPntXsOJJGTHINZF8k+KoPM1MkdGwEV4BQU1i2BIJ/qMgP6Eg+p3remRi3GDGtXFdD763h@vger.kernel.org
X-Gm-Message-State: AB4q+uFS9tM9jY+Sh2WnAb+jiRIwaAIAvXlq7H3CSlnWalR3SCC4yXVW
	QflGcatRPYOtldDGl77Qg6dS3k0lgpolaN1kE9K5F2pMtUIQ+WMRJubH8+335zjd+B7BKtq1NjT
	FHYwnCnjjad3ged9PGhLwqkJTICYia14=
X-Gm-Gg: AZFdTZdi7rTn/rd2m6Pyvp6/5h9q3SSgQfjhG8q3YwUfXDeEAhyVVVrPVSByU0dhgRC
	GmVf0c/W26z5Eiuff0IrDj0MFNc9ItBWa94GEdvr1xiwsTGhb8V9RZU0UXGBSfXq8/Ceu7nvMX7
	FDuQ3i1MjucSgyrZmDN5Q4HBekcPiJW8ahIXIIy8HEO0SJHGq7UaDJjLo1PQJKNkiVf9XS9OB0b
	iALQjv+iLHBOZWnJ2Npsgby7drUV3MhsQkPDKR2kUYpJFKgFJTlfCvnGBpYAvbgPmgfdxA1m322
	2pqzgLxk28vjtD4HksV5O2jaQpag2vbJUSj8ADYZNFTBVtOpwobIzR4Voa5kaoALdhqBXhLsmhD
	4HuXGPoSdO8wmZuK1wc7mWXEinJPcTKP/4oj5FkDGy6dpuYf+dX9eFAUSUXjabCrq9GsRiQ==
X-Received: by 2002:a05:6402:3716:b0:6bb:6a9:b1b7 with SMTP id
 4fb4d7f45d1cf-6bcc0bf952amr3886839a12.6.1796577345348; Sun, 06 Dec 2026
 09:15:45 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <CAOQ4uxjZwCwy+01wVG6M_zStJdqva1NXkePMVkknzzN8h4tWxA@mail.gmail.com>
 <DNDPQV97FOG7.P4FYT2OKHQYQ@gmail.com>
In-Reply-To: <DNDPQV97FOG7.P4FYT2OKHQYQ@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 18:15:33 +0100
X-Gm-Features: Aa3M54o9AvVoCNH6cv9_eQwrNDLaeR_gpkq1pr3kezJURnnpBfbsdq_MejYlfAY
Message-ID: <CAOQ4uxhoAFGTdE3TBihYuR7jfLjqAMpZ-4r_jBf8GhoQCQ8F7A@mail.gmail.com>
Subject: Re: [PATCH v5 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API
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

On Sun, Dec 6, 2026 at 3:18=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> On Sun Dec 6, 2026 at 3:01 PM CET, Amir Goldstein wrote:
> > On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com>=
 wrote:
> >>
> >> This is a follow up patch series stemmed from [1] and [2], splitting t=
he
> >> _mask change for the fileattr API into its own separate patch series.
> >>
> >> The series extends the fileattr API with xflags masks by introducing:
> >> - fa_xflags_{rw,ro}_mask fields to struct file_attr
> >> - fsx_xflags_{rw,ro}_mask fields and has_masks / use_masks / get_only_=
masks
> >>   selectors to struct file_kattr
> >> - AT_FILEATTR_MASKS at_flag for file_[gs]etattr()
> >>
> >> These masks have the following semantics:
> >> - rw_mask:
> >>   * for filesystems: advertise which xflags they support changing
> >>   * for userspace: specify which xflags it wants to modify
> >> - ro_mask:
> >>   * for filesystems: advertise which xflags they support only reading
> >>   * for userspace: ignored
> >>
> >> This allows userspace to not have to do a RMW cycle when using the
> >> file_[gs]etattr() syscalls, avoiding possible race conditions and
> >> simplifying their usage.
> >>
> >> The series also introduces the missing FS_XFLAG_PROJID flag so that
> >> programs like chattr can leverage the new mask API. FS_XFLAG_PROJID is
> >> kept out of the legacy FSX_FSXATTR_MASK and defined as part of the new
> >> FSX_FILEATTR_MASK group of xflags that will be used moving forward for
> >> any new xflag (like the one proposed in [2]).
> >>
> >> In addition, FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT are added (as
> >> FS_COMPR_FL and FS_ENCRYPT_FL counterparts) for fs/ntfs, which is
> >> converted to the new mask API as an example. Old programs will also ge=
t
> >> these new flags, which should be fine since xflags were made to be
> >> expandable.
> >>
> >> Documentation/filesystems/fileattr.rst explains how this API can be us=
ed
> >> by both userspace and filesystems along with the various semantics (it
> >> doesn't go into *too much* detail though, since that would mean writin=
g
> >> the code itself). The rendered page can be found at [4].
> >>
> >> Please also check the specific patch comments.
> >>
> >> The series has been tested with custom xfstests [3] (generic/816-835,
> >> xfs/611, xfs/673) across NTFS, ext4 (project quotas), XFS (project
> >> quotas and extent size hints), Btrfs, and F2FS.
> >> Note: these tests were written by gemini and not manually checked,
> >> before sending them upstream (if needed) I'll have to review/rewrite
> >> them manually.
> >
> > v5 has "conditional RVB" from me on all the patches.
> >
> > Good job!
>
> Thanks!
>
> > I think that for v6 it would be good to upgrade this statement and take
> > responsibility for the correctness of the test coverage.
> >
> > Fully reviewed, fully tested series is a good candidate for merging.
> >
> > But also an invitation for more reviewers that arrive late to the party=
 ;)
>
> Yes, I can do that.
>
> >>
> >> IMPORTANT NOTE: there are quite a few bugs with overlayfs
> >> (generic/832-835 above) when using a masks filesystem, I haven't
> >> investigated them deeply yet since I would first need to understand a
> >> lot more how overlayfs works, but the robot's report is in [5].
> >>
> >
> > This comment is (hopefully) stale?
>
> As far as I understand (aka the bot tells me), for the bugs reported in
> https://koraynilay.neocities.org/vfs-masks/overlayfs-fileattr-bugs:
>
> Bug 1, 2, 4 and 5 reverse direction are fixed.
> But 3 and 5 forward direction are still present.
> ("only the mixed-layer copy-up edge case generic/835 remains until
> overlayfs gets full mask support.")
>
> Bug 3 should touch only ovl code, while 5 needs some VFS part too:

See my reply to patch 8. Overlayfs should not report has_masks
for now. that will fix bug 3.

> "So fixing Bug 5 requires a small VFS hook/flag (so stacked filesystems
> defer mask conversion/validation to inner vfs_fileattr_set() after
> copy-up) alongside the overlayfs changes."


As far as I can tell, Bug 5 forward is not a regression and not
specific to masks. It is the same issue as rsync between two different
filesystems: attributes that the target filesystem does not support
cannot be preserved.

Later on, overlayfs could do better with masks, by advertising as
writable only the attributes that can be set on the upper filesystem,
but that would be an overlayfs improvement, not a VFS fix.

I don't know if we should be adding this test, but since it is not
a regression, it would not block this patch set.

Thanks,
Amir.
