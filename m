Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970798;
	b=mJF5Keh545BAo0lB4aLpqX9MIEP2qakBbjJA9it7PItP29e80UmI60YUKbMzcoFwa4cK
	 /gUsnYWkK5Rmwh1gtJebH2jYcuYq+m2MPAEDWasX8aRWCaTBgPclJoPfyDbxEWNs0fcJs
	 nVt4NnyUED5kRubPrYQrhyrIwLjPJS6h0xLqAm34Da78mrgFhkxsMjesj4gYBu5ddTdPr
	 0KgnL8QsSMNFpL1KN4W7bQqkpu5B9UArCCiaTo7bB7p8XKDArMjV2Qz1ZWLto6SFj9r61
	 ddy6E5mOtJ/mFObsWkWY13yRGf7ZmIaW4XQvy62l8qLYhvGs92h4w5C3H28qkc/DQjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=6s022OvGj4VdWD8nnUivN2/B7XVxRH5/x0saqpYnAFA=;
	b=o6M1182MfcboTNKiAx/oVrA9OLdbQ3yYelxSGShyPlKzF3F6JGOOvEHngpVoPcdEk6Vx
	 MqJ51jou4GfOSslYk9N/pYYShRc/pE2+4w/MfLQoZhCztYLNOILxgVFt3sPQ0Z98rF7KI
	 lH8gCQVfXlNM3ZQ4VCWLLp5+DRAm0fjTIeMvaD/xC1ybeVfLD38gxYrarxB+ku8fDrZ06
	 HKGmR2kiYJFtCGQvP14G0UPXACnHqUsMcWy47Z76w+EGosj7YJllLShUplE3yhq+dZ8UU
	 z42gvJW0/7Pg8qGK++xi3DtWohDDSphSPiwtOXo/fxUawnEw92pgqg24pj4KcTEm85w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bisDkMpA;
	arc=none smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74EC9606A334
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 20:19:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74EC9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bisDkMpA
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b8fcc245baso11599397b3.0
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 12:19:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797970797; x=1798575597; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6s022OvGj4VdWD8nnUivN2/B7XVxRH5/x0saqpYnAFA=;
        b=bisDkMpAQFEJSRpD1h15KNYLIDwcp6J2nVljeDIMcaa814NGxwSnA6JjHzS9TWkZbY
         JcAlkjElinE7S4Y3uzcQ19/T2LENjRDlNA15mMPIYSQIVfboRk5qDc0yPWpglOjBBCmH
         eUzBPXG0l1GrAZ/dLiBVdUoIMMiTFGchBB6BKRDoH7zNsxid17nTw9PnRQV1zQRyBKFr
         aabkTTGXaWj8ZpLDR8JDMVxUCD6rYYU8WqR+wjZnjSCKqc20c+nj21maP9LiALsodgEO
         j4XzYKPP14ACmWy5RkQhcLOQrLxhX1f+iUTYY57tKZq51qoAJnjBYrQanWc6JMUxvk7n
         OhkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970797; x=1798575597;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6s022OvGj4VdWD8nnUivN2/B7XVxRH5/x0saqpYnAFA=;
        b=iZsjmg+XSn+ZUVG7GXYZEhD30yJn7oMLafk1zUyhuY91sMBs0N+U9zQckCDo6JyeLo
         x9lJ8c1H+6kww5rLcptU8q86xLK+2g93SST4pKD3supjsP2ToAS+qHwi3mShIcZCNCEH
         pF/p4Ydxu3FrCDczIhgJ/QR7CN+fi3QL7hbH8KFhtwlbwCP/gjyQAw8nNV2iL6+0en+o
         wfkjXjbQCBKFJxi9Bc4ayWdYQsPVXm4q6Lf8oXvZxt3sKCUf5OtiAepqOSzigY17saJA
         n+Tk+0MFQTV/LrVbvLI0eWDLLLgXXnLwhwtq0PNf3omwYhwv0c8nxbSyM3CBRuEnZsiA
         9BKw==
X-Forwarded-Encrypted: i=1; AL+hErHxLmJVheYnU2XjtKJ5Gkon0qfqcJObe4yvfXPdJdsWKV7k68nVStHpfuAQciJ82HnYA5KWJTk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUOvR1s2iPfFobI914HZUL7lr5pHDYg8TDPyHjqp9ElpCC58Hg
	/Wdk6oenRzt4+9pEGPP4sl43AoezMQUbll7apkpe2yA5eaMqfZDsmqTP
X-Gm-Gg: AZFdTZfzFSpFHCM+/6SRjHPXkqHT+W+BIMqUzW/01vEUQ/d3B2EwtxZetIOeQY8nufi
	ande8GcCbnLAIHEZdUo8pMYxkbZNcAQ1rPIlNawIQRG0jYqH3+OEYRBAFpK5aM1NSauxfdtcLJC
	BP3fNe7skBxhMBuN7rVkTaAUsDZ+HnS4/sMk1CZt6Hgdy5j1vDXVWZ8kcrg/OZ22hYe1CdoFmfN
	IBINN8vxDUXYbK8vwZfuab1qZHR7QWQVUmehjSB6Iy77UB/wY+ht0XeQ3anJ+dMpxSdjS6jBWvj
	g2KI8TTGSjOxTayVOCfjmcZyWciqIZWyvdErmTbOy8w9w/RTSpw8tJn7HMGnKqiKRcLaPCTi6T2
	RwZ5WpyTEm3WhGFkcjhQqfypDFKDmLDrxid1UM4gM4b+wVg6sCKBNOzAa8kbHmNDj5d3VHQ8ZxL
	fSkazWodMN36JRKx5UbGDIEMGvBubZuAdrKD2yKnhOe2F5b06vXm/TIuCfwBxTyzFiqZoi2vWKC
	BTkMAVsd00yP6eRb7gC4fC54Yt0wzWcE/td64Qrg4iG6uH+AU/Ibaw6ab9dKOQvWkkgvhFsfpAw
	ooxWPZAukmxq4yGNV++/jCjs1jWsqgWfH/9ACkVdDmCnRR8o1GVxiy07UBLtlEJC4Ee0mWFC2CU
	L7l8qzAAcg8sUx0cXBWKnBwY+S/KcsqYoQXszWP1OGo1lzzGkt9cv+f63QRaqWdc=
X-Received: by 2002:a05:690c:e189:10b0:8b9:2744:3cd8 with SMTP id 00721157ae682-8b927444252mr531707b3.24.1797970797018;
        Tue, 22 Dec 2026 12:19:57 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b9226bd983sm6519347b3.40.2026.12.22.12.19.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:19:55 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
	by framework [203.0.113.13] (msmtpd) with ESMTP;
	Tue, 22 Dec 2026 15:19:55 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:19:51 -0500
Subject: [PATCH 1/7] parisc: sba_iommu: clear undocumented ROPE_CFG bit 2
 on Pluto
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
Message-Id: <20261222-b4-parisc-sba-iommu-v1-1-a170480a6e26@gmail.com>
References: <20261222-b4-parisc-sba-iommu-v1-0-a170480a6e26@gmail.com>
In-Reply-To: <20261222-b4-parisc-sba-iommu-v1-0-a170480a6e26@gmail.com>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>
Cc: linux-parisc@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2055; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=XIOSfmdlHneiqgVANdgtq2HdEDt8ooYVTlvu6nkJ4vI=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1bqff5Yj8dS+Vv7223XXN0aUbD4i72O8+72BkbHnt6
 Y+zn66FdkxkYRDjYrAUU2SJW6/IMqttx1Kf09K/YOawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyBDx4iBi1MApnpnAMN/h32Gix6zZXXvXcd3hFF69/N3E6/GH/gl7+8x09NYoG3BDEaGLZm/+VS
 2tJz1eDPJNKHHfNaXqQIFm75veGuukh7yeJkXAwA=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

On a C8000, a Radeon in the AGP slot (behind the Quicksilver bridge on
rope 4) cannot bus-master: the CP never fetches its ring and the ring
test fails. Firmware leaves bit 2 of ROPE4_CFG set (it is set on every
rope but rope 0). Clearing it at runtime makes the ring and IB tests
pass. Mercury ropes DMA fine with the bit set.

The bit is not documented. HP-UX 11.11's gvid driver clears it, with no
rope reset, on the rope of every graphics device it attaches. Clear it
on all ropes, next to the AO bit.

Cc: stable@vger.kernel.org
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 arch/parisc/include/asm/ropes.h |  1 +
 drivers/parisc/sba_iommu.c      | 10 ++++++++++
 2 files changed, 11 insertions(+)

diff --git a/arch/parisc/include/asm/ropes.h b/arch/parisc/include/asm/ropes.h
index e2d2d7e9bfde..5fe6d7a489c9 100644
--- a/arch/parisc/include/asm/ropes.h
+++ b/arch/parisc/include/asm/ropes.h
@@ -167,6 +167,7 @@ static inline int IS_PLUTO(struct parisc_device *d) {
 #define ROPE7_CTL	0x238
 
 #define IOC_ROPE0_CFG	0x500	/* pluto only */
+#define   IOC_ROPE_BIT2	  0x04	/* undocumented, see sba_hw_init() */
 #define   IOC_ROPE_AO	  0x10	/* Allow "Relaxed Ordering" */
 
 #define HF_ENABLE	0x40
diff --git a/drivers/parisc/sba_iommu.c b/drivers/parisc/sba_iommu.c
index ecc7bb7a8468..cece5b4ecdef 100644
--- a/drivers/parisc/sba_iommu.c
+++ b/drivers/parisc/sba_iommu.c
@@ -1651,6 +1651,16 @@ printk("sba_hw_init(): mem_boot 0x%x 0x%x 0x%x 0x%x\n", PAGE0->mem_boot.hpa,
 				rope_cfg = ioc_hpa + IOC_ROPE0_CFG + j;
 				cfg_val = READ_REG(rope_cfg);
 				cfg_val &= ~IOC_ROPE_AO;
+
+				/*
+				 * Clear undocumented bit 2. Firmware sets it
+				 * on every rope but rope 0. With it set, a
+				 * card behind the Quicksilver (AGP) bridge
+				 * cannot DMA: a Radeon's CP never fetches its
+				 * ring. Mercury ropes work either way. HP-UX
+				 * 11.11 clears it for every graphics rope.
+				 */
+				cfg_val &= ~IOC_ROPE_BIT2;
 				WRITE_REG(cfg_val, rope_cfg);
 			}
 

-- 
2.56.1

