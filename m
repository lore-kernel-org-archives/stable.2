Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020735;
	b=CGrg+u93yynWfglCyUjVNKmc60h5DB9K1PRcghAQpJg2DDRp4J20xhRdR3SlgB7gvIdO
	 AeT3m3F5G/Aqqx8ElxOnGRKxTAn0iq/XfRcs/LTx4N++rBkyEAmTgkw/smvOROEYO6aE1
	 0YsGlhVdl4HXfOBuSF47ojgkUEYi8F9d2ejQnzxocG8wPa5RHE6zIcLqA3Gr8FBIVIcYo
	 paGFkKyK6b91DviWVDCeRSwpoyBw1/M41ZrhG7mqwrFya57npsOCdzGk0SD7xWp7fhhKS
	 2eMSmHgafYZlwLP4CpkLz95DypVcFTZdCNomk197+uLTGVZDLUFUXu8nQ9pn6RrBDIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020735;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=B0Cy/olFhKV7+Nnu/gTkCtWVwYtkCLX0aOR/JJTltFo=;
	b=iokYUdikz77lEHVAwMkLg7WjxR3xKBt+FZqI87WOCgVs5r97/IlEU0+xyokdnyn4L5Y+
	 PMjoweBERUkHYQwZ1V1TrR+3L2he2c+u825xbB6lu9b1kamWCpBHo9p0QFDyP+YkmQGxG
	 hf74nYMsVideMUiwFsNClMCqgCPeznjToXL6pTECklKCsF6CDEokcEscKAnUTFcsmmz7X
	 css5CkZA+8hUMc9l5yoaZUSmMpiR0cnAxjmukJ+/qDeH17Ye/rU+xZPUU4sW1y2t1D75p
	 +i19hRA2oa126YJTteTcjssU3ax4Cbs0JncQ7TNhPF2E53mv4flQ/Qk13MX1L7NljMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=DsFcs5I2;
	arc=none smtp.remote-ip=74.125.224.100
Received: from mail-yx1-f100.google.com (mail-yx1-f100.google.com [74.125.224.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A93A1606A31A
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 10:12:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A93A1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=DsFcs5I2
Received: by mail-yx1-f100.google.com with SMTP id 956f58d0204a3-681e3bfaee2so1834747d50.0
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 02:12:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798020734; x=1798625534;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B0Cy/olFhKV7+Nnu/gTkCtWVwYtkCLX0aOR/JJTltFo=;
        b=2tPQFCPITaUFAJyDjPm1wjBjyBYJ/Evsf4W0ldG0XYJnudO0JmyM4SFG2eclf2BqLb
         /CNBfdh6B0b5eGvN2jWe0LmoEI9g1KC06wqZgHwKdDOFUEpOumWJvRQGXu/KBUWGaiUe
         UGGX8Xd626p4Z1jQIIB+7FIYeCYVCUO8c/+s+PMRv9QrhPcWGpNMMA+qR0f0VwdiU8iX
         Auie4zW5r3mKW1WAQqiRDBCSa2VabPw0rxVrx8udzWpRRrD5FvJt19x8ho/nQdM+ww3Q
         JjklcRtwMAgCJ6NkKeHPoctK/fq7KcHM6pcvu2YMzBrq9lVobGs71qOpo91ClweHBHCM
         MRVw==
X-Forwarded-Encrypted: i=1; AL+hErF56pmohyi0zdr09p8FusuLTzt3E3x//fzb8EuXzKtHJ6LgDlJiCmS691VGvxr/sZohhN+9yUo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjHNQI5frdxRnu84wpWza7W7ab5sLNt03BUZNzOZ6TWvWkfES7
	vGmiXjKXsRFKuvEc0VUFu8zyqmlorhsTI5qrWvKHpmFFl9CCCrCzRCcifI/xl6koXRye5/FOWAY
	VX/zjftrplLNuq63ElMxDQW0w/yHn2p6RBOcGeZSmMM813Hx+ta9SPSVGhpJz6qJhpdXTc9Pdtf
	qN5CmhSwERg3DJ1+Ad+fr5r+ZjJvmL6FgQefp0n3gUW+ntRh38FD3X1K4HjMEqJJATEcxjV+kn1
	saEVsiI/Xzs+Q==
X-Gm-Gg: AZFdTZdR6PDpmB+jdLGG2ewNzK+v9zfTQZeQVj8n/5k/rA+vQ0HjPGVuVEC3f3xef8m
	rLPLA0anW/aU5etLBfs0Mm0dPvaw++LCaDkhYb+ybJUQD/+SsrHiHtzvW1orF13VO3KxNh5bmxr
	ijb50rR3myBPPBwBfFEZYAgV8/R98jvlVRp7HidOq9fVUCT8gZ7JKVyh1ef9V648A6JbcH0fuAi
	uo+MvZCez4W5lL+WxBHIDkmCyPr9ivmrAZRLpP7BYgIOzLolbC7lzyGdCn7FEiFnIugxd73eiDm
	oRsJveMpkNwfZG/2Xi+Br1QYnijaZIgAz4bzq/eP34qN+ZS6ckV+7ytjFXki9I7haDVAELUCgwF
	o5GhAifmqhSJIJPi21noAFmo9s1dQJNxq8aSbd4cOoPX2MUEBlVOZ9fJMasFiAKKMxoCpokC2Be
	I47PGuUaRgwjDGwm77Vz+QEkkrCXGhQfhDXdWKHN/vi5udn0U1CaA=
X-Received: by 2002:a05:690e:12cb:b0:682:28f7:9efa with SMTP id 956f58d0204a3-68228f7aeb3mr11631d50.50.1798020733561;
        Wed, 23 Dec 2026 02:12:13 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 956f58d0204a3-681d9407f05sm481022d50.4.2026.12.23.02.12.13
        for <stable@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 23 Dec 2026 02:12:13 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f55dc6138cso17310875ad.0
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 02:12:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798020732; x=1798625532; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B0Cy/olFhKV7+Nnu/gTkCtWVwYtkCLX0aOR/JJTltFo=;
        b=DsFcs5I2W1rf36GupH3OrnnSf7NUwddeYFieszXCjpK52dIe+3OunczoOudOcK3BZF
         qi7Sy4WzzlPt47t4OtbCVm5FmOkvOisjdQvm5bisPNQ8V4Dyqk/PbAOoml5BxKXnGyLp
         wOVSN4GtKsomURMyaAl5ifYoYJ3qBG2JrQFSc=
X-Forwarded-Encrypted: i=1; AL+hErGHhw7spPZbWIkfiDdDqAqfVsuiF6QVaB5+2R6hS6DaTlSbR0RoKmUY3IFBAiRJaJagycFrsQA=@vger.kernel.org
X-Received: by 2002:a17:903:32c3:b0:2f5:a1c5:bdf5 with SMTP id d9443c01a7336-2f76549dc4fmr45532855ad.2.1798020732330;
        Wed, 23 Dec 2026 02:12:12 -0800 (PST)
X-Received: by 2002:a17:903:32c3:b0:2f5:a1c5:bdf5 with SMTP id d9443c01a7336-2f76549dc4fmr45532645ad.2.1798020731837;
        Wed, 23 Dec 2026 02:12:11 -0800 (PST)
Received: from dhcp-10-123-20-109.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f789e4669dsm18166995ad.32.2026.12.23.02.12.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 02:12:11 -0800 (PST)
From: Sweeti Vandure <sweeti.vandure@broadcom.com>
To: linux-scsi@vger.kernel.org,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Shivasharan S <shivasharan.srikanteshwara@broadcom.com>,
	Chandrakanth patil <chandrakanth.patil@broadcom.com>,
	Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 01/12] scsi: megaraid_sas: validate firmware device/target IDs before array indexing
Date: Wed, 23 Dec 2026 23:52:05 +0530
Message-ID: <20261223182216.16251-2-sweeti.vandure@broadcom.com>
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

A firmware-supplied device/target ID is used directly as an array
index without checking it against the array bounds, so a misbehaving
controller can drive an out-of-bounds write.

Validate the ID before using it as an index.

Fixes: 81e403ce3c6a ("[SCSI] megaraid_sas: infrastructure to get PDs from FW")
Fixes: f6fe57310811 ("scsi: megaraid_sas: Add support for DEVICE_LIST DCMD in driver")
Cc: stable@vger.kernel.org
Signed-off-by: Sweeti Vandure <sweeti.vandure@broadcom.com>
---
Changes in v2:
 - Use dev_warn_ratelimited() for the out-of-range ID messages, as they
   can repeat for every entry of every query.

 drivers/scsi/megaraid/megaraid_sas_base.c | 30 +++++++++++++++++++----
 1 file changed, 25 insertions(+), 5 deletions(-)

diff --git a/drivers/scsi/megaraid/megaraid_sas_base.c b/drivers/scsi/megaraid/megaraid_sas_base.c
index 8ffcc9a25fb0..56dc3682f10a 100644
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
+				dev_warn_ratelimited(&instance->pdev->dev,
+						     "Skipping PD entry %d with out of range deviceId 0x%x\n",
+						     pd_index, dev_id);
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
+					dev_warn_ratelimited(&instance->pdev->dev,
+							     "Skipping PD entry %d with out of range targetID 0x%x\n",
+							     i, target_id);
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
+					dev_warn_ratelimited(&instance->pdev->dev,
+							     "Skipping LD entry %d with out of range targetID 0x%x\n",
+							     i, target_id);
+					continue;
+				}
 				instance->ld_ids[target_id] = target_id;
 				if (megasas_dbg_lvl & LD_PD_DEBUG)
 					dev_info(&instance->pdev->dev,
-- 
2.52.1

