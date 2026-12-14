Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797284142;
	b=eyOnKw/fseH2QXY2eNd+dREhgK1f+n1hxc6rIN8gH67LGqLnKku8uc9tM+R+Vpkg01ng
	 nzyCGqiAo/Co/N0jBgKLZmN0b3CMsyH84BZlPtTDkRdcz7g9SlSzYBJo1GmeTzcR5QAe5
	 1Xcp+v5wUJuvJV+9YPJ6WwZQCJAckG8hb9lpujE5a0+z8YqXa4wYAK8y962bFxYqQlDC1
	 B9wrl0CX0/qrERruj/pjlwcw1xuMfGB1PIX8O4PliV7OJj3NeXPNW78e7C3Dp4z6qsV7L
	 Xu1g4EVfgJb9xinj23N83YVdyXcNA9X3a6BiyhRmQHgLu3N73Qout7nYcPBoJ87vRPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284142;
	h=DMARC-Filter:Received:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=erHmA/6LXceRjkrDO1LiTp+Ci6xq/DfS8yHo+/7pPus=;
	b=fhe/Fb82C3zX6X/16EYWXCQx/TyzScADLXnVoYL8wFTbV2aUCbLM9awIIaqT9j1WVUtV
	 1GBqphr9PNpMpJwa+du7NWvGUhePWYYD0lmWgX75/75fTTkOhYOautGNhAlHhk2BhUzD5
	 Jn5w64JEIqm1uou71zWFW6k5IyAZGUbDVe7KrKLl2CYhL2jm6Gl3BfdbyOtlgDkMssGmn
	 RRE2ME1CfzoBbHCx+PLQ08h4vFieBoT7qOMhbNhYYjhpkBwnsYH9mmTT6LdQX1Y43HktB
	 5R9g/EVMlTLU6HwouFODsW4IXbmRRNwIOdcxZ7IOIJi1sxYxPWmJfwqCRko7cLjytBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=a7L5J+Yd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF01A606A69A;
	Mon, 14 Dec 2026 21:35:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF01A606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=a7L5J+Yd
Received: from pengutronix.de (p20030102af17cb009ed108b7efa8616a.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:9ed1:8b7:efa8:616a])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 2D4BD201EB5;
	Mon, 14 Dec 2026 22:35:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797284134;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=erHmA/6LXceRjkrDO1LiTp+Ci6xq/DfS8yHo+/7pPus=;
	b=a7L5J+YdW8+s+TVv5ur63lNtchDALssRbAx4Pd6f2GvLEKlyDE5/9eSXbQaAOkmyIuVYO2
	p86VfbGBhpzeySwpMbcF/etzWpcPcuijNGqIxdLeUsVzWYuKaysCT6gGvfAMq1NAE8OnGW
	5rHA4GoWCg71KNqbHtJF8gZoRGQY3tKeO4UynXJW0/vz7rXHFa4vgadTS5+O4vzjeqG0/Q
	xmzXYHwBFFdYJLT9WE+j40pMCuYJWGmQumpT7sx09gzaU8Bt6N5+xUUbWVkvPJrVJHKSvM
	5gTzWiwHcQpvHm4l46SsSNMsplzLkMqXkCiD3T15Ad2IJ4DMwQp2LlO7clDhPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797284134;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=erHmA/6LXceRjkrDO1LiTp+Ci6xq/DfS8yHo+/7pPus=;
	b=WZiVFyrHb7jqkCwKJq/eYvi7Z0LuipXespJIygh49/Wq2inQFx//2sthkHfpEzrNRIwCVP
	rRPQihfuzfYL9Cm0GwxAlU7ZvseALRAVslpGjbyk2aR5iFAuX1SN0sEOdm90IcWwAaY00z
	rciPa5ptDWb01kIKkEMiNucYveOgXkXGlS3P2KjLL/K0StclhOuGimRxGTbWt5dyqDfJIm
	m094N7+pR2JtKB5A3sj+kGFRQqeZUYMmsXwBiJaBMgCsSIxkyj9z34wWmV6CUUyRjg5uy/
	Tbr+mFH8VznxRqyqkDRDtEWJPNRRWRDS8JqP5hexeXh8ZUMlmbrU2n8n1uQzvg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797284134; a=rsa-sha256;
	cv=none;
	b=d9dtEryC20bmbN8x4QzlCSODFNVWnSH+h8cHad0Ltm8UCasE2PaLCkzi4J4OpaxmA8XiaA
	SZl6U5I4s/W0O2YxCAXHDSW33A3PzPROqurbjojJ6IGpLEE3uxYs4os8DSBaGjSbToztPU
	jq/LuoA3FxOyxEjjbxxBEjAHwx8wFZaKWEnitfYc50RZyeS0JKlQ86itlqX+k3ccOrvyIB
	I9oBCj9lT5dIi5Nz+v+quwkNGL+CJBpqr3vl0HEHhvyj0Qn0Vqm8VY69fFceHBlAEQwiwM
	1VQJVJPdjnSiQ+yfoQqXyqCEpYTO7hSoEdDixQXYr6AC86Ksd4swguLEKAQh+A==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH can-next v3 0/8] gs_usb: fixes part2
Date: Mon, 14 Dec 2026 22:35:11 +0100
Message-Id: <20261214-b4-gs_usb-fixes-part2-v3-0-1844aebdb3da@pengutronix.de>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WOy07DMBBFfyXymgE/ktJ0xX8ghMb2NB2kOMF2o
 qAq/44xXSChLq/unDP3KhJFpiROzVVEWjnxFEowD41wFwwDAfuShZb6oJSRYFsY0vuSLJx5owQ
 zxqyhk/7cdr3ppVOisHOkWhf0VTgMEGjL4u23SYv9IJd/tLfbSJ9LeZ1vgMVE4KZx5HxqAuVKP
 43IoSounPIUv+rmVVWiztPy+c68VYEE36qDN2jLVv0yUxiWHKfA26Onql31X9XxnkoX1ZFQo/W
 m7bH7p9r3/RvfVKCcVwEAAA==
X-Change-ID: 20261130-b4-gs_usb-fixes-part2-50df459390c1
To: Vincent Mailhol <mailhol@kernel.org>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>, kernel test robot <lkp@intel.com>, 
 Dan Carpenter <error27@gmail.com>, Sashiko <sashiko-bot@kernel.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=2382; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=sQiVmZHk0EOQljWkxpxgiviEzerd6qV+vn3rYbFitCE=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYshWSJTamduo6ZYhuYVBqs123UyHTpPsE+/X5dff1tjYo
 qHSf8Kgo5SFQYyLQVZMkWXpjxOKAoEOpb0vEybBzGFlAhnCwMUpABNhesbw33mnlN9d8S+uNw7f
 KHvKlNK6qPHbGl2RNyIZOSfkv6Q1rGL4K3Xf7cX+/adYD3HsYozoflt4mKv568ZnWz7rqz2ZHWL
 zhAkA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

Hello,

As part of the integration into the mainline branch, the existing "gs_usb:
fixes" series was split into two parts when moving from version 10 to 11.

This series contains the patches that did not make it into version 11; they
are fixes for issues discovered by sashiko.

Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
Changes in v3:
- reordered patches
- patch #2: add fixes tag (sashiko)
- patch #3: explain why no fixes tag required (sashiko)
- patch #5: increase stats if interface not read, in case of error check
  overflow first
- patch #6: in case of error check overflow first
- patch #7: rephrase patch description
- patch #8: don't drop CAN Error frames with wrong DLC (sashiko)
- Link to v2: https://patch.msgid.link/20261208-b4-gs_usb-fixes-part2-v2-0-8ea2abd349a5@pengutronix.de

Changes in v2:
- patch #1: new
- patch #7: gs_update_state(): remove unused parameter data_length
  (sashiko)
- patch #7: gs_usb_host_frame_header_valid(): fix typo in error message
  (sashiko)
- Link to v1: https://patch.msgid.link/20261207-b4-gs_usb-fixes-part2-v1-0-d416d3ab50d2@pengutronix.de

Changes in v1:
- Link to previous series: https://patch.msgid.link/20261122-gs_usb-fixes-v10-0-7c165c35d04a@pengutronix.de

---
Marc Kleine-Budde (8):
      can: gs_usb: gs_usb_probe(): fix return value check of gs_make_candev()
      can: gs_usb: gs_usb_host_frame_header_valid(): drop CAN frames with invalid DLC
      can: gs_usb: gs_can_start_xmit(): mask invalid parts of CAN ID before sending
      can: gs_usb: detach all interfaces if usb_submit_urb() fails with -ENODEV
      can: gs_usb: gs_usb_get_gs_can(): consolidate validation of struct gs_can
      can: gs_usb: gs_usb_host_frame_header_valid(): new function to validate the host frame header
      can: gs_usb: gs_usb_get_rx_data_length(): new function decode the RX'ed data length
      can: gs_usb: gs_usb_host_frame_header_valid(): drop invalid CAN error frames

 drivers/net/can/usb/gs_usb.c | 235 ++++++++++++++++++++++++++++++-------------
 1 file changed, 167 insertions(+), 68 deletions(-)
---
base-commit: 94ef0b4ef70c0da4d5054ece589cb5c9b2bd579c
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git main
change-id: 20261130-b4-gs_usb-fixes-part2-50df459390c1

Best regards,
--  
Marc Kleine-Budde <mkl@pengutronix.de>

