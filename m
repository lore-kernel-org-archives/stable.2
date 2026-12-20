Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774249;
	b=Ckn6HhuPLLH71jfV0QCz8H3dax6Bqu0DQnBdprFf0QNI8G1jRFi4Z55me/ZV/lQHo20K
	 1G3iaI1RYqsWb0mZw4A+qvPDBeUWq871Er68bT5fUtyypC55yPSccx5zOIyHngxiu87aZ
	 NgZ/HpVXOVcN5sVRM9wqVKPMqgsuUrchkojcrcoraqnOc66m1JweplTZeax4wc0z3wKxB
	 vO1VQLTdVJCd6Q0T3jPAYGuFnJ295xpGfH+lO5/sSMN29lG4qnmZM2mAdNT4tYHT399xL
	 7wyDdkjvOr/udCul9YVXMGm6FM0eC21a9wXhCHMsLFdadGpj/jqD6s0s8D4zxe5kUIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=zPzaaLIbbqfKst/IBV/dS3tenEIJhkfZ7GixJCCxZeo=;
	b=u1akX0p05eF+dfcTVmh7ti3D5lN9NZ+J+53yiD5UvnaEtlZeWkr4Pd7Cka++DSotvo4P
	 MpFJ+dBem26Xke9lx/A98cUVwEaFquUJGg73Mg5nGwyL3s+lkTf/rbJBqE9Oh3VNQ+OtK
	 iYGD2wWv51tjdy8osgqtsBUJgcUBXzuOLxQaKIOFYxwvoF8THn17zm9TAs7jH2MV/inQt
	 ejY/b5OmLj01/v/ZMr4iifIbSrRJTbgcDZDKQq9HzklAROrQ6uUcqs/8nPlfJnh0IlJCE
	 SPmfB4ZzneHDRowcLOguhuC4+NBS9Jm6eMvIDRIhJewCmXj4ju4xA14Ttiah45RzgSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--glider.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o9FLAjBB;
	arc=none smtp.remote-ip=209.85.218.69
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com [209.85.218.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0142E606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 13:44:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0142E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--glider.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o9FLAjBB
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c56be92aaabso183814966b.0
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 05:44:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797774247; x=1798379047; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zPzaaLIbbqfKst/IBV/dS3tenEIJhkfZ7GixJCCxZeo=;
        b=o9FLAjBB944vdYBu8az1kvjs36QrPIfmJkSDL7d3zQTug650WIPVD3AaEJIpwn0e94
         cfotnCutJXTuG9RRACBQU5RS0sSBtEifR4cILdhHHRun6cQNFdEajvsh6aQbErf3UmwI
         kTW0CVN7DzACWWTDrx67xwjR71Kg/oefGBBRV54I76f40I+5tvN2sMp/1r+bJqidqUYX
         2x8/batSCumdw6vHsedvOYhsJAinjFODpnY9uaL0TYG0Fvnh9xynyc87E6SNU94V1kmi
         Eys9RPgeXFsT/ZGZsqEKFMPAy+duyBd1J2meg36GbgXco9JGStG4uUEtZi1KIif1GNgU
         Opkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797774247; x=1798379047;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zPzaaLIbbqfKst/IBV/dS3tenEIJhkfZ7GixJCCxZeo=;
        b=M6nHn651Fwgev6j+yZJhYj8ymWkCqftjfNemM5IMLdK8qGqdetFXtFOSWm0qSxmkuo
         M923OWcCRXqn9P5r/ApB+vG6TaZg/ZIJbzORqsr+vhDNi275ShE1jneisMunUKLG/wsw
         WyyxPLqKxVDXwWu7Lu9DM0Cj6s1NH4wMbSq20qjlHnaRmXP0iL9swRcc7Y6Z7fm6fmC8
         7l7tDN9BaTWpP3sXGVBD4Re1iing6lPjcn2K2LuSj+XMOHNgnCZ3RYXoWG70sFJuX90l
         dvHC4PXJY+yYXuC8zHRovbBzklCpnUJL5gr94NuWuQmt13lDwvBF7v+AO/FspmfJFkBW
         KEGg==
X-Forwarded-Encrypted: i=1; AL+hErETrAUzhHrMNUReOXvKQ1aDbL2tmw5gKmjX473QOsAJzug1M1FeySyGEUbiAxTMIVH6nVmUtzE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYOfN7lXmQZ/Gb/pxB4R85Uo2gjgff4sZ0ER6tosvFa3Tno16C
	JD/PnYqQoRHRVPSXKmnfRlc2atDmBZYlPzetWRaB6GkWikk73OPtYQv4eXkkHz3saEBY7JU9HIL
	sMdGL1A==
X-Received: from ejchj20.prod.google.com ([2002:a17:906:9fd4:b0:c59:b900:8c67])
 (user=glider job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:962a:b0:c55:4409:71cc
 with SMTP id a640c23a62f3a-c599c68f1eemr222421866b.24.1797774246987; Sun, 20
 Dec 2026 05:44:06 -0800 (PST)
Date: Sun, 20 Dec 2026 13:44:02 +0000
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261220134402.1021531-1-glider@google.com>
Subject: [PATCH] maple_tree: fix out-of-bounds read in node_finalise()
From: Alexander Potapenko <glider@google.com>
To: "Liam R . Howlett" <liam@infradead.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Alice Ryhl <aliceryhl@google.com>, Andrew Ballance <andrewjballance@gmail.com>, 
	maple-tree@lists.infradead.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, Alexander Potapenko <glider@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

node_finalise(node, mt, end) treats end as a 1-based count of populated
slots (in the range 1..mt_slots[mt]): it zeroes unused trailing slots
starting at end, records end - 1 via ma_set_meta(), and its callers pass
counts such as dst_offset in cp_data_write() and cp->end + 1 in
cp_is_new_root().

However, the max-gap scan loop in node_finalise() uses an inclusive upper
bound (i <= end), so it reads one element past the last populated slot
(gaps[end]).

When an internal maple_arange_64 node is filled to capacity
(end == MAPLE_ARANGE64_SLOTS, i.e. 10 on 64-bit or 21 on 32-bit),
gaps[end] reads one unsigned long past
`struct maple_arange_64::gap[MAPLE_ARANGE64_SLOTS]` into the immediately
following struct maple_metadata meta (and tail padding).

This escaped KASAN and UBSAN because mas_pop_node() zeroes newly allocated
nodes (so the out-of-bounds read observes 0), KASAN does not place
intra-struct redzones between gap[] and meta, and UBSAN's array-bounds
check loses the fixed array extent once ma_gaps() decays node->ma64.gap to
unsigned long *. The out-of-bounds read was caught at boot time under
Safe C (-fsafe-c) subobject bounds checking as part of the work-in-progress
Safe C Linux port (https://github.com/ramosian-glider/safe-c-linux), and
reproduced standalone with the userspace maple-tree test harness (72
sequential mtree_insert_range() calls into an MT_FLAGS_ALLOC_RANGE tree
reach node_finalise() with mt == maple_arange_64 and end == 10).

Change the loop condition to i < end so only the populated slots
0..end - 1 are scanned.

Fixes: a9c6716e088a ("maple_tree: start using maple copy node for destination")
Link: https://github.com/ramosian-glider/safe-c-linux/issues/6
Cc: <stable@vger.kernel.org>
Signed-off-by: Alexander Potapenko <glider@google.com>

---
Note: An LLM helped verify the reproducer and draft the commit message.

 lib/maple_tree.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/maple_tree.c b/lib/maple_tree.c
index f7f51f1..2f7e4e3 100644
--- a/lib/maple_tree.c
+++ b/lib/maple_tree.c
@@ -2024,7 +2024,7 @@ void node_finalise(struct maple_node *node, enum maple_type mt,
 		unsigned long max_gap;
 
 		max_gap = 0;
-		for (int i = 0; i <= end; i++)
+		for (int i = 0; i < end; i++)
 			if (gaps[i] > max_gap) {
 				gap_slot = i;
 				max_gap = gaps[i];
