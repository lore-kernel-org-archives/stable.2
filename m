Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626699;
	b=Dzu2OrZGCHP50LwECFinViLp5y/mUp4WZh61k4NDd38fZ+AUF4LDkSvSXQU0qrTbFm5k
	 1LQUijCupf/QSVlCw2Xz0XzP9U/O0v/dEgzOEVpDuwRlMv40wgJn4+wGLkXBxe1jyDS0b
	 2KWgJS2xKNldQthrSZvdAg7Y58pmxzlbBwHuG2RjP0YEX5nTivT6YU1qKUFmN4A6yERdP
	 ZSR1T/vhwTxRfUUiKn2zIr8S+bdpoK70qfFB8J4BLH+0DsnM4t/a5x3cFdW09l0QZKh0g
	 KRRGDvn6r/jShBe01wb3WxTfYlRnecH3VW9tuYmEoBwEVkPUs3NpJ88gKYJnbYRMCtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=QNXVCillt0sNpAhDkeG3FR9w5yme5yy7BBJYemdIgIs=;
	b=MSCXpbnJQzhX+M6mHrHbDIm17g2ZF7LGzGh5+IoUWza63MUWc9vC7UdIwbfsj7R09WT+
	 E6ozHhgSrRtypc/cu3acO5EdfoU/OhEATTvIz5Ey48vQdU1Psd223r8lV+41u+XRteH/V
	 Hihtc0b8C+2ylYzg0PFSdvrw70fiOX/0iLwMipCTwgx0TCDOowzZsZfC6k5Q0lQH1nkEZ
	 BC1ohcf0WAAVKf3siFWPdvp04UDwHyzs+LnChtu29xzUPnl0PUMdBbg+UZm7jUnT4vrFW
	 nu+HJqqWKkZbert9mpMwBr7LqFD+Qp/z091n05xq8vOR/ANmsT3nH3qeGDdiqd0H6rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DvjFg5SN;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88476606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 10:31:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88476606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DvjFg5SN
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c5a81651150so154668266b.1
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 02:31:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798626697; x=1799231497; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QNXVCillt0sNpAhDkeG3FR9w5yme5yy7BBJYemdIgIs=;
        b=DvjFg5SNr7tmc0/MMDkoblUlf9jalkWJ1LK82vzB5aRX5k4aEsrlDRXaytoXf47oeQ
         jNjnjpyenTsnBRUDKrkAgROqEiSQeHs+hXtG/ov1kwNL4RDDFZMY8KChMwH5JQffENal
         7BTSa4j1OZTm0a2ZQVgpUs1qlorL9jXyOQqiMuAPdjXiungcCSkjRPKdtDpXUy/NA6sP
         YaOL/eFcSW0c7DoHbexSiUMe8Ie/Pv2KaoQXGjDzTTw4TQKrIMhdaQEzwrXUdVkqldbA
         YD4h4ydE19vMvoLG15SM0Fde4rTpUH79Vrsk0ctYR8gf9FFZV4lJdIl9FroH7TKWF2o2
         vImg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798626697; x=1799231497;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QNXVCillt0sNpAhDkeG3FR9w5yme5yy7BBJYemdIgIs=;
        b=J5Dn3uWPJyfjjdh/mXOLh2TkW3BnPTn0Q0XdEmcNEnQsJG7GU0GLBWiZ4YNk2GnWS+
         wdaeh3NN8zbjzLFSnd9A5odXLT2u+5aogin8we8qCVIqOULfZHvBXtpApgVvhf2bjMXX
         VeD69DzxZjf80TWACYfIxmAVzZ3UURMFtDMBle/EM0r43j9azWjg91w/rkX9xFcVXveM
         rcehMCbshbGL5UCdj85UcQyZCwEuIX0ViGJ8TUQSACIBtYvnEChFPwaEL0vQ2pxE0CJe
         tgBcOYbh2L+KPf+UB4RsVAK3AHavqSGxdUL/HZslwznJaQjP+PzSvojZzCYuH7k66six
         dDwA==
X-Forwarded-Encrypted: i=1; AL+hErEm9fRG7f6aRzfdv3UpEBrwF1vZY42OiZGcYF7G7WtOthP03+aqNDXls6Pz/3wajBlud3Z0xxM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6bEDtHrKYigVn0Z6PoXdjrQZeBhWZHDtA25BfhkcKmBgkomjb
	c+NPHM6SacsgYVgYn9NjFrTHeIBsEIpPr4yHM8eymWYq1cjGKY4664Lxcx8Fy1qZKw0=
X-Gm-Gg: AZFdTZdvR6XeAd4Sk/nYo9Y2L8JjuNsQb3DDVWLBeIMJwmmkJa3TIr5wDy4UXCLcumN
	hImYETGIPM9cOP3Ep0qer+nzFPd+MV0TRObDQbTa9x8t2CBhuHSXBuGmRKEVb6CMn/S4cpJ8vR6
	zKYNmupcgOwbo7ITip03Mt9xbLBZYQzHZo4i1/TxQlLKIMN3+tghS/srv076eS0VJCup33kCqp7
	OfBDKt6dOWKflu7bpIdMdzU8z4Y2TaLqetqx4u04rFLkQvmVq0it2uv7MEEwH70+Hv2OmivuFhl
	KcEGp1nFnp3Q+yq36H2FLhwqAkInxEITr7WN+eE6f14rbgR+j7nYuLEPyETW+Noe9KsliGbA4A3
	QucaxW6sgHsGD+O8KJOHNz++Ild0z2FlbpnqRIgiYZ6OU23WhzStkRJB+7Hz7IZJN4/Os3/XzBC
	24RfmLTqasLysndk3AXNpPzP80EOGKV6xgVL4Wop1K0AAWghm7YL7M7PwhOfldSa+5bd+5XbYnm
	c27/ZOoxEVe2BpRO7dX3t/r/GdNMkpphgrlKYZLQChRCUXFjYWlW0lFnob56qW0aXdH9Z1gxSY0
	IQMPnierzjxO/AOIWPcuIRf9RBw2XmOumjU94UsNSq+5LMHRUq1itIHWBTxJFJKmFjIaDR4vM9b
	dHoKBk1kDxdftYuN3CgMPFefAWTja7f6v8RQvA5H3gkVwsyEISd3NHPeQzQMr
X-Received: by 2002:a17:906:1005:20b0:c5a:7601:4369 with SMTP id a640c23a62f3a-c5a760144ccmr192775566b.20.1798626696839;
        Wed, 30 Dec 2026 02:31:36 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb191sm975822366b.30.2026.12.30.02.31.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:31:36 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH v2 0/4] scsi: ufs: core: fix four clock, MCQ abort, and EH
 bugs
Date: Wed, 30 Dec 2026 10:26:30 +0000
Message-Id: <20261230-b4-ufs-core-fixes-v2-0-7be11f7743e8@linaro.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAFbcNGsC/22NwQ6CMBBEf4X07Jq2FrCe/A/DAcoWagw1u0A0h
 H+3YLx5fJmZN4tgpIAsLtkiCOfAIQ4J9CETrq+HDiG0iYWWulBan6AxMHkGFwnBhxcyWOONxLJ
 V0pci7Z6Ee5Bmt+rLPDV3dOMm2hp94DHSez+d1db7+Ys//lmBBHO2Lre5srXC6yMMNcVjpE5U6
 7p+ANOZ5ufFAAAA
X-Change-ID: 20261223-b4-ufs-core-fixes-94f40e7d10f7
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Kiwoong Kim <kwmad.kim@samsung.com>, 
 Chanwoo Lee <cw9316.lee@samsung.com>, 
 Sahitya Tummala <quic_stummala@quicinc.com>, 
 Stanley Chu <stanley.chu@mediatek.com>, Can Guo <quic_cang@quicinc.com>, 
 "Bao D. Nguyen" <quic_nguyenb@quicinc.com>
Cc: linux-scsi@vger.kernel.org, Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2

This series fixes four independent bugs in the UFS core, error handling,
and MCQ abort paths found by code review:

- Hold clocks across ufshcd_eh_device_reset_handler() to prevent
  unclocked MMIO when clearing pending commands on clock-gating hosts.
- Handle ufshcd_mcq_sq_stop() and ufshcd_mcq_sq_start() timeouts in
  ufshcd_mcq_sqe_search() and ufshcd_mcq_sq_cleanup() by restarting the
  queue to clear SQ_STOP and propagating the error to
  ufshcd_mcq_abort().
- Include the submitted UPIU initiator ID in REG_SQCTI so MCQ cleanup
  matches raw BSG and Advanced RPMB requests with a non-zero IID.
- Enable host clocks before enabling hba->irq in
  ufshcd_err_handling_prepare() so a shared interrupt cannot read
  controller MMIO while host clocks are gated.

Prerequisites:
- None (based on next-20261221). The Tensor G5 (Laguna) UFS series is
  stacked on this series to avoid merge conflicts in
  ufshcd_mcq_sqe_search() and to reuse lrbp->iid for
  UFSHCD_QUIRK_SET_IID_TO_ONE.

Testing:
- Compile-tested with W=1, sparse-checked with C=2, verified with
  checkpatch.pl --strict, and boot-tested as the base of the Tensor G5
  UFS series on Pixel 10 (Frankel) and Pixel 10 Pro (Blazer).

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Changes in v2:
- Drop v1 patch 1 ("hold host_lock for active_uic_cmd write") (Bart).
- Propagate ufshcd_mcq_sq_start() timeouts in ufshcd_mcq_sqe_search()
  (Bart).
- Add patch 4 enabling clocks before hba->irq in
  ufshcd_err_handling_prepare() (Sashiko).
- Link to v1: https://patch.msgid.link/20261226-b4-ufs-core-fixes-v1-0-489c59519a1e@linaro.org

---
André Draszik (4):
      scsi: ufs: core: hold clocks in device reset handler
      scsi: ufs: mcq: handle ufshcd_mcq_sq_stop() failure
      scsi: ufs: mcq: include submitted UPIU IID in REG_SQCTI
      scsi: ufs: core: enable clocks before IRQ in EH prepare

 drivers/ufs/core/ufs-mcq.c | 39 ++++++++++++++++++++++++---------------
 drivers/ufs/core/ufshcd.c  | 13 +++++++++++--
 include/ufs/ufshcd.h       |  2 ++
 3 files changed, 37 insertions(+), 17 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261223-b4-ufs-core-fixes-94f40e7d10f7

Best regards,
--  
André Draszik <andre.draszik@linaro.org>

