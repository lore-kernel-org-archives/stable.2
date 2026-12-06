Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796526745;
	b=byGDh1jfPbUgPKpPzUzHBsP9nxdzwBX2Ozv3+9De+4JOCjIgJ6CfsJh52JY9lrok7CBM
	 hElhGBawkrmOsJmT94GDJQbY2PfEVXRc3szn20pAbaFIsBN8qkIXzFPZHgqHNCWlnbs8c
	 rIxBOq70KpizKwuHwXfx+eovVnckIDQHH6uuHZuDdbGVFwu5doAGvkkXRY0JTA2jGDPGO
	 WiYzm/QkX8N4CYxqZ96eJqmM6nwSc3MwVJZhRaPsYdNcJmJM5kpswMyaqqyXL3QV6+o9E
	 mYCcqrxLltW1BrZHu5HFtLrCLe48hnq97WkQe6pUX8KxNpvJF/DjPPQw0tUBwBEdx9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796526745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=L4hN3RkbV3E7gnW8rPfMNppLM9apMnZ1YvjcdOVlV90=;
	b=fJbJxEWY7FJ6OrNKyjwdYz2Rl1vOSqwdfaj4KbJztg3qF7sIf8cpIaoEFRJA2q1Lcwu2
	 PYeY1bxDPGTHBuVYnLDlDmwZUsgCFnaxR/FCRgvyEEwdF9oagfsK7jOLir8+0oG6FB86L
	 NSpSfFPGqceL8ZaxjFQzjtaX6BQDnibZwsdSix0jHCAc7bTHNEI3NT8ZskqQKZegtvKDZ
	 VfyE434wHEV+RDI4VE9VwwkyZY1Jw4cXu/LOOcOBNPGOWBo4VagK0zwM1eHhOFNNbzCyw
	 ZgqduL5oDrPss6reGfCOlF1+AI+6YoxFjh4Or0isDjrPKysIpaNiU7CsRwOID/B6UQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZGHVuxm1;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07638606A31F
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 03:12:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07638606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZGHVuxm1
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so2558817c88.0
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 19:12:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796526744; x=1797131544; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L4hN3RkbV3E7gnW8rPfMNppLM9apMnZ1YvjcdOVlV90=;
        b=ZGHVuxm1QlWjAyTFbuanH/cm3SNXMRPl/ZTVoBjDOHXzW5tmdhl7BaQEjYwsRdnSrM
         VD9KMsC7UQtG8avIiBEZxM3QHXrz2jCr8OEgRZPKzsakZI8FVPaN1mnN+1Stb9381+yN
         xhjBbzz5wUyTAHb93DcYLSeVGDhOsqx3aLifwm30F/38+CJU6t+bE+WvLMNeS1lTmJZz
         Xq5BgLJGdVu2mN9j5CdOS5384x016JYjsQjkFVv2/vybGHDOgW70er/ZHoyLIiaGK7Kt
         l9cjrZ57vGpPw018SkyHCh8zE3r6HFWVtVYKWmxqFX/MgMPJfF4ONcwhRMbjOZK8Etbh
         u6Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796526744; x=1797131544;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L4hN3RkbV3E7gnW8rPfMNppLM9apMnZ1YvjcdOVlV90=;
        b=W04JORW4Fsfq3BlLjGpJ597OLtmSNumpNY9I9p5ivUgig7ucuq6/7x/4mM5E5dauBs
         /OO5AOr6wL+Lr3xAzJaYp47C8LlhAiO2UlbqZlE/BtHFwxgMqh67s/RkslvlbFY5FmGv
         Kuv8Ts0LHIH648Y/2rLvhvnJ0phxxJqFM7pQYd80QUIVUTj7UPV1WIlzsoIdylnTXES6
         3QQEjiIbxYzehLtCyiM8widewTynUj+shyBB5dXSIP7PexCwSkfN94QwbaSu1NkS3wNw
         iAEQUc608RvSjBF4x35wA4nEzw6sHaN4VRXhq3qeYAi6eFqsHVne859iaVmF8eaDIJZf
         elBg==
X-Forwarded-Encrypted: i=1; AL+hErF1XJ3Hi0UtHAiEA+CbKw6px2PFeOBwdw3LqnF/Bl5W0QmQrenuqK5Vv8dbXWifdYqMsCWLR9k=@vger.kernel.org
X-Gm-Message-State: APuU4Z+8V70V9xfK7k2M3DYJK8p/aTG82+NR/gZTbeukygfB4UqWQANT
	UcXtAMZQcfX6Mqgbc69mygVa5WF29iMWep0pDol4QICFy1dMRd+qPEVz
X-Gm-Gg: AZFdTZelMieNzaYN20EbAgZ1xli1mBctPXx1yrVAXSPtwde0STh7jYPGsG7dFtkucZY
	nkFL1RG7g7DrHi07eoth6JIPiBk8Fau4AxkAaKqzPq8xqyV8K33vji+zS4x96EqCSCkWfdsH9qP
	6KUSL5GPiqtEu6m+h6gbL9SvUKQjrsxxapIwTOv5iveiFhb+3xawhQcuGW4BmmtCAQxjn0iZUmg
	xx185U/VmLWVVH2uSVq0iL4ywSYAOK2ftmhHBd4SLEOwpQbNg26coht5DnHpqVaJEqZBtuh31Bn
	Ja1N7GtyKyVvo/KWNygs4D/apZWiBrGyDpmSba3q8IfZWwPnOK3uvX5cdw2Hz13NKGtReAzYdsU
	CYefw6n6PQuL6oJus+AAbzW2LBaIYrHm7H6d1Ua14elHR3Pb/VjBuworUwGkpCHue8lHxXcD7Dq
	4hOMxqOsDsafbgTvr6uPRCzPJcO+0bntvXSb/TSeQq1lI8z+qT8eE0CYKMNmwI0DC4dTL1sEHJy
	g1P4d2P8OV8FcNeDatn7oy5ILaYGOZFahowiVprRdATjk9VbEnBYT9yn8ut9MnCoiE/4LLXMtXg
	E/Dd9ImLxU1kHCDuwgp0VMekfUP0VXvOyUZUPyyU2qEgDg==
X-Received: by 2002:a05:7022:150a:b0:14d:c7ae:85dd with SMTP id a92af1059eb24-1b5e6645a46mr1515038c88.7.1796526743903;
        Sat, 05 Dec 2026 19:12:23 -0800 (PST)
Received: from dell (180-92-19-142.tlp.ne.jp. [180.92.19.142])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642de41sm19899995c88.3.2026.12.05.19.12.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 19:12:23 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] igc: clear tx_buffer_info on setup failure and check ring setup errors
Date: Sun,  6 Dec 2026 11:12:15 +0800
Message-ID: <20261206031215.2280320-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

In igc_setup_tx_resources(), if dma_alloc_coherent() fails after
vzalloc() has allocated tx_ring->tx_buffer_info, the err path calls
vfree(tx_ring->tx_buffer_info) without setting tx_ring->tx_buffer_info
to NULL, unlike the symmetric error unwind in igc_setup_rx_resources().

Additionally, igc_request_irq() ignores the return values of
igc_setup_all_tx_resources() and igc_setup_all_rx_resources() when falling
back from MSI-X to MSI interrupts. If ring allocation fails partway
through, igc_request_irq() proceeds without aborting and returns success
or unwinds into __igc_open()'s err_req_irq label (or a later
igc_close()), which invokes igc_free_all_tx_resources() and
igc_free_all_rx_resources():

1. Calling igc_free_tx_resources() on the failed Tx ring enters
   igc_disable_tx_ring() -> igc_clean_tx_ring(), triggering a vmalloc
   use-after-free in memset(tx_ring->tx_buffer_info, ...), a
   NULL-pointer dereference in memset(tx_ring->desc, ...), and a double
   vfree():

     BUG: KASAN: vmalloc-out-of-bounds in igc_clean_tx_ring
     Write of size 32768 at addr ...
     Call Trace:
      __asan_memset
      igc_clean_tx_ring
      igc_free_tx_resources

2. Calling igc_free_rx_resources() on an Rx ring whose setup already
   failed (or was rolled back by igc_setup_all_rx_resources()) invokes
   xdp_rxq_info_unreg() again on a ring already in
   REG_STATE_UNREGISTERED, triggering WARN() in
   xdp_rxq_info_unreg_mem_model().

Clear tx_ring->tx_buffer_info to NULL after vfree() on the error path of
igc_setup_tx_resources(), make igc_free_tx_resources() and
igc_free_rx_resources() safe for re-entry when buffer_info and desc are
both NULL (checking xdp_rxq_info_is_reg() before unregistering XDP
state), and check the return values of igc_setup_all_tx_resources() and
igc_setup_all_rx_resources() in igc_request_irq().

Fixes: 13b5b7fd6a4a ("igc: Add support for Tx/Rx rings")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Compiled drivers/net/ethernet/intel/igc/igc_main.o with W=1 on x86_64
(0 warnings, 0 errors) and verified on v7.4-rc5 in an x86_64 KASAN
QEMU guest via failing dma_alloc_coherent() in both
igc_setup_tx_resources() and igc_setup_rx_resources() followed by
igc_free_tx_resources() and igc_free_rx_resources(): before this fix,
KASAN reports a vmalloc out-of-bounds write and null-ptr-deref in
igc_clean_tx_ring() followed by a vfree() warning; after this fix,
10/10 iterations unwind cleanly on both Tx and Rx paths with
tx_buffer_info == NULL, rx_buffer_info == NULL, and 0 KASAN, BUG, or
WARNING diagnostics.

 drivers/net/ethernet/intel/igc/igc_main.c | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/intel/igc/igc_main.c b/drivers/net/ethernet/intel/igc/igc_main.c
index 1fb5f3cbe..8dd5a7196 100644
--- a/drivers/net/ethernet/intel/igc/igc_main.c
+++ b/drivers/net/ethernet/intel/igc/igc_main.c
@@ -281,6 +281,9 @@ static void igc_clean_tx_ring(struct igc_ring *tx_ring)
  */
 void igc_free_tx_resources(struct igc_ring *tx_ring)
 {
+	if (!tx_ring->tx_buffer_info && !tx_ring->desc)
+		return;
+
 	igc_disable_tx_ring(tx_ring);
 
 	vfree(tx_ring->tx_buffer_info);
@@ -384,6 +387,7 @@ int igc_setup_tx_resources(struct igc_ring *tx_ring)
 
 err:
 	vfree(tx_ring->tx_buffer_info);
+	tx_ring->tx_buffer_info = NULL;
 	netdev_err(ndev, "Unable to allocate memory for Tx descriptor ring\n");
 	return -ENOMEM;
 }
@@ -501,9 +505,14 @@ static void igc_clean_all_rx_rings(struct igc_adapter *adapter)
  */
 void igc_free_rx_resources(struct igc_ring *rx_ring)
 {
-	igc_clean_rx_ring(rx_ring);
+	if (rx_ring->rx_buffer_info || rx_ring->desc)
+		igc_clean_rx_ring(rx_ring);
 
-	xdp_rxq_info_unreg(&rx_ring->xdp_rxq);
+	if (xdp_rxq_info_is_reg(&rx_ring->xdp_rxq))
+		xdp_rxq_info_unreg(&rx_ring->xdp_rxq);
+
+	if (!rx_ring->rx_buffer_info && !rx_ring->desc)
+		return;
 
 	vfree(rx_ring->rx_buffer_info);
 	rx_ring->rx_buffer_info = NULL;
@@ -6150,8 +6159,12 @@ static int igc_request_irq(struct igc_adapter *adapter)
 		err = igc_init_interrupt_scheme(adapter, false);
 		if (err)
 			goto request_done;
-		igc_setup_all_tx_resources(adapter);
-		igc_setup_all_rx_resources(adapter);
+		err = igc_setup_all_tx_resources(adapter);
+		if (err)
+			goto request_done;
+		err = igc_setup_all_rx_resources(adapter);
+		if (err)
+			goto request_done;
 		igc_configure(adapter);
 	}
 
-- 
2.53.0
