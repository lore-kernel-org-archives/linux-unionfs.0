Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797845281;
	b=AEG2AbSRy6OYNo/KR4nGIm/rHjjfvojXmE6C6TabSYxwyHm+G+RYnxgUiJZZPEtmcICa
	 h7O+ON6TOdnk0kpcs55Zg7nrNAuDf4UqIPC1Bu/4p6s0jk9enjl6Oyu65XaHG4fjDsJs5
	 F4j9pWUDvd1abosWxua1tJv8aXdWxQJ/udTyotdmv95GAi/+yx9nc2CpkUoyx6Ryrppdf
	 swvF/STt+ndfkYc+OlJFPWIBYsiMHSmvPR5afvhc5ix9gjvxizGYIHz9MwDdPpsjZjjoC
	 G8d6gG57AwohvQ9qxWokdVF90jXzEBFfbFBzftEvj9b9Rx1YRV8NZbBq3feIMIEriNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xIpI7JouhhGzHb4tfg7aUnwkP9AGPeS6hqndAaS3ODQ=;
	b=150zzdEsT/V4/n9Tdw/tgcyiyMtOj7Iw6Y8Syw0PRhCY4PO0aDSzM1rz7C03rBrkztpj
	 tjTSG6ePSbgSxzFeufL8Ifl5fA0T2RJxJwNLxZGjT7HnEffdk9rKJUufDw3TiL8QnV3qt
	 G0e33Tdb5HrbaskzErkVFo9NQhFJJlgPNh1is4lsWf9ThromdGH4dtWmYfhHDGN2kMhim
	 RJ0OXJRtH/ysy8CIseYUskKnP5yGYII77zBCnFCJ+JJzsrr/I7NVF5C/v9OKA9r31GFsY
	 V34TTtu2A1f7FRZ+Ns7b45D6DM/1/fhjll15ip8jO4iTVUFwrEpwV2RJpymKGXvbciw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hxheChDN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 648AC606A334
	for <linux-unionfs@vger.kernel.org>; Mon, 21 Dec 2026 09:28:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 648AC606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hxheChDN
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso5107048a12.1
        for <linux-unionfs@vger.kernel.org>; Mon, 21 Dec 2026 01:28:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797845280; cv=none;
        d=google.com; s=arc-20260327;
        b=Er40aPkRrMoqAeExbxQSnlXgoubMy4Ceyje1CbSqXcWWrjAxlF1MbHFwTWEebDyRB6
         j09HIrf00OUtoidZ+iCazOpDRt25ks9kshywkOPUzSnPg6yqPHfibxueOc+dhND98qsk
         6oo4DKksLJbCvgDC8bP/MAHDVxRPNeVqTC/25QhBuzrh5RwZxR7ilg9g24aDPrMyHwoT
         jKX5LWH43OEnkXcZ9T4+a1YgyJh95nWLwKTfcmebZuLkMhqP5ire+hPPwrcWd9wTEu14
         umK1xp4RsOMLxySa8mEcTcywTyS5dleHBMjgVgZblXXvcGIfbQKCxrKPzsv2G7LGU/ya
         p/3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xIpI7JouhhGzHb4tfg7aUnwkP9AGPeS6hqndAaS3ODQ=;
        fh=qvIJyXKFb5tGCsvC97i7au959OP6lgZ7giIYVjBo0co=;
        b=MVFePrZeoMGLBxc6JpV+q2TbBWtwYMqZ7XIw4cg6/Dq/Dxmj53dzoDtpRtadgszGwe
         AvBcPOmpVRB2ehG7DHrnDQVrmAR8qGEBEAaV8bVO7ejddopgYeRXgZzr012qANgAjfYY
         F/TZpD8XWbQZRuvLDtjV8p28ouEWYtdhiI/gpCer0aqx7Ct+81j/Fyh6fUPC0Ebe8qCe
         +kB0p48bbPxPDKv6uFNEQEz4VxnKzTwFR1BsKJBU/f2zjTlDQu90v77aITWowX44GPww
         oYieY/GEVbxswcnKTi2+N4Zk5AeoUPOSYFfppYIQaNpHbuBiDVCAAZAeqAuSXHOF6K6M
         489g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797845280; x=1798450080; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xIpI7JouhhGzHb4tfg7aUnwkP9AGPeS6hqndAaS3ODQ=;
        b=hxheChDNdzZsu9m1DiCRZCXnjrhQVg8vgKq5f5HBvX8Rdy3luA7ehDROs6z5zkDrz9
         BXVjJWUebw0epkeRHSP3a48HtxZb10pMLxArD7zkpk9BnYZ/G2msWVW8VtI09Hh7jocv
         TOoAI0mJdCZpLCisYu72t7g45wZs1Q3eCTCZw6q4Z66CLIvOnv81HixkHR12KNz8PTFH
         VC4kfMRbP8Q4BdOmfZ64QYwkTGf+PnuPuOeheJoXmcPBh/TsqPLEbQAxWQ8+OQNqkHHc
         g3k5hY/n9KTPtkKPsZXC6d7qsEGJHWoAovl2kD7Vb7NMKIznTaPmTAU3WVbqy+bfr/Cp
         zknw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845280; x=1798450080;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xIpI7JouhhGzHb4tfg7aUnwkP9AGPeS6hqndAaS3ODQ=;
        b=u1ObnzGYBoFxC4jN+0XQQq31jQGl6+oCwv/StRtkGWL+sKttw5MpS35JsJCShzUG6b
         lQGjcP333FOtGan6JbdlbYkRtYBpcCHhNnEHQEK4fv3gpQ2dvNydV9hKxXBLQW1SWJo5
         7uTns2vTWEEtYix7JrUCSbuXHhOOcevSDxurN0pAxZ91HO4UpCe+ztsyO7+AynbGUHNH
         h2OWq+sVA6zvupR0oHLqXp5Cun1aeBoduYSBQ1zPSzKrG48OJcyue/UKuTD3Lm4ZTmGk
         gSiOZQJtjWvIR3dZ3obKURYYGmuD6YgtPRmWDDRs6OkBVGwI3d2mcJ0bdVDd7lFWzhaE
         aQOQ==
X-Forwarded-Encrypted: i=1; AL+hErHCg4dmqJZRL1ZWTSH6BqbQJ/ofQrCvNcARpjosuAwqGWMdEuzHhIbMf67P5s5oRFepZW49czopWOztG7Fw@vger.kernel.org
X-Gm-Message-State: AB4q+uHgE/1c6oBf+fqA+iuHaDZqCESZSKcsVF91hhwtdC/LnVUC3nu1
	3SlPv7L01LAUjAyteSTVypItZcSHMCJToadBOgO4x7I9DLoCQevWbTOu4ql9zoGd0xYYgC2JLkP
	h8/l1Avf6HsFSvtzeEd+HVhNJbRzz1Nk=
X-Gm-Gg: AZFdTZdwDp7kkKPalzVPJZ+V0AdNtNKzb8+1lk2R81Mz0d30qGZyRdLFIFeC7jEO57E
	QczMN2UKS3KRRFWXy9YjUeo8wrumJVwibi2NA8xFtZC9dFjXUBI2VuZhdvmyWCdIMYWdSGmZx2b
	Dn0ocxmVwSqCINuKgr7y99wKI6Z9YQwbDtixzBb0bDjBmCL4+pti0mndT5aYdyFRRhH4e3m6b3q
	oq06CvU1b1TkIKCt+o9wVlY9R5h2639Zedulwjw40xf9U6FwRoM3xwpE5kHihgSFKo/PLxo/DYA
	d9D0P9icFOpF14psnxO/FBnKqMafQ6P28KdKnrmp5xb89Zssk76GHq0iesGx/LyIefir7dW0T9J
	AhiIAwaM0kx/t0r1cZt0qNeXxMNRErp6YBHha4q9D61xAlbblN0eE6zjsozuff6D2Jw4867PpJi
	U5LP1H1QRe82tJSOo=
X-Received: by 2002:a05:6402:c4c3:10b0:6c8:7f3a:5a09 with SMTP id
 4fb4d7f45d1cf-6ce613e50e2mr2195013a12.1.1797845279499; Mon, 21 Dec 2026
 01:27:59 -0800 (PST)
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
 <CAOQ4uxizP9yS=yitNphPYmWLO4VveRMO6rL3FcvQC5JMyk40Aw@mail.gmail.com>
 <20261219-zeltlager-distanz-aussicht-d0de8d1354ae@brauner>
 <CAOQ4uxg4_b8kNMacEsm4d=KOvViXbw=9JXraOCoQDYtA_psZRw@mail.gmail.com> <ayi7OFqQVuUh2qcb@infradead.org>
In-Reply-To: <ayi7OFqQVuUh2qcb@infradead.org>
From: Amir Goldstein <amir73il@gmail.com>
Date: Mon, 21 Dec 2026 10:27:47 +0100
X-Gm-Features: Aa3M54piFoxEWV-PR9mQSzvo4KmsBlaLvCXEA8g75-x8THJFdEfZ_4Q1B-52ZXQ
Message-ID: <CAOQ4uxiJ98PWWdYXZCfXE-iPuCQ1x9h3RbE-ZN3Lksj-WP6vdA@mail.gmail.com>
Subject: Re: [PATCH v8 2/9] ovl: expand fsync mount options
To: Christoph Hellwig <hch@infradead.org>
Cc: Christian Brauner <brauner@kernel.org>, Josef Bacik <josef@bacik.io>, 
	Miklos Szeredi <miklos@szeredi.hu>, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Chris Mason <mason@kernel.org>, Chengguang Xu <cgxu519@mykernel.net>, 
	OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>, linux-unionfs@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 6:38=E2=80=AFAM Christoph Hellwig <hch@infradead.or=
g> wrote:
>
> On Sun, Dec 20, 2026 at 12:36:58AM +0100, Amir Goldstein wrote:
> > Unless I am missing something, if fs declares
> > SB_I_SYNCFS[_WRITES_ALL]_METADATA, then not only can fsync=3Dauto
> > safely select relaxed vs. on, but also for those fs, we do not need to =
track
> > inodes for metadata updates at all. right?
>
> Not sure for what level of "all metadata" you're aiming, but at least
> for xfs, the VFS inode dirty tracking is used for relatime (and nothing
> else).
>

Yeh, the naming of the flag is a bit of a challenge, but Josef's descriptio=
n
in the cover letter and in several patches explain that it is about all met=
adata
except for atime, which is why touch_atime() is always tracked.

Thanks,
Amir.
