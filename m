Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664228;
	b=0tFkV+6WTWzOS93m/FqcCjUCSoQaD8HweW2g6uMw/hOFOGMdW9EcSWUh9lWBdNGAmhR+
	 q5NOhjUkjSqNgtKY8jfINoOdG/Fbt+DEX9XBNrB55z7ekcCow+acYcRqcrTABTK5S6fzH
	 6RjdiUCxkYXC+BsS5Beww6WwgJAHPPpGQrnFxOBMQ5je0Cf8COmGUPjZh8F/6nvr2dpM6
	 OOVxErBEH5Rv7/5ug78CX/KZmeJ1gd47khyCu43ZDtF7szaYMcdP1kg9ManxSvIGFIdVk
	 R3k1s5duYQqU0o9NGobdsc3sqetFWERrFXRiZEvphsT/nAfj//BkZnSPtoOqJvOe5nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uSB4MWCbD7aV8wO2mbtlSM4Dsfo4ab/nzwcF/xsJSww=;
	b=RjFZ8BDXyp/BRXsYZGZe7/RgFUHAWGjWr7ucdqYX23fAbfVvWMXqNJeakQZxUqSALLM2
	 84L0bQx+/aA2F3TjDUcciUTMx6FOpZO64R0EmnRiw4FHypEBPud3aFNOKGuYcF6F51kr4
	 g+R90CpurBVUetianmZNJUymR18fQiHXmoD6D63LW9lERUB5IU+xo22c6bUFEtC5Los5Y
	 fo8Kms6XtnY4ahpqAsh17Js5ehmAzfYHuQncxFDstGVdZsD1BASbGmWGH+MTvWxLzKUmT
	 brIOChqNOOMMJRAxbFcfbqIPSNYW/quleaChUtuarioZZkACtWtNVaIX9HVQHBpYa9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m55ZPbvN;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05A35606A322
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 17:23:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05A35606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m55ZPbvN
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso3722342f8f.0
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 09:23:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796664226; x=1797269026; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uSB4MWCbD7aV8wO2mbtlSM4Dsfo4ab/nzwcF/xsJSww=;
        b=m55ZPbvNh4dcezKQbkHt1kNaf0NLNjk+c4rsOZh/7255BlwGxIQQ2S2/SbT8aPcYpL
         6ZQs+I+vKfgsU7GvgWxEU0QyNnbvpRFIzm5uvshYUz8WpgnSdj2LuomVQ0dJ8nnhowC4
         U1vEQJm7Jsh7vA4Ujekk5KWsMBAj+r7Qk8Hq48I3LYkyDfF4HnoYSmS8wosYiDKD10od
         TIEkVPOO5mt6l/Wimv+WfdBoaKMjZP0rHJ6BcCAXA8zeA+33ziz2yAzDsgQt1LHHtwSR
         FRhFkR89um8UiCfoK/3u/TPYmETwK4J0ybRlXpuW9uY77z+UCe7tWiR6PiIbFrvqJTAY
         Zbfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664226; x=1797269026;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uSB4MWCbD7aV8wO2mbtlSM4Dsfo4ab/nzwcF/xsJSww=;
        b=A88awxb7m28tU/kEemn7Mt1GgCA7O4B+k2bNC/qc+xrn3O8tQJJFIJ2lDI4XpzPh5D
         tEdt6N6USuRh6sIX7Wcao1m8iH73fjOA2QTvdiF4wE7/q5EG5N4RZxLjueV0OSuaQI1B
         6Sk2CEfDNiDWPHsDcFF3YIgCBaJiPK/QkVyKJ14Xlkc/Ux5fV+4QAoFg+a/DwOvwVCBa
         LPwYrpq817yT+LdWUJO1LqzM333Nm3YKuRmRXeuQztJ5QNwJdZz1kmnjP9lkS4Vv9io9
         uz0ZVt5V+tJ9iBj8VcQtAW+jaFX/dcw5o+uPz0PbolCZOXlPeRD+rbVS8ZPZ8EK43CRw
         PzdA==
X-Forwarded-Encrypted: i=1; AL+hErGNDPIFcCOZa3R1KC2U028U7aoeWx3k+U3uc8TmHLTANLpWxbw9ufSy2YMSpyNm7u/zcZYRYQ0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLYRk+gfzfM12dzU7OWRO2TaNWynNz9yxNADXIJxqHINm2yDuL
	Ng6VFQf+1M6TeHCsz+QKmN7tKPFmqh03IbY98tzPKxNTlI3Lto+vkFxb
X-Gm-Gg: AZFdTZdEYRmnj5VMeeuOJz5YrGWuJPaIBUcFILH/yp5PZ8DJV0pOWPe0MfDYw8yIcDY
	5gNy+zprSqUZIyT7u7mSvY4DAzOCUA7oM7iWesRyz+c6YfNuc6QTccX2UvGfhBxW2B22fS3J2Md
	WX2WQ7x5iToVywZqkj8ftNeHs5HyurQsvRLIf4LCxJ695DPN061lS3qUR1eNAmOJSDDMg5TeI/D
	txnAcvd1YAbNGozr6CBhAcluGmtFGDgmiZxIq01RsUQzTXflfMW4BpHxdWRuS/hD5FRIEr23upL
	BF4+seMK5Z3BURI0N9fcGG7PI8pImQ64nfUn5OxArBN+ldkn1+xdOUXXAxtIdEUr9M8Mg+k48j7
	vuYTbVTmAE0GnSGcS6D8rvFbTkpgfQ2/nLo1ZJLADd4OcVjsq0WCQAQrXtwnkSpB4bRlgWclPJp
	W+u0fMO1d7W9+4BSUs34X5MkA0FaV1aBYsE2wx434k9uLoybhbzJtVzVLIl0hb/D1hfZJE2kLrA
	ZwSo/W4rmm97sYq/bFABYTMODc/SSiN+jEypLforQJlBnOOLu5t5U8NqI1pkRVU8HJNhoXkSOkw
	hNMmgjjxdsIJUY+qtKpYiILX6GTOPQ9hZ6g=
X-Received: by 2002:a05:6000:2484:b0:4dc:87ee:2aa8 with SMTP id ffacd0b85a97d-4dc87ee2b03mr3684562f8f.21.1796664226220;
        Mon, 07 Dec 2026 09:23:46 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e1a59a3sm25844985f8f.7.2026.12.07.09.23.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:23:45 -0800 (PST)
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
Subject: [PATCH v3 0/4] i2c: imx: fixes for a DMA write that is not acknowledged
Date: Mon,  7 Dec 2026 18:23:40 +0100
Message-ID: <20261207172344.3616028-1-mehmet.fide@gmail.com>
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
status behind, so that the next DMA read returns 0xff for every byte
without an error (patch 1). It also leaves its DMA buffer mapped, as
every terminated DMA transfer does (patches 2 and 3), and it blocks for
DMA_TIMEOUT before it fails with -ETIMEDOUT instead of -ENXIO (patch 4).

Tested as v2 on a Colibri VF50 (i2c0 with DMA, M41T0 RTC at 0x68), each
round a 20 byte write to an unused address and a 16 byte read of the
RTC. Without the series 124 of 200 writes timed out after up to 1.08 s
and 163 reads failed; with it every write of 500 failed with -ENXIO
within 10 ms and every read was right. v3 does not change the code.

Changes in v3:
- 2/3 split into a helper (2/4) and the unmap (3/4) (Frank)
- Reviewed-by from Frank on 1/4 and 4/4, rebased on v7.4-rc6

Changes in v2:
- 2/3: new, unmap the DMA buffer of a terminated transfer (Sashiko)
- 3/3: check the acknowledge of the last byte the DMA writes (Sashiko)

v2: https://lore.kernel.org/linux-i2c/20261119134225.265242-1-mehmet.fide@gmail.com/
v1: https://lore.kernel.org/linux-i2c/20261113073250.1037215-1-mehmet.fide@gmail.com/

Mehmet Fide (4):
  i2c: imx: do not carry the interrupt status over to the next transfer
  i2c: imx: wait for a DMA transfer in one helper
  i2c: imx: unmap the DMA buffer when a transfer is terminated
  i2c: imx: return -ENXIO at once when a DMA write is not acknowledged

 drivers/i2c/busses/i2c-imx.c | 52 +++++++++++++++++++++++-------------
 1 file changed, 34 insertions(+), 18 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.56.0

