Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796025827;
	b=0H8QJI9Lkkka9Bk2EBfGd3sLGpbE1cCCpzdp/O0N7Q2/8OZmXIPZJyQmUPbJsOjlvKNf
	 /IFZldERwVGrs4gyrQ/TmXmplb3HSB6fKr7buWzqJ9YvMb0UwmHLHMo1NVnlwWsfvtv4y
	 MPEb8A3FeUkdpLmc8+uKWjw0bKA1DHGQ2qr5LKDqpsiY2Y1QlT/ZslgDsFjpFP2XXksZ3
	 6sdff0O6vlmrwOqk5d/PLhUl/5/8cndbubdnrIAzP2KfLpml9ZwnsjDDeOhOPBojnWtV6
	 GC/s7D4TMhXYa4p5lSc2G9OoPrKsGfkaLcb6/zmPUNI7GYrZgdxphgibfYLWGmgxY3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025827;
	h=DMARC-Filter:Received:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=BlBoTMdEhDXxb3XVVfN19J6IHaGzBOFB/lCDR6im7Tg=;
	b=rHvyosKLYqtW+rs+M9Zzp9Ak3IGOx5Wuc5ajWBvD4WXKuXRLn9w8CuTgu4Vpa97ssP5G
	 flFjItse0d2Ax9NaDFukFmamm988ANZlPU1+wH1qk3RVGlCrXlLVvwpU5HXhxjS5R8C7Y
	 Zxiqv70T7SeA5fEhZSWWjpXnXU0C48rpMbjlY8F4JW5QvHVsgEo3n8X5F1A9xvRYHCdSw
	 EFZhV/2tSV1oDPzyXJfm+JBgaee0G1tIuohJy+o6uKKJvlsErYaU1u2cxNn0CRQf/6PZp
	 nmzGQJrD+kv0geuNcSyrsSqc7Dvf470C435kHVT/WnDLldNPdODdgT5lYHia/KrQD0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=IszWrRdA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFFEB606A33D;
	Mon, 30 Nov 2026 08:03:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFFEB606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=IszWrRdA
Received: from hardanger.blackshift.org (p20030102af17cb000b6919cc16900304.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:b69:19cc:1690:304])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 9C17C200509;
	Mon, 30 Nov 2026 09:03:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796025824;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=BlBoTMdEhDXxb3XVVfN19J6IHaGzBOFB/lCDR6im7Tg=;
	b=IszWrRdAw12hP33FkzWvJlUAWT2pcbAeBy4zANUzHt2vn2faqr3gu9XIR0c/9hsYTGTlzN
	Yz1N1xt9ggRlfv1RxwB45X8NIxkip6qUm93Xovm2UFIIawPRcE3O5Ty7rQAyVbhnw9LLRh
	nU0BtSq7F4fie5vrb4bOWS6dMF3X5ly5jKi4RoRPTxgOLhZ3vzBR+ck8DuxDSNNoOQNjxO
	1CHSDKOtXOzaZg34x9Y65+zVtRbFecADQMvT8d1vB5oiAoE/53tg2VJSAz+wazkxKWJ1WO
	QXFrO1k7XvzQEBYnbmsnKmWLv1AkGNDvVj7NklReamOekC8Lvjf3gg1Cbgqs7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796025824;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=BlBoTMdEhDXxb3XVVfN19J6IHaGzBOFB/lCDR6im7Tg=;
	b=HS+0/B/M+4UGfrlSv14VeDTzeIc/8l79bmVWvPCiwGTevm/lfwcki9uAZFMXzdaMKpuqbN
	g20hM7u0HVAmvKI1EihTGFnDt+qa/OvWRrCerWSu0VhydQbd/2/lchcjBpzoQ6MgJg7BXl
	JIJoEfoeVkd4etdm5g7Ts/9iyIq4ZyjFWfi2NEXJLC+3YSSUuZLHtjAXjERNy8LSZejx2L
	pNQXDn3nZ+qqN7z3j4UmrFVaI9bsHFyLeWSDDyTdGEwOfjjeWXUIrCpsXDnDtnEQFHFYjq
	gUhL0mm66MQghG/EyEMrIxVRfCkeSB09wbfTc5eYeYLM4SIEWX7MPLLyrKJWPw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796025824; a=rsa-sha256;
	cv=none;
	b=OlmzhvvuZyEGnk1r/Uy0A7Yn/JiUN1oqMfzcc29Q/fxEgLaMoLDKUTAAgrD3xGz3xrnVvn
	g0p0XJ01MdPeloc4/h+R7E6krM3nJR2GYaoIrvzm3RIll1UlI+GMgUAf/K7W/nKnwR8jlZ
	9ai/9cttIKAhKM7YEYju+RtC+4wOnrJx004UiUbOgtrr8PbN1Gb7P5PjZu+hwNx979gUtR
	q708pvzMFT2TC4EGL9iRKrpQ24tivYGDXKSznPrkFhXf4vFMhkph1e+nLI+fUPTxWWmV+b
	4xpzUZSPyB//F5CVI9Q9gJ2Oc86Z9cSXnVSlBm8giwqmM9CN5tovGEDY6WKEOw==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH can-next v12 0/9] gs_usb: fixes - part 1
Date: Mon, 30 Nov 2026 09:03:29 +0100
Message-Id: <20261130-gs_usb-fixes-v12-0-9ba1f84c179a@pengutronix.de>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33TyU7DMBAA0F+pcsYw4y1OT/wHQijeWiPVKXESF
 VX9d5wUiShYPXqZZ3s8c62S64NL1X53rXo3hRS6mAdIn3aVObbx4EiweaKiQCUCFeSQPsakiQ8
 XlwgV4JlSjCHUVQ45925ZyBFvlWkjie4yVO/3lTTqT2eGWZv3HkMauv57OXrCJaJ8yIQEiK+50
 9py2zL5enbxMA59F8Pl2brFn+gjgWZBMGG5gKb2NS0KbC3IjcCywFqpPHpJFbKiwB8JfL5D45i
 WTAKIsiD+BAS1EUQWrKDW8oaD5eU8yJWAbCPILIAB1jjU3ta8KNRrgW+Een6Fym/gqNGAKgrqk
 aDm35QoBFCd86CLQrMSKG6EZs6DzvOWK9VwURQQ1gTdllTOA6kNSmFyWQBvy8aqLJHB1pjrknk
 QVGtJ84f8M273wu/d15g7a/jtC90mR0x3OoVhv4tuWJrk5dSGmCNuP2gVS22TAwAA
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5137; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=LL73rA0f0ZXWMwO8DP445WlritrrM6yc7LKTBgo6rVc=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsjm1b2iNUX9xaEXanV/mUK/XzDe+NisuWmOreyBPcXhP
 Zf1unz2dZSyMIhxMciKKbIs/XFCUSDQobT3ZcIkmDmsTCBDGLg4BWAi8lMY/tfs1lC4rMTy6Uv9
 j5cv7gm1qXHa3X7pZzYx7r3vd91C02uMDFd5P4sfY30dYr2XTfew5DfBhLiP5TpcT9UOT9CRunD
 NmQ8A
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
 drivers/net/can/usb/gs_usb.c | 218 ++++++++++++++++++++++++++++---------------
 2 files changed, 145 insertions(+), 75 deletions(-)
---
base-commit: 81159a672c331993566a12ad8e07532b38355cba
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git main
change-id: 20261025-gs_usb-fixes-250f38833107

Best regards,
--  
Marc Kleine-Budde <mkl@pengutronix.de>

