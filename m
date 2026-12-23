Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020770;
	b=OTcRmkMtDKQOEnW4CP/KZ0JNaDGDcauphn0EXngJT3pHFFv8JqI4VDNpu1+snHmgtt8/
	 Lrm9gtmilC9bm2MRrsPPRCn52tYcFibTVJK9NawKpIWmYoO5cJaWBBWBIKM4OkJNJup1C
	 rQQCBakcTDx4b5BjzaFnEl7epC30ajHDH0jIijkdwmZNzGbogrtkTrVDI7HCRVtcUfkjS
	 /D22jGH8LRuNi93CIsw9d9XQNrWwfK/OSJwGAAn41pGB66zzc6YrdW5vrgNiBjsNb18P1
	 rp9/vUmlJxA2O7+ebElE0RQU09b4hxZjVVOcyX4g2muLZ0T+UZH1i5RWnu44h83twlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020770;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=7N+wDhH4OlZ/SbTVd8H906Xk1gNiRBa2/sko/eKWGQ4=;
	b=dKex3bTu1oBcwnfhp41FfqT/D6rAeNLBTzLQUf3ozwbQIYKHye8OaebLeYPvGfCOIiXR
	 b1tk2TKBksGo5Iz37wDxT9alA0m1GC2FsHCicBv394PcSDxUz4vSrABAXT9td8puiAVTK
	 I/NRDOgvrnUmg2tBuiB7n4/j/4Pk/GrIaqstoMRzrgHN82B+4HJy553Y4VWyPGkqeQGGb
	 C4B8NRVE/fmwEs0Ac92fM0xuYq6Gzpx9eyqGF5/XSRYwWXIjJTtkmicQ7kaJHVKDXeOcQ
	 8zKYGdzPA4IZ/MwGhz75Fnw5LaMOdWtZ/o2sDZTKza9hV99+IBJdks3CEriXN+VLymQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=L7L0RSFR;
	arc=none smtp.remote-ip=209.85.128.226
Received: from mail-yw1-f226.google.com (mail-yw1-f226.google.com [209.85.128.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC489606A333
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 10:12:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC489606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=L7L0RSFR
Received: by mail-yw1-f226.google.com with SMTP id 00721157ae682-8b92245c36dso9849297b3.3
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 02:12:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798020769; x=1798625569;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7N+wDhH4OlZ/SbTVd8H906Xk1gNiRBa2/sko/eKWGQ4=;
        b=1uhvLImmJV8hA/M+4yFc+27SnziFZ2ntPqaYu0l5jquxry3oiep3sQWTqEm6rezZYO
         Ob8VBFSTg5mF/272RYVMRq7RCz2MSm4i5n+lEtIpNN3VJhDPF2scIs2eBYiR8noTpHKe
         Pho54u5jpcEvmh2Hs1iTQ2Ul1NBHwzC/9/00rDaRx2UHQaL1z0VZMXTR3+hfealULr2r
         3ZQm3jRPFnhXLDYERJafedZdPKZ2s+rvSwIEsdwlpfcz6Cc91HMK2XyHUkUKefkS6ajt
         uyOOv6TxNw+H0BMWx22wr1pCYy5+Pxw7XnAM7OUipKPne0FLWbtg22nB1+33h3AwInIn
         bAcQ==
X-Forwarded-Encrypted: i=1; AL+hErFNyzzzUuKoCaLaBla2JR0ItXGWIWu+dN2nRZNfNJN0/OgsHi3MXhb8V01fk4g7Dg3pt5lEuQI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEtxXENRA/6roaCwp3bqaISJOQUAX3CHi+jqpydidOJ/Yd6Mbb
	g+VFEJVGpq6NmmUo2CWIJNU21AGqTZKghFBFCBnqCsONcutLEvo0xfpqW8uZBDEh5EBgrrKPCl9
	QsC+RtanWXxacA2lUag0KxhHoSsAZpxwp0SMct3IO9zj5xMoa/lPjo01dZxNvcK4ZxtVyzcrqaj
	AFMTmEB4Ue7zpKHlBATeZ4JINpX+fjE+U8Lnu+4yqrGtFRmfNpsY1zYnrmi8Y++CNi2jXqPzhqY
	yvs7YfdBO3vtQ==
X-Gm-Gg: AZFdTZeokGuF2/BMu+ItpJ62Abeswn972WuZO4naHnUXLGiY2h3ZiCoDUez4rWq+fTv
	6tzU7P+ikR8Qenf4umA/K2QksIDrIo9z0cCNSe5tSTZTWsNZQ0EQHUXEmYmxt11CFlf850sAOHR
	gQFV5VdeYwFQOZSzq1oGEFpP6Xii2Ei1tdijK/Euu9sQ4aCW2ckayahvXyRzczIOK7FZkES6DQg
	tCkG/hbe+fNAKLWUwnYXfETolkHapsAbgn+ACMwwSM1kUU+aABRPZkHi+uvGRF41sofd/ZABXXe
	+fTJQtc0m1LjfUnWNbcXWzVOInkxR6BxMZSC+0XWZ6ol97CxvGklHv+xQ6T8ZBBGb/CIIRoy4WS
	dL5rHalZkVn1zXfXVaBczD+FWGCykcREMvGTZKFiHr4t425nMdXfqVZZTSTzL46CuLUGbFnmFzz
	s+rbATeMc7/Besm4Ld5LQjDrcWeGexCqZ3NzwHqG4mWiNfe/l+r/w=
X-Received: by 2002:a05:690c:785:b0:8b8:f749:7685 with SMTP id 00721157ae682-8b9194bc8b6mr17386777b3.65.1798020768517;
        Wed, 23 Dec 2026 02:12:48 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 00721157ae682-8b92ec212b2sm134747b3.49.2026.12.23.02.12.48
        for <stable@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 23 Dec 2026 02:12:48 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f59742e5d1so16654895ad.0
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 02:12:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798020767; x=1798625567; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7N+wDhH4OlZ/SbTVd8H906Xk1gNiRBa2/sko/eKWGQ4=;
        b=L7L0RSFR4sg19mWaM1ohyvlZ1/bPW46OmQPmPBJxRnTER75rmLYFCOCHi25Af7Rbdt
         7uDFZIpzSei3jG1VvWQ8DjoZwo4G+rMAM4WNpsXQheMXf7Jhh4T8Tzb4Sd00kCVm/v+h
         j0uj8XszqTECzkpi+yU/m2I9bFPNc5E6E6oSc=
X-Forwarded-Encrypted: i=1; AL+hErHhCaOiyLKoAoV1kzcAWIDGdBIJelpmh08DktWiaUZMiD9Te4lmzyrWOjXs2ADU8/K1Kpmxqr8=@vger.kernel.org
X-Received: by 2002:a17:903:8c7:b0:2f7:6f39:8ed0 with SMTP id d9443c01a7336-2f77228c2ccmr46372645ad.12.1798020767395;
        Wed, 23 Dec 2026 02:12:47 -0800 (PST)
X-Received: by 2002:a17:903:8c7:b0:2f7:6f39:8ed0 with SMTP id d9443c01a7336-2f77228c2ccmr46372435ad.12.1798020766985;
        Wed, 23 Dec 2026 02:12:46 -0800 (PST)
Received: from dhcp-10-123-20-109.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f789e4669dsm18166995ad.32.2026.12.23.02.12.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 02:12:46 -0800 (PST)
From: Sweeti Vandure <sweeti.vandure@broadcom.com>
To: linux-scsi@vger.kernel.org,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Shivasharan S <shivasharan.srikanteshwara@broadcom.com>,
	Chandrakanth patil <chandrakanth.patil@broadcom.com>,
	Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 09/12] scsi: megaraid_sas: avoid can_queue underflow when firmware reports zero commands
Date: Wed, 23 Dec 2026 23:52:13 +0530
Message-ID: <20261223182216.16251-10-sweeti.vandure@broadcom.com>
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

A firmware-reported command count is decremented without checking for
zero first, so a zero report underflows the count and drives an
oversized allocation.

Fail when firmware reports zero commands: probe fails cleanly and a
reset retries without changing the queue depth.

Fixes: 308ec459bc19 ("megaraid_sas: Dual queue depth support")
Cc: stable@vger.kernel.org
Signed-off-by: Sweeti Vandure <sweeti.vandure@broadcom.com>
---
Changes in v2:
 - Return -EINVAL from megasas_fusion_update_can_queue() when firmware
   reports zero commands, and fail probe or retry the reset, instead of
   substituting a queue depth.

 drivers/scsi/megaraid/megaraid_sas_fusion.c | 24 ++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/drivers/scsi/megaraid/megaraid_sas_fusion.c b/drivers/scsi/megaraid/megaraid_sas_fusion.c
index 056cbe50e19e..190866fa1da1 100644
--- a/drivers/scsi/megaraid/megaraid_sas_fusion.c
+++ b/drivers/scsi/megaraid/megaraid_sas_fusion.c
@@ -337,8 +337,9 @@ megasas_fire_cmd_fusion(struct megasas_instance *instance,
  * Firmware upgrade case will be skipped because underlying firmware has
  * more resource than exposed to the OS.
  *
+ * Return: 0 on success, -EINVAL if firmware reports zero max commands.
  */
-static void
+static int
 megasas_fusion_update_can_queue(struct megasas_instance *instance, int fw_boot_context)
 {
 	u16 cur_max_fw_cmds = 0;
@@ -356,6 +357,19 @@ megasas_fusion_update_can_queue(struct megasas_instance *instance, int fw_boot_c
 		ldio_threshold =
 			(instance->instancet->read_fw_status_reg(instance) & 0x00FFFF) - MEGASAS_FUSION_IOCTL_CMDS;
 
+	/*
+	 * cur_max_fw_cmds is derived from firmware-writable MMIO registers.
+	 * If firmware reports 0, the "cur_max_fw_cmds - 1" below would
+	 * underflow this u16 to 0xFFFF and size cmd_list and
+	 * host->can_queue from it. Fail instead, so probe fails cleanly and
+	 * OCR retries without changing the queue depth.
+	 */
+	if (!cur_max_fw_cmds) {
+		dev_err(&instance->pdev->dev,
+			"Firmware reports zero max commands\n");
+		return -EINVAL;
+	}
+
 	dev_info(&instance->pdev->dev,
 		 "Current firmware supports maximum commands: %d\t LDIO threshold: %d\n",
 		 cur_max_fw_cmds, ldio_threshold);
@@ -383,6 +397,8 @@ megasas_fusion_update_can_queue(struct megasas_instance *instance, int fw_boot_c
 		*/
 		instance->max_fw_cmds = instance->max_fw_cmds-1;
 	}
+
+	return 0;
 }
 
 static inline void
@@ -1800,7 +1816,8 @@ megasas_init_adapter_fusion(struct megasas_instance *instance)
 
 	fusion = instance->ctrl_context;
 
-	megasas_fusion_update_can_queue(instance, PROBE_CONTEXT);
+	if (megasas_fusion_update_can_queue(instance, PROBE_CONTEXT))
+		return 1;
 
 	/*
 	 * Only Driver's internal DCMDs and IOCTL DCMDs needs to have MFI frames
@@ -5073,7 +5090,8 @@ int megasas_reset_fusion(struct Scsi_Host *shost, int reason)
 				continue;
 			}
 			megasas_reset_reply_desc(instance);
-			megasas_fusion_update_can_queue(instance, OCR_CONTEXT);
+			if (megasas_fusion_update_can_queue(instance, OCR_CONTEXT))
+				continue;
 
 			if (megasas_ioc_init_fusion(instance)) {
 				continue;
-- 
2.52.1

