Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306125;
	b=pYfMyC5F9KeQoGGrkuRuLrRBe770Gex3pEVSWSaIUDuRiaLYgRxbRMRH4HlOKUhV/oDC
	 2cJTTsk/r4PUax+CMdNLcFMh/mK1dtzBoNZZSKdcJiSPBMdiRc+JrMNtllSgzanT3QZzT
	 RwlpiJJkee2tmjKkczgZV8dkosraOfPEqLmweRdDdIAIOFwku8itmUvLBChsetc596ETn
	 EaHWb8BhhmbQewDgnmpDI4CLL5hjYHdfKLAPRpN63GUIOytLa8F579v777+V6btm+Yt20
	 u/u1tGAgkC1Hv6CdYepZNoHgXul52kqWYQO5u7EqfwDq8sVmdXDGr6F8kWe1MauomWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1/X1vqFYs9ygpFKQwpD8Fl4pTgQgjxYypZ1gUIUqCZo=;
	b=XJ+1116d5Zzur8rfx5raGuCTSH4edyV+IWM2QiljL/cdFCWAg2jcT/vZ7R5Q9Iyu6s+q
	 onLIbNhkmxUYXXQ+BW1+vZbRfeM5A9PTli4ivB31XjlTM+U2zTJ4dqO6MwFm/8GusbwjI
	 IBhFUriaJxuRtcTR+5zSA/05ve8gBy3QuV2tskHFpJ9V7uMR07ly+u+aMVkm20JGpG8TX
	 H/4iN61umNv3BJGzLKHqsMbkcuhx7IuosmBCao4eYa6qdq12dHfToWcLHvfVHH0l6U0PB
	 TyM/n+UR49GDMwvLTk5Jp6xSpMY3IMeI9Llq8A8NKmkXrh8xoaAg9eMti+3X660kE/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PMSoMFmC;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FCD3606A322
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 13:55:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FCD3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PMSoMFmC
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5786e099cso14902417c88.0
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 05:55:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796306124; x=1796910924; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1/X1vqFYs9ygpFKQwpD8Fl4pTgQgjxYypZ1gUIUqCZo=;
        b=PMSoMFmCW3jDUT+C0SHTLLYusCCNOM6Vrwsh8uSNBLVM/7/U1nrDo1quvaYwdD7NYd
         CIouR8W1UuyUxQnXW/8l02aqjgNLMlpaEa567/7x2xHbhGC5i1jch/nJzlVfQiNcSmH8
         EGVIE0h+laz56xQMK1YpWogdBOGMHF3dFyRuMyYkpqq1zXoLoaHFryfcC27ZZQx+9gf6
         AYWxd2BGd3D2afzcWVef78GaO7jHumlbrmF0NblBqztogAXEsJ47HYcGbNm1PMzXG7TM
         EFn6hFeF4n2ZxRF2n3ucAbBdEriNsVVk6O5Niz7/iRCF8eGJK29vE8R2c34wdJU9gddb
         iJ7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306124; x=1796910924;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1/X1vqFYs9ygpFKQwpD8Fl4pTgQgjxYypZ1gUIUqCZo=;
        b=tK8sCKsRaYCWAU5ioDYeHMal3Cj+cVqZrhL+ng+rgk8FJQXGiyx1AD+AYJxBFLyAfy
         NQa0hgOVKntAts5harVqfkk1lS3TG50xZ9wQPCsdMhgyrcRg5/poWEOpz8kL7v2w4GCl
         S91jwAuourR/7NstPfIiZAOZoL18d4xcVZqjTaSJcW2UEAF9ez8S6VdggFsZGM22dUe/
         j/WIOn1yaz5jXP2P6v6XKygs90sHiU9zvc48s0Pcua6aY0roAhWojzREdAJ5745COdzc
         SwOosw5wE+oZgV4e9li57g7/M9uWABzOsDufxYaK2KlyfpONv8XsW0c2bkDeXQ2nR80H
         ddPw==
X-Gm-Message-State: APuU4Z8POhyg2i7POI4hBZWqv9re4XCeWCu8DX00XCdWKTciFvR5hoMi
	T3KL3IhRmcK0lSlua3iExHpKiWXlmO2x53FimSlLaOTRMR/j5tkXYDoNiVDlU5dP
X-Gm-Gg: AZFdTZe2sVIh/E0I55JyWa8AsBKEQACrZDPW+okXXyEySeHAmK39ceEW6uk7Xmuh2vA
	IlnLFw5fT9W+sQ7LncE0Eac8Z24kiI92NKkpr3/n8guTZqzW3bVfXxesa5Cos06nRHHjk1sVPWL
	4i+maxRpmqh5pIaCEjRVjUIED2rVG0v9VEM6UJkWMB/xPI1PDzMiOOkadRLj+WE9gB2Bs0c0vSH
	PA8zx8+4NLGWjByq843p2jz6/vEEqrAlDIAZN5VUEXa3aSj9m/1pKaJhgiY8ZT/cparG3JtTZwq
	LmNPuejjSVolQBB47Qv7FSvweXk5ZXA9hzzM/Ye3sIQfMnRLPNy1rOBa7GaNoqy6mpy2O1XrKsB
	+8ltL41bLAElzlHn2Mjjgp3BUp2WMxUMHu2oT6Zlqta8XJaC1BT+g4N7Q5+abuzf5m5hPsM0bi1
	cpBCGw2OToFz8OnC/YlMp0jyUZAYgTYjsOPAc3PAf5HPz2jb7kr7Z7Oji4Ru2mbtG27PxUUZEU+
	kT4q9ioWmRTBm/8Ud6NPTqRIMpT/379ofVOyR15LXiVqc8nQPoTRBbgMd+KwQ1a0lyn19QWRLDe
	HH9IyhUb05/I9DCryzWBiiXcYx20A5m9l01AYXGF7nko
X-Received: by 2002:a05:7023:a8b:b0:1b0:430d:d81c with SMTP id a92af1059eb24-1b5568feb77mr42633944c88.25.1796306124241;
        Thu, 03 Dec 2026 05:55:24 -0800 (PST)
Received: from localhost.localdomain ([2406:7400:51:44ac:c2b6:f9ff:fe77:10a0])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b59d8c0cafsm48889679c88.7.2026.12.03.05.55.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:55:23 -0800 (PST)
From: Amaan Cheval <amaan.cheval@gmail.com>
To: stable@vger.kernel.org
Cc: Amaan Cheval <amaan.cheval@gmail.com>,
	Harshitha Ramamurthy <hramamurthy@google.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.12.y] gve: fix RX page refcount overflow from INT_MAX pagecnt_bias
Date: Thu,  3 Dec 2026 19:25:14 +0530
Message-ID: <20261203135514.636896-1-amaan.cheval@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <2026120247-defender-overlook-0f15@gregkh>
References: <2026120247-defender-overlook-0f15@gregkh>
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
[ Amaan: Backport to 6.12.y: the DQO page setup is gve_alloc_page_dqo() in
  gve_rx_dqo.c rather than gve_buffer_mgmt_dqo.c, and there it serves
  DQO-RDA as well as DQO-QPL, since DQO-RDA does not use page_pool yet.
  struct gve_rx_slot_page_info has no netmem union or buf_size field.
  XDP is GQI-QPL only in this tree, so the XDP prerequisite (upstream
  92c569c28b63) is not needed. ]
Signed-off-by: Amaan Cheval <amaan.cheval@gmail.com>
---
 drivers/net/ethernet/google/gve/gve.h        |  2 +-
 drivers/net/ethernet/google/gve/gve_rx.c     |  8 ++++----
 drivers/net/ethernet/google/gve/gve_rx_dqo.c |  4 ++--
 drivers/net/ethernet/google/gve/gve_utils.c  | 12 ++++--------
 drivers/net/ethernet/google/gve/gve_utils.h  |  2 +-
 5 files changed, 12 insertions(+), 16 deletions(-)

diff --git a/drivers/net/ethernet/google/gve/gve.h b/drivers/net/ethernet/google/gve/gve.h
index e19d722e8e9a..0cbd5cc61d5b 100644
--- a/drivers/net/ethernet/google/gve/gve.h
+++ b/drivers/net/ethernet/google/gve/gve.h
@@ -104,7 +104,7 @@ struct gve_rx_slot_page_info {
 	struct page *page;
 	void *page_address;
 	u32 page_offset; /* offset to write to in page */
-	int pagecnt_bias; /* expected pagecnt if only the driver has a ref */
+	u16 pagecnt_bias; /* expected pagecnt if only the driver has a ref */
 	u16 pad; /* adjustment for rx padding */
 	u8 can_flip; /* tracks if the networking stack is using the page */
 };
diff --git a/drivers/net/ethernet/google/gve/gve_rx.c b/drivers/net/ethernet/google/gve/gve_rx.c
index acb73d4d0de6..f51dd79c2cb6 100644
--- a/drivers/net/ethernet/google/gve/gve_rx.c
+++ b/drivers/net/ethernet/google/gve/gve_rx.c
@@ -149,8 +149,8 @@ static void gve_setup_rx_buffer(struct gve_rx_slot_page_info *page_info,
 	page_info->page_address = page_address(page);
 	*slot_addr = cpu_to_be64(addr);
 	/* The page already has 1 ref */
-	page_ref_add(page, INT_MAX - 1);
-	page_info->pagecnt_bias = INT_MAX;
+	page_ref_add(page, USHRT_MAX - 1);
+	page_info->pagecnt_bias = USHRT_MAX;
 }
 
 static int gve_rx_alloc_buffer(struct gve_priv *priv, struct device *dev,
@@ -224,8 +224,8 @@ static int gve_rx_prefill_pages(struct gve_rx_ring *rx,
 			rx->qpl_copy_pool[j].page_address = page_address(page);
 
 			/* The page already has 1 ref. */
-			page_ref_add(page, INT_MAX - 1);
-			rx->qpl_copy_pool[j].pagecnt_bias = INT_MAX;
+			page_ref_add(page, USHRT_MAX - 1);
+			rx->qpl_copy_pool[j].pagecnt_bias = USHRT_MAX;
 		}
 	}
 
diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
index 839222ba9e91..231a9dbd63ab 100644
--- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
+++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
@@ -193,8 +193,8 @@ static int gve_alloc_page_dqo(struct gve_rx_ring *rx,
 	buf_state->last_single_ref_offset = 0;
 
 	/* The page already has 1 ref. */
-	page_ref_add(buf_state->page_info.page, INT_MAX - 1);
-	buf_state->page_info.pagecnt_bias = INT_MAX;
+	page_ref_add(buf_state->page_info.page, USHRT_MAX - 1);
+	buf_state->page_info.pagecnt_bias = USHRT_MAX;
 
 	return 0;
 }
diff --git a/drivers/net/ethernet/google/gve/gve_utils.c b/drivers/net/ethernet/google/gve/gve_utils.c
index 90805ab65f92..b6aad5f1b412 100644
--- a/drivers/net/ethernet/google/gve/gve_utils.c
+++ b/drivers/net/ethernet/google/gve/gve_utils.c
@@ -93,15 +93,11 @@ void gve_dec_pagecnt_bias(struct gve_rx_slot_page_info *page_info)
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
index bf2e9a0adb36..c686142d37ea 100644
--- a/drivers/net/ethernet/google/gve/gve_utils.h
+++ b/drivers/net/ethernet/google/gve/gve_utils.h
@@ -25,7 +25,7 @@ struct sk_buff *gve_rx_copy_data(struct net_device *dev, struct napi_struct *nap
 struct sk_buff *gve_rx_copy(struct net_device *dev, struct napi_struct *napi,
 			    struct gve_rx_slot_page_info *page_info, u16 len);
 
-/* Decrement pagecnt_bias. Set it back to INT_MAX if it reached zero. */
+/* Decrement pagecnt_bias. Top it up by USHRT_MAX if it reached zero. */
 void gve_dec_pagecnt_bias(struct gve_rx_slot_page_info *page_info);
 
 void gve_add_napi(struct gve_priv *priv, int ntfy_idx,
-- 
2.47.3

