Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873987;
	b=PPhvG2uoTDliAqgUzGBFU06Fk8llgeEAM2ReEj7reLvOJrzeV3bsLpoGXX2SEUopgHGm
	 sHZnOiQbMkUkTPDPU3bZt4HYo6o/pMlgRyNQo7mmBr2D9FkHX9IA/BeOYdlIdIKedZXSe
	 T0ck2SDMhzemmEI6ZUBxBZkaV7B5yMjBi6NMvHBaJatDv9iW12MACx4yL1BJoqMabGJ5i
	 h9+uTLog09QPgHuQ7NAMCvHuZSwuqBuVUaI52cmgVtCvum8T5OOpqsHrzM7Fervx47I1k
	 ehbpJ7yZIqCa9D4oZqBo/47o7m7L70NpaXa/g0SM30gXQSpzndm4ClwXdeWu0821wQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873987;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=rwUfEFMWrHhF3EZmrOZ1XeT9Qc3foiWr/niZvL8PMRw=;
	b=ICiH+4i38ZLY4/bE9FTx3J8bt8cFFX0wPzXQ84L72ecbxpn4/eON7OzxHBJrdJp/xfLu
	 KSnKfht5cq1zeSKWfTPtO4Z2xDke24gHnbJD2gB7iTAzxAjEf/h3VaTzQGl1+1Pdw9sz4
	 LJztoIHoXvMCkjU4b4QOmFLD3ylwa9smrPr0/TJlE2jRNIQT7md7okmdO/DG59zSmqj6G
	 JiU+zmo5gHtngW0euaX0lvwIumqHfnTXYqjpuVg/fXIC52An3KhypJQEy9u1moPRM7aJT
	 Ae4vIZGqVUF6O9dFD0TWrv2z1B4+fcZMbRTa0fSJ1YGTHQJXypBnPML3+2HxptHeRRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=W7qGcEQO;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9412E606AF21
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 17:26:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9412E606AF21
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=W7qGcEQO
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3bb7f66702fso611411a91.2
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:26:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797873986; x=1798478786;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rwUfEFMWrHhF3EZmrOZ1XeT9Qc3foiWr/niZvL8PMRw=;
        b=K5HwHYhb6nWYuxU69SFc8LLUBLlWeWGmyv+XQ0z4ncxVHTpWzoErbI4WFjoCzLrPt2
         sESc3Dp0iz1ltSFquLhZCP9FMSsEnFjUNwEA2ojiYhEF/G65/Coml2b16f9i9W20d+4f
         LpRHLWy7yNNrhCRDQSbryEsdGMw21WtbdLFwV8bxpOFWN0+CBYKMDrw1xZm8FAhS1YUc
         BUap0uc5M7vcegyf9ZilmCU4z/B+a6kYSSbcPNwLpecWFirOJHAoA/vTnanyVm0p8f2W
         HSQtU9sNz110w35FYOZT7dYiGIhZU1y1NUI3DJ6LlwBaxvUwp+2/U8poz5aqgOtwNyYg
         sUtQ==
X-Forwarded-Encrypted: i=1; AL+hErHWvSghHSXInTLNqW4M0FYWl9W+sdnP3dQ7AeATtq54ZxLOp9J1kS2GUikcAuiMRWepFdSO+lk=@vger.kernel.org
X-Gm-Message-State: AB4q+uED9DIHC3KNb2XpjPR2CzpM8ss3wkp5JnIrbVEJvPLMwGOfINBH
	yYkk8F462mfnzzvR1LRCxs7ZIF+or3HUEf0Ppq/QzLPVhTMhx9k3c/fIhb2gBdRzvr3Ptj9bRjr
	K6e/6K0+GtbCvEzn8dku3PfcYNYqqT22UlvTQr3ANOK/QEmgmPk8jQtHQO2foq9fQbJtXTAPI1O
	yj6NAPPDeHVGihBQ0VE+TvH/O9LCCdtaQntZc0O9Ek+GdwQzuLy7IWTkvHz2j9vx0cVUFnJntQ4
	+FNAKIbwMFHVg==
X-Gm-Gg: AZFdTZdiBH0OVyJS5vzyo82CDMTm39RfJJ4G4EYalxLZ1AE4SjPJm9hHiFyHVeZqun+
	RxKF2+W3LeMMB6yKh9joqflpaTAUPOTFNU28RYOCf2sS094iTFLMgygxA0kLVu3irssaQ1s696x
	IxtaCfBexfNi/ALk9rb09UsjMVmvRxDPPHLA3Q2+44REAdAerJL2h8wVVNQBLqjAXj4TkQXCHtv
	LW24TU5u0rH+wmjAiTd0KR5qwI3qNsFv6GOaS/6dd/niKoxgMa8lJsM13QUdEvZOEJ4aOqMbrhW
	cEC27xCH2pkUEBBRoP1Yoh9GWCeyfns4qgfS6wSUq60pO1fhlR4woN/uOeTtCFiBnkvaxPrIO5Z
	00aHq0xWY4M18sHPmx9mD3aT3uunNvuWLbeNDUqVTtI4ihGZD0r0FQKYlYRiPSZFRq450sSG1DO
	NogF/EWiptefWz1+JGW1Kr8BdJ8RNp7Hz9bJMb9gMNuLlsxIiaqsw=
X-Received: by 2002:a17:90b:3c45:b0:3b5:7edc:2f7b with SMTP id 98e67ed59e1d1-3b9b3c1c9e0mr5792810a91.45.1797873986017;
        Mon, 21 Dec 2026 09:26:26 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bb79f28b78sm1299603a91.2.2026.12.21.09.26.25
        for <stable@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 09:26:26 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1c04a487203so8456800c88.1
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:26:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797873984; x=1798478784; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rwUfEFMWrHhF3EZmrOZ1XeT9Qc3foiWr/niZvL8PMRw=;
        b=W7qGcEQOUkZmxlHDjqbOI+xkL2s7rw9f9AiU+KlJWyDaJ5coLB4lPoMjKsfhz3mQGT
         nCDTo/h92L/nZ/zr/gNcG11YbR76KduaXvWn+LO9897jyeIJRJAmxf/fiw8XxfPdHSWv
         KJJ18PUzdf5wfa+x4Pj+VyBoofWgTTl630oDc=
X-Forwarded-Encrypted: i=1; AL+hErGyGeM1/qBeb0VymHPznB4GFWPL4K7GQMwP2ISg1tYWUSgScxApFbMN1U7ZX/f7I9Zlb2fFogk=@vger.kernel.org
X-Received: by 2002:a05:7022:b054:10b0:1b5:d170:5ac2 with SMTP id a92af1059eb24-1c14f183ademr8664729c88.15.1797873983890;
        Mon, 21 Dec 2026 09:26:23 -0800 (PST)
X-Received: by 2002:a05:7022:b054:10b0:1b5:d170:5ac2 with SMTP id a92af1059eb24-1c14f183ademr8664687c88.15.1797873983208;
        Mon, 21 Dec 2026 09:26:23 -0800 (PST)
Received: from dhcp-10-123-20-109.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm15997222c88.2.2026.12.21.09.26.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:26:22 -0800 (PST)
From: Sweeti Vandure <sweeti.vandure@broadcom.com>
To: linux-scsi@vger.kernel.org,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Shivasharan S <shivasharan.srikanteshwara@broadcom.com>,
	Chandrakanth patil <chandrakanth.patil@broadcom.com>,
	Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>,
	stable@vger.kernel.org
Subject: [PATCH 03/12] scsi: megaraid_sas: free IOCTL SGE buffers using the saved DMA handle
Date: Tue, 22 Dec 2026 07:04:51 +0530
Message-ID: <20261222013500.1464892-4-sweeti.vandure@broadcom.com>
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

The IOCTL SGE buffers are freed using the length and DMA address read
back from the command frame, which firmware can still write to at that
point, so a mismatched free is possible.

Save the DMA handle when the buffer is allocated and use that to free
it instead.

Fixes: c4a3e0a529ab ("[SCSI] MegaRAID SAS RAID: new driver")
Cc: stable@vger.kernel.org
Signed-off-by: Sweeti Vandure <sweeti.vandure@broadcom.com>
---
 drivers/scsi/megaraid/megaraid_sas_base.c | 27 ++++++++++++++---------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/drivers/scsi/megaraid/megaraid_sas_base.c b/drivers/scsi/megaraid/megaraid_sas_base.c
index ed5c58d33e05..78428929db23 100644
--- a/drivers/scsi/megaraid/megaraid_sas_base.c
+++ b/drivers/scsi/megaraid/megaraid_sas_base.c
@@ -8275,6 +8275,7 @@ megasas_mgmt_fw_ioctl(struct megasas_instance *instance,
 	struct megasas_sge32 *kern_sge32 = NULL;
 	struct megasas_cmd *cmd;
 	void *kbuff_arr[MAX_IOCTL_SGE];
+	dma_addr_t buf_handle_arr[MAX_IOCTL_SGE];
 	dma_addr_t buf_handle = 0;
 	int error = 0, i;
 	void *sense = NULL;
@@ -8285,6 +8286,7 @@ megasas_mgmt_fw_ioctl(struct megasas_instance *instance,
 	u32 sge_sz, sge_bytes;
 
 	memset(kbuff_arr, 0, sizeof(kbuff_arr));
+	memset(buf_handle_arr, 0, sizeof(buf_handle_arr));
 
 	if (ioc->sge_count > MAX_IOCTL_SGE) {
 		dev_printk(KERN_DEBUG, &instance->pdev->dev, "SGE count [%d] >  max limit [%d]\n",
@@ -8398,6 +8400,7 @@ megasas_mgmt_fw_ioctl(struct megasas_instance *instance,
 			error = -ENOMEM;
 			goto out;
 		}
+		buf_handle_arr[i] = buf_handle;
 
 		/*
 		 * We don't change the dma_coherent_mask, so
@@ -8520,16 +8523,20 @@ megasas_mgmt_fw_ioctl(struct megasas_instance *instance,
 
 	for (i = 0; i < ioc->sge_count; i++) {
 		if (kbuff_arr[i]) {
-			if (instance->consistent_mask_64bit)
-				dma_free_coherent(&instance->pdev->dev,
-					le32_to_cpu(kern_sge64[i].length),
-					kbuff_arr[i],
-					le64_to_cpu(kern_sge64[i].phys_addr));
-			else
-				dma_free_coherent(&instance->pdev->dev,
-					le32_to_cpu(kern_sge32[i].length),
-					kbuff_arr[i],
-					le32_to_cpu(kern_sge32[i].phys_addr));
+			/*
+			 * Free using the size/handle this function itself
+			 * requested from dma_alloc_coherent(), not by
+			 * re-reading kern_sge{32,64}[i] out of cmd->frame.
+			 * cmd->frame is device-writable DMA-coherent memory;
+			 * firmware may have altered the length/phys_addr
+			 * fields by completion time, and dma_free_coherent()
+			 * must be called with the exact (size, dma_handle)
+			 * pair returned by the matching dma_alloc_coherent().
+			 */
+			dma_free_coherent(&instance->pdev->dev,
+					  ioc->sgl[i].iov_len,
+					  kbuff_arr[i],
+					  buf_handle_arr[i]);
 			kbuff_arr[i] = NULL;
 		}
 	}
