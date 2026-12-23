Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020745;
	b=AH7WWOKueDf9+Svs4FMxJa5CRXiCO/8ZSCVwYD/Q497m15OW//xYvT4OfxHxaYYxyMZi
	 l+esoqJVmg+DUpm8ZbAgrUk17P69TJY1dVwHt94NGY6sPBekvfHqFAb89edwD3og5OtEC
	 m/WOoyEHfZF+zWCW8KCFyrspuORWOOxc/LVJcDU/M4DD6L+Dq1pLgbRKyAPbmzPhJGmDd
	 9T6lVNNMkD11l09VJC6TelAp5f6wa0HzqL2A2exQL7PdBx5XKS6f0yqRX3Ep0ohO2ei1e
	 0k188KIVR1o1m/BmTHEXGv7f7c0Wu5qrYhTuadbUSq8ypCRSV5dNYsAptkmciQZ4FYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020745;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=+5LfaIJ8uB38doAtTsrPOtoNOaEFrhy2+4D5jF8YDow=;
	b=u1ujFpf8wDpMOI5ELLdmPpYmCJ1AYbWlPUujRT6wymp5hXszD8H/TM0hk51O4TjpSfBQ
	 sWf8tBWv4Ky/VyQIKqMpZKWaUhu0y0rvDAj6aUIhS0hjpOEEKbyGj+AFI4V2KnWmopHy8
	 uEZiNKi45oarPeA5b1cBcPO1iADWfyRnEOhtMTCFR3LsV508C9RT41qlUrIWFQ0Jn/1UQ
	 nY27dldPEFKZh0lxOrPHyBRLYXOx+oxgd5XZVGyNTM6AXGOdhgEuQNhN6CYYqcKUJH0S4
	 UgztiZxXrFu5EPHTRqejdmTVnjS8jk8x4Q9VfKvrSAZsdc/j3LnsvrOqd7ywsjiBqYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Xp8yS3Zv;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD79C606A333
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 10:12:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD79C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Xp8yS3Zv
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3bbf590f4fdso66626a91.1
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 02:12:23 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798020743; x=1798625543;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+5LfaIJ8uB38doAtTsrPOtoNOaEFrhy2+4D5jF8YDow=;
        b=tDBG2znP5glWWJEheWrGkdTn39OaisePmhrl+Y4MtVRljv79ic/aAhK2UAIZ3dpST3
         RP3xTl3RujgQ8MIjengAQMnfk4ZxE1SNl+mfLsm7yi5bhBzizzJk65h0j7Kb2u5stuYE
         ZHAREtJez8gke2ScpEeAiGY2bOVhPU57Ld0qjsrT24+uHlqd/JscV8HEgNE9PLzJ2OBT
         FQbJ6NRJ9vmEXCxO2+tEYW6OEJhvwOteU85z8u4l6SexcKtMvXmYKdoxcfl7qbgNd5G1
         ZcG4f4kZANW1CIPHZeIzfMHn07xe4jOGJau49qTGto8FPaXfXiDnV/9lYdRipADXothP
         z3sw==
X-Forwarded-Encrypted: i=1; AL+hErE9bQ2xddoNj6Xyc2Mubr3DsTV6TAJAu+bygcefchiTVxjDP6Sa7w+c7mVYQTfjNP5elSbG8xU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbkKGfXTyBJheHtlS20X2TZu1BbZ1o4E/N9ZlRhX7lf0AK4yk7
	o88rn+ik/ofgknb3wBqKoPsBGthyBDrbdBLnPaAXkvuLlbHAI84isZ9jVRTEsJik9DXLUdGcUQg
	OuDkF3PtLJ3EWzi96MxSRN8OSopvk5hkIZ222wugiqscdHfkFaffcRoLs1rwYBcEdEWWkOiQlWH
	5U08KHwN2vrA5+CixPbb5hazm58injlA4hJ38h/bZI9OM+MGlGllVvwHRJ1Sja/9XsOdJkNAISm
	zFnpqFccZZyfQ==
X-Gm-Gg: AZFdTZefdmj5UlK7cWiJ5TFYhmzepxfgpFcmvEw8EuEkn7BkMQfB2dG7a4ze5DGgJ9K
	qlHzqKw/bj9fojqyNMzzRvaEAYEgdEnTWwS+pHekRWqKLivjUkcQBMGb0OtRsh+6hzic6T+BsVc
	JVklcV7HAxxdyoaKJ1XDnlbtnPRoxqYWEOIvRt/89v1dGb6Mlpy6TZDD9StVY5DPSxSZV26PTuB
	b4uocQ3EQ9vyCHEMUgSVx73PWTiK/A8pmdjRFMhdg88nCriUSXfHGep4KYcLaZbSJaJ4ZhT5izV
	skplm2L0+AkygOJvZSJ21zdGZir+BfrEJ8QWbmOZ3OI0JifE471S6XtEWfbVbWCZG/CzZ+u7DEi
	T8SvXrwT/0SX2NdGChD+2RpBAOcLBaeYHpViVvX6zBJTM/Q26qdHRk8e0gnZNTQS2Yn2WAU75NS
	0La7iYxScr+AUwsQDR5Qcuhz5WZ6q0ZsbIq5HCjJLTgM3oy3fjqzs=
X-Received: by 2002:a17:90b:1a8d:b0:3bb:721d:d69e with SMTP id 98e67ed59e1d1-3bbbb7e0191mr3840444a91.45.1798020743232;
        Wed, 23 Dec 2026 02:12:23 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id d2e1a72fcca58-8f24625870fsm291537b3a.3.2026.12.23.02.12.22
        for <stable@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 23 Dec 2026 02:12:23 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f77ed2aefcso14445525ad.0
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 02:12:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798020741; x=1798625541; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+5LfaIJ8uB38doAtTsrPOtoNOaEFrhy2+4D5jF8YDow=;
        b=Xp8yS3Zvq67i56LKOjrB2VHcpZUkFnQVDnvc5M/U+d4mkImO4Ftb3gPcUy4uaFxCt/
         9pun6YOKt3ncqMisk8CwdVclPE/UKEfvHjyuZK2oU9m3whCpgjdszfYhwsc84X5xMQFl
         Q3vxpjn2oGI7nvly3k9w4jj5BEmF92HqVR5Qg=
X-Forwarded-Encrypted: i=1; AL+hErE/He+iES+ADihCY+dOlFjGz1L2xGlCVtqq6BZM1yoT5hz7bmFxUNNxIttYBBAMNlEdHWyg8dw=@vger.kernel.org
X-Received: by 2002:a17:902:cec8:b0:2e2:d834:a40f with SMTP id d9443c01a7336-2f771d43c5emr44191245ad.9.1798020740939;
        Wed, 23 Dec 2026 02:12:20 -0800 (PST)
X-Received: by 2002:a17:902:cec8:b0:2e2:d834:a40f with SMTP id d9443c01a7336-2f771d43c5emr44191055ad.9.1798020740500;
        Wed, 23 Dec 2026 02:12:20 -0800 (PST)
Received: from dhcp-10-123-20-109.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f789e4669dsm18166995ad.32.2026.12.23.02.12.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 02:12:20 -0800 (PST)
From: Sweeti Vandure <sweeti.vandure@broadcom.com>
To: linux-scsi@vger.kernel.org,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Shivasharan S <shivasharan.srikanteshwara@broadcom.com>,
	Chandrakanth patil <chandrakanth.patil@broadcom.com>,
	Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 03/12] scsi: megaraid_sas: free IOCTL SGE buffers using the saved DMA handle
Date: Wed, 23 Dec 2026 23:52:07 +0530
Message-ID: <20261223182216.16251-4-sweeti.vandure@broadcom.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261223182216.16251-1-sweeti.vandure@broadcom.com>
References: <20261223182216.16251-1-sweeti.vandure@broadcom.com>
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
index 5b4671403500..b88ee4daef48 100644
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
@@ -8401,6 +8403,7 @@ megasas_mgmt_fw_ioctl(struct megasas_instance *instance,
 			error = -ENOMEM;
 			goto out;
 		}
+		buf_handle_arr[i] = buf_handle;
 
 		/*
 		 * We don't change the dma_coherent_mask, so
@@ -8523,16 +8526,20 @@ megasas_mgmt_fw_ioctl(struct megasas_instance *instance,
 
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
-- 
2.52.1

