Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797704256;
	b=au+98GDzu1PpuMUYl5w8ikCq+arXo6+kaONMwSbW71oFdqQfitXFZ5Y8bFp2coar8unV
	 NwaVEuhE38U5HFi9COopIvxNXlbG3RC+VsaO+yozBV3xdI7Q7vY42JtYxO/XXwKdHptWK
	 00rbg2t71zbIlbMj914T7hH5pbPN1t/ajduPU81gBYoPojSeS6yfH0dnX78TXlitf4Vwj
	 Ihx+vHFI9xGKPwy92Nlwp/+IRz0lO4I/GMt/HlE3x7I6uxGJR8suqF0TN/lVaslySsxsr
	 vSwIsTxkSYv/PwO4i0DUnvnxDowownwFvcvlA8f7DLT5hOcr77O+gr3QkIoZJcjwMYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797704256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pG9/n/w+CWDSzcfCZ/9VQxUSsclfuxyzGvQED8kcJAU=;
	b=AV6CdlVRDanzMiUK0DC1rVz7nZltvCP1uS5xUdKE0bMZ6W+v2wy9G9cPqsbjV12eLN7L
	 nUHl14rY8UjmW21jcdIXdsvAjleIw2cpAmncpymw9zLXFGR6gHhz7113zkwQ9nq8IGLFG
	 aTsUTeOBezpSTmTF8Q80wDrLUU8c4jkvkW+wx/HKGqKC6x5bWwebEsgfTFxFU12CrsIss
	 yAtRexDUtCaLu7SqESBZB1cJIkHMWf5cxmPUZ6WcxZypwFlKxbiK51H3qJUGp4H5RZtrp
	 heTnlyDNEigTEzorvio6qF2/I3CAaj9d3m54AY1kYf1I3hUSJsY3WkbNFsElCb4dPBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MsInYvi6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DCCA606A334
	for <linux-unionfs@vger.kernel.org>; Sat, 19 Dec 2026 18:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DCCA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MsInYvi6
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6c7f70dd51aso4309682a12.3
        for <linux-unionfs@vger.kernel.org>; Sat, 19 Dec 2026 10:17:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797704254; cv=none;
        d=google.com; s=arc-20260327;
        b=smxT/iTFzE0Ck08T7qES36jfP8GsSxiXptJjbS93SptmzlpsJl6bLM6LPEx8pKJQpY
         a1jQ0SB05WmnYWdP2b2S1HXitqdohAeLseXXtBmOW7TudX8SQC50X6S6/KebenmNTqFl
         lUQq/Q7TU1Uys+gnIWgrKtg3XuOHAj3tkRWTTSyDS3xnxErR4VW+IIYBa6JLyKUCPB44
         qL57fdSa8jEv3x5iKRu5NMNcRBK1A56GMAWAkZVjhQ3T6neUNMnbY98fzMgrsdihjBN0
         HqSU0s/aV//6VC/005qe5LPsrApqARCsrb8yls9E/HLuCB5fw3qf1F5BtCw0qNOFW2my
         ZBbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pG9/n/w+CWDSzcfCZ/9VQxUSsclfuxyzGvQED8kcJAU=;
        fh=qW2jtPq2U1wlLFdgKbKB6mYj6vQTi0pMxaP9nz2dPF4=;
        b=q9xpowhRbCe1tTjSrEsDa0inti/4G8zHRNVaTIZr8k9Nwbo/CVPp5L+/5zVkxE8LHe
         0k4BNNoFTMBQi+SNF0HKaw90O5tMOM9QoAEug0QUVc9mZdjW7MnA2AUkr9iqCXTUtABl
         1DSIdzj4OaeudRnscIMSHJOaWfdECF8ooNCnZfEA6GoTca69Pq9WsrSyl7JsSADd+973
         EDVAhm0OLTCU8rB2i9iDCxDOJK5hm5kOiSTh4tjH3HsaHH+sgRvZDpDbI3J5R0knjAMH
         vAeDG8akEErjxr3UQ09Jnbeg+JsWnGuh/owGXR5IZunQC7D6IKVSY+JV88b+EuBMsr7u
         T19w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797704254; x=1798309054; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pG9/n/w+CWDSzcfCZ/9VQxUSsclfuxyzGvQED8kcJAU=;
        b=MsInYvi67G5AZF/EIOsNhE6IbeGNFs17M4kaRKJThdJyHKK3svFGn0xehB7YvRddP+
         iJv+P3/NFD10nxWS1pLHU3haUjPqqEpfUE16bO3v8YGAxGv/VPJSDHJbs0TJ8wrtkzlS
         G6UavSs7RVTfWAX2nBDhzlc/VMiatN8L/Tl4a6xg69GkWKEILotlyEy/WZms4pvLoTlh
         Th4p5UvBw75tIjTT+VgXkbAWWTNUceZ/b6jMFLMMPnsA/wy2d9g62yxgnbMWAKVMHkos
         D/VApXHAw1d6jT2nHFkcWvb2TSCsxSA/2buixO25gu6AqYjlVTcejn+d/Kw3gYcg495T
         v99Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797704254; x=1798309054;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pG9/n/w+CWDSzcfCZ/9VQxUSsclfuxyzGvQED8kcJAU=;
        b=vqiwf5rEOtag3Yjcc+2NEytSe8WM9RMC5WtFPfVP/IVL42MXc5B0ShP5GHH7DoQ3Ju
         qmVRjxlB0rY4f2IUVBvEUkpZKKhDB3dNEM+ye2zTDmaZeB4I/vTkHUekEQuVXQnZAroe
         i5YcH3GaTf6GGImW8wWblTZF775l7YF04GATdYG8SxNLX9jMMGwlYWFX83snPF/3rN6b
         D52zWHS5yzr0Y3KFutP9eNmBCMHM7hmreZC3Xje13LZUzP2/m8sRijX2LGvEHbl2k/CC
         5O32C1MuS5VD4amYraqs4DpXcmBM0hkTkmfXQzAikoUDvJhTFfWPRt3UX/wqMk+ouFgt
         zqTg==
X-Forwarded-Encrypted: i=1; AL+hErEUkV61wrTnjcSyxz+3wITIOCmIvYV11luTBHDy/+aUvQMbgfQ3mO5Ufq8umVBpNmNYxKc6jcPIHpfp3OcE@vger.kernel.org
X-Gm-Message-State: AB4q+uFSGmLYFtcULhmPUKvDSzkNa3d2++MUBY1ivDn01N2GFzRkG6PU
	MT1sYhEHf8NJDcaBJjzpVnycmNx0MjHIKKO8HbMviIGoBm+LX/qc43Zu8oKRUq+DKAUaiu/8SmL
	+4Q/OlEbtY3WZBbQjQSNnziyUEyyM+IM=
X-Gm-Gg: AZFdTZdkI1lP/YpOuF5xcOtbfh0Yb8wu0O1clnZz0L4GVfpzSa6StcBEqbG7khRbix8
	zRzspqAzuowSWZ+8R2JPSyN2Yh+DqutfwVAOz7SZ+m1U0KwjdOum1OWvehPcpl3HWs6mquef4vO
	AbXF2Dig2p3ShkO/19SH5DkaR361MVrQvL/XWNDNEYH6M6HMwigwkjgiFW2Hnub12Dqf8p21JmY
	OTVgIbyu/40csum+1kH2eMd2bQty5oFFnbUKRG3fPPxEICP9wC6lv3BhkA/ff41zgTyNB3xz2wA
	KBzKvBQTVgGXzfPJQ78DnSpNx+mDxZq80SDlv91Ct1RlqmO9SWUSjUgKwRALpK1XDcol7nDggqJ
	bmC5dWLmhI0C0Pw0e3kKl8HIgl+TBnwO+sSdPo4xrFl68dx1loT27wdsbu/8ONGND1ZGS1ZwYwz
	fxrj3/FWLxLl1P/5E=
X-Received: by 2002:a05:6402:28cd:b0:6bb:b89:8ee1 with SMTP id
 4fb4d7f45d1cf-6ce6571fa83mr923160a12.41.1797704253610; Sat, 19 Dec 2026
 10:17:33 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-b4-ovl-fixes-v1-0-96b0ddbee4fc@bacik.io> <20261217-b4-ovl-fixes-v1-2-96b0ddbee4fc@bacik.io>
In-Reply-To: <20261217-b4-ovl-fixes-v1-2-96b0ddbee4fc@bacik.io>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 19 Dec 2026 19:17:22 +0100
X-Gm-Features: Aa3M54pQE1c6TdD7N8yjXDv_38jM-gOmUeI2YpuRTiEtpVqeO7PoncJiwJgblGQ
Message-ID: <CAOQ4uxiUO_4Sk7iNBa5hVBPCny4uQLFmaVonbmNHhc0exC-Njg@mail.gmail.com>
Subject: Re: [PATCH 2/5] ovl: refuse chown to ids the stashed creds do not map
To: Josef Bacik <josef@bacik.io>
Cc: Miklos Szeredi <miklos@szeredi.hu>, Christian Brauner <brauner@kernel.org>, linux-unionfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 9:26=E2=80=AFPM Josef Bacik <josef@bacik.io> wrote:
>
> With the override_creds mount option, chown() can give a file an owner th=
at
> the mount's own credentials don't map.  After that nobody can chmod() or
> chown() the file through the mount anymore.
>
> Overlayfs uses its stashed credentials to change files in the upper layer=
.
> With override_creds they can come from a child user namespace, which maps
> fewer ids.  But notify_change() only checks the new owner against the use=
r
> namespaces of the file systems, and nothing checks it against the
> credentials.
>
> Fix by returning -EOVERFLOW for such a uid or gid, like copy up does for =
a
> file that already has one.  Check it before setattr_prepare(), because th=
at
> can remove the file's capabilities, and they'd be gone although the chown
> fails.
>
> Fixes: 539a0879de47 ("ovl: allow to specify override credentials")
> Signed-off-by: Josef Bacik <josef@bacik.io>
> ---
>  fs/overlayfs/inode.c | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
>
> diff --git a/fs/overlayfs/inode.c b/fs/overlayfs/inode.c
> index b2cf151b10886..a95746033db45 100644
> --- a/fs/overlayfs/inode.c
> +++ b/fs/overlayfs/inode.c
> @@ -23,9 +23,21 @@ int ovl_setattr(const struct mnt_idmap *idmap, struct =
dentry *dentry,
>  {
>         int err;
>         struct ovl_fs *ofs =3D OVL_FS(dentry->d_sb);
> +       struct user_namespace *fs_userns =3D i_user_ns(d_inode(dentry));
> +       struct user_namespace *cred_userns =3D ovl_creds(dentry->d_sb)->u=
ser_ns;
>         bool full_copy_up =3D false;
>         struct dentry *upperdentry;
>
> +       /* "override_creds" can stash creds that map fewer ids than fs_us=
erns */
> +       if ((attr->ia_valid & ATTR_UID) &&
> +           !kuid_has_mapping(cred_userns,
> +                             from_vfsuid(idmap, fs_userns, attr->ia_vfsu=
id)))
> +               return -EOVERFLOW;
> +       if ((attr->ia_valid & ATTR_GID) &&
> +           !kgid_has_mapping(cred_userns,
> +                             from_vfsgid(idmap, fs_userns, attr->ia_vfsg=
id)))
> +               return -EOVERFLOW;
> +
>         err =3D setattr_prepare(idmap, dentry, attr);
>         if (err)
>                 return err;
>

Josef,

Nice catch! The fix looks correct and important, but sashiko reported
one more similar family bug report [1] triggered by your patch review
which suggested that this is a pattern of regressions from
539a0879de47 ("ovl: allow to specify override credentials").

I asked Claude to audit this pattern and it found one more bug
of this pattern.

I kept you patch but re-factored with a helper:

+       if (!ovl_creds_has_mapping(dentry->d_sb, attr->ia_valid,
+                                  from_vfsuid(idmap, fs_userns,
attr->ia_vfsuid),
+                                  from_vfsgid(idmap, fs_userns,
attr->ia_vfsgid)))
+               return -EOVERFLOW;
+

And this helper is then used to fix the other sashiko bug and
3rd bug that Claude found.

I'll send all the fixes and tests once ready.

Thanks,
Amir.

[1] https://sashiko.dev/#/bug/linux-d948d237-c404-45ea-8a5e-c908c05aa625
