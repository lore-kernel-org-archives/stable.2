Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020774;
	b=k2NYWlIeN0T7tfZ+QzWn+lnaDLEx8HYN0KX4OwUMdZ9feEodJaMoK3jmK93VDkTiTV4f
	 a59Ep6pd70QpZQ6PfzUjT4CfnlVYVImOsJh9+ACLwapmfZm+oag8qrZF4dHnJP0bNqgLu
	 2OR3HDRLB+5ue2f87nks93ljxyNJXKYwNd+btesWDGFaLHN2L3H9yTlC7/w3egoCQLME0
	 lyFg12eyRSR3HrsT4vQS9SHrxjV9yq1Y5QdmOanMzw+XRSVcXHnfg9PZ7+f5LlBKaxmxM
	 cB17n4YhRLBqubgFmr4BefFNbyJF/OwarAxQUSIYlh9+Ih6YnPuM2nczWTNkr3NzvlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020774;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=Eq/L5Il42EGUfrX7X+1Ku9q8NgXGYW1WG6W0aId/XXo=;
	b=jY6/SAZ+a9QnXhFGkOsi/1WdxcsejdBhNTg/HmSfouTPnbZDHRTqf4Sh34MeKadSkJht
	 j5jmlPV+TzNuUSleXGbD3TuWsJorLqxroD8EBfiv8X429eLzUIKP6VLH4WzRglXINfo+7
	 Z3h+fzPAdPrE75/SCv/58WrnWpvCeqnqxN/lZi7gSxXl5MvvNcoSAVesfTNzHSa0tYSRx
	 Pr46ECHo9A4Px9cylbL8DFqteZoqKME3jouCMplMfAJ8d8dkiHchZ31Xmau2pH5X30ErR
	 KG7bPPefokMMLE5TRYJAmKn6KlKGychTu5jhXE6DPGXp4/Hqb59gzbJ1JMUb3XBBeFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=F7k4QkYE;
	arc=none smtp.remote-ip=209.85.221.228
Received: from mail-vk1-f228.google.com (mail-vk1-f228.google.com [209.85.221.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3089A606A333
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 10:12:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3089A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=F7k4QkYE
Received: by mail-vk1-f228.google.com with SMTP id 71dfb90a1353d-5f03f54a003so1024540e0c.1
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 02:12:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798020773; x=1798625573;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Eq/L5Il42EGUfrX7X+1Ku9q8NgXGYW1WG6W0aId/XXo=;
        b=De1ha0q3jTXkW2JWyGDQuBP0a+buj8yUwn7aMZyRw8XEBWSOhLqGkjCEp2d04ldEDo
         OT8BNzJgrQkh7nQBMW93Z0PpX87Owx3WBVwHzGLnYIq108XOzruaPjeCfdQ2yNpOUyTK
         +biaeXoYOzHUujvYeOIGjMniupCFR2emcTuaCk83awXDiOKbEmJg/MyH2a9rxR+kAVf/
         cNqNzRcnVYvYGoatrdrboU+9ZLykavNGUAFeSaGKahGtbSOXC2WA945A8aBykDJrYCYp
         anKec22bmFGcDfqSnGb77mAiCgCfk5Izxp4d9b3bfOuPtNXhJ3SsnkpavdDhMSIgnoy9
         XY5A==
X-Forwarded-Encrypted: i=1; AL+hErFBIi85j+MuPBi4bwuI3iNjBbW7ntFmDYcZNBPevdr7KC9OoH6ZUxdGuK7W8ub0S6GJy3iR98U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfUpxvu1SRUc77I1EwgbhiaHt+9RZxQuKdamw2w3EKu3zhx20t
	Xc8waOoHZXFOckkmiU/xQgF4GXgMurIQaT8yUs0lMQkivppwFFF+2zu1PzodS/YpF83RyOR++nd
	8XAkb38iEQN48OBr2sHry0/iQqqlXJmKWx4LaN6aFMGCpmiHAILWjyfJXyM6CB8DEWojTQ6ksDH
	LwfFQ1mZf25+GkcYLdQtYv8AfycdziFOoXrRn0FS/HUx7GJTCSsxTb4GwUD4gv5mJpSoCvPNH69
	Uz2VYVN4wXg3w==
X-Gm-Gg: AZFdTZd0nyW0qILCGpqWUke9Y/DR13LMn425R0RPRC/BtCMtmf3badkloI3vIXNpsi4
	4qPvlmsS2GZ4+xwqJl5MD4Dj6hA+NX04Zhn+Oi4AuKrjZsxmlhxffsMzUnABNRLGbZ90bu6yZf/
	ZKdJ1NGvD68So6uxwnnVTaMUOH6uhy56JK6FLiJZSangJpd02h7Q79CH5DFQL0Wehj04SV1Xvxs
	XI9AUb5oY2CfpPflmh3yPftzwYT2tBvbisox/bmQCsnx43PHJggd9MduqjZHl6uVwaagKr1cP+t
	38XsHBZjmB0YnlnFJstdZjzybjY9ZirwCDh7kIZg89FP5PSyg1IBjvxzU5VgoLlLf9qp+DNB7yU
	S+4/VICLqMVAc4uVpzIhS3XNjuWYPtj/MbJH93tw3ul7DPYurMI310ASPwCdUhnnN+srMjWGxiT
	ZpVIae3pMooVfK2p90mzYmpPaihqOjUrL0Efmq+MfkmcoYzcExLqw=
X-Received: by 2002:a05:6122:2220:b0:5f0:12f8:d4c3 with SMTP id 71dfb90a1353d-5f1f4b93f56mr1751172e0c.5.1798020773155;
        Wed, 23 Dec 2026 02:12:53 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id a1e0cc1a2514c-9a3771fb433sm446494241.1.2026.12.23.02.12.52
        for <stable@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 23 Dec 2026 02:12:53 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f7a4f1caddso177685ad.1
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 02:12:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798020772; x=1798625572; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Eq/L5Il42EGUfrX7X+1Ku9q8NgXGYW1WG6W0aId/XXo=;
        b=F7k4QkYEXNCq6KFduS1muoS8IALlR75+EpSvU6anRDBendoAuD/JHx/c5bZl/yM9tH
         E/O/caYCjTVKJDRwD1t9YKyX9ESvRYTFX4hBKNbn5WRz4uMTbD0yUd7VMAnkwqx2Ijg1
         ht+avsXhw7VolppyAY8mPNFFMNNGcc+0PCF1o=
X-Forwarded-Encrypted: i=1; AL+hErFjynS6AYflMp5Du0DIX6OjSZqo6UcItjp7xg/CzNVjIxzn/sQj4WUrxNXkVzlcLAIoiwTm+R8=@vger.kernel.org
X-Received: by 2002:a17:902:f789:b0:2ed:b7e4:f5b with SMTP id d9443c01a7336-2f7723344b1mr43042765ad.40.1798020771944;
        Wed, 23 Dec 2026 02:12:51 -0800 (PST)
X-Received: by 2002:a17:902:f789:b0:2ed:b7e4:f5b with SMTP id d9443c01a7336-2f7723344b1mr43042615ad.40.1798020771447;
        Wed, 23 Dec 2026 02:12:51 -0800 (PST)
Received: from dhcp-10-123-20-109.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f789e4669dsm18166995ad.32.2026.12.23.02.12.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 02:12:51 -0800 (PST)
From: Sweeti Vandure <sweeti.vandure@broadcom.com>
To: linux-scsi@vger.kernel.org,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Shivasharan S <shivasharan.srikanteshwara@broadcom.com>,
	Chandrakanth patil <chandrakanth.patil@broadcom.com>,
	Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 10/12] scsi: megaraid_sas: fix DMA/memory resource leak on probe failure path
Date: Wed, 23 Dec 2026 23:52:14 +0530
Message-ID: <20261223182216.16251-11-sweeti.vandure@broadcom.com>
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

Memory allocated during probe is not freed if a later probe step
fails, and the PCI driver data is left pointing at the freed instance
on that path.

Free the memory on the failure path and clear the driver data. As
megasas_detach_one() does, stop the watchdog and shut the controller
down first, so firmware no longer uses the buffers when they are freed.

Fixes: 9c915a8c99bc ("[SCSI] megaraid_sas: Add 9565/9285 specific code")
Fixes: 229fe47cd046 ("[SCSI] megaraid_sas: Add Dell PowerEdge VRTX SR-IOV VF support")
Fixes: fdd84e2514b0 ("scsi: megaraid_sas: SAS3.5 Generic Megaraid Controllers Stream Detection and IO Coalescing")
Cc: stable@vger.kernel.org
Signed-off-by: Sweeti Vandure <sweeti.vandure@broadcom.com>
---
Changes in v2:
 - Stop the watchdog and shut the controller down, as detach does,
   before freeing the DMA buffers on the probe failure path.

 drivers/scsi/megaraid/megaraid_sas_base.c | 162 +++++++++++++---------
 1 file changed, 100 insertions(+), 62 deletions(-)

diff --git a/drivers/scsi/megaraid/megaraid_sas_base.c b/drivers/scsi/megaraid/megaraid_sas_base.c
index 89062d4084be..50bf6e8b0ff2 100644
--- a/drivers/scsi/megaraid/megaraid_sas_base.c
+++ b/drivers/scsi/megaraid/megaraid_sas_base.c
@@ -136,6 +136,10 @@ static int megasas_get_pd_list(struct megasas_instance *instance);
 static int megasas_ld_list_query(struct megasas_instance *instance,
 				 u8 query_type);
 static int megasas_issue_init_mfi(struct megasas_instance *instance);
+static int megasas_wait_for_adapter_operational(struct megasas_instance *instance);
+static void megasas_flush_cache(struct megasas_instance *instance);
+static void megasas_shutdown_controller(struct megasas_instance *instance,
+					u32 opcode);
 static int megasas_register_aen(struct megasas_instance *instance,
 				u32 seq_num, u32 class_locale_word);
 static void megasas_get_pd_info(struct megasas_instance *instance,
@@ -7495,6 +7499,85 @@ static inline void megasas_init_ctrl_params(struct megasas_instance *instance)
 	INIT_DELAYED_WORK(&instance->hotplug_work, megasas_aen_polling);
 }
 
+/**
+ * megasas_free_adapter_dma_resources - Free DMA/driver memory allocated
+ *	after a successful megasas_init_fw(). Shared by the
+ *	megasas_probe_one() failure path and megasas_detach_one() so both
+ *	free the same set of resources.
+ * @instance:		Adapter soft state
+ * @pdev:		PCI device structure
+ * @release_bar_cmds:	true: also call megasas_release_{fusion,mfi}()
+ *			false: caller already released the BAR-mapped
+ *			queues/commands itself
+ */
+static void megasas_free_adapter_dma_resources(struct megasas_instance *instance,
+					       struct pci_dev *pdev,
+						 bool release_bar_cmds)
+{
+	struct fusion_context *fusion = instance->ctrl_context;
+	size_t pd_seq_map_sz;
+	int i;
+
+	if (instance->adapter_type >= VENTURA_SERIES) {
+		for (i = 0; i < MAX_LOGICAL_DRIVES_EXT; ++i)
+			kfree(fusion->stream_detect_by_ld[i]);
+		kfree(fusion->stream_detect_by_ld);
+		fusion->stream_detect_by_ld = NULL;
+	}
+
+	if (instance->adapter_type != MFI_SERIES) {
+		if (release_bar_cmds)
+			megasas_release_fusion(instance);
+		pd_seq_map_sz =
+			struct_size_t(struct MR_PD_CFG_SEQ_NUM_SYNC,
+				      seq, MAX_PHYSICAL_DEVICES);
+		for (i = 0; i < 2 ; i++) {
+			if (fusion->ld_map[i])
+				dma_free_coherent(&instance->pdev->dev,
+						  fusion->max_map_sz,
+						  fusion->ld_map[i],
+						  fusion->ld_map_phys[i]);
+			if (fusion->ld_drv_map[i]) {
+				if (is_vmalloc_addr(fusion->ld_drv_map[i]))
+					vfree(fusion->ld_drv_map[i]);
+				else
+					free_pages((ulong)fusion->ld_drv_map[i],
+						   fusion->drv_map_pages);
+			}
+
+			if (fusion->pd_seq_sync[i])
+				dma_free_coherent(&instance->pdev->dev,
+						  pd_seq_map_sz,
+					fusion->pd_seq_sync[i],
+					fusion->pd_seq_phys[i]);
+		}
+	} else {
+		if (release_bar_cmds)
+			megasas_release_mfi(instance);
+	}
+
+	if (instance->vf_affiliation)
+		dma_free_coherent(&pdev->dev, (MAX_LOGICAL_DRIVES + 1) *
+				    sizeof(struct MR_LD_VF_AFFILIATION),
+				    instance->vf_affiliation,
+				    instance->vf_affiliation_h);
+
+	if (instance->vf_affiliation_111)
+		dma_free_coherent(&pdev->dev,
+				  sizeof(struct MR_LD_VF_AFFILIATION_111),
+				    instance->vf_affiliation_111,
+				    instance->vf_affiliation_111_h);
+
+	if (instance->hb_host_mem)
+		dma_free_coherent(&pdev->dev, sizeof(struct MR_CTRL_HB_HOST_MEM),
+				  instance->hb_host_mem,
+				    instance->hb_host_mem_h);
+
+	megasas_free_ctrl_dma_buffers(instance);
+
+	megasas_free_ctrl_mem(instance);
+}
+
 /**
  * megasas_probe_one -	PCI hotplug entry point
  * @pdev:		PCI device structure
@@ -7653,6 +7736,19 @@ static int megasas_probe_one(struct pci_dev *pdev,
 	if (instance->requestorId && !instance->skip_heartbeat_timer_del)
 		timer_delete_sync(&instance->sriov_heartbeat_timer);
 
+	if (instance->adapter_type != MFI_SERIES)
+		megasas_fusion_stop_watchdog(instance);
+
+	/*
+	 * Firmware may still own the DMA buffers and pended DCMDs set up
+	 * by megasas_init_fw(). Quiesce it, as megasas_detach_one() does,
+	 * before the buffers are freed below.
+	 */
+	if (!megasas_wait_for_adapter_operational(instance)) {
+		megasas_flush_cache(instance);
+		megasas_shutdown_controller(instance, MR_DCMD_CTRL_SHUTDOWN);
+	}
+
 	instance->instancet->disable_intr(instance);
 	megasas_destroy_irqs(instance);
 
@@ -7668,9 +7764,10 @@ static int megasas_probe_one(struct pci_dev *pdev,
 	if (instance->fw_crash_state != UNAVAILABLE)
 		megasas_free_host_crash_buffer(instance);
 
-	if (instance->adapter_type != MFI_SERIES)
-		megasas_fusion_stop_watchdog(instance);
+	megasas_free_adapter_dma_resources(instance, pdev, false);
+
 fail_init_mfi:
+	pci_set_drvdata(pdev, NULL);
 	scsi_host_put(host);
 fail_alloc_instance:
 	pci_disable_device(pdev);
@@ -8007,8 +8104,6 @@ static void megasas_detach_one(struct pci_dev *pdev)
 	int i;
 	struct Scsi_Host *host;
 	struct megasas_instance *instance;
-	struct fusion_context *fusion;
-	size_t pd_seq_map_sz;
 
 	instance = pci_get_drvdata(pdev);
 
@@ -8016,7 +8111,6 @@ static void megasas_detach_one(struct pci_dev *pdev)
 		return;
 
 	host = instance->host;
-	fusion = instance->ctrl_context;
 
 	/* Shutdown SR-IOV heartbeat timer */
 	if (instance->requestorId && !instance->skip_heartbeat_timer_del)
@@ -8082,63 +8176,7 @@ static void megasas_detach_one(struct pci_dev *pdev)
 	 */
 	megasas_destroy_debugfs(instance);
 
-	if (instance->adapter_type >= VENTURA_SERIES) {
-		for (i = 0; i < MAX_LOGICAL_DRIVES_EXT; ++i)
-			kfree(fusion->stream_detect_by_ld[i]);
-		kfree(fusion->stream_detect_by_ld);
-		fusion->stream_detect_by_ld = NULL;
-	}
-
-
-	if (instance->adapter_type != MFI_SERIES) {
-		megasas_release_fusion(instance);
-		pd_seq_map_sz =
-			struct_size_t(struct MR_PD_CFG_SEQ_NUM_SYNC,
-				      seq, MAX_PHYSICAL_DEVICES);
-		for (i = 0; i < 2 ; i++) {
-			if (fusion->ld_map[i])
-				dma_free_coherent(&instance->pdev->dev,
-						  fusion->max_map_sz,
-						  fusion->ld_map[i],
-						  fusion->ld_map_phys[i]);
-			if (fusion->ld_drv_map[i]) {
-				if (is_vmalloc_addr(fusion->ld_drv_map[i]))
-					vfree(fusion->ld_drv_map[i]);
-				else
-					free_pages((ulong)fusion->ld_drv_map[i],
-						   fusion->drv_map_pages);
-			}
-
-			if (fusion->pd_seq_sync[i])
-				dma_free_coherent(&instance->pdev->dev,
-					pd_seq_map_sz,
-					fusion->pd_seq_sync[i],
-					fusion->pd_seq_phys[i]);
-		}
-	} else {
-		megasas_release_mfi(instance);
-	}
-
-	if (instance->vf_affiliation)
-		dma_free_coherent(&pdev->dev, (MAX_LOGICAL_DRIVES + 1) *
-				    sizeof(struct MR_LD_VF_AFFILIATION),
-				    instance->vf_affiliation,
-				    instance->vf_affiliation_h);
-
-	if (instance->vf_affiliation_111)
-		dma_free_coherent(&pdev->dev,
-				    sizeof(struct MR_LD_VF_AFFILIATION_111),
-				    instance->vf_affiliation_111,
-				    instance->vf_affiliation_111_h);
-
-	if (instance->hb_host_mem)
-		dma_free_coherent(&pdev->dev, sizeof(struct MR_CTRL_HB_HOST_MEM),
-				    instance->hb_host_mem,
-				    instance->hb_host_mem_h);
-
-	megasas_free_ctrl_dma_buffers(instance);
-
-	megasas_free_ctrl_mem(instance);
+	megasas_free_adapter_dma_resources(instance, pdev, true);
 
 	scsi_host_put(host);
 
-- 
2.52.1

