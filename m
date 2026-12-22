Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874024;
	b=skgUxWPn5swSRBadeAaLmV+/CG4+fotSX7N+VmtUgxGMc7Vt/L+4lfU5dEE40GaLV1PX
	 ZfmzNXr5UUc1p5dLcW9iFcE8jcfYCm4+5YfW76fTo7Pj+7q0ZUNdHcIzDqVJzrE/7riCI
	 0f/FcX7OzrL4tC2W5Qkv8ede12+z0OOtX2cWRNMO1n0pIcJeGvYw0kOFC1VUWQiX850SI
	 ytejVlpLEACaeP0uWDFr2F70UPUnovFBLogQoJEDP7txqLPT3mY5AdFw/YF4ynws/zB30
	 Q8aWgAsznzqxPSQsiTbGtD74r5SWRF0W8H1nni4AVIYte3+w0g2tLbv+ZUdjHgaESjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874024;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=ZevwR5MNddz+ZCj24QVX3IfRdccr+laXImmsAHGJAEQ=;
	b=0n0O8/rsv2IGH1llt8vD03sLUQyzo5j9wnkIR3jR0hIzlEr9OnHQ4Zh7Z0aseV/N4NDb
	 bOHdK2PHSg2rZp14kaFh+gVK52o9G9HQYNxuZdw8wvkzncp9NyqQBHcwcwGSfUM0GgFR2
	 MPk/J4aDhBncyRlY4Ng9QJNtnIVbf/LZipeAaLiHZq32TQPh5TFglWhXPvug0MqyrBQ98
	 Tbjejq8PmtgppsmiiZTQ6Kzx7g8HVEv942O9TpQZ96cx07cIuJybzA2hHGahp3p3TbO06
	 P83ehXMX1KQ5SXMC/XobTBqwcrIay5nT2FTZZb08PzQUH3NMJy6MVQEtI9eLA80XHfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=BwvET7m7;
	arc=none smtp.remote-ip=209.85.210.228
Received: from mail-pf1-f228.google.com (mail-pf1-f228.google.com [209.85.210.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62F0F60D8AE4
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 17:27:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62F0F60D8AE4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=BwvET7m7
Received: by mail-pf1-f228.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso3070223b3a.2
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:27:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797874024; x=1798478824;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZevwR5MNddz+ZCj24QVX3IfRdccr+laXImmsAHGJAEQ=;
        b=ggLFIU/uzcGl9P6t3l826dzU/WlnDWB6q5ycRIzHogDr8DnQxj1x35I9PhqC5nF7wG
         JqykOOhyLXcKzuuIp6Lf9aZCdqHge5LKBalB+UciPA15qCaQ6WRhLKeKbEifY1Kc5EvQ
         zSr+z3lK+EpgmrC3Pt80tfoSkQt7DuWTd7kxHlFi49jVYM5LQK6ni167wg4eltw9cye1
         5jjTGH42SIfEYoc+pTrq4GiztCqG47QrDzbJWVOGDIV0c8s3MdtjrgDcQXYU797D2Heb
         NUs17Kx5r3Lx4CdNoSKAAcWc1WsyTO+ZwFwRWyPC+rB7d0eioMLDOQ/2XJf7r7q64NKe
         6FLA==
X-Forwarded-Encrypted: i=1; AL+hErHMEMVw50McV3eiIeFRynPYljysKlXoxV2UMmgqV+3G4b0VWUy9dwCsJABbsULrT7hsoEjXyVg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYclwaA27rLY0ii35OJVk66U9nCaODQVv56Renc5FzKQjJvYJH
	W9/6+t38qvwzEFLAFGoy5HOG2XMwxonYQ36BQl1F6bXLBoNAU83+a087g2YPdq7zmzMKAjktFEU
	aNQ4Qn3NQfyjiJl9MiLz4VHHryPY+RNSuS5WX5DvhdesmzqnLDmzcgnXfsQ3s0lvPNujHI8Sj1G
	jwqDSwSVcZr5Mo75Az9lmfZb95S88t/BhhIO5Ci0FZpcHyvv1QqFcQaK0HToNFVvEwaehpMoRUA
	bDy1ChGKaQrzQ==
X-Gm-Gg: AZFdTZfMmQEH2B8TWghAbj9MTQ3TJKaBZPAsENlLWT8Nba6rWKjNbLrypMO5zwrzJqY
	cg4MQDxW89CM1LN1ks2bbHhAds5y7yWZvtPPnIT4ROnKRYEzHe2J8tYuQNC3SmPRhbXCM45AL7I
	B3WnijV8ba4OuPUu0iJpOCcXh8Fsojin2gXY0i8xTmwQj30WO+zzcj66YhrwbXeHBIt382771FS
	5hBRYMyMbz9t3j5fl+g9GKBrGMYD6lBhL2/IXHgO2s1fch3QcsQNOSG3RmNZdWDrUZ7sm/y6SdW
	g5EiaIhrs1sVKGlfZ9PnYYSU5jzyf/1XHhIcuAJwaaknXgKaejznUE2O+AmS/XV6zkD3qd2Y0ck
	owLCS4n7S1qJtiZzt2ZEPjCo4bTPkqDxVFPFRVaMdUyCLZL+naEXdTwLl5BzcupXnaht5mxP1Wu
	xE+umGY3l0nByPW+2yPoUME7RP9oDUTgb0fRokUAj3INTwNNJ5nIw=
X-Received: by 2002:a05:6a00:174c:b0:8e2:37b3:cb5 with SMTP id d2e1a72fcca58-8f245da902bmr6026506b3a.4.1797874023569;
        Mon, 21 Dec 2026 09:27:03 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id d2e1a72fcca58-8f246273ee2sm162154b3a.7.2026.12.21.09.27.03
        for <stable@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 09:27:03 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-30bcb065bfdso6203928eec.0
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:27:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797874022; x=1798478822; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZevwR5MNddz+ZCj24QVX3IfRdccr+laXImmsAHGJAEQ=;
        b=BwvET7m7XK0poRDroBsl1Tw+WzDi8smbhUJ67Hjn6QEl2OXDP5LvmtP9iqvmQBSxn7
         Wh8xmW327eL4zHAovNvKAZaOEYFQf0oopDHOHOuy9AzQSJ83Hihu6I2ZhpWzPc+E+e7x
         5i3jsE8m83Bq+QjDCOEQDV7k8j5dZfPsCK8jA=
X-Forwarded-Encrypted: i=1; AL+hErGoE3sbek7XYNQs1HrnFrcAy7FqC+QnaU776SasIX4LgJHAmfIPyxNRpabj56SdTMGPJjfZ3nE=@vger.kernel.org
X-Received: by 2002:a05:7023:c9e2:10b0:1ba:9ee4:112b with SMTP id a92af1059eb24-1c14ef97258mr7795692c88.17.1797874021842;
        Mon, 21 Dec 2026 09:27:01 -0800 (PST)
X-Received: by 2002:a05:7023:c9e2:10b0:1ba:9ee4:112b with SMTP id a92af1059eb24-1c14ef97258mr7795645c88.17.1797874021199;
        Mon, 21 Dec 2026 09:27:01 -0800 (PST)
Received: from dhcp-10-123-20-109.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm15997222c88.2.2026.12.21.09.26.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:27:00 -0800 (PST)
From: Sweeti Vandure <sweeti.vandure@broadcom.com>
To: linux-scsi@vger.kernel.org,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Shivasharan S <shivasharan.srikanteshwara@broadcom.com>,
	Chandrakanth patil <chandrakanth.patil@broadcom.com>,
	Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>,
	stable@vger.kernel.org
Subject: [PATCH 10/12] scsi: megaraid_sas: fix DMA/memory resource leak on probe failure path
Date: Tue, 22 Dec 2026 07:04:58 +0530
Message-ID: <20261222013500.1464892-11-sweeti.vandure@broadcom.com>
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

Memory allocated during probe is not freed if a later probe step
fails, and the PCI driver data is left pointing at the freed instance
on that path.

Free the memory on the failure path and clear the driver data.

Fixes: 9c915a8c99bc ("[SCSI] megaraid_sas: Add 9565/9285 specific code")
Fixes: 229fe47cd046 ("[SCSI] megaraid_sas: Add Dell PowerEdge VRTX SR-IOV VF support")
Fixes: fdd84e2514b0 ("scsi: megaraid_sas: SAS3.5 Generic Megaraid Controllers Stream Detection and IO Coalescing")
Cc: stable@vger.kernel.org
Signed-off-by: Sweeti Vandure <sweeti.vandure@broadcom.com>
---
 drivers/scsi/megaraid/megaraid_sas_base.c | 144 +++++++++++++---------
 1 file changed, 84 insertions(+), 60 deletions(-)

diff --git a/drivers/scsi/megaraid/megaraid_sas_base.c b/drivers/scsi/megaraid/megaraid_sas_base.c
index aed9f5446544..8499cc131387 100644
--- a/drivers/scsi/megaraid/megaraid_sas_base.c
+++ b/drivers/scsi/megaraid/megaraid_sas_base.c
@@ -7491,6 +7491,85 @@ static inline void megasas_init_ctrl_params(struct megasas_instance *instance)
 		INIT_WORK(&instance->work_init, process_fw_state_change_wq);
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
@@ -7666,7 +7745,11 @@ static int megasas_probe_one(struct pci_dev *pdev,
 
 	if (instance->adapter_type != MFI_SERIES)
 		megasas_fusion_stop_watchdog(instance);
+
+	megasas_free_adapter_dma_resources(instance, pdev, false);
+
 fail_init_mfi:
+	pci_set_drvdata(pdev, NULL);
 	scsi_host_put(host);
 fail_alloc_instance:
 	pci_disable_device(pdev);
@@ -8006,8 +8089,6 @@ static void megasas_detach_one(struct pci_dev *pdev)
 	int i;
 	struct Scsi_Host *host;
 	struct megasas_instance *instance;
-	struct fusion_context *fusion;
-	size_t pd_seq_map_sz;
 
 	instance = pci_get_drvdata(pdev);
 
@@ -8015,7 +8096,6 @@ static void megasas_detach_one(struct pci_dev *pdev)
 		return;
 
 	host = instance->host;
-	fusion = instance->ctrl_context;
 
 	/* Shutdown SR-IOV heartbeat timer */
 	if (instance->requestorId && !instance->skip_heartbeat_timer_del)
@@ -8084,63 +8164,7 @@ static void megasas_detach_one(struct pci_dev *pdev)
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
 
