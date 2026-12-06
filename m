Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796565708;
	b=J9fGFfQi4Ito3BQ9//JFCv9UDTmPvmER+dcMIGnbABLj8ay0E7vudWLmsWkVS7AgYnSH
	 Lt2TDAXd2EYb844+ypbLmnR0+N4nzh9b7KLN5z4Pg4B2jQFCWZAkNrY/lN0h+UPhfIRDg
	 oj1mOcDUcWoORztM40rRW2G8HVQE5j2I/a30CR5kKBZnTGZ6Gv5iazEmZcKkchCNT2iAc
	 1qXIVfmb41KtDIx+sSqC1IpnIlHU7aR5LDCac489dqr8qYA7Eebk+H1c7oUyo6hAB02mQ
	 I4lFvyEYtT8LTmE0KBUfbbAO3iHDHABN2JlWaGUvbIJ8hl+rwV47ZynSxUn4YtuvNQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wte0mkcuBH02bIFbZZTQX3ZWB6VW7tw/1FJQLJzn3ig=;
	b=iZVbM2jpbfr42cp1ZDPA3++0huXWtCZqaReek0LIlfR5wSeu7JcwHmDEeEPpaRsjTBI9
	 oui0KKqYTCdWYNzPIxn92mDLrj43adyin7WqxdUfwUUOMmpV4bTVN+kPjr6aqEN4M+c5R
	 9PDgfS3p2gMJ8s8kQ1bdjWPAnNp8EPCI+v+0PobWvJas0wT1YtzCXZO5y4S5DudpLNf7k
	 jlWkJTCwjtjsHkIU3EarPKeuMJiYFNCT1KIl4n/BIB1DuuE8L0EexW6tmZdD5wWBw08CN
	 SbvbQi0c7QwKRZiPJRHM1tH64kqVuhqNa15JBI/+PH1e3ETYw3zi2rxtNQq/WcMLIJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=roVMesne;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 910A7606A330
	for <linux-unionfs@vger.kernel.org>; Sun,  6 Dec 2026 14:01:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 910A7606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=roVMesne
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6ba380cd8dbso3042102a12.3
        for <linux-unionfs@vger.kernel.org>; Sun, 06 Dec 2026 06:01:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796565707; cv=none;
        d=google.com; s=arc-20260327;
        b=j+ywLUYoHOAWCV3e/nZE79pnHCZG8CbIAdHeK7e6UXLqsJM8gjWefvxSVihnpoow4r
         dMsWdGpjFUzOw8xnlXPnaWjNDL+pQKfw+laelt3VhID9yWho2loMtus05meQm198aM5w
         82jJfNsLqppyF6m8ns0bGwoYeZS+H83hr27fKRmmvkDSf9tn5VyTmEGWq5UbOh845MtX
         qym1KcLus1kg91WXlXG11ruq+9djWaOFvjdTLctLjPn4UvOxBe+rat2NtLTe3HXiFmcm
         PrBoSXtcGPq6gIZPHlqOYkI9eT9uLcJwBvaylGiMosluiHRelnibk/ZqB3fKBjKRuEGR
         hOWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wte0mkcuBH02bIFbZZTQX3ZWB6VW7tw/1FJQLJzn3ig=;
        fh=VuEvqOgiIpRfRM4AUaGu0ZxEsS2mbNc/YeNr3X4j/e4=;
        b=rPt5fZod1R+fTpFDxz2LFenfKQOk+uP3cx7mB8JcLHAPxzlgRXjOZyEPuMjuVcHJVI
         h8Hr6/rP0HCLZm5h5jPnLCORF9fVVnqU+91bPk7Bo9B+OMf0ClsqXzo6ACM3FYASLT7l
         5Vj5GqdvFLjU2c4F41p4UpBC3eXihB5BDGjbslJjV8zSypifcSG+OHhVWlZm6b1Pb5O2
         Y6gZ6udrmGLW4rbhilLqvp+JouTpn9ZHmVmyD2sKkNeCCjmVEc83WLf6HCXLs+7TeNsm
         Z51EQj5a5gQrAY2F8cdK3c+1YekrfMXbyEWSwr/7M7YF1EGSdsweuAf7uBX+m5VjetRR
         3aZQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796565707; x=1797170507; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wte0mkcuBH02bIFbZZTQX3ZWB6VW7tw/1FJQLJzn3ig=;
        b=roVMesneyWVyYn5RFnf8dJ1jjqwbzM64eJjwHAxbgiFvzWA/DN7/OFA2IjusGqYZNX
         lmSWuuriFo0nt5B5YjN437uVIRpKKzYp+kOolONJAc7lortaikPCo9Aea21IB1YUMNmi
         x/BR5nns6K80KYSNEsz6kSpshRhRu2QCJf1xoqVVyk0prfD38Sm3dbHf3HY/u8Ge5BCs
         nnDVL08YlXRIMUvkaO42pGVaFYt3VFOvyzcBIJvnlHfZ1kxmh+0k5y55Gw7R63GnIQ+J
         Jaz84J/sb/KFgTJ7G+RSL2W0KZLRRRpJygRrjfpkGWYz9FB63PRPzKpE/NB1JXsAjlHr
         7zpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796565707; x=1797170507;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wte0mkcuBH02bIFbZZTQX3ZWB6VW7tw/1FJQLJzn3ig=;
        b=BOWrmaPqiFr7QfEyF9iFT8Odks1SqUiaHEbbfLs67oibkF2g2kip0t9URmCehxEpOA
         AvJYl8MZSJid1m9v08uNZ7+yzSWriPd2ExSU6p0hsAjg+y11p7RVn6a0ODkGj0wothyK
         e04nRd1X+xgG7vK2AtP/KhBKF4VkxcnBClKbxwFA9RYrS5JOI0ix6vFFQUfXONxylvaT
         VKr4lD3Fqebeg4wJ4UItZpVWK4awMBOysG2yMBF7PeVIzAmzQqldWIh3W3S4l5V3Jr+6
         l169R+oKejiUEARIaLRq5jWNLGSEMKb3I1Yj/tb1Rm072WF7rKUNDdHwTm0JJwnIZjZ1
         qsOg==
X-Forwarded-Encrypted: i=1; AL+hErEOjTli3vp4koREgkFgLXjq/TnQVABE6ZLS1hOh/5hFvi1yoUbFmWBg25XzVrDzij/KncQ6YBnP9LN6UnC/@vger.kernel.org
X-Gm-Message-State: AB4q+uHXFX0Y2ENCD9YNd7KMq0+NeSefhs0eMpu7CT7cBcPy2lDXw5la
	3lkOFiNswjOkPGgqAr3u5pPpp/7RXq4OioYRNBjLXDnPdd7D2oPCaA/pdIk7+QgRLAEvado0rrH
	bJBQRtej/LSnq7G30G+tduuC1gTew7W8=
X-Gm-Gg: AZFdTZfZCT7hTWNasTWl7pQnRMZ5IrnKAD3qXU3FAziTN0sITFrCKOOeX47qf4nTDmh
	K6AoDsMEq958yIr6wL27f/2EIrxjPLPkLBALU71MQ22w7PAwd5J4Cz161fwPfwdoh4bamAeAsx+
	pgGi6WXIpJeSbTPc0plcPhA9PVOtX+Y/nbzsnT8jCVCN0u+si0ubITuHAc6J7TshaFFQw4JoH0O
	d7GtZ0owQP+BVZwAb7iT0tNvoKAmtI71uRduC21VMyFB+ypTez39suhpjOnUlmwNfOvzkJF/Ov8
	O5KgBU5uX602cCaR7AYnOae83GNraWtNTz8lYobtp1nDnM8ZYhdIYtlR3S91zTQJacmYdVjQhHQ
	mYg9Dn8X8nFQOVcxKI7UouMuHKGJTulLxsuLjya4dAQANbecz6MzWVPNlUJ1nv6X3sBWi2w==
X-Received: by 2002:a05:6402:c9e3:b0:6ba:1347:5cf with SMTP id
 4fb4d7f45d1cf-6bcc04e40d0mr4036749a12.2.1796565706404; Sun, 06 Dec 2026
 06:01:46 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com>
In-Reply-To: <20261205142411.164484-1-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 15:01:34 +0100
X-Gm-Features: Aa3M54pdln4fXHGCNuYtIh-TI7H5K5JZKuVaPaiH-cWsxxLycjNIL0G3OkftpwQ
Message-ID: <CAOQ4uxjZwCwy+01wVG6M_zStJdqva1NXkePMVkknzzN8h4tWxA@mail.gmail.com>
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

On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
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
> Please also check the specific patch comments.
>
> The series has been tested with custom xfstests [3] (generic/816-835,
> xfs/611, xfs/673) across NTFS, ext4 (project quotas), XFS (project
> quotas and extent size hints), Btrfs, and F2FS.
> Note: these tests were written by gemini and not manually checked,
> before sending them upstream (if needed) I'll have to review/rewrite
> them manually.

v5 has "conditional RVB" from me on all the patches.

Good job!

I think that for v6 it would be good to upgrade this statement and take
responsibility for the correctness of the test coverage.

Fully reviewed, fully tested series is a good candidate for merging.

But also an invitation for more reviewers that arrive late to the party ;)

>
> IMPORTANT NOTE: there are quite a few bugs with overlayfs
> (generic/832-835 above) when using a masks filesystem, I haven't
> investigated them deeply yet since I would first need to understand a
> lot more how overlayfs works, but the robot's report is in [5].
>

This comment is (hopefully) stale?

Thanks,
Amir.

> To help me develop this patch series I used Gemini 4 Hydrogen/Neon in
> antigravity-cli to audit the code, find edge-cases, propose possible
> fixes, develop and run the tests above and help with
> comments/language/style.

Thank you for disclosing that.

On a personal note, since it's hard for people reading that to know,
I would like to say that your work on this series has been an example
of good use of AI tools, with plenty of supervision and personal judgement.

For fairness, in my review of this series I used AI tools to help me find b=
ugs,
check bistability and suggest code and wording for some of my comments.

Thanks,
Amir.
