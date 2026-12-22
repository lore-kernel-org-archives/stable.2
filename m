Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874013;
	b=un8fe5pIRmPFbk6IK43keol82IelVPykwIQuQZEEW7d3ll8aAqd0l5DSoM7cbGOguumv
	 mpZ97A7iOA484d9HxYgp8tvbail+fwcGjcYqB5Zz9s/9UKgzbi936lNziDlorxrGEbcdH
	 7npXEixeY8lknACfK1ICAc58R36wPO8fl5027opBXcEO/Gr2VxDlHYUCztgLVyY6XhLtO
	 lHL1610sP9+Di7Hk6oCMK8KJfGCJfcg7rQI6SEBsrPNk0g+jcme5e9b7nZPG5IdMbaoMC
	 i5nRPQYsD+5rPLnlmEbVIDNeRz1EjZBv00NjJ2pQtFO+dgmOd68yQdBPFf9Thg7wdAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874013;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=8/bxVpJXHpzOlKAcq4LmqAMiwdh1IRfThN77iszeTA8=;
	b=pwgzOD1ytjZN0ZSQ3p4iGpeQuX4WExUlpzFB/3UaexKmxffl2j2CmWImy58jAmaVNkx0
	 nhBPnXGH/0ZdGkrbZ6Ubfpgy547jVzTiSFnJZVDqeMZkXpcmBbS983fconzK8Bc/U4Rdr
	 z+SqgjYtrRFTHqhqq5KlDXiK5QDGnrfzC6H6P9vMCvqGuj6YLedxZ0j9Etmd4So9ycwDt
	 fCdePG7AprsieA89N5nLR/wGHgBwdykKOfqt1hHsF6aQ+b6m8v/LWe2zrmMhT7PBYfgEe
	 BiJH3D+Sy1WqP0ugYryIU94J6YuSSBO61kFhd6b0s+B2nmQfrr2aBvtNsgLfF1Q37Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=AVBaKNkN;
	arc=none smtp.remote-ip=74.125.82.226
Received: from mail-dy1-f226.google.com (mail-dy1-f226.google.com [74.125.82.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA40D608DA99
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 17:26:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA40D608DA99
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=AVBaKNkN
Received: by mail-dy1-f226.google.com with SMTP id 5a478bee46e88-38ab8092b33so2230540eec.1
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:26:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797874011; x=1798478811;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8/bxVpJXHpzOlKAcq4LmqAMiwdh1IRfThN77iszeTA8=;
        b=rR7G1cnnMixcfMNoheF9osLUXjnPQYTt3CqJv6QIYcem+sjllN+eAmvoFTy0KlzsPx
         pK5vJpdg5zX9AJfcQy5JFTXFGB3UL1TY8yyiyWRLI3SAI4btzxuRohaw6j6Z64OZVNBX
         rPgaQrn7bVUJviaFZBHq/Il9KUUpaq6gzVml0zOSWoT57qfXedYemDdVdNGZPonsVZep
         ZM8kVUla3iRwqT8jzy5X5Myty77i32lcGV52Rik9QYKvM4Dpuunig5evZc/H/Lc6WrU2
         zwZ8qu1BVkbWdxQQfUCvFeNU4pqTfcPCZi11Rgd2xAzCLcxQVn5kgkT0o9H4J/N8gsp4
         CptA==
X-Forwarded-Encrypted: i=1; AL+hErFdUXXDn9n9GzzYoANo9eP8P1ltDfpYDkgTz6i+0FEpGX1lR2TXywbpNTXVrZrAB0qU8Y4uYYI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGh1jbOIxl2abBvRbcw5ralMORmADh4xIlI0YuwHih09sCiMNMa
	uE3xRhGkeMiIVV4NPz5yHu34DQFHsrYM7hZLtzVihZF80MkcXZzyFeFr6aCjhUh0gV8sy6/kWJI
	LPYDnE8VS/uVIzC+wXf9sWK3zFR3721rY4oEXJpQxCaxrQIbXxGd/W3yVO3hDJlQqMSWALN0o4o
	S48NICriAYhN4NWf/MOw5R6hc67klpzsdVy3JRgrVYLZ9JhEBcQt2x1aWFRt3gQs0rcXv5gawTm
	KVjER3RPGK+hQ==
X-Gm-Gg: AZFdTZfm9YpjJR8jaZmnl6jrlQXbSjo70Qqw30YhLxNcGbv1eU0hi9GfsJI+ybdvdV+
	ncLPMr6ZzVKDSFSiOWro7jPHD+RkMPXNON4xpx6IoKzRrBBVr7Wsb9XlLVYKMPnnw3zGfCoIIWw
	uD9sXyLOCYlo/S0ZWpef/DNcBEpWthbb7Inpcu6CZlgXRGGdPO991r7o+XSSvLB4h4sQ3E9X8yA
	E9afGClzKLtpHFzzO/n7Gbc62rHmHrJaXue3ZA56MxDSrUUfkTvUApVaZBkiNrXQMLl86XKBSA0
	p/YFFA3WODA1uRieD0eBV7A8QQKwFlqNGlsqRJDQkDlPNZht3QWt9c6/pKsHyy9jKgF6c80kAWO
	WDPtGYWFdVTzniUO8YZHv8oNmRoXZd+nUXGztz8UylVHaURO/RJ8Hpv3jDi2PfrbnN+rCk2YqiW
	5nhim0LY802F9dmX5pNNiLHH2ovXiFfkNmmbYhAFMKHFFmdOdlxA0=
X-Received: by 2002:a05:7300:3249:b0:387:4916:5f2c with SMTP id 5a478bee46e88-38a9cff9f13mr11175495eec.31.1797874010765;
        Mon, 21 Dec 2026 09:26:50 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38a9a101069sm379447eec.9.2026.12.21.09.26.50
        for <stable@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 09:26:50 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-383ec96a7deso7580682eec.1
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:26:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797874009; x=1798478809; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8/bxVpJXHpzOlKAcq4LmqAMiwdh1IRfThN77iszeTA8=;
        b=AVBaKNkNNRC3W9g7/+1YaauZW+gA7b4x0gvaODRs1D7tBNX+aFmWcajfFJpC6R7rmQ
         hOgpXwW1Y3UOr+M2bjnT9sis6E5mnaCaQ1WKoRVGRDDEGQKAbSIdnJYSFrNm/+IVPpu5
         QjJTfm01vxq5HLfg+JJ8oQPmZw71sda7K+0Rs=
X-Forwarded-Encrypted: i=1; AL+hErGFC/R8uBP0HwavWO0y6uIL5d4UaAwUdCL5guwfV9nzSkiabxfjAqi4eJGhpfRA0N7YpySHtZ4=@vger.kernel.org
X-Received: by 2002:a05:7023:e61:20b0:179:a1d0:be39 with SMTP id a92af1059eb24-1c1c3fba0abmr6524866c88.29.1797874008994;
        Mon, 21 Dec 2026 09:26:48 -0800 (PST)
X-Received: by 2002:a05:7023:e61:20b0:179:a1d0:be39 with SMTP id a92af1059eb24-1c1c3fba0abmr6524805c88.29.1797874008311;
        Mon, 21 Dec 2026 09:26:48 -0800 (PST)
Received: from dhcp-10-123-20-109.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm15997222c88.2.2026.12.21.09.26.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:26:47 -0800 (PST)
From: Sweeti Vandure <sweeti.vandure@broadcom.com>
To: linux-scsi@vger.kernel.org,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Shivasharan S <shivasharan.srikanteshwara@broadcom.com>,
	Chandrakanth patil <chandrakanth.patil@broadcom.com>,
	Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>,
	stable@vger.kernel.org
Subject: [PATCH 08/12] scsi: megaraid_sas: fix debugfs/DMA-teardown ordering use-after-free in detach
Date: Tue, 22 Dec 2026 07:04:56 +0530
Message-ID: <20261222013500.1464892-9-sweeti.vandure@broadcom.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261222013500.1464892-1-sweeti.vandure@broadcom.com>
References: <20261222013500.1464892-1-sweeti.vandure@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

The debugfs raidmap file is removed after the memory it exposes is
freed, so a concurrent read in that window can access freed memory.

Remove the debugfs file before freeing that memory.

Fixes: ba53572bf02d ("scsi: megaraid_sas: Export RAID map through debugfs")
Cc: stable@vger.kernel.org
Signed-off-by: Sweeti Vandure <sweeti.vandure@broadcom.com>
---
 drivers/scsi/megaraid/megaraid_sas_base.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/scsi/megaraid/megaraid_sas_base.c b/drivers/scsi/megaraid/megaraid_sas_base.c
index ffc7933ba65e..aed9f5446544 100644
--- a/drivers/scsi/megaraid/megaraid_sas_base.c
+++ b/drivers/scsi/megaraid/megaraid_sas_base.c
@@ -8071,6 +8071,19 @@ static void megasas_detach_one(struct pci_dev *pdev)
 	if (instance->msix_vectors)
 		pci_free_irq_vectors(instance->pdev);
 
+	/*
+	 * Tear down debugfs before freeing the DMA/driver memory it
+	 * exposes. megasas_debugfs_raidmap_open() stashes a raw pointer to
+	 * fusion->ld_drv_map[] in file->private_data; freeing that memory
+	 * first (further down, via the ld_drv_map/ld_map loop and
+	 * megasas_free_ctrl_mem()) while the debugfs file can still be
+	 * opened or is already open lets a concurrent read() on
+	 * raidmap_dump race a use-after-free. debugfs_remove_recursive()
+	 * blocks until in-progress fops on the file return, so removing it
+	 * first closes that window.
+	 */
+	megasas_destroy_debugfs(instance);
+
 	if (instance->adapter_type >= VENTURA_SERIES) {
 		for (i = 0; i < MAX_LOGICAL_DRIVES_EXT; ++i)
 			kfree(fusion->stream_detect_by_ld[i]);
@@ -8129,8 +8142,6 @@ static void megasas_detach_one(struct pci_dev *pdev)
 
 	megasas_free_ctrl_mem(instance);
 
-	megasas_destroy_debugfs(instance);
-
 	scsi_host_put(host);
 
 	pci_disable_device(pdev);
