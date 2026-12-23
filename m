Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020739;
	b=Adq+uWxIeCq01Fe//1eYF8CPScaBMmdol9qluksLcD95Ny/QMYx9dl1LGhOcfptvQVlb
	 VziUlPGv2hxA2YuW/vqbW2WlG1ckIO44HU3HK5GEiLeBnoOkJVNYoEY9zKM7y9EiqXmX5
	 DPLXEYjfgCoVnWOl2cF8EbfKF5LQaqbdH2V3wzWAVu3XFJrIAXGn2Y6SerhCqvQ4pZjuR
	 3jZaWqopiMhWpD8GBB/SL1rzN6EqXDDTvqZfREoACYzTEcX8NISqcxBODVcGvdff0jRW7
	 NqRM61YDgp2/NAHuMG1NdF0VmINfF6R10TXfi1fGfB59dibFgLi9JBSdJT7MpcEbzaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020739;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=9WE2UG/CnzbDoO60EjBnXsfzjMW0jJhNwViEDROil+M=;
	b=AqOLhYt4esk0k37yz4gjPGHoGM/axqxzbsE5QlI/MGyLPC2WHTQPn2aP54Xenw65LBlI
	 V2irPpE8QLLvncaPR93mv3r9UEEtSqQG6QRiBlSl6CkTxHZjBXC6Ces2VoXYdFbO2olQa
	 Q6FMKU3iEVWNOaB1vbBVDD4ElPuHlwZcc2ESHCHL1RCGu79S3J9i4hNTVzf1TgaF7dDMU
	 +iG3Bdb9wf35XfS9s9WuNF682gbI1HgPdRQ0WJ6QAnKNdnniKUG6bXGpvdMQQstfbuCMh
	 OLVqQbCVviwFtBRoTlNilszBBjmeHlD6m7Ukt6EnX50GGXcjRANOjV3gNUCVseoGySQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Dp+GC2ot;
	arc=none smtp.remote-ip=74.125.224.98
Received: from mail-yx1-f98.google.com (mail-yx1-f98.google.com [74.125.224.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4B63606A333
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 10:12:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4B63606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Dp+GC2ot
Received: by mail-yx1-f98.google.com with SMTP id 956f58d0204a3-681fb6eadedso1304248d50.2
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 02:12:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798020738; x=1798625538;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9WE2UG/CnzbDoO60EjBnXsfzjMW0jJhNwViEDROil+M=;
        b=G5eI9MGREmEeZX2JA4SF+VtbJBby8zAD1fJWiEFHqJt6ozHpW08iKGGusIbeCxVMMI
         p1WKMFKEv2inV0mHsH7avJ7i4cPgp7BDZH1en183XGcGF2/haC3Yb8mgBR9x7M1hCife
         vw3oUBIp5iSsPkiS5Bf2W0aDfW2tlf9V41HOq/+LNSfoH7xsbaYf1UQAe/AS5l+Rq64k
         VG+L77cbOqXGf2AZuOQGWoD0uJCv7CxD1knoDjczAvhFykkyk0w/8ZzLLWDbp8ZAzG2h
         QE2ozTfh4ivPFpp6HmD1CbhN2v6qB8xwPcnjicb+y8QvxRfZAJXsUT0jBMq2UKsjIRJi
         M/Fw==
X-Forwarded-Encrypted: i=1; AL+hErGBW8WtojJIfwp05W3Tqd9yF7SlTN6QQVp7hq/y4uejXRq+Bnd396E/rKeXf0DZ/HpQcvXNsVg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDYL9aJTw63ZecOY71ukkLprCjgE77zYwItYt9JjuAWA0lqHUQ
	lmgSERk+AM1wHpby1imd/oEc14Ikq4lxBCrkDkwwK6kdpesWFeaVRY3QjADNjRnPajdqNs6MoR1
	vl81ooy6Lr8Bk2da6gtqONYVW3MojCiXrpIM2Tkro3q52q9wcaG3xiBplE+KFNGDac5jCUfJo+I
	VUljPREH3CLOtRbsKQTvA21hAXetMmFXyb0Hzrhy9XLI2Mo3iZtTWm4mTjL5emu5FiehIuWzQoZ
	ZKR4Wj0W8SEkg==
X-Gm-Gg: AZFdTZcRdv15wPCjqYMyHY7f/iSuyO1lWZCC3CsRnAyhbvCK5EzblhQOBzGQkHdqt15
	PvdcdotDyu9bCGEpG9ElUOArGeWTiSoetTIQ/5CR9bPavq2MQ3FsA3VScvwwg4lq04p4HwBpaCp
	DztlcJ5B9/ZW9JFJPLdshjSWSCIqqnRgniuEoyaZODG4vOwujMEQ7PDi9QA4xAtPiR3lh1v+dBM
	nJt+JD+aFFhIKYiQ9CVbkfQqwHRxhtaW+sM2AFQMk4caXnRZZDBRAfuky/2wRnNbFkXQYZtb9MK
	uXUXXQHtkri0XaOwrkfJCiiVOIScpDHq8JQ8vCusAJGznf/rNAjdh2crjn2Dw9NkLbsfaiS70R0
	0wXZIR8ZqUcuC6sE50biqhRa3G/DUDzDvB73noiT4IBb/Vsr/fiMZueX6uVGTTaOUq15//7T4df
	OHByk+9ZBaiJ68U/+xEEUXzu1E1uORE4u+2M/Ib57nB5il7b8T/lQ=
X-Received: by 2002:a05:690e:440d:b0:67d:b299:df5c with SMTP id 956f58d0204a3-6820eb21902mr1247197d50.22.1798020737845;
        Wed, 23 Dec 2026 02:12:17 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 956f58d0204a3-681e3678177sm420823d50.21.2026.12.23.02.12.17
        for <stable@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 23 Dec 2026 02:12:17 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e0a705db8dso2000787b3a.3
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 02:12:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798020737; x=1798625537; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9WE2UG/CnzbDoO60EjBnXsfzjMW0jJhNwViEDROil+M=;
        b=Dp+GC2ot7EOOThk+UdgDgqtuk7y3wrj+YVwDx3gdRZixbEv1o8uf8rIBySp8od72N6
         IC+RfohPmwK3GtvsCPueuR8Oct7vfMcpSryxRv2LaruaY8UM85AtAm8S2QDYvVrlR+hv
         aEg9t0NPATdrZX6hTu9/Ffq7uFoOh3dVHYqX8=
X-Forwarded-Encrypted: i=1; AL+hErET0AYY2z/B43hmDfSk/4QNjCWx1bqD5WZ4rvVSlRFYNnf3OlRHIhr4Eefa78WGMbZLbAY2diQ=@vger.kernel.org
X-Received: by 2002:a17:903:298b:b0:2f7:2ea6:e6f2 with SMTP id d9443c01a7336-2f77215df75mr45107475ad.54.1798020736633;
        Wed, 23 Dec 2026 02:12:16 -0800 (PST)
X-Received: by 2002:a17:903:298b:b0:2f7:2ea6:e6f2 with SMTP id d9443c01a7336-2f77215df75mr45107305ad.54.1798020736131;
        Wed, 23 Dec 2026 02:12:16 -0800 (PST)
Received: from dhcp-10-123-20-109.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f789e4669dsm18166995ad.32.2026.12.23.02.12.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 02:12:15 -0800 (PST)
From: Sweeti Vandure <sweeti.vandure@broadcom.com>
To: linux-scsi@vger.kernel.org,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Shivasharan S <shivasharan.srikanteshwara@broadcom.com>,
	Chandrakanth patil <chandrakanth.patil@broadcom.com>,
	Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 02/12] scsi: megaraid_sas: validate sgl_off against frame size in megasas_mgmt_fw_ioctl
Date: Wed, 23 Dec 2026 23:52:06 +0530
Message-ID: <20261223182216.16251-3-sweeti.vandure@broadcom.com>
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

The user-supplied SGL offset is used to locate the SGE array inside a
fixed-size command frame without checking it against the frame size,
so a crafted offset can write past the end of the frame.

Validate the offset and SGE count against the frame size before use.
The offset is not used when there are no SGEs, so only check it when
sge_count is non-zero, to keep callers that leave it unset working.

Fixes: c4a3e0a529ab ("[SCSI] MegaRAID SAS RAID: new driver")
Cc: stable@vger.kernel.org
Signed-off-by: Sweeti Vandure <sweeti.vandure@broadcom.com>
---
Changes in v2:
 - Use dev_err_ratelimited() for the invalid sgl_off message.
 - Only validate sgl_off when sge_count is non-zero, so ioctls without
   SGEs that leave sgl_off unset keep working.

 drivers/scsi/megaraid/megaraid_sas_base.c | 24 +++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/drivers/scsi/megaraid/megaraid_sas_base.c b/drivers/scsi/megaraid/megaraid_sas_base.c
index 56dc3682f10a..5b4671403500 100644
--- a/drivers/scsi/megaraid/megaraid_sas_base.c
+++ b/drivers/scsi/megaraid/megaraid_sas_base.c
@@ -8282,6 +8282,7 @@ megasas_mgmt_fw_ioctl(struct megasas_instance *instance,
 	void *sense_ptr;
 	u32 opcode = 0;
 	int ret = DCMD_SUCCESS;
+	u32 sge_sz, sge_bytes;
 
 	memset(kbuff_arr, 0, sizeof(kbuff_arr));
 
@@ -8302,6 +8303,29 @@ megasas_mgmt_fw_ioctl(struct megasas_instance *instance,
 		return -ENOTSUPP;
 	}
 
+	/*
+	 * ioc->sgl_off is user controlled and is added to cmd->frame (a
+	 * fixed instance->mfi_frame_size byte DMA pool object) to compute
+	 * kern_sge{32,64}[]. Without validating it against the frame size
+	 * and the number of SGEs that will be written, a malicious offset
+	 * lets the SGE population loop below write past cmd->frame into
+	 * an adjacent DMA pool allocation.
+	 */
+	sge_sz = instance->consistent_mask_64bit ?
+		 sizeof(struct megasas_sge64) : sizeof(struct megasas_sge32);
+	if (ioc->sge_count) {
+		/* sgl_off is unused when there are no SGEs to place. */
+		sge_bytes = ioc->sge_count * sge_sz;
+		if (ioc->sgl_off > instance->mfi_frame_size ||
+		    sge_bytes > instance->mfi_frame_size - ioc->sgl_off) {
+			dev_err_ratelimited(&instance->pdev->dev,
+					    "Invalid sgl_off %u (sge_count %u, sge_sz %u) for frame size %u\n",
+					    ioc->sgl_off, ioc->sge_count, sge_sz,
+					    instance->mfi_frame_size);
+			return -EINVAL;
+		}
+	}
+
 	cmd = megasas_get_cmd(instance);
 	if (!cmd) {
 		dev_printk(KERN_DEBUG, &instance->pdev->dev, "Failed to get a cmd packet\n");
-- 
2.52.1

