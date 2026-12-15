Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358411;
	b=JAShiTIJI0n53S1kCStgr/F6JXYfvJnGefp2JVM2TwggxSD1muzH9OzcnriV7cz4Uq6M
	 sJ0dClrQmSmLsdrLEX/KbbB//vTgnrSveXY616fyfTleKeUSHLc0RBVet7VkmMMdeMfIP
	 KH6fLhb1qMQ2YPjsTNaB3bNtOY2ykCH5dd5pofHZ1Shw6Pk819887yVhZC+DqhNOzK5qP
	 nsOK6x5nrzMREK7p8MXrKpdim5U/lVbI8Ui3gOFxcSWZexecCsDJm8Dq78DowtliZwUOl
	 Vd590TrXsA+juk26NPonheeA4lnhnw2y5Ct9UMC/PweV3EpyhZeVw3E2hwdl6oKzyjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358411;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=TP1hpWC5gpLPhEomFdZ7+K1O3kSrOLj+klGsHad3Qog=;
	b=1TFGiKtz8m/skHcI7PAD5YhkQTRZkC6uXaxubOkdVB+q1T+bosw/bLEsUEkjttv4BYER
	 fR9u1C8jSGP0w6gqdWMmPpvFjMrVa04GxaiLmMvspJpR5GCJGTy1QlHWCocjfi9SIsXPa
	 8RXXmYeIn16VAa2+TXZsPQ/kDXYMLIPtF0eDeiZg4tOt8NKV3c0wHlECAbAP9p1s9Kt8k
	 Y+N0fqnQpo0RUhjzdtcEiXxwAb9ZqOHTbeY0BXCWgHRsCwbc5PcCDMvs3F5VG3zNvi39T
	 S8K8/6Z8QoMXAjTD8xLo6oQTeexfUCvT4h+3yjNojk52FrFmGkH8q32wFIWVV8iW4PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XMcG9DC3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08ADE606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 18:13:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XMcG9DC3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0584E1F00936;
	Tue, 15 Dec 2026 18:13:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797358410;
	bh=TP1hpWC5gpLPhEomFdZ7+K1O3kSrOLj+klGsHad3Qog=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XMcG9DC3rqm4PkUCgcYreDIs/elMgRhJFo1ybHrCftpcKcDG8znOsfrROS9p8HoHW
	 VMxNhltsjHyGXRsNc4jTnhEon2Pjl7/2L+OAVTxA59sxjr5eQ8qqAwz5we31DvRvkf
	 mGsYj/EwA/0Dx3duz59NaqChIMn3alBjlpycRoF8TwKc8EiWAl4bVTMb8dElou+s1M
	 SeOO3YZcNvGaQ5N2/QKnZzMQ25VXkI7BP8E7EKXi+YrLhrJM/1me69fMOidntgDzun
	 UiW+PTMapsyIH3L0T25ieNqls6E+wz5S9Mg0rvgiqPMc0cU0/ncAcl7JQIaNgQTY7G
	 2Z60WBekpxV7w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Ankit Garg <nktgrg@google.com>,
	Eric Dumazet <edumazet@google.com>,
	Jordan Rhee <jordanrhee@google.com>,
	Harshitha Ramamurthy <hramamurthy@google.com>,
	Joshua Washington <joshwash@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 1/3] gve: fix SW coalescing when hw-GRO is used
Date: Tue, 15 Dec 2026 13:13:26 -0500
Message-ID: <20261215181151.1305008-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121527-lego-unsubtly-f63f@gregkh>
References: <2026121527-lego-unsubtly-f63f@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Ankit Garg <nktgrg@google.com>

[ Upstream commit ea4c1176871fd70a06eadcbd7c828f6cb9a1b0cd ]

Leaving gso_segs unpopulated on hardware GRO packet prevents further
coalescing by software stack because the kernel's GRO logic marks the
SKB for flush because the expected length of all segments doesn't match
actual payload length.

Setting gso_segs correctly results in significantly more segments being
coalesced as measured by the result of dev_gro_receive().

gso_segs are derived from payload length. When header-split is enabled,
payload is in the non-linear portion of skb. And when header-split is
disabled, we have to parse the headers to determine payload length.

Signed-off-by: Ankit Garg <nktgrg@google.com>
Reviewed-by: Eric Dumazet <edumazet@google.com>
Reviewed-by: Jordan Rhee <jordanrhee@google.com>
Reviewed-by: Harshitha Ramamurthy <hramamurthy@google.com>
Signed-off-by: Joshua Washington <joshwash@google.com>
Link: https://patch.msgid.link/20260303195549.2679070-3-joshwash@google.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Stable-dep-of: bda3c8381653 ("gve: fix checksum state and gso_segs of HW-GRO packets")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/google/gve/gve_rx_dqo.c | 23 ++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
index 49ae40c72013e..525f8d6f65680 100644
--- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
+++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
@@ -970,11 +970,16 @@ static int gve_rx_complete_rsc(struct sk_buff *skb,
 			       struct gve_ptype ptype)
 {
 	struct skb_shared_info *shinfo = skb_shinfo(skb);
+	int rsc_segments, rsc_seg_len, hdr_len;
 
-	/* Only TCP is supported right now. */
+	/* HW-GRO only coalesces TCP. */
 	if (ptype.l4_type != GVE_L4_TYPE_TCP)
 		return -EINVAL;
 
+	rsc_seg_len = le16_to_cpu(desc->rsc_seg_len);
+	if (!rsc_seg_len)
+		return 0;
+
 	switch (ptype.l3_type) {
 	case GVE_L3_TYPE_IPV4:
 		shinfo->gso_type = SKB_GSO_TCPV4;
@@ -986,7 +991,21 @@ static int gve_rx_complete_rsc(struct sk_buff *skb,
 		return -EINVAL;
 	}
 
-	shinfo->gso_size = le16_to_cpu(desc->rsc_seg_len);
+	if (skb_headlen(skb)) {
+		/* With header-split, payload is in the non-linear part */
+		rsc_segments = DIV_ROUND_UP(skb->data_len, rsc_seg_len);
+	} else {
+		/* HW-GRO packets are guaranteed to have complete TCP/IP
+		 * headers in frag[0] when header-split is not enabled.
+		 */
+		hdr_len = eth_get_headlen(skb->dev,
+					  skb_frag_address(&shinfo->frags[0]),
+					  skb_frag_size(&shinfo->frags[0]));
+		rsc_segments = DIV_ROUND_UP(skb->len - hdr_len, rsc_seg_len);
+	}
+	shinfo->gso_size = rsc_seg_len;
+	shinfo->gso_segs = rsc_segments;
+
 	return 0;
 }
 
-- 
2.53.0

