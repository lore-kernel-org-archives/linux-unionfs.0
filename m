Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796506985;
	b=Eec2tMG14uyDQmgPjc16KhA70CXiFzOyh7lUzmLiKM5vvd0fq8qOELJCesFGF4lpz37U
	 9o0DXS0rFJayTCUcnWZYau46Cx/whSiP6GYEV0YuKZ5Ddn1WPzFDnDDiTJQLTYvT6dVEt
	 IA6vxQN9Eiqd/hX+iZwDn/rTRH/u9mAVZm1HYD7Pgr2zMwh9sY+Cqg6aPTY6KZ01RBoeJ
	 q8vslDY9E5iwNzJ4Eis1+Hvbb3PgzlHNDMS3yTxKijrmHJ/w6WR/RakYrnXIAtZIy6BLJ
	 PwIMo8EVUXjgFRRvx/93MKoOXcQOf6Yy6myVmt3bF1g0AZ8oXHkhPoo0D5lwf31/GzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796506985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zsPS40NuOWRIP2FAhsMaA7fd5OrvGOiKIw95K9rzESE=;
	b=V1pNdjzHWcIez7ycRdW2oBy5oWG51WjdrQNEDLg94sGDYSF2fZquzV3G0LCkyXN4Tqu2
	 Il0nXz/EZ5tfRGHP4dK8jmPseA05rGyyfhU7p2YIZveNiJjtOMxN3Lt/Ieam9zk7D3tF/
	 Cf07kQSUhjtj0oZJ8jzbBprSOlDJLmW/Yfsb5GEmlzmIHu/3Vj/hMj4ykApKwP/6yYfs3
	 13huSpjVoxeyc81KIk9FdxuvDCbgdZ7vQor8tjKHpTRnqaNKMieg8aDQx/0I2vTZOSrMT
	 AUMTsYZPZXzpgqsaIFWSIPSzALa9JJ64c83f5Pa62uWc2qBhGr3AMlMNqA9ZN0aDJOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RhxyS431;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89D63606A334
	for <linux-unionfs@vger.kernel.org>; Sat,  5 Dec 2026 21:43:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89D63606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RhxyS431
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso2522579a12.3
        for <linux-unionfs@vger.kernel.org>; Sat, 05 Dec 2026 13:43:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796506984; cv=none;
        d=google.com; s=arc-20260327;
        b=RECt4TCpi31NpfmgAEnV3bnAAbyT85GEskmGLQLvZ+yns4uQt5N0igB71pNU9LFl2Z
         FzhNoKZpJjvHU9ur/cIH8wa9RaB+9jR2Abrt0BoyJouS8d7dLHk8iptGM8eCQH2sVnsC
         zIN0lCo/iJKRtWRNtQE0bMVKyd88oJmreRY/A+8WL+BGFv8/lP/FSUkubsCzEsZR6qpA
         zkcfs4rXQn8vfsXLV8E1oWZsyet/iycmiEkY6g4FvdODBh9wdo7TVPT4H0pzlBg6X3Zo
         nOfBNbGCsVnWoSFeFpT32eYVSLAHzkxnVcXlvDBCocnMOqVY9JMYuexkey7FtXJpTHzm
         rW1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zsPS40NuOWRIP2FAhsMaA7fd5OrvGOiKIw95K9rzESE=;
        fh=XhdI8Mlmx/7CcJ/R/BBBSpUZyJK843Vi9IUMPApGlBg=;
        b=FeD6gDMe7WvIa71AJMcRNSE848WXG6pJ8JpSedAxJiJkYoeKBT+oKhK4oaHBewN4U9
         hidmmL9NvToLOaZ6F8/qT705sV+7ZQK/oDCxfo/Gb7TDMQel7ijmYp6DEN1VXN7x5+K8
         w2m2BAR8LzvWQXHJI3Su/fHZGW3TbkBBs98u6hkrYxGlTgboG3MQNbnmXavs+TIRn/VH
         6Dse4e8p8mE91E+dsBZ+rLmbiH9wJ+n8m7SyYolaAnSblNpNF9uekOKqtXyaTlly0kkf
         ci5qhfSW0mX0vqFlGEkx8KtAwNPW2l9QRvxjHofWIfe5nR7BRf1Mlzx4QPX9e+8TW6/D
         CV2Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796506984; x=1797111784; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zsPS40NuOWRIP2FAhsMaA7fd5OrvGOiKIw95K9rzESE=;
        b=RhxyS431yrkt/VPjJ5sgrWdnOMziZQ9+4gF0qNzQ4oS74QVOc/p9t26Ub8ggoKC8Jj
         ihubZZS8B5r1ZINrKzAU2mT0623o/XF9xqsFxDVrm8mDz62rNJYgIvRb4/gl0o1JJXrB
         3hNI7dO/ByPAxJJPv8+agt2GnBl4tQ99wyMl7kwbw+ZAUkmLQDhPokKqBfiELR3khz9x
         cRney5jSgesMAfWdjgFu90x6okJWYTfIpr3Eh+iSXwoDZYV00aaGA712zQ9t8PXgomhM
         swIS5MxcB57CHD9MmGBnEQFYomvQSzyT9PZ2dpHAQ9yfpFJOT9jVQIRb/7azyWjvZ4ZJ
         /yRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796506984; x=1797111784;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zsPS40NuOWRIP2FAhsMaA7fd5OrvGOiKIw95K9rzESE=;
        b=sfWsbd4iA6svbT0kymcSGePGHgjXcxFti/xN8btLnoVi+R6M5kWkvHwtyjJfRsYdOM
         Z9DkmLrjq/3LIJ/DSFDC4WgfTc6HEGqj4D46y3fvEEabA0WTYdRLOwxVNXfCEb/vYLme
         ni8Ysz9vwHzPpCoTk/2ImufB051e/QoucFTHx1i1MVPqu22NlHjWn8W/Wj/wNj3aAkka
         VZTmTnmzIuFY5+mVegUM0NbgBDLq1NGI0dIpY98tol3HKjj9pwQMkjZB2XaadQpagQGc
         g6P3DnvtdrkGr/L+s4tnmbRPOxvndotAn1A1QXOBdxsyqx9JRcEKz78peytmBRU7Euaz
         PUIw==
X-Forwarded-Encrypted: i=1; AL+hErFE+CEGm8kjcOYmiQZfmAC+Te6Gj423b7ZrXhjQDxtPLfHU2UAsksa2nuIoYX4SM4Z83bIrEAYC5oaNNrGw@vger.kernel.org
X-Gm-Message-State: AB4q+uF6s5XtMTXX/pYjK0r75zL818V4ekEbSgswZZongJlYSyiAyTr0
	ikdkYL67Jl9/dwWrOhDkrsF8VaqWvc4mDqGcESe6OP0m6CrPvdo1uf3d2bTTMSbrG2JM5yoTh37
	29sqqcwwnkNE3oDW77ZN4O2ciTxo2TPo=
X-Gm-Gg: AZFdTZc6rJjx8XgqQueU8RzYudO28MDrzfi4Pj3oAQXS19EJZeRi90XBNWKpFjM2hQs
	WVs70t4MR1lMO8+y3UxWqqhWtdzXND4eCQIgrfQA2b0HQ3dIQhPtbjngwKrr3Jn2tjqMapBO92C
	cGxtQRhpj+XtLCrdadXicRRuw7p9CMNWfHyuiAkEgl6UIZAMvssBzwZGqWmtDbofICIuwE6dqPt
	Zlb8LRT4DdvtSeHMlqDOkD5sZ7ijR1+hSgUt4nw9yCtMMaIPm2qwDDxaHcs1tjn6nBIWJfjAv7J
	aql136ZnxnKKb/ks+pdZWrhWHchi8ataahu3QqTALmP11PMZGryYlYANC2pUyxzGMNa2UbJ6cHV
	a05KlaWjLbUIz9Wx2RZQF+S3kRLtENg3urKyFiOBtm+245+CY6H4vHInuYxqPgP4Sg2tjwA==
X-Received: by 2002:a05:6402:4517:b0:6bb:64cc:b96e with SMTP id
 4fb4d7f45d1cf-6bcc1d0acf6mr3938335a12.7.1796506983647; Sat, 05 Dec 2026
 13:43:03 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-9-koray.fra@gmail.com>
In-Reply-To: <20261205142411.164484-9-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 22:42:51 +0100
X-Gm-Features: Aa3M54r9SCAbIN57tojYKCUZjFcHZbMDDA--p68PAs-JgJYlOcZUxSHBJ103-JU
Message-ID: <CAOQ4uxjAnmyUak_MqGdRP1yGM29exm6UaK25vBRfXfTXerNVaQ@mail.gmail.com>
Subject: Re: [PATCH v5 08/12] fs,overlayfs: add fileattr masks support on get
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

On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> Add transitional get_only_masks selector in file_kattr for filesystems
> that want to advertise their read-only mask on GET but don't want to
> receive masked requests on SET.
>
> Use it in ovl_fileattr_get() to ask the VFS for unmasked SET if the
> underlying filesystem returns masks on GET, otherwise ovl_set_protattr()
> treats fa->flags as the full set of flags and clears IMMUTABLE/APPEND.
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>
> Amir, is this commit message correct?
> This is what I understood, but I'm not 100% sure.
>
> I wanted to mention the actual bugs fixed, but since I haven't
> understood them that much I didn't want to just leave the robot's
> explanation in the commit message :D
>

It's ok that you framed it as an API patch which ovl uses, but in fact
there are no other users in-tree at the moment, only a future one,
so we can frame this the other way around, as a property added to
solve an ovl problem:

ovl: do not accept masked fileattr set requests

ovl_fileattr_get() reports the real inode's masks as its own.
When the upper filesystem supports masks, the VFS would send
overlayfs masked set requests, where fa->flags only contains the
flags selected by fsx_xflags_rw_mask.

ovl_set_protattr() treats fa->flags as the full set of flags,
so for example chattr +d on an append-only file would clear the
append-only flag. The VFS CAP_LINUX_IMMUTABLE check does
not catch this because the request does not select APPEND.

Add a transitional get_only_masks selector, and set it in
ovl_fileattr_get(), so the VFS converts masked set requests to
unmasked set requests before calling ovl_fileattr_set().

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

Thanks,
Amir.
