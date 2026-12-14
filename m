Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271947;
	b=b+nrM4ILmTw9L24qSFPEdi/U8Doon5ioilXqGxMVv47zNo+OvbIkyfb54KdzEPsCyy0J
	 dgXmgbj5Ujc4UsbkGA+21joHP+sinC9yE68n3HugMgtnuIYhJcoxVhLG9pTFqDn2oSv76
	 jWkwzeAWdQBT0xSl9Ws4HcgU4TLRlZyf1IQ2DMu5ovLx10664Hg3H8HVuknHZ5f68L/9H
	 25ubHcaOywEhXVnJjFuZO/AKFKr76Ey48itU3rAYOHaqyDwZ+u0eh3O3ZQQbcTtAetcG7
	 Bq+UPwb1rIiowX923rg9Hn6jehoyYuc9gt28R5524zW62mNFz9Xym8RSlokomxs1Yew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=lNjGRwa+oByClRjXNx6qG/ylgJcdqt2AAVz1oAHcJEs=;
	b=SXGBHeetnGleuy0psVSHPXHNd7U4tjFAoDa1R2KyoWV6pLevdqFEIHcUYAJnd83av42C
	 yQjobWe0m8U9L5EUwiTW9qqHiDKlT81DNCu4S+m2NG8hoGofjmoCkLmcnyAPUnoLRlDI1
	 xIoO0YQ/4sVWJnzhWUCMVgYxkxiQV4+F7IKONAWybzsGHForwGlsZoqNVd9gn3EdNXrS6
	 KHc6J4sykV+raUXR8p102n9pMQ9K4frxqfs4xv7T4xAk4VV8vNBaTvM+Pj1Tvk0BVUgqq
	 +xgNd6LqpyTnTpJ5es3YvkSXYY0NPluxCbpI11XzgLFDV/aYOSyGDKaDm16rWbk6Qfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="p5nu6c/s";
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 101AD606A31F
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 18:12:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 101AD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=p5nu6c/s
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4db3db8687fso4627258b6e.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 10:12:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797271946; x=1797876746; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lNjGRwa+oByClRjXNx6qG/ylgJcdqt2AAVz1oAHcJEs=;
        b=p5nu6c/s7bfl/3yWnAFdMT0YkdIR5dq4SgvHxGOMJDVGd/6Soyrb241frPI9nSzVYZ
         zFPR0lmJ/sQTQOAWKAPMe0IRYzFh+pGzmiYSV6JEB/knMAdnso17Gsn1UOjXy+e3caDk
         tgXWkd1IeV6UWgBKuvsN6r9OdcJ8EAXOFkTSr+qH8ukR+z7Ym+gUhYY2RHSDotWRFJZp
         2ahVYSH5AYM1/e77bEGcuN1ZzNqnmYe9ADxGu+sRBol9KfhQHVqSqM+lnXGNha79Yct+
         hvkft194f7qnNM76DlX8ijG4QX7NPiuxZRGkI8w9+dWdGGYlz7LS7qsWauFiUzahzP7X
         J0/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797271946; x=1797876746;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lNjGRwa+oByClRjXNx6qG/ylgJcdqt2AAVz1oAHcJEs=;
        b=WFcYXzViS7oXgpax3vQCENtWgXRBILgEmO/fOs9ENZRveZUiyFt16aRTj06EPITTcn
         21b6SNli8//27pbGrUQBx3v4REvSx6ReN8l0eQlXX0ODvDBHP3T3kvdk+9z9FsQ68yEO
         nFOdFctyul5s9YPiBTKB+scDD8PtTifjKyGUaUNo5nrT/zJesVQlgXToWiTlyJwVfrTM
         +Zpt+TcZ8pxgVuJBVyJYUFpo1UOVGjGcF7g6bsooZynaPkheSbUX35/aYtyR8PIkQDNf
         n5hbyN8vZEVV9whKP6KYkxC4MBYkRkonwJ3RFhW+eGvL9dDj+PlsozkWPUXegggxd9rj
         KGUA==
X-Forwarded-Encrypted: i=1; AL+hErHbicwTcMDfxM4lmzBupV6ret5LBaec9M2opfwCahNgv4Ylfga11Y03+17XWp/DTNnFh+oFjo0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/2e0BDyTkCnwYR0WZQqE1vqh6om2YzFJFTnOEC6UM7onavCZ7N
	fau0BTpZBeTQYw7cMMewUV5cEtoeiZ8Gmz+FbXOfpYPkDMgNi5eE3LEHQkhi6GUERaWrG7rbyb3
	A6PYuKeXOlQ==
X-Received: from oaus7-n1.prod.google.com ([2002:a05:6870:4347:10b0:44a:e407:f031])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:15a9:b0:4f4:6421:5efe
 with SMTP id 5614622812f47-57fedcc2bc3mr8320071b6e.36.1797271945625; Mon, 14
 Dec 2026 10:12:25 -0800 (PST)
Date: Mon, 14 Dec 2026 10:12:19 -0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214181219.525367-1-irogers@google.com>
Subject: [PATCH iwl-net] ice: fix stack-use-after-scope of temp in ice_sched_add_nodes_to_layer()
From: Ian Rogers <irogers@google.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: llvm@lists.linux.dev, intel-wired-lan@lists.osuosl.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In ice_sched_add_nodes_to_layer(), `u32 temp` is declared inside the
`while (*num_nodes_added < num_nodes)` loop body, but its address is
stored in the outer-scope `first_teid_ptr` when advancing to a sibling
parent node:

    if (num_added)
        first_teid_ptr = &temp;

At the end of the loop iteration, `temp`'s lifetime ends, so on the
next iteration ice_sched_add_nodes_to_hw_layer() ->
ice_sched_add_elems() writes through `first_teid_ptr` to an out-of-scope
stack object, which is undefined behavior under C object lifetime rules.

Hoist `u32 temp;` out of the `while` loop so its lifetime covers all
iterations of the loop.

This issue was discovered by Clang's -Wlifetime-safety-use-after-scope
warning on an x86_64 allyesconfig build (audited with AI assistance).
Intel E800 hardware is not available, so it was validated in QEMU
(x86_64 + KASAN/UBSAN, with ice_sched.o built with
-fsanitize-address-use-after-scope) using a temporary KUnit harness
that mocks AQ add/query helpers to exercise the sibling-parent spill
path: disassembly confirmed `temp` was 0xf8-poisoned at loop-body exit
before the patch and stays live across all iterations after the patch,
with multi-parent node addition passing cleanly (no kernel selftests
cover this driver path).

Fixes: 7fb09a737536 ("ice: Modify recursive way of adding nodes")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Rogers <irogers@google.com>
---
Gemini helped audit the warning and draft the patch.

 drivers/net/ethernet/intel/ice/ice_sched.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_sched.c b/drivers/net/ethernet/intel/ice/ice_sched.c
index a5c7a4e1ceba..befca4e49377 100644
--- a/drivers/net/ethernet/intel/ice/ice_sched.c
+++ b/drivers/net/ethernet/intel/ice/ice_sched.c
@@ -1069,11 +1069,11 @@ ice_sched_add_nodes_to_layer(struct ice_port_info *pi,
 	u32 *first_teid_ptr = first_node_teid;
 	u16 new_num_nodes = num_nodes;
 	int status = 0;
+	u32 temp;
 
 	*num_nodes_added = 0;
 	while (*num_nodes_added < num_nodes) {
 		u16 max_child_nodes, num_added = 0;
-		u32 temp;
 
 		status = ice_sched_add_nodes_to_hw_layer(pi, tc_node, parent,
 							 layer,	new_num_nodes,
-- 
2.56.1.987.g2ec0ab4260-goog

