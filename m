Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798209497;
	b=pyV3HM95nIMzbPLNM1QmfmY59kaP8/jlgo+RbXLEmHDx88tj4v6CR+xGTXuFCkqohMnF
	 uVGegM3SCxov5GhiLnBGFxCQj0s22W7LoU7kAlGyS9mz0InfjMBw2hIs/NryfoC+jkNN/
	 DCPAxyulTEwO9kZSfSZvRTExJMF3yfHeQVk4sa3T1MPlpdy8BL4gKJ13eeZu7flY/ecHu
	 fpUsd9nMaq1nML8ez21IeOqfaoM5AjX7yo6C6Q1fk8Mwg+3pS9VL3cgYsFYNsTd9v8AS5
	 Js5pyw5RNvTPpaC+tv9dkWOeyLlrdJOvI/Ey7fGNMrlnS43bfH7XFI7a6zF0trYMC9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798209497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=uy1vE0By06Hh8SdWC8b4sRsXQHsXvqsrBbryUgyRIk8=;
	b=hjk2I9x5KxjNBXK67sSgltq/kxV21JhSIzjEFW7sxjIMozaWLTZPxEr4g5kl8PTLwWSq
	 f3uVjAWr+GeoG3w+3SsYXdKIIZ90SzCshQDtnTxN0gE2fLulNtnP4TTcUfflRtLOimZ6n
	 RFTfp7fdWkCPWlF5M3M0EZtIhXbcMcTI6Jh+s3SlD1OiEBkt/bROjzn3dI4wEARdLhQDv
	 t+/dICu49FW1yJLxZ031GY+w6x/z19VRklKfogjp9NvlTYLwtBbj/GLdLly7fsWdC4eTA
	 Y+nksIS3wA6YP5F/N9aBWrkPxzZvVay6fdUPDE3lx4Z5ZsJ3PTMwWcZ2iYXXSNJGX7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oZWLrJ9+;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E85B606A31A
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 14:38:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E85B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oZWLrJ9+
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f13ac1b76bso1523739f8f.1
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 06:38:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798209495; x=1798814295; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uy1vE0By06Hh8SdWC8b4sRsXQHsXvqsrBbryUgyRIk8=;
        b=oZWLrJ9+rbgFLWTdNetYeDa7Zf7cQgfG1FYC2sfsd/wPjOMEr4JayJ1kcvKc5uZbKt
         CUIrjhcgTEk//dnlfnFkZvaTvC2fsuMX9D+UpH3BCQyXFYWzCg40t297e2BFEgth+78p
         dqVT4bIO9ra4b494kHbZOU/3ARCPE+6llH7I2Dc8RgpdmcW2B+goLt/eaiGcocnRXD5s
         CC7p5FRyajK9IR5xg8sXkDgbOFekKcHQtn0kCejflP96FrxighxDD1XsFt9QnUK0DWwl
         DhE7tfYygsvHVpbV8XfjIJeeR8/y1q5cUfpWYL/MDjtyrG2Xh6VDJrcQi+Sj4ZpKU/2A
         VJVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798209495; x=1798814295;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uy1vE0By06Hh8SdWC8b4sRsXQHsXvqsrBbryUgyRIk8=;
        b=xAtP6GMywICe4uBnfYlNEdNgHvmxkUh2nwMWfyeQPke7JKqAleCdc+KqX5DQffLCCt
         p1bvrLYVhJoxorjo382Sh8krsIA3cK/Si0hfN5Ff5vl5pFO5OZUq4kjTJujJNFOFyj4O
         5lMiH51LyAWKDY1DSzp46wXV+Gqhxpn7r1wb81rIMgiY6Zt0hXjA4UNCZ1gM7DcdvQBH
         IG0n3ArubR0Va3FS01qsOB3qDEmHCYvA+mYn2U8cDD6LZnztnRy/FvmOOEwX+QF5hJJt
         4xt1fpbWFhkp+8FDb+KxZPgcFq2rP4MKwMJmvMR/QpqO74PnVljGbCFrcu/y4Nvlfipk
         +vfA==
X-Gm-Message-State: AB4q+uEwssizTiKFFqxIbHe6fzo1rbVZ+6GW4sOypnF4hmA/Szm2zNi8
	ZlIrsLASUJpZ2IBQk376vadiBrxoVKVo1vR1AVQ1qaCR5WnO4v/KYVpeQHwKRj2IXr0=
X-Gm-Gg: AZFdTZcqTMzfBErcD2d9YVonRPZiC/8Fxnq2w07u77Y9C5Tm8wKjSyJJlKRRZlOKrPM
	YlAuAFkFfMtHaL+ALCMgCxS51H4JIU9fRXDk2+ATdq0pX/p1hqRXXiKxTReGfQovCrdV2fbDI0D
	RgpMaBgLxOzMGYc/IgwK3YS/V536UIC8SzMXrRKWl/B/PaSKBb/jwx3XdVfGj8s7l6bt8JlKC8n
	lUayrEZXVrSmKjUlETAq+SQCnctwFSF17FZvNpmD0mTDdNtI+SviUQ5BLQCNEVn3tEolmAwOF4L
	FbGfrssIkiWgLHINPXcCHIAJajnAJNjyyM32KUqp+m+OKacIwSB2IQJzATEkBFCHKD6YHm2864b
	E1nkvi/qf9AWypRkR3LmpiNkq8n1rrBktk8dCtue65rUUW0rj5uxK4GoNzsISYZ7hP1D3XCT24n
	6XwxzYas/jJr4UA7P6rwDKx077XMpRlzRTOJYf46Rqcp/fYlYRtI29Lynm3v/IWHOizVjEawHg5
	Lu1knnjugM2cmx34qU39JwCihQu+V5372nojyPIwNmlab0CH8AmeNCarav2FFLJV8Ranfw1OcIx
	ltfc1gbMWRLOb1b0j8uV0LiVvut6A7qnNQhY92IczsoPrCWBEU0a8Bid4HG2cv3mEc7HMr+j7wT
	g1MWQVRwlMOefkcJTBNYuvafR8W6AzTk5GInJWIILser/B8j3EbDvSFYyZpysxrDxORMe89T6vb
	lLV9F7eFptvhwJvnkywH6dzrLAIwquOQm1YbpZBd8D0HQHgrrPlR+HMg+xefOFvghEg5okuvND8
	dA=
X-Received: by 2002:a05:6000:2c13:b0:4f1:5b81:4dd9 with SMTP id ffacd0b85a97d-4f15b8156c4mr2349049f8f.22.1798209494957;
        Fri, 25 Dec 2026 06:38:14 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-19f7-25d3-f5b2-5961.ipv6.o2.cz. [2a00:1028:8388:a84e:19f7:25d3:f5b2:5961])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efce5163f6sm33979241f8f.46.2026.12.25.06.38.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 06:38:14 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: stable@vger.kernel.org
Cc: linux-wireless@vger.kernel.org,
	pkshih@realtek.com,
	rtl8821cerfe2@gmail.com,
	mehmet.fide@gmail.com
Subject: [PATCH 6.12.y 0/4] wifi: rtw88: usb: fix a permanent RX stall
Date: Fri, 25 Dec 2026 15:38:09 +0100
Message-ID: <20261225143813.23176-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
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

Hi,

please consider these four mainline commits for 6.12.y.

On USB, rtw88 keeps four receive URBs in flight and allocates a new
32 kB buffer before it submits one again. When the allocation fails, the
URB is dropped without a message. After four failures the adapter
receives nothing until the driver is loaded again.

I hit this on a Turris Omnia with a TP-Link Archer T4U v3 (RTL8822BU) in
AP mode. The network stayed visible, but no client could connect. The
chip had 88 packets waiting, xHCI had no receive transfer queued, and
the log had no receive error. The router runs Turris OS, which is based
on OpenWrt 24.10, with the driver from 6.12.96 on a 6.6 kernel. The code
that drops the URB is the same in 6.12.y.

Patch 3 fixes it. It reuses the buffers and tries again later when an
allocation fails. It needs patches 1 and 2, which come from the same
series. Patch 4 fixes an out-of-bounds read in patch 1 and is already
marked for stable.

Mehmet Fide asked for patch 2 alone in October [1]. The request was
dropped, because 6.12.y does not need it without patch 3. It came from a
6.12.112 tree with its own backport of patch 3. There an RTL8822CU in AP
mode gave an RCU splat without patch 2 and ran clean with it.

Patches 2 to 4 are unchanged. In patch 1 one line stays and the context
is adjusted, because 6.12 has no rtw_rx_query_rx_desc().

Run-tested on my router since 25 December with patches 1, 3 and 4. Its
6.6 kernel has no WQ_BH, so the RX work stays on the old workqueue there.
The whole series is build-tested on 6.12.123 for arm and arm64.

6.6.y has the same bug, but needs more changes.

Josef

[1] https://lore.kernel.org/all/20261005145604.134614-1-mehmet.fide@gmail.com/

Bitterblue Smith (3):
  wifi: rtw88: usb: Copy instead of cloning the RX skb
  wifi: rtw88: Handle C2H_ADAPTIVITY in rtw_fw_c2h_cmd_handle()
  wifi: rtw88: usb: Preallocate and reuse the RX skbs

Maoyi Xie (1):
  wifi: rtw88: usb: reject oversized RX packets

 drivers/net/wireless/realtek/rtw88/fw.c  |   7 +-
 drivers/net/wireless/realtek/rtw88/usb.c | 133 +++++++++++++++++------
 drivers/net/wireless/realtek/rtw88/usb.h |   3 +
 3 files changed, 106 insertions(+), 37 deletions(-)

-- 
2.54.0 (Apple Git-157)

