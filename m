Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797622520;
	b=JArEcWxK3MN5ogaigDgnv5p6XU2SW4/WAM+9fmftjAWFHNQVkmXS0tqQo9EXlehrJ/U0
	 1BAHs3RKEkoTrUaTPOFN/LqLCmquxn+ofMN1NrEAzGO/GyVkN0lwctTnbak3Lfx+07KQc
	 6EHHKyNoLAKKuNOqryiVtTSseyH87J2V6xGIbhOi8xByfZgvr7bQxMc7T89gJLm/hYe08
	 9J3/M5sbTpASWII5Z9gxzny0iOI21LmoRSDh2JqGGJUyWiYYGAZbxg3ByLca52NI8ECqs
	 Pz+VgZxz40lqSgGMpVS2Vv5q6kvuHnwLFFahafK9e0HRpcJF1AKRphwVe9ydroIroZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jSMpC4nT1771QLd5jQ2XYCb+g1HACFOCHu1jVbAOGRQ=;
	b=tdSdYq/SKBUqSQ8jKPyOtQw7PluOTwONPg4TigLCHazZGxatZ4fae1ToKXaq2yH1Rip+
	 aK9aJZKeDm0pvnnxdkbZJ0LMaG+hV2hC6d9wadu4iS9/wpK/2zxzo+9G/bPt68PRAC6zr
	 cvrLnldOX1efN5ogPXGA8qw3/Ksk6MWTfX9utzZoZbVhAwTLol427Oko5jCbRP8mDFYbz
	 rNEOgXb780KNa1R7MGSEc+dzwvJLqaGQsXQCJqiZ8P0lOF6oMEWDzpI/nI5332ODL6jHK
	 HaOhFjJv+/fvbga/v+YDybFHHHNZVk0QcBA1c/1sIfY8RFRgqgeIaUtYOaH/jM17szw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=eF5VB7nl;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18542606A32F
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 19:35:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18542606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=eF5VB7nl
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a2dca7d39so3760361eec.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:35:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1797622518; x=1798227318; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jSMpC4nT1771QLd5jQ2XYCb+g1HACFOCHu1jVbAOGRQ=;
        b=eF5VB7nlqNMFctRg4+Kj95EFRWuPZnS5GHl8OK9DaU0ALrcpkWtQ91CaUKGVjJw/4U
         Nx+6vg9z4BpSW2lG3B6Rop9FK1VISz+VluSNV9w7ZXqdPBd0E/7spcRcEhvahqqEmB7+
         Q+rrtabVFso7Vzl1Fq2QI9YYTlxtSt9Hm9MNbf8VfWkUdJgXARbzG+/c/tvEo5ZSkZCE
         h4OSeKMl4WhwApAloAQdHsuGGjuF+YM9M0wIy0tU5eQ6rS+6XESUdZnHyLrazeMFuTLj
         dq7SJ86YiT3cCGdgtRJwWQHGHnM7bR8OvnvX21fF93xWaVL3FxfE573L1rcbDZeGcs3e
         0Uug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797622518; x=1798227318;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jSMpC4nT1771QLd5jQ2XYCb+g1HACFOCHu1jVbAOGRQ=;
        b=tdygB/x1pe4u5zCIOcqiMedjwEpgkRXDTmqdIundi6D+oOagf1M8WLvm8kILzXS0+2
         0xc0MEPQo1S5USMyQfZNf6ITwFY4HZ1Wr1j1AFnhjhJY1H3MHqYkaPgnlR/Tics8WysC
         HOP2LAEvNWATFaJ9kRZFaFQ7rgrSUWmzsa1SLMIaIaZ1mcDR3djjN/qZYZBkNS3IWONr
         5As+nKTVdre52xYKUYwxbNhkRr2H5g+r5/2CAHqiLJmUcPRaH26FDFdlEQDMilUhNo1i
         y6enqYsNDIyftZBeKsG1FgIpV8DXY7rasXzoGmmcKKpU9yA/949y6besOj1uhnVp7it7
         fPUg==
X-Forwarded-Encrypted: i=1; AL+hErHSA/B9RtnHkDhOon+wUdU6sztEtl6KmeEfkdk3GyyIfjZ+FcaHz4yQnFbJQTonuSP9YeYdkA8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFM/qDKVkyJLH/7nb0qD+SH70JeriZCyxA7sdiP9ABbdl3ywjZq
	s1rTpY1geHiRmyxAqzFbteSiSAFRhV4JuMIgp1XG0b+coNG3HRiiKMS66rHe1XcHEg==
X-Gm-Gg: AZFdTZfXy/rD25op4ZP3HbaMEGmmYWipCmQx54eomrGS1ZNnBWm5KJ/q/3pW3d99wWN
	mEUxnXw7gv3JmY6lKQaOj8atQpdUFWEC0C4h/3BF60pY15vLneKMMklQktXN6ViDYwHz9SPz/lg
	qAvmB6xM3auKl0rg4H4nWSncXjtrpiDjxbhy0hTUENQTwCicxQ2zB1FHm78jIW1dkOw5yRfCuYN
	vxZSV2I3eXqm9dNwUDeyWjcMWuHq7TwCpgbfi1L7aed3m+/OSUYyThOlzoOsBHe4zjG5BpSVwGf
	QKs5innEujmwdM2jyBSoJfIL03yCMcDrODSxutvbVIsJt0k9iYuWEuu5tgzeUeMszvdI/j+kY6c
	VrWj2/BdtPxWZL4hP/3WFW8n6B3FL5b7QXUvHfGQXC9YYD0lxUw+eoxqc0vrbxd0kC/Ss+oCsvz
	VhPQhzpbFGCcL9mWYbBxLv5x7eJmwZU+R4cvH6rV0ZBhRthyAflgRAD/qYjGSckDpiTqXggx5tu
	PgK896WsFumBJaEBfeJot1kv0TKj+R4Mg0eWIZLRLYqD/AAsfLKIJRl8hHdd0eqZyY8D3PCE6zh
	75W2CzMZzhRHJzcauWCyLke5atDrfTvJGR4WrU5iK/6ax/D9wGZRwMExFDsDF496jaxvMmd6U2Q
	EE58SMggi1Yc=
X-Received: by 2002:a05:693c:2d97:b0:386:a8a1:9855 with SMTP id 5a478bee46e88-38a7221518emr8253068eec.1.1797622518010;
        Fri, 18 Dec 2026 11:35:18 -0800 (PST)
Received: from p1.. (129-219-8-28.nat.asu.edu. [129.219.8.28])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm28542986c88.1.2026.12.18.11.35.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:35:17 -0800 (PST)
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
Subject: [PATCH net v2] net: usb: lan78xx: reject RX frames shorter than an ethernet header
Date: Fri, 18 Dec 2026 12:35:14 -0700
Message-ID: <20261218193514.1371508-1-xmei5@asu.edu>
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
Fixes: ec4c7e12396b ("lan78xx: Introduce NAPI polling support")
Reported-by: co+aeef9ea503bbb0ee@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
v2: Correct the Fixes tag; no code change 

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

