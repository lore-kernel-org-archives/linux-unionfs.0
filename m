Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797676313;
	b=rjDkUJnxaw13BPSW15xI4ORJsv8ohbn4aG9xlLCQ557nNil9+hoGRiDo/rE+ureS36Eo
	 htBeySG1DftstRF5DVRuk6V7sgIKm0U9PYBkpiO2xygO3GtCMLWiBbpdnQXIEWJWt5uSF
	 UqpzQOqwdfhsJFFsgg4R9YjZRR6SdwFJ86NdHCU1dVRnTZyIyESezM/t5b1xDv+OzDV/0
	 iCk/4vEf/vq5LzAOLZFuQHtkOBIzyMAlJ/2dus0b5wJqBUbKzQCxmUZoHQBpWxnAzEH4R
	 wj2aB2bnTMywt7G2En2Z+bEoZhMpzlrdJuNphuAscPI38Mu4ch6hmTTgv85r512tMHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797676313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CLXjBWww9PHcEWYukd+CHZsI3llIPgf6ow6VftQKm2Q=;
	b=EdEocOvvGMAZeNx2PVxUjyXQvtfbdYjid6u1/ieIKqNUHwLRBPut3Ote1rGvZBiOJb9W
	 DtgkrbL+/uyrOrSrZaCAg6TIUzeC2sqHzPHAI35ivxlds5Ufhy+lhiHJUdUfV6ni+Q4xL
	 jTvi2QesIrQrNgcB8NGKszGOCV+FmA+eGgCV4svvS3PaWyV6GmNWhx2/20KiHQHwust3X
	 /PIL1MRUulwk8QN2A+9W+tzianYIntTfzyB2fbIrMIUC63YFl182xU4FyyYlkm9apuPw1
	 uPDXVrVBxCvucVExA+Md5SEFQfWMpR6mG0Ju4298JxQX65sG7yWZufLunbee4U/yEXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xjc7dd7g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E85F1606A331
	for <linux-unionfs@vger.kernel.org>; Sat, 19 Dec 2026 10:31:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E85F1606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xjc7dd7g
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so3166203a12.1
        for <linux-unionfs@vger.kernel.org>; Sat, 19 Dec 2026 02:31:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797676311; cv=none;
        d=google.com; s=arc-20260327;
        b=IXsFfPgLqrtJphMetuh55lsM2ERZhQv/GIfA3BFvWFznr7YXqJIc9885UWEO8uL/P3
         Fgln0VdjkINE+NDY01LoT6nJTQUlrHrn5DH15h/5CtlI8+qpgBAeSjYIr8w5m/DGCYuZ
         RAzG5+KngZ1twuC2zrMLzLzG2+k1y57RU6UPNDB8ecelq1uAlrgv5O6vaja2izb0sM/W
         t53BgDwb/sJm2c/q5P6KWqiTNrV5lqBy1H6B4xe8MwExS0Znr028KGztuxVX3p+cTbf7
         wBDeXSff09BT7Asl3klIMsro8RBQg9VCnO9vQZAjr9rXiev4+llO5zU0oPfaIDhjqN8K
         g9SQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CLXjBWww9PHcEWYukd+CHZsI3llIPgf6ow6VftQKm2Q=;
        fh=FqzE/FRRYhuiuvkLds/y6SOMa+3aZi68IX93TMTypv0=;
        b=l/S8MbG5KjkEqs6aWyA1jxwLES6f8OL0UXV+zfgGPa85aLCRhtOrfbLuylphioCWo2
         Khq5cboEJFhVZCRgqEwxDunI7jf/wEYtjhq62L60Ro0QPrHzc4JVnK7fZu6mbanrnXcg
         6fnYVhpJV319+oy3ZigOKyv5kUKkYHNLBQu0n5IzazpATHrzN32KbQrPs9cA44uGyjD2
         bI1zzWSRIs71/gKKOsiWB43Yxp36k4a7qjndwPirCnEEo2UUR9pgXPbdJ8rBNzCue7d1
         HkTbiuFC0Dl6dRnVJVG+nwI3D1hJrxcWbbGSL5KQ+TikGODA14VQIrVIpQSYqyDSaiUa
         48oA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797676311; x=1798281111; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CLXjBWww9PHcEWYukd+CHZsI3llIPgf6ow6VftQKm2Q=;
        b=xjc7dd7g1+JfC5HHO57b1l9IOYDXIKCLXJ9NfuuRiA8oFNfedWi5ATvfGHcUN4fvA1
         mRJipkCInVwBiJSoflz6qb6D12kR2+fwvUh4OmELvN+R9LeCbCPDJ9Xb6mIedsPCRwuu
         WhLWOBEJpp9AFPOjOPhLRQDvS5o/+xjkrmqgpRzj0+638hA10bkoGB4rUhyI007tvkxt
         OlnaRpAt5xbxt5tvQMUSgd4Get4iGUwnOiFbxGj2HMOfUDvQMFIgSx0XxNG8q4p46I2F
         9Fo4PVlr86nXoxjLude2IMPJIH7OvCxMk5R2xZsnXao5u684xuG1u9fhBf+rGnceTz/3
         kTnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797676311; x=1798281111;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CLXjBWww9PHcEWYukd+CHZsI3llIPgf6ow6VftQKm2Q=;
        b=Aj0v5s2caOy6Atn2eh6jjcjXDTwzPiWQz+MqMIkJ5mDo9BGXUkTH0KWAFoBgWgvU/S
         909Iybg43IQLjAeh4NDxbSIL+mcaormjxw7XAdgAsDUriYxyqpXZRFLQR5VJMZY39hYq
         k7+8juhb4jbRU0atElo9aplm958X7w6Pmyp+w1Eu6RniIYELPrNRzMkyHAiAfvaJWYII
         hfMdFZqHjI06vp1IxhJ4vE5jcrrxloks0JP2F2IpKxvtLEnYZ/PMJzVrGYOfCiqoygK/
         wPMvLI+uMKAa2mWYJFJNH0JBG/KxD2arzSxQL+JbzV2IJ0zf63UX+ABfp5KCtxiQoUer
         zlXg==
X-Forwarded-Encrypted: i=1; AL+hErEIQRyfrcivkHYKAaxv0MBYArqaGyVpeU2d/9XB9fW14ThlqAerQlsJUco7FZZSK7cgxhze+wX+6MszzsFj@vger.kernel.org
X-Gm-Message-State: AB4q+uGkSPPL/F0AAf0JDrxBaXcqENdUXLC8DRs2lzgIDm5mLomZ1hqm
	7pgom+pF1SXl7qqrI2GcGpu3Yxr5qsHfobEUtBaGXtGzZ3vGkP4suOSgR9uhPgtDXZtpBW+JbYv
	dYR1qJqscivMdqlCVW6Rm04PGgsUnEDc=
X-Gm-Gg: AZFdTZcfhZuwdp4DXT6DJ+frW18dvXxHw93JrdYrX8LrqWplDJyzQoAnpAU4o3T4gmY
	h06fNNld6UpAh6mRq/MU/ZRopqskYAC8J1nRkK+knhAUejXWEqDB3YIYE7YD6JZtwxIvcQaGYNp
	WFEnERGJyYpB9gRsmceRVfVHq95NBGpM/6vTM40dYcBVi0N6BMNKwyKBZyrZmyPXDyHXqg21ybC
	q58QhTOfxbm5PzSd2wrRgq4C9o7wFNJas2bowMChb+/WtnhaDjTtOjFl3BOuzPrAPw1EzwR5QHe
	FQVclRZVBMAvp64lahqFzRfR+KiEMrJUjiN4YrBiHM3oenW86rf6y3yUAnDO1azGc9wXXzwp5tX
	q895DEZ0QppMhlUZ9dA2rNUgmG+FI6LeRtC531n4tU3Wvx9m2qcWHTC0Es3w02R/jtLPH8sZYXT
	T1FRQhbEdTC55i3YE=
X-Received: by 2002:a05:6402:4143:b0:6b7:cb04:7370 with SMTP id
 4fb4d7f45d1cf-6ce6459088bmr502189a12.12.1797676311035; Sat, 19 Dec 2026
 02:31:51 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-b4-ovl-fixes-v1-0-96b0ddbee4fc@bacik.io> <20261217-b4-ovl-fixes-v1-3-96b0ddbee4fc@bacik.io>
In-Reply-To: <20261217-b4-ovl-fixes-v1-3-96b0ddbee4fc@bacik.io>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 19 Dec 2026 11:31:40 +0100
X-Gm-Features: Aa3M54riyJa6ns9Q89oLmsO6GGxEc65RQPlZ1n25XIEpVGvnrsDfh5siJhzBf68
Message-ID: <CAOQ4uxjtjnynGb_VjTOYb+U+eFmCcz40Trg88mJ+t7BfBWJyuw@mail.gmail.com>
Subject: Re: [PATCH 3/5] ovl: don't check permission for readdir's own lookup
To: Josef Bacik <josef@bacik.io>
Cc: Miklos Szeredi <miklos@szeredi.hu>, Christian Brauner <brauner@kernel.org>, linux-unionfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, NeilBrown <neil@brown.name>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 9:24=E2=80=AFPM Josef Bacik <josef@bacik.io> wrote:
>
> On an idmapped mount, a directory listing can fail with -EACCES.  In a
> merged directory it can also leave out files.
>
> ovl_cache_update() looks up some of the entries to get their inode number=
.
> It does that with the mounter's credentials, but lookup_one() checks the
> search permission on the directory with the idmap of the reader's mount.
> That idmap says nothing about what the mounter can look up.  So the looku=
p
> can fail although nothing is wrong.  In a merged directory the entry is
> then hidden in the readdir cache, for everybody who has the directory ope=
n.
>
> Fix by using lookup_noperm().  The reader doesn't get the dentry, and if =
it
> isn't cached ovl_lookup() still checks the mounter on the layers.
>
> Fixes: adedb6a00a1e ("ovl: allow idmapping overlay mounts")
> Signed-off-by: Josef Bacik <josef@bacik.io>
> ---

Thanks for the patch!

I staged it, but please followup with a regression test, suggesting
TEST_F(idmapped_overlay, readdir) in idmapped_mounts sefltest.

Thanks,
Amir.

>  fs/overlayfs/readdir.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/fs/overlayfs/readdir.c b/fs/overlayfs/readdir.c
> index e15a3fcb256df..f7ad63c92582f 100644
> --- a/fs/overlayfs/readdir.c
> +++ b/fs/overlayfs/readdir.c
> @@ -598,7 +598,7 @@ static int ovl_cache_update(const struct path *path, =
struct ovl_cache_entry *p,
>                 }
>         }
>         /* This checks also for xwhiteouts */
> -       this =3D lookup_one(mnt_idmap(path->mnt), &QSTR_LEN(p->name, p->l=
en), dir);
> +       this =3D lookup_noperm(&QSTR_LEN(p->name, p->len), dir);
>         if (IS_ERR_OR_NULL(this) || !this->d_inode) {
>                 /* Mark a stale entry */
>                 p->is_whiteout =3D true;
>
>
