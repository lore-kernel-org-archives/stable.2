Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873975;
	b=vq6OMO5DyjqLBGPX3WX731aghQ5Sa1oEf5WwyXeHpHLxTx9QOdk8oEh1x4K7MtjIII86
	 gh3qEDKSEkYfUtVFgFZSL7zSOW8hoCOT43M4egmFHCbX7OIgz13RxTv7E4TRyWoKeTFoY
	 JSSE2HLmC/w+hYqjrS1zfn2M32CvNV7bSJeDVoKLkeA6UXO4MSRdkxSa27l8Qi8G31Rri
	 Hkm07fWybpQNkjCxkY9ZL8ZW2ZYRYr3eRW/42P231afqKvYR1Y9mGged7diFTEMJwL5Dp
	 OwHuN3mrEA8tGS+shKbhqSS7ddlsGdNTeUKeVfmfAemHrJl/Sl8vCjIg8zQ3B9zDiPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873975;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=z/2nY5bsG1/aI7obyrwZv0IK1wLfZIv+Pd8C9iQFd4Y=;
	b=xxRXyUpEbskxCtSmYHFoBM930puiFkeBFu1Wz+EWqt0BlHtDki13kKb7BOKksaEET2iR
	 St027EqbIsXXwFUEOjaNM6Lq7Z3pK6zlaG53Q2Lyj3Z4JqzPxXJIC4TrTHxJq2pnfnzNg
	 Cfw6V74PQMXFzexVPqxsXs46VecQusrIrFtvxh5iHwyyS96fuE4y9LYYwPDNyMH90QI62
	 mbothyF0ISJ7r5ithg4yBOs3Dzb8p6UMmtbtUgK9jphu2u8bSxrMNB/Kv/yKyKcwWLwCy
	 /IRoT/klGkb0f57VH1D2BJy4Cm5o2TdzRMM4b0rIsSvIVwMv5Vf449ALcoBH4GpJZ6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="OaT3/ehf";
	arc=none smtp.remote-ip=209.85.217.97
Received: from mail-vs1-f97.google.com (mail-vs1-f97.google.com [209.85.217.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41DD4608BA68
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 17:26:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41DD4608BA68
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=OaT3/ehf
Received: by mail-vs1-f97.google.com with SMTP id ada2fe7eead31-7d2eba2b74aso2586786137.2
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:26:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797873974; x=1798478774;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z/2nY5bsG1/aI7obyrwZv0IK1wLfZIv+Pd8C9iQFd4Y=;
        b=Zoyrp4nY4GKssJk79O1K8nhKntoGJ/gKEyDjXGVzgDfIlVslw7z0pm0QWurBLZVAef
         Rl4J0L+HB5w1FSuDq1Y05GStvmcgYP0CeJx/9j2rILUonXg2H97mJ88B2G1x5YUcr3hG
         HYRgjq+eXv/Mh+DZ/4ogL6IJihesBbUlxsqOmattIfH6AL5m9aHjgeX9FR13o097IDG5
         yGQbaOGHzpzn/6vchIeVUInNP6Jypu8cM/ktqp42Jqeb8Nlplvd1n08c8Bu8uhCWHCkC
         wLMfDDBcg+xPIfnMqSbZjoftopdlbWVOeLUjjY2AIYFaH1pvRJ5fD9JMLZ3RJTLuz4DM
         pB8A==
X-Forwarded-Encrypted: i=1; AL+hErGmVt72XdVPzJw8ImVmwRhXT6dCSxfhtN00GRhJYuTrT2tCbTQ3YrG5+ZQ+dT1cUOMJQv2GGwg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE23LG+RC3rA8yDIRtobGxAvNrMkkTZkTLZSmt8PKDq9iSB56SW
	AbOWD5Zp2J9Nb3nmdHeiS7aKjTuBanLftUyfDBVhqNNqRTSZyldwbtQ1hBIBMKDj7dKq9phY6Z0
	0geV/1WfDm2kJihTKgPY2o90D+dlBJDmSiG7eeH7fb66f4O9Exsj+immcq/JydJoU41TNuus/S3
	fB6n8MJhuLEgUUnB/lKDlzskp7OIzFYTeu0jCvvnVMa0468y4fldF1cqqhhIKMHtlYlbU2vbZm7
	BHBrgvHH/QaYw==
X-Gm-Gg: AZFdTZd8E/jbhVkUA4CwOED0bQRBrcPl8m+BPVQ3Hy7VAuxtA/mgWh8wyKoDqWi0kHt
	Aqje9/EtBWZyhwNw/heoi7lPNSMg7v+Jk6+IXCyP1qjFoqUH257AfH6drzaal5snlR118fT9ZdT
	VqKpCEKh2RvXS+iDiVcyY/z08hhAgTmOI5H4BxXecK8uuQ1HnNgxMlzpn30bpS1HZFnuNgeZ3ty
	xV3EGQjClbkjVBzGQSE/saY4H7M0hva51qdXuNgkHxZEOBdqXbty0/ouAopxcEu9w0OvAjDsGcN
	SzxbzmFUyBdIjxDq/x7yvTnt5FNZPDoZnXtB0Yq5XOubp3PrFGelwJ37D+yNMVERnzW1L7ANrlg
	YBxQ9/XNDRQgztSu45CHLcleKACbR1L0u4LSnCEYPs80oYdOTPdT7FlyRJrRyb86P1pD/RwFV8y
	QGDpgYpGETpf8G5usSOQsMS1+NqCS9VoWaTtlP6UMvaf7Idkmz
X-Received: by 2002:a05:6102:1499:b0:7a1:f7d2:e82a with SMTP id ada2fe7eead31-7dd9092435fmr2765528137.35.1797873972955;
        Mon, 21 Dec 2026 09:26:12 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id ada2fe7eead31-7dd8ff8fe3fsm210227137.0.2026.12.21.09.26.12
        for <stable@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 09:26:12 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38aa7b42477so3317791eec.1
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:26:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797873972; x=1798478772; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z/2nY5bsG1/aI7obyrwZv0IK1wLfZIv+Pd8C9iQFd4Y=;
        b=OaT3/ehfualw3Ibax1I3LDmkdK2KThqQJwzKSTMyaHBrjzOtStZXEgC37xI2QknQkH
         6RIahBAqSD5ieBcnQ3/pv9jMzZ3C7VsMFnhWSbHIDBQC4Q/YSHXNwRVC/hewMm4WnhP8
         PHz6UuQyJ4gWze88U2dtBPXp+E6F/23Ye68hU=
X-Forwarded-Encrypted: i=1; AL+hErHAEEdYJQQGJJlNdqM5bEQZ/JKWGyAA/JDMKcStdS0amQPKttvGEzI92N+3fH1fYjy8FLAeOig=@vger.kernel.org
X-Received: by 2002:a05:7023:88e:b0:1bc:64fe:a247 with SMTP id a92af1059eb24-1c150a8f171mr7325516c88.25.1797873971408;
        Mon, 21 Dec 2026 09:26:11 -0800 (PST)
X-Received: by 2002:a05:7023:88e:b0:1bc:64fe:a247 with SMTP id a92af1059eb24-1c150a8f171mr7325488c88.25.1797873970662;
        Mon, 21 Dec 2026 09:26:10 -0800 (PST)
Received: from dhcp-10-123-20-109.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm15997222c88.2.2026.12.21.09.26.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:26:10 -0800 (PST)
From: Sweeti Vandure <sweeti.vandure@broadcom.com>
To: linux-scsi@vger.kernel.org,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Shivasharan S <shivasharan.srikanteshwara@broadcom.com>,
	Chandrakanth patil <chandrakanth.patil@broadcom.com>,
	Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>,
	stable@vger.kernel.org
Subject: [PATCH 01/12] scsi: megaraid_sas: validate firmware device/target IDs before array indexing
Date: Tue, 22 Dec 2026 07:04:49 +0530
Message-ID: <20261222013500.1464892-2-sweeti.vandure@broadcom.com>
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

A firmware-supplied device/target ID is used directly as an array
index without checking it against the array bounds, so a misbehaving
controller can drive an out-of-bounds write.

Validate the ID before using it as an index.

Fixes: 81e403ce3c6a ("[SCSI] megaraid_sas: infrastructure to get PDs from FW")
Fixes: f6fe57310811 ("scsi: megaraid_sas: Add support for DEVICE_LIST DCMD in driver")
Cc: stable@vger.kernel.org
Signed-off-by: Sweeti Vandure <sweeti.vandure@broadcom.com>
---
 drivers/scsi/megaraid/megaraid_sas_base.c | 30 +++++++++++++++++++----
 1 file changed, 25 insertions(+), 5 deletions(-)

diff --git a/drivers/scsi/megaraid/megaraid_sas_base.c b/drivers/scsi/megaraid/megaraid_sas_base.c
index 8ffcc9a25fb0..75972a16097c 100644
--- a/drivers/scsi/megaraid/megaraid_sas_base.c
+++ b/drivers/scsi/megaraid/megaraid_sas_base.c
@@ -4726,16 +4726,24 @@ megasas_get_pd_list(struct megasas_instance *instance)
 				MEGASAS_MAX_PD * sizeof(struct megasas_pd_list));
 
 		for (pd_index = 0; pd_index < le32_to_cpu(ci->count); pd_index++) {
-			instance->local_pd_list[le16_to_cpu(pd_addr->deviceId)].tid	=
-					le16_to_cpu(pd_addr->deviceId);
-			instance->local_pd_list[le16_to_cpu(pd_addr->deviceId)].driveType	=
+			u16 dev_id = le16_to_cpu(pd_addr->deviceId);
+
+			if (dev_id >= MEGASAS_MAX_PD) {
+				dev_warn(&instance->pdev->dev,
+					 "Skipping PD entry %d with out of range deviceId 0x%x\n",
+					 pd_index, dev_id);
+				pd_addr++;
+				continue;
+			}
+			instance->local_pd_list[dev_id].tid	= dev_id;
+			instance->local_pd_list[dev_id].driveType	=
 					pd_addr->scsiDevType;
-			instance->local_pd_list[le16_to_cpu(pd_addr->deviceId)].driveState	=
+			instance->local_pd_list[dev_id].driveState	=
 					MR_PD_STATE_SYSTEM;
 			if (megasas_dbg_lvl & LD_PD_DEBUG)
 				dev_info(&instance->pdev->dev,
 					 "PD%d: targetID: 0x%03x deviceType:0x%x\n",
-					 pd_index, le16_to_cpu(pd_addr->deviceId),
+					 pd_index, dev_id,
 					 pd_addr->scsiDevType);
 			pd_addr++;
 		}
@@ -5067,6 +5075,12 @@ megasas_host_device_list_query(struct megasas_instance *instance,
 		for (i = 0; i < count; i++) {
 			target_id = le16_to_cpu(ci->host_device_list[i].target_id);
 			if (ci->host_device_list[i].flags.u.bits.is_sys_pd) {
+				if (target_id >= MEGASAS_MAX_PD) {
+					dev_warn(&instance->pdev->dev,
+						 "Skipping PD entry %d with out of range targetID 0x%x\n",
+						 i, target_id);
+					continue;
+				}
 				instance->local_pd_list[target_id].tid = target_id;
 				instance->local_pd_list[target_id].driveType =
 						ci->host_device_list[i].scsi_type;
@@ -5077,6 +5091,12 @@ megasas_host_device_list_query(struct megasas_instance *instance,
 						 "Device %d: PD targetID: 0x%03x deviceType:0x%x\n",
 						 i, target_id, ci->host_device_list[i].scsi_type);
 			} else {
+				if (target_id >= MEGASAS_MAX_LD_IDS) {
+					dev_warn(&instance->pdev->dev,
+						 "Skipping LD entry %d with out of range targetID 0x%x\n",
+						 i, target_id);
+					continue;
+				}
 				instance->ld_ids[target_id] = target_id;
 				if (megasas_dbg_lvl & LD_PD_DEBUG)
 					dev_info(&instance->pdev->dev,
