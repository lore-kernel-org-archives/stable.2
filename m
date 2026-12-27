Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798394503;
	b=fjaVHVLQGJVKuZgD8PPm80cC408ERdxrTxEI5FGL+iQuIMgB6zPL37Z0W3yGcxsdIaMl
	 giOQyxm/MdSkCQxi4l51L0GaU3NLp1Y03nebjJk0PdGvvXr5xkSbAm5Dd7T/km5dCLfZB
	 mc4XfDo1VeQ6S1hC8k1u89d29vN8oxUhV234py60jbP4ePnJi4abdchMaZDirwsmfzZCM
	 8ganpwu6lm+42AbBERDZ7Vo/cruzAiJexyXihoZNECHYQYirIE3TkW0I6xPS0j6/7R50L
	 HbfQRg9RUgf9aZIAH5c2XJYI6XRWD2XWj3TapG1BBiQwf1rGgTBSOdlPBIugMzM5t8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798394503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Dm8wbDXu0c/xPa1GW4PgVt0ZoeqGkhz+Md3XMDeLjPM=;
	b=Gq1wFc6HD3DS92C0JI7T6VQzAlUA/RLdSainpu0nXxUxAW1AwvSCld15ijhW6E/CGjKF
	 OACa2k2P0wQTHbIMpllXbW/cHfpOplXip1OKzGtpODmhY6Aiy02cT8aJPE15nAiaOOivR
	 B8ztlw/pnDpsyG49gwd+89OtAG8vEnbSHAvGil8gOTHiV6UlbMLYxFTdJYUhSoZgMMVnC
	 dSRNTgh738uI86Ju+BVZkfyyN5apG5G0wKazHqqb5Ozs1lYAS+xBrSBBeINSF+8vFBUy+
	 VMygvEH+cKvTaflTmWE0pLGE8AUAtA1BGt9KW8Z0XT6dsO7X2KTGUeaUtLsBEfLXCTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aeOPWdic;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8EC5606A321
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 18:01:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8EC5606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aeOPWdic
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f16819c856so368066f8f.1
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 10:01:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798394501; x=1798999301; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dm8wbDXu0c/xPa1GW4PgVt0ZoeqGkhz+Md3XMDeLjPM=;
        b=aeOPWdicrv4C7LsRPeNHS/d4Q/hziSTC/iOb+w11MRKqBNmpwIBvOuh54glVWgI/2e
         /Jvkz4EYOXoS95uEBBEgCwlVMTlvNFwv49pHTKLJoFRNEiHDa126+MiC6bXZ6QB4wWV8
         NNc58VohNwow9QVd6gVTCZp9qYSfxL98XUzTXYi4yZzSfZ3P1lyWpzXv5ZdTdnNDmpq5
         vHtLsc3Di4dzxmAp9TLQwrsRg9xEN/bhDbuG4YFISnn3w9pF+6YGwUEwZ20Zih7UQ2Xn
         ooywhtvIyoWBEwOnpH3GfPxv6As5WpIF7Eyn22EI4+xwpSVTGvJmYOO5Lhub1o0WF6Jx
         9dIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798394501; x=1798999301;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dm8wbDXu0c/xPa1GW4PgVt0ZoeqGkhz+Md3XMDeLjPM=;
        b=fmH6mNhcc3GBKNPDN4MLH+TMOZr6pwgjymBqYSReS74eK7zov5h9jN8ajfFs9XDCmK
         JjLRtizBVlQNkduUkFemauHuvAuu6qSAvlyVHXc3cgp5AmI/jn8yspVnAEGdPBpf5uI3
         Qs39M4iHbXufeEh1eg9TG4XUvWVl8gerRaQ9XuDfYoTlt7S4KmbXYvsryVSLpcA2fSsW
         IyoJ+m6wcmv6qU+lbUu6P+BFfK7kR14+adEMvT69w7T1sbetfi3phI9XWGSfEgVvwd5N
         2vSwRw0eL8WjpDWqssQcYuNXi0G3A2CsxwDkQCZvSzpnBIruDLjIlMlVw6g/mAoJ+wEJ
         HRbw==
X-Forwarded-Encrypted: i=1; AL+hErFk18IrG1+5g/jfZCah0bAEmdsKJ+cx0rch8pWL55SnSpTdjaYRr1gmc+7X3ZQrSq9N2/A8DRs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHT5/wr4rE5B7DbMohc/bLwn5bCsoCcOtXYh0rGbolndUr8MQkC
	1GMyQqJIMU14tFY8lT0lNPsgfgpjW/5sbGmo2qvWYBdenvtpor7VhBWv
X-Gm-Gg: AZFdTZeFub8yy0xwR9WuLDK9L0cVJJv7NVk6xAnjjgCRPAUxYJlqCioKUfa1eXvEFDh
	2rJ/1K2kKiBs0ww9fgr1Wrw3ZKYWpsH8C/n6XI3omhD6g6Tc2KTlPIXC1gYgYr36GWs7nrTOlPR
	RQbXpJVf91zDN5VMKwk0PS9MwywQS5LeLbgJrIMDSnAfH1/VAvlNq8aWgGx7zw+nk0Fl06pdnI5
	yv+WBqnutZl23t6DMFzPiuoIIv3gzlrmh9Df2N/AB2n91Et9HICqJHcipWoVMrVA51aYgJ4TnnG
	vzVFS1Ckbt5iJg1ps+EsZSmuSUMpr4MxX7Q+tONVKJvWfoz4DFZ1onPwl/U1OqtZOUnRfZ6BdjH
	hES6uAb71LbDpnrzrXhRoSwXrGAk8rPAhyratLokXyHWLbctEt46teQIQuIHEQtvMBL+lKcgwB9
	jKaVRVmcww5WREm4J8egt38+yDm1ESfSJRcePiMB6f0qMNU6SxYpf3lAEXQOvEBwCE7wYbF+Jir
	PX2ph5ao8qovWNoPGVCeH1fU/MpTe/KRlqSnOnlEsb/qPpg1ljmoJw5C/N25fpclODo7aPyGMo5
	rFOAs3w6XFa/sboHR9zZzXDAL23qsyEyqdrgp3ge+0H4p3NKSgDDdJHkYmAt6ER+KEEjxkx+fHG
	zAg==
X-Received: by 2002:a05:6000:29da:b0:4ef:5ee8:7581 with SMTP id ffacd0b85a97d-4eff7c29bdfmr22724875f8f.23.1798394501159;
        Sun, 27 Dec 2026 10:01:41 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm36512791f8f.13.2026.12.27.10.01.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:01:40 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH v9 0/2] i2c: imx: fixes for a DMA write that is not acknowledged
Date: Sun, 27 Dec 2026 19:01:37 +0100
Message-ID: <20261227180139.1786983-1-mehmet.fide@gmail.com>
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

Patch 2 makes a NACKed DMA write fail with -ENXIO at once instead of
-ETIMEDOUT after DMA_TIMEOUT. Patch 1 ends a transfer under the lock of
the interrupt handler, so that a late handler cannot end the DMA wait of
the next transfer.

Tested on a Colibri VF50 with PREEMPT_RT and with lockdep.

Changes in v9:
- 2/2: test I2CR_MTX instead of the DMA direction in the interrupt
  handler (Sashiko)

Changes in v8:
- 1/2: disable the interrupt in i2c_imx_end_xfer(), Fixes tag (Sashiko)

Changes in v7:
- 1/2: start leaves the state idle and clears I2SR_IIF (Sashiko)
- 2/2: keep the NACK in the state instead of i2csr (Sashiko)

Changes in v6:
- 1/2: handler lock instead of synchronize_irq() (Sashiko)
- 2/2: read i2csr under that lock (Sashiko), Reviewed-by dropped

Changes in v5:
- 1/2: new, synchronize_irq() in i2c_imx_stop() (Sashiko)
- 2/2: was 4/4; 1/4 to 3/4 are in i2c/i2c-fixes

Changes in v4:
- 4/4: end the wait only while I2CR_DMAEN is set (Sashiko)
- 2/4: no Cc stable (Frank)

Changes in v3:
- 2/3 split into 2/4 and 3/4 (Frank)

Changes in v2:
- 2/3: new, unmap the buffer of a terminated transfer (Sashiko)
- 3/3: check the acknowledge of the last DMA byte (Sashiko)

v8: https://lore.kernel.org/linux-i2c/20261226162231.1483233-1-mehmet.fide@gmail.com/
v7: https://lore.kernel.org/linux-i2c/20261225104133.1249134-1-mehmet.fide@gmail.com/
v6: https://lore.kernel.org/linux-i2c/20261224153537.321345-1-mehmet.fide@gmail.com/
v5: https://lore.kernel.org/linux-i2c/20261215182952.2883404-1-mehmet.fide@gmail.com/
v4: https://lore.kernel.org/linux-i2c/20261208181036.1795541-1-mehmet.fide@gmail.com/
v3: https://lore.kernel.org/linux-i2c/20261207172344.3616028-1-mehmet.fide@gmail.com/
v2: https://lore.kernel.org/linux-i2c/20261119134225.265242-1-mehmet.fide@gmail.com/
v1: https://lore.kernel.org/linux-i2c/20261113073250.1037215-1-mehmet.fide@gmail.com/

Mehmet Fide (2):
  i2c: imx: end a transfer under the lock of the interrupt handler
  i2c: imx: return -ENXIO at once when a DMA write is not acknowledged

 drivers/i2c/busses/i2c-imx.c | 80 +++++++++++++++++++++++++++---------
 1 file changed, 60 insertions(+), 20 deletions(-)


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.56.0

