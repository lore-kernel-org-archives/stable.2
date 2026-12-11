Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007139;
	b=RBlO6+Rtje+GOmkyhCGT0jyCIA8MQD2kEEO99/eZfp5Qm58daoMrw2w+OQV9yQhgoUjl
	 OwPVC/0WuoLC6Mf3mlR0SrLo1GhTaioFmtV7P7jsh+u8zD8GekNTptQzUtSvzThAD291U
	 5EoqJ2wS2RB7HBf5I7TjQb14vRUdoEQTQ9NOdc3ca+GgwL76CIm7DBvng54XqYjFEwUAQ
	 P4yoikazxINdAg5R4ankJK9bzA3fvIiJ6nwup0FX6etPwYWOV54tICeObkz/+l6M8dpCW
	 AXn71KyRJe9/NX5YEUsoo5Zlt3i4z3eGoncuK0dXeCfr++boFo/2iGI//rqFkU8Hddg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=QO/pw/IBjZ+7nTLyHr0S1xFR+UV3FcxAtEKiGlgsNYA=;
	b=YSJJQrVpOx+ToF60ZxtcM2QUR5ym4jQqw8+y7yG2ISjK5UR0woxRwmrPQv/54n9dTM+v
	 zKh2+QEu248nD+YuLWche049jC8OLJaVJ7FEf+w3fUMFYfl8SpIczzqVMVIWwPuw9DQcw
	 8Pc2MFp+PWb8rc6X33ilTQBloYL6zrugBlWg814bjq9+5Af4G0XashIWl9HkwZmJCAxmO
	 x4G4CEixTimtvwq/QlSUR24MU3cKzJ/KC9U0vO2au4UvgpD9w01TKBVZedNmP1eyhcCs1
	 Ob16Tcf1NSHrjGn34AmVZ845qAPixMvSMcAWwkJxBBXtpcolDPMuUuDwCpd0yEgfCEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=noJdSuCb;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8EFF606A327
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 16:38:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8EFF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=noJdSuCb
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-9213f004a14so14033886d6.3
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 08:38:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797007138; x=1797611938; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QO/pw/IBjZ+7nTLyHr0S1xFR+UV3FcxAtEKiGlgsNYA=;
        b=noJdSuCbdwObdvNKD5i+y3rP2gYPmPFyn2B/R3ab2cyXN/ndwEcR9d3b+QXC6NKuvx
         5OTSoKOKkXxZP3nCtxxjyvDrhXhWLKAG4BZuDMxZjzsD+8m6HQyAT/f47WhFoB63/1gT
         3z7H62daOXDI6wDE6a3dnTOMfXSQQeIh4jETHrl92XZP+k5bkVXBuZ1eJG0M98NCBCj2
         xv9ZJ2nQaRTbwZYBNUa8vSQ4YYEgZlxRwaJJwFd3BBdh1rI5/2meU77SyplBmHKYohYG
         7SEmHzZ6Oixm3ovhmE5iQe93QW9eei79zI0jZ/vfb6LaRWQtJ7BXnDw1xsvfiL+0xF1w
         IKpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007138; x=1797611938;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QO/pw/IBjZ+7nTLyHr0S1xFR+UV3FcxAtEKiGlgsNYA=;
        b=2Ah1TV3LnzflkwFfcM5n4tow5MXiPyi2ZauyGyUlrbSCK8LGsiGAm91v7yW8qQRFbV
         Sd/oh9Uxs69iXRTYKq9stxu7bIAxC2GvS/LqVzwTNzdYOe2el9aLtlDM4ysZ9fSciQ8y
         loUQztTxiq7O0w1F7xKmYKLAS8Hli8G45xuL+zzEWNi2W8rgnWxdx53771sQagp0LpCJ
         wwkuv3sFiQ0UjxbgBSlcl6lQcNGuBirqRSVtqDL7/AVzVUCu+PM/wCIl7K0Kz/wH/cWx
         Iz3xN8fGKnGP0YPFuozW5zE/jXJbmHwpUJIvBAiOThBxzB/JrUTqNpZsZ1xeLXcKWvHK
         vcQQ==
X-Forwarded-Encrypted: i=1; AL+hErE50xJTgcUfumcwg44IL0BNy6/GkyQZcsAW6Y8WN4ihPWNLF56uR7XJr20K4K4MQlXReqgr2UU=@vger.kernel.org
X-Gm-Message-State: AB4q+uET5RQJkAeCAlNl7nzlWdsUlt1OcxjQ1ClMmki6zuljtksugLZo
	Gld9e9sNCv6ecLqva15LPiyNNFrE2eW9XFxqaaSyAKY8uuH85Zh/shNIQLLpPW5+Ob4=
X-Gm-Gg: AZFdTZf7hHYWUvPFWUl6PPe5EyetO5sGu8pn6L1GlOTQHGFinIXGDFpAwfKL3W2sE5f
	eXHK5mPBxYjmNgZWQNZHqQkxHvPe80mEc2UWCuECbfPq3t4/um+CkmiT7fzMXxyRIfVwivy7pj2
	jiHhpFOyYKOQqBf/UMZ0P1WCY0h8mDH0+YAcTrxen7ZU7g8nVoP81OSIDhcjZN1uMnaCr3NsfMf
	sOc8KZcpgGsSuogDxr/nAuDirD2hesLI4cIGdNxokhFlEhPBZ/98lZ2bBSRXNHQkJeWUh/4sSan
	HaXujR6yXef4nRRJIGI5XnWxN0NHv2nXNWDw0VRLJF6D1hyqNDzjL/pkZwGdCtXDUVH7JD67XRa
	9q7N6dusqv/muUg3O3DrEeFJAiqse8jFLJGhGdUh35cZzOSQc0DY2PWOs6ZD2OjUIcT590VAE1a
	bAoURJSH+9T0Hr8320EobyEfUJna5jEpl4HJs3aUYFIkQXR7+eYNi45laCT0bDCmWF+As9cqW1V
	aD1GedTh+djuvUdA6FQCj91ztzeQ2NvRWY+FVNTNgCGSASCmhM96uZcLZBf2ao6fi6hl4n0E3d6
	QCFjJIac/5OfaDAph1zQPZYUx65tYy0vjqMHyIfrnZ4xUZz6XVJnC9IOjsry54AWTdvw/F8X1LB
	ahUbdHlKkxQrAz61zcZ3bYo1fXARF
X-Received: by 2002:ad4:4ee6:0:b0:923:c3d8:1862 with SMTP id 6a1803df08f44-923e58b4313mr43950156d6.40.1797007137894;
        Fri, 11 Dec 2026 08:38:57 -0800 (PST)
Received: from [192.168.50.180] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3f1819dsm25179756d6.42.2026.12.11.08.38.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:38:57 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Date: Fri, 11 Dec 2026 11:38:38 -0500
Subject: [PATCH 2/6] mm/mempolicy: preserve the user mask when rebinding
 preferred policies
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-mempolicy-fixes-v1-2-25d5529aa0d6@gourry.net>
References: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
In-Reply-To: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
To: David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, 
 Feng Tang <feng.79.tang@gmail.com>, Michal Hocko <mhocko@suse.com>, 
 Wei Xu <weixugc@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797007135; l=1262;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=6cc7NZrauLTUHQdt1xIx517jz+w0DSY+HIfr06BPMk8=;
 b=+m9qPgNE5CPN7K0thHRuwI2F/jMGObtIqLwNztnnjUtkEdSv2uy85r2WZ4Z2ghWMoD49VRR6Y
 2nWWWybIQG1Cz9McnR3RjIo9VrEa0I2+TpPrfhVfzU7yjfrFTo8VMdJ
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=

After cpuset.mems changes, get_mempolicy() returns the cpuset mask
instead of the application's saved mask for MPOL_PREFERRED and
MPOL_PREFERRED_MANY with MPOL_F_STATIC_NODES or MPOL_F_RELATIVE_NODES.
Rebinding overwrites the union containing that saved mask.

Update the cpuset snapshot only for policies that store one, preserving
the user mask and the existing preferred-placement hints.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/bug/linux-d2dfc928-c826-4137-bdde-085c94c24f79
Fixes: 7858d7bca7fb ("mm/mempolicy: don't handle MPOL_LOCAL like a fake MPOL_PREFERRED policy")
Cc: stable@vger.kernel.org
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/mempolicy.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index 3e751ebe1337..a126c3292727 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -549,7 +549,8 @@ static void mpol_rebind_nodemask(struct mempolicy *pol, const nodemask_t *nodes)
 static void mpol_rebind_preferred(struct mempolicy *pol,
 						const nodemask_t *nodes)
 {
-	pol->w.cpuset_mems_allowed = *nodes;
+	if (!mpol_store_user_nodemask(pol))
+		pol->w.cpuset_mems_allowed = *nodes;
 }
 
 /*

-- 
2.56.1

