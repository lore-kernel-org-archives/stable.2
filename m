Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749028;
	b=ZccpCiJI/FwofJ7HMJNxHwKng8UTPCpFgbWf9zVR9t2me3s5E3BBaw8czVfzcaevcNqB
	 1bFNJvTDwr5g+9/zY8uLhMkW19hOGZT6hcbl6v6Vy4t6IEr3d60/j1efNTryYIVMBdwqB
	 k2FsTziEEyVJu797egmsLT3LTjoMassLkjOH8d5jF5msLP5IxTOiU4h4G8HV258sKSect
	 TUIi3wzp0qbMH7zXUgoHqNAdwX4LF7xPXXB9Fr0LM7JDmbXXUmv+ZI6LKNgWpNDGc0oQA
	 sUbCPT4poYQ5wa8hPA9DfN0wCidrx30iYbUWDR5PD7gl7tCCCSzwi7bt51bdsNF5R2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4GJGKrCjx8oX9XTNscX6uADS1ONErFtFFPx9e4CssvQ=;
	b=pczjyQykOrZec5/XXFrcH6uv4LqNCFfJzAhzkNUYUHZXB/G1l9DfZTxlgFAGcdlMTjWy
	 Ha9HYYFaLiPZR0yv/Wp1STa+4pl966O8zwD7rWzHQWHw/Z92r2dGjY1e4AUp5A72BEXI6
	 rgN6yFn8U9FuE58k1wNAe/7n6BKA6IU52PK20cwm1QEmGLbTSIVRedZiiwm0b/XYncNxO
	 fIfp4H4Sugmeltt6w2rWXTt7AD02Vud5pVk+0Wc2ca5qkWFUpD0pSKARe7gapZoSMOsgf
	 a+QOQPRdKOPOOdhwm+UA+pt2KxYVNTSjdy8X9bO/Tkm4wLEQtHlxak9pH5G3t0IIyPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X97YrSxQ;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C422F606A31F
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 20:30:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C422F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X97YrSxQ
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-15ea896ddc8so10056689c88.0
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 12:30:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798749027; x=1799353827; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4GJGKrCjx8oX9XTNscX6uADS1ONErFtFFPx9e4CssvQ=;
        b=X97YrSxQRzAhsJjfZk5r81M2Eg+WaAWV3+l6YO06U85OffYxvnsTKvH76+Qo8vdKwp
         VXoDzSid/GNAJZaWQUtiQIL21pKLxRw0OP57AxsLy7TBUMelimlMtBpsb9T6/fDGdnuR
         08do0HNO+EnzhM37l7EWKigKALbGywGrJLhNE/yj/h6Dl9oJglVd6bj/Zohia5Oh4YFm
         nIy5KJMMMZJ6Ku5A/l0PyEfm78KUOJKCgWnsGcPUjD7fdrxK0Grm4aTTgw3M3MHMKbRD
         Oxa8cjJwk5OYK1EhHqDQLErYixBeP/cMLIZ7ETohkbr865CREIWnmbxdXKw8koa5Y1xX
         fHUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798749027; x=1799353827;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4GJGKrCjx8oX9XTNscX6uADS1ONErFtFFPx9e4CssvQ=;
        b=TTlXCMXnLgoV7+7/PiSPikVGkbW8Wb3F6Yxiqk1QfVCnX75kBQuExCw4YLsjfjPB+m
         ZO4a834Y6e6pSyj1VMclyTbBLP43Dgk2TXoX4lOwyxWIJFeaHnhfoWIp9ktaRdTFeuvT
         9px2udbVYq9Ol+vo3rYL+VBbnvWEhXMfgc9JYtdJ0DW1ujASNTGQyIHnd2wKqw8oXb2I
         YmZoLw7cgATb8j++xIz0YDkIZHIlxtkALw75FGFKszAa+wd4f3z+6AXYsEKGnvYRfRzi
         NY3ZRnxsG0rsLlLyoGQ6mn5TKmCTAlaWeY+5HzReenDLeyrUuZpnHrPYvIYeWBS0TdIt
         xmVA==
X-Forwarded-Encrypted: i=1; AL+hErH/MHvKpwA6Zlkl6RVdBheJuaaNvf8J0K6xVD+9B6DVkuREUjYZ7eoGvxeZ/F7T+ZsxSPL82lo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEM6hI+iYg2x0EkRDP29/BqNNIJdTlxm7kY4jSj3DVoHq5uMuFV
	DPgkzfSQIDFUctKxvJ0u1kVE4pAs+yJTn6Lt2oRfiIzeMjWYdPXrAc9aeaGoxjb/IUg=
X-Gm-Gg: AZFdTZeourGUxLbg6kTFyk4lDwfrmHjZA3gRXjfWhOEfa9wSWgMG9ENEdztXXqe9fdo
	nqw6ObAi5XqzRHqigTcfnH7KX7iSC+x8yCbBofuWdp86Lp77xYtaE8SvFrdFyQXFt/tuEQMbTuG
	2N+LGgaKYzvAtjUD60m6uOpAxnarm+1yWf/LGF+JEJC69rzsBbbhZtmaX3q2uxqerfR/3ku4WUN
	yJuJJw5m97QPshiYSI/WrmbcmycJaUpQBNU7pjWMU82u09/tX0YeBU/M+6Tcl23L2kcstvs+9OR
	NgRB0fQOhDwGGQYfcCukYGEvCfGvCjycDHImORd21XWnFvPrDbwRgEICFvM3m8PTC9LDGxaKxsV
	FiBwJPdJSZ3xMoBJc00K6K+M15nct2LLymD50fRDGxOvXjduDAYM8yRDoZG7tsYsSO+reACKZNY
	/9N4ZlmLZVPkdN8Mbhpb51G4CPF2lzGgzZPIk5oErxVERTCe9ohwKoMbMS0WkrI2E6myg3whLCZ
	r3kMNDtTSPiTedHGypM67rVk2f70b3Ao7q+PLalvmVa+T+U6sEjRHoWfVY2HcD100hBwak8OEd+
	OTtWfamMRWWsWAqSdIoHBb+WAA27H3cgvXc=
X-Received: by 2002:a05:701a:cb94:20b0:1b6:21d7:4140 with SMTP id a92af1059eb24-1c9b893cfadmr28180507c88.28.1798749026784;
        Thu, 31 Dec 2026 12:30:26 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm110632061c88.6.2026.12.31.12.30.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:30:26 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: Alvaro Karsz <alvaro.karsz@solid-run.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	virtualization@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] vdpa: solidrun: free virtqueues before unregister
Date: Fri,  1 Jan 2027 04:30:21 +0800
Message-ID: <20261231203021.3227293-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

snet_vdpa_remove_vf() calls vdpa_unregister_device() before
snet_free_vqs().  The vDPA device release frees the containing struct snet,
so the subsequent snet_free_vqs() dereferences freed memory.

Free the virtqueues while snet is still alive, then unregister the vDPA
device.

Fixes: 51a8f9d7f587 ("virtio: vdpa: new SolidNET DPU driver.")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/vdpa/solidrun/snet_main.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/vdpa/solidrun/snet_main.c b/drivers/vdpa/solidrun/snet_main.c
index 3e2cea1..afe1ab7 100644
--- a/drivers/vdpa/solidrun/snet_main.c
+++ b/drivers/vdpa/solidrun/snet_main.c
@@ -1104,8 +1104,8 @@ static void snet_vdpa_remove_vf(struct pci_dev *pdev)
 	struct snet *snet = pci_get_drvdata(pdev);
 	struct psnet *psnet = snet->psnet;
 
-	vdpa_unregister_device(&snet->vdpa);
 	snet_free_vqs(snet);
+	vdpa_unregister_device(&snet->vdpa);
 	/* If IRQs are allocated from the VF, we should free the IRQs */
 	if (!PSNET_FLAG_ON(psnet, SNET_CFG_FLAG_IRQ_PF))
 		pci_free_irq_vectors(pdev);
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

