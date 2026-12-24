Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798109919;
	b=fPJN+s3O8BGrHGws1z29qdCRqk68xkkfWjlETnBq8yRL/1Afr5hLj8MWdO0czjPiS+GG
	 dR/f7JCbs5hFlJFzXlky6wq+nfLpq35Z9jxnhGRRSG4D3xh9jAj09uZmLBNttlKP2yzfj
	 S95M7X6YLFEwWpUGydrTWfJPAzYQWXOJ9HD4aps2lV93QhB0y+JfBVuIucJ+TIIBPEDrb
	 DxHIywbnZ6UPslKEKN202dKmO0IUk1Qm59ZDRS9113cklQ9VvpHCfjjadOIYyFShEnCHB
	 nweThzlyNP5C7PJzUKM9f9/HhC2PB/e9RKYsFBRs09DSXph8cJNYpQUIF1+8QaxLjwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109919;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hqR1Zc2DdGG2hc3pAHM/bJ0IrKLzsuoutzE8kdnb+Zg=;
	b=uo4oSbSjfNfFUwVViYqJslV+IMjj9PPGzhvimgpgZoG3q0pdugpeiALZEyqXM0pXOCH/
	 CQMymRVCKlTjzC4SpbvMwr4ZPoFPtVawc0isnhPmxum1FrZPwSlc75v0NYCVMBVv4ujlK
	 NYxnNCYk9dFzDwVaCaM0bwUKl/voSE1C7y4Uwuj4WKXjaggBFkqUuyPTXLAuj0UjqDfjl
	 l1G6X0lVllWC/dV2VYQGq3C8esH1m5x+WElti4LD2lCEm8CvoOZa2XOsqbO+nqtcyRslO
	 AiLoqdWvJCK8ZsFd0PY+3ipcZwLzxLeXN8qfzhtsXwdB0ard7FK1SnHF3G2y7P8vHOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sU+Ge5kt;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51828606A31A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 10:58:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51828606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sU+Ge5kt
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso1412667a91.1
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 02:58:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798109918; x=1798714718; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hqR1Zc2DdGG2hc3pAHM/bJ0IrKLzsuoutzE8kdnb+Zg=;
        b=sU+Ge5ktBjDww/ODxFhCdP++l2H6h3ndLz/1c+IZRMFPOHJNMLtTGG4dEUR/660c0v
         bfmEQffXOTea0TNx+s972aRXoOcehO/QtLwsclFhvO+po8UW/aK+6EP7h8S6hrT3U/9l
         tzN8471VkkFsGkQ17Hl1dF4SiE20N8iEA1ZFCsjXvMjZcQKs8s+Ds6mUTGESJdK5liXk
         uRYkvE93Eaj23zloXNpDEu4if2riUcu9UjlMta/Q8LqpUd682XMIFxhDv/1AGS2cVclv
         idS2rktvQeGfMFiEmbYe93DayySsq2Yiyo9Nzy1HyI13tieIq/qFVEK+D3nZ+aHjYxqC
         qCmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798109918; x=1798714718;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hqR1Zc2DdGG2hc3pAHM/bJ0IrKLzsuoutzE8kdnb+Zg=;
        b=vPfjVs3GtWNyiproXWW76Y8Jzx9RfeWBLXPS4uAtd3o1An/ENggvkoC+ro7QRofxgD
         hUPwaUI2kNWOCSUm1SEWupCX81QyTJXp+EERAZopx/2ETWztb2MWeKnaR0knWAFCc4HW
         yCZYZ9gqtuGqMrpchmkPutRlrIO078gzN0p73fqzYfccRmjIjzsrvbcmlVEwgAo9qc/k
         U/zjz+xHkuzX8MWNoC9do/BFQj4y3TH8pDWyKyhwtodOUEo4e05xtqeVFwjqcPhE+XdH
         Zu8wHvJyQZlUjIv9KTslk+pgW3BlDNdZD1XRajCg1STZ8BL32bfaruWifYCsc7PkrMbz
         dTPA==
X-Forwarded-Encrypted: i=1; AL+hErElSjex6f1NAKZUP4GQqG7BRytAev0pSG1vrb6wyaHM552RMjr/azcnY+Lxi4YB57vtJoqZHRU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwPJbv0cLqMvE/th+4/2hRGR4ZaWX6xuAS+rLNUib1WSAfekEG
	aslqMDQoySXsoRG83B6m1q/jQ3UZX00fauklXlpjmr0WXM6OYhIzlhCV
X-Gm-Gg: AZFdTZdF8y39h2bo2CUUnxG2TljNZeQFqGVbtsioTlgvsa8BrXEYobz2cr1u6Fhurqj
	FD1C8iEMPorPLdYLA68mdE7jDlUpJrWV229ckgATRrxLdF3diNG4ue5EEIcyOvtCMKy+nA/e8Gm
	HlhqjLCjyyKmOxaZET3O7hYpbkulfpaWYdSLlgQNS3TkAKS/I8vr/e0NGT0yVG3pQlMJrfHFDbO
	YK67+cUs2/7A9FJLy5wRziD0SSjQcPEaX2//BE1R8h2d4ldVr2/ly/1aPCLmFQcD/aq4TpOBB32
	sPSZOM4Ir4S92jhdeeB+Pk0Y/MDE5icuuLxtMy0m99RNRvsw23VZIObLPtn1g2sBJmO3J8vES6b
	TuDvXGelihCOTQYAUaQeyHBk7HVXnslzwEg64f03UwpFFS8r7WW9AJgUIZaoQAQ/4DnN6BLcvEk
	J9P36dXsDU/6wb7VT/BRb9ikQENDEdelEvUxkybJoVpDOgbqliLq/kYjRa7rspCB417VS0WdaPI
	XpZwAJImWS/0bBbPW1HqYGB2GdLCFlVzJ1SkXKoVwcaJi1FMII6N8f1S/fmI+TXpTGlvCr5wXT3
	K6Fe7bwTkrlGHHAGHxbJMoo2ZwEEIjDlvQzlWwFNGqWDK75N2GhMT/YJURV3m/X+icseWFCuePo
	KdwdcjR6fkmZA
X-Received: by 2002:a17:90b:1809:b0:3bb:47bc:e88a with SMTP id 98e67ed59e1d1-3bbbb6b6092mr6830123a91.52.1798109917564;
        Thu, 24 Dec 2026 02:58:37 -0800 (PST)
Received: from archlinux ([2402:e280:3d52:6ed:433e:591b:123:597e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba0b0f367sm18322200a91.4.2026.12.24.02.58.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:58:36 -0800 (PST)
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
Subject: [PATCH net] udp: gso: Fix checksums of tunneled GSO_PARTIAL packets
Date: Thu, 24 Dec 2026 16:28:26 +0530
Message-ID: <20261224105826.501365-1-danishkhateeb03@gmail.com>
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

Cover the whole skb again, and keep only uh->len at one segment. mpnic
relies on the changed checksum, so adjust it too.

Fixes: 5f17ae0f595a ("udp: gso: Fix handling checksum in __udp_gso_segment")
Fixes: 78effd896eee ("udp: Fix UDP length on last GSO_PARTIAL segment")
Reported-by: Phan Son <sonunix@gmail.com>
Closes: https://lore.kernel.org/netdev/CAMTpurBvr-ebHNMB-KF_JD9O2sWL6ydvoqB45uVw8cfZcA4eRA@mail.gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    b10b446ce7ad, which the report names, still works. It breaks with
    5f17ae0f595a.
    
    Tested with KASAN and igb in QEMU, changed to segment like the 82576
    datasheet describes. UDP GSO with 1200 byte segments, 2490 packets each
    over VXLAN (IPv4 and IPv6), GRE with checksum, and from a bridged netns
    over VXLAN:
    - Before: only the 120 packets that are not segmented by the NIC arrive.
      Same when the NIC ignores the inner checksum from the driver, because
      then the outer one is wrong.
    - After: all arrive in both cases. TCP over VXLAN and plain UDP work
      before and after.
    
    I also ran the TSO functions of ixgbe, i40e, ice, fbnic and mpnic on such
    skbs, and the inner checksum they prepare is now correct in all five.
    udpgso.sh passes.
    
    Not tested on real hardware. Son, could you try it on your ixgbe host?
    
    VXLAN packets that are segmented a second time in software, after
    GSO_PARTIAL, have a wrong outer checksum with and without this patch.
    
    The mpnic part is only needed since its UDP segmentation offload was
    added (6617d7ba6ea8), so stable kernels don't need it.
    
    An LLM was used to help with this patch.

 drivers/net/ethernet/meta/mpnic/mpnic_txrx.c |  7 +++----
 net/ipv4/udp_offload.c                       | 20 +++++++++++++++++---
 2 files changed, 20 insertions(+), 7 deletions(-)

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
index 8c77f6f95fb1..5823a8f768f8 100644
--- a/net/ipv4/udp_offload.c
+++ b/net/ipv4/udp_offload.c
@@ -488,8 +488,10 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
 	unsigned int mss;
 	bool copy_dtor;
 	__sum16 check;
+	__be16 oldlen;
 	int ret = 0;
 	u16 newlen;
+	u16 len;
 
 	mss = skb_shinfo(gso_skb)->gso_size;
 	if (gso_skb->len <= sizeof(*uh) + mss)
@@ -545,6 +547,14 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
 						  ip_hdr(gso_skb)->daddr, 0);
 	}
 
+	/* With GSO_PARTIAL, uh->len is the length of one segment, but the
+	 * checksum covers the whole skb.
+	 */
+	if (skb_shinfo(gso_skb)->gso_type & SKB_GSO_PARTIAL)
+		oldlen = htons(gso_skb->len);
+	else
+		oldlen = udp_hdr(gso_skb)->len;
+
 	skb_pull(gso_skb, sizeof(*uh));
 
 	/* clear destructor to avoid skb_segment assigning it to tail */
@@ -573,7 +583,10 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
 
 	/* compute checksum adjustment based on old length versus new */
 	newlen = sizeof(*uh) + mss;
-	check = csum16_add(csum16_sub(uh->check, uh->len), htons(newlen));
+	if (skb_is_gso(segs))
+		mss *= skb_shinfo(segs)->gso_segs;
+	check = csum16_add(csum16_sub(uh->check, oldlen),
+			   htons(sizeof(*uh) + mss));
 
 	for (;;) {
 		if (copy_dtor) {
@@ -601,9 +614,10 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
 	/* Unless skb fits perfectly as GSO_PARTIAL, the trailing
 	 * segment may not be full MSS, account for that in the checksum
 	 */
+	len = skb_tail_pointer(seg) - skb_transport_header(seg) + seg->data_len;
 	if (!skb_is_gso(seg))
-		newlen = skb_tail_pointer(seg) - skb_transport_header(seg) + seg->data_len;
-	check = csum16_add(csum16_sub(uh->check, uh->len), htons(newlen));
+		newlen = len;
+	check = csum16_add(csum16_sub(uh->check, oldlen), htons(len));
 
 	udp_set_len_short(uh, newlen);
 	uh->check = check;

base-commit: 19ccdec18fd37b0d8444f1eccf231f2e344450a2
-- 
2.98.0

