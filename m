Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797648220;
	b=GzqTVUS1jCIor/ImOso0sS3SrUCADaEkCAO2lVXF5A0iGPHN3vjCTKiBOZcqPn5v6D4n
	 v+x+dzKEKssZXrp8zlZHiaCzlGSc6Cvucj8S4RV2MVHRhVo/Jo7j0ef2p1ASVIl3eppmt
	 QDrYXThQfardGEOFcBXfwG+TE1G51JacpywStJvvCfjxH3HEcriHKUEkDK9bBJoSBPI33
	 ju4NMZcDYun/F5lhxqtC/dPrz2x+1pSP6K8G3ylX194bodgVew1CGHtT5Jd7j/93ATsub
	 1af2keIcsmhSV8gCOFPOGT57L3HxFhOODcCiPV+QIaRQ7KWfmgjOuvWyJgqwJXh4ejQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797648220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Tc5h64kX7FQBDkZEbK4vI5twiepV9YUWLEgCRxw0Iwo=;
	b=hF58XnzuWPHta5oyHIh7A6sMsvD7SlavyqLnfeS4pRL78dbl0deGtQtG3bAgbcKA62g+
	 GUZQ6ezLPOcZUdRBTKYKQsvQsVm1s92xH4Jj8zMnl030/VY8IEB+tZaEMNv7I2Ifp0hov
	 M/FMODu1ZojSZutRZCXTmq77jRxnZyt8kT9RD5yHn7u3sEs/y7HqFEIfKO8FWZKP5cgyg
	 n88k3RwSlzC3+hMXdEk1lzxdXHc1UwDRT4fqXwfA4pPtzhS1hYumxcVo1GfaOAZ39BrhC
	 p6V7kTpucSGE3QL4OPdB/pzKlG/2vrQZjW3HHRokOXcw0FzuxZgfEGc5jHWuhcF7Yfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nhoq9nPm;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCF02606A32D
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 02:43:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCF02606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nhoq9nPm
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so1111941a91.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 18:43:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797648219; x=1798253019; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Tc5h64kX7FQBDkZEbK4vI5twiepV9YUWLEgCRxw0Iwo=;
        b=nhoq9nPmWz51Cx9lxRvwlRW4FrvSr6u78Zjx9VJQbyS5sCujWWf0C4mqBhvKTLDXb0
         8XazGn4CQpyRl/N6rITaffNTZEtBT25UK5J/vf4Ql4o/agmXlIerxxCyw+UZ/hVWdnZc
         4Ud2KZPA4WOMd8th3V3VbeFmzI3GuqucnUFE7xFSzy1lDgsS/7Bu0kML/fHufujBe0j2
         jYKytTwlG/YXAaevfrJt6GS6BPYkJPoEFLsx2XlSGLwAsuI4PF9jOz+Ei1HhhvBWSwD8
         8KV/AbKQkq6Fvl5PSaPFyX7MqcysQmusiS4tMYDC7sRL+FtKaDL0kL2jD3esnyNFp1JQ
         ksKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797648219; x=1798253019;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tc5h64kX7FQBDkZEbK4vI5twiepV9YUWLEgCRxw0Iwo=;
        b=hxfv+F2tk5FJBlk1xqIcJWzldji+1m8vkoEn56rtX+tHoucclZpBvYa1+wIQc0O2nW
         RRp1/lJ1wzuMrIpQVjac8OaxEYI74b8mhSM7ta/XuNk4OFpZdIQk/NsCtb9KxfSL+qLh
         0YUSiQgNoGYSHAMC8frMNb4Vk1yu3c+6IzXcSR1900vZwx3d9y2MEEcMU/Pwat9Y1tju
         CMJIQdB4PWqDE59VErO+LEeuZTNQ9UY6ZWRTfdfwtVPDtIrCof7kIg4/Ebk+ZqsdRD/a
         nY6jVx5A58sZZdGmTdv8UjpcEvMopiHmzC33h39COU7oIcVsg31uRQkFloB6gTOCJfBZ
         6iRQ==
X-Forwarded-Encrypted: i=1; AL+hErFAlTfYggNKVNoXmuDUJ+1n+Sj5fKd4fEJenBNUTCPbARPBnBwc0Tu1D5srpekuNsEma0HXYMs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFb9NKOopHcaxpFu7QjBzJvHag3FC3rWJeYvulIKMaVyorpOwjX
	gl+vvEpajdmn0eVlAQW/VKS3OwXc57vEFkxTZn5k+p8k+W3iG6SENbuX
X-Gm-Gg: AZFdTZcGVOFpr/1J0rd8zxD+guoaqM5D7ll94TIkEOHdxpxLau3XlNNxu9Nt5hGrqMx
	NWnHqzra2rZTfAejdBmDSUYVJAm9sg3J/l1wrXMMugW7O8vUw7lGHVCY3zGsCDcZSTVP281HVp6
	h42WV5bnZYo6bMhL2xILOIOBFSqnGHQeK3SHB3lJegd15mEe9UQuQeTEqjYW5kJg60SvbexLGKW
	IuUHbfeppayiB4dQfGs2jjM7ROIORxtx7JRDBlJMF2X13TB7ry7dDRrjJwI54a93/Ap5qiPWOEZ
	QPVjudhIFQExRjxOt8n1Ew6kOpGkKuM2iNjEzCe8zo4QilKUFPqfPm3WjQgEs1CdMiv8KU9uC4+
	VqchmHJCNYhOJ03QsyW7ugQZFUpctNXaPig5y/zfBI3gL0t+yZbUDuzCOt6pfJwgQ/xDOI9tBSd
	tqgVFMnDikcfRHDt/RH/llYK1mJiiYsX2WFRkoEDtI2+flI6U2vmPKnuj1fgsc22J0rl6yHqF91
	THhsQWsGxuFEs3pG2IINID2N6z0jMktLpmdsNM32TeIGibuQZXHVrOnC+ptqYlg3FZP1Ai0C20y
	pEV6x5TO2vT+SyHKCXuT/0o/kzfgkZ8b3jfWd9f0VsYgD7+RIMlGLjiO6quOB8AY5gTx00uKKw7
	uyK1bM9Psxp3isw==
X-Received: by 2002:a17:90b:1d09:b0:3b4:ac3:8af2 with SMTP id 98e67ed59e1d1-3b9b405b58amr363124a91.27.1797648219007;
        Fri, 18 Dec 2026 18:43:39 -0800 (PST)
Received: from dell.vpn.host.chaitin.net (n058152046078.netvigator.com. [58.152.46.78])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246264330sm152366b3a.32.2026.12.18.18.43.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:43:38 -0800 (PST)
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
Subject: [PATCH net v2] igc: move MSI fallback into __igc_open() and clear tx_buffer_info
Date: Sat, 19 Dec 2026 10:43:31 +0800
Message-ID: <20261219024331.2242918-1-0xbeac@gmail.com>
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

When igc_request_msix() fails in igc_request_irq(), the driver frees the
Tx and Rx rings, falls back to MSI interrupts, and calls
igc_setup_all_tx_resources() and igc_setup_all_rx_resources() without
checking their return values. If ring reallocation fails (for example,
dma_alloc_coherent() returns NULL), igc_setup_tx_resources() also leaves
tx_ring->tx_buffer_info dangling after vfree(), and __igc_open() proceeds
or unwinds into err_req_irq, freeing the rings again and causing a
double vfree(), NULL pointer dereference, and vmalloc out-of-bounds
write in igc_clean_tx_ring():

  BUG: KASAN: vmalloc-out-of-bounds in igc_clean_tx_ring
  Call Trace:
   __asan_memset
   igc_clean_tx_ring
   igc_free_tx_resources

Move the MSI-X to MSI fallback from igc_request_irq() into __igc_open()
so ring allocation and teardown remain in the same function and reuse its
existing unwind paths, and clear tx_ring->tx_buffer_info after vfree()
in igc_setup_tx_resources() to match igc_setup_rx_resources().

Fixes: 13b5b7fd6a4a ("igc: Add support for Tx/Rx rings")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v2:
- Move MSI-X to MSI fallback from igc_request_irq() into __igc_open() and
  drop the extra NULL checks in igc_free_tx_resources() and
  igc_free_rx_resources(), per Tony Nguyen's review.
- Keep clearing tx_ring->tx_buffer_info on error in
  igc_setup_tx_resources().
- Testing: compile-tested with W=1 (0 warnings, 0 errors) and verified in an
  x86_64 KASAN QEMU guest via fault injection on
  igc_setup_{tx,rx}_resources() plus normal setup/free round-trips (10/10
  iterations clean; no physical I225/I226 hardware available).
- v1: https://lore.kernel.org/netdev/20261206031215.2280320-1-0xbeac@gmail.com/
 drivers/net/ethernet/intel/igc/igc_main.c | 47 +++++++++++++++--------
 1 file changed, 30 insertions(+), 17 deletions(-)

diff --git a/drivers/net/ethernet/intel/igc/igc_main.c b/drivers/net/ethernet/intel/igc/igc_main.c
index 1fb5f3c..2dffc61 100644
--- a/drivers/net/ethernet/intel/igc/igc_main.c
+++ b/drivers/net/ethernet/intel/igc/igc_main.c
@@ -384,6 +384,7 @@ int igc_setup_tx_resources(struct igc_ring *tx_ring)
 
 err:
 	vfree(tx_ring->tx_buffer_info);
+	tx_ring->tx_buffer_info = NULL;
 	netdev_err(ndev, "Unable to allocate memory for Tx descriptor ring\n");
 	return -ENOMEM;
 }
@@ -6138,22 +6139,8 @@ static int igc_request_irq(struct igc_adapter *adapter)
 	struct pci_dev *pdev = adapter->pdev;
 	int err = 0;
 
-	if (adapter->flags & IGC_FLAG_HAS_MSIX) {
-		err = igc_request_msix(adapter);
-		if (!err)
-			goto request_done;
-		/* fall back to MSI */
-		igc_free_all_tx_resources(adapter);
-		igc_free_all_rx_resources(adapter);
-
-		igc_clear_interrupt_scheme(adapter);
-		err = igc_init_interrupt_scheme(adapter, false);
-		if (err)
-			goto request_done;
-		igc_setup_all_tx_resources(adapter);
-		igc_setup_all_rx_resources(adapter);
-		igc_configure(adapter);
-	}
+	if (adapter->flags & IGC_FLAG_HAS_MSIX)
+		return igc_request_msix(adapter);
 
 	igc_assign_vector(adapter->q_vector[0], 0);
 
@@ -6227,6 +6214,28 @@ static int __igc_open(struct net_device *netdev, bool resuming)
 	igc_configure(adapter);
 
 	err = igc_request_irq(adapter);
+	if (err && (adapter->flags & IGC_FLAG_HAS_MSIX)) {
+		/* fall back to MSI */
+		igc_free_all_rx_resources(adapter);
+		igc_free_all_tx_resources(adapter);
+
+		igc_clear_interrupt_scheme(adapter);
+		err = igc_init_interrupt_scheme(adapter, false);
+		if (err)
+			goto err_hw_ctrl;
+
+		err = igc_setup_all_tx_resources(adapter);
+		if (err)
+			goto err_hw_ctrl;
+
+		err = igc_setup_all_rx_resources(adapter);
+		if (err)
+			goto err_setup_rx_fallback;
+
+		igc_configure(adapter);
+
+		err = igc_request_irq(adapter);
+	}
 	if (err)
 		goto err_req_irq;
 
@@ -6254,9 +6263,13 @@ static int __igc_open(struct net_device *netdev, bool resuming)
 	return IGC_SUCCESS;
 
 err_req_irq:
+	igc_free_all_rx_resources(adapter);
+err_setup_rx_fallback:
+	igc_free_all_tx_resources(adapter);
+err_hw_ctrl:
 	igc_release_hw_control(adapter);
 	igc_power_down_phy_copper_base(&adapter->hw);
-	igc_free_all_rx_resources(adapter);
+	goto err_setup_tx;
 err_setup_rx:
 	igc_free_all_tx_resources(adapter);
 err_setup_tx:
-- 
2.53.0

