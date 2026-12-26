Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798308599;
	b=SQMfQjEGCEzz7tjJ6R/jOZTD4u2Y1lHmmcdCmT4eJcZerou/UG6i7tLK8Q7FpaF6ffgl
	 0IKPviOCaiW8FB27cxqSy2e6RM26pHBGdYV8y8fkP/LKKrJKhOdG3dbBrpGWNb41SwsYe
	 7coXmDftfHH2Vp0vSKVmA94Q+CLce/lOL7SWj2ctXZ9sBKUXmUJQf8cYAx/hqYBKZ4uj5
	 1g115a6AZK0iQCsAoB6hERWCBuNBvh11KuKajYEBXMnAETVXl971gFfejEhLmadXgE7Hq
	 Iy30JmICUCfVbUnX/SQkp4bSPtRfMi7DOwQmh/UTw79V+7ZUclrEr+0Oy0hnmRaSeUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798308599;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=+CK6ebcTaECLwpXbrGgoefG45mjeI2xReo/ngXPPgvA=;
	b=DGjYUMIlJypp2o5wLjVh3nRhDrRSCc2f56FHYAOIJowdTXjS4NYJEvOevWZs1fwyviX1
	 yr1q8BicRcw/6PRv2v5oDKFLB77/11STOulfr3Rv7IVbEPZgfIDfTRvcqL+0uBaqyAug8
	 10OaP/er3qwUve7w1tT6gnf1/qk5AFMw/DN1lNvKWIlMZgcOis9LeSQEahAjoHZuLZzuy
	 xl+hi1ThqOfGHuy4eNp5J7LDoZnWkpNTUfVXspc6CkDsKrsa3xnA1Eicv+6SV/sX9GfYm
	 wny8bCCA39ngiXm0TB9r5NO2Ips/yLHS1DeqjFZryaAKbslgCtSko6Va5jSUHw8SAuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Okrab1gA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82DC6606A31F;
	Sat, 26 Dec 2026 18:09:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Okrab1gA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798308598;
	b=Yr8JV3UTcmn2Wh93Qm42E6d6dfQ90Abxww3zNspuWlzZHSeV+r1Rbn1KcIK3Cj0D9m8N
	 npkS0YvR8J5tljcNi15AqFbvYkthK2cJ1mJMBL0KMMxVsJwHB0V82dDrrT5A4t0ioD1ry
	 6UlVj0/T4HJDAaBA8mu5r4wQgijYfrrvh2k0e2wwEUiZ+k7k+jmSuHKdqKBqCiHyaCobE
	 XWb8ghjaS7XgV5fIeiXZDLNzhyqhXe2To1vg4N57vrfEmoaKitaOtEVSyeTu2+9zvrLlA
	 3XufN0s6yXRwBq7jkHaFY4RxPKrWBq+R3KbgzHLMBMANpAxlXRUdFs7a/tpjaF5s6hg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798308598;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=+CK6ebcTaECLwpXbrGgoefG45mjeI2xReo/ngXPPgvA=;
	b=drquNRGhKUiJVg6nB6oK7uxjQZQXwZ11YjVaRQ/i9tik+XQaay+BQMnwUjUkdLsXKUF6
	 BSruBXAzxJhpIbuDYGBLBXVrFKYN373GwuPLMivqSKtumUdgIcXa6XCj/XwRjFOByZKQH
	 ga+pkhLAwQbuyyuMvRFe+ILYw3/H2ybehUuPogOh1Z/7C7ZIYVVyVpZ1Ng3jM/NOq2Mbt
	 fus2alNsA5xc7ytvyt2IfHZ6EAY292f/COyYD7N+hL1l0ZgUa1D/X4tPAQMos1ZMRgX+F
	 9Tv5+psELzwKyJkGUe+Wgi3RARML3UL1cb7VO61ZA5GdQH50lUvLPkxIffCO6fLoFIQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 488631F000D9;
	Sat, 26 Dec 2026 18:09:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798308598;
	bh=+CK6ebcTaECLwpXbrGgoefG45mjeI2xReo/ngXPPgvA=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Okrab1gAa0HuaSMy+a00jeILNrPmO1Wxz1pJiaixUqvN/9i6qnGmhOxtb6VwpPgke
	 D1uZpVeiZt7WsJSyFHqFNfMxLunEnzHVeMJ3brNsJeGIQgNtAkMVr4h/Py0e08HJeE
	 fYgyXjgK8i1OY83hqqh9Jq5wjolwpQKIdfib846vo6PlFNWbkrzTbS8AK0AqMyrOJx
	 b4TEmoh1goRTZQcZUvoXW+Ba9SX1OR7brjZYtAgQuZiGU7ip2o97hPIFCE/eyPkZrx
	 ycG4ctJc/7ACsByaQz7z/3ooKZmDtZ61M0YsLSCOTjExnOoyCGxFSm6nR71o/kE9Ud
	 Xp2atnNR0M/ig==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BA1D957DD0;
	Sat, 26 Dec 2026 18:09:57 +0000 (UTC)
From: Bin Kong via B4 Relay <devnull+0x200kb.gmail.com@kernel.org>
Subject: [PATCH 0/2] wifi: wcn36xx: Fix early SMD receive and vif_list
 initialization races
Date: Sun, 27 Dec 2026 02:09:53 +0800
Message-Id: <20261227-lumia-09-wcn36xx-smd-init-v1-0-f4c5d8bae3fc@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAPECMGsC/yXMQQ6CMBBA0auQWTtJO42gXsWwqGXQMVJNB7AJ4
 e4WXL7F/wsoJ2GFS7VA4llU3rHAHioIDx/vjNIVAxmqLVGDr2kQj+aM3xBdnTPq0KFEGdHR8US
 98cbaBkr/SdxL3t/X9m+dbk8O4zaEdf0BBkertn0AAAA=
X-Change-ID: 20261227-lumia-09-wcn36xx-smd-init-32582f0a0117
To: Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, wcn36xx@lists.infradead.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Bin Kong <0x200kb@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798308595; l=1399;
 i=0x200kb@gmail.com; s=lumia-b4; h=from:subject:message-id;
 bh=4sr1lUuJDQp7LhlLe6q1fWN1Ur0LHOVHJ6/w6ofJtjw=;
 b=Sf2LMDVs13CTrJmpFH8DngZnnzI+6bf8/KBf9gt2yD+x+ywARI/lcAQD3mC5zuoo0pFdwacEh
 1gqUda9xJ2fC/UZ+g3CbP+i+m0DsajAFkjaNCMFJcTSXOSOVKAoTXCJ
X-Developer-Key: i=0x200kb@gmail.com; a=ed25519;
 pk=JxrXstI7t0Ch0PtgQy9T7B6frkqCxfLPD8H4RK9kxxU=
X-Endpoint-Received: by B4 Relay for 0x200kb@gmail.com/lumia-b4 with
 auth_id=1779
X-Original-From: Bin Kong <0x200kb@gmail.com>
Reply-To: 0x200kb@gmail.com

Base: linux-next (next-20261221)

Two initialization ordering fixes for wcn36xx SMD receive handling:
1. Initialize the HAL receive lock and completion before opening the
   WLAN_CTRL RPMsg channel in probe, guard hal_buf/completion handoff
   with hal_rsp_pending, and publish/detach hal_ind_wq under the same
   lock. Fixes a real "spinlock bad magic" crash observed during WCNSS
   remoteproc recovery.
2. Initialize wcn->vif_list before wcn36xx_smd_open() in wcn36xx_start()
   so early indication work cannot traverse an uninitialized list head.

Tool disclosure: an AI coding assistant assisted with investigating the
RIVA recovery oops and drafting these patches; both fixes were verified
on real WCN3660 hardware (Nokia Lumia 1020 RM-875) running Linux 6.12
and rebased onto linux-next (next-20261221).

---
Bin Kong (2):
      wifi: wcn36xx: Prepare SMD receive state before opening WLAN_CTRL
      wifi: wcn36xx: Initialize vif_list before opening SMD

 drivers/net/wireless/ath/wcn36xx/main.c    |  7 +++-
 drivers/net/wireless/ath/wcn36xx/smd.c     | 66 +++++++++++++++++++++++-------
 drivers/net/wireless/ath/wcn36xx/wcn36xx.h |  4 +-
 3 files changed, 60 insertions(+), 17 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261227-lumia-09-wcn36xx-smd-init-32582f0a0117

Best regards,
--  
Bin Kong <0x200kb@gmail.com>


