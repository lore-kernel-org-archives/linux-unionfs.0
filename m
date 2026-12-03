Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796321417;
	b=5hl5k9Xbwjb1m88ggxorNdGJ8ihwfZj1EF4W4YwTijl8NMFS9CjfUtxgcucRkAc4QKuZ
	 tQNsOOwliDXpdmaqu7e/d429oEMWlRoKC6vcdvdPLdXJISMtkIWtzhyGC/KD173bxKBWG
	 z5Zalsvhdt+0HA1MUGgMxRGt8yBdtFe+s6sR5KsmeXrkzs6hYz8dnVff9o3Z4A94glQjR
	 qRfIf8G7ZQEjcK5OMkC/5vPui2n+8OnOTPawWp6ZYDNlWvw3gfOmxHa4A1D4Hrg+eBbhY
	 Vijbo+TOvwyflZHEgXB3FXeOOO4FPx2BviW9tb6fs3fpwthb8/WODRoBIvfCoCDaH+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/GYYucpcKWxflbyGceRTufP2GOxw/cVoDUtUZDJbASU=;
	b=vScBgtRzWAH8Lr0BJ41KqXZV2O+J+BMiwGo6GlkxLBqqA3t0Ajwwj5I5IPJS3oIXTm7D
	 5NLCSt5ut7zyfmJ27TM7/JEDlbxluIceIBoRg5J2UcA66FyZRO7YrDXditKKjBUDTWnjx
	 yGkngjy5Ehab664g4DtnbLhPi7DxTjN50ZLVKUG10hgb/yR0Q4TK9F6tBnQ65FuO99eV7
	 w0Y5teJXTw6bCmhZrxPcjhFU6Ki695Bj0iERXDk7K4m5N97WGMtb81U9PqKWSfDpk81OE
	 a8jwyQEYJt+4ULnR54+MYJWkXmAbeBtWcegfUgmiXE6HyT4Uhhqv1vlCRgqG7XZVOJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vOCpkKQk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A5A606A32D
	for <linux-unionfs@vger.kernel.org>; Thu,  3 Dec 2026 18:10:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1A5A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vOCpkKQk
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b87a240de3so49680a12.1
        for <linux-unionfs@vger.kernel.org>; Thu, 03 Dec 2026 10:10:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796321415; cv=none;
        d=google.com; s=arc-20260327;
        b=cS3jSmRwESzQwpQsfk7Dgr+TkOcroQEn9bjZkTJw1bOi5L12nWG3qD6DIio+SC5Yhb
         aTc89efUtdouq0KvSkBC49WPrlgQ2S2Rrdl6Ek83UFcAuBvP2G+AzmfTs+g8T8ZZbIVA
         KNBz7wEdMtL/nmUA8SZauxALXTYhV4MfRffSqxmiv9kUyow1g1qejJyfAMNAe8FSELtB
         MLNkQXph1+WukL+THX6Adtmxz5AjlLKzAcEMtZNnAlMYpu9Vl6OuYWkvKpIIcvMVJrAm
         cdnhW/VdpVGMmUv4+BfjDzfNQOod+HHRFdL07VR52QDVlaqPyPDUf/7wbpGg8ksPdsUt
         3msA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/GYYucpcKWxflbyGceRTufP2GOxw/cVoDUtUZDJbASU=;
        fh=3GS0YUl0Mkfi+hMcKhoRayLzNxiTKOBmfIMcqb8o9h0=;
        b=PfZvxEmIZrKxsPszhL1PZm1IUWjXBiSS+1PcqIx8Hh+325Wbefc9T6NFK3QXEJHJSx
         AXgvAmZhwc7VGY4zXRMaAcp2zkQFL261nlEwyQEZ3q/AHn/Ls7KPTQ5dvoq4mN9McVwP
         32S+vU/g8H52IKX7uy16I/6JlSHfOyDr7jIbmVYKb1CNA6p7qadtCfmQJ3oG0T8Q/1wP
         fNzHgw8lMSCq75gwU2uexhKoSHHmdpYutjq0QB1Jrt/4TUIHzGNJOqjSOuyj3VShfOcV
         i/15ku42VPS8QCovCZAMENYiPiH0E2PsVnrjrESxoyNhE8X1s+KwqRNJWNiNP4oHHtn1
         yW7w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796321415; x=1796926215; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/GYYucpcKWxflbyGceRTufP2GOxw/cVoDUtUZDJbASU=;
        b=vOCpkKQkj2e9H65CMmN5shnG6hX9vXLXnkjIZGIK08wtcg64PQVYQJuoTO207tcyu5
         SmMo+F7IC1wWSqqo3UeIqJnelvPFGz/WI3Mex/YQt15THMgvvW+2lUkfKVPfyfWWqEEa
         rL4gKGoYyEdJqtlzSuj3mShPwy0HR8GL7zaW//31Gbrwkg3/ebN0jqFEpUXs0bSr1NTF
         27VAPBXDH/tdu8rxXvowqnx4eIqySUiAT+M1NVP6exIMFkn3NxsryPeyV9TVeC+VRPy6
         l6tkVe7xvdg2rQEmfum6QhdSyt7KNYW7B9nOw1GxxR2b5aWq/9QSmblkZWHe8QfA+fCG
         Fv+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796321415; x=1796926215;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/GYYucpcKWxflbyGceRTufP2GOxw/cVoDUtUZDJbASU=;
        b=KiUHtpRQ8Wh5G5B0orztZw2+/+gDyjXkFKy+ljAlFMjhWug0DJT+TIxXqQKWb5FIHX
         EzdXpV7s+tYzFKGTGbNzEulbQfOM2uA3KkbAcZkW1KgWb0gxV9k5Nnx9Tjga7RcDDaiE
         LGjekW65+HCSWzmo1IAlf41eAWve63MtfzDTfzwbi/A8+9tHqBlLW2q8RlXy7TlzKpAF
         PknaG8Xli9ZDb+wh035iSgcHxDHxTkZyO+t9J1pMsl/qQkP6ZJerzBVsfGULx33sZ0Jp
         DdovTEVn4MZQtxAEI7zzl91fH7xwH1/0TFVbPbbDc+C1eJn+C5OOHEjznaMRxioBL+KQ
         9MHg==
X-Forwarded-Encrypted: i=1; AL+hErEEw+KuZBroKzyygqRhn+sn9pNdrHo1RYbTGUvlKBcxf8ZCSXZKy5h0+ORpyJ70xV/vehWEWZPtAgWzC2lB@vger.kernel.org
X-Gm-Message-State: APuU4Z9nwU6CaUQcsHf6FH8ITam9EYsFS050vze98NZYnXQEPbpDhmup
	Ydt93eRLHxIVogdOCA/c7u3yRTdKwqL9AN1+IrtmV4kFJNda0JSBrUNok/HDHnnFfoAjg671S/S
	jhgPY4qxJorljAeznes+Wj04ISAX2jYU=
X-Gm-Gg: AZFdTZerfIDSn4c70Ot5dA1YEti/PMyHbNfVrWHJQYLcxZ45Ta5fKaNSJHZ495u6+OB
	ClIC27y5LLkU2QRj/44WxotLfneUOunF2n3UPfIWlE3O4r5Yw0CbVIngRkemE1gLzD6rqx2AGpo
	CkZcb18kmWMAybavZlSHlfH6S4sEMrvOm+lzAlYkXPjud94CWOzs5kQskjnSsKjLrPR5UTed4HZ
	uPPNd0QOuiJvgt/Ml+KxLQco4EYtYLv4jMotz+HvMyzy4Od1xz52WuIWcfUA3ziYA6Heu5t1FXa
	PoCTEbyjj3NXkDXpPwqrv5nXFIboHbZ9Fv3Puo4xCdPiCNgbQvXpHfUsLCVox8RRYn2Xe9WJNZq
	9uqBO8J8bSlk1o1yLzIAxNx4fTXZFOX4oVOiWpAsvW3zx3Eq2xZ6Kw8lbLU/3h/e/P4C7yw==
X-Received: by 2002:a05:6402:4028:b0:6bb:791:ff67 with SMTP id
 4fb4d7f45d1cf-6bb079203damr23500040a12.5.1796321415012; Thu, 03 Dec 2026
 10:10:15 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202215427.798262-1-koray.fra@gmail.com>
In-Reply-To: <20261202215427.798262-1-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 3 Dec 2026 19:10:03 +0100
X-Gm-Features: Aa3M54ozDn8vu2sXnJS7W6n20Qa7H0eQO_K_34X8igxOncSWvpJqSEHvkF-YoRM
Message-ID: <CAOQ4uxgdMOCuFKBjGv0_6CKwgjTmPpcrhTwBo0=OBMPVA6Gzmg@mail.gmail.com>
Subject: Re: [PATCH v4 0/7] Add f*_xflags_{rw,ro}_mask flags to the fileattr API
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

On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> This is a follow up patch series stemmed from [1] and [2], splitting the
> _mask change for the fileattr API into its own separate patch series.
>
> The series extends the fileattr API with xflags masks by introducing:
> - fa_xflags_{rw,ro}_mask fields to struct file_attr
> - fsx_xflags_{rw,ro}_mask fields and has_masks / use_masks / get_only_mas=
ks
>   selectors to struct file_kattr
> - AT_FILEATTR_MASKS at_flag for file_[gs]etattr()
>
> These masks have the following semantics:
> - rw_mask:
>   * for filesystems: advertise which xflags they support changing
>   * for userspace: specify which xflags it wants to modify
> - ro_mask:
>   * for filesystems: advertise which xflags they support only reading
>   * for userspace: ignored
>
> This allows userspace to not have to do a RMW cycle when using the
> file_[gs]etattr() syscalls, avoiding possible race conditions and
> simplifying their usage.
>
> The series also introduces the missing FS_XFLAG_PROJID flag so that
> programs like chattr can leverage the new mask API. FS_XFLAG_PROJID is
> kept out of the legacy FSX_FSXATTR_MASK and defined as part of the new
> FSX_FILEATTR_MASK group of xflags that will be used moving forward for
> any new xflag (like the one proposed in [2]).
>
> In addition, FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT are added (as
> FS_COMPR_FL and FS_ENCRYPT_FL counterparts) for fs/ntfs, which is
> converted to the new mask API as an example. Old programs will also get
> these new flags, which should be fine since xflags were made to be
> expandable.
>
> Documentation/filesystems/fileattr.rst explains how this API can be used
> by both userspace and filesystems along with the various semantics (it
> doesn't go into *too much* detail though, since that would mean writing
> the code itself). The rendered page can be found at [4].
>
> The series has been tested with custom xfstests [3] (generic/816-835,
> xfs/611, xfs/673) across NTFS, ext4 (project quotas), XFS (project
> quotas and extent size hints), Btrfs, and F2FS.
> Note: these tests were written by gemini and not manually checked,
> before sending them upstream (if needed) I'll have to review/rewrite
> them manually.
>
> IMPORTANT NOTE: there are quite a few bugs with overlayfs
> (generic/832-835 above) when using a masks filesystem, I haven't
> investigated them deeply yet since I would first need to understand a
> lot more how overlayfs works, but the robot's report is in [5].
> A few of them can be fixed with the robot-proposed simple diff at [10],
> but I haven't investigated much why it works (as I also don't really
> understand well how overlayfs works yet).

You can ask me ;)

These bugs are real. ovl_fileattr_get() reports the real layer's masks
as its own, so overlayfs gets masked set requests, but ovl_set_protattr()
treats fa->flags as the full set of flags. For example, chattr +d on an
append-only file would clear the append-only flag.

This robot fix [10] is correct: overlayfs does not support masks on set.
Please post it as an overlayfs patch in this series, before converting
ntfs of course.

Thanks,
Amir.
