Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506550;
	b=ir3ODxpJdQYd2bbXQwmTT6YguKletziRuOhkiFOSlrIYx1Myr2pZeTAsunKfh3360CcR
	 Tf2IgGPIt2jX3qoMXersWc7Ba967iLU0fO1mWvmsljf/fMW0ulMlwcmFxuQdoF+Wsr9F0
	 k29fQRlSynhBhzGjbt3r9QMB9Dcp8InZ0ItLATtnQxIMjWILjDLHssD3sX00D+oL1qUhv
	 Xqds0jKqFgui8Qn0RJFdbpEz8ONfcdIU0CKx0724NjjAgmJo+2WbQPZGFGNQeDlEyuC6v
	 NrP0R2SxFbjK9vgR7svOGc8VEdTXyfPjXliHzWM5OFNZrjLrajfKXZaZs7Jzj56l5mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506550;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=ROF/ByWKbquzulhxB1UAR4RtkZOAExw/F4iMaZBzz9A=;
	b=HhKT7fhpNNWYlee0lkekPYOUuM+cjNrrC2oTnL6ftzAB9KvIn211y554yGkPoWPxr2Gy
	 YnPkO9EmxsJe55o4Ywkik57Kf70AdMuqHLyM1kop+L44EEcu73OYdjiny48n8HgMV39ZP
	 KQJ4Q9jhLjmB0m+sxeg79Jm1EEmTA/mv75cwXjUcuMxu2JU2zUHhZ5EbBEsob37uxmpYR
	 cCBYdgrGVCGkIOfsdb5kx1QNp+vKz+YnpkYNOVbVN25hf9WzGckB0fan7YJdexCWszcEF
	 OOAKn0Nc6egit+exQi8u6FO3Q+VOGfvEQJCUGeSyAbfQoItqryj9FSMQovhKTgtcDwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jannau.net;
	spf=pass smtp.mailfrom=jannau.net;
	dkim=pass header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm3 header.b=doijum8G;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=pH3IB4rL;
	arc=none smtp.remote-ip=103.168.172.152
Received: from fhigh-a1-smtp.messagingengine.com (fhigh-a1-smtp.messagingengine.com [103.168.172.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7B60606A33A
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 11:22:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7B60606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jannau.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jannau.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm3 header.b=doijum8G;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=pH3IB4rL
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id ED2361400111
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 06:22:28 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Thu, 17 Dec 2026 06:22:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jannau.net; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm3; t=1797506548; x=1797592948; bh=RO
	F/ByWKbquzulhxB1UAR4RtkZOAExw/F4iMaZBzz9A=; b=doijum8GqRr20f/xPI
	9QcJAW2TMItoWQynfk+YL/Tw7A9mQIegiJcrG7bNSDbCth4u0lXWrH8w69TyY38J
	DlJncWJzE/A3q9s2kslGrUrjAITIe0psZMHTrthwitTap/Hws36/ljQvu5BrD7hE
	Sdrq0+mZMI3wuua96vDSWGk+khYeDyXG00iSSWBaPyckAUnEjj38IgfT5t35cXp7
	pusEqy1jLz5a91MJxXpkomKJb953X8x84YwsmTzqq22SDAVzRSJ4VWS+WvOiEoJP
	WAS4e93ZaJXh+hCQTXSEP/+Sy7jEbGvKV5Fa4FXxWA2bShS4pMcQVgBXTPYxrgM4
	WiTw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797506548; x=1797592948; bh=ROF/ByWKbquzulhxB1UAR4RtkZOA
	Exw/F4iMaZBzz9A=; b=pH3IB4rLe4NxIpxTC1LquPzc8cEmg0X7RRu7+sw6rr62
	eIw6aEj4H6yZL26ZIxSaIv17mblXgjkJ3aJw8zKIIP+XEZV9ayJDLPcXsMpaDI+Q
	rQBqhA4yhLMuXttKiaurpTNN4cI2kRTHToHv+xanQWUDLKcKaAeMDsU4tLNRWGxC
	4i9BRIaYpyJ1bfDB9VafoIZMra/99LZCd60V0TJc/eImqwu7SR3/JaPcaQckf78o
	grJM0IhtXBV/NxPycGNiEdz6j+Zd/wpmCMxPJWSE/IHwRurkht5Phe8KZrsAvmd+
	6mtAQY8406wguIufDa1i7U18RO7DAJ1vfp9RNHsEWg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=jannau.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797506548; d=jannau.net;
	mf=PGpAamFubmF1Lm5ldD4=; rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:HDdR1ng5U2REY5dCkD+pkfxX146wftbsAAyk8xG8A4B8LSb
	vgEbNH5RaTJ+2CPzL/Qm5pOK90tVKHtXGUCj5tDTBL8s2f0d5CBh7IMFsCSwarZ7
	EGgZ+/wElYhXMppXz5kDl7dWJsz7yDZhtjzfhy5xxy8W6OrhRbQYy9kJOMGmqHDP
	XmgR0jCJLh6Q8PTSGO8dR8XcgIq9gEGoJQNzTu154ydGJHk5c/grBeX5AERC5bMz
	K/LIjWPSrxnvX9s8YBm2m/+fXHJgGHUBMprpdl3H+25a1QrhD6M47LHrI+rzHOBD
	JHJUCwACK73weQqUtcQ9pau0PV5ve9cAEobHXFA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:f0HIXqZbPnDYhhDdWqy3l750EfJzQAHpol2vCkVhNZk=:Myt6tmMOTmdEbfmoVYfb7SwCVahtjJ6KWnTuZqCuKdY=;
X-ME-Sender: <xms:9MUjayaICX_41f7IW1gLlhiagI39QozIkqYpLt2QmuWkl_IhU-ea0Q>
    <xme:9MUja7aTa_dbj5voszBbgtdUYg2w-t2_zBjlA5rgOqkwc1aPxMUxnqrIT5efd6vg7
    1QP6hJfkVBSZNDOuDkF5rqDoZnWbyCm5fk8SYuG5BaRXAdvPyiF_b4>
X-ME-Received: <xmr:9MUja3zRC5NRcVTQ2Aj4ogbyR-5u6ozQBh2_TnpgoL4t0VWOxnoxk8G9e_FB0_qyL0Om0selPA9j8yOODNrPwStmamvsWRZAHKd6>
X-ME-Proxy-Cause: dmFkZTGiNtCKwMzNC+fbsLx2FGyqt2hl81ak+UKKHBHAZzN196ANGZ0MlJks6w3JzbzfYb
    pU2o27aAhVSY73mYwfekPbhldewayURheFRQlC1srrOGxsBkFpqxps0ervXr4QRcjmUYMY
    LblFvHzvnMPcSBaTbSIxBLDJGaZkYpvcSESs/iKQzb9PeBIIdopf2PgY81DoMssXP3Wdva
    RxufVOzjARuiaA4aBTtuD0X5qkpF7wWx6wT6623Ltl0ES7AnjehTejwn3GdlErAEKNO+Ub
    Uy1cVmLQLI9y0t40EHjJ/18xI/+r5wsR/VkkRoeKABzSAFKbl2ScDNL7t7SV/2Qf9kjQEE
    NiYaVsPIWiJUuN1C/7kEMgV7EUWiEi+YrFVASxquN5L6WhPsOLXKZfKGAepTqfEyhIrxGT
    fMEp6dZRM3XsNciBjkbnliaMWdHyer/7+lr8E6GrzgYCsJ7phPOOXV08hEjYrUh3Ec+nbI
    V116taAejgdPM9lc2ph5fJCol3dWATixFz//RAWQohepYjVp3Jf7ChsKGGELO0kDfE09n2
    24ZNMbLYgGFUQDP+KWZ7hNzONZERdULNVvugrRKaWmxEcOGR4q+bOlSfzgI9ThoSY/fhwH
    djZFea+TqGGjjNGcKmAT2dRh2s6UrUuwgYFo2dXFCXpC/+smX0t5aGvfFvOw
X-ME-Proxy: <xmx:9MUja3eq_6JQwaPbIyfyAv-Lm8qUATgvsgqzQCfJdxKbL9CCySnYsg>
    <xmx:9MUja85AMfuWWUAR9l8aZfFcEm6-mE3LfFhT7eUVIoPU_7rrBJ4iLg>
    <xmx:9MUja8IxkvjCcYnf-0mVMybgN9IPUtoO7XKFOlnucKaSEWkcJjUbeA>
    <xmx:9MUja0y_GUF1uCzDcaUKPRCzhedbgC8SPcvbvigNKJ_CI9xEDK9tJA>
    <xmx:9MUjayXIp5xh6nRoPqt7rg395NwexDdga3Qn8UX4ZB1iMUofwwlM49kL>
Feedback-ID: i47b949f6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 17 Dec 2026 06:22:27 -0500 (EST)
From: Janne Grunau <j@jannau.net>
Subject: [PATCH v6 0/3] net: atlantic: AQC113: Fix regression on Apple
 silicon systems
Date: Thu, 17 Dec 2026 12:22:21 +0100
Message-Id: <20261217-net-atlantic-aq113-apple-l2-filter-slots-v6-0-5bbdd0c695f1@jannau.net>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/53QO26EMBSF4a1YrrmR3xiq7CNK4ccl4wgZBjso0
 Yi9R0wzE1GR9hTfL50bLbgkLLQnN7rgmkqaMu2JaQgNF5c/EFKkPaGCCcOZMJCxgqujyzUFcFf
 OJbh5HhFGAUMaKy5QxqkWMFIJzXXQklvaEDovOKTve+rtvSH0kkqdlp97eeX7+o/IyoFBbAV2n
 TedtvL10+Xsvl4yVrpXVvGQObMnZAEMmO+sjUzy0NqDLJ9k0Z6QJTDwGgcfuFAxhIOsnuXuhKy
 AgZMxeGSqM208yPohi1Nv6P0N9E6J0CqOf+Vt234B+D6tgkkCAAA=
X-Change-ID: 20261026-net-atlantic-aq113-apple-l2-filter-slots-6342515c5318
To: Sukhdeep Singh <sukhdeeps@marvell.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Janne Grunau <j@jannau.net>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4061; i=j@jannau.net;
 s=yk2025; h=from:subject:message-id;
 bh=Myt6tmMOTmdEbfmoVYfb7SwCVahtjJ6KWnTuZqCuKdY=;
 b=owGbwMvMwCW2UNrmdq9+ahrjabUkhmzlox+fJt1h7tUKmF8vph/ifn39S2V/zaJtO5m21/WHP
 JB7NX9lRykLgxgXg6yYIkuS9ssOhtU1ijG1D8Jg5rAygQxh4OIUgIko+TL84Z4kfpbvAM/jYmm+
 jJTwvVM9WV4ziuRtm+m9e8P6iVZmsxgZLkjzWQu2T75lf6M+e2bF/pkXtbzNJsne2nQuVvTdi8f
 LWQE=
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
run out use a field in struct aq_hw_s set in aq_hw_ops.hw_reset()
instead of AQ_HW_MULTICAST_ADDRESS_MAX.

The fixes in this series restores Ethernet data transmission on an Apple
M1 Max Mac Studio and supersedes my previous "fix" in [1].

Link: https://lore.kernel.org/r/20261024-net-atlantic-aq113-apple-regression-v1-1-b8305415a8b1@jannau.net [1]

Signed-off-by: Janne Grunau <j@jannau.net>
---
Changes in v6:
- Replaced max multicast ops callback with field in struct aq_hw_s
- Link to v5: https://lore.kernel.org/r/20261208-net-atlantic-aq113-apple-l2-filter-slots-v5-0-0eba42c741ed@jannau.net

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

 drivers/net/ethernet/aquantia/atlantic/aq_hw.h     |  1 +
 drivers/net/ethernet/aquantia/atlantic/aq_nic.c    |  7 ++++---
 .../ethernet/aquantia/atlantic/hw_atl/hw_atl_a0.c  |  1 +
 .../ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.c  | 18 +++++++++++-----
 .../ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.h  |  4 ++--
 .../ethernet/aquantia/atlantic/hw_atl2/hw_atl2.c   | 24 ++++++++++++++++++++--
 .../aquantia/atlantic/hw_atl2/hw_atl2_utils_fw.c   |  4 +++-
 7 files changed, 46 insertions(+), 13 deletions(-)
---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261026-net-atlantic-aq113-apple-l2-filter-slots-6342515c5318

Best regards,
-- 
Janne Grunau <j@jannau.net>

