Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441606;
	b=pvjbH8+ItFHJu6NtO59afsxbHisn8CrB9YdxC/l9TZLj9uDQXVdQ7fwftGR0m5bnyVzA
	 ErPLio9VWRTat1D3x9wESg+pUYktWyc0vgwEXjYVczIu3NdcdX5ZgcYd9KjmProlvVqtN
	 u20l7gmUkZmCRxXg9iU2MkAqGxSF7s0hJiwQzD8gFy282oMdZVKu92HFEYdX2nRQBVkSf
	 UdwXvPnYugbhP3wsh+5xpURCfQQvqOsf1FrFkjmpr/bUBhQv6r6uVNWd7juyz4IPyZ5pN
	 1y4gPSM8HiFd1+8EkCwX74jkhRRxBGVQSvseYu7THZRr6C9Q1jjFYYX1gOWsqifXN/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UTCYSQGAca79EtPIydIZuJAq2dMPzo08Srd7MDKlwp8=;
	b=mCalKDk5axy7Gl2woAZKvbP2ufoSyRIqFcAAfCT4AsdCnAO/feVAkKIGX2OIchJWqde/
	 ruPUO3nBMtWwtHOTTN4BqPeVSpvikwzyFPnGk7J56N2oVr3rJO0oMY86+Ukh/44rWJhmj
	 lxCevadJUHAnDNc3c1sIieoH65KQv+Ee6vYZ4KBBjg3gEAPWFlBpk9WOAyBfRLWP/qG+G
	 x6/5qjBZxuiHg0HNAk+gFgr6gQ5yVMlaO/S1tzCn83xWFYP+TAPfOpHgN8RhRfI3sKaAn
	 oxVwU5Q5rtXOgPcphSm+5BnNsU2mOHlYVWJy0zsh1MRXLbc4naFB1MYQm1FNbK/Q9dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HgzjOAwF;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5656F606A682
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 07:06:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5656F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HgzjOAwF
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b9c2ca9474so2203467a91.0
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 23:06:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798441606; x=1799046406; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UTCYSQGAca79EtPIydIZuJAq2dMPzo08Srd7MDKlwp8=;
        b=HgzjOAwFgEpZT+kC+E7akeGGV46zSosCU+kifqKEtsSs/hGLGGx3GSrC7kbC2HzrO/
         30zAF/CmdLMOrOnvDUHzUwb0pFjaSoLTNeZj+3MP76GV4/TWMYZRx4Xbe4sG9iXXKUBN
         gxNYGWmTCMFdkn8cQ0/9GCOftHsmg9TsKUasyRbMhPiknzSgtaQ7ss+DFDqNq+6o/5dj
         70B+G04vDVZyV1xBcGxSNYLz6unqVQpphYTUD2yvoLsRI8REDieWM4JWrl16jDeVXAh6
         KI/biyhUJcsxQkpAO/L/CqcOB4hPVOA1Oi9tJZ3mqr6MlnrGquUKyNPnBqxRuC2YyKJ0
         Az6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798441606; x=1799046406;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UTCYSQGAca79EtPIydIZuJAq2dMPzo08Srd7MDKlwp8=;
        b=Ts23UISO8jMnBG68rVhZkQxYfxquiPh1hFYYgqCapED2AyGwuZwcu0Y2aB9XQc6Ue4
         XdBT0zNcQYnQo14jmmCNjNfxu0+XckpTkYbZSv+rm6al1rKKWAmt07fj5P5DTxeTnq0t
         mHzm3zIfe/SgMUBPy2wQHoNerB/+aE67I921yWzWvsY3Gxoq7wBXmEEO7NrQcA2pCgKF
         ZeBJXqvwOA1cW9XMTRLh3RDgzRUzQIsQXqyH6/cQlug8NC6I1Noeiwd49biiEHXQo+CX
         ee/51UWxC7eJr9XVolkhsZlQ6A0qPjpDHBHdbuLxItFUp7FzeqUjKEIfESztVy9JIBFb
         5eHA==
X-Forwarded-Encrypted: i=1; AL+hErHFIgNqPrMIFghJbwLTZkICZCE2NZfLFBqjBtGKncKKdnNGXUwegvUHokCB3oriywoaT6F6zJc=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3wUANA3wECdKK41cbzHNqdfZjd+hku/32SsPPesGsrFPpUUOn
	IuSO5StfT00nZaCAi0HSNZrRNK0bCtoBJnGW5UWrji1Aw4qQ7WOWm6LH
X-Gm-Gg: AZFdTZekpOeRbLM5rsoQ2E8+MoxjLxlotd93kz6mpbfdHNba8nqdTaR7J29iVCqC1/V
	pYsJOcNSrljnZ9iXg6b3P1Nz7lGxHr8ZULjzgzPvAA/KKJ2xzLVaOdbHfEdoHlFcxBAVLpLEK2r
	BvlBYvlg8o954QWvFRUM+2m4/Dp6hXSXOWELPfCwEWptdTxreJYeY9G6Pr3Pu87spmZa6NAOfx0
	5ZorfeC7EsCbHwrRm1QHoOakTUWrb77/nja+iK3xiOEHmXR3X1liyWpos28PlJMDaMFtZP60fHH
	qsFTS3VSZAY3/uUYNabk/fJtrRQ502s1aAPpy6U8s1kBVn+6ByvPePkQOdZHAUf0BWoHlETYbfD
	2StyuF/TAzud3/u705yH3d8cCCzUjx12tYkwncBUW4RdT1BbsUHVNMPL6FAQ/3lu/rr6zaFbhvD
	aWRNfRXKvV3nMYuJ9NJ7n3dCyDn/hThzlbeV0Du2PwFj8Fda09j9jAj53kB0Xbaa0iwh8BPBTsP
	vAHGPZQT7T8SLplpLWnKdQ69F3GCHQRnQ9mtkLb9JjuFuNHSqDP2d0ibleqjFQQaApSmJ0rbgP0
	e4dixterOWLO5utIu51uQgxKyXbobOd22WlU
X-Received: by 2002:a17:90b:55c8:b0:3bb:bdac:ff1b with SMTP id 98e67ed59e1d1-3bbbdacff9emr13933320a91.51.1798441605509;
        Sun, 27 Dec 2026 23:06:45 -0800 (PST)
Received: from dell ([58.246.183.50])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc6csm19310342a12.23.2026.12.27.23.06.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:06:45 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Krzysztof Halasa <khc@pm.waw.pl>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net v2 0/3] wan: wanxl: fix IRQ teardown and port index check
Date: Mon, 28 Dec 2026 15:06:32 +0800
Message-ID: <20261228070635.1922244-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

This series fixes the interrupt teardown bugs and the RX port index
check in drivers/net/wan/wanxl.c:

  1. Widen struct card::irq from u8 to unsigned int so free_irq() always
     releases the requested pdev->irq even when the IRQ number is >= 256.
  2. Fix the off-by-one port index check (">" -> ">=") in
     wanxl_rx_intr().
  3. Mask PLX9060 PCI interrupts and call free_irq() before
     unregister_hdlc_device() and free_netdev(), then ensure PCI
     interrupt enables remain clear and acknowledge pending doorbells
     after wanxl_reset().

Changes since v1 (addressing the Sashiko AI review of v1):
  - Widen card->irq from u8 to unsigned int (patch 1).
  - Fix the off-by-one port bounds check in wanxl_rx_intr() (patch 2).
  - Instead of only deferring free_netdev() past free_irq(), disable
    PLX9060 PCI interrupts in PLX_INTERRUPT_CS and call free_irq() before
    unregister_hdlc_device(), closing both the linkwatch net_device UAF
    and the RX hdlc->proto NULL dereference windows, and acknowledge
    pending doorbells after wanxl_reset() (patch 3).

v1: https://lore.kernel.org/netdev/20261223060923.2131214-1-0xbeac@gmail.com/

Each patch was compile-tested with W=1 on x86_64 (0 warnings). Patch 3's
cable interrupt and linkwatch teardown paths were verified in an x86_64
KASAN QEMU guest with mocked PLX and SRAM BARs (reproducing KASAN
slab-use-after-free unpatched and with v1, and passing 10/10 iterations
with 0 KASAN errors with v2); patches 1, 2, and the RX hdlc->proto path
in patch 3 were verified by code inspection only. Not tested on physical
wanXL hardware.

Yuansheng Yang (3):
  wan: wanxl: widen card->irq to unsigned int
  wan: wanxl: fix off-by-one port check in wanxl_rx_intr()
  wan: wanxl: disable and free IRQ before unregistering netdevs

 drivers/net/wan/wanxl.c | 33 ++++++++++++++++++++++++++-------
 1 file changed, 26 insertions(+), 7 deletions(-)
