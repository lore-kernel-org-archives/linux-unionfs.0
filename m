Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797707193;
	b=fgwiTT/aj41k7ldb6MMAPBkahrnYhc9pi0LZJXx0/9efemgmoT2z0rSinMxUHwsqE3Rv
	 xXTEnNt16GPUqLkmycdw8DpdjKqtqxVKsSOP2n+HqDyhgtf3wYHpppa5gi0mKntuEkRYa
	 cm17jkTS3wofiuzu3Y8jzGCkS1c93pBBcBXXk3seCBW4XziJ1mZNfyYjDR5Xm4uPAvmh9
	 Oz7eze9fmEXlBti6uKsRhk68IzVmLRWmAlS7IfUzHVN1Uqsg0htj3r3vWhZJQUjhkxMI+
	 nucH/X4PnC8XcnXs2rZVyB+41Gne3gGeQgGf6hdR2GYdBAHbQ3v2oLrLFWw4wqmxCDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797707193;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2tf3ijWjRHuZkwgBWpsIbIWmoft9jvUbL0sQcA9+nmk=;
	b=aR8RfWbwY4SZY4qDMh5XweUkkdzH1PgfU7y2SR4WLKkU97RSCoX99ON3BNVtc5R/mxBZ
	 ed6NL2qnC9uQPytGzK4BUXECgi5CcWIfLQd4Ua92k+xTOTH/j85nnOiPvxLN3IimGoU3I
	 SOIIlipSuoVrHo2+OVXRpoKT4tlAzcH2R6E28fIAVGCJWqKxz+VT7CV64bc7uvmJiQwd/
	 S/l39XrTaihcp1SnK9MUQanbCyyEUjnovLsA42GJ/SwrPkbyDWMM+gAkaB4i8l6A0HOIA
	 CCuud0lSL+qcVZYFJ6dtIZlRUbn7pq1gRww1daF029WZxtgaZtpcgcdXlaaM/JYjnFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v6TxM8bp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8688B606A332
	for <linux-unionfs@vger.kernel.org>; Sat, 19 Dec 2026 19:06:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8688B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v6TxM8bp
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6c94d1ef71fso2862671a12.2
        for <linux-unionfs@vger.kernel.org>; Sat, 19 Dec 2026 11:06:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797707192; cv=none;
        d=google.com; s=arc-20260327;
        b=Lo7Hz0tfCZxmc0F+F1QZW6AoFLckRNwO9A1edq4j4OzdTOa9p1fozSdnyVi1M8vwSG
         RuXSubQuhrDeVO4I+NJdJnr3epejR2ZAwe/B6OPuxdwPnlZEcvhf50+l4vg9SrmB5dbK
         kwWedwNbMPoUrgLXP2m87umtdKGa8u2nqj37lX9AMwoO2S5cMxyPJ3mf9QfWoEd3nit7
         bPXYRsd0f5If5jS9I/L9jyl4WgieGTzcG1Ko2fPeMXStLg4q3deDIkfO2RblN/zL9DyO
         8TUNgDwcKp4z/LXayMoCJyBk3QaN86TOkbIrLOb6+Ko2tHNHDh2fMQevoei7a69+v/AD
         2szQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2tf3ijWjRHuZkwgBWpsIbIWmoft9jvUbL0sQcA9+nmk=;
        fh=oCE9cznemnLBnoyXxASBSPVU9f0Tod3hrQsAs90s5A4=;
        b=X7wJOs3WG6b1fgI8oJVDuvp10S6WAhKAorJLHHbuFgx0JxVx8GYshF1eH0A+f3Bi55
         JzGqtamwjDX9mFSHfCmFe4DejjbdanfbdeUOiFJcb0BtZ7pVgbPRV88JcQlm//s8HkNe
         wAxLEPs2fvkzrUknzq/VrAKVE7mOSDaCdmglLdJ0nMvGvmxXUyPnMqKw0m/ExfdgRts7
         z16vFjypYkl0Hv6I3FiMMfpCxr73oEh/CnvgvjaITxbJv4mruq7Eo2BC87o74tgWjBE2
         MXlB2oSONeJo+CNSbB2lvYTdDaYQakQluvdHX2TPmxqJ7m6EdSfEKWr10mY1ue3XuH3o
         e8Sw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797707192; x=1798311992; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2tf3ijWjRHuZkwgBWpsIbIWmoft9jvUbL0sQcA9+nmk=;
        b=v6TxM8bpGGxlmH7+sE6ECHruZXWc8v4h2PX5JbMMRM0JuL13s4vrgAedbyWPyTg6ad
         2ilyVCaZvOnWowSlLj+6VB6nIFz78PWsjof/NuiFPuOhYFZ88yOox/GSuVehzd8Y7nvO
         Cd9wll6ZHpW83xy4WY5lKL72b/ZFivLiH88Hva07Nm3PPiW/aCshJQPH3vHQuR1v8U16
         wo0knPP9flTg1nO7Rtpw6Gt1WH4zDnoqgrVYCrKoQpaXYsl6Xo5oeju0a9wJJpoq75iS
         660NgzxwCXQFK0RmvYE9IG7eAdjJxFVB/9nmjFnZ0c/sHT4gT6ZFKMXiFfJ+dtdYzsbX
         wmYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797707192; x=1798311992;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2tf3ijWjRHuZkwgBWpsIbIWmoft9jvUbL0sQcA9+nmk=;
        b=MhgSMBBs8N4mP8/WHK4A+5zvRrGTpUpnp37OYlJZWOV7iqDhUN2zy2UWkwPtU3qOBW
         sKs4J/0TbN0j2OSWvQQl6pDC+CDRXE1+GAnhtgKiFIgD9vEryKnDlPZfydTsVvsdXPPy
         luCryKMV48IMegY8pwDYvUL8e5H4H7Aw0vbDQ5if1iI7MYj9SBgsEX56HcgrAcFrySmT
         LmgANjWDjR6jHGua+x4StSuCcLWkeMPBNdNvOT2LUsm9rT9d2T/sy5d+qvpgixyBzvPR
         4zybtmeJ167TILpHU6sz3c3fIXFw/RRIKgRbVp7g5bSkT15/RtxrshJOIw8aGvG/Yzmt
         T2lA==
X-Forwarded-Encrypted: i=1; AL+hErGGj8/TVeNoJUG7M5T2yGF+5yzDJiS277hSKPKKG/GAoHDre/ZDhg4WS0LwPqmdNxdj1ZZu9gnTPIvP8vcq@vger.kernel.org
X-Gm-Message-State: AB4q+uGCEHhNk8NhSAdz681x6JA5ZcKMoH6XnodLjBNtuF1NPQXGKrBq
	zpOGf94YCsPDCsffOZFcPB6dCIya8GmN6FQo8wBNtBVzZqAHm3qiG/JrqZh0vtZO4kIz2BNuMn4
	/H4PSh/ELPvHVoD7w925HNC5LHR+r72lbRSSHJgM=
X-Gm-Gg: AZFdTZcGfqGZPpeyE9kHJE/L6CB5WU6hzsxx2ANeSgLqKIwjZXpahrpHFuTI/Ya8hUC
	ZtH4GBE/zSI/L9TAlaLdnh3egMcNPmyUxLxDPuW5akwouTdXRi6f4qQunElB1Vz6vAgRyG04n4t
	3LucI6kSCsfb87YiGtS35YD3lASSt8W1CwQJZ3OfgUCRUywn+rnwWSq3NDCIXsl1y4bFfoAfcsR
	B5Ub4xGhl3wXdSZQrlDAZldfylcj7czsuBLXaLKKOTaMySRcDg9v/ywMse2rLGAYphRKeJZ+6ts
	K8ymeVq5PkJ50e3TEIVfr5jry+zxHzzgGYyClT99ZaMpeReocv9i6OSNhr9EAq0d+u4BRWoci+j
	63DVtRT5v3IuPOqejR//u7dxwGSCArByAPzVivR0J6T6HDIBPxxFRGOxsJFzweslRXQ25GJuDHm
	X8VbvQzmfW6shk4Oc=
X-Received: by 2002:a05:6402:13d1:b0:6ce:6a8c:ff6a with SMTP id
 4fb4d7f45d1cf-6ce6a8cffeamr987661a12.18.1797707191682; Sat, 19 Dec 2026
 11:06:31 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216152119.638223-1-tnealt@amazon.com> <20261219144355.3107633-1-tnealt@amazon.com>
In-Reply-To: <20261219144355.3107633-1-tnealt@amazon.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 19 Dec 2026 20:06:20 +0100
X-Gm-Features: Aa3M54oNy79-yDnFSPTBBJtYaAOtoVvLEpCsGeoyjCVYJHDpm_WAKdoAv-X_9ss
Message-ID: <CAOQ4uxhggiAo=YjHbEtJpQvg_+81+RpW7FbgyG__K4SfZSrRow@mail.gmail.com>
Subject: Re: [PATCH v2] ovl: fix ACL changes on files from lower fs that can't
 write ACLs
To: Todd Neal <tnealt@amazon.com>
Cc: Miklos Szeredi <miklos@szeredi.hu>, linux-unionfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 3:44=E2=80=AFPM Todd Neal <tnealt@amazon.com> wrote=
:
>
> ovl_set_acl() returns -EOPNOTSUPP if the real inode has no
> ->set_acl(), but ACL changes are made on the upper inode, after
> copying the file up if needed.  If the file has not been copied up,
> the real inode is the lower inode, so setting an ACL fails with
> -EOPNOTSUPP when the lower fs is read-only, such as erofs or squashfs,
> even though copy-up would make it succeed.
>
> Removing an ACL from a file that has not been copied up first reads
> the lower ACL, so that the file is not copied up for nothing.  If the
> file has no ACL, the removal fails with the error of that read,
> -ENODATA, or -EOPNOTSUPP if the lower fs doesn't support ACLs.  It
> should succeed, as removing a missing ACL does without overlayfs and
> after copy-up.
>
> Only check ->set_acl() on the upper inode, if there is one, and return
> success when there is no lower ACL to remove, so ACL changes behave as
> they do without overlayfs.
>
> Fixes: d837a49bd57f ("ovl: fix POSIX ACL setting")
> Fixes: 1d88f183734c ("ovl: fix xattr get and set with selinux")
> Signed-off-by: Todd Neal <tnealt@amazon.com>

Thanks for the patch.
I applied it with some minor fixes requested by Sashiko (see below)

> ---
> v2:
> - Also fix removing an ACL from a file that has not been copied up when
>   it has no ACL: return success without copy-up, as the upper fs and
>   xfs, ext4, btrfs and tmpfs do, instead of -ENODATA, or -EOPNOTSUPP on
>   a lower fs without ACL support (squashfs, erofs -o noacl).  Pointed
>   out by Amir and Sashiko.
> - Retitled from "ovl: don't require ->set_acl() on the lower inode".
> - Added an fstests test, sent separately to fstests.

I didn't get the test (yet). Please make sure to CC me and this list.

> v1: https://lore.kernel.org/linux-unionfs/20261216152119.638223-1-tnealt@=
amazon.com/
>
> This shows up with container image layers mounted as erofs lowers.
>
> Tested on v7.4-rc7+: setfacl -m/-d/-b/-k/-x and setxattr/removexattr
> of the ACL xattrs give the same results on plain xfs and on overlays
> with xfs, erofs, erofs -o noacl and squashfs lowers.  The new fstests
> test fails without this patch and passes with it.  xfstests -overlay
> -g quick -g acl (fstests for-next, xfs base) shows no new failures.
>
> The fix and the changelog were written with an AI coding assistant
> (kiro-cli, claude-opus-5.5) and reviewed by me.
>
>  fs/overlayfs/inode.c | 14 ++++++++++++--
>  1 file changed, 12 insertions(+), 2 deletions(-)
>
> diff --git a/fs/overlayfs/inode.c b/fs/overlayfs/inode.c
> index b2cf151b1088..849b548f5e9c 100644
> --- a/fs/overlayfs/inode.c
> +++ b/fs/overlayfs/inode.c
> @@ -517,6 +517,12 @@ static int ovl_set_or_remove_acl(struct dentry *dent=
ry, struct inode *inode,
>                         real_acl =3D vfs_get_acl(mnt_idmap(realpath.mnt),=
 realdentry, acl_name);
>                 if (IS_ERR(real_acl)) {
>                         err =3D PTR_ERR(real_acl);
> +                       /*
> +                        * No ACL to remove: succeed, as the upper fs doe=
s, and
> +                        * don't copy up.
> +                        */
> +                       if (err =3D=3D -ENODATA || err =3D=3D -EOPNOTSUPP=
)
> +                               err =3D 0;
>                         goto out;
>                 }
>                 posix_acl_release(real_acl);
> @@ -554,11 +560,15 @@ int ovl_set_acl(const struct mnt_idmap *idmap, stru=
ct dentry *dentry,
>         int err;
>         struct inode *inode =3D d_inode(dentry);
>         struct dentry *workdir =3D ovl_workdir(dentry);
> -       struct inode *realinode =3D ovl_inode_real(inode);
> +       struct inode *upperinode =3D ovl_inode_upper(inode);
>
>         if (!IS_POSIXACL(d_inode(workdir)))
>                 return -EOPNOTSUPP;
> -       if (!realinode->i_op->set_acl)
> +       /*
> +        * ACL changes are applied to the upper inode, so a lower inode
> +        * without ->set_acl() (e.g. erofs) must not fail the operation.
> +        */

Comment belongs above IS_POSIXACL()

> +       if (upperinode && !upperinode->i_op->set_acl)
>                 return -EOPNOTSUPP;

And this one also needs to test the workdir inode.

Thanks,
Amir.
