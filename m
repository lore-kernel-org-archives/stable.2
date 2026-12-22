Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874003;
	b=d6OLrk/rOz48ay+CAaaZ7pHVtz0nSrCeJtyOaGGPUKYCv2RbkDRm2VLNuVxBZ5AB3j7B
	 IrXyxXI66/Anvxvoglo+ehzUUWgPsoLypkLdPg1E/Oo0FtDHlMXYXH2R/rB/DmXTjw89r
	 Arm3EWyUKN7hidPf0Gy8PKAlsAeJbI8LdgyyuqWRji0tsDnXECMMJ19pmMya6i/Ql781D
	 5nvZ9Y64VpL0nTNuR1N9Mr/yQh0YKel4E95fTklLxaylRKqhcmrwL+2He7iBqMiNf7Kir
	 KW3PuwYMS+CAFtlU+SHa1IyA21SKVpHr+3n20YWiBOmVg+AKgNAWDGLwv8/YwD+i0Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874003;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=eAEMbLLM4a8hF/hObazJMkvFDnVYmTv3tuCeNdgoVrE=;
	b=XRCPltVi/B1pI6Ul7MR0/i8RJV7WhkY7vqz2J83XxX674g896c7TawCJTusXKmBW6ih+
	 YDbKJ/XCYTs6L1H2/OhDkliV14NPvqapvfYZCGhs5DdPV91fUpDcSSiTrqQkjKBmk95ho
	 mF5DkneGn9x4SnQm1lpJz1k60E9BdtqKhC9siKp4V4WDnLmkZCkuDgAXGmvEqtMK+Gs9L
	 c9hHaZQBxcscEQtGyYatHYppJUpC72sklcnFp6aNHpj/ORY4wAxeesme+iglnxZ9/C8uv
	 LwQ2/cpQN/B0sS+HkrbQyOTd+qmi6GZKlm7NOu50KGmEgYO2Mi9xB6G+4p1TmpOofJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=bxCVsX1S;
	arc=none smtp.remote-ip=209.85.215.228
Received: from mail-pg1-f228.google.com (mail-pg1-f228.google.com [209.85.215.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6CCD608D3FB
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 17:26:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6CCD608D3FB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=bxCVsX1S
Received: by mail-pg1-f228.google.com with SMTP id 41be03b00d2f7-ce1b6a65227so2065435a12.1
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:26:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797874002; x=1798478802;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eAEMbLLM4a8hF/hObazJMkvFDnVYmTv3tuCeNdgoVrE=;
        b=EM1redtMLDo+1l/KimbXtxmvaLnx6PFO1DpWcU1AH5WtJUkXAr35WV42B/iQ8Me3DG
         TGvyBYacPNavi+oCiBNZARQ42sUucn8CbTqCIZnRDEadxTa4FYnIV/FN2uS5Ry1LaNrx
         JC0v1N9ibVW9Db7kScqhJ2k0z+x99hKQQPIl80N/Bdf52BrctdYOOx1KssJFU6DXHAMp
         3I45YiyuzEB95J4GuOgwL6giQSAE6TNAv+k92msbXsUuFOvxDS9ajDSHX0VWKmeAaylS
         CUUFrDwJe2XDiB77Tbu+7CkfACUXMS3+4qGAQp/6eU4wW1+vBioOXsCRjCgrhidDqLGi
         pkmg==
X-Forwarded-Encrypted: i=1; AL+hErEbz2a/3Y5Jq3l7dMP4UYkgITkZfKMo3Iztmolh151LrbZxPtysvWu4jpmpiP7ey/o3Hl+phWI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsMGc+7N031fmYT5cgS4PNNIGHwIEg6HZlC71IctzxRQHG8P35
	IDcI5IqgT8LWmYba5k5h5oSv3g8Y+CdWuvddl34qGn7hs0KKCYGzHorkurFP99hVPQgmy/JYtoU
	rSddjy0wA9H/hVuvwZW8Zb70UmYCUIo4mdMLjBFHNGgx+5BcQLygxaQMxywJKxyCDaV5328EFLc
	zxBIyRjPdd6goVD8+GlyMgNWqMOli1X0fbKBxhhWNi/velvL7FblAJu1h2ZXH6Wx2xFYbB3uLlh
	qt+CAbtlqRO/A==
X-Gm-Gg: AZFdTZfS4TKGlSdPVGAmSjWu0nlXafIzlJbN7YRQ3+RGskPxAs5fbqvmi/R2X9EO9QP
	q2j1RJIeqme05564KNW3QTT3YhzeLaOzZ5+wktyxWBHl5Ktz0XQTBgTGSFox1HtEvZUqGqmvclu
	245DLkoQUEfsWaDLUwwgFNbaKHBN1sVSL+auwVm8h4WDg6h371SHxuEBY4nOGDLlMLdFtrH232e
	D1zZbJMLAfe7jcV/FDVI6+tgfohkj6Ftfo4NqY2XBD9eZj0x0pwMOtGsND5ndZh8JhN42e3JNWx
	c9LUefaTN1PnPkHG8N3GjXKg9YAZKE/ihS7j43cnpoHn/LvH+VFsmPKcMte4PbzInGi76RH44oX
	jJJu+QjdRTlwrEdSzgsarksWffXZ34PvXoZEgF8eXNnOz+YMslVqGlm74lUhmi9WtBgggShkAol
	f2dTJcbsjAidTLqIxFh41vbfOBa8/mr+lZE/aSqOJFBrS9MEHGycA=
X-Received: by 2002:a17:90b:1350:b0:3b9:90f1:d78f with SMTP id 98e67ed59e1d1-3b9b3ad7da9mr5876484a91.29.1797874002038;
        Mon, 21 Dec 2026 09:26:42 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bb92b1857dsm803826a91.1.2026.12.21.09.26.41
        for <stable@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 09:26:42 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b608b74904so4368341c88.0
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:26:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797874000; x=1798478800; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eAEMbLLM4a8hF/hObazJMkvFDnVYmTv3tuCeNdgoVrE=;
        b=bxCVsX1Sckj3wDqFelEa1XLCLP72uadrjPJNte121DDgAEYcyZJ+3ArCnY4AoH4Pic
         x2btRorQIywN14Gs1LZEp2+VczSj5lhd/ITsGz+nclL6yNk7osff8JokpeFsI88Tgm9v
         j6YERW5oDFubo0Kab2cBVNNOC6/r1evTCpWj0=
X-Forwarded-Encrypted: i=1; AL+hErEtD7DJsp9zUWK4s+hBbJdIkd341KjTLv6UlPouC4IpKJOJBMumffUNGmx0DJCnJ4iWEanqLZE=@vger.kernel.org
X-Received: by 2002:a05:7023:c9cb:20b0:1b5:dc3:209b with SMTP id a92af1059eb24-1c1502dbd06mr6961658c88.22.1797874000113;
        Mon, 21 Dec 2026 09:26:40 -0800 (PST)
X-Received: by 2002:a05:7023:c9cb:20b0:1b5:dc3:209b with SMTP id a92af1059eb24-1c1502dbd06mr6961616c88.22.1797873999454;
        Mon, 21 Dec 2026 09:26:39 -0800 (PST)
Received: from dhcp-10-123-20-109.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm15997222c88.2.2026.12.21.09.26.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:26:39 -0800 (PST)
From: Sweeti Vandure <sweeti.vandure@broadcom.com>
To: linux-scsi@vger.kernel.org,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Shivasharan S <shivasharan.srikanteshwara@broadcom.com>,
	Chandrakanth patil <chandrakanth.patil@broadcom.com>,
	Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>,
	stable@vger.kernel.org
Subject: [PATCH 06/12] scsi: megaraid_sas: bound RAID map descriptor element counts in MR_PopulateDrvRaidMap
Date: Tue, 22 Dec 2026 07:04:54 +0530
Message-ID: <20261222013500.1464892-7-sweeti.vandure@broadcom.com>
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

Firmware-supplied RAID map descriptor element counts are used to size
several array copies without validating them against the destination
arrays' capacity, so an oversized count overflows the arrays.

Clamp each element count to its destination array's capacity.

Fixes: d889344e4e59 ("scsi: megaraid_sas: Dynamic Raid Map Changes for SAS3.5 Generic Megaraid Controllers")
Cc: stable@vger.kernel.org
Signed-off-by: Sweeti Vandure <sweeti.vandure@broadcom.com>
---
 drivers/scsi/megaraid/megaraid_sas_fp.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/scsi/megaraid/megaraid_sas_fp.c b/drivers/scsi/megaraid/megaraid_sas_fp.c
index b8b388a4e28f..63c2f8518cb0 100644
--- a/drivers/scsi/megaraid/megaraid_sas_fp.c
+++ b/drivers/scsi/megaraid/megaraid_sas_fp.c
@@ -195,34 +195,44 @@ static int MR_PopulateDrvRaidMap(struct megasas_instance *instance, u64 map_id)
 			le32_to_cpu(fw_map_dyn->desc_table_size);
 
 		for (i = 0; i < le32_to_cpu(fw_map_dyn->desc_table_num_elements); ++i) {
+			u32 desc_elems = le32_to_cpu(desc_table->raid_map_desc_elements);
+
 			switch (le32_to_cpu(desc_table->raid_map_desc_type)) {
 			case RAID_MAP_DESC_TYPE_DEVHDL_INFO:
+				desc_elems = min_t(u32, desc_elems,
+						   MAX_RAIDMAP_PHYSICAL_DEVICES_DYN);
 				fw_map_dyn->dev_hndl_info =
 				(struct MR_DEV_HANDLE_INFO *)(raid_map_data + le32_to_cpu(desc_table->raid_map_desc_offset));
 				memcpy(pDrvRaidMap->devHndlInfo,
 					fw_map_dyn->dev_hndl_info,
 					sizeof(struct MR_DEV_HANDLE_INFO) *
-					le32_to_cpu(desc_table->raid_map_desc_elements));
+					desc_elems);
 			break;
 			case RAID_MAP_DESC_TYPE_TGTID_INFO:
+				desc_elems = min_t(u32, desc_elems,
+						   MAX_LOGICAL_DRIVES_DYN);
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
+				desc_elems = min_t(u32, desc_elems,
+						   MAX_API_ARRAYS_DYN);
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
+				desc_elems = min_t(u32, desc_elems,
+						   MAX_LOGICAL_DRIVES_DYN);
 				fw_map_dyn->ld_span_map =
 					(struct MR_LD_SPAN_MAP *)
 					(raid_map_data +
@@ -230,7 +240,7 @@ static int MR_PopulateDrvRaidMap(struct megasas_instance *instance, u64 map_id)
 				memcpy(pDrvRaidMap->ldSpanMap,
 				       fw_map_dyn->ld_span_map,
 				       sizeof(struct MR_LD_SPAN_MAP) *
-				       le32_to_cpu(desc_table->raid_map_desc_elements));
+				       desc_elems);
 			break;
 			default:
 				dev_dbg(&instance->pdev->dev, "wrong number of desctableElements %d\n",
