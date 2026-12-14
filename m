Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797286005;
	b=dv1SAWG4eNaVWdycFurSkM9k4BnQQ50bjxYSIPlnPMO+QWQty7S9/wi0LO47Dh3AJ83h
	 zfWLL+RVUlVm/4FiYIkj3pFaaM9VzgB5pLC9gtfIWVeZ94hcn+nlv+AEkSSM16KDVsB7x
	 Bd9wSCxc84EJxgOWIDXkoyWfJAGuX/BGnkYnbuRJzdO6XkLbQnAkbM7zBxowxoDgye3lY
	 cL5YunHqHb99+QBtshaLrAiSt+2LfmDuI3IYkMeF7vic06OCJLt+bHAJcgnGDH5Ku2jhm
	 95QP58Lww6kovzFVrtpG6d+RMwczL3PRddjHtDTUsy0GDLPWzzwcRZdUgUoEftTHN8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797286005;
	h=DMARC-Filter:Received:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ZkA4o0SLb/KXm+NOtm1HsQKCE73AFG/M5XhlNnkxYSU=;
	b=a54r0GIA8QbNlm7nZmKq9HocWNu0vm9sGY6TRT2gVgBamsIUaiT2zTprBh8gPsQij8KK
	 m663aVHC3yErNu0J5y8aA39zinD/6bF5l6WT0bRooOf7XTCDaiRU+lQTVVmsvbS+BpVbt
	 i7n19cNPSPDtQgkrkeSygbNuj2NXRlmNf8AWAteyuJn8vr1Ok5P67Fh8Ud5G8qhyA5/yZ
	 YpdXdQG0zT3EYd1oGQz9owyCHUipG81LZgZR2PaG8snPGrwpHLd7Qu4WZ8SiHsKOQfGLE
	 z8oArBbJL8zSWt+iSdxbAcNwHrrs+juvSMUMreQEijB8SsaTyuBSM5Lk1AqvWAPST9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=EezBAbTx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FEA9606A31D;
	Mon, 14 Dec 2026 22:06:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FEA9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=EezBAbTx
Received: from pengutronix.de (p20030102af17cb009ed108b7efa8616a.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:9ed1:8b7:efa8:616a])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id CD3FB200591;
	Mon, 14 Dec 2026 23:06:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797285997;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=ZkA4o0SLb/KXm+NOtm1HsQKCE73AFG/M5XhlNnkxYSU=;
	b=EezBAbTxJmDQSKkYAWVasAHwo8EHVLe9Avo+Px8UnPzfnKeSwv4/lf4q/TNez+U+iLC01W
	JApMfMqRh/sBuBwXajSZLGxOzgYg3grBrwthkHXN5Qk83RIQVh1u9UWp0WauknfPR0t6cy
	7xpKgqN7hgamUDmGz6evUh2Q0GzfgOGrGiRnEN/uNc6n51+2lpikUFIEt25KPokWLmnEeY
	dL9n8UI1NcboU7n3W2BesTSsqPPkFXESpRvQFQnF5j/2iVd8Vbh8Rh4w+XzxeZJ4+XzrlX
	CxJAKMLM08Tn3GLPtq0CjzmIdPBPPqG6iAE+SjBU0ngcNCYuto2dW9IIyavTVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797285997;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=ZkA4o0SLb/KXm+NOtm1HsQKCE73AFG/M5XhlNnkxYSU=;
	b=Gklfzf3k7OcSHmNpzL9K7qhW3tdgyTyU4+sGS1UNAWPbvJ9f+pzCCsG+NYzMnSqZF3PDbd
	8Si1nuOjK7wg6M4XDB+Ey5Oopzyo90idAKZUohJtm88WLj2H0uje3pDTul5RqnAPUD6gNl
	kw5Aa5nbQD7ioVtz9lWWPRg8kJVm59MHZg5e3hqYKNDueXwAIBmOt1YeqlgjK9uCi7kJsb
	ZaMCiqG465Bv+BnDTHW7INxUFnDu0UY+ss+xXQW0OcDjFZfPitZ8ManlM+l08IsN4Vg4RM
	HZJivgv/b4jqbMCvCleZkSaVohMvVf0+hdju28p45ZPjQsgb30qhA/3SSf4BqQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797285997; a=rsa-sha256;
	cv=none;
	b=dNOAFSt4ksggVepBJX+/dq+H9+9X25kGUDFRnEKCe1t9Be3+HpyU4FzucRaVKkXhgI3XPQ
	D6BTuIN4H5ptvAo40sJEHIGyjvEE+MvwlrqGiyiEfc8Ik20jCESiQFk0b6uCD5DHbw/WLn
	p/AxM+ah0VGhhZ9B2K9fdSozEwUpFoP+aIyqhO3rl9oGkVXoEvMpga7kFa7rx3Gz3d+NF0
	/UkGN54x0oN6imA/Yq6uWGO3Y0/kUDeV6mHOXXPS3X/vLdOjB7FCdK0vx9jmVwUDv9QfxW
	GLhlqaCAlHm1wPMXIw+6amUhEjluwMDkTFE1SF+IWXcb8ju9VrLstFev76TY9Q==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH can-next v4 0/8] gs_usb: fixes part2
Date: Mon, 14 Dec 2026 23:06:21 +0100
Message-Id: <20261214-b4-gs_usb-fixes-part2-v4-0-df155ed6db9b@pengutronix.de>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XOTU7DMBAF4KtEXjPgv5SkK+5RVWgcT1MjxQm2E
 wVVuTvGdFEJshzNvG/ejUUKjiI7VjcWaHHRjT4P+qli3RV9T+Bsnpnk8iCE4mA09PF9jgYubqU
 IE4Ykoeb2outWtbwTLGenQGWdoyfWoQdPa2Ln302czQd16Ye93wb6nPPrdA8YjATdOAwuHStPq
 aRfBnS+EFcX0xi+SudFlESpJ/nrTr1FAAerxcEqNLmrfJvI93MKo3frs6XCLvKRavYomamGUKK
 xSrdY/0upB0roPUplSjRaIxlrlMU/1LZt38/YRNKiAQAA
X-Change-ID: 20261130-b4-gs_usb-fixes-part2-50df459390c1
To: Vincent Mailhol <mailhol@kernel.org>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>, kernel test robot <lkp@intel.com>, 
 Dan Carpenter <error27@gmail.com>, Sashiko <sashiko-bot@kernel.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=2778; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=J31BDgS9qmjE6HM+WsQ75Dj9mm0SIXPu83zcUQkhHPU=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYshWyEi6vuOQ7D4+pdS08kfsXvxXvRPzn80TrPx7+PvTS
 9VrdnF/6ShlYRDjYpAVU2RZ+uOEokCgQ2nvy4RJMHNYmUCGMHBxCsBEDt1hZDinuYjr0Tbn7sML
 iiRYbn6UPG9ut2j/k8v3WRrfGbnObe5iZHi/1L3irE5r/nI/j9oS6x+JZ1b8+x1YYL4rzKEouCx
 vEi8A
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

Hello,

As part of the integration into the mainline branch, the existing "gs_usb:
fixes" series was split into two parts when moving from version 10 to 11.

This series contains the patches that did not make it into version 11; they
are fixes for issues discovered by sashiko.

Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
Changes in v4:
- reordered patches
- patch #4: directly resubmit URB (sashiko)
- patch #5: directly resubmit URB (sashiko)
- patch #6: add missing return NULL if interface is not ready (sahsiko)
- patch #6: directly resubmit URB (sashiko)
- patch #7: directly resubmit URB (sashiko)
- Link to v3: https://patch.msgid.link/20261214-b4-gs_usb-fixes-part2-v3-0-1844aebdb3da@pengutronix.de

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
      can: gs_usb: detach all interfaces if usb_submit_urb() fails with -ENODEV
      can: gs_usb: gs_can_start_xmit(): mask invalid parts of CAN ID before sending
      can: gs_usb: gs_usb_host_frame_header_valid(): drop CAN frames with invalid DLC
      can: gs_usb: gs_usb_host_frame_header_valid(): move gs_host_frame_header::echo_id checks here
      can: gs_usb: gs_usb_get_gs_can(): consolidate validation of struct gs_can
      can: gs_usb: gs_usb_get_rx_data_length(): new function decode the RX'ed data length
      can: gs_usb: gs_usb_host_frame_header_valid(): drop invalid CAN error frames

 drivers/net/can/usb/gs_usb.c | 232 +++++++++++++++++++++++++++++++------------
 1 file changed, 167 insertions(+), 65 deletions(-)
---
base-commit: 94ef0b4ef70c0da4d5054ece589cb5c9b2bd579c
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git main
change-id: 20261130-b4-gs_usb-fixes-part2-50df459390c1

Best regards,
--  
Marc Kleine-Budde <mkl@pengutronix.de>

