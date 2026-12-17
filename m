Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797541903;
	b=ssfD8eMZt+/YU2xI3LTVlRXnsuNENm0WN5WNMEG4oDka0AERzC2z5WJmr+vH1VdRwGXt
	 0BFwRN+n7MJ312/yytE+5eMoCRLkI0eqYaOFzLHVI7eyXqj+KJWQfLszfyk57NFNEgpf+
	 QLKV+4hem4Y/X3vKSWTlXhPDnYDu+7KLIeg+Zc73W97y3cXaSteZH9038d1hQLp4uKYYw
	 sdx2SKL5BwRxYGRKXbE59k4+1gcWKH7kto9UK0dKJ/ZERF0GF/zZVDKZhCV6zqddL1c4c
	 NaEcVnbj13OiugcLs30MwywLu7k/dBvgboe0e13Q4fjZ4xfRb41pq4JTU5HkAgDtQmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541903;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Jd2+AG+wgrYYfGdFihtqFExlWwbbM614fwjhufr2CmI=;
	b=K7h1qlMImBqqKSPk6f6n0yiH5vJGCe793Vtqk7zE8NtPmn+WfJv2XqNVHmwfzka2rFqG
	 E5cpGlVqRj42a7Yhvr8nFsufEp6UpYRNfdO4EZqrk+Te/BpobOft4GnqMFu+SNprUZtgx
	 jUzFFawuTa3y5EqEf11yW01jPlpBkE+cdRUgOCVZvYZuEX9I91ZwDCJ1hC2HWcdKnUsVH
	 wqcsJwf1dA+e7aomyFvxPQ3fyvratIlgvxVkvgY644DfzYMLU00q9WgPvjXPaFu3svuTn
	 8Xnn4BPKPmwAA0VUlMXgm714RHwIc20lKRm7V9eIoJy7vJqZyk8in9nJlhPvcYoTKzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pn97U5di;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53DC7606A323
	for <linux-unionfs@vger.kernel.org>; Thu, 17 Dec 2026 21:11:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53DC7606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pn97U5di
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so1574655a12.1
        for <linux-unionfs@vger.kernel.org>; Thu, 17 Dec 2026 13:11:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797541902; cv=none;
        d=google.com; s=arc-20260327;
        b=cFBz9FH281oFrTrYBk2Ke9qAKXl33PZOC3HfDPLciA5quDmDfRB7gPZbvnOUVCeUPb
         lgNVoPIFkwr7jEZuW6m1RUubHkwYOV5PPQcChA8dNuIc3VWpkmnG4Ab6qgMOuuvZhDvz
         td89lhUap0qZ3/IRU0qlxjfHf9bGPE2OOPvpAvQHhIRK+xxDaOeaI/UN53zV+7y2Tktt
         T81y/OyeiX2+XQmZWqKfeyZufyuMXkXgP1D+MBJ8YNTbUdCIdWnW+asMjv3OMgCaozhX
         KLi9jmpD/3EdBo9ZCqUl6/miv6JQ3QqcbVzGuPb0W7vFHES7p3Vo2yPSA+g2uGmJzXzZ
         xxfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Jd2+AG+wgrYYfGdFihtqFExlWwbbM614fwjhufr2CmI=;
        fh=WEFY6sj0qffooi2ZkDnDod75fCp7f6ahwKrBSDTv+Tg=;
        b=R84oYmZfUQwEsKUXOXnfw9It5uODyUx2iK/5DxKH9AAytJUVbdJO44qMWKSHaJG9NT
         sWRsJhWR1MK+zpzAUfFOGKIeLRZg0aoiFeDLj4B2OYGd46hsnBWqLbQ+BGF/FhVKrEZL
         SIIVXRGPzBk+k7q25/FQ3f+8f+x610HJrmlct9dZn0puoXzJoHEBsmU2un2cegA8qfe7
         fVvS2KDEjXzxUG4rW+IHdrpFtwb64C1H5zoK2elUahecpjQPIBByher/j58OGzXt/edY
         Bto26v6sz6ApF13H07CwYqqgz4vHREMdQ6paF/ytNCxSp8To/4CCAHrWQDwfSACBUHyi
         QJXA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541902; x=1798146702; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jd2+AG+wgrYYfGdFihtqFExlWwbbM614fwjhufr2CmI=;
        b=pn97U5dieSP6SyvgpIiPsRYBHbvW16oLo4IPhnIVic19aWh9JpZ9HO2z2wpHpI4T5g
         TnpD/gaI1+QUiLXAG1hOI8u1mZpnEFwA0ZKITnsiaK8ECp3I+oqDNrlkogCrsmxCO8gw
         O/d394rVdw3obpwCH3V7TfvObNYQ2xutchm5BQSegHuavFq3IL6IvlROarzVuK7SGQLF
         c6BIwEGp9CbuMKJE6sdPrhmcPTlOlJLyaDvsoJ6Ft3RUws4EwpjIA63Oi4SpEfW9NM/7
         sm+DzsptDJmK2HnHGhUxWiaKcWrN8DgQi4jLXg3BKpCDhsQiVy8SeXcSdUbl0odhGhMR
         B5vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541902; x=1798146702;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jd2+AG+wgrYYfGdFihtqFExlWwbbM614fwjhufr2CmI=;
        b=vuNJoGbwlM+TKOqQ0O2jrd3PV3uqFrRQGH9ajQEIeouTI0cPiltC9xKJiSBlzQCRL3
         Sv+KlKRSPjgZtLc3Ihblx8dE6G4BqZxYEWEIOM3qz6TQUvhYdKNBPu/Gnk1kicVGE4MO
         FWPSFc+xR313+C6UhryRxIsHf2MTlSP+EKC6/RFQbuXqYC+D299yqMGmEiOe+8Z1IJSa
         qYwF0I1+R9beOQzFdgRdGImRaPWAuRIVSWUsqmGha+BQYaKM/HfhT6fa/TMdPaOe5XPP
         Ko381Ub7O856KCBFGj52bkEBN3WfEurFabSV8ksnDqEbu92thabB6EDlnIqqBdntNxpL
         e1kw==
X-Forwarded-Encrypted: i=1; AL+hErEknktgnfax10NrCPz0I3zUCuiUuvFGSmgY4Ms4jMHvIjhDv+QEsjVH/6LaP4avHD2UgGNYVYOxtcKwUE3y@vger.kernel.org
X-Gm-Message-State: AB4q+uHlyACUH1E7adNPITGlZ83AnsYEHr2HupE2EnfelHNoZFAZk+s/
	AXOuvsGoz7xiWda1cHK56YL/u2f18eLv7qErMU+IUKLRm5+D83fYRfDafccVSbFx2cLMzNk4yx2
	GNKdFTFK/wf1zG4ectSirxPJ+h6ACtcM=
X-Gm-Gg: AZFdTZfXJn9AwJ7+tMHX3UyjcB3vdozetQMWezZfipciIPoVVVdfBUAwOR0L6TzJi2n
	DUc8j6WswM9UO4piPWXmh/4XlHTAvK8JpInjx95kca/IKZp2lbCLBuF3HpRTH3/9MpX/faUJAMn
	MDjh7HdKvf0B6SCd5HjF9XqFc7DXYQbQ1hMFR+17OTf4yF3Dv4uOBMp3LOc2hNqH0KYoNZ9hQf8
	Ldvj4HBByJgCzsGtq6eWQgH27fvVyfh4xkQgWIHrFz+7l5KOL0y7TRMQwPdQMvKFi5eMcjPMbTy
	x0glIl5oqLTonUGY28VdhDOn5tCw3dvRGZv3+RiOCfdUhv/erw+P9TFfukScrrJGCvBcQFe6jsg
	pc46vaE5l/qAsftwExOre1S+RYaekhDA2b9+YCeIlaS+5ZGKWwQRDBxnLw8+AoLosJG718AVCGi
	ApKXq95Ru3WusXR8Y=
X-Received: by 2002:a05:6402:c51f:20b0:6c7:721b:9d72 with SMTP id
 4fb4d7f45d1cf-6cb349b838amr1477549a12.19.1797541901485; Thu, 17 Dec 2026
 13:11:41 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io> <20261211-b4-ovl-containerized-sync-v8-6-38df60ef4bec@bacik.io>
In-Reply-To: <20261211-b4-ovl-containerized-sync-v8-6-38df60ef4bec@bacik.io>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 17 Dec 2026 22:11:28 +0100
X-Gm-Features: Aa3M54owFACQq7OEZMQnXVzNWhTcKqoE5oh5t1H0WOc2vZ53Y74-a-dTqx-uT08
Message-ID: <CAOQ4uxjOsu1PbvQO=Xn9fLNa8P0cJWjckxg6mV1i_DHio0hR7Q@mail.gmail.com>
Subject: Re: [PATCH v8 6/9] ovl: keep i_nlink above zero while the file has a name
To: Josef Bacik <josef@bacik.io>
Cc: Miklos Szeredi <miklos@szeredi.hu>, Christian Brauner <brauner@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Christoph Hellwig <hch@infradead.org>, Chris Mason <mason@kernel.org>, 
	Chengguang Xu <cgxu519@mykernel.net>, OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>, 
	linux-unionfs@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 6:31=E2=80=AFPM Josef Bacik <josef@bacik.io> wrote:
>
> An overlay inode can have a link count of zero while its upper inode stil=
l
> has a name.  Two ways were reproduced:

How was #1 reproduced? changes to upper fs while overlayfs is mounted?
In that case please see my suggestion about ovl_warn_tampered()

>
>  1. i_nlink is lower than that of the upper inode, and an unlink finds no
>     other hashed alias, so ovl_drop_nlink() lets it reach zero.
>  2. A fuse lower reports a link count of zero, and copy up keeps that.
>
> So far such an inode is evicted with its last dentry, but a modified inod=
e
> is about to stay in memory until a sync.  Until then a read-only remount
> would fail with EBUSY, and link() with ENOENT.
>
> In the first case a watch gets IN_DELETE_SELF too early.  With the count
> kept at one, it may not get that event at all.
>
> Fix by keeping the last link while a non-indexed upper inode has one, and
> by setting a link count of zero to one at copy up.
>
> Signed-off-by: Josef Bacik <josef@bacik.io>
> ---
>  fs/overlayfs/dir.c  | 9 +++++++--
>  fs/overlayfs/util.c | 4 ++++
>  2 files changed, 11 insertions(+), 2 deletions(-)
>
> diff --git a/fs/overlayfs/dir.c b/fs/overlayfs/dir.c
> index 8fec18dc5fc75..f1c23dda2f06d 100644
> --- a/fs/overlayfs/dir.c
> +++ b/fs/overlayfs/dir.c
> @@ -926,7 +926,9 @@ static bool ovl_pure_upper(struct dentry *dentry)
>  static void ovl_drop_nlink(struct dentry *dentry)
>  {
>         struct inode *inode =3D d_inode(dentry);
> +       struct inode *upper =3D ovl_inode_upper(inode);
>         struct dentry *alias;
> +       bool linked;
>
>         /* Try to find another, hashed alias */
>         spin_lock(&inode->i_lock);
> @@ -939,9 +941,12 @@ static void ovl_drop_nlink(struct dentry *dentry)
>         /*
>          * Changes to underlying layers may cause i_nlink to lose sync wi=
th
>          * reality.  In this case prevent the link count from going to ze=
ro
> -        * prematurely.
> +        * prematurely.  The remaining name may not be cached, so ask the=
 upper
> +        * inode as well, unless one of its links is the index.
>          */
> -       if (inode->i_nlink > !!alias)
> +       linked =3D alias ||
> +                (upper && upper->i_nlink && !ovl_test_flag(OVL_INDEX, in=
ode));
> +       if (inode->i_nlink > linked)
>                 drop_nlink(inode);
>  }
>
> diff --git a/fs/overlayfs/util.c b/fs/overlayfs/util.c
> index da704878293c6..735707768a65a 100644
> --- a/fs/overlayfs/util.c
> +++ b/fs/overlayfs/util.c
> @@ -595,6 +595,10 @@ void ovl_inode_update(struct inode *inode, struct de=
ntry *upperdentry)
>
>         WARN_ON(OVL_I(inode)->__upperdentry);
>
> +       /* A fuse lower can report no links, but the upper inode has one =
*/
> +       if (!inode->i_nlink)
> +               set_nlink(inode, 1);
> +

Not very happy about dealing gracefully with bas fs which
vfs treats with WARN_ON(inode->i_nlink =3D=3D 0).

I would feel much better if we could say this is out of scope, but in any
case, fixing this in ovl_inode_update() covers only an inode that is
already cached when it is copied up.  A fresh lookup still gets the zero fr=
om
the lower in ovl_get_inode(), and ovl_get_nlink() does not treat 0 like 1,
so it looks for an nlink xattr that a non-indexed file does not have and
warns on every lookup.

so if you feel that this must be fixed, how about:
use max(realinode->i_nlink, 1) for a non-dir in ovl_get_inode(),
and goto fail in ovl_get_nlink() for nlink <=3D 1?

Thanks,
Amir.
