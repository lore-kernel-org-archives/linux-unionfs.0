Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831406;
	b=E5UV1xDzZFpLOl0uFLg5qcJNlnT2/dHSk+dP12fanRkECN37BJqPUUNM96h7XtY7IHsJ
	 ZRAwPjvhthfc/9k5fYinf5PMkd1kIcxHByvKaBtYcW/mWrP6rtOfevaniOWQe4EGgDO5n
	 i3+L/Ik3y5M0CctRwy0XP2qKfxO28apZePCZAQPyHqKfrZfLwQXYFFzC3wv36ybbV0ZZ9
	 WicWPeaYbbut+9h4pJ5fMQf8+nlW5DGR69AmXJyZsxUA9nzw7aEYquxnPvaEz9xqVYcEJ
	 LUVTvP7AqE6OenllsCRVeCnsxHOK647HhTcwo2pH+uKylF39l70HlmJJVPfcagd7XFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831406;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=8xVN/BLXGutKUwsWc7giMeb2k91G5FpVn3YCZs5n6bc=;
	b=ncjqU3Zxfk844B8eobdT2gRc67RdkanXUukU8ywbcRn6PLLngY44fqX4nk820Y4YWT1o
	 g35ZyHFcI3/ZEw9xLv3or9GOppTt6VKlGDGJ5pDTYv4YFGon7DBSTPQIhO55LolHK5nKP
	 NJtpEuQ9wfxOaEd6Vj9BuBc7J4b7+SgBCEhU/2enW+xwAl7Gt5tHXPw4e/aES3wPxotsp
	 kHzoDCZxy8gEhcN0Nx1sK/JT1LkH8MnShUGVV5GOK43ZoOQ1ycPYG3zIRJZsrLRMo0kIJ
	 DDH4w87aIJ57N/kHOCNIaQqAMhVG9lkwOLCep7MIEbmkHqwnJq198CluK0Peme2OBxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yKKQn28Y;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47BE3606A31A;
	Mon, 21 Dec 2026 05:36:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47BE3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yKKQn28Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=8xVN/BLXGutKUwsWc7giMeb2k91G5FpVn3YCZs5n6bc=; b=yKKQn28YrYADcqz3izKLKKU7yi
	MtG4RiMVzQhSXN323yWUT4pi26pYjy6ZRWFcY23OGlcj+f1bsBUbC8SNlIrrdHNey8xanyoqtz8Qs
	SehwI+ga+dNkVVa5J4EjRKg4I4FvO6P+hIT1ntfgPZQOqyDA0+kyI1YPWjae2ahZUn3GCKrw6G7JA
	JxLrhhjXQ56XGxiqMZTqycEdPf8d04hmXoe8ngUekvvd/8xzeQuPmjzF9VorpppypKs9D8eZZtXZ8
	lx5LyBxtvyNIamRPYto2Jz5UCnk1ekoWTm4umZ1GJskwINhE5LSzw+bykt50AHx2abV//XaghxhOc
	3Hx8hPNA==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfW4i-00000007De1-3kst;
	Mon, 21 Dec 2026 05:36:44 +0000
Date: Sun, 20 Dec 2026 21:36:44 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Amir Goldstein <amir73il@gmail.com>
Cc: Josef Bacik <josef@bacik.io>, Christoph Hellwig <hch@infradead.org>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>,
	Chris Mason <mason@kernel.org>,
	Chengguang Xu <cgxu519@mykernel.net>,
	OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>,
	linux-unionfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8 2/9] ovl: expand fsync mount options
Message-ID: <ayi67KBTHw_HWFM8@infradead.org>
References: <20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io>
 <20261211-b4-ovl-containerized-sync-v8-2-38df60ef4bec@bacik.io>
 <ayTp19lVds3Ih1lF@infradead.org>
 <1797586802.7e8df8ff7dcb51c0@bacik.io>
 <CAOQ4uxizP9yS=yitNphPYmWLO4VveRMO6rL3FcvQC5JMyk40Aw@mail.gmail.com>
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAOQ4uxizP9yS=yitNphPYmWLO4VveRMO6rL3FcvQC5JMyk40Aw@mail.gmail.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Fri, Dec 18, 2026 at 09:01:45PM +0100, Amir Goldstein wrote:
> > > Leaving the knowlede of file system implementation details that can
> > > change to the users is a horrible interface.  At very least there
> > > should be a file_system_type flag that the auto behavior could be keyed
> > > off on.
> >
> 
> A file_system_type flag would be wrong for example f2fs with checkpoint=disable,
> whose ->sync_fs() persists nothing, so it needs to be an SB_I_ flag.

Sure, that's fine.

