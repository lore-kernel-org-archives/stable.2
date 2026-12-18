Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578180;
	b=O+RTiRBFvZhxqL9j6fYDAGsiEbjcKKp9NyfdXzAtxtu3TAukgiQFUH4hjL/D0zPHLb9c
	 t8fh0KJwHiDURU3Gz6QpgYlmz2mDhLadRK8TFE9g8hJIAvU3H08F2eIcK4Om5qLPAiL62
	 2Kh2S4NyhL2nuQFUGopuHb2qR7KX1gn0lBh4a0sMf23xMrEMBci33IUiY/6E6hfDkbivj
	 4HbnNYyvqyWIGnmHQLDG9kjpaVofOw7zXnk+6A+qicSuntVtjfcP7x0SFMsUcHAFLVqkA
	 F45Qsvw/BM3ieAPYan2fJ4WMI08tDiVL4puWRlLHOnc1aM0TDGj3J1Jm7uzYvQIZSAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gg61ive3SkLhCbezOgJtK6wG6xRu9FYc/bHfrgEHVNY=;
	b=U0+Ge9+/rhlTgrw59wcmyVQEAMXNMCtQhZVNeRlPmdlEVi43Gypt+RngnNrMCNqp8Sae
	 ZvqFJbjGt0gOiOfEUSMEpC9ocE48HWN3qUqPL7Rj31PcIC9SSEzByqNDVpJYBrSk19Med
	 g06NBTKySclTawuhhSxJyObUajk7iN7+RG7gv9iT0P5lBPi9m2mn2mgnNaZ3cwXIT1oZn
	 NUT8ZMMciNy1YoU7VTTHAP84MlFP3EK0nMFkNlJcxmPYaafmyJovHtrhDZgH12quX58M+
	 pvpQ0h4a1FoeSwp83xFReb3JoVRqHdXq545c2BwbNgEXCU3VM3s3sxTk21MGm2L49Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=L5QFdC9H;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 031E7606A334
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 07:16:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 031E7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=L5QFdC9H
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38431138772so1923601eec.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 23:16:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1797578179; x=1798182979; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gg61ive3SkLhCbezOgJtK6wG6xRu9FYc/bHfrgEHVNY=;
        b=L5QFdC9HeQ2dkaPmQlEEIGdZFRehy69Mw+ywEEpfzODb0SyFogs+DD+o8Ldi4l4UzP
         NnLC542mOtQmvoKYPfZNdXZt0kY2emP+Y4IdohrmCUE53nhzcQo/NYNCEk1nSQYgvIjB
         VufxKPHjsaSQRDq6Tj7ji9YP2qkTZX+H9QI/7ou9mM/Sbiq9/cnUv4e+6bo4rA+afJx8
         zH2ZZmpN/zscabtkl899dHZXhhPXK1RTiF7bTmqwuwgMJBHGZRbgEiXEcBTVQYgz4cQm
         k5R65qlXynVSk1hjpSG/4zTL5feFTy5nK+A14jn416bccPifzysckbkSkoPpOK1Q4J+i
         KJDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797578179; x=1798182979;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gg61ive3SkLhCbezOgJtK6wG6xRu9FYc/bHfrgEHVNY=;
        b=BurgDk02ow8ZBZiipKPyU5zhcBLDKYs1P9xEj229mHKxJ6PIWtTnwRD/2+v0KawGRK
         LFgtlUVF8u5hES0nYUVjGroK0rs4giu3+ZDnou3uxtFxCbOhnF9HiNlLYfdT/VVeTVpG
         /0iRtPvP1f85h+00CLRFE+ByrTD+1Ei6b63q9h9EYko9V5qy1zgA3UzhUQF6ACa2pzq/
         8RbjK73mYcaoHfZxL2KTvBFUFgS9rimQNWmIcfAPJj3V8kpLWdCUYqed8c88/SU5dQ/2
         9Mth2u2atZtBtwScrbTJ1y5dUxo8BGtNRlmazv5q+EK0UdJzVLRpYQRkEddWN9329+xM
         pYuA==
X-Forwarded-Encrypted: i=1; AL+hErGNnWiHy+EavNrwa/D8PmmIRaWB+V4Pul3DYaX0SvVg29a2KNTfh2QkJOCRtQPqBg1bwqGLV8w=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+M1lLXQRBU52C6sMtuXdj20ZET7E/0yzI2dfCwwF2nq3SRF08
	fZvUBl+F7w3jsRagzYiI90yDv+imK6US5MZIWQsPfrC8LQFqoe0WXK8M7yedC9177A==
X-Gm-Gg: AZFdTZembGZK5VP0QxmJVkrIekfwJ6HpK2lgchuL5WrDWkPXy5/8DDU8qv2H7ijEAU4
	2joqFRe0oI4UDMW7as6oKZaorL1U6ugcgKvqLMgWjOfBQLHCuxw3nESjJty8krC1rPtoFMM9r1u
	nSoietYPTQZqtelCMyvSSralKP17Vt9g2rbojSbyHf2vvbQY3JzA1LG5uQl84t0XhWSpm6wPgOs
	9/dpOHR91q3Rj7XRi0Zh87flq7ObZHV6vrWxgqkjNwHu04hTBA2ZtoaVQD/gWRkvUNXto5jYyUq
	s/D80F+7wLcOgLuNyHznMywxCs4uRTQyBlx8tAnie/m47/Y1pqq5fgxg7QnvSI2gxof8+1IG2dX
	6oBBm+ZJUIJFzIsfEw2xibPxFVR5vTOuKqZloM+QvBai0xTbUtiCGmaXMbvdXvQ21mbRXEvv7nq
	qI1hxWokpEPbBHOEM8DqYmmQhjP2vmxFgvnrDzil+So7e6BGFcFYZIl8Evhm08GlVsM+Hzb2kyu
	sRO+z77/ih1P79XPreqB+CDJrY9lpfuRIBfpWtYr9g516qS0oz9fybE3B0eOLbNF1d0sUF1EiWn
	jKkxmPv6Y4x7kdpu8g9D+4sQSFRD1I8VX8JunA3lX2atrApBldXEsGc+T5new2FEmj+XUV2suVl
	lf9oA9/0DHiA=
X-Received: by 2002:a05:7300:50e:b0:387:58bf:9f57 with SMTP id 5a478bee46e88-38a84d79479mr1489474eec.17.1797578178998;
        Thu, 17 Dec 2026 23:16:18 -0800 (PST)
Received: from p1.. (129-219-8-28.nat.asu.edu. [129.219.8.28])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a684182a8sm13391143eec.25.2026.12.17.23.16.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:16:18 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: Thangaraj Samynathan <Thangaraj.S@microchip.com>,
	UNGLinuxDriver@microchip.com,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	co+aeef9ea503bbb0ee@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	stable@vger.kernel.org
Subject: [PATCH net] net: usb: lan78xx: reject RX frames shorter than an ethernet header
Date: Fri, 18 Dec 2026 00:16:13 -0700
Message-ID: <20261218071613.496639-1-xmei5@asu.edu>
X-Mailer: git-send-email 2.43.0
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

lan78xx_rx() splits one URB into frames and rejects a frame shorter than
the FCS, but never checks that it can also hold an ethernet header.  A
device reporting ETH_FCS_LEN <= size < ETH_HLEN + ETH_FCS_LEN yields
frame_len = 0..13, and eth_type_trans() then reads a full 14-byte header
out of that skb: eth_skb_pull_mac() takes its ethhdr pointer before the
pull, which skb_pull_inline() refuses.  The head comes from
net_hotdata.skb_small_head_cache, so the bytes past the frame are
uninitialised slab memory inside the object - an in-bounds read KASAN
cannot see.  They reach userspace as sockaddr_ll.sll_addr and
sll_protocol, eight bytes per frame to any AF_PACKET listener, and the USB
core probes VID 0x0424/PID 0x7801 with no capability check.

Reject the frame, as usbnet's own rx_process() does for the drivers that
use it; no conforming device emits one this short.

A 420 s run with a crafted gadget leaked 66266 distinct kernel addresses,
including kallsyms-resolvable pointers:

  [!] KERNEL ADDRESS LEAKED to userspace: 0xffffffff8bf0c340
  [!] KERNEL ADDRESS LEAKED to userspace: 0xffff888020b63200
        kallsyms: shmem_file_operations+0
        kallsyms: ext4_file_vm_ops+0

With the patch the same reproducer leaks nothing.

Cc: stable@vger.kernel.org
Fixes: 55d7de9de6c3 ("Microchip's LAN7800 family USB 2/3 to 10/100/1000 Ethernet device driver")
Reported-by: co+aeef9ea503bbb0ee@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
 drivers/net/usb/lan78xx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/usb/lan78xx.c b/drivers/net/usb/lan78xx.c
index f7126d802b4b..18284d487006 100644
--- a/drivers/net/usb/lan78xx.c
+++ b/drivers/net/usb/lan78xx.c
@@ -3962,7 +3962,7 @@ static int lan78xx_rx(struct lan78xx_net *dev, struct sk_buff *skb,
 			u32 frame_len;
 			struct sk_buff *skb2;
 
-			if (unlikely(size < ETH_FCS_LEN)) {
+			if (unlikely(size < ETH_HLEN + ETH_FCS_LEN)) {
 				netif_dbg(dev, rx_err, dev->net,
 					  "size err rx_cmd_a=0x%08x\n",
 					  rx_cmd_a);
-- 
2.43.0

