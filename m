Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306179;
	b=cZZ09+LjOqEN1K7xCPaBptvDM+mpCHTPk1w7/tQd1PC/RW95mwD6ce2R9vSaUN33N54w
	 9pyYBBYENMNaiIr96mrgeS4ZiBZM1Htss5UHM6HUDt3ihIorFHJvp4sEQa23n2vu893IJ
	 cPZXlcTfqkrInLarJSj+LvAeTWs6e7fPQPtBM3umtndEXTt0c9/MnPt42IJMnRiVeudy9
	 z8E50ztODJODH3LFo463qnJHxN+fKzRwpFD8m0U08fcucTzjkQlWisq7Z3G6KY+GHeUkQ
	 zhxo+oM12/nXBTzNL0xP98Ip5mWk0lthOi0mjiW7d1t+XOiPtr9swXhUhKVvqSXaEig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306179;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h2M6STGGrCZv6ACCVJ6hJ6OItDjWXmNqgQs+wv9TPQc=;
	b=gya94joSSiPPBhCX24Pi+gBSt3rNJzTSi45U5z3+uDD48UqDuCK9i5G6eTdJdUGRJPrV
	 O/J/9p9dlNWgw9+UHW5RjBJGWKqDtsPbg6poB5e4Mweqx65C8pnuxncxMERl/cMKj6A6g
	 DI/hOn7AKdrpTXWPRIdVJb2+I0zKRRtmVPEyMOQvK0KoNbpKiCO4SOaVDnIhlQ6lEh2+k
	 TQa00jMMQioHUfwQFTbJEzd23f65QyVUkpAFXG6WuBx6izP+zZHz9T0KCHOtT5socL4Qc
	 x3Luiqer3FpU9B4P2YPOm0Mi+MTB5TMW2f0j4C9ubv2Exlmv97ZKmvmm9OMgQFTZeCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aNycvsJL;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D569606A681
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 13:56:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D569606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aNycvsJL
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b589050416so8006993c88.0
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 05:56:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796306178; x=1796910978; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h2M6STGGrCZv6ACCVJ6hJ6OItDjWXmNqgQs+wv9TPQc=;
        b=aNycvsJLMLCivzUybuUOjjxaC9daKNtkn+kbLOLDIMTe9mbdzGzuF8h1IoQP1CSzVt
         jTI0sK7w5hqGrGsjH6lsSOj7V9F8R76gwOvo2+1U15UkgjwIj4k5izi18+x4m7LEPsJF
         LUtseVfnE28IQqG4LaElrWRwgWuvpUi9HAsX6OdQ/kWygShH5psxtZmna3JDScolNe/l
         U7oz56XZNZwB2ld3v23Njnbp7Z+R/Nbv6Fl4lUBhZ0+VM9SAmXfJMPTUUJ2wpZwulOnu
         YtzOrttJTuPtjVQ5CCSOkErqEuvwYuNUBrhDfLuJUC4nPr9FIs66Bd7ghhsziP5ik3Xc
         QTUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306178; x=1796910978;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h2M6STGGrCZv6ACCVJ6hJ6OItDjWXmNqgQs+wv9TPQc=;
        b=DwIfTQio0vOPsU44WtIuM9AeERR7jEh1YilrTUtccP0pEeNtoDMPw9VCtEwG7azO/T
         DHlGu6VOgOsm+jzF4S/yKLcdhdPvEbhcTEOYlk5WyNcNMmm/lPSWb8JbiQGz0e1mWAbr
         5pkwAOewkFE1Abr5ousuZKhk+9IKq5jJrCQTLoWakODnPsiVkSfJoVR4KL/oucGuwxGD
         MmuPKX6slAWh2HgmyWqlhOKXWJYvuIpf8OEZ2VLKKv5/rBL81Mj+KDhgK5DjB9+cAUF9
         epqxxedTA247YGEC7b3aOqQHV+4LzuCkTcvJEM1c48y6WxGHMUpxl0jEZxQMvZsE+ceS
         gq7w==
X-Gm-Message-State: APuU4Z/CslZapLeCRnvLs1xbOst0K1f47ayV1ku8uqdK0IFCjlz9XlDD
	SCJ5aWVb8l5AE2qHZoj55Dm1WGCJ8VFn+PM3xmsBzV3rZNt8/Zws1jTsPAADd2V4
X-Gm-Gg: AZFdTZf5wjpf8YGRZ+wLoP56ttIcofvGGorLRZ+od5ZYbccTQmQfEIrTj4mcvCJNPZt
	bGbu9eX4zd3FwZZN1bf2OF9ir2g2mQCvuKW0Ua1b89OuFWy64yeWJo8Aee+AYGxSlqp7D2M808h
	/DWmCMikl8YMSFvFhxzid40XaneVuygmvfLnsRLkqYXvqa7gnVtz6uVkf8cpL/NfEjaOjOaLFzL
	JM2Kb+jCS76rqquzyXdwbsIyjtvDC4C3J3M4r6+v3wVbBJww8L5AIF4UhRATRS9olycbkFt5gk8
	5k75SxNl+wEBcvEGB+w968xPQVpKnE8VeXu0lNoPwTiOteRDRXrJZ402qkve5WSyVweBHxiSCuf
	YSg6iGVYLwjUoT8KQZtr0iaoG3XKw2lbAVKE+1xJ+1g4CcfyDS6/NkgxulIuxCPwUUNbdp13GEv
	PfioKq5f93bNChvDxyj1D4aiSL0YWz29FRQ12k6QZktI+TqcQu5eDm4Nhgl1mUT+TlvCNIkGfaJ
	TvwKnbF4Ij2qGGJTy+7V6qxKKkrnD5OGG+7fa4QUZ2dcdYwvs4iaV4HDSoB67zHM2bldiw2qMo1
	Itx3CuX/wa6OsiTafqKaiTS2z5JKjjk3/JMnDexxHTfd
X-Received: by 2002:a05:693c:8947:20b0:386:9ef2:8e01 with SMTP id 5a478bee46e88-3869ef28fe2mr33723802eec.0.1796306178391;
        Thu, 03 Dec 2026 05:56:18 -0800 (PST)
Received: from localhost.localdomain ([2406:7400:51:44ac:c2b6:f9ff:fe77:10a0])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm164200242eec.11.2026.12.03.05.56.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:56:18 -0800 (PST)
From: Amaan Cheval <amaan.cheval@gmail.com>
To: stable@vger.kernel.org
Cc: Amaan Cheval <amaan.cheval@gmail.com>,
	Harshitha Ramamurthy <hramamurthy@google.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.6.y] gve: fix RX page refcount overflow from INT_MAX pagecnt_bias
Date: Thu,  3 Dec 2026 19:26:10 +0530
Message-ID: <20261203135610.637294-1-amaan.cheval@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <2026120249-dimple-marauding-f68a@gregkh>
References: <2026120249-dimple-marauding-f68a@gregkh>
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

commit 3946899dbeac2397fdd1727d74a3547d2b13caf3 upstream.

gve's GQI and DQO-QPL RX paths set every RX page's refcount to INT_MAX and
hand references to the stack by decrementing page_info->pagecnt_bias, to
avoid an atomic op per packet. This leaves no room for anyone else: while
a fresh page's buffer sits in an skb its refcount is already INT_MAX, so a
single get_page() from the stack overflows it to negative.

splice() of received TCP data into a pipe takes such a reference, and the
onward splice into a socket then fails: skb_splice_from_iter() sees
page_count() < 1, sendpage_ok() fails and the send returns -EIO (since
commit 2e910b95329c ("net: Add a function to splice pages into an
skbuff for MSG_SPLICE_PAGES")). tee() of the pipe fails with -EFAULT via
try_get_page(). On GQI the reuse check gve_rx_can_recycle_buffer() also
sees page_count() < pagecnt_bias, WARNs and calls gve_schedule_reset(),
so a task that merely pins a fresh RX page (e.g. holds spliced data in
an undrained tee() pipe) can reset the NIC.

Use USHRT_MAX in a u16, as igb, igc, ixgbe, i40e and hns3 do: the bias
only has to make the per-packet atomic rare, so a small value keeps
page_count() far below INT_MAX however many references the stack takes.
Refill by adding a fixed batch and setting the bias to it, which keeps
the rule `references = page_count() - bias` intact.

Refilling at 0 hands the driver's last reference to the consumer once
every USHRT_MAX handoffs rather than once every INT_MAX, which is only
safe because every consumer on these paths holds its reference until
the driver has recycled the buffer. The previous patch keeps it that
way by blocking XDP on DQO-QPL, so this one depends on it. Trees before
6.17, without commit d8a8ca14c937 ("gve: add XDP_TX and XDP_REDIRECT
support for DQ RDA"), still refuse XDP on every format but GQI-QPL in
verify_xdp_configuration(), so there this patch stands alone.

Reproduced on gVNIC in GQI-QPL mode (GCE n2-standard-8, 6.12) and in
DQO-RDA mode (GCE c3-standard-8, 6.12, where DQO-RDA still uses the
bias) with the help of relay.py -- a small splice(2) TCP proxy --
relaying a download while the RX ring is refilled with fresh pages:

  ethtool -G eth0 rx 512 && ethtool -G eth0 rx 1024   # fresh RX pages
  ./relay.py $HOST 8080 &                             # splice()s both ways
  for i in $(seq 200); do curl -so /dev/null \
      --connect-to $HOST:80:127.0.0.1:8080 http://$HOST/file; done

Most downloads failed with EIO before the fix (tee() with EFAULT) and
all completed after it. relay.py is at the Link below.

This bug was found and fixed with the help of an AI coding assistant
(Claude Code) over an interactive session; it read the driver and
splice/pipe code and ran the tests above.

Link: https://github.com/amaanc/kernel-bias
Fixes: 9b8dd5e5ea48 ("gve: DQO: Add RX path")
Fixes: 58401b2a46e7 ("gve: Add rx buffer pagecnt bias")
Fixes: 82fd151d38d9 ("gve: Reduce alloc and copy costs in the GQ rx path")
Cc: stable@vger.kernel.org
Reviewed-by: Harshitha Ramamurthy <hramamurthy@google.com>
Tested-by: Harshitha Ramamurthy <hramamurthy@google.com>
Reviewed-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Signed-off-by: Amaan Cheval <amaan.cheval@gmail.com>
Tested-by on v2:
Link: https://patch.msgid.link/20261112091451.22969-3-amaan.cheval@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ Amaan: Backport to 6.6.y: the DQO page setup is gve_alloc_page_dqo() in
  gve_rx_dqo.c rather than gve_buffer_mgmt_dqo.c, and there it serves
  DQO-RDA as well as DQO-QPL. struct gve_rx_slot_page_info has no netmem
  union or buf_size field. XDP is GQI-QPL only in this tree, so the XDP
  prerequisite (upstream 92c569c28b63) is not needed. ]
Signed-off-by: Amaan Cheval <amaan.cheval@gmail.com>
---
 drivers/net/ethernet/google/gve/gve.h        |  2 +-
 drivers/net/ethernet/google/gve/gve_rx.c     |  8 ++++----
 drivers/net/ethernet/google/gve/gve_rx_dqo.c |  4 ++--
 drivers/net/ethernet/google/gve/gve_utils.c  | 12 ++++--------
 drivers/net/ethernet/google/gve/gve_utils.h  |  2 +-
 5 files changed, 12 insertions(+), 16 deletions(-)

diff --git a/drivers/net/ethernet/google/gve/gve.h b/drivers/net/ethernet/google/gve/gve.h
index 84fb3deca21f..9d36e6f02e64 100644
--- a/drivers/net/ethernet/google/gve/gve.h
+++ b/drivers/net/ethernet/google/gve/gve.h
@@ -86,7 +86,7 @@ struct gve_rx_slot_page_info {
 	struct page *page;
 	void *page_address;
 	u32 page_offset; /* offset to write to in page */
-	int pagecnt_bias; /* expected pagecnt if only the driver has a ref */
+	u16 pagecnt_bias; /* expected pagecnt if only the driver has a ref */
 	u16 pad; /* adjustment for rx padding */
 	u8 can_flip; /* tracks if the networking stack is using the page */
 };
diff --git a/drivers/net/ethernet/google/gve/gve_rx.c b/drivers/net/ethernet/google/gve/gve_rx.c
index 93ff7c8ec905..b750365bbe90 100644
--- a/drivers/net/ethernet/google/gve/gve_rx.c
+++ b/drivers/net/ethernet/google/gve/gve_rx.c
@@ -87,8 +87,8 @@ static void gve_setup_rx_buffer(struct gve_rx_slot_page_info *page_info,
 	page_info->page_address = page_address(page);
 	*slot_addr = cpu_to_be64(addr);
 	/* The page already has 1 ref */
-	page_ref_add(page, INT_MAX - 1);
-	page_info->pagecnt_bias = INT_MAX;
+	page_ref_add(page, USHRT_MAX - 1);
+	page_info->pagecnt_bias = USHRT_MAX;
 }
 
 static int gve_rx_alloc_buffer(struct gve_priv *priv, struct device *dev,
@@ -163,8 +163,8 @@ static int gve_prefill_rx_pages(struct gve_rx_ring *rx)
 			rx->qpl_copy_pool[j].page_address = page_address(page);
 
 			/* The page already has 1 ref. */
-			page_ref_add(page, INT_MAX - 1);
-			rx->qpl_copy_pool[j].pagecnt_bias = INT_MAX;
+			page_ref_add(page, USHRT_MAX - 1);
+			rx->qpl_copy_pool[j].pagecnt_bias = USHRT_MAX;
 		}
 	}
 
diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
index 12520c9813ac..2fe6199196a8 100644
--- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
+++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
@@ -203,8 +203,8 @@ static int gve_alloc_page_dqo(struct gve_rx_ring *rx,
 	buf_state->last_single_ref_offset = 0;
 
 	/* The page already has 1 ref. */
-	page_ref_add(buf_state->page_info.page, INT_MAX - 1);
-	buf_state->page_info.pagecnt_bias = INT_MAX;
+	page_ref_add(buf_state->page_info.page, USHRT_MAX - 1);
+	buf_state->page_info.pagecnt_bias = USHRT_MAX;
 
 	return 0;
 }
diff --git a/drivers/net/ethernet/google/gve/gve_utils.c b/drivers/net/ethernet/google/gve/gve_utils.c
index 26e08d753270..ca68bc7efec2 100644
--- a/drivers/net/ethernet/google/gve/gve_utils.c
+++ b/drivers/net/ethernet/google/gve/gve_utils.c
@@ -70,14 +70,10 @@ void gve_dec_pagecnt_bias(struct gve_rx_slot_page_info *page_info)
 {
 	page_info->pagecnt_bias--;
 	if (page_info->pagecnt_bias == 0) {
-		int pagecount = page_count(page_info->page);
-
-		/* If we have run out of bias - set it back up to INT_MAX
-		 * minus the existing refs.
+		/* Out of bias: take another batch. USHRT_MAX keeps this rare
+		 * while leaving page_count() far below INT_MAX.
 		 */
-		page_info->pagecnt_bias = INT_MAX - pagecount;
-
-		/* Set pagecount back up to max. */
-		page_ref_add(page_info->page, INT_MAX - pagecount);
+		page_info->pagecnt_bias = USHRT_MAX;
+		page_ref_add(page_info->page, USHRT_MAX);
 	}
 }
diff --git a/drivers/net/ethernet/google/gve/gve_utils.h b/drivers/net/ethernet/google/gve/gve_utils.h
index 324fd98a6112..6fb01864009f 100644
--- a/drivers/net/ethernet/google/gve/gve_utils.h
+++ b/drivers/net/ethernet/google/gve/gve_utils.h
@@ -20,7 +20,7 @@ void gve_rx_add_to_block(struct gve_priv *priv, int queue_idx);
 struct sk_buff *gve_rx_copy(struct net_device *dev, struct napi_struct *napi,
 			    struct gve_rx_slot_page_info *page_info, u16 len);
 
-/* Decrement pagecnt_bias. Set it back to INT_MAX if it reached zero. */
+/* Decrement pagecnt_bias. Top it up by USHRT_MAX if it reached zero. */
 void gve_dec_pagecnt_bias(struct gve_rx_slot_page_info *page_info);
 
 #endif /* _GVE_UTILS_H */
-- 
2.47.3

