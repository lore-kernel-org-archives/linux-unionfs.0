Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797087748;
	b=r5eKkoySCCKqWUeCEikUdtKj8EvEXYZd+zglNAjHeIvrzvZIYiZS4K4swqGs5PEX4/0V
	 iAPE+8Sr+bqrMQyiK9Jiwiyonw2SZDAiPZ1JQgbkbfOV8yLMGlBd0wTs3lkJVpKlpIBr3
	 +8NmAe3Q+sZgvaPkoHvJXornO+cT8S6bzOKnlqN06Yb8P+Ks7PFICpvC9AqmbmXkXHaHT
	 kvetr7NbSS1GMsHms3Q/AHGU+kLvU2UMY3fW6VdBB2QEFVWFzRtuA5s2cZmXPyXtXhsHv
	 lG0Xhk1tOmUo79ApvXDfgqcfwbtXD/Sou5L3yZdjsP2k/Rl9LpGniSt6Roh8Nr8SaaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CVA+nsHPdtnCyl2hW5OrVYq8W3NoPxcmiElapPvsXck=;
	b=bvYPB7ciJSdL2m8OyhTOn2nDXWkSU7nFXaowy9jHtAAYnxT+/m/vodjsmMRIwP3XttU8
	 dMVcpwHZtJYL9NCZI51WvdBntb6h/9tvpj1eS5kyLjLyaio9xX6TeCJSf5lEaWfA6uiN8
	 iLGj5Np80BMOeDab9MogIByv4WZDqgwvuccpm3ivLyPa3GP1nfu95UcB00Ls+L5wWnAVw
	 wYl06y1a0LtRRvRweCr/jy+M7egCDniAEE88LR7YuAtnBomPeQ4DNrb3sa4NMZ4mRdjrY
	 Rp8VjecltUYcTlxwsFsBGXsC+VVRNO2ucCMWeL7ddK8mj6fBbsHCFDTsnxtm3U/UJFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="zIMqPc2/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07C55606A325
	for <linux-unionfs@vger.kernel.org>; Sat, 12 Dec 2026 15:02:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07C55606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zIMqPc2/
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso2286093a12.1
        for <linux-unionfs@vger.kernel.org>; Sat, 12 Dec 2026 07:02:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797087746; cv=none;
        d=google.com; s=arc-20260327;
        b=A4wYtZ3T5NC2RwN/0D+TXGJ8SvLnF0YRD0D8v1iw/BiHjlgxnGCYFQU0WrK6mo4IKM
         rPx1bL0FzUvfSEnigIe8fVaidth1drNBHt4YbvY+G9ezFOM6q7/hVs5a8bmZSv20tmMh
         ZW2M3/5You/5rUeakRPwe+DEvz7xDIL8HoiHa2IZZej4PnG5b6qs9M7DJvv4dn/od+Gf
         Aw/EHjHqMznCZTy0Lw4vdQgU5yMSLKPIqBBjZuHqYI4dxfbW/agglIYsx/TZeSgpAZsL
         z9zX9vNHuWUYJsw6Rf/6oY6CIuFT8Ky6cNK57p/jEwSkmisGeXR+MG6hpwNlgbFPh0tm
         sVQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CVA+nsHPdtnCyl2hW5OrVYq8W3NoPxcmiElapPvsXck=;
        fh=WtjRXbY+1p4NuRzJhbNEP22VShaVrQmDhs9I11i3l9I=;
        b=X1cLVFzW7PkkFNOKdiwEQ1ovoLqvagpoKuwKgFT0AiNP4RDA2UxFbForp88J2xyejE
         XU+FFs7lXjI0z1JftTTJL5AS9WsXaR0YQrJp+IzECzf5BC/ozTEEx7wSSJS5ian0ebB2
         Nb6uTeJJIkUPdw9ZLyp1/ADeopTzP8V8Fpov+TFuGRTHf/Bu3qbIRFhfSZpMrnmlwC7g
         DJAFsc9RW495hly3kdLrX6Cfz27A/QRe+7WQLzD9C8d8WcjAMQLvthOhb2pgl9nZewT1
         r+Xr5Zp1xPvFAgEXo3LUXOzOezyz27GBTGoodkuZFCE2K9mJFIYrWCChcEGH1Fo235fS
         Akvw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797087746; x=1797692546; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CVA+nsHPdtnCyl2hW5OrVYq8W3NoPxcmiElapPvsXck=;
        b=zIMqPc2/I3rcvQO/hvs3sFanwMsTxJDzJ4N5OUB0Kr5lQ3fQZJgZ+Y0q0dqnRg9YY0
         gEFDJwIuEZrIFXvPA/SBFGZZ0jgqwfpABcDxSbh++OIS6TayQPuFIRdfDyYtapyrljYv
         4+6GhxsOL3+/qinpsX+uM16KVeOthltIv4MV4A7z6yVda/E5rr2fA8ONXSfari6zoXE0
         sKG0dNwiQfELDNj4qBcZyKWhA8MK3O6U3TP2rtuN5nW6ip1MLQ6c/an7pSdq9GDNBcKw
         v2hzJaEYqMzU/98LVll7v3lk3SCqg1NN5h6f4UvhyX/8ktVthuP6j/q0JH9ke9Jon+XZ
         86yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797087746; x=1797692546;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CVA+nsHPdtnCyl2hW5OrVYq8W3NoPxcmiElapPvsXck=;
        b=Bw9Z4SJ5n/AJCUXIHmTYpJCCCh3PdnLFtBy8fIuM2U+FLw3MwCCG5xUnMwnqEJmLli
         RkhnMNybPMau46HeT0P4XEaLHiVYUu7Cj1eCX60uQt9kPaNh7qINIDHmFDmoqGzTcr44
         Kos+VjvSuleLQdnrhIl+QSLvz1gcnAneJszm1vaD1ztmzwGJ5RlqSE1Q/cvEUobe3jz8
         DXwFxkr1vkfl2r625hZLDo2YpNRmbFEeFq6eQcsZa/4/ZOsZHG0AmOI0NYaX5cGA2DAE
         LvFsr4ASjzh/4tEzeIE8556GjOFlzEClbNl4pyVA6BSd/T+LqyMGalSbh8fvUTU6SXqr
         Wudw==
X-Forwarded-Encrypted: i=1; AL+hErGNf0wjbktpaLpcVQqk+VIuEpcgeRTJuQfJbg4KNU9hyvZ0U0ESXAHrFWRt6QSQtqe0uxNyPbUKRVMmdHG/@vger.kernel.org
X-Gm-Message-State: AB4q+uEa/9hKGucEXFCnO+WkxqqY+ncW8w05MFp+oDmcBNl5pSE0jgoD
	VC+D6qVhK/HJuBfDV9xVFWZ5ilH0TGhGoDlVAtzMoTHhokASuwuEMjYn6i33V6F9jPIPnV2VL2i
	Rl8dNartnIWCd0vJ4202vwvIcu14VWwC04QN3m0g=
X-Gm-Gg: AZFdTZe8cQsiflsHHEU3eNsBDsPhDsbF4aru3tYuzMcMHpEewK3FvKc7U5H/AVpxBA2
	zwpHXCX3ihPtJsubcCkmeTuAZGzo9SiTxXZH0GMbXR+4KjH94o19RiUNDc7239gk7iuQmoRJ3z1
	wWsw32CP3KDFN4iMA90kWJXvw7zcHkTJBSt/6NQMXpTtOQ6jxuDclDoy9ky/wBTt/Cpkott0Ffh
	+6BWg7R+ItyMpw4ub9uZfFa/2rOuHHjNFVyQONO7aUruqDjHWDeQJLf6PnLDXuJkJZ2DkEpBKNW
	jH3TUd+MbMYuUMvrJRdBLSKaXqzhI2BbIPur9Rzyg3M+a/qIWTSd0AAZXqt8k92JU2xRdkpsCAq
	lDHkPN2jPX6zzuO0/lhaNM5deNjbq1p2MdwjB9LbhzuzgpU539Cod9EOkamcqMLzGiYEBhQ==
X-Received: by 2002:a05:6402:2114:b0:6b7:182c:5d4e with SMTP id
 4fb4d7f45d1cf-6c3c282751cmr566015a12.5.1797087746318; Sat, 12 Dec 2026
 07:02:26 -0800 (PST)
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212124342.1477113-1-pointerliu@126.com>
In-Reply-To: <20261212124342.1477113-1-pointerliu@126.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 12 Dec 2026 16:02:14 +0100
X-Gm-Features: Aa3M54qD9syIrxFAhp5lA8wH_Yz0Gn2nLA6PFEUaDWVOWaJDmjIvZZbMr7_Ws6I
Message-ID: <CAOQ4uxg_UtLjxHjr-sj_4J8BoLLoZfMx0dsy1Zhx-P8nTXT0ag@mail.gmail.com>
Subject: Re: [PATCH] backing-file: don't use the kiocb after a read was queued
To: Zizhen Liu <pointerliu@126.com>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Miklos Szeredi <miklos@szeredi.hu>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	linux-unionfs@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 1:44=E2=80=AFPM Zizhen Liu <pointerliu@126.com> wro=
te:
>
> backing_file_read_iter() should not dereference iocb after
> do_backing_file_read_iter() has submitted an asynchronous read to the
> backing file.
>
> Currently, commit 48b50624aec4 ("backing-file: clean up the API") replace=
d
> the saved user file pointer with iocb->ki_filp in the post-submission
> ctx->accessed(iocb->ki_filp) call. Once do_backing_file_read_iter() queue=
s
> asynchronous I/O (-EIOCBQUEUED), backing_aio_rw_complete() can invoke
> orig_iocb->ki_complete() before do_backing_file_read_iter() returns.
> In-kernel callers such as the LIO fileio backend (fd_async_io=3D1) free t=
he
> structure embedding iocb inside ->ki_complete(), causing
> backing_file_read_iter() to read iocb->ki_filp from freed slab memory,
> which is the same bug class fixed in commit a63f17c4caca ("ext4:
> don't use the kiocb after a direct read was queued").
>
> Save iocb->ki_filp in a local variable before submitting the read and pas=
s
> the saved pointer to ctx->accessed().
>
> Discovered by an LLM-driven Linux kernel vulnerability discovery tool
> developed for academic research, and verified in QEMU on mainline v7.4-rc=
6.
>
> Fixes: 48b50624aec4 ("backing-file: clean up the API")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zizhen Liu <pointerliu@126.com>
> ---
>  fs/backing-file.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/fs/backing-file.c b/fs/backing-file.c
> index c601b27f0fd3..2f4b635629db 100644
> --- a/fs/backing-file.c
> +++ b/fs/backing-file.c
> @@ -222,6 +222,7 @@ ssize_t backing_file_read_iter(struct file *file, str=
uct iov_iter *iter,
>                                struct kiocb *iocb, int flags,
>                                struct backing_file_ctx *ctx)
>  {
> +       struct file *user_file =3D iocb->ki_filp;
>         ssize_t ret;
>
>         if (WARN_ON_ONCE(!(file->f_mode & FMODE_BACKING)))
> @@ -238,7 +239,7 @@ ssize_t backing_file_read_iter(struct file *file, str=
uct iov_iter *iter,
>                 ret =3D do_backing_file_read_iter(file, iter, iocb, flags=
);
>
>         if (ctx->accessed)
> -               ctx->accessed(iocb->ki_filp);
> +               ctx->accessed(user_file);
>
>         return ret;
>  }
> --
> 2.43.0
>
>

Already fixed by:
https://lore.kernel.org/all/20261116-work-fs-frozen_writes-v2-6-ecc4a2aac40=
e@kernel.org/

which is the correct place for the fix.

Thanks,
Amir.
