Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020757;
	b=HrcnUGW4qmzwXahEewrtvtfaqAroAV0B0CMSBTFELRcRdsqTtivm6shabnXJ4fiBfTF/
	 xcKIv51dd8nFztZEN8XmLtfJ29bm0qMGUKHRnsDexZ7Fu1LzjlGCeQVPKYfw0gE0I3Zb+
	 Y+B3wW7bGu4cnZWyfzdVdy6DHxj08iW8xqOZ+6zDUhtsjOrWrcTqteKIB3uBE5ApIux1S
	 OToeRY0r9jawcjjcaoIKBnNhTkRtZSJdBPZQ0cjaKkCmBY2QCIeD0/wO05UNV013cDEo/
	 daU6R6ufh027fzcYX9pRO1CMNnkkeO57xgFedoDwdvGi/ZN03aZucqhERMVlzWbeqEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020757;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=anR50kFb+r4sNdVMIt5X7MEmjCijmqOUaOHw50fCpDA=;
	b=yHL5ht13za4ych/kxn0DnTywaMVjauYfnyqJ8I08BawjquECY+ncnB/LPTkfhfv2joKg
	 XzmNmhwwlc+OYc41+PSQ+Ai9W+u9XcBqhOmPKNUIj5V+r7GppdV59FU0PPSeA9UdGJXd0
	 ZiSHlfSIRlTEZKZ2tWq2YCf3fK2WPlUq6ScImHh7PL6hs5z7LiaSeiPnJf17LSJJwmJkM
	 ApmLON+ColWvs7Hv2idi5lnh4D1tNnWIuE1S/fsL2KovV0McslHAjQZvcXOrSUmMlaDTL
	 EM7MgqL6BYFz6wOo/Fs7/IbCTZGQjb5412AraW9qfVGUM/KqtDQ+pHmg6lvpTXUfVtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=dGx8sxc7;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 925FA606A333
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 10:12:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 925FA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=dGx8sxc7
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3bb812cb6deso778467a91.2
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 02:12:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798020756; x=1798625556;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=anR50kFb+r4sNdVMIt5X7MEmjCijmqOUaOHw50fCpDA=;
        b=Dvzdc0DMOQjbu/nzCiF9mqH9lHwFLz0wADfOkDpG35j/TDUoN8uWPAWC2ZnKBxde2S
         WqRCrEbeF2KZL1rcQ3ilBm4Zz+kK/8wlNButnEkT+pVYg9wplZJ+rui9rEWLRmxl1BXU
         MHusJWeagA+TzAAoBeK0ULBhNpKNoWo/gNVoBxozzHLDpsetyrMY6mG64bbpkdHN3hNG
         GWduEh/YWCkBBWDIHfNw/q6DzzfyWAmhCC1yJpmn98w5eEV1CzbB4mHuWim7ji9peyjE
         nSKGChrX9yfkkTMQk6Mj+UsBpdRcRNb5yxmxiG7YRzZLlOUrMwjtt4NsH2NLc9MR10V6
         oGwg==
X-Forwarded-Encrypted: i=1; AL+hErGTnr+kKXUv19dCEJdC0ZGOZLgxRHeXpW6CaY0LkxO7unGxDZjerwsZMSn25sO93kpSA7s/Exs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXMrcY89G/nIXZLpK8X/C8hwjRG7R4KUXC+eVptbFWATEexV1L
	FyJjuBxZtfxrGHyyNpPQNJRs/8Yp6EtR/sbBsHCXgHjjdFwI01Up8+e3PtV9ils3kZetA2BDg2Z
	2OdONm3LghJPp1RMOTZkE/xL4qihrVF2nB6ImyLodFivaDQtSYUWg40gjaofb7XeDw2UPKJSAwv
	6GtM7PO+/Ygtd51wsk3/kqdh7RTf5TNijjBzpoyQrXWY8nQxSecZF8MKpIBEMmrQoCtZbt9yS2c
	PKBrdoWXeV5Aw==
X-Gm-Gg: AZFdTZfLMza3wGklXtG7etEnEQI2Ff9F/w2rl2HvUk2yHOQ/NfCu5Jd4MDo7lov5Jlt
	mtekxZUGTHVqZyXKN75ehQdp8bmgpO/5W1ZIlc0f8nQVG5RbSPbtvj9Vr53Zj2/o4INYw2RxyKY
	NApOrrmPHXl2qUPmu6Uszgkrfgq2fCkP0BnvsCYxDx0pGIN+obubccNsqI9k725+x62VCCuRWZ9
	E/FfakeNq+USzVaQYQGlF7p/vqKT0NgpAFs3rskOFywVsJbZXB9M6joa2w84qfxSDXdzkGdWcf4
	2ssbGPPSov4UX83MqYlITF2QN7mfdh5pyX3j2oOS4xdNY0USRauqW0M9hR/wfezaFD+gYoOsaeW
	tckEhWIiXRS2ZFrBp/3FIquoyaxqQ8BH7tPs6ja/azaCK9riTCAVW0iqQUpJf5q+nQ7QHH63qXC
	UdyjiotLEMYxSA7Ek02DspR04bYowVuWxQeOJ47Y/htxKu0lMb
X-Received: by 2002:a17:90b:2ccd:b0:3b4:1982:473b with SMTP id 98e67ed59e1d1-3bbbb485b19mr3685302a91.18.1798020755821;
        Wed, 23 Dec 2026 02:12:35 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bb96eb5acesm1851478a91.0.2026.12.23.02.12.35
        for <stable@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 23 Dec 2026 02:12:35 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce412136b8dso1214342a12.2
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 02:12:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798020754; x=1798625554; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=anR50kFb+r4sNdVMIt5X7MEmjCijmqOUaOHw50fCpDA=;
        b=dGx8sxc7VvkDzQVmIUwZwDvIw7l6EcR9R0RLR0q6UIBqV2lbggA0HZOTt8XMt0Pw9W
         RluX7PEaYQPWra8UB5OmjYSbyqQY07IIXScxewrj5meSmYQnIhfIK2Y6EaEC4R/6Uiky
         IBEZ98vDWUMskhgyrWTKvYHRkfIUi6rCsV9Dc=
X-Forwarded-Encrypted: i=1; AL+hErH6ppVTYCIQ+NUGK0AuPzhT6dC6qx03uwPPIW1/al7eYzNWcm5YEAraHF6wacl/rV187vYbEHo=@vger.kernel.org
X-Received: by 2002:a17:903:384d:b0:2dd:c053:82f1 with SMTP id d9443c01a7336-2f772147465mr42505925ad.40.1798020753970;
        Wed, 23 Dec 2026 02:12:33 -0800 (PST)
X-Received: by 2002:a17:903:384d:b0:2dd:c053:82f1 with SMTP id d9443c01a7336-2f772147465mr42505695ad.40.1798020753504;
        Wed, 23 Dec 2026 02:12:33 -0800 (PST)
Received: from dhcp-10-123-20-109.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f789e4669dsm18166995ad.32.2026.12.23.02.12.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 02:12:33 -0800 (PST)
From: Sweeti Vandure <sweeti.vandure@broadcom.com>
To: linux-scsi@vger.kernel.org,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Shivasharan S <shivasharan.srikanteshwara@broadcom.com>,
	Chandrakanth patil <chandrakanth.patil@broadcom.com>,
	Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 06/12] scsi: megaraid_sas: bound RAID map descriptor element counts in MR_PopulateDrvRaidMap
Date: Wed, 23 Dec 2026 23:52:10 +0530
Message-ID: <20261223182216.16251-7-sweeti.vandure@broadcom.com>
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

Firmware-supplied RAID map descriptor element counts are used to size
several array copies without validating them against the destination
arrays' capacity, so an oversized count overflows the arrays.

Reject a map whose element count exceeds its destination array's
capacity, as the other RAID map layouts already do, so that
MR_ValidateMapInfo() fails and fast path stays disabled instead of
running on a truncated map.

Fixes: d889344e4e59 ("scsi: megaraid_sas: Dynamic Raid Map Changes for SAS3.5 Generic Megaraid Controllers")
Cc: stable@vger.kernel.org
Signed-off-by: Sweeti Vandure <sweeti.vandure@broadcom.com>
---
Changes in v2:
 - Return 1 for an oversized element count instead of clamping it, so
   MR_ValidateMapInfo() fails and fast path stays disabled.

 drivers/scsi/megaraid/megaraid_sas_fp.c | 34 ++++++++++++++++++++++---
 1 file changed, 30 insertions(+), 4 deletions(-)

diff --git a/drivers/scsi/megaraid/megaraid_sas_fp.c b/drivers/scsi/megaraid/megaraid_sas_fp.c
index b8b388a4e28f..394a1a41323e 100644
--- a/drivers/scsi/megaraid/megaraid_sas_fp.c
+++ b/drivers/scsi/megaraid/megaraid_sas_fp.c
@@ -195,34 +195,60 @@ static int MR_PopulateDrvRaidMap(struct megasas_instance *instance, u64 map_id)
 			le32_to_cpu(fw_map_dyn->desc_table_size);
 
 		for (i = 0; i < le32_to_cpu(fw_map_dyn->desc_table_num_elements); ++i) {
+			u32 desc_elems = le32_to_cpu(desc_table->raid_map_desc_elements);
+
 			switch (le32_to_cpu(desc_table->raid_map_desc_type)) {
 			case RAID_MAP_DESC_TYPE_DEVHDL_INFO:
+				if (desc_elems > MAX_RAIDMAP_PHYSICAL_DEVICES_DYN) {
+					dev_warn_ratelimited(&instance->pdev->dev,
+							     "RAID map descriptor has too many elements (%u)\n",
+							     desc_elems);
+					return 1;
+				}
 				fw_map_dyn->dev_hndl_info =
 				(struct MR_DEV_HANDLE_INFO *)(raid_map_data + le32_to_cpu(desc_table->raid_map_desc_offset));
 				memcpy(pDrvRaidMap->devHndlInfo,
 					fw_map_dyn->dev_hndl_info,
 					sizeof(struct MR_DEV_HANDLE_INFO) *
-					le32_to_cpu(desc_table->raid_map_desc_elements));
+					desc_elems);
 			break;
 			case RAID_MAP_DESC_TYPE_TGTID_INFO:
+				if (desc_elems > MAX_LOGICAL_DRIVES_DYN) {
+					dev_warn_ratelimited(&instance->pdev->dev,
+							     "RAID map descriptor has too many elements (%u)\n",
+							     desc_elems);
+					return 1;
+				}
 				fw_map_dyn->ld_tgt_id_to_ld =
 					(u16 *)(raid_map_data +
 					le32_to_cpu(desc_table->raid_map_desc_offset));
-				for (j = 0; j < le32_to_cpu(desc_table->raid_map_desc_elements); j++) {
+				for (j = 0; j < desc_elems; j++) {
 					pDrvRaidMap->ldTgtIdToLd[j] =
 						le16_to_cpu(fw_map_dyn->ld_tgt_id_to_ld[j]);
 				}
 			break;
 			case RAID_MAP_DESC_TYPE_ARRAY_INFO:
+				if (desc_elems > MAX_API_ARRAYS_DYN) {
+					dev_warn_ratelimited(&instance->pdev->dev,
+							     "RAID map descriptor has too many elements (%u)\n",
+							     desc_elems);
+					return 1;
+				}
 				fw_map_dyn->ar_map_info =
 					(struct MR_ARRAY_INFO *)
 					(raid_map_data + le32_to_cpu(desc_table->raid_map_desc_offset));
 				memcpy(pDrvRaidMap->arMapInfo,
 				       fw_map_dyn->ar_map_info,
 				       sizeof(struct MR_ARRAY_INFO) *
-				       le32_to_cpu(desc_table->raid_map_desc_elements));
+				       desc_elems);
 			break;
 			case RAID_MAP_DESC_TYPE_SPAN_INFO:
+				if (desc_elems > MAX_LOGICAL_DRIVES_DYN) {
+					dev_warn_ratelimited(&instance->pdev->dev,
+							     "RAID map descriptor has too many elements (%u)\n",
+							     desc_elems);
+					return 1;
+				}
 				fw_map_dyn->ld_span_map =
 					(struct MR_LD_SPAN_MAP *)
 					(raid_map_data +
@@ -230,7 +256,7 @@ static int MR_PopulateDrvRaidMap(struct megasas_instance *instance, u64 map_id)
 				memcpy(pDrvRaidMap->ldSpanMap,
 				       fw_map_dyn->ld_span_map,
 				       sizeof(struct MR_LD_SPAN_MAP) *
-				       le32_to_cpu(desc_table->raid_map_desc_elements));
+				       desc_elems);
 			break;
 			default:
 				dev_dbg(&instance->pdev->dev, "wrong number of desctableElements %d\n",
-- 
2.52.1

