Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753441;
	b=Pv3tazN6wPSK1WECl9H/uom+cWpvpG8QIbbSm7Jv5nKEU0iHXwb2EJ6Vu2l9iiHhvKyl
	 QErcm6+wvs9k0frYhywOdV/H+Q/V+fTJs6Aa4J33x21x0QKlZtazBGH1rr0iDdAjWjeGJ
	 ViynI+6x9wc1gCAzBggnsFX5IyBriN3IkB1O6Suw4qRaWxSJEnK3WJoJjGltt3iHBET/o
	 ilERm6kpshy5VYhm8zWnNTDcTLniruSqKBOcKtCFedcA1ORULCPMhOpJAuAsOQEVgnnw+
	 yMnYAwuueqUDHFzVYmMczSqRRkVWlOsFTMZuIpEd3nUVit+7y6YxnAbAkuNIf1Um0AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NXxas2puShyRC5cLcNXs1HhblJuFeee3PLdc0KlOwME=;
	b=5gyD8kgeGVzCitli9Cqkej8sMxaQsAvVNo15hR08psAhGpniN7+CqDtBU3sV76f9A+sK
	 qbKCea/Y0fqoLodCEsOdnUutGW21Z4DDHYsaS6jWai9PcK3FbzQlco4wD8lFpUBsxeqHp
	 cAHAEEE+OvxD3Gq6F73GHE7ovadja0KWXuNmKHUJqMn7TMjaJkofQjITzcDf8joF4oJYE
	 ko21Yr6t0H7kcRO0AaCmRYxiXdArLuRqSq8lQIDCXF3pGbUyUIAiHHFPhhkStJyZZV30P
	 OqxWcQ4fwTbXrbFv3/OrGAE7SZ4n7g06vt/zVYllvd/1A69wJ+xhd6WE/rMJx1UChGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RTCMNCNV;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5720606A32F
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 18:10:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5720606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RTCMNCNV
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so214385e9.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 10:10:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796753439; x=1797358239; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NXxas2puShyRC5cLcNXs1HhblJuFeee3PLdc0KlOwME=;
        b=RTCMNCNVlnCUBttzZnyRwxOehO2/vC0uUHptrWZ5hTMkl/j+7lpDmhb58CrLxQNcbG
         hI9D4WqZNnhnrT6d2xJtCJQcoqo6pdIntZRzHqpycNwhbKwgFT4ok9yXzsg17yVj7038
         tYym1C23oApYFWIquh7mQN+dSpf7NwOQ3bX6QqhrstEnwtuyLdNs5QYs/OePoK14BbSl
         Px2nAkqZ1fdSqeE9BGm5ngHy2DK4BHH0CUNLJGZFHMNzXtElVZG4yNQZ0lfYPcgrOpqO
         XRd00j4LOvvCQ/eKj8xgebLHF0fg6Gi2BF0ZiHamho/1imq+7LyvDB1K1zMeptfVsZ1r
         fgNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753439; x=1797358239;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NXxas2puShyRC5cLcNXs1HhblJuFeee3PLdc0KlOwME=;
        b=Rb6RSpjpDUd5pTKvAbXc7jP4WFvFWJogsTuw43WsURiDaCNs/GTaXhy3dQUvipg038
         jriid1lhkEEjAH5JgN8XJO+3MBy9F4YlfQPuJpi4cchCF5BhFS31KLlUI+nMDj5fBx9E
         2d5OShYFyH7NU4jyvzcP7v5XnjN+KOugRr4HAEq05wTnJG4/1WxBGe353FqxzOB71xR4
         C37QJzwN7NBKjHuCl14fpGL+/gQY8Ynt4rQvk7RgFs4JqAOVh7gRyjrKId8Li51Z4d35
         EoDWd0Fcc/qg7I9hSsYnhgKvuf3ktd0CtA0ZtDtZpxiEoTBesfmhbrmHDCQuns0nfzas
         Rq+g==
X-Forwarded-Encrypted: i=1; AL+hErGbukcmwqQ92oR67MYr3qYYVziEa4lBbh6mTtEv1HBARmX4lFhtb+mcpom5QOZs1rfv4315TfY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8AKuX7YPbggvJpbNOqjCkRvZxvoRjZ+FzVZkxjaFAqjAoB/U0K
	9SSZJ4m+zivPtNoNIiITNhoDftIWoS991XR3CQZovaGlU90yLKtL5uvg
X-Gm-Gg: AZFdTZe3+LBpVu3qcQHLL2arl2i1KEntQk+QadAOg8PC+q1Nhh+JAec4yOuB6ZdZpCK
	GSZFwZrmiX7W5kjhhNbx4T6zdIk4gKkn+RLEX1kOvH9+jtmDlVX6y2T4smFhEJoDkVJ689EJ3vh
	U9ACz2LZoOg7HrhVenDVDZmClq/ID34mufYJGc6ACfrroZtsKxn3nwt6kIxBBDmSuODYG7e2o9T
	0qEErVv3t/5Bjj4w/TDuH2gd1qpF7C86hIyGE+KnSMo2d01dTG64qzB3U4NMHm6Nxz2wxrAzBph
	B83z6q62viPsnLOtOO6xo/GlqlxU1CTYLwaYHl03KKMaPETXfCisDbHzIu/fXLqJ3ZFGUNePOWQ
	cDCMdhhNx/mm19E+5g1RYRZ4uHYfMfcsWb7BMGvYiyAnGhkaP8VvAiEzkiWcJz3if+6q+SLXBIj
	X6hfMcjMgOhRTTFRagiGsR37w0I1zrPZ+WWAM1y4EQaErOWhRikMbKqiCMQPLNrR3A0tbJKbWT7
	jIBD6lnAcKEjYAerTgS4isuRTAa4MpLruMh5LWxKJbe4HIl1l/V/ZChDryT15bWnhER9ypQ0VPJ
	Z47PRt5N8YgbOlqdBRmzCdrgZxeDG4P5j7w=
X-Received: by 2002:a05:600c:8116:b0:4bb:e5d9:d50 with SMTP id 5b1f17b1804b1-4bc0ed39842mr2871125e9.27.1796753438878;
        Tue, 08 Dec 2026 10:10:38 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ecb97a8sm2446845e9.12.2026.12.08.10.10.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:10:37 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Yao Yuan <yao.yuan@freescale.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH v4 0/4] i2c: imx: fixes for a DMA write that is not acknowledged
Date: Tue,  8 Dec 2026 19:10:32 +0100
Message-ID: <20261208181036.1795541-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

A DMA write to an address that does not answer leaves the interrupt
status behind (patch 1) and its buffer mapped (patches 2 and 3), and it
fails with -ETIMEDOUT after DMA_TIMEOUT instead of -ENXIO (patch 4).

Tested on a Colibri VF50, also with threadirqs: 500 NACKed DMA writes
all failed with -ENXIO within 25 ms and every following read was right;
without the series 124 of 200 writes timed out and 163 reads failed.

Changes in v4:
- 4/4: end the wait only while I2CR_DMAEN is set (Sashiko)
- 2/4: no Cc stable (Frank)

Changes in v3:
- 2/3 split into 2/4 and 3/4 (Frank)

Changes in v2:
- 2/3: new, unmap the buffer of a terminated transfer (Sashiko)
- 3/3: check the acknowledge of the last DMA byte (Sashiko)

v3: https://lore.kernel.org/linux-i2c/20261207172344.3616028-1-mehmet.fide@gmail.com/
v2: https://lore.kernel.org/linux-i2c/20261119134225.265242-1-mehmet.fide@gmail.com/
v1: https://lore.kernel.org/linux-i2c/20261113073250.1037215-1-mehmet.fide@gmail.com/

Mehmet Fide (4):
  i2c: imx: do not carry the interrupt status over to the next transfer
  i2c: imx: wait for a DMA transfer in one helper
  i2c: imx: unmap the DMA buffer when a transfer is terminated
  i2c: imx: return -ENXIO at once when a DMA write is not acknowledged

 drivers/i2c/busses/i2c-imx.c | 57 +++++++++++++++++++++++-------------
 1 file changed, 37 insertions(+), 20 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.56.0

