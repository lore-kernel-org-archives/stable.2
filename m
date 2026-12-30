Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622939;
	b=DAN/EQN9jynVU9m/Z0LMUVwEz7Jd1puOibiSYM9FqTll1XSEMEmMs+OJT+cn83iYzA5U
	 AMmg9cuODgqqrAs2uSGtzYbHQpBnBgalVHZcbyyEmo1Hg6TvbZlMrInd6wEHJvYiJ4E+5
	 NzmwSV02rJTK18KrYArzlZxAbAqYj8GmabbrDv7x+cihvJhSGLIm9TYBnqJ5NPnCVrY0Z
	 LRUOzXz4+fuoAl8OjGxTMFSSpd3Xx5u9lAtCeak1/Ov/4eu6cIfeqMell29EcFckW9hJE
	 u5nI2aFjIK65LtIuiNALUcZMBXKA68V6gd7swysNqt6aFbLPa/QTYCNXdnQdqGkAdrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622939;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ihcf2qBHLInX77zj2xwfTDv4reYL+Q9XKpFbwuO+rqE=;
	b=ryUg6j4wT0Yl7CbcOCxRYRT5jgb9n7wzflr8QIG+SHEB8XFID3MA+uMx0sUujYlLZFbT
	 ba6Prmx+i/Rx7fz6+yJ8ibtSe22qPzKi5Mp6FjQDWStM0PmqaD9px9iaLA9W0/qekIlmM
	 nUgnW+hUiODu0xsDVjn6GRLZBZTyRQTsaeFfVLkr07e4ZM0gaV09+pSyt0GLJoacg5ImK
	 0YDgcJQuBt3yzC929p1T9xa5Ddxu7uaSxsdxTtJhFUMqwon64YDN1c6eigWFGEJMb9kCX
	 s1VbrJ241MDdL2WkIBratbXRI0axA9c2SK6hwZ+gx+VU7wADSv1H5/iiGLTavwOcNjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GN6Pw1rm;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EFF0606A335
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 09:28:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EFF0606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GN6Pw1rm
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso3831543b3a.1
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 01:28:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622939; x=1799227739; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ihcf2qBHLInX77zj2xwfTDv4reYL+Q9XKpFbwuO+rqE=;
        b=GN6Pw1rmuI2/bi+hLnxHJ3uQN11k83clTmuwlNduYLm5u5DBxcfsHOwsAqiX8KllxL
         IM4ugwliN2Cg+EP1I8uWq/2hAEsj712RxpKfvQ5oTs1wgv2uJ1vmOhQHuK1JNYc0jPOa
         EmYH35YqqoxwlGZnlnocuIFQJ/lzOEJo/K6i7gJXAtnvTTSfCt/dEJzsFPWCzN5eKD/d
         ZcITM6i3qrfE4DJOgIpSYqJXxr6XJHe44L2RJHKsWFn2K4We0i+N07SYBk1SSS81TAv4
         mTFYOxVrdCQ2cdkB2mIEDLz7i4ruGS2DKgTjCPaBs/zaPVBncbJ0Q4VRdF38g6yKA3o5
         M0Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622939; x=1799227739;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ihcf2qBHLInX77zj2xwfTDv4reYL+Q9XKpFbwuO+rqE=;
        b=owvUj7UDgf7y1MTrbNWUSBE1/ztiwkbr5+WyjIvumdTVWZTjQ6CLYp6qjr32gJ/Vua
         o9/Hi1GkMCf9lcE27kI8lW294v9XQXfnI33YzeQd/Laop9Qfa8YqeV4xoDG9iNyHDKXo
         A9/G0nXf15STYzegkxcNusQDk5zwdC0qq40k+L+QMGepKgp9h2MXKZ5CXeL8m/fUivRi
         54ITHqF33JOzE56qM6rxivk7Ncqj+dQud/m3lr/DE0vH4KAepNNoWGzE2u5DLAkOdrL2
         r5TCBowbCuyTTa6C81+J9/COOwCtDqG2JWbDKZQN7E+JBlPGt3USZhbJ4vG5YYZ4/A7a
         ZMGA==
X-Forwarded-Encrypted: i=1; AL+hErEYjIREMP5wgxq+sRd4eTC1CJswBETWCmjgIlVuzx4ogx3lo2yjzdvhsxQGxdQnW7rLL/anKok=@vger.kernel.org
X-Gm-Message-State: AB4q+uHumbFkBZ2gMnZD6TCAj3jhFMSv7T6gJAewmDYhlunV2MtXMA7g
	0Olp/vtBhLIDRaZQ4YPNG3dexYWt3kUARFRpmkcdsW8AweX0IlL+Ga9o
X-Gm-Gg: AZFdTZfEEGLVeSGXgOMk3E6BbWnbABAL99rhvqTG3YXm6MXxOJwy3GcgAr2Zu0a6+Uc
	TDmRq1R6z06xnejoOt1huyr6PAlYKoXXC+fUj9AaiuvVbweCbxxZcfFEeEQeNodngEUFecSHCO5
	EY3JT2lDIVpi8wwjaerKBGze1/13WxtBTCRyLguAe+dqL8saJhDmFIpAZl8kfUJL6ASS9RVDBR+
	I0QzX2TtKaofLhv9J1976mI6evCluiaDD7Zu8MOqzEbXqR+nTN4AoexbxsZb2G6o11dZI6ywB+V
	QrJxJpINHQUJXlU9E+LbvGXCZ+0pWjlmxx0U1ct6t5I15JBT23TO8IAcFpiEoH5Xj7fDOwhO2BO
	XRYabK8GsvAKdzn8FwOpoIPV8U21RI3tkELhY4fSlENOIu6x/+zTebArFIX5J8s98topJyLTkd2
	NdotdnhEQ5yHSkEECv7YSZxjh8IuNJgiaB+Ksz9UeNxtCwv/JjbdNMXNC8pmdHFIAsdOrkYu+SJ
	t4NXqU0i2FvWv8JTJz8YuRtrh0x5d59LI9N/epjnsJIK8FuJrZfDYYp1/+Apc2TqO8sySem8+4H
	Wrac1sdRZSwfZZVvslqGtIsamDSUMXYgZiZ6HJV/UL5/vWCYlNejQbTU
X-Received: by 2002:a17:90b:2f87:b0:3b4:a6ab:b846 with SMTP id 98e67ed59e1d1-3bbbb481990mr14930860a91.17.1798622938742;
        Wed, 30 Dec 2026 01:28:58 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb190f8c1sm10163171a91.1.2026.12.30.01.28.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:28:58 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net v3 0/3] wan: wanxl: fix IRQ teardown and port index check
Date: Wed, 30 Dec 2026 17:28:49 +0800
Message-ID: <20261230092852.1505970-1-0xbeac@gmail.com>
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
     wanxl_rx_intr(), read volatile desc->stat once via READ_ONCE(), and
     publish card->n_ports under rtnl_lock() before userspace can open a
     newly registered port.
  3. Mask PLX9060 PCI interrupts and call free_irq() before
     unregister_hdlc_device() and free_netdev(), ensure PCI interrupt
     enables remain clear and acknowledge pending doorbells after
     wanxl_reset(), and drain any remaining in-flight port->tx_skbs[]
     after the card is reset.

Changes in v3 (addressing the Sashiko reviews of v2):
  - Patch 1/3:
    - No code changes.
  - Patch 2/3:
    - Read volatile desc->stat once via READ_ONCE() into a local
      variable to prevent a double fetch from bypassing the port index
      bounds check.
    - Hold rtnl_lock() across register_netdevice() and publish
      card->n_ports via smp_store_release() (paired with
      smp_load_acquire() in wanxl_intr() and wanxl_rx_intr()) so valid
      RX packets on a just-registered port are not dropped by the
      stricter ">=" check.
    - Note in the commit message that desc->stat is device-written
      coherent memory and an out-of-range index requires faulty or
      malicious hardware/firmware.
  - Patch 3/3:
    - Unmap and clear port->tx_skbs[] entries before releasing each TX
      descriptor (ordered with smp_wmb()) in wanxl_tx_intr(), guard and
      clear port->tx_skbs[] in wanxl_close(), and unmap/free any
      remaining in-flight port->tx_skbs[] in wanxl_pci_remove_one()
      after wanxl_reset() stops the card, fixing the TX skb and DMA
      mapping leak when removing an active port.
    - Clarify in the commit message that moving free_irq() closes the
      hard-IRQ hdlc_type_trans() NULL dereference window, while frames
      already queued via netif_rx() before free_irq() can still race
      with detach_hdlc_protocol() in softirq hdlc_rcv() due to
      unregister_hdlc_device() ordering in hdlc.c (left for a separate
      core HDLC fix).
  - Drop bouncing khc@pm.waw.pl from recipients.

Changes in v2 (addressing the Sashiko review of v1):
  - Widen card->irq from u8 to unsigned int (patch 1).
  - Fix the off-by-one port bounds check in wanxl_rx_intr() (patch 2).
  - Disable PLX9060 PCI interrupts in PLX_INTERRUPT_CS and call
    free_irq() before unregister_hdlc_device(), and acknowledge pending
    doorbells after wanxl_reset() (patch 3).

v2: https://lore.kernel.org/netdev/20261228070635.1922244-1-0xbeac@gmail.com/
v1: https://lore.kernel.org/netdev/20261223060923.2131214-1-0xbeac@gmail.com/

Each patch in v3 was compile-tested with W=1 on x86_64 (0 warnings) and
passed checkpatch.pl --strict with 0 errors, 0 warnings, and 0 checks.
Patch 3's cable interrupt and linkwatch teardown paths were re-verified
in an x86_64 KASAN QEMU guest with mocked PLX and SRAM BARs (10/10
iterations, 0 KASAN errors); patches 1, 2, and the RX hdlc->proto and
TX skb drain paths in patch 3 were verified by code inspection only.
Not tested on physical wanXL hardware.

Yuansheng Yang (3):
  wan: wanxl: widen card->irq to unsigned int
  wan: wanxl: fix off-by-one port check in wanxl_rx_intr()
  wan: wanxl: disable and free IRQ before unregistering netdevs

 drivers/net/wan/wanxl.c | 96 +++++++++++++++++++++++++++++++++++++++----------
 1 file changed, 78 insertions(+), 18 deletions(-)


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.47.3
