Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797708098;
	b=PG4+HGvTzrgeBypKSH6b+ZcDzEQk6duq4od8h/1Z4sWSDa6zfW2yIvUt6KFjtw7/a4f+
	 iRwrSiTuAq6xqvpDwr4O8+vts8b3ca3DlBPB15AKhwiUtwFv8FwNUnsfRvtO8WEJ2/4g5
	 Eg0gx21hwbHe5Q6W/4DouxkTbVCqxRjz1EpKIRKLNz7yagxAWzijsNjneMI6w1/G6BbPj
	 cFS4CvaeBClbXM51AHasGVYjx6Sgs3Niay0/inZHgfoC/2V6yVbL8k8zQnk6v4+g7a1dd
	 jKs2PRCMoImRQk4bOyveyIAcNLiUD/2H/VToWdYaVYSSAWL1O5IJb1Tt51CwUbxA88w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797708098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BjdcmHY64cJXh03WlN/1WEMSEUtjAeo4Dsoy03eJv0g=;
	b=dIBmVi/CJQgXW84Qh90HV62LE7U7yOSI71x/alT88cauzf9lpHHeDzeTFgCuz/uAfvac
	 tCL8Du1xhYI8z/6a7dczyzmQh4zg0NiQAHdyyymz+uxZEbUso6pTEZpQDdejBp606t0uQ
	 46QCIZRgBfJFC9H3+GAX+uGIbzcJwqdeobuw6LgfHlDnV+2hJDZBLLHFBt4y8JLpC1JeE
	 67gBIzCV4XhMG8UG9OSdYQ68IdjsCd8zgIRjTdDdAPLNqCVrf27bj4z05casRfTa9abfL
	 mNxqdtyWdYO0+rZNpC1bdgT5g42Lbse3lvhi7cSmnV42aMNRvgORXX36c8V5+AA9nqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y+nvplVK;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BD62606A333
	for <linux-unionfs@vger.kernel.org>; Sat, 19 Dec 2026 19:21:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BD62606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y+nvplVK
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so75308f8f.1
        for <linux-unionfs@vger.kernel.org>; Sat, 19 Dec 2026 11:21:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797708097; x=1798312897; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BjdcmHY64cJXh03WlN/1WEMSEUtjAeo4Dsoy03eJv0g=;
        b=Y+nvplVKJmHd1esoGmiYU/6bAzriQR52F/brfSEVcWlXGoLmA17EzMcol5rz9BwpQj
         3NULZG+7X7fHBA3IN72pSoj5PZhW16csilaTQTvTGZY7k+NBjja7VDHxiDjiQPCW0HLc
         ikpJVDkLdhuqQU03Q4JAyABadsuEXlF/QXC1oRUfSSpq9/Pb2w0uAu7VHPz95plwuL6C
         c0MCRliaXDbaC378ntPWjBV1wKJod2mZIJ6Zozs5J+sRJ2Te20zdFTZFRR4eD5XVnjgq
         bgREgv20/H3aG70nzoA0MORn81r4HZ4zGyZKDIjjeNiXgF8Rrv7KBiTPVf4O7Rh37mMZ
         E9YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797708097; x=1798312897;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BjdcmHY64cJXh03WlN/1WEMSEUtjAeo4Dsoy03eJv0g=;
        b=n9E+4SAM8Wpbz/zCzTcfYQxc5VoN/vaHcRe7YwICKw9+cXyQVLXA7/0dLfWlxCzFMf
         CFz+mhsqTc4su5G+qatvSh+cnis+S96WE/n9+Ypoqa0Em2wM35Xmy0Hz2ZIOjmcb3+c2
         j0Vu9fLo0EmZq/Rob3s67fPVcpkgiSmfrmiqXGp0CEmRXhgzUzvgmREIkscBqdLuiEMe
         VYgTOh66eDiaWJpyJmbkvxAVjMWgvrDqEeqxnVO8P06YHXcxCimQ7K99g0m/FjaU7F1x
         tyNG0vbU+KdvOtjI07RRxgYvh7WHfCIMhJCwEDtKqnLuUtHIx0BkO/P4+0j3z096szKz
         ezkA==
X-Forwarded-Encrypted: i=1; AL+hErFtVFol8BvEn5K6E/QcfPB6xDwDEBdZKFrQ6caax/bY9nwZ/YsQzzng6OazD0XGSMnutn9VAgGiO24zSzzE@vger.kernel.org
X-Gm-Message-State: AB4q+uF2cspIQOINxYZwwJAAbdYJwGPkt6ebdNbq+VS5CSSpJf3u/sjY
	ftXqyIvFKPGWUErX/HIRSUazi39eRTNcmf8Xutc5MmxSfHFd0Ge9zs2J
X-Gm-Gg: AZFdTZfnt6KuB20Tka5xqUDeQGKqTzOE4/Y3H7BMocwteaDFtmQuhsnxiL1+jSYSeiF
	0o5YdmqVBbUtSI+7jUpaiH8jqePEMCLtsaFkYy8Y8GvNICao3AiZpjgMlIueJIQLUFKuGl2GyB4
	WIrqcdJaSro583vZ3rIFGafhXYxh6K+ieBzIZuRS3nt2I+nQ09XzGLIPLp9FnjjIO8joHASTCYD
	77RTziY3XmsO1Z9cTwkiIzJNF+X8/OvPMRyKRcV6OVEfmvu5HPdu4pL+Mc8Em9lzjaBaud94yFA
	QCrOLStX9huWAQcubrnk0aqyskNmytfAX+LupXlLNWpjFZ1axDVJihk679TKW9xry4haRjLQsIZ
	S93yZHwl1vCvHhabSM5h/SNvJD/flyMFpQeaOLgBnJohZp+8XKLsNjixNeo0ajLT6/zkzzw95dC
	DSNP741f5EIBrQFjKsi9qGit1HgV/njgftz9LM6jCRySO/RNFV56LuKAgtIr2IinSohbmbnkHNI
	IIwq92Ye2sg+CEF1F0tMku61XDJ6Zozf4GGvLvxAaCYZHxNa36AUy1Y7kxWMtx0J/Kp13SyFvhH
	krEYoYe4yzfJijHce0mQuZRi4wsS1GXUhNbLHuirOXRoYKutjr9mwJaLXmu8S2WkT+EQu99Wi9U
	sYjihxa0dAbs6juXlIFFgig50N0VDTbbQNg==
X-Received: by 2002:a05:6000:454f:b0:4e8:ce77:9a6f with SMTP id ffacd0b85a97d-4eee26709e1mr3082962f8f.14.1797708096827;
        Sat, 19 Dec 2026 11:21:36 -0800 (PST)
Received: from localhost (178-84-201-199.dynamic.upc.nl. [178.84.201.199])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee141a452sm5892074f8f.32.2026.12.19.11.21.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 11:21:36 -0800 (PST)
From: Amir Goldstein <amir73il@gmail.com>
To: Josef Bacik <josef@toxicpanda.com>
Cc: Miklos Szeredi <miklos@szeredi.hu>,
	Christian Brauner <brauner@kernel.org>,
	linux-unionfs@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 3/4] ovl: refuse ACL entries for ids the stashed creds do not map
Date: Sat, 19 Dec 2026 20:21:31 +0100
Message-ID: <20261219192132.26827-4-amir73il@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219192132.26827-1-amir73il@gmail.com>
References: <20261219192132.26827-1-amir73il@gmail.com>
X-Mailing-List: linux-unionfs@vger.kernel.org
List-Id: <linux-unionfs.vger.kernel.org>
List-Post: <mailto:linux-unionfs@vger.kernel.org>
List-Help: <mailto:linux-unionfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-unionfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-unionfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-unionfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

With the override_creds mount option, setting a POSIX ACL can add an entry
for a user or group that the mount's own credentials don't map, which
those credentials couldn't set by themselves.

The syscall translates the entries in the caller's user namespace.
Overlayfs then sets the ACL on the upper file with its stashed
credentials, and with override_creds they can come from a child user
namespace, which maps fewer ids.  But vfs_set_acl() only checks the
entries against the user namespace of the upper file system, and nothing
checks them against the credentials.

Fix by returning -EOVERFLOW for such an entry with
ovl_creds_has_mapping(), as for chown and create, before ovl_set_acl()
changes anything.

Fixes: 539a0879de47 ("ovl: allow to specify override credentials")
Cc: stable@vger.kernel.org
Signed-off-by: Amir Goldstein <amir73il@gmail.com>
---
 fs/overlayfs/inode.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/fs/overlayfs/inode.c b/fs/overlayfs/inode.c
index 6aede807a5133..9f871b174afd9 100644
--- a/fs/overlayfs/inode.c
+++ b/fs/overlayfs/inode.c
@@ -578,6 +578,21 @@ int ovl_set_acl(const struct mnt_idmap *idmap, struct dentry *dentry,
 	if (!inode_owner_or_capable(idmap, inode))
 		return -EPERM;
 
+	if (acl) {
+		struct posix_acl_entry *pa, *pe;
+
+		FOREACH_ACL_ENTRY(pa, acl, pe) {
+			if (pa->e_tag == ACL_USER &&
+			    !ovl_creds_has_mapping(dentry->d_sb, ATTR_UID,
+						   pa->e_uid, INVALID_GID))
+				return -EOVERFLOW;
+			if (pa->e_tag == ACL_GROUP &&
+			    !ovl_creds_has_mapping(dentry->d_sb, ATTR_GID,
+						   INVALID_UID, pa->e_gid))
+				return -EOVERFLOW;
+		}
+	}
+
 	/*
 	 * Check if sgid bit needs to be cleared (actual setacl operation will
 	 * be done with mounter's capabilities and so that won't do it for us).
-- 
2.56.1

