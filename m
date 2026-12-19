Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797714338;
	b=o/CndKdYiQk2v5jCQQKhblSqZHb1jNXNNkmJg8yFkirVNdWqMKZQVLKRlQCOID0yu0YD
	 DhE7MHjgtKcvwLqn+mc7Ev5ngymp1JwI15Dct/py0ZmY8jpAeyrueRNqTu1qV+CYzEM72
	 tzXeAYqkqZnIw8fFulLJ5jc09bvWaV7xuWY+f3qyeZc03nrGn4Kna194/KW0vBGqq9dur
	 rZGSmQ0xvpGTcHi+piNqiSOunqDwPlnYB8n8ZLhTlGqwhOTERxJl0wDIS32r/Ev3Uf0yv
	 +TLE3ZEpMPU6XHGbhty0ZJexSHrUyPpVg19Q8+RvLGe1zubXlmSDwfsbHsM+fVJ41Xg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797714338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+wVRSEbY3EL+ddVL46uOMH+mwo75bokHEeRcizeeOYE=;
	b=SuNVSyZ7Tp2DcWZbOG2uGFwoxabo/MyVFRJGyofEX0kkzREc0hgQeMdQLnZtRBfRIhwj
	 AZQcUAy4o0nia6NjxvrPHQ/7sBco3at6J3EMfbC67yKubyJKzBYnDrLXDwpzu3+StG2Tk
	 J0gNfodLNM82AaQV668MmC20U1zt9ZEpstgbX/Ytu+R1pVMuOdVFUASkilBkcwLcAaomd
	 UZsYPjeHv/JltSaR4hxBMC/NE3muVG2ZgRGiboDt7fjxpLHT1pAMsQF12A2AxS6pFKxNy
	 SR43Dwc/PT0k+l5Uct0qT2h/MCV0U/BMfKMl1NTgM3AgFkdNoaf3VxQzMR6rHWBXSnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NjT39vjv;
	arc=fail smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E065E606A333
	for <linux-unionfs@vger.kernel.org>; Sat, 19 Dec 2026 21:05:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E065E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NjT39vjv
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6c7627eda34so3593929a12.0
        for <linux-unionfs@vger.kernel.org>; Sat, 19 Dec 2026 13:05:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797714336; cv=none;
        d=google.com; s=arc-20260327;
        b=YFsRtCmPOn/Qmzqk7UvkvycgvzjzxUziAjSR/6qHCXPqR57/rbF+Rhk/uIPfcB6ZZS
         eUJC+Y8s0+CUl+HkhDN4oV688M+LwKDhJredVnoQREobONgLgPFTFk2vbO+WvpRLvCIL
         PQcG7XlLGvDX0mVx2Sfv2lRrIEiM3kVQpmXEG1/j0AYvPM6xgwbXfD65GeqePywdT7QO
         nUpdwnj6LKoiLMjf+Jo3CWdUvhUfFNUVjhIkx1vFmeebGyxsmJ9eCR8fgByW/b5ZwiJa
         U0qNMUawTruMqRHYYrbCk3R59viIUUgU5RcLzAH3xEuJ+5fMc8yNGK//ZWR2U6FnBmG+
         fvDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+wVRSEbY3EL+ddVL46uOMH+mwo75bokHEeRcizeeOYE=;
        fh=eqrhth2YLMGw/fnNAhmnIcfUWsXFCIdBYvQeKt+xTuk=;
        b=Pwk0FEf8D/Cgqe7F1P4buI5aR6T38GiUMtkRgCDtdkhErjtE2RZgmg+5Bok3VbL9iZ
         aZqVJyVq5JFPgJCFcETKffkTZdZRUept6TKCDqJ5dQFJed6IZ/XcUoL8eyGuAWSPV9iw
         CzgJK/1ihO2oI9w/Dkc9xU9WVee10j7KgLDux7YKyhNbuTZj6wIssvkEd04CX/+HV20U
         oYeDtaBkh2PJWwBBcmIS2SjSuC5pgVpg5Grm1N9J9sQs6tQ1bNqQwB2q9maEBqTibnYA
         FNWQdvFqZSod4T45442Ey/FkAztfhepqsW4T7mpFVokdbRBDPnTTPXlj9kwHPpju89sI
         CmJw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797714336; x=1798319136; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+wVRSEbY3EL+ddVL46uOMH+mwo75bokHEeRcizeeOYE=;
        b=NjT39vjvNX1xzuPEiWIsz5cQu44y7/g0zn2zwABMEgo4J2cOEOvHrGz22o2l4Epnm0
         J0XtVwY1aMW8LoyIhszwv2pJCRKWbWELzOrzl8F+Eykiy75BH+AxRo+UnsDdfVS4pDse
         ct1KpC2n0ly2MF99h4A9TUZrcpXgJ6MlaGP8AMjKZ6A2dw7wtHG7Ix3MoLlvYGiL6+Zo
         0HKe9Pi9rJZMmBJSHhcH2yPjsh6b4tgtm0wQbFBXr9EP+TOMDFLbPVODgk/1ULYwdoF3
         sGPPx3kczKRDxl/2ekAtqKNbwYm7RpHwkfVERCrHHKQO/ZERjq4vtsHvXs4tOOId9wUR
         hUTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797714336; x=1798319136;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+wVRSEbY3EL+ddVL46uOMH+mwo75bokHEeRcizeeOYE=;
        b=Qhwv2IUHPEU+sB6KXCe2mxA0m82+RYv/be5kd64I07esS9i6BTGeVgE+IP35iw6i40
         fAF9jz70uQgR92uSEDs/V8I2oq934zhoXK8kkXkA6yPDn2wRijZEGUZgQPyA0az9n4bN
         6iXAX9+WMynUcYHCEVCNfFoEBwzEIPea37Cfr/v/+OVOV2Lfp5aZMICPpWw+IhI7gpLV
         XApSmIx8tJLnU43o2G5vsFRMS/QM1BiYH4okn4utmMp5MKbtdfUjFiOV3+ffeKIWIBD2
         6zzgUv+vrYK2fhYkqkDWBvHS8pj4UextNWU1BA1jwiHz7VVoDaw6PLKDQXE1iZH6jEzJ
         hI/g==
X-Forwarded-Encrypted: i=1; AL+hErFI77tTeo6P7B2YjSuKqiCOzMnqQJX0Sn5ednTIjKANq22RSe/GqBL4n+QPC/XAF7u89FBFpdMRy0D5nsvH@vger.kernel.org
X-Gm-Message-State: AB4q+uGo1TR0Lv1FOdKklbks7ANhYTBhs8oHN7rYKcdY2T51PHi6tKKV
	pi8o/YrWY4CMDCqmfrD8xXinHX4TTnGO9VpZKyJdqCsFwnBcJjnaUMMMtzM0F7CmcPP1nkHA6HW
	ZJ9De6lAveVep3//c6NptoRIB6pnV9c8=
X-Gm-Gg: AZFdTZfQeYGO0ZQf0xVfG7FQIP/d8sNycYBa+gwGlS5KWhA4K0qSSI6PB5P5bedFCwV
	g6kwwXKeq0HEnyn5oib9qM2kXg6HCgOjuGfu7jP65v5MX3C13PieZLmsiqw2Ts9H2Zi4/7TSbeM
	n40D2wkiRsdLlvQTszX8UbX6QmFsE4jbe4e+2fh6NtfM6fLn6f/V0AiXx5VZi/slIyDhOExV6DZ
	xGurT+TqZpxX4tY1k2BZnv2wsHiCcYMBlmKdCuO2L6KdHkDohxbGCfWbFypmx2iNv8LvetodOzN
	pwjDY8Mauo4P/K3Z0eA/3g0smFWSYnMfi5kr352TjhX5AVr5wzbKIZW4d9rqKYHuPBnVkSNG+pa
	GgArRaS0C3iMSrXXDWjaDG7ZVkrZvburw1YskhhnBHdis4qIS6vn+fHHQfr5cWluiZe7HVsCz5V
	z4NoxRsT/QppSN9b4=
X-Received: by 2002:a05:6402:364c:b0:6bc:ab23:9484 with SMTP id
 4fb4d7f45d1cf-6ce64494834mr1065865a12.23.1797714335874; Sat, 19 Dec 2026
 13:05:35 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-b4-ovl-disconnected-revalidate-v1-1-f9bf277d1a43@gmail.com>
 <CAOQ4uxj=9YRXBSHnRMre8F-RE7y4DzZBRHCNGtwwwo9JwN8Vjg@mail.gmail.com> <20261219042742.GB989762@ZenIV>
In-Reply-To: <20261219042742.GB989762@ZenIV>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 19 Dec 2026 22:05:23 +0100
X-Gm-Features: Aa3M54pw8Ez0R9vWkx_d0hHBrjrZEfN6wXZgWuqT3kZYxxr8EfwUWrPG9YDHzwM
Message-ID: <CAOQ4uxg7jLZf2N5x3vmDXMnRZZ_V9Oe9F4GsnN5xyrvGW1ZFZw@mail.gmail.com>
Subject: Re: [PATCH] ovl: do not revalidate disconnected real dentries
To: Al Viro <viro@zeniv.linux.org.uk>
Cc: imeoer@gmail.com, Miklos Szeredi <miklos@szeredi.hu>, linux-unionfs@vger.kernel.org, 
	fuse-devel@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 5:27=E2=80=AFAM Al Viro <viro@zeniv.linux.org.uk> w=
rote:
>
> On Fri, Dec 04, 2026 at 12:53:14PM +0100, Amir Goldstein wrote:
> > > +               if (parent =3D=3D d) {
> > > +                       if (!(flags & LOOKUP_RCU))
> > > +                               dput(parent);
> > > +                       return 1;
> > > +               }
> >
> > simpler, before dget_parent()
> >
> >         /* Like the VFS, do not revalidate a root or disconnected dentr=
y */
> >         if (IS_ROOT(d))
> >             return 1;
>
> Careful - the use of IS_ROOT() is safe here, but it's not immediately obv=
ious.
> It *can* go from true to false right under you; what it can't do is the
> opposite (i.e. if it had been false, it's bloody well going to remain fal=
se
> ever after).
>
> I'd suggest adding a comment re apparent racy use, to avoid getting reade=
rs
> confused and KCSAN folks overexcited...
>
> PS: proof is based upon the following -
>         * all stores to ->d_parent are done either in __d_move() or to a =
freshly
> allocated dentry with no pointers to it existing outside of our stack fra=
me.
>         * all callers of __d_move() are under rename_lock (exclusive); an=
cestry
> of all dentries involved is stabilized by that.
>         * stores in __d_move() are downstream of the checks that would fl=
at-out
> oops if they _ever_ ran a risk of setting ->d_parent to dentry itself.  T=
he
> proof that these oopsen really can't occur involves quite a bit more than=
 that -
> call graph of d_move() is not small; said that, for "if IS_ROOT(dentry) i=
s false,
> it will never become true" that's not needed - these BUG_ON() are enough.

Already merged.
I will queue this fix:

-               /* Like the VFS, do not revalidate a root or
disconnected dentry */
+               /*
+                * Do not revalidate a disconnected dentry.  This lockless =
check
+                * is safe because a false IS_ROOT() will never become true=
.
+                */
                if (IS_ROOT(d))
                        return 1;

Thanks,
Amir.
