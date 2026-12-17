Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526813;
	b=OxsBWyydToZL3UXKEM9KC5N5mhUfnVwqGyOBL3NFO2cv2pdYmxsQzBGTZlDa/m3x67bZ
	 3PNRG1z2Za6Rshbz5AzGTQiJX+y9xZTNjigTkPhKg3CBGj6nGMhsEHSke2qXUERpOe3PZ
	 NU20WGIwuyku7kxru5WT983EulGEJ0qKPNJIzWqv5cnJwVGFgo4XJHKhh2VdmUXJDIrpv
	 yyd99fPsnBTTDUmI3sgsJ2ALhBBkGospP8lJATW1CUQI3kInWz/jRazna0VkhgG5SV2Q8
	 5jOrNv5u1B4GQmaEkU8jbZEEHXg2Bi8f2qWM5U3qqFvq+G7y67eaAKfr8q3J0CODsdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=eYBY6Eo/7I73nPC3gTEzgtM/e/CwwWZsVSz34SLJYbk=;
	b=Gfaf3RC+m12ZT/g0QOX06oQNWWp8FQ7X0j6GsehzlaXQmALpkSOHvO9S/Wo9njs6ccXp
	 FtUm7wRYWyleNQuLEqhqENFQU89M3R29+70Sw6qkVFoJRl/kfkttwycDbX0/lqCwqW5te
	 iHZ57OnTVZBlyQE7Sxq4vUMpJlmUfJCu3lN9ZJgVp9AJim26ky4jqLZljZaXoZ73W14Cn
	 zyfr/G5+zUytryJYgcOFdaJG+BTaGXBzGn4JavCcP+VUhSk0OWVp9khC4Tylke0XjwJXv
	 kxOjczVV+gHuDxCM4dX9u1yihpGSedjin3qMJT3SChr2P5blYD+uDtLQT1SbS/jlSdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=HmI5x04h;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 887EA60A262C
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 17:00:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 887EA60A262C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=HmI5x04h
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ec69f21c42so562864f8f.2
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:00:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526812; x=1798131612; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eYBY6Eo/7I73nPC3gTEzgtM/e/CwwWZsVSz34SLJYbk=;
        b=HmI5x04hCEppkbJMTcR/13EUy0EhRlklj6orz8ZE+ikLufri13eCAbnHFlrdgArwd3
         4ZQMHhejltMu7NSXOLUjbzN9rLCy3gi9g29GnZ8plYbE6qTMa2yk/m1cg0uMxNX6e5DH
         UjfpHFPjVJKVU1WrX/t0gYwDS7LXeiFl7UD6JoM8CabqXR9bW5faC4mHz/vJk/vD1PXK
         AuTajVFOSXKzkGqEAY1ftYtbuNDKnIbJDl7OYwerOwHseQIIAUtWGYezcpB3VRbJZVE9
         EUbWLwPITKfDabBhuP3QrKhnxBs7KF+a4f4dG7RbyRkyQmnFSRBuxjBoqJ2u8S0fRFW3
         RbAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526812; x=1798131612;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eYBY6Eo/7I73nPC3gTEzgtM/e/CwwWZsVSz34SLJYbk=;
        b=d1G25gv5t+wBMkP47azaPiaEhoPZnCgfk2SbjLZbiB9b+rqvvLWJ/IM6aP9+uuyJc2
         wJi/MybtlkR74dLozQkJ+jn7DBt72Go6N3eS9NbnJ0yWKILZq6ZRYxuLyrS5yeKilRYg
         LXIx3gdb1cryWpIOzHw+5Md/Oag8JMN5c/Bc7yRBlodiwMVHVfauWOpLTJ1VECik3EOa
         0RlAhNyH6xWFe2d3q6o8jIuxzwkHyOxsLYM6NxpvWHig7+1zuWXphID/f4M10gpHMEU4
         VKqW9dswiCjHRW+sn58miiirQ1zOY/sVIoBidZ9GO63+jHACGDlj99iafBTN/Bv18ofE
         fw9A==
X-Forwarded-Encrypted: i=1; AL+hErEOTyd3l7144eY/ouvioA7tK5KnGw/Nth90W61yTZhJ+T/CJSALqiaNqD+wvifrrlQJ9I8Trsg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE44AgPrSZCKvo1OaRfob2wkromAvhChvcc1gQe6kB/lanqdv4x
	cV5kW16171fwgOy6qXp3PeXSRo9HJA3Qc94mJW0Ono86lB4/lXCZ/tFBgCH3YWFvIDA=
X-Gm-Gg: AZFdTZcxXV4mULgMGOze2T7wNPJArY4MJgu77GoJK/sWHFkn8O67AiGmJ6q+6XHb1+p
	ctGpOcxtacinhgHge17/TkDRPgZXo8nsg+ESuNDVqrbBCU5IcN2ikYgPAxqonwNzCP/GeI1DnK6
	I4zhJj9eBp+ybPY6LwINTB8b3jEbczMxViVD4gApGyD5yTvwKuJELmWa35bakp/9mfoguVi7DBM
	wglgcAajYXhyXv20WUxYtqPsCxfZD5u1TwDWw4xwMtAgKTYpWHrLGi48TqmX8nOfNixkbYpkZFK
	Xi7bfHVfg6oUFkBuBwaxUOBIIc9ddomZLkxXy9wnDqL6EDwIIjtNZWRycRwSWa9Z5YZuKzRNb/u
	Dq+EYTqjwzxmsoNFaq3B2HYyX/XRtlr35FcV6mOQ/lxxq3uHGQed0J80NU+92xjOTltOSINvgo0
	j0dHr5e9SwWatEI3GpT9+phLulwnjBKMbeVNroTH1iXUQEeOF20RI3zXrI3w3bjIv1sDrGGEz+m
	ogrhxLhAwnlbvz3+BqhrvJdbxV3itnp/5wz4iV75r3Z6//EIMLmwduxwqvZcCgslcCf1JTT8NDD
	hmgh4WsGGPo3QZ7a7Y6VBZRPfo6Cq8IoI40tLTolFmOPm1N9RzY9icwCnuYj5cRVXehg9qrYpHu
	3W8Oa45x3IbE/UY2jzkRDXpZr8x2Mgsq2FGEMwEQ1rXypc/M6HfYvlhQfuXti4+4n001D9mF+
X-Received: by 2002:a05:6000:41dc:b0:48e:5cd4:aa60 with SMTP id ffacd0b85a97d-4ec1f1aa869mr4586283f8f.42.1797526811883;
        Thu, 17 Dec 2026 09:00:11 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:11 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 10/43] ceph: don't wait for the reply directory inode under snap_rwsem
Date: Thu, 17 Dec 2026 17:59:22 +0100
Message-ID: <20261217165956.2732454-11-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217165956.2732454-1-max.kellermann@ionos.com>
References: <20261217165956.2732454-1-max.kellermann@ionos.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the directory of a reply does not match r_parent, ceph_fill_trace()
looks it up with ceph_get_inode() while holding s_mutex, snap_rwsem and
r_fill_mutex.  If another worker is instantiating that inode,
ceph_get_inode() waits for I_NEW, but that worker may need snap_rwsem
for writing to finish, e.g. to apply the snap trace of its reply.
This becomes more likely now that create_request_message() leaves a
stale r_parent alone if the dentry was moved again.

Use only an instantiated inode from the cache, and fail the request
with -ESTALE otherwise: the parent was renamed meanwhile.  For a LOOKUP
from ceph_d_revalidate(), this invalidates the dentry, and the VFS
looks it up again.

Fixes: bec324f33d1e ("ceph: fix race condition where r_parent becomes stale before sending message")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/inode.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index b5ada477f1e8..b50a99f30c15 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -80,7 +80,8 @@ static inline bool ceph_vino_matches_parent(struct inode *parent,
  * moved between the time the request was issued and the reply arrived – fall
  * back to looking up the correct inode in the inode cache.
  *
- * A reference is *always* returned.  Callers that receive a different inode
+ * A reference is returned, or ERR_PTR(-ESTALE) if the reply's directory is
+ * not instantiated in the inode cache.  Callers that receive a different inode
  * than the original @parent are responsible for dropping the extra reference
  * once the reply has been processed.
  */
@@ -89,6 +90,7 @@ static struct inode *ceph_get_reply_dir(struct super_block *sb,
 					struct ceph_mds_reply_info_parsed *rinfo)
 {
 	struct ceph_vino vino;
+	struct inode *dir;
 
 	if (unlikely(!rinfo->diri.in))
 		return parent; /* nothing to compare against */
@@ -113,7 +115,12 @@ static struct inode *ceph_get_reply_dir(struct super_block *sb,
 				   ceph_ino(parent), ceph_snap(parent),
 				   vino.ino, vino.snap);
 
-	return ceph_get_inode(sb, vino, NULL);
+	/*
+	 * Don't wait for I_NEW or create an inode: our caller holds
+	 * snap_rwsem, which the owner of an I_NEW inode may need
+	 */
+	dir = ceph_find_inode_nowait(sb, vino);
+	return dir ?: ERR_PTR(-ESTALE);
 }
 
 /**
-- 
2.53.0

