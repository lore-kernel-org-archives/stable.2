Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796123346;
	b=yxYkMVkfshxToYKsaE9jrbergL+N2al40c8r/w3D2xum7H36AVQBdd21xHfP7uM7TTMb
	 WtWtv4V99y4d/GnadVplucuMhonvBU76rnSAaR7AllMF23FxBtFXUAMxDeLHZetadL4O/
	 lYtvP0VP/ZAORSpXxwC4wzDmwjYICE1QYQP/7ZrAsnagaofcsgYIu5rdTRejiAaeCuaUa
	 kjj8WC+KBWtJ8oLoc3e+ifz8BbBTrHVTbJ1WXIAWA391bkxVUwANtHHtXjRnkWClMiwvi
	 BifG3gNz5Vg6l5FOA5y3LoaNGqP0lDcL9Bo1u0isWZvCbhEXK3Jga6THH1mDbfIUsgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123346;
	h=DMARC-Filter:Received:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=7YOQcRE2lAUZlcIq1R7oMysXQOK9zzfVOLXQZqHeX7E=;
	b=aM34VQSCCPyS6VamVvDvA/AhcnrbaYPyzG6xRvug4kLdzLRckKH6A1JaUG4kzs2ESUyR
	 9KOCb8VHXUetXKgcVgUxprAxfemxPlDsncM/3cuCY/1e9CK3ZlAUHpCJpDxY7jDLmg5gG
	 3jL9jLDjGr1gNd4Z4QIHzqpddl6u3TTM75Dg1h/9bqPjKZkNoJvVzQgr0hDR6RYtIUYG5
	 VPGXFRN8V6Eft3NuBIYseY8xONb7DgdhcCk5t9jbgGfL7NG5L3x5WD8bFXOpqtMgtVf+s
	 jCqbm55vyHkIrE2ICkYa/Gnx9fQkJkkNUYX7nUCuhd1aTwZmBja6PyL9ZomnJz43CoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=NjxvsBwW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12873606A320;
	Tue,  1 Dec 2026 11:09:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12873606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=NjxvsBwW
Received: from hardanger.blackshift.org (p20030102af17cb00d5d3014791167d95.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:d5d3:147:9116:7d95])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id F2461200032;
	Tue, 01 Dec 2026 12:09:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796123344;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=7YOQcRE2lAUZlcIq1R7oMysXQOK9zzfVOLXQZqHeX7E=;
	b=NjxvsBwWjEzGbgQhmq9ofJuM8NQHXMpxK5QdWUNW9WNSMfMzGOR0rm4PcjAbiwTk0JkE2y
	ps1p6sGK6AjfWQ80Kt62WMV/UgNCC7zeHdufHi4ZqU09t850e3FjEN+CQvVnoAoSaDhzNt
	DHmcgETUTVGLZqEUlS/aaLsSUsP0AKyHkJYK0zrKH359ms9rF6VbfoEqmFjbac5yEqg5p+
	WTFk9vaiQVyQFbqLPuUqlaM8IEvsWPP6I4t6dlMt/YdioO3IzBb/OoZF/3cCXkAo8xoTAP
	0Z0ibMvwuMYWKa6hy+F5CobramNtRDRrSMvDY3VH9gt/tlhDTmJ8CACq6f0IKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796123344;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=7YOQcRE2lAUZlcIq1R7oMysXQOK9zzfVOLXQZqHeX7E=;
	b=NNArOpLnA3ickCjEcHTaxnBuDrLtVRtQKTO1cKMo4L5PP0Opdu2VVH63PUcKhFvTlmv9iZ
	jVSAcTxuc4CwpZLTcVD1i67IIG1agRxy3T4stg9icShU5bxG9vlWs3ueEwgf5dP48SwtMK
	4AZ10E7H/MrsjRhikpRzrWqWRWn4jBLQkRF+k+KFEUwr3/okrlRWVyBHJlPZNZqkVhO7Ia
	k9nBpUoTaUHXleQDol0m7EchgyU1RUKy891fFpRDWqYN0s0oEnNh7+ww9UGwmL+BEM617r
	Gqc9uAl3NAEQLsg/G2OGrECwFV4RdRxYx6BeGM3hAZ5ZICzktdMCAgKsrn9A1g==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796123344; a=rsa-sha256;
	cv=none;
	b=eA4iM6ul96wuFDU5C48HxOrhJf0hNi8U/l9VBRgrW/j8CEFXV4mHmqEfjmYyU9yqPhbbj2
	HQZ9Wtvd9pF6VudMPfiuL0RE1r+pExRI+C3UW6d/AVXbUQKYZXYKGjh0eyEO9qvh6kOk3t
	MrL6U8BaC1pRBOMLZf1DIGvk5nCE8523Nx26Gjklztj6JmSXoK2ey3Ex+ZwZVP5cLuCkOM
	ayJ5vkaBHUAq5EWSM1qbPnavReXxDjJMEUlKwZYD1VBjC9FyxADnNp7R/uqsaVttw9/QPT
	THlUyUjfNHn4YemW6JbV5gP82AkMcqqfQ0Oq0GjL/KCGmhnL92eOZiIXqM74IA==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH can-next v13 0/9] gs_usb: fixes - part 1
Date: Tue, 01 Dec 2026 12:08:45 +0100
Message-Id: <20261201-gs_usb-fixes-v13-0-f28c5cf468da@pengutronix.de>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33TyU7DMBAA0F+pcsYw49098R8IoXhrjdSkxGlVV
 PXfcVIkomD16GWe7fHMtclhSCE32821GcI55dR3ZYDsadO4fdvtAkm+TDQUqESgguzyxylbEtM
 lZEIFRKY1YwiqKSHHIcwLJeKtcW1HunAZm/f7Sj7Zz+DGSZv27lMe++F7PvqMc0T9kDMSIFHxY
 K3nvmXy9Ri63Wkc+i5dnn2Y/TN9JNAiCCY8F2BUVLQqsKUgVwIrAmuljhgl1ciqAn8k8OkOJjA
 rmQQQdUH8CQh6JYgieEG954aD5/U8yIWAbCXIIoADZgLa6BWvCmop8JWgplfo8gaOFh3oqqAfC
 Xr6TYlCALUlD7YqmIVAcSWYKQ+2zHuuteGiKiAsCbouqZIHohxK4UpZAG/rxqIskcHamOqSRRD
 UWknLh9QN+tCYKtPYFqPmDpX5f4/bvXmG8HUq3Tn+9pZtcyCuPxzSuN10YZwb7eXQpq5E3H4A+
 5ChO9cDAAA=
X-Change-ID: 20261025-gs_usb-fixes-250f38833107
To: Vincent Mailhol <mailhol@kernel.org>, Peter Fink <pfink@christ-es.de>, 
 Eric Evenchick <eric@evenchick.com>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>, stable@vger.kernel.org, 
 Shuangpeng Bai <shuangpeng.kernel@gmail.com>, 
 Vadim Fedorenko <vadim.fedorenko@linux.dev>, 
 Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=5387; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=p3l86hSGu0xc+rRSVf4UhShjWkk0E27yrAfW6s0rq+Y=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsjmW3XYad8FpZ470tovphz5HnHpJU8Pq49DtUKD/rce5
 SetGaZOHaUsDGJcDLJiiixLf5xQFAh0KO19mTAJZg4rE8gQBi5OAZhIqBIjwyO/ZYcdbObfatBi
 zV1yQbZ0e3vItKp8H6cL/yw7paU/T2b4p31vX4ca59VHp6c/Pn7t1awpzYcvrFoy+WKE+rbZS4I
 K57MDAA==
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

Hello,

this series contains fixes for issues found by sashiko. Also picked up the
patches by Ciprian Marian Costea and Shuangpeng Bai and integrated them
into the series.

regards,
Marc

Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
Changes in v13:
- patch #1: resubmit_urb if network interface is not present (sashiko)
- patch #8: add Fixes trailer and add stable on Cc (sashiko)
- Link to v12: https://patch.msgid.link/20261130-gs_usb-fixes-v12-0-9ba1f84c179a@pengutronix.de

Changes in v12:
- patch #2: add missing check of length of received data (sashiko)
- patch #6: update commit message (sashiko)
- Link to v11: https://patch.msgid.link/20261130-gs_usb-fixes-v11-0-3f052bb620d4@pengutronix.de

Changes in v11:
- patch #1: use %u to print channel number in error message
- patch #2: new
- patch #5: use seqlock_t and snapshot of ts/cc instead of spinlock and
  dropping lock
- patch #8: update patch description (sashiko)

- Link to v10: https://patch.msgid.link/20261122-gs_usb-fixes-v10-0-7c165c35d04a@pengutronix.de

Changes in v10:
- patch #5/#6: fix single opening curly braces problem (sashiko)
- patch #8: remove net_ratelimit() (sashiko)
- patch #12: new - mask invalid parts of CAN-ID in TX-path
- patch #13/#14: apply host_frame checks only to RX'ed CAN frames, not echo
  frames (sashiko)
- Link to v9: https://patch.msgid.link/20261121-gs_usb-fixes-v9-0-db121d488945@pengutronix.de

Changes in v9:
- reordered patches, so that patches to stable come first
- patch #4: new (sashiko)
- patch #5: update commit message (sashiko)
- patch #5: init struct gs_usb::cc under lock (sashiko)
- patch #5: if gs_usb_timestamp_start() fails with -ENODEV, detach devices
  (sashiko)
- patch #6: gs_usb_get_timestamp() fix annotation
  (sahiko)
- old patch #7: removed
- patch #8...#13: new
- Link to v8: https://patch.msgid.link/20261114-gs_usb-fixes-v8-0-f615502b005b@pengutronix.de

Changes in v8:
- patch #6: move function context annotation to patch #7
- patch #7: new: add context analysis support
- Link to v7: https://patch.msgid.link/20261114-gs_usb-fixes-v7-0-58b6341b1c08@pengutronix.de

Changes in v7:
- patch #1: update patch description (sashiko)
- patch #2: moved to linux-can
- patch #5: update function's locking annotation
- patch #5: drop active_timestamp_channels, use active_channels again
- patch #5: remove testing against IFF_UP (sashiko)
- patch #5: annotate that driver relied on RTNL for synchronization
  (sashiko)
- patch #6: new: move use of new {enable,disable}_delayed_work() API here
- Link to v6: https://patch.msgid.link/20261113-gs_usb-fixes-v6-0-0c039e1bfd74@pengutronix.de

Changes in v6:
- patch #5: add missing initialization hw_ts_supported in
  gs_usb_probe() (sashiko)
- patch #5: work around race window in gs_usb_timestamp_start() (sashiko)
- patch #5: start time stamping worker if the device supports HW time
  stamping, if least one interface is brought up
- Link to v5: https://patch.msgid.link/20261108-gs_usb-fixes-v5-0-d52dd4940d46@pengutronix.de

Changes in v5:
- patch #1: add new patch
- patch #3: gs_usb_disconnect(): first unregister_candev() all CAN
  interfaces, then call gs_destroy_candev()
- patch #4: update Fixes tag (sashiko)
- patch #4: use stats pointer directly (sashiko)
- patch #5: add new patch
- Link to v4: https://patch.msgid.link/20261026-gs_usb-fixes-v4-0-59e3b6360053@pengutronix.de

Changes in v4:
- patch #2: fix cleanup if register_candev() fails (sashiko)
- Link to v3: https://patch.msgid.link/20261026-gs_usb-fixes-v3-0-3a68f1f62813@pengutronix.de

Changes in v3:
- patch #2: fix cleanup if register_candev() fails (sashiko)
- Link to v2: https://patch.msgid.link/20261025-gs_usb-fixes-v2-0-535d45097f72@pengutronix.de

Changes in v2:
- patch #2: add missing cleanup if register_candev() fails (sashiko)
- patch #3: do not increase rx_errors during OOM (sashiko)
- Link to v1: https://patch.msgid.link/20261025-gs_usb-fixes-v1-0-f74ebbd4da36@pengutronix.de

---
Ciprian Marian Costea (1):
      can: gs_usb: gs_make_candev(): check can_rx_offload_add_manual() return value

Marc Kleine-Budde (7):
      can: gs_usb: gs_usb_probe(): init netdev completely before register_candev()
      can: gs_usb: gs_usb_receive_bulk_callback(): update state even if SKB allocations fails
      can: gs_usb: gs_usb_receive_bulk_callback(): check for overflow flag if SKB allocation fails
      can: gs_usb: gs_usb_receive_bulk_callback(): add missing call to can_rx_offload_irq_finish
      can: gs_usb: add support for context analysis
      can: gs_usb: gs_usb_receive_bulk_callback(): use dev_info_ratelimited() to print re-submit info messages
      can: gs_usb: gs_usb_receive_bulk_callback(): emit error message on invalid channel instead of disconnecting interfaces

Shuangpeng Bai (1):
      can: gs_usb: fix hardware timestamp state for mixed channels

 drivers/net/can/usb/Makefile |   2 +
 drivers/net/can/usb/gs_usb.c | 220 ++++++++++++++++++++++++++++---------------
 2 files changed, 146 insertions(+), 76 deletions(-)
---
base-commit: d7f7fac1c3220a430559c6d43904e27917ae1eb0
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git main
change-id: 20261025-gs_usb-fixes-250f38833107

Best regards,
--  
Marc Kleine-Budde <mkl@pengutronix.de>

