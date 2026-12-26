Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798255575;
	b=n1C8O12wjlG8qIiRNcs3UI91PJqeAWn0/sQSfB/CfKtMnFhv/b1kY97G5SQTHPKxZtrS
	 Np6c+zWoFYJZ8sH5xnl4Er0K0bfG2zXFZ6bFWalxiGpB7DZg8XOkS1hlpAt4+bSaUqZtA
	 yY54GSTkEHDdfeMNC+bM2dKMIaJ40GkiXb3yN1fOhqvmjI0+zpArPY6Qu/eOzkc+YrJ5N
	 7Pszs8lT/HrJTxhDzFtkV9DMdKt0YlYOMav7wCiGzyIxl1rtATFifUsgvaXxA+r/09ydE
	 VltHRiprGNxAZ/DCu6KqeskAcYk+MalbCff69sAcEmoZsNzYDxXkGuflZpv7p7VsNcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798255575;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PDfMt03U2Pw2LSdpJG+Uv8D3Cgtg8jWHkgIIqq7syEg=;
	b=ROf5FgyvHULWVWj1li5o83GtlFMmbkr/M+gxRLpq7ZHM/9t77tXZEb2Vj0nve1SHXx8r
	 D6ug4HhUGxyoJU99orug6Vc6kL5vYbONqB8/OEx+4MNhx+nkMzYzpteSWE8Fx1yz60NWk
	 guye8XCtB7rdNW7DGF+eHUBE6lUPB27iaoz3OcWTL4Mok9gvTubrLaS9bShjUwVMG6Mn6
	 0yNa5rhFu2jAPlmBwhETnwhwjxX/8nnDihjMhIpGdMSwG9KP4fy8Oo2mZDi4ynkvOqiyY
	 bBtre5KYJHl3coUuJquuTxFvOMED1Q+lHkDGWy5IWFclvfzd3OHi3gRQ5fCcje2g1Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U6uLrLxH;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21F6C606A31F
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:26:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21F6C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U6uLrLxH
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f776e574d7so33913775ad.2
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:26:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798255573; x=1798860373; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PDfMt03U2Pw2LSdpJG+Uv8D3Cgtg8jWHkgIIqq7syEg=;
        b=U6uLrLxHLjlqwL+BjMIwtjQCaCglxHWsHvTGaZnwSE0yHbAlWOjj1TAV9dnSvfFsJJ
         mR0cjSQnTFsdnhhXRfbfWyORH+QZ9xqnDktbYto6vQyXqT4cbMfbd8BpS/ET2lCH+hsK
         rYQROIAF0MOLzRLuufCtZb92pDfBVNHOLwf5E2Yyp7h4610ay558WgfAT7g13P0uAMPL
         IR3afvJbx5jQw16i65hp1iaiIEuiX5Yx+AGFXZz1TrYcoGIINgoj4Oneq3lGdAf/VFZG
         peP6a/Ypai5mbJstNR+5tFVJ/sNE2GtpJNosFoXX3Es7jW+yVQem/w4I7ss7RA+2x25D
         /y6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798255573; x=1798860373;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PDfMt03U2Pw2LSdpJG+Uv8D3Cgtg8jWHkgIIqq7syEg=;
        b=TsYV2jrxdREbqN4zGGoA3oKC7NGTZ6deSZKWwJpMVYewqzHQGqYrFkddtC8q95rp4l
         94UVJcdwJ7O043ESD+Gl/BrpjaSaWEuWcTb9m8FNCV0izhTu9lijeDrKQaLeS5jorDoM
         eebDUpi0m5hBitS3+exX8hTSN3Wn6jMqSCUI9c2Ufp38K6/6a4oosrvgztBaPwlsLYjS
         c8MVkf/iYFWpAB5n9ATgcgoLOmAXZrMy4c5MWTvLdi6aUjS74uFz5hmjbdie898WoT7c
         DbiwQo07mean/DzOW+84V7fptsB5/6kBm6pyvVwCU+UVewxj2/kd3oU8G7olW5J4YL3u
         ecow==
X-Forwarded-Encrypted: i=1; AL+hErGGTnyeGyLQ5RoqgRWTtbYHO8BJ7LXankfRL3EkknJrTcEgB7moMqiwSUS1olOwpwmeqLWnL38=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtes9V2jD+GhwUU6El+R/nrCxBLQYQgc5+iWy9lOJ121oQRhUQ
	T8rjqSP6Aa3CagB6hAuUXXX3mk+xm9Bm639p8PiAjFgJ/v/SCmoAGVDZ
X-Gm-Gg: AZFdTZcd1+ZLemT6s0W+zqr/r0s72NH7aLxjHgX407lStSVKiVfjtZRC2FArTNKdc8q
	BVx1XJkI/T8QafSUH1UJses+Ag64KoHV25cHwUrHpuE7DLuePK9Bf5aKpf6IuNS2pntytAq0rMx
	b4pe4Kqe6+jBswSc5Sl6FdvJBKyoZ/M6F049VbB7dbLMPsEp9eb0xtGVe4Wkku0KeahrkqYHYRf
	nleLo+SUgvrNmLWjF1cslaVllfGfConSDfXRe6opaGvSMbNgM0kAs/vNTI5uEMji71ydbcy7wZb
	oVHyOiPMvTpHVsK1XMq6/z4zUPqATPdra8dOr3eUnkC1KfYrLtLGqj/3DGUUXviKFOfUEAg+Lk0
	ini4It1bVKaGfWiZB3hwaj4S1LAldlhgvUOcn6UqdPPxxBBRinb4TihQ0kALRtkkxXo0ewnTMT0
	tGPYIpnL6EK65TxADsRQXZ2Dsc2LC1l+JbzkWxPgwh75UqfdZ2pAFjijoudqHkVlGNrgMwplT9b
	399cvtQkVVQK7Yo7MsvSbQ/aKHvBj4SgPS0YAF8pa687qH1vBr5vDl4aT3xxO/QjYwGdIaXHlz0
	k2IgwbuGlAFmHg4LuQOm+s+6ttfPlR18dW7n+IP4engCad20Tq6RasPvOzeMAW573VrF1Qe73KN
	2nUNMsgPNZXFt4s3Jtg/hdPWpOE/r8Z7upQ==
X-Received: by 2002:a17:902:f550:b0:2f7:1c9f:1318 with SMTP id d9443c01a7336-2f77210de00mr128502215ad.16.1798255573242;
        Fri, 25 Dec 2026 19:26:13 -0800 (PST)
Received: from archlinux ([2402:e280:3d52:6ed:433e:591b:123:597e])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7882f4b09sm69666125ad.33.2026.12.25.19.26.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:26:12 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Willem de Bruijn <willemb@google.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Gal Pressman <gal@nvidia.com>,
	Alice Mikityanska <alice.kernel@fastmail.im>,
	Alexander Duyck <alexanderduyck@fb.com>,
	Daniel Zahka <daniel.zahka@gmail.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Phan Son <sonunix@gmail.com>,
	kernel-team@meta.com,
	netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org,
	regressions@lists.linux.dev,
	Danish Khateeb <danishkhateeb03@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v2] udp: gso: Fix checksums of tunneled GSO_PARTIAL packets
Date: Sat, 26 Dec 2026 08:56:03 +0530
Message-ID: <20261226032603.36997-1-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.98.0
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

UDP GSO packets sent through a tunnel such as VXLAN can arrive with a
wrong checksum and get dropped. The reporter sees this with QUIC from a
VM on a host with an ixgbe NIC.

The tunnel code and the drivers expect the checksum of a GSO_PARTIAL skb
to cover the whole skb, like for TCP. Since the commits below it only
covers one segment. Intel NICs and fbnic then send a wrong inner
checksum. For NICs that calculate that one themselves, the outer
checksum is wrong.

Cover the whole skb again, and use skb->len for the old length, since
uh->len can be the length of one segment. This also fixes nested
tunnels, and packets over 64K.

Only GSO_PARTIAL needs uh->len to be one segment, so go back to the full
length for other GSO skbs. mpnic relies on the changed checksum, so
adjust it too.

Fixes: 5f17ae0f595a ("udp: gso: Fix handling checksum in __udp_gso_segment")
Fixes: 78effd896eee ("udp: Fix UDP length on last GSO_PARTIAL segment")
Reported-by: Phan Son <sonunix@gmail.com>
Closes: https://lore.kernel.org/netdev/CAMTpurBvr-ebHNMB-KF_JD9O2sWL6ydvoqB45uVw8cfZcA4eRA@mail.gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    v2:
    - Always use skb->len for the old length, as suggested by Gal. This fixes
      nested tunnels.
    - Only set uh->len to one segment with GSO_PARTIAL. v1 broke the checksums
      of packets that are split because of their frag_list and then segmented
      again in software. Found by Sashiko.
    - Use 32 bit lengths for the checksum, for packets over 64K. Found by
      Sashiko.
    
    v1: https://lore.kernel.org/netdev/20261224105826.501365-1-danishkhateeb03@gmail.com/
    
    Gal: I didn't mean nested tunnels in the v1 notes, but VXLAN packets that
    a device passes on after GSO_PARTIAL, and that are then segmented again in
    software. Their outer checksum is still wrong, with and without this
    patch. I only saw that with a test driver.
    
    Son: Thanks for testing v1. The code has changed, so I didn't add your
    Tested-by. Could you test this version too?
    
    Tested with KASAN and igb in QEMU, changed to segment like the 82576
    datasheet describes. UDP GSO with 1200 byte segments, 2490 packets each:
    - VXLAN (IPv4 and IPv6), GRE with checksum, and from a bridged netns over
      VXLAN: all arrive, also when the NIC ignores the inner checksum from the
      driver.
    - VXLAN in VXLAN over veth, with tx-gso-partial on: 120 arrive before, all
      after.
    TCP over VXLAN and plain UDP still work, and udpgso.sh passes.
    
    The inner checksum that the TSO functions of ixgbe, i40e, ice, fbnic and
    mpnic prepare is correct in all five. I tested the frag_list and over 64K
    cases with skbs built in a test module.
    
    The mpnic part is only needed since its UDP segmentation offload was
    added (6617d7ba6ea8), so stable kernels don't need it.
    
    An LLM was used to help with this patch.

 drivers/net/ethernet/meta/mpnic/mpnic_txrx.c |  7 +++---
 net/ipv4/udp_offload.c                       | 23 +++++++++++++++-----
 2 files changed, 21 insertions(+), 9 deletions(-)

diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c b/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c
index c5b606e39090..b3ec16421b80 100644
--- a/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c
@@ -255,26 +255,25 @@ mpnic_tx_lso(struct mpnic_ring *ring, struct sk_buff *skb, __le64 *meta,
 	struct skb_shared_info *shinfo;
 	unsigned int l4len, hdrlen;
 	unsigned char *l4hdr;
+	__be16 payload_len;
 
 	if (skb_cow_head(skb, 0))
 		return true;
 
 	shinfo = skb_shinfo(skb);
 	l4hdr = skb_checksum_start(skb);
+	payload_len = cpu_to_be16(skb->len - skb_checksum_start_offset(skb));
 
 	if (hdrs->l4_type == MPNIC_TWD_L4_TYPE_TCP) {
 		struct tcphdr *tcph = (struct tcphdr *)l4hdr;
-		__be16 payload_len;
 
 		l4len = __tcp_hdrlen(tcph);
-		payload_len = cpu_to_be16(skb->len -
-					  skb_checksum_start_offset(skb));
 		csum_replace_by_diff(&tcph->check, (__force __wsum)payload_len);
 	} else {
 		struct udphdr *udph = (struct udphdr *)l4hdr;
 
 		l4len = sizeof(*udph);
-		csum_replace_by_diff(&udph->check, (__force __wsum)udph->len);
+		csum_replace_by_diff(&udph->check, (__force __wsum)payload_len);
 	}
 
 	*meta |= cpu_to_le64(FIELD_PREP(MPNIC_TWD_L4_HLEN, l4len / 4) |
diff --git a/net/ipv4/udp_offload.c b/net/ipv4/udp_offload.c
index 8c77f6f95fb1..efd69bf2836a 100644
--- a/net/ipv4/udp_offload.c
+++ b/net/ipv4/udp_offload.c
@@ -485,8 +485,9 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
 	unsigned int sum_truesize = 0;
 	struct sk_buff *segs, *seg;
 	struct udphdr *uh;
-	unsigned int mss;
+	unsigned int mss, len;
 	bool copy_dtor;
+	__wsum partial;
 	__sum16 check;
 	int ret = 0;
 	u16 newlen;
@@ -545,6 +546,12 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
 						  ip_hdr(gso_skb)->daddr, 0);
 	}
 
+	/* The checksum covers the whole skb, but after GSO_PARTIAL, uh->len is
+	 * the length of one segment.
+	 */
+	partial = csum_sub(csum_unfold(udp_hdr(gso_skb)->check),
+			   (__force __wsum)htonl(gso_skb->len));
+
 	skb_pull(gso_skb, sizeof(*uh));
 
 	/* clear destructor to avoid skb_segment assigning it to tail */
@@ -573,7 +580,12 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
 
 	/* compute checksum adjustment based on old length versus new */
 	newlen = sizeof(*uh) + mss;
-	check = csum16_add(csum16_sub(uh->check, uh->len), htons(newlen));
+	if (skb_is_gso(segs))
+		mss *= skb_shinfo(segs)->gso_segs;
+	len = sizeof(*uh) + mss;
+	if (!(skb_shinfo(segs)->gso_type & SKB_GSO_PARTIAL))
+		newlen = len;
+	check = ~csum_fold(csum_add(partial, (__force __wsum)htonl(len)));
 
 	for (;;) {
 		if (copy_dtor) {
@@ -601,9 +613,10 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
 	/* Unless skb fits perfectly as GSO_PARTIAL, the trailing
 	 * segment may not be full MSS, account for that in the checksum
 	 */
-	if (!skb_is_gso(seg))
-		newlen = skb_tail_pointer(seg) - skb_transport_header(seg) + seg->data_len;
-	check = csum16_add(csum16_sub(uh->check, uh->len), htons(newlen));
+	len = skb_tail_pointer(seg) - skb_transport_header(seg) + seg->data_len;
+	if (!(skb_shinfo(seg)->gso_type & SKB_GSO_PARTIAL))
+		newlen = len;
+	check = ~csum_fold(csum_add(partial, (__force __wsum)htonl(len)));
 
 	udp_set_len_short(uh, newlen);
 	uh->check = check;

base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3
-- 
2.98.0

