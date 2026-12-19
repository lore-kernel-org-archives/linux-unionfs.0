Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.89.141.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797654466;
	b=kbDzKVnov4SlzM7cgZ8LHx5hOjZ+4DBzbycM0/o/N243f9COgscOq0AcdDFTbULp0qhq
	 1GWjLWepAjAZaqulPv8ebnkL2WzoORVZbTnVEKgUKNT/VPyrmdajTBF4mRmP3FfdMZHbA
	 sBxsIqRa0W/eDBJCiCO7D0QkRDhfPYUIyyy+2YgfpOQ7P8p1J+hIQ3NzpclikRBsqvuhl
	 UYaiUETD+p+Y3IDO4pKPhxfze7E7yyYSPasJXVeFIdqRls63l4IpzD3m/jqJjCaP33xja
	 YCSsFRqCEijHLjokvXMjlWMxUQud5yuYwgms/CVWRG3+sP1FKbCt1bmyPLfIK8B28rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654466;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:Sender;
	bh=NdCvUV9ct1thT6sVJ+NOGNPgqyR5Gpm3KTP1P7Ny6ic=;
	b=TTcfzsyPj9klYxZzKCyWy0A68AYTiIbI2PQe3yueBnI8IhPqhm66yOXLfmENVQjrd+PG
	 pJh9j8SSidLZsWM6lnPJf79KPe7wV1nrPmQAIJ6OeoLRyRE8d4fyCDUYr39sfLccg29k0
	 xiloqJO7X7lzW9s286g7ejaY/d2G1qeV6TPymqv9Dpw2HoL4Dw9fsayZZ00Sa4LdJBFOb
	 ieSjMoJbAERkpdPUl73FWqJouco6eojYjIiTsVSL3SkxewBvLVI/Al4qnEl6Ryq+83fXK
	 kC3JRN/8D1CAH1G0XI2nmW7XW4skxUMk/MT3jxZDd2nDrHu7xLZ5Goa5grblny4QgEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zeniv.linux.org.uk;
	spf=none smtp.mailfrom=ftp.linux.org.uk;
	dkim=pass header.d=linux.org.uk header.i=@linux.org.uk header.a=rsa-sha256 header.s=zeniv-20220401 header.b=sNYCGsyq;
	arc=none smtp.remote-ip=62.89.141.173
Received: from zeniv.linux.org.uk (zeniv.linux.org.uk [62.89.141.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34A3F606A32D;
	Sat, 19 Dec 2026 04:27:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34A3F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zeniv.linux.org.uk
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=ftp.linux.org.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linux.org.uk header.i=@linux.org.uk header.a=rsa-sha256 header.s=zeniv-20220401 header.b=sNYCGsyq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=linux.org.uk; s=zeniv-20220401; h=Sender:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=NdCvUV9ct1thT6sVJ+NOGNPgqyR5Gpm3KTP1P7Ny6ic=; b=sNYCGsyqHr5TgYVCqfswsEvjxT
	dZSbpXu9rGxgk3LJy/+za4FTouJqx4omLRDB7xcT7OPbtbvLqSnKzoFRudgoI0uecVeeORKuKNw8W
	d/LYHBnp90o/Hr89iPLtqHQSVKCZcoOJgbxbWsfgwDUGMfcSkbW+RnIPUkTn1/Y/8p/KxvhsA+cEm
	D0lrSpUTckLa3azB2TuI+4prBxIt4D7rR84CuSQgTFD4EQm6YD8B4jNLViBJpdUWhPTWa/GdELDIb
	uJ6qMuU7/3G11I87Jt0uhxwC1nRIJPW3rqXV7VyUIgICy1d4NYbhrYCrIyAdZofFpI+IKsQyr4zsE
	w8EERNkg==;
Received: from viro by zeniv.linux.org.uk with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xem2o-00000000Zmb-0VvT;
	Sat, 19 Dec 2026 04:27:42 +0000
Date: Sat, 19 Dec 2026 04:27:42 +0000
From: Al Viro <viro@zeniv.linux.org.uk>
To: Amir Goldstein <amir73il@gmail.com>
Cc: imeoer@gmail.com, Miklos Szeredi <miklos@szeredi.hu>,
	linux-unionfs@vger.kernel.org, fuse-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] ovl: do not revalidate disconnected real dentries
Message-ID: <20261219042742.GB989762@ZenIV>
References: <20261204-b4-ovl-disconnected-revalidate-v1-1-f9bf277d1a43@gmail.com>
 <CAOQ4uxj=9YRXBSHnRMre8F-RE7y4DzZBRHCNGtwwwo9JwN8Vjg@mail.gmail.com>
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
In-Reply-To: <CAOQ4uxj=9YRXBSHnRMre8F-RE7y4DzZBRHCNGtwwwo9JwN8Vjg@mail.gmail.com>
Sender: Al Viro <viro@ftp.linux.org.uk>

On Fri, Dec 04, 2026 at 12:53:14PM +0100, Amir Goldstein wrote:
> > +               if (parent == d) {
> > +                       if (!(flags & LOOKUP_RCU))
> > +                               dput(parent);
> > +                       return 1;
> > +               }
> 
> simpler, before dget_parent()
> 
>         /* Like the VFS, do not revalidate a root or disconnected dentry */
>         if (IS_ROOT(d))
>             return 1;

Careful - the use of IS_ROOT() is safe here, but it's not immediately obvious.
It *can* go from true to false right under you; what it can't do is the
opposite (i.e. if it had been false, it's bloody well going to remain false
ever after).

I'd suggest adding a comment re apparent racy use, to avoid getting readers
confused and KCSAN folks overexcited...

PS: proof is based upon the following -
	* all stores to ->d_parent are done either in __d_move() or to a freshly
allocated dentry with no pointers to it existing outside of our stack frame.
	* all callers of __d_move() are under rename_lock (exclusive); ancestry
of all dentries involved is stabilized by that.
	* stores in __d_move() are downstream of the checks that would flat-out
oops if they _ever_ ran a risk of setting ->d_parent to dentry itself.  The
proof that these oopsen really can't occur involves quite a bit more than that -
call graph of d_move() is not small; said that, for "if IS_ROOT(dentry) is false,
it will never become true" that's not needed - these BUG_ON() are enough.
