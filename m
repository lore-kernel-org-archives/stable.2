Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020784;
	b=svELIfvWnt6XXQwMCC69Uyx9or6kdSKgjKz6M82+BBBZYKE0sUR9NreX1AnyV7v8JJgp
	 rBQVs6Gxn2XqUR6BlI/zi4PvzSOCkAvR0atMekmSCP7n/ZK2/oZgZIBByFaRvvIPqll/D
	 py88QFvhKto478a8PVR1w/ggwrZC3g9yeMNmwFVb2P4y6PeDeabnYCilq9FglwLiudOvZ
	 F6xWnfkld7eOo6h5FoYdVjwp7M87jePZbgRMcPSGeBKikTkY9MIVij3R0NDsvt9CYBI5h
	 QZCcjHIlTBUDyupkJYTkn3L++vmDwjuYBBPxZPHNJH8KQpj58zhm1QkIy40xT4NeiIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020784;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=AWHfbIH1JoQaoM0WmqNrXE5G+XzTBGM9iT3UTTemsqs=;
	b=Y5c+An2EjWYIfUNc7gHGKIVAcxs9EMjm1532rvVvbs07sppHIMlu126Hz6aXHdcAZVf9
	 0vJ/hFDsomE+pAl0xmJ4S8IsH6UF+zf37K9Q7Jk+/KPZJ0B8Cu8LaFj+t5FwBQ8rf4Uom
	 spRJoZgJVoe006RjOg2zJk1LDGYHQFjrHvScb7WGMIWK7qM8/531uxD8lpkWU4hdbsljH
	 BBaM0V3WVXyzQZZ+EUE/cl2qZYababKZ0J6zNcOTREASZL/0bSm8B3GoBDiYIOvCDSRjZ
	 dVtWBgYUxfLrZcP5clnKvGH36wmxgrzgiNF+67nD7vcYZWZwaK/j1lKOrpuc38RHmiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=dBNCqOrM;
	arc=none smtp.remote-ip=209.85.216.99
Received: from mail-pj1-f99.google.com (mail-pj1-f99.google.com [209.85.216.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89C21606A31A
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 10:13:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89C21606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=dBNCqOrM
Received: by mail-pj1-f99.google.com with SMTP id 98e67ed59e1d1-3bbce259cf9so881100a91.1
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 02:13:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798020783; x=1798625583;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AWHfbIH1JoQaoM0WmqNrXE5G+XzTBGM9iT3UTTemsqs=;
        b=o2He17R2LJqyRoFGQCiKXJf6NUM1vldAEJpdMx6b/Pl4toNxhhCO0RX4u0q8X8vSc9
         XT/pNNqLUBM+Xhlk4heS0FA3fSKuS3a4Q8X88izfGfepdEMnM6LXwZLO72aFIoPDFF8b
         hG7XdzPU6jCKLtoxSgghOOsYjlyxjO0DZPzQbhhLxv4Vk/ChrNjkd3JCx1Yv8gkbnlf9
         QvPESZUEt9OgI+pYjNhMIDGslPy9u7M8clLvLwMtg7lcWMs0fP4C0LVaDMHSf9GSDsB7
         3tvjTU42KHmPGIVZ2iJkPd8AB0YDS6RsOzL7lxA7hfgGFeAZARf4zIoTEsvSsJrlxTdy
         JqgQ==
X-Forwarded-Encrypted: i=1; AL+hErHVDwtRagADJXHA9xrP+EqhWv0goUuRHBAbrPGAzaUlXLtnXwU0PjtGxuS8U3kOUlcRBBk2OWk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAhLRfPNBrpajU/BzAP/EMEnedwQkRCF9BKqxs3x9b6KJIRQjz
	ZIBLxfmokG9qQRCidrQ4bB+Plitgdv72QbydNV0/z6s6Do958mwL2yLsTqzIaq/fQXTyhTQms89
	DGdGRThNl302iEDcfeOXOgWs7Nw1D6vRilHa89sQTHCJrEi++7CTGOu2elwelccguwW6acU/avh
	8rx/Rk+u5m4JlDEZur7HbLuHnHbJ0GEzOVpcJqytmv5OjPSW6BKN5Wxs92YMYXvrHJDsqBd+uSH
	amcglWC/PqHNQ==
X-Gm-Gg: AZFdTZf31CJlZO+0MQLc3WD1xD0XjrGldJqxbtKPAezn07eg4YTaXt0X3KcR1TP8KHd
	fayS9GqtEcenxxcokLYZyLBhuQQVLyhrdkU08ck++gye0V0bGPkA0Ppj1ZZUA/4AzlEfhfcy1w2
	JpQh3thUTKyiFX13dn0TV3CZ6d2dQeMoT4nUTBg6PF5LTJ+su2xOzEuYdwGYLzHwyLutaGsFarb
	HTE0P/TryQ85PdTSjG8ELi33Tzd+P1fR11HPnjf1pp44mRjcG5mcSOCj1VPvngc/Dfht81VP51m
	qGULI3TErAAtSod7akO40OsH2o2CQj3ndxnWgxp+glrhq0onVYXOzfh/AXpaFaeiIu5wO82fioA
	jD9g6uBhn4MhXvnHtI/Q1WojD94UjTbWpoxRgTwe59igyThQWbP2pAR8JnsiD/643mkL1Ls9Ili
	MIcI3XOcabotlQPIqg94QwY+D6+kFEX0ewc6LyjN0nYWpFp3BD
X-Received: by 2002:a17:90a:dfc4:b0:39e:6c68:fd91 with SMTP id 98e67ed59e1d1-3bbbb7d49femr2653448a91.38.1798020782577;
        Wed, 23 Dec 2026 02:13:02 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bb730ad631sm6241073a91.0.2026.12.23.02.13.02
        for <stable@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 23 Dec 2026 02:13:02 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f1a5506329so17840495ad.0
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 02:13:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798020781; x=1798625581; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AWHfbIH1JoQaoM0WmqNrXE5G+XzTBGM9iT3UTTemsqs=;
        b=dBNCqOrMwbgvx/9p5xQGoO57/fcStQ6fyiEj1Y+18ga9m1QZ2YHpzaB4zTTsT1Hsnz
         /3bFbq/IlN+aKUzCNGvtXfjMc+8hOiYX/uk/HXgdT6V0WraC6Btl/UtY/iOu46wYS0BW
         kBwf74bD5gx6AT9mhQVbDx5WL9ReiBDSSymKY=
X-Forwarded-Encrypted: i=1; AL+hErGPfvDtUaJw0ZfXn5MWNfZFhDVNrWUm/9C51omoUULmplc/tkuU2QQhc3S8Dg5a2DDJd2p25pQ=@vger.kernel.org
X-Received: by 2002:a17:903:22d1:b0:2f7:6018:ce1c with SMTP id d9443c01a7336-2f7658899e9mr43467505ad.12.1798020781015;
        Wed, 23 Dec 2026 02:13:01 -0800 (PST)
X-Received: by 2002:a17:903:22d1:b0:2f7:6018:ce1c with SMTP id d9443c01a7336-2f7658899e9mr43467375ad.12.1798020780492;
        Wed, 23 Dec 2026 02:13:00 -0800 (PST)
Received: from dhcp-10-123-20-109.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f789e4669dsm18166995ad.32.2026.12.23.02.12.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 02:12:59 -0800 (PST)
From: Sweeti Vandure <sweeti.vandure@broadcom.com>
To: linux-scsi@vger.kernel.org,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Shivasharan S <shivasharan.srikanteshwara@broadcom.com>,
	Chandrakanth patil <chandrakanth.patil@broadcom.com>,
	Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 12/12] scsi: megaraid_sas: validate host_device_list count before use as loop bound
Date: Wed, 23 Dec 2026 23:52:16 +0530
Message-ID: <20261223182216.16251-13-sweeti.vandure@broadcom.com>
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

The host-device-list rescan loop uses a firmware-written count value
directly as a loop bound without byte-swapping it or checking it
against the buffer's actual capacity, so an out-of-range value drives
the loop past the end of the allocated list.

Byte-swap the count and, if it exceeds the buffer's capacity, ignore
the device list but still run the PD and VD channel scans, which do
not depend on it. Read the count with READ_ONCE() and re-check it
against the index on each iteration, since the buffer is shared with
the device list query and can be refilled while the loop sleeps in
scsi_add_device().

Fixes: f6fe57310811 ("scsi: megaraid_sas: Add support for DEVICE_LIST DCMD in driver")
Cc: stable@vger.kernel.org
Signed-off-by: Sweeti Vandure <sweeti.vandure@broadcom.com>
---
Changes in v2:
 - Use dev_warn_ratelimited() for the invalid count message.
 - Read the count with READ_ONCE() and re-check it against the index
   on every iteration, as the buffer can be refilled while the loop
   sleeps in scsi_add_device().
 - On an invalid count, ignore only the device list instead of
   returning, so the PD and VD channel scans still run.

 drivers/scsi/megaraid/megaraid_sas_base.c | 26 ++++++++++++++++++++++-
 1 file changed, 25 insertions(+), 1 deletion(-)

diff --git a/drivers/scsi/megaraid/megaraid_sas_base.c b/drivers/scsi/megaraid/megaraid_sas_base.c
index 50bf6e8b0ff2..524484ebb4e4 100644
--- a/drivers/scsi/megaraid/megaraid_sas_base.c
+++ b/drivers/scsi/megaraid/megaraid_sas_base.c
@@ -8920,6 +8920,7 @@ void megasas_add_remove_devices(struct megasas_instance *instance,
 	u16 pd_index = 0;
 	u16 ld_index = 0;
 	u16 channel = 0, id = 0;
+	u32 count;
 	struct Scsi_Host *host;
 	struct scsi_device *sdev1;
 	struct MR_HOST_DEVICE_LIST *targetid_list = NULL;
@@ -8929,7 +8930,30 @@ void megasas_add_remove_devices(struct megasas_instance *instance,
 
 	if (instance->enable_fw_dev_list) {
 		targetid_list = instance->host_device_list_buf;
-		for (i = 0; i < targetid_list->count; i++) {
+
+		/*
+		 * count is a firmware-written __le32 field in a DMA-coherent
+		 * buffer. Used raw as a loop bound it is never byte-swapped
+		 * and never checked against the buffer's actual capacity, so
+		 * a firmware-supplied out-of-range value drives the loop
+		 * below to read past host_device_list[].
+		 */
+		count = le32_to_cpu(READ_ONCE(targetid_list->count));
+		if (count > (MEGASAS_MAX_PD + MAX_LOGICAL_DRIVES_EXT)) {
+			dev_warn_ratelimited(&instance->pdev->dev,
+					     "Invalid host_device_list count %u; ignoring the device list\n",
+					     count);
+			count = 0;
+		}
+
+		for (i = 0; i < count; i++) {
+			/*
+			 * The buffer is shared with the device list query and
+			 * may be refilled while scsi_add_device() sleeps below;
+			 * never index past the count it currently holds.
+			 */
+			if (i >= le32_to_cpu(READ_ONCE(targetid_list->count)))
+				break;
 			targetid_entry = &targetid_list->host_device_list[i];
 			if (targetid_entry->flags.u.bits.is_sys_pd) {
 				channel = le16_to_cpu(targetid_entry->target_id) /
-- 
2.52.1

