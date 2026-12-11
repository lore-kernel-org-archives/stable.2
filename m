Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953753;
	b=V2oDV11Di8ZnJytd6TV7pYePXysEBwpmW0dwdkt0IluI7z6teD6FprUkxP7ww2ZMGoa+
	 w4xK7wU6USSzFgAai/bBXVwQ1xTkL0JzSPJM2NW1j531RxpS84l94kL8/tLWSMkFvNzFN
	 ROWEhGR+P/hnjZdcVSMu9KLRZ31AGOpXnwEcEkKCwkzqk6pXY46aUQotytW0DhNYklkpd
	 yWh+ioswN8/iDYwdyN3w6NhZRZ4eRBup7e4qdqe/Nz6j6jPw7eVTuG2je0C5zMVHFcYn4
	 khWZDxCj/PjBQ4otNc1XSH1pEx4QSVxl63bhmPneR6hvWmdXK4TzT25hcHHZUyBUqrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ii5aur3RzcHbZQo/53ADHhfkbnZ6JrOIsM97uO395jA=;
	b=ycovSI1i6kgidgnaxAjH3TpkYHZxSL2A5QsCwBBpspYQ6ydWewlcHz3/7fGyA22mkMmy
	 VznOwnvyOUd5Nys0xVxuAGpX9w7ppbhFI7rAF+wZD5HznjzmACJ0ETWZR9iq0X6PMKp4i
	 FfYvNluhEDdPgeqHp4NZJbQCKrB7GJp8xWDzEUg0OlMvnBNgdnpM9ynOl4YOAp974EoCv
	 3u7PBdjcjCqPKPei2eR1wYnRt7HolxGvlnuNfkF0GVl3DE3s7JMpeOM3lmrc0ZaOIOsh/
	 8dTPVakMANpqfP9+XZ/KMhz5wC+tY4bRIrRnUI3Z834U951GpsR4fjszo77WkGaGAtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MjYtnWug;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB81D606A327
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 01:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB81D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MjYtnWug
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38692f62b22so347666eec.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 17:49:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953752; x=1797558552; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ii5aur3RzcHbZQo/53ADHhfkbnZ6JrOIsM97uO395jA=;
        b=MjYtnWug7oLnB2xWQK4yNMLb4+oQXf1mY3wvLv/v/pcNdfRYAf+6zMiWPxOv59IVaF
         Bi+2lWpnn4h/Jq79bQWsPc1gX/9gtAFDaisMhZkiKBOzuHz9AkuHxQqeeUkIFEy4EZuY
         4eIhlaKVjYICl+1fIQoYQ10BUhWbG/t0IrxvUi4SzQos5LMJOS7TEKXfd/F4K9B8K23N
         7HcSBHzxdD4xQsOTcHnMROE9gJ3waHcrFSlCT8OA5StB+EDpxybtIciwYH58hGaocNUB
         jRwBAe3DD1sU9RvBkZbuRw2Q5nZ8XRIhOuwbOYu8H0ornCga2D7ZW/QvuquN/xQ7D6RB
         bDCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953752; x=1797558552;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ii5aur3RzcHbZQo/53ADHhfkbnZ6JrOIsM97uO395jA=;
        b=uHBxUDs+8cLW8P9Q9PJTkR5dgfn2xdZBkDyoHmP4OfDNXBvLny5mXcp0AQa6gROfZg
         xr2eJdsbRJDNcHLk3pd2tOnW6yI1/7QjCFsREhkSrUb9NB3jzwWAUUi4EmI7FRChaeWF
         n/DQ23nAspHxZ/va1+5CwoYmS8QzIhaMEmQFKbJJLIwKKc5iEo2frusvkHsu/3r2oVbo
         /SEv9yPHnaLMvEKBcSkkRfUfOmGZy2ogvpQLMznp8VA7S0M7G3HCta4DwqVV53oLrfb7
         OrLfw2O8WAbAWpia99kV7GEbT34dh1kdu5W7X6nNxdAf9rex0WowLhu5gpdlPaBZHQaJ
         16Gw==
X-Forwarded-Encrypted: i=1; AL+hErFj657XALuV1Oga1ndt5z8SSavPpTmGaahKacIokBuf2e2bB5x/PxiXIrbfRx8hTYcqSbnavy4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOE3rVekfiC0+E0MzVMytiqv5Qk3gdubyzCIxUAVbTAiY8GcUj
	Pznkq6wFRCMHDE7OWh3wOtVgerZToyrMNue8STvPJ30igfoThIP4YWI1
X-Gm-Gg: AZFdTZefGUxhOTyiQ07qmjEkm/TnvVIVsa1zAtHfLMX8LXMzf9NpKzhp2zoYeeUTbWA
	uWR9T0oiQ3B2lXsU1KvqI+kjMlHNgEctgTZ0OX+2/xMc7dEvfre3LzdW5PZEbFxfhTyIjUkXOUA
	5YvrwyWsf3GylOy/b+aJtx5pUPg/PN9nDy1cC1PCvV/zZvjGPnm+Hb+pDv3fJ1/pNqMKivUMWpT
	UYd4toid20EVchnSEHU+w3/42FnDPJ+NOQUlMer2GeT212zsTtG5yHaF1gs3c4h0yrFy0HZyb9o
	Il5nkh4oDDGWy2X36RPpkFoPTbxRzEopy0doxzahWAFvCPlSLzsQjeA75FP7qLKVneKFkVY+6N9
	rnTZHpqITvUtxFKSm32K8yM4WMECwOHFfbAd/xyqkCUnU4e0Sjqog8kFDbnthm4ha/+Uv+RlVFp
	/Fvo4qh1mKpMGy03XQB8rTRwnKrsNcJxvPXoG6j6XAXxLy9yGy+fuuDeRTN8C2FwN0HmFSOdGAS
	i4WK5ZIohJo7uWwU+8MjFasQbH6VLiEdDEyKqcUcbIsYzH7BMEZC49X3AZQDhDffsBP08ACDIey
	hLbwLsJhod3ZRPqePXOvanZmVbiIcVKUswPFvg==
X-Received: by 2002:a05:7300:7fa6:b0:369:fbc1:89c2 with SMTP id 5a478bee46e88-389e35ec4d5mr1139383eec.8.1796953751990;
        Thu, 10 Dec 2026 17:49:11 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e776d434sm473944eec.13.2026.12.10.17.49.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:49:11 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Ryder Lee <ryder.lee@mediatek.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>
Cc: Rob Herring <robh@kernel.org>,
	linux-pci@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	stable@vger.kernel.org
Subject: [PATCH] PCI: mediatek-gen3: Fix inverted max-link-speed comparison
Date: Thu, 10 Dec 2026 17:49:06 -0800
Message-ID: <20261211014906.2957119-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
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

In mtk_pcie_setup(), the controller capability check tests
`max_speed <= err` instead of `err <= max_speed`. As a result, a valid
max-link-speed limit lower than the controller maximum (such as Gen2 on
a Gen3 controller) is silently ignored, while a speed higher than the
controller maximum is accepted and programmed into pcie->max_link_speed.

Invert the comparison to `err <= max_speed` so pcie->max_link_speed is
only overridden when the requested link speed is within the controller's
supported capability.

Fixes: ade7da14954a ("PCI: mediatek-gen3: Add support for setting max-link-speed limit")
Cc: stable@vger.kernel.org
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/pci/controller/pcie-mediatek-gen3.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pci/controller/pcie-mediatek-gen3.c b/drivers/pci/controller/pcie-mediatek-gen3.c
index e2fb6e372..970efdcf1 100644
--- a/drivers/pci/controller/pcie-mediatek-gen3.c
+++ b/drivers/pci/controller/pcie-mediatek-gen3.c
@@ -1205,7 +1205,7 @@ static int mtk_pcie_setup(struct mtk_gen3_pcie *pcie)
 		max_speed = mtk_pcie_get_controller_max_link_speed(pcie);
 
 		/* Set max_link_speed only if the controller supports it */
-		if (max_speed >= 0 && max_speed <= err) {
+		if (max_speed >= 0 && err <= max_speed) {
 			pcie->max_link_speed = err;
 			dev_info(pcie->dev,
 				 "maximum controller link speed Gen%d, overriding to Gen%u",
-- 
2.43.0

