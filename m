Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797723431;
	b=psj0dZnqR+aJ5MjAWX6X2n72cQK5D+GHUXIUyF8ebOsjAjHifafyAM2No/unDgXFrBxm
	 8ktNWBBIusHyiVre1FhkxuhN1GVPD92/bf8alnhlgj+UnIOKZaCOVv4Ve4dtUKLlQJp1b
	 O5IqhyTUG2A3/dgADpg9IlHXvvkuY4qw7cKXySI19iMzKmHh2qBqnOMIbFwb30d/qEgWV
	 jhIxM9ECDAljx81FUvpJdRpWbNB0v7B8uktZu3bVJia59HZEn7icBHy5vOjASF+1zOP+5
	 R2Z9EexzJqsP+pirgiN6i0lB9lbrCjsykMNDdeBX50Fvb+HDD2IqE81JU5nnIM47CxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797723431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GTANnhsm0w6o/Sm7Xx+YCnlQ+8qzMBHNQDZoZ3LdR00=;
	b=2v6SuG/evknFEZZHPCNhJmrMDvhAwC0mYqHGYEatrswviYgGzTqoDp6iF4aCpyd46xFz
	 tUO54sOvv7Dz/FWOBjAGFec6+JAo0PiEmhGxij6N6TYqsD+PQSlSloWll3D2ePXDe/1i0
	 /pVCfjjRWHcH5ieoP/0GKhxxLocxL10iuPnabft0uetgD2rmVSSSChPoQKRaYQPVB0DUr
	 gn3BzfSHjOjFRwa52b6C37KayIIJJYxfwMG+GLwJJ6Dh8fZD44RA/NPQDesqAn4tJ0AVD
	 1V2uvTVnDCSD5r95XI57DkRmqpbvlRiwQQi7TURVkGEpmRbUgkV7JUBxXmrxGvKnPgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lbjZe3X8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66321606A32F
	for <linux-unionfs@vger.kernel.org>; Sat, 19 Dec 2026 23:37:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66321606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lbjZe3X8
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso4052701a12.2
        for <linux-unionfs@vger.kernel.org>; Sat, 19 Dec 2026 15:37:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797723430; cv=none;
        d=google.com; s=arc-20260327;
        b=s8TQFICXeKJKRlypuhccsN8x11/xFKD5S4aXVRMq+cwamdxbekRcS5sbZOeFmzyF7A
         JTf58YaaBwj8vlhU6U2SiBTM3Mhs08mwkXFMauoQVKeLXm+FY1CdPpxK7QrAd1YayFIV
         Q/E6v4gqB+AWyQc05KpCB1VbL2MN9skZvlLJbh3FO0Fboa+6MGZ1Rncljxpq4IQX4PbB
         c8cnYxeS5cmj56lV4XgbCZR0lbrhsGNx/ISyOQ+UvDKthHmHj1H/X30QWd87/vrkjE/z
         c0HJZONdVVLJI1SCjyq0ZZDvTJpV1Em+RE0bf0spqErOQSBVxaa3Kq5DHGbXY+uAaGe5
         /YZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GTANnhsm0w6o/Sm7Xx+YCnlQ+8qzMBHNQDZoZ3LdR00=;
        fh=ww1V5iwKVDN4JBzMEXVuJ7KkgBNrWTEISUhC6uuqBMs=;
        b=ZqpqY1T2Wvs6WxDhuWVylsly6hRtE7ckpp0ADbPEs/MN6+tNnbkXscnWIrVJ0ihC0+
         WB+CLQuJZUuRYqbVq8xm5ecCL++eww8TDvIl8dS7QgU4X3sVS0fOQJ7apOo2/vD8b4oN
         bXzCg+ybIMaVnVTiRd08R9cdF8PishPPucwfbB3tQVCdVVWWV1158hnzE95FMmMbllEF
         3ZQzMJtJcTDtqFX6tg///UciHaxZ+uDy3g4rh0+AeAvuyxxy+GnlcHL0ZGominw0Plu7
         APawkLaeYppV3TAhiQ2mZJcL9wlVLLXAHIIYTr5d0mRCyOph69QonY8E7rcZ6cbKhOwg
         zRWQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797723430; x=1798328230; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GTANnhsm0w6o/Sm7Xx+YCnlQ+8qzMBHNQDZoZ3LdR00=;
        b=lbjZe3X8AaQJ16lyCzzeQjMdIVOqO1h4e7F4lnPtrFVe8aL3kcWCWWxMEYFjrKx8py
         Spht+1yzMBSDjyhLZsyeENF03XZ82si9h+hdm17eImpugsU55GJ9XhGK2Y/0/OM2YGZX
         tgu4HmFDeuTD99xd8vBomScQmBMkAe3TscUEUmxG8zfbgWfAODqnjLsfqTQZOVsaLwbZ
         z569udeEOpd/GnZYyI4ufsyb9bKbKq53reWFiGND30+9EEg8hEBmOhPMXVWJz0gSo0oj
         Z7CRzOXTvlen9sy0I/eaoRoI5Skp9RhKXCm2dXLELfqIW7rVliI/dHwLcTNljpfrW3wq
         B6Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797723430; x=1798328230;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GTANnhsm0w6o/Sm7Xx+YCnlQ+8qzMBHNQDZoZ3LdR00=;
        b=O5SZ4gPEgU/lH1M8xRm8rRHadfiHTuQOfhmcvsnlffsLI6z2a24okCL0uTtsRxFOXx
         a3CD3jL049Ge2ySHUr3zqW53WXaI0F5pm7kZG9zati3OdWwFpbiMxNfqUvfRTFgCYZ7u
         kX1iLZPhuz5CaaqbFfZx5hp2MqK32FNj47DD/EYoSFgdFoSsH2+Jo/PveQd28Qh1fOPg
         M65uR/ytV+N/sGpRX7eEHgDLCyHBLMonWkqtNd/mof7csTJlNRvXphds14mQD9VDQgjl
         WbeqD1g/ZdGGPBFNgrwYGhAIKujclhiRpG/myv3NtXb+w7pCFCgqwBC6JEs97oQzL1n2
         l4zQ==
X-Forwarded-Encrypted: i=1; AL+hErE89jd8yoYMSIUWgvlnV5WXf4a5asc/cV3QsaSRUxBVrP9Ug7R0ezcStRq1r5lGFQM2NNpvWGEQWuXdT2KY@vger.kernel.org
X-Gm-Message-State: AB4q+uHut68oGW8gxlaYduVbQULl7L+jLIJkEusUNUIH8AIga1T4HMRX
	EiKqNxj0lDYGuSTHzmLrYZqin83dazsGhMKYKzPlsF3YGIDdUHrqIv3M7+PKnCtOc4TDUSrsEVJ
	SstSBSBmeJamwVSPDpAc7zKS52C2LDOc=
X-Gm-Gg: AZFdTZfZIGvKD2rhxEm/dG3G8K3JSG0jmnhydEI1o5Dg0bBYWrf5wcZfXdIaTLXorRa
	y1cLmX5tVao/K5EnJCrNj81sRZP3DozXCbpGm3zfTAr/XWE3O3ni4mPlpikRwu60DutICPzjGtg
	0fwJgES1pBcUDDhfm3mm9LcT0w0eD4pn/XGUacHtDBUICPOq0rn9GpjMHwDOj71t+n51gWoMDVm
	499g6/c+7iohHfbm9UaDpneoUnEdGgv1N5NpXiCE9Jw8bYDnnuuUs99MR+iBAgrQlMztIR2REF5
	pUAhkFLRCNHoK8kJ39agW9ay3Wa6KnXmeb8Wjrjy4nkSl5E5d+fpiBlH4tbAZW9PHNBcBNwb1uS
	U7pgoeK+Bughb2sKlxgC5RpcLbxNyx2mjJIsKnATz3fTtTz0wCerHWaALYWbyHAAuUMdrSmJRQg
	k15kDgU5vRrai5xl0=
X-Received: by 2002:a05:6402:2744:b0:6b4:2960:d38e with SMTP id
 4fb4d7f45d1cf-6ce64987872mr1195625a12.26.1797723429568; Sat, 19 Dec 2026
 15:37:09 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io>
 <20261211-b4-ovl-containerized-sync-v8-2-38df60ef4bec@bacik.io>
 <ayTp19lVds3Ih1lF@infradead.org> <1797586802.7e8df8ff7dcb51c0@bacik.io>
 <CAOQ4uxizP9yS=yitNphPYmWLO4VveRMO6rL3FcvQC5JMyk40Aw@mail.gmail.com> <20261219-zeltlager-distanz-aussicht-d0de8d1354ae@brauner>
In-Reply-To: <20261219-zeltlager-distanz-aussicht-d0de8d1354ae@brauner>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 20 Dec 2026 00:36:58 +0100
X-Gm-Features: Aa3M54rgIsyGtRNIYFzynHVmlcWiwAuaYQFrViMu7BicuhXE8uUe3D-UwCm58xM
Message-ID: <CAOQ4uxg4_b8kNMacEsm4d=KOvViXbw=9JXraOCoQDYtA_psZRw@mail.gmail.com>
Subject: Re: [PATCH v8 2/9] ovl: expand fsync mount options
To: Christian Brauner <brauner@kernel.org>, Josef Bacik <josef@bacik.io>
Cc: Christoph Hellwig <hch@infradead.org>, Miklos Szeredi <miklos@szeredi.hu>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, Chris Mason <mason@kernel.org>, 
	Chengguang Xu <cgxu519@mykernel.net>, OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>, 
	linux-unionfs@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 11:52=E2=80=AFPM Christian Brauner <brauner@kernel.=
org> wrote:
>
> On Fri, Dec 18, 2026 at 09:01:45PM +0100, Amir Goldstein wrote:
> > On Fri, Dec 18, 2026 at 3:30=E2=80=AFPM Josef Bacik <josef@bacik.io> wr=
ote:
> > >
> > > On Fri, Dec 18, 2026 at 12:07:51AM -0800, Christoph Hellwig wrote:
> > > > Leaving the knowlede of file system implementation details that can
> > > > change to the users is a horrible interface.  At very least there
> > > > should be a file_system_type flag that the auto behavior could be k=
eyed
> > > > off on.
> > >
> >
> > A file_system_type flag would be wrong for example f2fs with checkpoint=
=3Ddisable,
> > whose ->sync_fs() persists nothing, so it needs to be an SB_I_ flag.
> >
> > > Yeah, we had this conversation a while ago, and sort of ended up with=
 a
> > > "play stupid games, win stupid prizes" thing, since encoding "this
> > > syncfs does this specific thing" felt kinda silly. But I'm happy to w=
ire
> > > that up and we can argue about that first, then come back to this.
> >
> > Josef,
> >
> > Your analysis of why ext4 nojournal is eligible vs. why ubifs
> > is not eligible gives the direction for the name of this sb trait.
> > Something like SB_I_SYNCFS_METADATA.
> >
> > Anyway, if we go that route, which sounds wise, you can
> > have one patch to add the opt-in flag and fs and let this
> > patch use it for auto instead of the RENAME_WHITEOUT
>
> I don't like that part of the series as I mentioned on an earlier
> version.

Good, everyone is in agreement :)

Josef,

Unless I am missing something, if fs declares
SB_I_SYNCFS[_WRITES_ALL]_METADATA, then not only can fsync=3Dauto
safely select relaxed vs. on, but also for those fs, we do not need to trac=
k
inodes for metadata updates at all. right?

If that is the case, then for !SB_I_SYNCFS_WRITES_ALL_METADATA
we have two options - either we do not allow opt-in to fsync=3Drelaxed
or we split marking ovl_track_inode_{data,meta}().
I am leaning toward the former, which removes most of the
ovl_track_inode() calls and leave only the ones that we can reliably
warn about, on umount time if we missed them.
The touch_atime() call site can be conditional to SB_LAZYTIME.

WDYT?

Thanks,
Amir.
