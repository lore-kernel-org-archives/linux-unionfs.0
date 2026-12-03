Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796310330;
	b=X7YsRh/4AjEKlAJE/Y22F0tCvJwWY7a2gy0ezxsoBLj72kr7IodXSpx66AquGm2EFY7+
	 psrSb/lHZ8Dp1CRZUY4HVL/9l4l1a9uUMnj9w0yGbVyBXk5BFw09L2rW976+eTWF+a3tk
	 bMjPTz5y8wfSwoi3eZ9itxw+6ZIVYXWv7NSgjTrF0x6w/65Ze+mF9yuGqoh1UAdupy0ke
	 leTqBTU/iE0HMz+WODn3uMFPWQxwXUiDMAHThU4EpEcBe0U+9IaEcGg2HfjYE/bjOMZ+A
	 owoO5IUOH6FcuR3cdESq64nGmRChT6elJiVDw9KUXsFNibitrgB6InGdvdMo0S8X60w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/PO3Vf+Fdysxs2mCQYKBrg5HIY31eVHzT2V5D+Rx230=;
	b=Q6e0G3DC1tVFF4mK6nbwRJfDhrGRfV7pNFq3mmvvBN1LdC+L67IWmcEYVZ7JQw2NZ1f8
	 GwfS4DWZ80cljIoausC/NPmbUNyy6LB6SqBP5+D1JMAiOnc2fpPUlKwOywniMpRc2f++c
	 H8rt3/ufiubOIID5sUxjBEV181AJzt1wCWZZccnyeiMfXKieMwLGYSRNBfQSc61JsCtHK
	 hGMp9GrAhAmfFQ8sOCWeSRZBR6N3z6xd/kOj5jUfjuuHkpaFgYZKFUO7FWzNiaBlEeK3F
	 H/wla0tlViGiFP8q27vaRmZhJ8VTnkrnNxAoMLb/lfFOVXYF87LFL+TDTFnDEw/asXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lYiXuTGq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64B3B606A32F
	for <linux-unionfs@vger.kernel.org>; Thu,  3 Dec 2026 15:05:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64B3B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lYiXuTGq
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c4d28f75d62so2458605866b.0
        for <linux-unionfs@vger.kernel.org>; Thu, 03 Dec 2026 07:05:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796310328; cv=none;
        d=google.com; s=arc-20260327;
        b=XMwzzobqtxTE6R1zpuVDrUD4AIYmRiSQSyiTm9hJ7PO9XzJrtov8NoY3cFfpdoiChS
         AkbDC5kdfikldKFfg1EedGVB/Ja1z2enIVHOtht7pMdLrpvqWN7Tn/EHgOYRIDtHABLl
         NguLCmFMmlhAgTyzmooMemRomMt/Yy/aCqkkxoxxYpAaFHgve7nf+bMyvyd7jSui3mst
         jMZK2z6rXbQjZDaeVQcVfdTzuWurxG2PK0q8wBk0kLprK+FJVQIc4PDqBDAB14ccimqI
         +FKmQNKeVonzZpKBzNGya0WqRmKG4v+hjMmG+okwxTBwws3QxiDKGbe2GrPt9oYIbBsb
         Jgmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/PO3Vf+Fdysxs2mCQYKBrg5HIY31eVHzT2V5D+Rx230=;
        fh=IIjhnmy91h7xnEu3Caxy9q6i4dT5hawPqGkktqY76GQ=;
        b=FaxAPy/6YpDH9wuF/QOJbnxITNl19bnGDc+Noyw/dkGcSYojdVyouSbFHHNwdcyrBi
         3FFyplnxnZJ6/RZc/mu4uoNy/BdY3V6z+T12sr2G7gWnhivFrsEaICQsDi8iLgJw5SYY
         SikG/fCSEWICrlEpxKwF9Oqcnxp9bINrj6zLb9M2QVIHQahxC3mbqgJyy9PLuxhVHyjA
         SfE9Rfo/hSSs5QS+N8pMyywtOsFluVrD7LA+iDoWxG7O6KxdjPIhl/2hkWy06kIEntjU
         muYf7fOhOwbgxnSPliDGH5FswyTd0FQd6OB/F5aT+j/yVWVYbRC8bBhF5CSljMO71JDn
         m27Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796310328; x=1796915128; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/PO3Vf+Fdysxs2mCQYKBrg5HIY31eVHzT2V5D+Rx230=;
        b=lYiXuTGq59SkBGFQouG+ChzmhYdY2hG/olV1Ykx2546nsBCMGYQ0O+kwKNAEFHsGBb
         meOIC24gvZPV35rpiZLvggyRE5MHBHtXGFLck8eAfPJqU+1FgKYlWSqRXcZv1MZ475qk
         0nTq33j4ESCL2jDuOxBkNAdhMOjZMlogfMJDR5HHwWqtOqUqMRwLzCgtrJX+0rouLVMi
         u50jTBhDYpRbA0PpJuPjuoNqCy6Z/j6DHaEPoUDWeeEyoSPSuLZFyCYLDn9x8K9b1IAl
         Dc2XSB2z2De3V2ogVo1o5pFIhYFvDr2VGw/6J4pA5N5lQxCAjf6/31/pXUnnvUJfFQoA
         Ilkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310328; x=1796915128;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/PO3Vf+Fdysxs2mCQYKBrg5HIY31eVHzT2V5D+Rx230=;
        b=SrqNlP6mJopFQUyIDOtOA7DuwWn2aTYXq7SusObl+2RTMuIWu2P6KFfd/R/4bD5lVo
         Y8QqpvgGVP438NMlDP1Atp2MmkDdCdUYkfNM3ACPzfVH11RSEp/FktpDlY4jP/2B4KrB
         YoVu9j1qx7KBSboLkaqLwZE/JyE6pBa01Gba8ysmSwbm4TK8GE0fUL1ATjv/qo3h6wv3
         sR1Cxy6x3piz5FQVvsrI1Oeyu2HF7Gyr3vjjmMssF+9kejS8EOkW7bWiXRs3Ys36PCl7
         P/WZf4SqnNH2BnUTnC9bAMLkcaAVikGPXEutAPSuqm/E6F3Yry4HL1h5Gckogjj00De9
         +q9Q==
X-Forwarded-Encrypted: i=1; AL+hErHrTfhHS+K83IOCvDFcxuiK1jjV7NmYjpwI117Wg16NbSm12kazMYZoy71hbPxCJuGVuNOQcoljfTxos/x3@vger.kernel.org
X-Gm-Message-State: APuU4Z91CgS+KddJ8y6OQLwDvs3UP7yV2OsvEZjqWH07eZ1Yq+2b0vZL
	mkvXY3YHthobjG3oTo+GSSSA4VyFOJA/DKFnHrbwDNJQKx3pOy7Uk7ILZr9wY2lFa+8IxajWSoQ
	ikpOBIXrppBosJLry1iOJNarxUVKsaLk=
X-Gm-Gg: AZFdTZcJreogL9bCJNhJ9q326dVX9nrCFD7j+0irMGlfwmU2AYafE5HQKTMt3QhOVmd
	fCdkpKHwPIhPBYbk7wzrtUxcZnDAXEp2qrHGyyO77OXuuRMHhiTJpKG73D1OZtBEZ72OXX0XZUr
	7ob3lgbLzI4ptNkb0M7bvj3TlHt09gj5ffOSxtKWay5jzzOj7Dvbq9VsJK7CpC/OvSd7ySSJuEa
	nWg9NrwYFKdnqPBJIHXuurXBqB6/TZAPftzyNHr2GdM4an112qbMYB5FvOk2YUVFcfTghN2sNq+
	huSvA9UxI3BPoLgIsvfXQki+KmprQqo75cL/GdtHFT+QUTAkvSHirRr/R1CzGarrF3mn583ZscC
	XTENfqXsgXUWEknbvABG9OOdrCS9/JLh93gWeGLo6oVpjHT2A+vlQXzw5ajAKtE1KVowWtw==
X-Received: by 2002:a17:906:1103:b0:c41:1e13:4ba9 with SMTP id
 a640c23a62f3a-c513a52dc83mr2626962366b.6.1796310327468; Thu, 03 Dec 2026
 07:05:27 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203104244.1015716-1-a.s.protopopov@gmail.com>
In-Reply-To: <20261203104244.1015716-1-a.s.protopopov@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 3 Dec 2026 16:05:15 +0100
X-Gm-Features: Aa3M54qAMSgJDd6JCBOKrccdwximbfS-t-THwwJ1d0sxpzr_echVwAtlfyrUdn4
Message-ID: <CAOQ4uxiK4fFWXXjfT00HKX2Ew+ns=MxT8jKGVYwnhz--M-ZFtg@mail.gmail.com>
Subject: Re: [PATCH] ovl: put the copy-up credentials when the copy_up hook fails
To: Anton Protopopov <a.s.protopopov@gmail.com>
Cc: Miklos Szeredi <miklos@szeredi.hu>, Christian Brauner <brauner@kernel.org>, 
	Paul Moore <paul@paul-moore.com>, Stephen Smalley <stephen.smalley.work@gmail.com>, 
	Vivek Goyal <vgoyal@redhat.com>, linux-unionfs@vger.kernel.org, 
	linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 11:31=E2=80=AFAM Anton Protopopov
<a.s.protopopov@gmail.com> wrote:
>
> The security_inode_copy_up() function calls the inode_copy_up hook of
> every LSM in turn and stops at the first error. SELinux and Smack
> allocate new credentials with prepare_creds() and return them in
> *new. If an LSM which runs after them fails the hook, for example a
> BPF LSM program which denies the copy-up, ovl_prepare_copy_up_creds()
> returns the error and the credentials leak. Nobody puts them: the
> cleanup of the copy_up_creds class skips error pointers.
>
> Put the credentials before returning the error. put_cred() accepts
> NULL, so this is also right when no LSM allocated them.
>
> Fixes: d8ad8b496184 ("security, overlayfs: provide copy up security hook =
for unioned files")
> Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
> ---
>  fs/overlayfs/copy_up.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/fs/overlayfs/copy_up.c b/fs/overlayfs/copy_up.c
> index c147ad155b79..6195e5d47174 100644
> --- a/fs/overlayfs/copy_up.c
> +++ b/fs/overlayfs/copy_up.c
> @@ -732,8 +732,10 @@ static const struct cred *ovl_prepare_copy_up_creds(=
struct dentry *dentry)
>         int err;
>
>         err =3D security_inode_copy_up(dentry, &copy_up_cred);
> -       if (err < 0)
> +       if (err < 0) {
> +               put_cred(copy_up_cred);
>                 return ERR_PTR(err);
> +       }
>
>         if (!copy_up_cred)
>                 return NULL;
>
> base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb

Hi Anton,

A fix is already staged, by the LSM maintainer:

https://lore.kernel.org/linux-fsdevel/7695c09e696343176f9d1e1c3a3f4105@paul=
-moore.com/

Thanks,
Amir.
