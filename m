Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798343552;
	b=k97LBfCG+/rMPRStvRGS84j9BDrxd++cGi2W/lQs9J3AdvGaoOODHeCpS50b9HOkqMRf
	 hIRNx4Uuvpj37YWROUJhGmRMinSOMa68I7UgR4jFjqOpra++mG4ybiPI+3TnpXdz13L5z
	 6v68rLTxTKhuOrYF/8G7ucbsTxt6DZ1B87mUz9ONSJIsi83tijmf2/Y6NesrDee7zs4r2
	 OI8AfYLom01VGZ3QIHT5WGr1TWqQlbwfrCupeakHstbD9aW4kiygCtkfjlEask/lXwEBk
	 6juKpzUiQC/L3pZSd4hIK/lhHgPav5KZYGeu80daPmXTRrcbwJ6LJASzvDBKCsCB2lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798343552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JM+wypaVtYmDClguWDlrxxoArQHuUcSZA+CHaU1UiUA=;
	b=Rr91wOIll1nOZjFyk5uuZWdozUzJ0CrtTCm2sE0SAiO3DCDdJKFGFiNo/dbRRpBy751B
	 O/Mg48BDc53Uk0o685AxAdHwp7uC2NaGC7BpJj4cyVCO9eMzHpjaJUrg+Wz9Exr4Y9MJC
	 EiJPsffvuL78WRk9gJgHxRvKzNXDUgl0bFyGF4xoPZhFN8DWVzriKu4zPRvlbgFZp+/aQ
	 kaAU0dMbqdgpymjfIV7rccUKPaCQQS0CCmrZo8XnKIrWk33xKhh852y9eDWstjeROmldg
	 tAMXYIoYU6r7aMzF2LVcseWbZmHvL3+CHdvbPed6/CW8AYw6mAsuaZv9ajD140x0KRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=npaaOaaK;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB0C4606A320
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 03:52:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB0C4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=npaaOaaK
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce1b324c772so2390774a12.2
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 19:52:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798343551; x=1798948351; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JM+wypaVtYmDClguWDlrxxoArQHuUcSZA+CHaU1UiUA=;
        b=npaaOaaKT8UekuZYPk9mZY49KTdv/EEa4fmWkb35xrVZB7isawTJsZIYTtSM9GLwX4
         tuGGNBi7RDPY8L9o8a7hXntjVTncsV5OCf3VJDVI44Sl7+JXG1k1e+M19lyLIU3lFJT5
         3YuP5qPNW1uyLe+7dBfUXkyfDfnxv3RyoLAD+ieqoPYGck1JKJGKGad8f1aPixgg2gwG
         th1biZz95RkxU1E0ug0IPAhuuCUNYPJjxHcImNHw62LUo9VZFS+hAmUjTeqTRkY0Pjef
         1hnQ2fcyNnd2VZHyz3Emrh5H+h5OX2CpanbGhYzSytMhzn7L1dtFIoApfyObLTVIqp1N
         XnbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798343551; x=1798948351;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JM+wypaVtYmDClguWDlrxxoArQHuUcSZA+CHaU1UiUA=;
        b=1xIFQCzGs8SbjZCDv0KQnVVD04no7a6EQGJZ4jxmb0IxxwMRLkh9BQVO3jhzoyxsxP
         s3Z8s8ayO4qmEC+cafRvihyAMIu3dLMIHrgrY1vbOljaTU5Q9ALQOPZby5JPsaOit44K
         UStxw1s3RgUtSwVW0qSYTPFf3OV+P+LntIWW2MnklY7wIzc4EMg7UEUF84zLBTug5quj
         JJf5a53oAWMlZ+PQDag9L4AtNX3+LXpZv9d/av0eVpgRCYRsWoiSxgo6SCvoOgp0In0z
         gk4WT+wSW302eG+TsnW+gEhyrPdcIFPUR4tHmrJkA75X/7oVsWpzLN+JErCq7U3AKhsT
         oACQ==
X-Forwarded-Encrypted: i=1; AL+hErFyDrFeVpMLZo7TuCwUFXPfV/eltQZp+stcCjzUiMC0KF9hW4Q7bLV73rT9aZ/Cn+zWN00Q5G0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHL1PopqHrB7850J6MLG84xLMJRosqPwf/KMWTqPWB2Cb/LlGH
	PVEzZj3QQfUifYH4QgDdCQC7bTOFGlUXphFBt/sb+DbOVVeRu4lHyfKN
X-Gm-Gg: AZFdTZflG9SpNUTthz1esVWIDIg/flPG3mEz22sRYJVxrP6S07lqH5WF+Tl3/ZCkgLh
	HImADzKkl6H9MBrHlZ+SHyAWky5V/YE9wS04ZRzcgXa8E2avXFoOH6JWtfhb2vLmUIhj7xthEjP
	XXmy7FHsNQafHpt4sJLXP+8NSX+uW4xIchu7VuoxqKGw8z8ybW1PzxbqpwXUuOpf6BT8WawYojh
	+ulqAsuIRN7SVjXwN6tbF3BmILUf5KDWHo0LqzsweG1OMOwYqMiUJZUmmj9s9AtSTGqsOHJmlq+
	UA35D7YKy3sscIoNj+pru24EraQpdM6WXnWde0S1aTU0g3lAT5SEnRc2zgAYxfh1mpWyPIFn4zy
	x2vad/vORUfHE25SX1mP+VdqSYnV0BHeTjFUXicfyUbas4rrtGImi/tvgRNHJAMSAxj2NkwKWV+
	p6t4nzPaykUaCmTqkfGlibMAcyRGTe7WTDDB+6+mb33UV7vN3a6MaVoI8sofAmQafOvh+OaX2MN
	JtNhJ0diS5154a1c39IfLIxM2tIi4Z7mOPt7+JVpPAC1iTOdAl9dW+EjrUzVbDOUcV1jS/ZNscq
	YJeOMbGkWIoAsnMxCf3O5q3qAW8c9CtF5X8hx9YZ9YQvB8CRAeKPBj5jTT56292FC2w5QcFI3zK
	nkJQy/jAQzoic6ucI/GClRQ3AAkLi4cdhNw==
X-Received: by 2002:a17:90b:39cf:b0:3bb:9f9e:5f43 with SMTP id 98e67ed59e1d1-3bbbb8dabd3mr13880351a91.48.1798343550792;
        Sat, 26 Dec 2026 19:52:30 -0800 (PST)
Received: from archlinux ([2402:e280:3d52:6ed:433e:591b:123:597e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc7d6f20afsm850675a91.6.2026.12.26.19.52.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 19:52:30 -0800 (PST)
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
Subject: [PATCH net v3] udp: gso: Fix checksums of tunneled GSO_PARTIAL packets
Date: Sun, 27 Dec 2026 09:22:19 +0530
Message-ID: <20261227035219.91079-1-danishkhateeb03@gmail.com>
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
tunnels.

Only GSO_PARTIAL needs uh->len to be one segment, so go back to the full
length for other GSO skbs. mpnic relies on the changed checksum, so
adjust it too.

Fixes: 5f17ae0f595a ("udp: gso: Fix handling checksum in __udp_gso_segment")
Fixes: 78effd896eee ("udp: Fix UDP length on last GSO_PARTIAL segment")
Reported-by: Phan Son <sonunix@gmail.com>
Closes: https://lore.kernel.org/netdev/CAMTpurBvr-ebHNMB-KF_JD9O2sWL6ydvoqB45uVw8cfZcA4eRA@mail.gmail.com/
Cc: stable@vger.kernel.org # 7.3.x and older: 335a0378a755: net: gso: clear the GSO state of the last output segment
Tested-by: Phan Son <sonunix@gmail.com> # ixgbe X520, port to 7.0.14
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    v3:
    - List 335a0378a755 in the stable tag. With this patch but without that
      commit, the short last packet gets the length of a full segment. 7.3.y
      and older don't have it. Found by Phan Son.
    - Don't claim to fix packets over 64K in the commit message, see below.
    - Add Son's Tested-by. No code changes.
    
    v2: https://lore.kernel.org/netdev/20261226032603.36997-1-danishkhateeb03@gmail.com/
    - Always use skb->len for the old length, as suggested by Gal. This fixes
      nested tunnels.
    - Only set uh->len to one segment with GSO_PARTIAL. v1 broke the checksums
      of packets that are split because of their frag_list and then segmented
      again in software. Found by Sashiko.
    - Use 32 bit lengths for the checksum, for packets over 64K. Found by
      Sashiko.
    
    v1: https://lore.kernel.org/netdev/20261224105826.501365-1-danishkhateeb03@gmail.com/
    
    Son's mail about v2 isn't on lore. On an X520 with 7.0.14, 750 of 825
    packets over VXLAN are bad without this patch, 75 with it, and none with
    335a0378a755 as well. VXLAN in VXLAN over veth still drops as many as
    without the patch there.
    
    I tested the same on 7.3.11 with an emulated igb. Of 2490 UDP GSO packets
    over VXLAN, GRE, or VXLAN in VXLAN over veth, 120 arrive without this
    patch, 2370 with it, and all with 335a0378a755 as well.
    
    On net, with KASAN, all of them arrive. TCP over VXLAN and plain UDP still
    work, and udpgso.sh passes. The inner checksum that the TSO functions of
    ixgbe, i40e, ice, fbnic and mpnic prepare is correct in all five. I tested
    the frag_list and over 64K cases with skbs built in a test module.
    
    Sashiko: uh->len is still cut to 16 bits when a packet is split because of
    its frag_list and each part is over 64K. I left that. I only get such
    packets from a test module, since sendmsg() and GRO stop at 64K for UDP,
    and inet_gso_segment() cuts iph->tot_len the same way.
    
    VXLAN packets that a device passes on after GSO_PARTIAL, and that are then
    segmented again in software, still have a wrong outer checksum, with and
    without this patch. I only saw that with a test driver.
    
    The mpnic part is only needed since its UDP segmentation offload was
    added (6617d7ba6ea8), so stable kernels don't need it. I can send the
    backports.
    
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

base-commit: 38541e1876059ae879107224d2e9e86d11bb7504
-- 
2.98.0

