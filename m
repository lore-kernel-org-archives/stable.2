Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916049;
	b=ZLMSIhp+OvhN+4Wchp9PYWEGmRvVrrRAIRYt49Rx94bunVWJj5d2VFI+mSNq52FGWekU
	 sbCHiy2neQ21oAX6pvZBHP0AEACJda8WflaQ4FN4wZfCr2j6mCJE2VStG1gE/LOjXP0aQ
	 y86YKTs5KKVMzw1VQQQCkoy/EzoTV6WQHaSqEqoM+WLmmsSvhCowsqXg03WeyVLpK83At
	 oF6bbrV+ShRbvGtqdjwsAsuxFO3S2KJleXohQtDQRDA9PvopQzS7p2C/tv96fh6eYwnLH
	 Eg/UZwEukwnsLokXUw1Y58xMvexwLekI4JJYLR2+25czRaTamFpnOisTvlRRLt4mzPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+Gwl2Z78yX471IS+y2sqbobXqnd6K73EuIzPO2z8vg8=;
	b=C62I6rsjzKHYnZ61DnZ4yVQyAM+HJJZtoB1qd1mOA7yQWKfkS4PX85Av/fY7zm8beZW2
	 BoE+7QHUqCk4v/Bm+SESb0Vp/dxqDBeMsumaHVXO60xZYG6bAmm5Gw46tPTOZ5IG2J8s2
	 0/2bUhwTZP/WT5IWlrjhWyhxim4rmDW1pWDDAZi5AQ5f9HV/mCz7L0NyCJfmGiBTKyBcS
	 Jk73Y/bK0OAwWIurl5dBKovxsgezKH3tjXU1FLKyDNvYg+8u3Iw90jTLINpnv2kywG+lk
	 oO7XNnncEbYKPWSKORpLtzj0B3KmDkHQc9AugC/uCj/CnLPA44jYEFyzoi2jGcfS1Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=VWdGjReS;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 202C6606A323
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 01:34:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 202C6606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=VWdGjReS
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33fb4680717so7693853eec.1
        for <stable@vger.kernel.org>; Sat, 28 Nov 2026 17:34:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1795916047; x=1796520847; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+Gwl2Z78yX471IS+y2sqbobXqnd6K73EuIzPO2z8vg8=;
        b=VWdGjReSpqj9tEWAw2x2dn/hFR65MD4BteQXIa5loEHzgme8AMNzbqi7T7GTUoB8sx
         GiSxJWoVxN1edhv/GELmtfuIaxfM+wvs4gPA7MDcYQ2eQ0h4Nuk4oYlohfMY7bU+ERqz
         +6MoQOtei2GJR3kX+Obci9Uxjrh2J4axWU/Mjg4fa9ATVNZ8jdd1HzgYKsxohgz6F8BH
         cYW/iU2sXN5VxKd7VGnaB0lYWstD9Gyp+/skriWLnoXZHXczx5lHz6owKyf053Ll+CMF
         YYGeGWOImj7GsB3PS6/QRv6L5MTYpq0RzKsT7cl1CImCDw4UuBGb2W2Nq91aL5763MkC
         vOTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916047; x=1796520847;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+Gwl2Z78yX471IS+y2sqbobXqnd6K73EuIzPO2z8vg8=;
        b=NgEAIXEtanHi3h/2piWN+PC5qkBGaObv4MvL7cyCsoEBEgqAC+qGkjaUEai93Rkz04
         WHTpMfYFqfgZMVd7ZNB9oV0h1t1ry5deiXWgLdniEtKeyhPB5NRhnrNiIA880S03Cs/h
         uCQXcdDheUGQ1ZU6uUlgvWwjw/+8XWsJYnFk0Nw6xumpXotPeSQfzm1KV5Zbi8FLqtLq
         n+9RXkGwzYHrs6D0+pEJmi9DmmSbVBCexzz/uN5gUFihOnwbREtXpM+OHqbVC1ToTrCI
         uTDeLPjmxMwzOhy2JdBgzbaQKB/pngKpn7JFxHDbTtvYhFUZ2mbEQGqQnwRy7uFBAHmu
         FpgA==
X-Forwarded-Encrypted: i=1; AL+hErE0QJk4ox0N49pzDKEfB0I2aM0mmFdk9jLNrDF05OajJesmVGQvI+uw87aC6SGmSZgKIsUCIEY=@vger.kernel.org
X-Gm-Message-State: APuU4Z94XHJXfkNn2fg9RO2qU7rc/4EH9YelQHdlOVYgSp9xytNTgjRt
	Zt48IDoRNRAx6vqzQPGY5PRCBPBTsVNwmlWfgbs1ZLXEneI4C87QemiuFeatSK2h0w==
X-Gm-Gg: AZFdTZe5QIrATYrCldT6ZtQymXnWDGDxHgU2nTPsNCSaDxEo49wr9NBUEuxaZ9lQaqg
	qhjNDbxd4faLDhUKgHbRlUtPNgrrR//RIUMxh04nNAYza7DIUuBpNNZpDVdkjbHWukP0qtpoXNB
	rYEuVU0keLHw1MhPNpCe/U6I3ZHEfhN9bekDPvixITW2S8FqJeBCgjr3RRwy0nBhTcnkCCT7uIq
	fuVABfbzmTQX0SifUEDSjMo66UqrcGG3riGixSE/aMxC330WP3mUlGCY8Etoyvott/EKbnCTFoM
	V2ZsymJNG+fM6UzeKQ7762UAp62Qzz55KsSgdtasU4IcL8u0gQ24O4l8hkmuXDV1ux5g63S9sEh
	v+cL12qZl654Wyc/fDGp9LnUXkbugSI92SSsvTjie4DHnzo+k0/fv/28Ak2d9ZY4X3W5850DVwK
	bNA0gdpApCh1XDkVlpaRuNofiGkprBO6BcV5Pi+E9eLb3qAoMti40QjBoQCRpx8f5MrmmxVlCFD
	SjGFQQWz/qZXutaISNytCDIiTKsNJjh5Cj4iLCv0Li9Rq4/9L/BD8gdfM77+/coTMaOwg47SiNe
	5ntiHVnDrEL2yqBadvkaau4wlSHjJuR1LryavJ7bxnsIvU3vCxK+fbLlGqsXx6VDYtLG
X-Received: by 2002:a05:7300:ce11:b0:384:fe97:8ccc with SMTP id 5a478bee46e88-3856fb58443mr31803595eec.29.1795916047145;
        Sat, 28 Nov 2026 17:34:07 -0800 (PST)
Received: from p1.. (209-147-138-4.nat.asu.edu. [209.147.138.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567ea2cc5sm78041065eec.29.2026.11.28.17.34.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:34:06 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: David Ahern <dsahern@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	co+bfd69dd4e073f1e9@bugs.sh,
	Xiang Mei <xmei5@asu.edu>
Subject: [PATCH net] vrf: pull the full IPv4 header on xmit
Date: Sat, 28 Nov 2026 18:34:04 -0700
Message-ID: <20261129013404.3192386-1-xmei5@asu.edu>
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

A frame sent on a VRF device with AF_PACKET carries an IPv4 header
written by the user.  vrf_process_v4_outbound() makes sure the first 20
bytes are there, but never checks that the packet is as long as the
header says it is (ihl * 4).

With a transport-mode ESP SA, xfrm4_transport_output() strips ihl * 4
bytes from the front of the packet.  If the packet is shorter than that,
skb->len wraps around to ~4G and ESP walks off the end of the
scatterlist.  An unprivileged user can do this inside a user + net
namespace:

  Oops: general protection fault, probably for non-canonical address ...
  KASAN: null-ptr-deref in range [0x0000000000000008-0x000000000000000f]
  RIP: 0010:scatterwalk_ffwd (crypto/scatterwalk.c:191)
  Call Trace:
   crypto_authenc_encrypt (crypto/authenc.c:201)
   crypto_aead_encrypt (crypto/aead.c:91)
   esp_output_tail (net/ipv4/esp4.c:600)
   esp_output (net/ipv4/esp4.c:675)
   xfrm_output_resume (net/xfrm/xfrm_output.c:562 net/xfrm/xfrm_output.c:597)
   xfrm_output (net/xfrm/xfrm_output.c:656 net/xfrm/xfrm_output.c:837)
   __xfrm4_output (net/ipv4/xfrm4_output.c:28)
   xfrm4_output (./include/linux/netfilter.h:314 net/ipv4/xfrm4_output.c:33)
   vrf_ip_local_out (./include/net/dst.h:471 drivers/net/vrf.c:485)
   vrf_xmit (drivers/net/vrf.c:537 ... drivers/net/vrf.c:568)
   dev_hard_start_xmit (net/core/dev.c:4084)
   __dev_queue_xmit (net/core/dev.c:5101)
   packet_xmit (net/packet/af_packet.c:274)
   packet_sendmsg (net/packet/af_packet.c:3209)
   __sock_sendmsg (net/socket.c:818)
   __sys_sendto (net/socket.c:2283)
   __x64_sys_sendto (net/socket.c:2286)
   do_syscall_64 (arch/x86/entry/syscall_64.c:89)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:130)
  Kernel panic - not syncing: Fatal exception in interrupt

Drop the frame unless all ihl * 4 header bytes are present, the same
check ip_rcv_core() does for received packets.

Cc: stable@vger.kernel.org
Fixes: 193125dbd8eb ("net: Introduce VRF device driver")
Reported-by: co+bfd69dd4e073f1e9@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
 drivers/net/vrf.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/vrf.c b/drivers/net/vrf.c
index 79d433f49f80..9453c26aca97 100644
--- a/drivers/net/vrf.c
+++ b/drivers/net/vrf.c
@@ -496,7 +496,8 @@ static netdev_tx_t vrf_process_v4_outbound(struct sk_buff *skb,
 	struct net *net = dev_net(vrf_dev);
 	struct rtable *rt;
 
-	if (!pskb_may_pull(skb, ETH_HLEN + sizeof(struct iphdr)))
+	if (!pskb_may_pull(skb, ETH_HLEN + sizeof(struct iphdr)) ||
+	    !pskb_may_pull(skb, ETH_HLEN + ip_hdr(skb)->ihl * 4))
 		goto err;
 
 	ip4h = ip_hdr(skb);
-- 
2.43.0

