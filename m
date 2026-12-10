Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918188;
	b=bbt2AgYkbuyIpWtr5+m5fevozjMTrfFNMXilEBbUF/UrzmJ5WSsXPs6Y7J/xYwBj+b4s
	 wTP+IZTeART6ZfQ7R2cA8XbXQ9K5BvgFgNwoANqpaeykUN1CgieEp/plJhfYNTJVVbo1m
	 3Xfp2/wFSDAHQ2jNQH1+tjWTXwd9eJbJnWN8Kr9O6PKgCle2mksAOMFWo+tgIWB7UJqEs
	 NuAcGWNKANEJ23oOYE5nviSFGOAyk/+Wwv/e2IxhY01xhaNxKnrHoBZ2z3xQAcnxKyYJy
	 KpR51SOjxjb3+VIfHh/pYiKLwpB8QxmcVWC9tyghNfUxvov926wpAAi5e85YOqFk42A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918188;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vF39gk2JJ/piMMwOYVtZLMUQTHAXxcktdDU2pg7lF1w=;
	b=PujZx1xwCGBmPDwI8xC3WeHQ2yRicox+iM75IWRndc+rIOun967+h91lR45XNn4Zd0ai
	 cnIzC6qhfQDTE+xGreE+GKcsxgb1fJg66+HFtutg3uxt5Ihz+Z2uYExfYIMGuE90ngRVL
	 RYTHladqytFpiVtU9NOmNd2Gc8i+ybMLV58IDymcBWVH8mkricBI6KmhisU/0nCNuRy1P
	 HFWOo5uTa3iGEoLpLGFdVC8gIGNZAX1wnnzL6LnzOS9yTJSDJf/Lm/uwMiRwYXNw1jbZt
	 tZ4X10mkwFvmWZHF8RDeNYHAYhs/2gVtJIs40O4jnkkOZtdgTPtd51nfYfBLQZSpXpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XjQaC5Tm;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 304D5606A684
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:56:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 304D5606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XjQaC5Tm
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so1348470f8f.2
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 07:56:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796918186; x=1797522986; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vF39gk2JJ/piMMwOYVtZLMUQTHAXxcktdDU2pg7lF1w=;
        b=XjQaC5TmsDIE/v2rvrhBUgx+YBWxJKEerTh2OLWo5ExbD37L+rPxK725V5RZ+kM0+X
         WiXa5qgcMUk2HZ5zhMTD92/WGpjZGTmEksWfC0o42L6y8SVZg1uWKRo14aNizMaQnHzP
         BkEAMLXB9zrTERxMouPXUd6GcYSI3Jhw8uRdrmnHjzI2y4hmCHeONAJDo8C66oAD19sX
         8aV3PlSVxVbMv7Wr8BbeHa84/CDFlxTyxDk5BHUV2Bqo9cW4rR5P8YdQXON2j5dTivm1
         kh9J/huj4ffwPifxIFPwSSCtZ52GIMXdwJx961zJjW07/FvOAPJJTWa+HTC7hqyaC3js
         YGwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918186; x=1797522986;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vF39gk2JJ/piMMwOYVtZLMUQTHAXxcktdDU2pg7lF1w=;
        b=m2ntexi1KomJ8ehnMp6LlZ4shLE8mLBQJ33tj+Plxbn/KYCcy2KwLN/kwSBrycjZTe
         p2ac8rigZmoQl7t4SrkJQBxw7uubd36XqlOnzGPYc63+mXQIQg0P+p/RNjb0+RSPQJBu
         gwrwnZAmOKuvUfBi1lTgVVIMcRU4D8kUaAjsUXZgkc0EB6D95AIiQdwZ31wJ0l9jAJho
         fNBxWZ9FUx1/vVbVjmaywsyuIPYFQmovQ19jMDKlOZKRkR5Kj2cPPHtfDI8ZqtoIXl/p
         A2+r9oRhQsEMa0LtH7/cnL2+Pb8qbPOvkiXqS/eN62tyIs3s+URgCnqD/iOFe7/TcZAX
         k+7A==
X-Forwarded-Encrypted: i=1; AL+hErFyJiVX+jyOFpiivFH8fpzmR/V2wXhoBQbwJMhbXS2PBBIOoKQ56N0pos8Av9HMnkM7B3zwJ1U=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyY+sXR6y4QL6yE6F/XZb1vOmxk+Scry+10gAw2mFOKRhBU9Q4
	ZyCAEqwZo+TRFUQ76YokExJTASfipqO2skGePrmrNVuI73zFAqpIoO+2
X-Gm-Gg: AZFdTZdus9aIjcMn2M7DSUXEljRICt4q0fvzD+NQqR+OHw+/msM0tNy+g3upW1CtlMl
	LQQhHkLP1AvDTL4SYB8TOQ3PawRo8qiipqVNm+cyfSBTGvN9ilCFlzZFu7zg3yKrW/OQZ42EsAA
	SI7UmfkP68x6/LlR57ALL1AdbrJLaD62hDCEOgzN/RwM+w6CV++AY1Og7Xrs9cq2kL3PG27/akt
	okhPYf+AQvoPDqBvCReDUMwBupNwn/YSb//hfenbgihZb4Ikr9Uupf13WhCWGLnBeuLHxWoTCaE
	RFMY/PBDBaP+HjQS9+vyvq6QG3wo6oKG3XtO/SwEV8AMPzfUFqvydkp2BlDUIQXpA14i59WkaLA
	0r33Rli5oQ2tW8KmviCDXdw/XpL36sxsJ1HoPpIhwnTRmMfsxOGymxbjWj6QkPloK/UrULJDtJR
	kHSdwMtniZkFygcpdL9id0D8tqmq/8d8iJoRl13iidt4BCk3OhdIoP/XekUXZB+tPXxdD71lINh
	OZdZoLiq+MU/aReAxMyGvEKzH8bxSR5V7T1/Aojovg7q1NRNMQtx9HUw6Wts2YBApPh8wU/tI0A
	ykOBuJ2jA/tPIiYuXfxQQpzcHX269uaaA+nWM8GyvEVp2MEXdNfmbcYY4rg5ELDCdDmY/JxHuAD
	dlZLgvuWV4TgutD/e5+aC
X-Received: by 2002:a5d:5e08:0:b0:4a7:ed95:7c95 with SMTP id ffacd0b85a97d-4e04b2b844fmr12016170f8f.51.1796918186444;
        Thu, 10 Dec 2026 07:56:26 -0800 (PST)
Received: from pierpaolo-N552VW.station (net-93-148-99-174.cust.dsl.teletu.it. [93.148.99.174])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e167be0598sm7979716f8f.3.2026.12.10.07.56.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:56:26 -0800 (PST)
From: Pierpaolo Iannelli <pierpaoloiannelli18@gmail.com>
To: Sunil Goutham <sgoutham@marvell.com>,
	Geetha sowjanya <gakula@marvell.com>,
	Ratheesh Kannoth <rkannoth@marvell.com>,
	Subbaraya Sundeep <sbhatta@marvell.com>,
	Bharat Bhushan <bbhushan2@marvell.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Cc: Suman Ghosh <sumang@marvell.com>,
	stable@vger.kernel.org
Subject: [PATCH net] octeontx2-pf: Do not add headroom to XSK buffers in the CN9K refill
Date: Thu, 10 Dec 2026 16:55:01 +0100
Message-Id: <20261210155502.270174-1-pierpaoloiannelli18@gmail.com>
X-Mailer: git-send-email 2.34.1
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

otx2_refill_pool_ptrs() pushes every buffer into the aura as
bufptr + OTX2_HEAD_ROOM, but for an xsk pool bufptr is the aligned chunk
address returned by otx2_xsk_pool_alloc_buf(), which is also xdp->data.
The zero-copy receive path ignores cqe->sg.seg_addr and uses xdp->data as
the start of the packet, so on CN9K every packet received after the first
refill is read 128 bytes before the address the hardware wrote to: the
program sees stale UMEM content at the front of the packet and data_end
cuts off the tail.

cn10k_refill_pool_ptrs() and otx2_rq_aura_pool_init() already skip the
headroom for xsk pools; do the same in otx2_refill_pool_ptrs().

Not tested on OcteonTX2 hardware: the offset was reproduced with a
userspace harness that runs the real refill functions from the tree
against a model of the NPA aura, 8/8 packets read at the wrong address on
CN9K before the fix and 0/8 after. The CN10K path is unchanged.

Fixes: efabce290151 ("octeontx2-pf: AF_XDP zero copy receive support")
Cc: stable@vger.kernel.org
Signed-off-by: Pierpaolo Iannelli <pierpaoloiannelli18@gmail.com>
---
 drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c
index 90af9b9..e0eca3e 100644
--- a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c
+++ b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c
@@ -442,7 +442,9 @@ int otx2_refill_pool_ptrs(void *dev, struct otx2_cq_queue *cq)
 	while (cq->pool_ptrs) {
 		if (otx2_alloc_buffer(pfvf, cq, &bufptr))
 			break;
-		otx2_aura_freeptr(pfvf, cq->cq_idx, bufptr + OTX2_HEAD_ROOM);
+		otx2_aura_freeptr(pfvf, cq->cq_idx,
+				  cq->rbpool->xsk_pool ? bufptr :
+				  bufptr + OTX2_HEAD_ROOM);
 		cq->pool_ptrs--;
 	}
 
-- 
2.34.1

