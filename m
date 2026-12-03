Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796293020;
	b=Twz7UE+DyiKT0QWygwzjUYDUqlvCPMzV1EopqjR56c+oM+dwOoIQZiQUbGUjxGCsf4ws
	 DWUgfedzID6j61QdEmvta1wt73/4RCMffJEW2CmAFIDRDfkH7ikKds0RMnFUT61kXuwbr
	 jaZVB1HnLvv9QMEBpx1tGgkVmSCBP4RAoJkqVauwhmT3psv43ncUCa8d5c/BxF72CMUKp
	 HaB2LkkZOO8+IA1CuQcmDFADPEAaOpn6d6IHcLqRHX/JjMZ79aQBkDFBcjvLnapoplTJb
	 MjvOuO8Th2nccaT9M7o+0sA8oAZ5jkUWVjt8D1Z5SuxRohd5LOX74VLlus5vjyTquhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=pT86BNdm0YNwmnBHWAEZehGK5AcR+0+J87lW7o900Os=;
	b=tBmIhpHMQf1y0dL9Ud44Q7OaL3bpxnY7UZBYPrSj2IaIFdIBXsvS1sRIk3NQifL4QQSk
	 Z/Keb7VnknsgoHJ/hjvSUlA91/6j/3KJs0xUr7vMN7lJ1prFvwwEoFhzSI8vZm2NXmYcN
	 vLUA19X8aMN44vZduoaTBKQ+zw4XslFZyMWQgEgURc274rOMdEWmuqLR4IWY6Fw7hAm7y
	 1pLqzMBX8T7xuetLn2DT6cSGXVIqYu2/EssY5iHxjiJSL0cuhvFeGto/R9xhGYUlrQkM0
	 +1YbM4TbXG6IpLKYL4nrp/b8jWzh11582/AwySKcrM8WDFU6C1FXVDs1jtMWBQ14ApQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JzsS12Nt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03173606A335
	for <linux-unionfs@vger.kernel.org>; Thu,  3 Dec 2026 10:16:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03173606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JzsS12Nt
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so14318698a12.0
        for <linux-unionfs@vger.kernel.org>; Thu, 03 Dec 2026 02:16:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796293018; cv=none;
        d=google.com; s=arc-20260327;
        b=WVev+iRI7Swx3I/6WKad7XOS3gvE4pHJMNqtp+gKCAoR9Rsf49O5YrwrBr2Ll0HKjx
         UDIczg/6NZDpn8w1MxXF0eeazPyZLeNlrCGswoflhItKSI08XRXAJCbi9UiY+crvK/Ud
         osTYMm4kLMuWgtL1u5HQuqoVWGlJFrWZHb37nlwKvNV2pfFOtWmijkzniwq3bmezoaPO
         GFZU38dvYADE3WzWkpAkEw1THh0qov7l47t2ZzRS2lEMzauZsxQaKJ/ZTi+oM7i7GbjA
         nnr8vdMFVWFe6GHdVJCM9ze4bbranFSNX6oG4EleJJe1Fzvs+at9UDAre73XiGOcDaY/
         3Z8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=pT86BNdm0YNwmnBHWAEZehGK5AcR+0+J87lW7o900Os=;
        fh=yg3VX4dfB/D1Nih+IHq9FKdVY+gT0D3cCGSN8cGQSkU=;
        b=H1t8NV84Hh/4WH0Z3lvKK9oQQds2BCgoj5HjYw7zVeovestp91QCHkG3KgWNtzqzg4
         yPgVfuGlF5dQHQSRAsEF5WTP/LsrqVmDuSA1c+r9KyN2QtUbpfO8blIo2+RbBWz/okUn
         yDE7ogVbog7BTSfacvhJLEW2BMK+S1v/5nyWfbO+zxbRY+vtrnomw7Tq3zzaPKJDftqg
         V0TLr6keeVvbyWTtbrP0JwVaEaYjULKZECRidZRS3cwqW/WdG1TszyOHawWwe+W1Yi7v
         Xr+wcOlIPilR6a09YCOoz7R/PbiyNVNfGNjUUdSKnlAmFAghQvTrxWJWQw89lHUyouL/
         kReg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796293018; x=1796897818; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pT86BNdm0YNwmnBHWAEZehGK5AcR+0+J87lW7o900Os=;
        b=JzsS12NtI2BeznCKKlN3uAopbt6toarEbSAjISp73escvyLs4OtS2mhhVMi5i9Qgo0
         Pwvw/tKgQABuvqVp2mIbo+jKzOPSFjAUteqWQXQXlD5YmGj65jjSygJdr7ioNQ3i3Kd7
         9XsFG0ziWAV+AyYhed5kiJfGNdBdmNDjwOWG0M2er4F6PRzx36Y4gbEG+oMYi6MB31XW
         letPWEaKgBrNAB6NOVPOvfiSBtN/PC/V3ei4+aOD2ao7z3SbtnGdagZiBpkotvdmdDA1
         fYfsW7cowxvwqHISJTsqzAe9on/2SvWPfaAtRa4QRM1da32/MDMm5e6honO9AAKwJgKX
         HFIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293018; x=1796897818;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pT86BNdm0YNwmnBHWAEZehGK5AcR+0+J87lW7o900Os=;
        b=I0ADXvrqQYvG4q8s4N6brItWOU021XUF1y0yCjSUSsahBbirWolImMzgURGhyGZFQI
         hZnEk9MOE7cQFg6Dx/7WwR/jsKQWZhJqhWhgcCPuwJhXXi0TA1Ed/2ymcDnb4v0T8/E0
         oWjL7MbhklB0vZmJyP93YsJSrL1Y0dYB8zYxdJGcLeOwj3YL+1/IvPX7TkQlkieARuAg
         BSqd0ijMFSgYH4PXbUOf6AsLoHzRncpipAfQKkXDNGcljXFJEmnj3u2fSU3r0YEOobuS
         /1CW2SdLPAvbt4bgO7ig9Xh75uiDSlF1BBfHFjx/QsYK+uLw3e5AgOLuZjqMv9wW7Xmm
         Nw1Q==
X-Forwarded-Encrypted: i=1; AL+hErH2Ukb50g2fGplKh4weCCkCjmnMDrfo0wYtfhuB5wOOXhEcwuOBFLhvvQFOWrN6RKYrBy7vmWQCB7ia40iJ@vger.kernel.org
X-Gm-Message-State: APuU4Z8vjQYCNE0oU/LSqpDRRSa4ud6FkiAY98xnRSsP9DsniwrTjfC5
	sdWqlLR/rLsLg45XkSqJLhDi3vpxGp4w0XKM0QbjG+4ACkTt5ZuNuLS6PTbjLA4uz7CxDxVM5Mn
	YCdZNX+NQJpOBCSjA4xQNRU48mj25l5A=
X-Gm-Gg: AZFdTZdEa2wg6ecUbFMWcNiBd7GaZhTQmY0az6jAjdKrQjaoIHcjahYwu4sWdnwCYw1
	RFM1XxGW5PhbbJRk3c9JOoFvooaI1ZaC1twMnhf8ToLrrnvJuTflYakX/8dk8ty0ZrqLNv3IIVV
	0TCqER+NBcq+SspbLx34lvnroZ6br/eB096uKa6OAV8omz9d+kbzYoctGEs+p8gorBndZ58LEY2
	ywhU4o1NjWgXl1OPD3glRM4XGi/fMnS7fYiJ+oWBCJ274d5v8Zy06noDgqk5KgWLWz1+rcUhEfe
	xBOqzWH94ARZieW+jkrDCy8ebSPN5GnHT21reuuD0xXQdHX933OZDllBNSFzvk5KLSdpnwapXFa
	pCOYxq0aoo4v1yK6kMp9bPMYnndvYbmWhweTt/sgzkGK7o5bEYwmk7XsYxMOpY+Ap3QUxuA==
X-Received: by 2002:a05:6402:42c8:b0:6ba:c8d4:1cad with SMTP id
 4fb4d7f45d1cf-6bac8d41d4fmr23764566a12.15.1796293018090; Thu, 03 Dec 2026
 02:16:58 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203020416.3569911-1-dmnk@google.com> <e983d54f-bb4e-44ad-8aff-eb2c350082a6@kernel.org>
 <axEy7hfKP7glNo9X@gremlin>
In-Reply-To: <axEy7hfKP7glNo9X@gremlin>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 3 Dec 2026 11:16:45 +0100
X-Gm-Features: Aa3M54pPzmZtDly33E3lLBQ4KzKRGEwEaY_ZdApWEy-xodIpAVj0YRVOlH1F3Uk
Message-ID: <CAOQ4uxgYLa1=HB2kM9L_6eMNARrqp53eRZ4=m+kJdgYbw3ObKQ@mail.gmail.com>
Subject: Re: [PATCH] backing-file: enforce write seals and writable mapping in mmap
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>
Cc: Dominik Maier <dmnk@google.com>, "David Hildenbrand (Arm)" <david@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, "Liam R . Howlett" <liam@infradead.org>, 
	linux-fsdevel@vger.kernel.org, linux-unionfs@vger.kernel.org, 
	linux-mm@kvack.org, dmnk+artist@google.com
Content-Type: multipart/mixed; boundary="00000000000041c8800661b80fee"

--00000000000041c8800661b80fee
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 10:16=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.o=
rg> wrote:
>
> On Thu, Dec 03, 2026 at 09:33:34AM +0100, David Hildenbrand (Arm) wrote:
> > On 12/3/26 03:04, Dominik Maier wrote:
> > > do_mmap() and mmap_region() check memfd write seals, FMODE_WRITE, and
> > > mapping_map_writable() on the outer file before calling ->mmap(). Whe=
n
> > > backing_file_mmap() switches vma->vm_file onto a backing file,
> >
> > Ehm, what?
> >
> > Lorenzo am I daydreaming or is that completely shaky?
>
> Yeah sorry Dominik, this is making changes to core incorrectly, mixing an=
d
> matching a bunch of things.
>
> The problem does seem genuine and local claude confirms that, but it need=
s a
> significant rework.
>
> Given workload the simplest thing is for me to take this over and address=
 all

Lorenzo,

Do feel free to address anything you feel like in mm, but fwiw,
I believe the simplest thing is to not allow this from the start.
Dominic, please verify the attached patch.

Note that Christian has already queued a similar patch for banning
pseudo fs passthrough files [1].

Miklos, do you concur?

Thanks,
Amir.

P.S. I intentionally placed the gate outside the S_IFMT switch
to future-proof non-regular passthrough file types.

[1] https://lore.kernel.org/linux-fsdevel/20261110-work-loop-pseudo-v1-38-4=
c998976c6c7@kernel.org/

--00000000000041c8800661b80fee
Content-Type: text/x-patch; charset="US-ASCII"; 
	name="0001-fuse-refuse-kernel-internal-files-as-passthrough-backing.patch"
Content-Disposition: attachment; 
	filename="0001-fuse-refuse-kernel-internal-files-as-passthrough-backing.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_mx7dvrnc0>
X-Attachment-Id: f_mx7dvrnc0

RnJvbTogQW1pciBHb2xkc3RlaW4gPGFtaXI3M2lsQGdtYWlsLmNvbT4KU3ViamVjdDogW1BBVENI
XSBmdXNlOiByZWZ1c2Uga2VybmVsLWludGVybmFsIGZpbGVzIGFzIHBhc3N0aHJvdWdoIGJhY2tp
bmcgZmlsZXMKClRoZSBmdXNlIHNlcnZlciBjYW4gcmVnaXN0ZXIgYSByZWd1bGFyIGZpbGUgb24g
YSBmaWxlc3lzdGVtIHRoYXQgb25seSB0aGUKa2VybmVsIG1vdW50cywgc3VjaCBhcyBhIG1lbWZk
LCBhcyBhIGJhY2tpbmcgZmlsZS4gU3VjaCBmaWxlcyB3ZXJlIG5ldmVyCm1lYW50IHRvIGJlIHBh
c3N0aHJvdWdoIGJhY2tpbmcgZmlsZXMsIGFuZCBzb21lIGNvbWUgd2l0aCBzZW1hbnRpY3Mgb2YK
dGhlaXIgb3duLCBzdWNoIGFzIG1lbWZkIHNlYWxzLCB3aGljaCBwYXNzdGhyb3VnaCBkb2VzIG5v
dCByZXNwZWN0LgoKUmVmdXNlIGZpbGVzIG9uIGZpbGVzeXN0ZW1zIG1vdW50ZWQgd2l0aCBTQl9L
RVJOTU9VTlQsIGFzIGlzIGRvbmUgZm9yCmZpbGVzIG9uIHBzZXVkbyBmaWxlc3lzdGVtcy4KCkEg
ZnVzZSBzZXJ2ZXIgdGhhdCB3YW50cyB0byBrZWVwIHRoZSBkYXRhIG9mIGl0cyBiYWNraW5nIGZp
bGVzIGluIG1lbW9yeQpjYW4gY3JlYXRlIHRoZW0gd2l0aCBPX1RNUEZJTEUgb24gYSB0bXBmcyB0
aGF0IGl0IG1vdW50cy4gU3VjaCBmaWxlcwpjYW5ub3QgYmUgc2VhbGVkLgoKRml4ZXM6IDQ0MzUw
MjU2YWI5NCAoImZ1c2U6IGltcGxlbWVudCBpb2N0bHMgdG8gbWFuYWdlIGJhY2tpbmcgZmlsZXMi
KQpDYzogc3RhYmxlQHZnZXIua2VybmVsLm9yZwotLS0KIGZzL2Z1c2UvYmFja2luZy5jIHwgMyAr
KysKIDEgZmlsZSBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9mcy9mdXNl
L2JhY2tpbmcuYyBiL2ZzL2Z1c2UvYmFja2luZy5jCmluZGV4IDRlNGZiODEwZGRhYTguLjI4N2E0
YjZlMTg1MjYgMTAwNjQ0Ci0tLSBhL2ZzL2Z1c2UvYmFja2luZy5jCisrKyBiL2ZzL2Z1c2UvYmFj
a2luZy5jCkBAIC0xMzgsNiArMTM4LDkgQEAgc3RhdGljIGludCBmdXNlX2JhY2tpbmdfb3Blbl9m
aWxlKHN0cnVjdCBmdXNlX2Nvbm4gKmZjLCBzdHJ1Y3QgZnVzZV9iYWNraW5nICpmYiwKIAlzdHJ1
Y3QgZGF4X2RldmljZSAqZGF4ZGV2OwogCWludCBlcnI7CiAKKwlpZiAoaW5vZGUtPmlfc2ItPnNf
ZmxhZ3MgJiBTQl9LRVJOTU9VTlQpCisJCXJldHVybiAtRUlOVkFMOworCiAJc3dpdGNoIChpbm9k
ZS0+aV9tb2RlICYgU19JRk1UKSB7CiAJY2FzZSBTX0lGUkVHOgogCQkvKiBUT0RPOiByZWxheCBD
QVBfU1lTX0FETUlOIG9uY2UgYmFja2luZyBmaWxlcyBhcmUgdmlzaWJsZSB0byBsc29mICovCg==
--00000000000041c8800661b80fee--
