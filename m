Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447678;
	b=w1mRVU3Muvd/+e1HfK/NZ7zE5X66zHhn90ibrDRmxZe7Apv/RYib9VrMj3BVxG/+gYZm
	 i+CmYsznbtY5vHqW0xTlua3tUeDLoClWF6M8IWUBf1K4Eu0C0jhACFfACjrfWy7Nac/sf
	 khod6vGzHIJikZ6gXhiNoedGKPbZpooeB65RDkxGATtf3NaLAU0jp6cUNqMI7wwK2y33t
	 5PmbFzDqyM7LhaUsOsDaB6fnijiSkxkKRyDvaNyn38+ZvGVf7LideYB6KtTBZzSUUWJNp
	 BrUbnGW+3bHwoLYOBaB/TAjWT5i7b8pkzVTrDwx8/axONUt6OXH1VOzuqF7HyrDT9LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447678;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=bRgLK04RGfNz0P2YZsAQa0/IGiH/H588kL8HFwgo82s=;
	b=P0ayZQSYRDFq3DSRn3Gx+7Qji3ZW5121wXWRRw02uN3mb1J52qD2K6DCCItnjanDe5Jf
	 7l4n7VtixDLKYsiqfTEywk0lV34L668Yr5FQhU7uOobsjGIDuGJE9awnNDaqdiV7c+wD4
	 0Aowvo2PVcQZ5Oj4hQWldFI7vKQNR+fxcC4RKVVnWUk96KhYANEP06qfX4BVGQqxp31jg
	 5OSDzNYmJ2tCXG8DdUG/VpuUVzYx94+aP7ARhpDtoEATyAIcAaOPg5pGJzttG9v12S8xy
	 HYrfNIRvt/679WJD8bLLwv3jQ1oGAjLdRFOOznYA1MsX29t0rny4v6wPkon6e5uHFoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jtbbgxqM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2188606A322
	for <linux-unionfs@vger.kernel.org>; Wed, 16 Dec 2026 19:01:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jtbbgxqM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31BFE1F01565;
	Wed, 16 Dec 2026 19:01:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797447678;
	bh=bRgLK04RGfNz0P2YZsAQa0/IGiH/H588kL8HFwgo82s=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=jtbbgxqMI8uy3SK6YquHnb4tLyGqWLd1bSdTJfqL1SO0vxADB3DwjcyyW6vm+btlJ
	 xyJylGb+q0oPyLrMnHSir6BYvV66r+zCh2eEngfxCLSU54zNA9EmJdOZJwQQcou2Nf
	 EdeLpBcN3mq3Fd/Dwtt1pga/8R1WaZ2oXWbHZH2+JvabKnElDQDPbatUouZLL1XHEL
	 aXNUCFVMl9YFdNQ5e1B84g7WhbJMohlaRHdITSBfMjT/XtLsDyPsWhv9rZZ3BxqY1K
	 K8dImF7lEzv0yuJoL30g/SQcc/i1WtQpPgwO6z8KP04b4YbVJjhwnZyCwbMlHqmCov
	 N0vUJK5P6i52g==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 8E68A780043;
	Wed, 16 Dec 2026 14:01:17 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Wed, 16 Dec 2026 14:01:17 -0500
X-ME-Sender: <xms:_d8ia5p8L2ZASIIDSrmy0ieMm5LLzQVTc2YVn99AQrE38u3OIi564g>
    <xme:_d8ia2c9sXEBz9DwmK0-prCKTGpmClElWACFYLwUPWbfgK7gvuvnKRxqB6zy7IClP
    wEP_5VjoEY-uInNShRABrzfAVXTI3r281TG0LwasIq5JJbMA5HhdJE>
X-ME-Proxy-Cause: dmFkZTGiyi0EmpGi6FGvh9RrepZEAkJloRbxoGHv+9NDjgQ+22Jc48loFLwuFo2jnPJZiZ
    1heRua/Zf8GadBkSDrZba9UVv/2oHvO2WL6I1dtsf+0rmJ9HlEV/kpeOBgNroy6exhMz1i
    187mcEv1370pYZ8WLtk3zNjgb5qic9zB0Qmp2/5RuDrzMfIKq3rMKemMUwG7OGucg7iLWy
    J+tjoiPuy3pvQb1LoIjRqDN8/53fYunXmJzbL16nXW3LJ2xeB3cNKm+EclaYErwsNjlpRK
    esYXt4why6ChdaMn7KvdrYMeXSDfqrV5DkWa2nPpZjJE4UXCaZmC7vaKroUj8GHJypC3ew
    vBPb1u0QZBgUpt++J6GrkJ8KJ9KOh54ur+6IFugGmOx9jFTOoaHueSTxRtCawmTEnnfGN8
    ZiozUjIDPViNLHfby3uoHAsTAVqS5ncPB/dFm7zvOSHjxO2/8zZmnep0lf25AtoOY4C5Yb
    0vp09tlNl2JlPRIC7UZND2pDLorJMoeG0b4lsGPg3Da76Dqe1fIWQ3FbVWjMkbRLLTen/V
    b/JAYFYgFJkunnaypC456o49T/ReeU8HaaOZ4FNBYzhRLvXl6NGFezpbgDIR7Cdv7Yx8XA
    toXXkP7GxwfmZGQ5RDOfm3/Re19BBha8D7cKldI62TIXmAHuosDT0cF3izFQ
X-ME-Proxy: <xmx:_d8ia4PwcKYckDqX-IayTwvRJcFmOtxJssbzHX5gYsNT8M5C3uNqSg>
    <xmx:_d8iawhXnttxyEj9Cz-VI-nsro8dPm3koUPDUbbUpujSi5nd_a3S1w>
    <xmx:_d8ia-jUhjaR1mihkYi6ryO_2Ebg9Y3JJWYNv_BfNGRWlaayl76fwA>
    <xmx:_d8ia3Loj_v5wRoiUVign-gZfugC-lU1vdrgVckQ-BAzRTU1VkKWrg>
    <xmx:_d8ia1lyzVVlL294AmvMWbevB8SmO33j6f08NwMvDehpLm_0vNWOiYOv>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 53E79F6008E; Wed, 16 Dec 2026 14:01:17 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: A2SaBTqpr617
Date: Wed, 16 Dec 2026 14:00:57 -0500
From: "Chris Mason" <mason@kernel.org>
To: syzbot <syzbot+5fd970d204dd5e944326@syzkaller.appspotmail.com>
Cc: amir73il@gmail.com, asmadeus@codewreck.org, dennylin0707@gmail.com,
 ericvh@kernel.org, linux-kernel@vger.kernel.org,
 linux-unionfs@vger.kernel.org, lucho@ionkov.net, miklos@szeredi.hu,
 syzkaller-bugs@googlegroups.com, v9fs@lists.linux.dev
Message-Id: <1797428446.1.2.0@kernel.org>
In-Reply-To: <6b228efb.4d0c2b3a.33b95a.0006.GAE@google.com>
References: <6b228efb.4d0c2b3a.33b95a.0006.GAE@google.com>
Subject: Re: [syzbot] [v9fs?] [overlayfs?] WARNING in ovl_create_real (5)
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Dec 16, 2026, at 8:15 AM, syzbot wrote:
> The issue was bisected by AI to:
>
> commit e803c82dcdd15e87b48fca1ea8d2cfe6a7ed83d4
> Author: Chris Mason <mason@kernel.org>
> Date:   Fri Oct 16 21:17:21 2026 +0000
>
>     ovl: fix whiteout creation in casefolded directories

My commit is why unlink hits this warning now, but it looks like the bug
is in 9p.  With my commit reverted, a plain ln on the overlay hits the
same warning.

Removing a lower file was already broken with a 9p2000.u upper.  Without
my commit, rm returns 0 and leaves the file there.  With it, rm fails
with EXDEV, because 9p2000.u can't rename across directories.

[ ... ]

> AI patch candidate, your feedback is welcome:
> 9p: instantiate target dentry in v9fs_vfs_link()
> https://lore.kernel.org/all/51afa3ac-24c3-43a0-9ed4-1993635fe9c6@mail.kernel.org/T/

The bots tested this one, and it gets rid of the warning for both ln
and rm.

-chris
