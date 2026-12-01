Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796148983;
	b=NEpu1SwnkDaWGj64SG5lpFTVszfSpsn0Mh+8VuNqKXxPbC5QS2pUIcsWkrMZIrdeiIVq
	 XDd2jmAWuEfdhWklFTp4soZ7I6MTIuDQsafRIbm77jWK3FWnNBUtEf11bd5Oqa0NIbpxZ
	 vz7StOcTJgw7TiuYKpK3i8CDXWVLVgr+M4koBZylpP9u8gYXdtYEUHoqsJwbsyCaVX8vT
	 0jB3x+KeZXNDwZIYNo1d2yMTz+9u+OPXWqmav5+Zoeg6sFayTIwKoHM+hVI4+8LpxFh5+
	 GoDhGwT6tVq5Lr41spdBaOByinbg9/eePR8RMkTQk5wS5lthpcCdtBhNQPv+E2kXQuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796148983;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=9rGrlqHxHNR3WA60M4g5DjIYv2Ll9xR+iZm3z7oMJsE=;
	b=aiip48KDsU8hXdIlYmKzVXlrCagKohxn1GujR4vNdbsW+9EEqAOkTZ4czl63a19Cgpml
	 Qc9raKCFcak1lnoTuRJt2OkKw5P04oEo/mYJBMyE3seS4rGbgQ7OHypIMnDOiOyeeXmbE
	 lZsNmCzUoFiAyJEOmjtHADPRfH63/nXoEKv2eeH9dsWRkzQVtifQMJAwYSwiAXF/O+sTE
	 t7tCP5dsk92S8z2gpW48gu+/JtgGCQiLgBqCDeOVjAFdAzmqPkwmwXbHNqoJXeSeyZR+C
	 un4zsqDbxLdGB5LuY6p45iXqp8/0oOTWk3BqIUYowTFFCOoIiLvrtsrKG0Aj7GGjqBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N97hwToZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F05C5606A32F;
	Tue,  1 Dec 2026 18:16:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N97hwToZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 788B31F00927;
	Tue,  1 Dec 2026 18:16:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796148982;
	bh=9rGrlqHxHNR3WA60M4g5DjIYv2Ll9xR+iZm3z7oMJsE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=N97hwToZhlrNW0oYAEjlIImS3TH96cPALEEjbZrbsKzhq2fmCcJp8OrBSVY0V0xmD
	 +FoX8gLsP26tZUfcCbzss0OH4/OK8RsYd8rIaYcZE6H79FUaTNNc3Bicm/L7N3/TWQ
	 GvIFKZf5SDh7mJqRnxTM2yOg24TF3Zj/40gZRK/olQ5YMSVrLZQEet6xtbGTj2NdGt
	 V/1/9FVVG18vU4qu9ib53XHgodN8ckF/BA7T+5mXfzsZYr8fzfnniYW+qgQYI4sEtQ
	 Hq2xcwnfPECFEu0XO1syy4VI3o1O4lStSG+nlmn3Lv3zKjhwk2I6udw452Vh0fWWzs
	 0mDiS3UIq6qLw==
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Date: Tue, 01 Dec 2026 19:16:05 +0100
Subject: [PATCH v2 4/4] mm/slab: clear stale layout values in
 calculate_sizes()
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
Message-Id: <20261201-slab-ai-fixes-v2-4-7419dfbd3bac@kernel.org>
References: <20261201-slab-ai-fixes-v2-0-7419dfbd3bac@kernel.org>
In-Reply-To: <20261201-slab-ai-fixes-v2-0-7419dfbd3bac@kernel.org>
To: Harry Yoo <harry@kernel.org>
Cc: Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
 David Rientjes <rientjes@google.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 "David Hildenbrand (Arm)" <david@kernel.org>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0

From: Chris Mason <mason@kernel.org>

With O in slab_debug, SLUB can place the slabobj_ext of an object out
of bounds: in another object, or past the end of the slab.

If debug metadata raises the minimum order of a cache,
do_kmem_cache_create() drops the metadata flags and runs
calculate_sizes() again, which has to recompute the whole layout. But
calculate_sizes() only ever sets SLAB_OBJ_EXT_IN_OBJ and s->red_left_pad
when they apply and never resets, so the values of the first run stay,
and alloc_slab_obj_exts_early() uses both. For kmalloc-cg-4k with
slab_debug=FZPUO, 4K pages and no KASAN:

                              first run    second run
                              =========    ==========
    s->size                   12288        4096
    alignment padding         yes          none
    SLAB_OBJ_EXT_IN_OBJ       set          still set
    s->red_left_pad           4096         still 4096

    slabobj_ext of object i
        = slab + s->red_left_pad + s->inuse + i * s->size
        = object i + 2

The fix used here is to reset both values before the second run. The
s->offset is already reset that way.

[vbabka: consolidate the resets in the caller]

Fixes: a77d6d338685 ("mm/slab: place slabobj_ext metadata in unused space within s->size")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Co-developed-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>
---
 mm/slub.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/mm/slub.c b/mm/slub.c
index 4e29720ee62d..a3d5d3dbf8a5 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -8871,10 +8871,19 @@ int do_kmem_cache_create(struct kmem_cache *s, const char *name,
 		 * order increased.
 		 */
 		if (get_order(s->size) > get_order(s->object_size)) {
+
 			s->flags &= ~DEBUG_METADATA_FLAGS;
+			/*
+			 * Reset fields that the previous run may have set and
+			 * now might be different.
+			 */
+			s->flags &= ~SLAB_OBJ_EXT_IN_OBJ;
 			s->offset = 0;
+			s->red_left_pad = 0;
+
 			/* Created as unmergeable, so it has to stay so */
 			s->flags |= SLAB_NO_MERGE;
+
 			if (!calculate_sizes(args, s))
 				goto out;
 		}

-- 
2.56.1

