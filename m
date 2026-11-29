Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795973577;
	b=FaGPUMP8/yCkRt4kL2TFRRR3LzOldfOUkfXMi+zBiC9vN6zlekeCum4bkTjvJUOBqBCW
	 NzBepDSY2oOZUyiP+W7LssP9q5O/9Mu4vYgGe0uCvQyb76Pv3XNvxgQLkNRA1P/uLo+nW
	 WNNqVicLfC5LXcgqDtAokxfbeqrQnkWIxM9zm1peoPw0S4/RBZ9nVFDSRK3s1V190AOQv
	 3rcFNmX1i9dwsKJpfyYKeWUopyIYf2NYA066blN7/CYUqF7o6oia4YymLk98l3Hht0WY/
	 AmQ8hsc6GuHX4ckwtwdg4rdH17o6XNSQ7BheRyPFA213NE3ah5sHd2++Pg1BfoG/24g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795973577;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=fWJ/mJW7iTHcKjn+Ud4j4i6Py01cVDZG2lmby9BGpBc=;
	b=U9XI25WS8StjqumD9FztE1h4ZDMI9x7cduAdgK/YRmyBgbx+U6Rz+MFbUagh6ZZaMHkL
	 4ultalAMMKSsBHTtEtlOqYuzgyly0STmHpnzZBbY4gsv8jM0CJPpWmnrjGyOTwX4k8t8o
	 AD9fJ1d8FTEwOP189R2OBU0ajPGk+K2VHO2dgbRuWpg94SLvIXVz+BCfqXaHH24XXYtCV
	 GOrZLOmURN9wJe+HepM43gAkwiqT3+tvnQ6jvF6oVzZ1kHc9CrEvSzXDYeHO1EKc2fmvx
	 15dodklW/+7MDSPTaKoI3AOzCod6HQDmHPE9/zDh5R+CLDj6pg0w9j7I3ZI9KxZdIvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jannau.net;
	spf=pass smtp.mailfrom=jannau.net;
	dkim=pass header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b=rWuvKivE;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=bLuj+3R8;
	arc=none smtp.remote-ip=202.12.124.159
Received: from fhigh-b8-smtp.messagingengine.com (fhigh-b8-smtp.messagingengine.com [202.12.124.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 881C7606A331
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 17:32:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 881C7606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jannau.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jannau.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b=rWuvKivE;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=bLuj+3R8
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 070897A0497
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 12:32:56 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-03.internal (MEProxy); Sun, 29 Nov 2026 12:32:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jannau.net; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm2; t=1795973574; x=1796059974; bh=fW
	J/mJW7iTHcKjn+Ud4j4i6Py01cVDZG2lmby9BGpBc=; b=rWuvKivE97NrTPH8Zs
	gWekbyplUFtrvuf9k3fu0DXiisR+Kig7q9w7TzIeefhleaUeBBsOvkWLqx5+eDjZ
	ziHkxVhG2MecKs3e85sI30VmXCfbkXLqsmqTYRa6q5B1p0mvoRQiZli5R3YK4u2Z
	u3+PyNsQ7rrcBvC0w1jMj0vZqbaRyukTgu3NJdZdox4eyEsZ4KEmCAvJ+K2Ly+Ge
	nPXkBRRbFx1CY5obu/oQtl0+bkiQkKHaxasVfg6sgv3tK1zL0UKWLPxe29KcFvqR
	wKjEMh44Rfo7yMStr6VvP9g7x6pYSbS61k6fYI2s5E+AyWo/2yDiR4ZZzK4JbVSe
	6fCQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm3; t=1795973574; x=1796059974; bh=fWJ/mJW7iTHcKjn+Ud4j4i6Py01c
	VDZG2lmby9BGpBc=; b=bLuj+3R8v2ZIcT6pVuJnEF8BCtyOg34rMU8/AHdZkwSO
	DAa6wc9o7DSXnQ9vMma62AXCMHxC90z5vHo6eNJf5hiuL74KIIUY4cGHnBuJ7Q65
	wDPZWSijm7kVK6/z7GZdgQZRrdAVt/4HftaOdi8xzbxnGhOHteFj2YXNwIx+XHqR
	PqKQmWHGWkPXVcbnyH45+AlmvXrJtgRJzN7VbbJie5kbGMa/ZoDr3ptIsJmIX/u7
	HkIlOviFfjnGS4zwdbK+481qcTTQQDPe9H//n+BF8oetgBPl21lonulutQwnyfjs
	Maq4jmCgPsN5dp6MZgKhUXrselbohbzs0/1vDx8sJg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=jannau.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1795973574; d=jannau.net;
	mf=PGpAamFubmF1Lm5ldD4=; rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:i8mFufdnL1c6/REfdll96trLIrVZfADjiOwNyLsZvu07K4r
	1tGlngIFixCiago7cwY6hupP1UAyjC+rhIu4QbI9dTc5ydi9W7elPSbR74pHwtXt
	jRK6HPsklueEFnQUAnV2gDR6wa/LmV0x4D02clEnQpU+W1aq0Vq72Iqu96XXEtqi
	JTiP0Y3A9L5xQrLnd0G5JjPDAi+oKy3X0IvQFibnVYEDDUIvJrgr2mPKClrVRP3L
	JtWvah8xsEUgsG7sdVn5aVWHYywVzxfpTpwW0uWKuFRxs6FRi9flUJ583I4TeO8B
	tDt3MW8zS6WI6Pw65+JAhNzAO83klouVJm0ZtrQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:gRrlA/j5LkL+cLa8/jEAUIdxxjJWTAwnZZTz1gsoCO8=:40vJI898iK2tT5Tb3AwAkpkXCYP2GjR/Vulq9ZH92ZE=;
X-ME-Sender: <xms:xmEMa9aE3Aj7OSKcBE4FNl1ct1wywbiSLCRNMW-WcmyXQq1yEZLnPw>
    <xme:xmEMa6ZKh8dIvldhsN1SNbi78OwQbtOlHU43yE--6etVEUOq54lvZ950hBp1oqem8
    XkEhfjo979HZ1KOzaAjTyW7WLonzpqWaWRZuPT-NVeHNQoxjBRchzo>
X-ME-Received: <xmr:xmEMa6xVdNq_ULWoODC8RjhmyxOUoowvCIAWSKcBh6hP87b2ETYPjK2R1BePO1wpb7_lr4JhJJkmNmitNHw_H7bRA54pxTEXi0Brzg>
X-ME-Proxy-Cause: dmFkZTFh4Y6w20Ww0My0TLqe938KzJhYslUQNdq+1RdZgOphbJZqniANCIJRyQK/vvakbe
    onMaAZ88uX90azamLfxzTeGVB3jRr3iWx8g6TOIz0VdaRIhdTGpja2xP/ih5f4j1R9lnU+
    a2fXkMa1HXjt7d2zy1L5laK6REui/RORCWdLAA7Q85OT5F0phU7TLOy9CNbnP1hIPaN1g4
    mRrCoJ+XHk8kmTKWyCFZbVxgXB5TUKs6HcDeVkPHBsUkMcW1HfLWLhwnG0ba3FD+s2I8M9
    h49kkmjhPIs5XICBafaOqccDBXbQE8suO53fBQ3NFShJExBGdgjA2LXHB2nTvWFAtQ5zrl
    49sEYgZQW2sqOie532/FhrqwD/vhG+0xA/h/qXael5O+OMaQw+KEyFa9pXtapReSKitOnV
    KUc9Gn9A/wArTE7DV/hX1UsUD2oz7WvWdXTc7zMsL2yroATVNiXacV3ptGpDU0NLGRj9iS
    wZiRtAs102GRiAek+5MHm9l0He0jqJUx7bXeJW4EfEXKTwsAmPHzsVA44OtC/yinoH4jNT
    JQa4uiAMAgEz6+az+RMUMEEDuq6augf1sglT2bJ6GCR9gdtmtmWqk8Gmvm6/s6EzvlqLi5
    norwowG73K9nEkoOne94mooV67+TeOgOmcgHXLRCSs8RCKwP9KfMd6zJ9MPg
X-ME-Proxy: <xmx:xmEMa-cSg20ieI91qU0_YkRxTJmmwNQJKC6o5Y-979S-smwAZSYvGw>
    <xmx:xmEMa35YOazPPyEvVJxfWjpFnVckIxl25diQB5812LEB6j3w_xTMbw>
    <xmx:xmEMa7JnjBQbJK_cWR0-17tbKFWG8r5rPOQ0U78_u2nAL5nYkDCRpA>
    <xmx:xmEMa3xWWNBrXZHW4lWWoYjGvyUD0VOlBIk8se827rh5n5of2anQTQ>
    <xmx:xmEMa9Xz6_-aLQcdJZkdFT0PvDazrCh9q7rfCrsbdVMrEzQIDKRgOGsz>
Feedback-ID: i47b949f6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 29 Nov 2026 12:32:53 -0500 (EST)
From: Janne Grunau <j@jannau.net>
Subject: [PATCH v4 0/3] net: atlantic: AQC113: Fix regression on Apple
 silicon systems
Date: Sun, 29 Nov 2026 18:32:46 +0100
Message-Id: <20261129-net-atlantic-aq113-apple-l2-filter-slots-v4-0-a3dcbe04967d@jannau.net>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/53NsU7DMBCA4Vexbs4hnx0nTibeA3VwnAs1spxgm
 6ioyrujdgHEVNZ/+P4rFM6BC4ziCpn3UMKaYBRtI8CfXXplDDOMApRUHUnVYeKKrkaXavDo3ok
 0um2LjFHhEmLljCWutWCnW2XIeKPJQiNgy7yEy331cmoEnEOpa/68n3e61X9MdkKJc694GKZuM
 FY/v7mU3MdT4gq3y66+ZZL2AVmhRDkN1s5Sk+/tH1n/kFX/gKxR4mR4mTypdvb+l3wcxxfo7tR
 alQEAAA==
X-Change-ID: 20261026-net-atlantic-aq113-apple-l2-filter-slots-6342515c5318
To: Sukhdeep Singh <sukhdeeps@marvell.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Janne Grunau <j@jannau.net>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3507; i=j@jannau.net;
 s=yk2025; h=from:subject:message-id;
 bh=40vJI898iK2tT5Tb3AwAkpkXCYP2GjR/Vulq9ZH92ZE=;
 b=owGbwMvMwCW2UNrmdq9+ahrjabUkhmyexMPva+fmmFmvNj3MOn9zkmRR0LbO5oz3QV+sszwPV
 utHaFh0lLIwiHExyIopsiRpv+xgWF2jGFP7IAxmDisTyBAGLk4BmMjXdIb/1bteM5UX2CruEfiU
 +LlZOczg3LTGp6FSre8Lqx+dVrSczPBX0itEsdj8wvETx9xftV/w3vbstZPR9P5fLJJ5emLPnW8
 yAAA=
X-Developer-Key: i=j@jannau.net; a=openpgp;
 fpr=8B336A6BE4E5695E89B8532B81E806F586338419

Hej,

commit 6c1ca112a6e4 ("net: atlantic: fix AQC113 HW init: ART, L2 filter
slot, MAC address") broke data transmission on Apple silicon systems
with integrated AQC113. The commit uses the queried filter caps from the
firmware which may result in using L2 filter slots starting from
`l2_filters_base_index`.
hw_atl_b0_hw_packet_filter_set() is not aware of this change and enables
/disables L2 filter slots starting from index 0. When the firmware
reported `l2_filters_base_index` is high enough (9 on Apple systems) it
will likely disable the L2 filter for the NIC's own MAC address
resulting in a complete loss of data transmission.
Another issue is that the number of available L2 filter slots might
smaller than AQ_HW_MULTICAST_ADDRESS_MAX (32). This is the case on Apple
systems with `l2_filter_count` == 29. To avoid -EBADRQC when L2 filters
run out query the number of filter slots from the hardware.

The fixes in this series restores Ethernet data transmission on an Apple
M1 Max Mac Studio and supersedes my previous "fix" in [1].

Link: https://lore.kernel.org/r/20261024-net-atlantic-aq113-apple-regression-v1-1-b8305415a8b1@jannau.net [1]

Signed-off-by: Janne Grunau <j@jannau.net>
---
Changes in v4:
- clamp fw supplied l2_filter_count to 1 - HW_ATL2_MAC_MAX - l2_filters_base_index
- simplified min_t to plain min()
- fix 0 vs. 1 based indexing error in hw_atl2_hw_packet_filter_set()
- rewritten commit messages
- Link to v3: https://lore.kernel.org/r/20261127-net-atlantic-aq113-apple-l2-filter-slots-v3-0-b5efbc124dcc@jannau.net

Changes in v3:
- fix off-by-one error in hw_atl2_hw_packet_filter_set()
- ensure hw_atl2_hw_packet_filter_set programs only valid L2 filter slots
- validate firmware provided l2_filter_count
- swap order of changes to avoid introducing temporary issues with the
  main fix
- rename added hw ops function and switched return value to unsigned int
- fix typos and rewrite commit messages
- Link to v2: https://lore.kernel.org/r/20261108-net-atlantic-aq113-apple-l2-filter-slots-v2-0-0b988d031c78@jannau.net

Changes in v2:
- Leave atl_b0 as is and copy hw_atl_b0_hw_packet_filter_set to hw_atl2
  to adapt it
- Enable L2 filters for multicast addresses correctly
- Query the number of available L2 filter slots from HW to avoid
  -EBADRQC if it exceeds `l2_filter_count - 1` and use promiscuous mode
  instead in aq_nic_set_multicast_list()
- Link to v1: https://lore.kernel.org/r/20261026-net-atlantic-aq113-apple-l2-filter-slots-v1-0-d72e99b69583@jannau.net

---
Janne Grunau (3):
      net: atlantic: AQC113: Clamp L2 filter count to [1, 38]
      net: atlantic: AQC113: Limit multicast filters to available slots
      net: atlantic: AQC113: Fix hw_atl2_hw_packet_filter_set for L2 filter base index > 0

 drivers/net/ethernet/aquantia/atlantic/aq_hw.h     |  2 +
 drivers/net/ethernet/aquantia/atlantic/aq_nic.c    |  9 +++--
 .../ethernet/aquantia/atlantic/hw_atl/hw_atl_a0.c  |  7 ++++
 .../ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.c  | 11 ++++-
 .../ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.h  |  3 --
 .../ethernet/aquantia/atlantic/hw_atl2/hw_atl2.c   | 47 +++++++++++++++++++++-
 .../aquantia/atlantic/hw_atl2/hw_atl2_utils_fw.c   |  4 +-
 7 files changed, 72 insertions(+), 11 deletions(-)
---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261026-net-atlantic-aq113-apple-l2-filter-slots-6342515c5318

Best regards,
-- 
Janne Grunau <j@jannau.net>

