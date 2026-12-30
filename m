Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639873;
	b=BO6QPr96kt80GF8FEBl5TgFDC4j6tUe/V8uiwS3rUWkQyRBzmUU4q/ORgiYhOAybdSxt
	 ND6EhwLJJfiw7VKmV7cXkYYhsOQaruea2BLX/M8YJt85nf2YrqKPfTAnQH9TENXR8IAt0
	 ZEnXVoi5KeFlKGlu6f9x14h+8oAicVxSQu+5Vfz6uS0IrqD+2sHViljiGManmzb2B0SCt
	 VG46daXxdAIKsF3WwFAOa3xoZA4yxBemiV/6eDApHQERmXF6/YDCpBTNzOBaec+8blUpD
	 h01mGze4I8tsZQ0MrsQmWqadtsp74R/wd1tdmzr8h8Dedic+YylWsjpU+6kt1bix1pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VRTYXMg0ycqZd6Wk3Wt6Y3/7H5XGDssj/etV3pr+ijQ=;
	b=wRBpv0AJ2rBpdtqyCw94zxo2jJ7nmjMif0nlK4anPKrIdpAyR37hO1s1bE+APkxrJkoU
	 zvKd79MxWSXaiH0lvNjQmpgcPxyXbQXxgZ/xNm055E/L2NEPnvwv9Vir07VOgjvyzwMLp
	 JPcc2Nzoaxs/rJYJqDPBfj1L+L+x7NSHBHtkovJ0dWfGC816u116TO8yPKBgHlts8Tnj1
	 X2gX01HnDUW1FPDHtldk8/oDD5ZaUZDwT/sVom9Bnhh2L6E3TFOLHlhVN0tpQkzPyOael
	 02nzxo2Wk5Sw4Xpv54N+6p2WeziwnbEh4Xg2XCs2ZSNLfVHs9be/PBYTuLw+hHPDSIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rLJAwPWv;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9EBF606A335
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 14:11:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9EBF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rLJAwPWv
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8f29820c39fso2240121b3a.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 06:11:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798639872; x=1799244672; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VRTYXMg0ycqZd6Wk3Wt6Y3/7H5XGDssj/etV3pr+ijQ=;
        b=rLJAwPWvZcTqrs3XI+cdcKBszfNw/Ze6qcWYOSCWZ5yDZICdg/qrjP6p+TuZsGa8Lo
         4HpszW6eLwc+FPRN3LDG9pAkj5gjskubDCka+dUjjK9kbFXjEZbItdLfYBrSpf/Kuu0e
         kQZOfm/PouWt0W8DTSP/jvseR9+aZdUXqJYtj7wIQ615/diU5DmMQcbB5FJMu3G8PDsS
         2CslHulImguZChKULRco5tTMU6Ynlo7WL445W19FeZjlMpsyTJFquByswFNBLkUHb+ie
         TpA2GgmM0418RtRQFLbYH5gBtVNhENjhKt2R76WrEvoTxhgF/8NSswJGrOALIwVgSCtN
         Ewtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798639872; x=1799244672;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VRTYXMg0ycqZd6Wk3Wt6Y3/7H5XGDssj/etV3pr+ijQ=;
        b=NIFqg8OlBRYnhJ1KgiTZbX1ZxLErUa08Ii7/S+OSU+5f5sx2DUeduLDLArgPej2p2Y
         Ai9Ele4nRDMrXYnt5+3UCdO+k/dJRW6z4/TKXMjzSsoHX2Pis8GaymBhqGEtIpc+ic9y
         O5xSXQallhUndj3UdJqYe033RiUMwDBrcKV5FsuEgpFEBVH7BZ9qmlduCEmIfDOYuToT
         0v9b6jDQoI6vXol+oYmsyagvkZ4iHzXIM5ejXjb1AJmvAZwZVwpPHCWTy09ZN4YfxKfo
         4dKoljyCQSWH/YzpHhoGN3pbcRreaU1cUOjDLr0ax14LtUGgrmhuhWlGmxTy4IDw7WlV
         zvrw==
X-Forwarded-Encrypted: i=1; AL+hErFyP+GwHipxXUeuUukJnY9PjtTb+Fa1leSji33PDlMDT9dMqQP8IQGxfaEraxSNkgIRP40pp3k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFB9/HgV2GodPnaNirnLX26h1lXA6DEiUuN5xj8g6pwuU3zGHm
	Kg0phMBfCHPUgApvcb7hrOCQC9Tpsa6evItN2NqUdbbLi/qBzXPD1Io2
X-Gm-Gg: AZFdTZd2tJHdqRR7OgGGmJIUZSJ11R9UsgS+TNwnkmGvTEkfSbFAsfTpnaZv64EbVLi
	fctwcYy99ry4cVBAwWdG6kSBG3tMaINDnjlEH1RnvUEFQHr0sq9pQkb8JlHLyRvK+vE7ToZFlSJ
	ZPz26zUB8HzFaRMSbh/nrcPFc3Tdq/OMeaM/9ZCKyvbRv7wWxO1M0T4/IC8WZW/MR7enkqEORob
	vIwB1+gHuOGPisEjJRNfuJjCxLj+IW+sBCAD87tFkbNF6mTuTMOY/aQ1O4mM8RMRuSoAYuyf2rl
	Y+3jwCGdDApiZG8mYRIx53M8ku3qD/IYtJDiqryAJkXV8MUg/7mH3lHf4fO1In7z3QRYmZMFuTF
	46hnMNoVecCjnZuPr3QQIoJ0YR2oMci+R/EVyq320e/ImfPwKkGn3kNSgu4di+I4Kz4lw01I6FY
	DhfEFd/6qYOZH9LUOJj3GIAZr2Rxu6Z+l+fOs97vKZ+UjfGs8s+cN5yYeTgD66Pj6qdaGWSOJJx
	Za4/ZN6bTbha2oGdc65fX8scYc4Oye6m3h7fgE2pWALgOhENJpRM2he79P/ddoASXCn5o9bc+vz
	QXO5RTIWrnxx6f2Ubeyt6wJcOviyvdayfqIwlcByke9tzCpSWDHAiaQowV77/qcS8xRIsyNX+/g
	EwbMqp7jWYWSAX1Gs6aPJgyoCqg3VE4yz
X-Received: by 2002:a05:6a00:f87:b0:8f2:3cdd:b8a9 with SMTP id d2e1a72fcca58-8f274b9f4afmr18709746b3a.6.1798639872104;
        Wed, 30 Dec 2026 06:11:12 -0800 (PST)
Received: from localhost ([223.166.247.34])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623c3d8sm23886048b3a.14.2026.12.30.06.11.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:11:11 -0800 (PST)
From: Liang Hao <haohlliang@gmail.com>
To: mani@kernel.org
Cc: kwilczynski@kernel.org,
	kishon@kernel.org,
	Frank.Li@kernel.org,
	bhelgaas@google.com,
	cassel@kernel.org,
	den@valinux.co.jp,
	kees+treewide@kernel.org,
	lpieralisi@kernel.org,
	dlemoal@kernel.org,
	linux-pci@vger.kernel.org,
	Liang Hao <haohlliang@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] PCI: endpoint: test: Flush posted writes before outbound unmap
Date: Wed, 30 Dec 2026 22:06:14 +0800
Message-ID: <20261230140614.18128-1-haohlliang@gmail.com>
X-Mailer: git-send-email 2.54.0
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

CPU WRITE/COPY still have PCIe posted writes in flight when the outbound
mapping is torn down, which can drop them and fail RC checksums.

commit 08cac1006bfc ("PCI: endpoint: test: Use pci_epc_mem_map/unmap()")
moved unmap into the loop but kept a post-loop delay that no longer
covered the mapped window. On the CPU path, read the last byte of the
mapping before unmap so the non-posted read flushes the posted writes
first.

Fixes: 08cac1006bfc ("PCI: endpoint: test: Use pci_epc_mem_map/unmap()")
Cc: stable@vger.kernel.org
Signed-off-by: Liang Hao <haohlliang@gmail.com>
---
 drivers/pci/endpoint/functions/pci-epf-test.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/drivers/pci/endpoint/functions/pci-epf-test.c b/drivers/pci/endpoint/functions/pci-epf-test.c
index 2fa3c63c6958..0d4056e36337 100644
--- a/drivers/pci/endpoint/functions/pci-epf-test.c
+++ b/drivers/pci/endpoint/functions/pci-epf-test.c
@@ -351,6 +351,14 @@ static void pci_epf_test_print_rate(struct pci_epf_test *epf_test,
 		 op, size, dma ? "YES" : "NO", &ts, rate);
 }
 
+static void pci_epf_test_flush_posted_write(void __iomem *addr, size_t size)
+{
+	if (!addr || !size)
+		return;
+
+	readb(addr + size - 1);
+}
+
 static void pci_epf_test_copy(struct pci_epf_test *epf_test,
 			      struct pci_epf_test_reg *reg)
 {
@@ -419,6 +427,7 @@ static void pci_epf_test_copy(struct pci_epf_test *epf_test,
 			memcpy_fromio(buf, src_map.virt_addr, map_size);
 			memcpy_toio(dst_map.virt_addr, buf, map_size);
 			buf += map_size;
+			pci_epf_test_flush_posted_write(dst_map.virt_addr, map_size);
 		}
 		ktime_get_ts64(&end);
 
@@ -617,6 +626,7 @@ static void pci_epf_test_write(struct pci_epf_test *epf_test,
 			ktime_get_ts64(&start);
 			memcpy_toio(map.virt_addr, buf, map_size);
 			ktime_get_ts64(&end);
+			pci_epf_test_flush_posted_write(map.virt_addr, map_size);
 		}
 
 		dst_size -= map_size;
@@ -630,12 +640,6 @@ static void pci_epf_test_write(struct pci_epf_test *epf_test,
 	pci_epf_test_print_rate(epf_test, "WRITE", orig_size, &start, &end,
 				flags & FLAG_USE_DMA);
 
-	/*
-	 * wait 1ms inorder for the write to complete. Without this delay L3
-	 * error in observed in the host system.
-	 */
-	usleep_range(1000, 2000);
-
 unmap:
 	if (map_size)
 		pci_epc_mem_unmap(epc, epf->func_no, epf->vfunc_no, &map);
-- 
2.54.0 (Apple Git-157)

