Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796279287;
	b=h11VNZvI0KOQvpopjblWgTuO9FDLP9Q5auI9rgy8FMfjmXO+4ok3BAPogQch7rq0MyiL
	 DX5IAa7MjNItVCafy0UB7lE61wM3GN8a7wg3HkJP9a80gdNbiDP0TjpxSO3I7xZLfMjQR
	 P0v3xyqydLcAeROPj9H0+PflCVrziMvvGiBFyet01tKnZpuxtZF1A8PIgyO+UnjX3WUzX
	 sYdvlWM07Bvs40E8GcZlAHt2Uco56xET9asQV7EUNDyxGbDIiu4uk28qBFWElB4c26ckf
	 9gXerDD375fq/fsfeangRfFyki7ZAHUglm/WF7cXgtOs5pMf7gcUPdJcrp+05oRXeGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796279287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uajN4zGSrcawkIQSQ6c1QSgsKSPqPl+OJDaWl9IvJSY=;
	b=Asmf06USwFl8jb9dDfzkwbxXSeT89Q0cXrQEp3HRGPwVodXmubmOmeRU/QoGZMp9Y6Bx
	 XvIGkPd6Sj/Sd+ssKsF+H+2oYmrAzqO8okLON9a/UeCfJiBBcq4KII6UEahUNVHr/cZyP
	 oc6eMZmx09O/b4/jwWYUfuC8dihnc9xVHvCgRV5ZA/6Qw5bZ7BtNj2yW/tYzlDxI0JaxQ
	 7uhBCM83v9Bu8QBuXxbv6JwqLJchMfoM0uRT/s6FxvWi9A/jn8SkbeaOXuaVXr1hndOe/
	 l711C4KNW9VmjQLQd+8XVnMHWIogj2ZoogIyPqcWckoYW14BPY3NFA/iDvnwK/U2lOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0OOIqa8L;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6495606A32F
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 06:28:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6495606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0OOIqa8L
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f052ae3c86so76939995ad.1
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 22:28:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796279286; x=1796884086; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uajN4zGSrcawkIQSQ6c1QSgsKSPqPl+OJDaWl9IvJSY=;
        b=0OOIqa8LaS22nW1oiZEleAa5nA74WvkhoEZvO6GiZCacu1Gpwq6anmaCApatHhu9DH
         qGDBKH5SP0T66q/Io1GBlJRWdorC0+d2tHvXaR5P6OUsI/7KbXuAQNcuROjctL821Wpa
         bhe6RWSa9hMm1O5jknt97F/trGHvFTwtVY6IoaqJKCeW741THY/FCUNQ89xl1IcYm51c
         Ex6Ei0HshLYX8uWT2b6DnXe0CuGtEbZkFlgn1zKC9wM7PrXFaa/r1pbPPM/Q2G23MU0P
         Uqjb+cyhOgPj7TUa/wHOFvu9ekL3N2SV79dAyTv1ygCJwwrCp2xsBJh/6DWY75EpCEaQ
         B+tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796279286; x=1796884086;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uajN4zGSrcawkIQSQ6c1QSgsKSPqPl+OJDaWl9IvJSY=;
        b=qunn6xkEQVwiZZ0hjez2H3Khx/HWBRg0ZKYDYgrEnXOchY6Sfs2z5fCtV9CENfIYjB
         w3XNwPdPpcd4Tyd/rTnnCdq045c2+WlBbDimqdW3v+RrI6og8LuQIdUv9GSghkUePOIB
         yA0y4HuyLI/RDOIFh79TKlfMPtVqnESw9cDUWV11R44RTvjdUd5E6QHlTpWp7Kp1SgD0
         f3SxzpmgjOD26/6GaVStBAaHB2dcpvWlP9BZiakyEXRPYqNUquWWBflNuTl1MLOYQryI
         oooLP9gngFStea2M5QnOWzqqF629tBaWfL13lQUeoyZvrJmbAdb4dGAJHA8dAyE9Hs/1
         g4QQ==
X-Forwarded-Encrypted: i=1; AL+hErHlubMzXxL+dc+cXYOkhXZ3uHG9SXuvMe2si9FWONxt30fJIOmAMGetAuOYoDq0zXdLJv58g4o=@vger.kernel.org
X-Gm-Message-State: APuU4Z9SVxVYRJabPzhrCJMZ97nnA+rr0xXdAlhwFD7sz4RaX604WXLB
	PjC2uLMDFDWqhcck6sXnhWXjP8VSCtcsPGIKNFclID+9q+xxqmaWTTM=
X-Gm-Gg: AZFdTZdIOkIhSjV6A5Qz9liQ/yoPOxW+VNx/DX/TBo4fBTTVhH2ZM1as7Svt6esHfT9
	G7xSDI8dVaGHFU41Q/cBjzZYEf47FN9gHRphbCzUYBRvC/E8gcRY8cbCGSFMhYU19QvFiZ6kisi
	A1crq1f1gghM2P9EEoOsDJBaBdxElIJqUL8ADbMXc8hvn6jeDG/M89AGHSQii4QbvG5Ky0qYCuQ
	BrjLr/J02znLzIrhn7vaoCE4Rzh7LfUN+n05WtgaXLyqnF7A/sCMZgSMIgznlFJxxx7OMqJR5fc
	GUXyT6RXzE7RHJnKGhxcS+lhcFpfIQAnA9t8I8rVZBVTRdCmSPukjCKigccW1DCGbhDeQHhN1Yk
	H/HNwUqLkLkfyIM0lvmFpDDX/cbgS/OhwWJNQ4Z0edddi+k11ZLQr+3KAw2za25MjpMj+vxBaxY
	eetzZHMYYk0DK8GLbM2dBEjduciwC4U1FPtqtsXJHce5EUJfKslFylhh/wvdMX+aeAqJRM8ieP6
	ZXSN5sXJ5JmfzrtDXyiP4xyZ0lpolkw3u+F6mXOJ0u5WzP317Dk3KBD9xDndgkNxnhqzvZ4259F
	lWU154ZIVvnscrtGm5HP0YAvQbf5z7uO3Ym/cjTqzxWHIHIdJRmC3RtmPzonUUiz3lLI
X-Received: by 2002:a17:902:ce82:b0:2ef:ed4d:d694 with SMTP id d9443c01a7336-2f03ef3d33amr458734265ad.4.1796279285973;
        Wed, 02 Dec 2026 22:28:05 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:f013:a857:4ef9:f8ab])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1542d2db2sm56326785ad.36.2026.12.02.22.28.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 22:28:05 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Eugeniy Paltsev <Eugeniy.Paltsev@synopsys.com>,
	Vinod Koul <vkoul@kernel.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] dmaengine: dw-axi-dmac: Fix channel unregistration on remove
Date: Thu,  3 Dec 2026 14:28:00 +0800
Message-ID: <20261203032057.d20d61d8715f.dw-axi-dmac@gmail.com>
X-Mailer: git-send-email 2.50.1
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

dw_remove() deletes every channel from dw->dma.channels. The managed
dma_async_device_unregister() subsequently walks that list to unregister
the channel devices. It finds none, leaving the dma<N>chan<M> devices
registered and their chan_dev->chan pointers uncleared.

Devres then frees dw->chan[], which embeds each dma_chan. Reading the
remaining channel devices' sysfs attributes can dereference freed
memory. The channel devices and their per-CPU counters also leak. The
list was already emptied too early before the conversion to managed
DMA device registration.

Keep the channels on the list and only kill their tasklets in remove.
The interrupts have already been freed, so they cannot schedule more
tasklets. The managed unregister can then clear chan_dev->chan and
unregister the channel devices before the channel array is freed.

Fixes: 1fe20f1b8454 ("dmaengine: Introduce DW AXI DMAC driver")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/all/20260727211146.D154F1F00A3A@smtp.kernel.org/
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Based on dmaengine next as merged in next-20261201.
Compile-tested on next-20261104: arm64, GCC 14.2.0, W=1,
CONFIG_DW_AXI_DMAC=y and CONFIG_COMPILE_TEST=y.
Baseline and patched objects built without warnings.
The code changes are the same as in that build.
No hardware or runtime test was performed.

 drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
index 7520c78f55ccf69294fdbc055d683469cf8c3078..cf8c4403d7ddae3bd0f3028098346e9a0a526d33 100644
--- a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
+++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
@@ -1630,7 +1630,7 @@ static void dw_remove(struct platform_device *pdev)
 {
 	struct axi_dma_chip *chip = platform_get_drvdata(pdev);
 	struct dw_axi_dma *dw = chip->dw;
-	struct axi_dma_chan *chan, *_chan;
+	struct axi_dma_chan *chan;
 	u32 i;
 	int ret;
 
@@ -1655,11 +1655,8 @@ static void dw_remove(struct platform_device *pdev)
 
 	of_dma_controller_free(chip->dev->of_node);
 
-	list_for_each_entry_safe(chan, _chan, &dw->dma.channels,
-				 vc.chan.device_node) {
-		list_del(&chan->vc.chan.device_node);
+	list_for_each_entry(chan, &dw->dma.channels, vc.chan.device_node)
 		tasklet_kill(&chan->vc.task);
-	}
 }
 
 static const struct dev_pm_ops dw_axi_dma_pm_ops = {

base-commit: 2e02fb103be058cf8b2fb24112a74a2715e090f0
