Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750891;
	b=QfunVtiKNCWiDCoeZM58mf9xKNLkBtWAnKM4eoB8gsMkaiIzXi96dmEHUdYcz6Ko/A89
	 VQs1H/QqIcSS27ghhaZPqNQ3cONmFFDFnV4In/c6T1FrdRkfn81eGzCfWVnCTPKy9623X
	 k6PAUCu2h0CHUCJhmFRIsBUJHHuRPMa55BcOCPu5isA5RKw60FtnsqHfQ/JvPZ5LfoCWh
	 g5pNwCUFdY2h3OXt41Mu1/1aEAcR/uBYxkTE1LanxypG/tp8a/qCnIbx7KTdVrRqygHmy
	 xJ0HNZLWVXazcZ3quCXXky4SxJsQfWG2OzUfYGhMoCQ9ccpSSQVCW7iJSMSEqOokIxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750891;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=e0mu60bW6JLYkgcp0Hwht1JKSD5BLqj7pG7MxUSSHF0=;
	b=kZ7bg50n31mkqqA7ixH5LXrk6I8On9o9iffSNuV+G7+o0UfaOC0r0RygfKX79tEmPc0L
	 2OWYwyDfg38waq9TVU458W2y9hnLT8VnDv4GhNzaUuS8XLX3neAX1EhnwldiqZdL4TLzH
	 9I9uedQFoUziUV8wQ/KFZpLrMsmDlq4df39H1aXzb8i26z/eVoboq5qwttlzlo15u2Cu6
	 lbBeN4AqkfDkTP5gEvCrqPBXQ7zgzjgXL2xKuTHbW+Z4FHTxsTR6dsf1u9Fa2pEcSjIbd
	 63NltUxcaqgAWS3JYsZo6YR+fSpXiBwR9kt4VZLvY2B+P5Q/ylsKfZjkOr199xPS9qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jannau.net;
	spf=pass smtp.mailfrom=jannau.net;
	dkim=pass header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b=0aBiWv+6;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=JNTt5SD6;
	arc=none smtp.remote-ip=202.12.124.158
Received: from fhigh-b7-smtp.messagingengine.com (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35162606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:28:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35162606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jannau.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jannau.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b=0aBiWv+6;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=JNTt5SD6
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 5B28F7A0270
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 12:28:09 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Tue, 08 Dec 2026 12:28:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jannau.net; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm2; t=1796750888; x=1796837288; bh=e0
	mu60bW6JLYkgcp0Hwht1JKSD5BLqj7pG7MxUSSHF0=; b=0aBiWv+6NC5ToYTvQp
	fOSkRhdhBrFJHZT+4cAPeo9Hq2ZoN1FoRu7iH82Zsh/jjUGdoi2gWnBVjNUtlZ2m
	PmXawOuXlEREbqS+xu//kVf+dw9ow+Y3qc4esUgBnDKTUxNNiVXFx51O70+YRM9H
	BIFHdTyZKs8ryGrmADt7/MWgT1w75XIkAJBeBr+6OEVJFRF9++6PJ6JnixHfON4J
	5yMUI5PpGV+3rjWFx6S5XfaMBMUIHVjAfnfdxKSEgQLiXBYc4C4AN3LaiagNAktB
	cFfzPEV6ptjN8RaBbIfoHACmW7vXwwvjdxCIpC+fL5hEjuaaBvZ57RrxMZvmcECz
	wBnA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1796750888; x=1796837288; bh=e0mu60bW6JLYkgcp0Hwht1JKSD5B
	Lqj7pG7MxUSSHF0=; b=JNTt5SD62Xg/2Irkfn2MVb3mYBHUpuTIlz3hU22sEKG2
	tAGYEH2Co7GMPgXDrA4dc9f+GmUzAt1Nlvw1+dDNESlnGM2kOzC+Lp5baCjaZ4pK
	aV8kM9Nd5lcS5hnPDZ7ph0bqyg9nfcznaw8lpM8I1O23kdMAAISPsGFJVhmNy3nv
	3FfbsMfqlDnr4R2XOdLvUUsVcUzBp+dZgausJShMV/XzF0gyEufCFEDPztZe46GJ
	b702BbAs7gU9KrnmdTuX7M3C77Jpk1DUpielfQ7Ps6qL8W5Abw6is7XiGLkcPqLO
	p8uIAmA4JXTXWkj6MijeqtrD5+NrVEQQ7geVZdFbrw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=jannau.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796750888; d=jannau.net;
	mf=PGpAamFubmF1Lm5ldD4=; rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:YgqykTzIRLriwZ6siLLqUAHoGwFncSqpuVA5kusziXlNeY0
	fxcljYjdt4ALcXbTR6JPGwwKSl1g8JZcNFkD82rruKHJQ1NVpD0tlCzz6JC9bXnw
	PReRU7inlOa5hwdIhBEcM1phW/poQ5sMuKj4qx/Fyd+2LGyAUmb36W6V1FoY4h0K
	xyBNbvOcv5PPWX1Sbi6CS2paOdUT42l5yldRyjIS3Dq0UNF4HCjdpoaSEQDGSmcL
	K7WhEO/PqjyFFuXAE11rUDOhbBKj/dAY4Fd61WKB9X5S4LDOm3DJRBssdr6ZaeAW
	RMUy4Exjrz7bzBu+Ghe0g5LFWLCWoOuehQWg/Xg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:Ji89FRtSslgioH4D0nYD8TiHEFanvOUEFMo8YYfTS1g=:bLCnvLygkTKDjAOkIOoN03l8TVirQvimD+cdyo98kCM=;
X-ME-Sender: <xms:KD4Ya0Hw9wreJmMhWeJEkAb0tqT2c63lLBwNCwww6IVDkLfhQER1_A>
    <xme:KD4YazUpWiB8ezf8o0F20NdZLWzuNscDV31UOBZyEIRWaf1mdRwItf1HJtT-rgIJG
    zGKyp0PfUY4vc_siMZfpd7ArcSe4YhAV5rmUfmlmE1mZEUObIaKPb8>
X-ME-Received: <xmr:KD4Ya4-SBU4sLEqDVOPv9iV_tkyq9fbDJjdy26dBbtmJJlme1zSQnFtky-KVR6l8gh9cKaV7JLVjfaUk92wrTG_QhhT0DzuL8dmR>
X-ME-Proxy-Cause: dmFkZTFhyzMZpAlbx5fJ2c+90iu7qjXFNCvfUQyegtKe7GIO3mg26PekiYo3Vdks3RR/P1
    WPrc6DEnZhIemau2saOivghgCH12VVWsaBztWYxKoloQSTaXNZjOdJ4uYOlsVZIHwre4QP
    i6dUGuy6GjUdgCJ2vDHRDpweBtzMsdxix+cUywS/FACa0wJdLL7pD0pE6QZeKQfw+StGDn
    lFk1QrkD4MQioUo4YvfDlkAKMjjTQAk2MWSgtKUsljTxRxngo9scSMoGsLc0ZG0Ba1fgcG
    U0I2VUNN1aWgEVPONUZJQygfultDKP9jrk5CkdBLiVmZePlaIRp61z7jJpxrwTqeqZFhFl
    4gRzOQ75wgwtCYU0/RdZBEqks4XzhspTlxk13OJjwgIyCcfRCyvsMqsIk19QtXvipCWgSG
    WCgqZTMcdxYcFUVqsOd0XUy8QEtvDfRn3fMffYTbzaetftY+QpaFCwrldC6VBtDWWaEOyN
    g+Lp8rkagMq7chgIpXoCtlAeQF53vvrxZGfTEP4TNmMsC/X9fxDEWgAqIjDZI44og2g6Y0
    hfId7/lzzryKI/rdSE7rLL8k7ZasUYK+opka79eydfVVXx1XLAEutykCT5Q1L8AZnqJon0
    S6seD8sDkC5liyxiGsyWVH9RO4n1WCRC7vj4bZmFmZhCBkvrsl8wmWjfK0Fw
X-ME-Proxy: <xmx:KD4Ya47xURpgm-Oos84uRYpS_3Z3mrnjfM3CANpi9Dtm1_gxaQuw8g>
    <xmx:KD4Ya5kvTDChKKhxPBsvDJwj40WeLvcaGnqTO_U6X-dCLMEKbEm1ig>
    <xmx:KD4YazFAuPTtSZS7JV9DYlU9kCIRWHxfXU43sp8GivhJqqx8vJC8qQ>
    <xmx:KD4Ya4-emV7DFeNcBQSYbXnV1Hqg2Pai_9CsURcIeobw2ilfUxfaBA>
    <xmx:KD4YazAk6UFjZH_Rsme3vBL6QZSC3wdzLnsBGVMwaIL_GyF83zJ0Tudp>
Feedback-ID: i47b949f6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 12:28:07 -0500 (EST)
From: Janne Grunau <j@jannau.net>
Subject: [PATCH v5 0/3] net: atlantic: AQC113: Fix regression on Apple
 silicon systems
Date: Tue, 08 Dec 2026 18:27:57 +0100
Message-Id: <20261208-net-atlantic-aq113-apple-l2-filter-slots-v5-0-0eba42c741ed@jannau.net>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/53NvW6DMBRA4Vex7syt/As2U9+jymDsS+MKGYpdl
 Cri3atkaapMdD3Dd65QaE1UoGdXWGlLJc0ZemYaBuHs8zthitAzkFy2gssWM1X0dfK5poD+Uwi
 FflkmwknimKZKK5ZprgVbpaURJhglLDQMlpXGdLmv3k4Ng3MqdV6/7+dN3Oo/JptAjrGT5NzQO
 mPV64fP2X+9ZKpwu2zyVxbcHpAlcuSDszZyJUJnn2T1IMvugKyQ42BoHIKQOobwJOtH2R2QNXL
 0KoaBuHZtF//I+77/AGoMp1LvAQAA
X-Change-ID: 20261026-net-atlantic-aq113-apple-l2-filter-slots-6342515c5318
To: Sukhdeep Singh <sukhdeeps@marvell.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Janne Grunau <j@jannau.net>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3812; i=j@jannau.net;
 s=yk2025; h=from:subject:message-id;
 bh=bLCnvLygkTKDjAOkIOoN03l8TVirQvimD+cdyo98kCM=;
 b=owGbwMvMwCW2UNrmdq9+ahrjabUkhmwJO9VsnW9/d4hN+M2d2CPv0V81/XTffatD/fFikT683
 +JnbizoKGVhEONikBVTZEnSftnBsLpGMab2QRjMHFYmkCEMXJwCMBGzSob/uaJFE/wfcS3NLm5c
 ePXMu8uNTgUvKj6ob+ALDzp1rnrGCob/VREp1fpXehQrbVOFf/TzNzwPXiYdOr9RSN2jdde1Cez
 8AA==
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
Changes in v5:
- Factor promiscuous mode / multicast config out instead of copying it
- Split variable declarion / initialisation inihw_atl2_hw_packet_filter_set
- Link to v4: https://lore.kernel.org/r/20261129-net-atlantic-aq113-apple-l2-filter-slots-v4-0-a3dcbe04967d@jannau.net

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

 drivers/net/ethernet/aquantia/atlantic/aq_hw.h     |  2 ++
 drivers/net/ethernet/aquantia/atlantic/aq_nic.c    |  9 ++++---
 .../ethernet/aquantia/atlantic/hw_atl/hw_atl_a0.c  |  7 +++++
 .../ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.c  | 24 +++++++++++++----
 .../ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.h  |  4 +--
 .../ethernet/aquantia/atlantic/hw_atl2/hw_atl2.c   | 31 ++++++++++++++++++++--
 .../aquantia/atlantic/hw_atl2/hw_atl2_utils_fw.c   |  4 ++-
 7 files changed, 68 insertions(+), 13 deletions(-)
---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261026-net-atlantic-aq113-apple-l2-filter-slots-6342515c5318

Best regards,
-- 
Janne Grunau <j@jannau.net>

