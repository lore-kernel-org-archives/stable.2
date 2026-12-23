Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020765;
	b=tGJj3hvavx7HCHnFqUDOxRcaBKr8FXIKXazrf/a1uGsNeM+l7+UJ0I5uvNGkO5vEFidp
	 mo8V0S46ifWncYicJqZfE8wxGUnCWpgFneGeXD67mBhAduqjyBO7yUnDQiQ6V9xq8WXPI
	 uvyg84TQ8YZNOT2FMEJ76VfRRBedAG+tMHKUFfqKLtYw8+CBiVxatjdJ3eeW6Uher8oaY
	 cp0qr88vY3fCKaI4reGOc1JTaOwG8UuRcztutAiShMPR/7ZXD8izInRyiD/TgjmBTxz1X
	 pVHyL5j3e5uWqu6e40c2leGCIdzLmC+r9Qdu+svOELfYx9DeAEzpQsLx/WAafJb6ifw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020765;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=/aPT3uEEaLgdKJGb4TainrZY2umG+4mz3t6+8iV/EF0=;
	b=VFau/g6V33rCNd7mDoSvVSYnsVRJmRr5THnooZwTVDLeE8q7GZ1I6WXU78ooFkuZKAQA
	 akHInCIRGG2XUCiYdhpQX4NAzVF+4QKtaJuaB0ml/mJBsSVPdREEFoJvE8qis1vW57WKd
	 Z5EateqLZcU1GIE0PYlg0ny7KzVUSJyy5tZqkdbR7Atip0m3gaXWQj/Mn/zO5HgRnhW2Q
	 PcJtz6+qaVFSdLX5sNCRwG91IlMH3CconKJDQemGdMonIItImgdfiJTikiebQkda33Rm1
	 B78mH/yJ8FqhA+Ptne4zU/rK1Mxq57R7Wb5Nrv9VzYG8P4R7G4lFo+8amGsKXLa/9Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=gDI57RV1;
	arc=none smtp.remote-ip=74.125.224.99
Received: from mail-yx1-f99.google.com (mail-yx1-f99.google.com [74.125.224.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA2D4606A334
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 10:12:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA2D4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=gDI57RV1
Received: by mail-yx1-f99.google.com with SMTP id 956f58d0204a3-681fc99628bso1474864d50.1
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 02:12:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798020764; x=1798625564;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/aPT3uEEaLgdKJGb4TainrZY2umG+4mz3t6+8iV/EF0=;
        b=ekSvC7wwaojGoLKQjzy1MSXmTZrZb5LoxEVhhf4dqK34QECz87KFF/6AtLIRmyRrHR
         379XN+aMxQHpquKXfwYP/2JUMPgYBkCTkzWqNDkfdjwGhWdJUS/OQbeBupmRJCscT93l
         WrUr85C5IuZNNQuUiuxyYMvIktCaNMgA89bWWQhbR1k3WnHRzBRsNz1zHpwvSdVzgXkj
         I54PWZlI8oGpnyfpcCnnUB2IvEk0E4XzhqVt+dtlr5Ql1IqR84nWsaFNmyUqxNNcw74w
         3b3Zzdiet2WaDAO6sSefCDOUzqbdtLHralfrNdgExsiBi/KZcAbwzssup7cCUidXSywC
         pIfA==
X-Forwarded-Encrypted: i=1; AL+hErFhbgXK5l73Xs0HPRKrGEh8BrDGgsQytUNo1pZpgR+nCD0cJXjpDBEULETS0W/QUeEKr57FO/U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcmMiW+OlPV5GfLxnbwg5GbBioYgZPbgp2f8H99M1X7+D3enDv
	n452hKVKrhCjnsU7ytc7+qiLLDmaZHZM32+2BDxJ4wP4OPMVOKOH0UQpHaFhRFUNfuMKP7NZrRZ
	KvUVfHDIRcinDBC+wcJcF3qwHhXpejISCLrSY/d1ZjYJWZZOmvQrsb53cw/c+/Fw67wDNaEOULp
	5Gw6cyU9Thvcnti854h0KE+2Yn+op0ctUn0VKDSeZVvqGaNVpF/QPU4lJn9kD0JlQYYoMidyWQv
	aiIaDauHUHjVw==
X-Gm-Gg: AZFdTZeY4XJpu9aREV+rmpLnYDhnfHJhnOuyD6rep9C12KSeGBAAHNldam6Cxs7HiKS
	nGpQ571PDPde+9jic1jXcn84wSUxvWzHyLcoEXFliJfiwu0nnz73WWB1BrX8p+2xRQwyIvLgkQg
	gOjuvDhkHOevPWPzTtFZORZed2am6M69Q53g17UulXsIURZ9IVHDkQA4fd06gOtFh9zX+HFj/kU
	FRgfd7Aa8ac8W1x/pPrGu3eYLGbS5C4+CRmMypcusITHDP0XJtMhDpzvqKLc0mcDAQOMCGZxh0/
	hJryyP8m9e+/w+Mn81Yv4AHjQmLVgztc1R5rDXgxyylAPrm8p4gGv1/4biEikmVS/ZcdV/bEJv9
	Gh4b4U8Smeueiknnks4HpV56uObWWeCYcOdZQTIToRZTCePA4VP4VV1x7L/vlXUQ9bdseDB9sSO
	LH8gjN5u5GrsNnFkvvBQEYJV6Iuj508wtfRf5lhHBfX5BvoJarjLs=
X-Received: by 2002:a05:690e:400c:b0:682:45f:6df9 with SMTP id 956f58d0204a3-6820eb72629mr1756618d50.38.1798020763492;
        Wed, 23 Dec 2026 02:12:43 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 956f58d0204a3-681d94bda8bsm448929d50.31.2026.12.23.02.12.43
        for <stable@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 23 Dec 2026 02:12:43 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f51aeea895so24699595ad.3
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 02:12:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798020762; x=1798625562; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/aPT3uEEaLgdKJGb4TainrZY2umG+4mz3t6+8iV/EF0=;
        b=gDI57RV1o4AGuMK4ZeHY0vdU3I1Bgf1izuG4sjN5LhO9XEzMD1MmUsI10yxyGCUzwi
         O+pcHNqTG0+i5QzSrvJlL3JXn84yHhHk6ZLPWXI+lzI8m2uEWFj9Q8sdtvG929E3oyzI
         9M8pOUh3IzaSMMc8FDLxzHFizaqdmMyXEkHGM=
X-Forwarded-Encrypted: i=1; AL+hErFeoMm03YW5Ahyw/UoDYEm7vPd4y0f+OU5TZyUzu+U8NB43wlWjMRnBVCR+8MrR+MMToU8LNC0=@vger.kernel.org
X-Received: by 2002:a17:903:948:b0:2f7:31f2:4819 with SMTP id d9443c01a7336-2f7722ff833mr44708515ad.14.1798020762442;
        Wed, 23 Dec 2026 02:12:42 -0800 (PST)
X-Received: by 2002:a17:903:948:b0:2f7:31f2:4819 with SMTP id d9443c01a7336-2f7722ff833mr44708325ad.14.1798020761976;
        Wed, 23 Dec 2026 02:12:41 -0800 (PST)
Received: from dhcp-10-123-20-109.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f789e4669dsm18166995ad.32.2026.12.23.02.12.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 02:12:41 -0800 (PST)
From: Sweeti Vandure <sweeti.vandure@broadcom.com>
To: linux-scsi@vger.kernel.org,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Shivasharan S <shivasharan.srikanteshwara@broadcom.com>,
	Chandrakanth patil <chandrakanth.patil@broadcom.com>,
	Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 08/12] scsi: megaraid_sas: fix debugfs/DMA-teardown ordering use-after-free in detach
Date: Wed, 23 Dec 2026 23:52:12 +0530
Message-ID: <20261223182216.16251-9-sweeti.vandure@broadcom.com>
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

The debugfs raidmap file is removed after the memory it exposes is
freed, so a concurrent read in that window can access freed memory.

Remove the debugfs file before freeing that memory.

Fixes: ba53572bf02d ("scsi: megaraid_sas: Export RAID map through debugfs")
Cc: stable@vger.kernel.org
Signed-off-by: Sweeti Vandure <sweeti.vandure@broadcom.com>
---
 drivers/scsi/megaraid/megaraid_sas_base.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/scsi/megaraid/megaraid_sas_base.c b/drivers/scsi/megaraid/megaraid_sas_base.c
index ef35d6d795b5..89062d4084be 100644
--- a/drivers/scsi/megaraid/megaraid_sas_base.c
+++ b/drivers/scsi/megaraid/megaraid_sas_base.c
@@ -8069,6 +8069,19 @@ static void megasas_detach_one(struct pci_dev *pdev)
 	if (instance->msix_vectors)
 		pci_free_irq_vectors(instance->pdev);
 
+	/*
+	 * Tear down debugfs before freeing the DMA/driver memory it
+	 * exposes. megasas_debugfs_raidmap_open() stashes a raw pointer to
+	 * fusion->ld_drv_map[] in file->private_data; freeing that memory
+	 * first (further down, via the ld_drv_map/ld_map loop and
+	 * megasas_free_ctrl_mem()) while the debugfs file can still be
+	 * opened or is already open lets a concurrent read() on
+	 * raidmap_dump race a use-after-free. debugfs_remove_recursive()
+	 * blocks until in-progress fops on the file return, so removing it
+	 * first closes that window.
+	 */
+	megasas_destroy_debugfs(instance);
+
 	if (instance->adapter_type >= VENTURA_SERIES) {
 		for (i = 0; i < MAX_LOGICAL_DRIVES_EXT; ++i)
 			kfree(fusion->stream_detect_by_ld[i]);
@@ -8127,8 +8140,6 @@ static void megasas_detach_one(struct pci_dev *pdev)
 
 	megasas_free_ctrl_mem(instance);
 
-	megasas_destroy_debugfs(instance);
-
 	scsi_host_put(host);
 
 	pci_disable_device(pdev);
-- 
2.52.1

