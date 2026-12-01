Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796148970;
	b=eD/jDlVRIVe5hAA5qdcvdh7dxhr5r8obJS5Y1eiHiirGLB6LvqYbxnLyfe4r2u98ix0A
	 u6Iw1qbyYwAuLEEr/q6xOZj253G2GsQ2VMuUMMV6vGyluWTP///sJalzdYBaZvijUzxYE
	 28nJhmGh5gYRPz3kZAXD4oKxmouXwRBDh+8uB+GlU2Q955fpBc0Hn/Zm6JjnXpIoUjgAm
	 XqEUaf8XXq7KOzHBebfYjAdGQ9gpjCchorJ3o1EhiV7s7Z7R8SVuSNjyuwX3ylP07EAbm
	 +SSDBvZBE9S7wzPUHqfHxKtsFELuYvz7gPoIiQNSGjpEZL5QEx6SbxQZogonikW3aUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796148970;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer;
	bh=0CN0d/SnP0JN5Md8ohmAS0iciRe9aB6DJK8TEaO46AM=;
	b=tWh8DZ+mdI+rCTQtIqHMf5QLxT6KjKAwOo2S2uw+Myjo2UBDyOkJyoexsoEjwur/bMAh
	 Enzz4PYtw4IKp4g3KeHdjJ47w0XvZh+Z15p+x5+f6DCyPGm+xNRxrJ+G5c3+62vFoeIIf
	 EdIVVMRnYP6Io+tdNtfU3aKDSJgCWnA4KVrZNUGadrlzWrevRaY9YIC6UFhIkb1L8sO7H
	 HZO2Ec24eNSOSTIfI1WWgzZEYTRv6LUTxeBaF6/GBNjiY9CLtsu4V6nPFnhmwTpv4/ZOc
	 Rm9UbQg/iSbxhAcUFJBBhyxTIpUY2YU68b5I6nRvfQsOak6pO8K2062iPf/owVdfElw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GrfsPql7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 828DF606A31A;
	Tue,  1 Dec 2026 18:16:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GrfsPql7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD3501F00897;
	Tue,  1 Dec 2026 18:16:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796148970;
	bh=0CN0d/SnP0JN5Md8ohmAS0iciRe9aB6DJK8TEaO46AM=;
	h=From:Subject:Date:To:Cc;
	b=GrfsPql7m6KZnZp8LkZLEhuhZ8DAGTerMNktWfAW40z5Pa2EBK7gL3/m36AkQA6A+
	 5ixQ5jXTLGIQ6Yx8i2x7yh8f3AOoD1uWVUxDPRxa4jdytn0fF209nyZajP6ylRvEQA
	 986t0RBWIJeLmI/iv4/+oEHA/zpB43PjiM1DMIEGNnsyTkn1U0PArAh3CQkmaPX0Oe
	 sBFTr1GoGivcxtmn3gCXXK/u42G79vP1Mx5v4yFFV7XP3ffKqlfH2sLo+d54AeUPRX
	 Ms8LvGjBb8QdPcf/7IC4+EcvcAH93KldaAiRuSXve5QGILFYoaO/H7VO1op0o/s3hw
	 cyR3fgSrFquXg==
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Subject: [PATCH v2 0/4] slab AI fixes
Date: Tue, 01 Dec 2026 19:16:01 +0100
Message-Id: <20261201-slab-ai-fixes-v2-0-7419dfbd3bac@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAOEOD2sC/3WNwQ6CMBBEf4Xs2TVtNSV48j8Mh7YssErAdJFoS
 P/dgmePLzNvZgWhyCRwKVaItLDwNGYwhwJC78aOkJvMYJSxWpsSZXAeHWPLbxJ0yqtzU9oyVB6
 y84y0B1m51T+Wl79TmLeRrdGzzFP87IeL3nr/theNCkOrT956srYy1wfFkYbjFDuoU0pfMuYXJ
 70AAAA=
X-Change-ID: 20261127-slab-ai-fixes-a0b04d767c9b
To: Harry Yoo <harry@kernel.org>
Cc: Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
 David Rientjes <rientjes@google.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 "David Hildenbrand (Arm)" <david@kernel.org>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org, 
 stable@vger.kernel.orG
X-Mailer: b4 0.16.0

A bunch of fixes that are marked for stable but not really urgent, based
on patches from Chris Mason, dispatched to slab maintainers by David.

This batch is based on (and intended for) slab/for-7.5/misc

Two fixes for sheaf refill with __GFP_NOFAIL allocations and sheaf
preallocation. Those I've rewritten completely compared to the original
proposals. May improve slab behavior a bit under low memory conditions.

Two fixes related to the rather obscure slub_debug=O boot option, which
can in theory negatively suprise someone trying to use that mode.

Nothing of this should be an exploitable vulnerability, really.

Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
---
Changes in v2:
- R-b tags from Harry - thanks!
- Handle more __GFP_NOFAIL creating pfmemalloc slabs more precisely
  (sashiko) in patch 2, partially via Harry's suggestion.
- Address non-critical sashiko feedback to preserve SLAB_OBJ_EXT_IN_OBJ
  in patches 3+4
- Link to v1: https://patch.msgid.link/20261127-slab-ai-fixes-v1-0-cf13b6be6692@kernel.org

---
Chris Mason (2):
      mm/slab: keep caches that drop debug flags unmergeable
      mm/slab: clear stale layout values in calculate_sizes()

Vlastimil Babka (SUSE) (2):
      mm/slab: drop __GFP_NOFAIL when refilling sheaves
      mm/slab: handle __GFP_NOFAIL better with prefilled sheaves

 mm/slub.c | 75 +++++++++++++++++++++++++++++++++++++++++++++------------------
 1 file changed, 54 insertions(+), 21 deletions(-)
---
base-commit: 152bb61a6134d1d2b736cead67f653ce57ba559b
change-id: 20261127-slab-ai-fixes-a0b04d767c9b

