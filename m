Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798071798;
	b=tXIIMT9YolqFSJEmN7Vw7R1UhbPWTO+Kh0Mi6ztamwI0zX3o/LnH89sFThVEG4P0QjLU
	 qVwyr/IH7ulbemMakPHKeQ2L+8N3sTV+pudNbY6x7KkfGyTpjO4IXp9gY0DfH0BrlC/RM
	 Rv3aiiCCKp6Huh8ya2IKsD1GDqatVnvcG1jXtSMb8VnsnRYVgYC38RLVv9oosAffwMVj3
	 xeGffbRzxwvBWUE2NSpm2XDezw5CKGrgK/rzs7LnlDvClkDtZmpGQZ1OIcz64KWTJq6tq
	 LwwzCZEmULOwpVShkJSjQg5RpyYJMtw5PVLw7hpZvQsExF8jmHd3gHeWyBYV2QdupzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798071798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9AtZE7njoqw3EEcbdO/i/HlosGUlgOUOKrSw4mwznAg=;
	b=wJZRbfR/1nOGkIld8wWoK/e+xzX6Bh/OpOp9VY7Mr2jcD17K3np7ZKO7A5gwM+m06Su1
	 rLES6Zd4K8NMfoPeEjZQ2TEuWpGORJYUHI6W+FsoZVbEBaInZSnY+wV7bt8Z3W+mtHAwC
	 ssHfs2ptHcO64VoytcxaDlw10sYOBMRwbeAK3fzaQK9MvjCdHObXGBH8vAAg/61l2orl9
	 mrIcBEFzFEHwlSKIstBc4anXsImcX4znWJ5yTUwWgqDjt1+eQQZy8fAWuKne4cBYpHW75
	 TVjP8GUjKH9KEYkVhb8TnSwS1/4kETZP1y06t1juuReyzudJGkbqsk/Rz4P8/f0gv8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b="b61AmD/Q";
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62D2A606A333
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 00:23:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62D2A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=b61AmD/Q
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3282db206d3so1240854eec.0
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 16:23:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1798071796; x=1798676596; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9AtZE7njoqw3EEcbdO/i/HlosGUlgOUOKrSw4mwznAg=;
        b=b61AmD/QnKVK5TX1st5VPt6nzFxu6ZGAqCKGtLMrc+N6hzj79zYgcYDSjXoOW5LZA3
         tMzgVAcZvgJnNsWoIi5SGmqLrwF5kr/sS9x3Fjppn0TD95Be4NixyOe0d0ai11j3+w2V
         QjhQ45JVTCTsq1zt5wxhly5ycII7mPYUxjBYw/11CSSRbNpmZxhXLj1ros4HHVqWrx87
         Q3/Lix3w5WrAimgFCz/U9Tc/+zUD1t1jt6KmS2J8tmg8+V6wfecxWqJU3gATAyv1TB7x
         kMe/aDdlnKuKY0Z9MaoJ7ZAewaHwWh4ee3WNj3KNXZ2iLiKgTJJX40HGHngGH4UNdl4E
         neGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798071796; x=1798676596;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9AtZE7njoqw3EEcbdO/i/HlosGUlgOUOKrSw4mwznAg=;
        b=SYcPvRfdcfFEJyHa5wpPByc9izdrKQysRDVWIPHLASfQH1tLqWEdTn0MKl7DjEBEHa
         Usgx6F+5HFsYLYkpJUegZfAPwphfcQXV4N1CxS9hKc9wKhAP1E4uI28KTB+yeGR3Ol4K
         QLAf5NAbAb+9rF6maVm8YFY9ZQRQxa8pozzP/yicIIKnjrSoNdZyYt1mr9iXaeEsNzRq
         spELNBBvJluEFmFSMZGz4P96qx16el6IwFCKjNq8QnzPCrdp1Qw2hV5lBrFP4zZJ+2mS
         4LmxN2xKc/LwBdwv+w5+kvP9VAhQzFUWimiCUnwFekeEJJGS9TdRURGTb3SNhpqEIZ2N
         9LMw==
X-Forwarded-Encrypted: i=1; AL+hErGVkWkwYh8euEBuisUNA/5fGG25NdX9qo33NON7BjDsj+tzwQkN3m//dzugz0hlB93Y1sYjL3I=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2VtvrisxUmIfs9C8p2yLfbYJDODj2XpTrXtbeS0KlMgUDlA4n
	YT7j7QzXbliDKcE8AIm4LDqIFlAXbB+nHczc1+rfbXuUrOawtWPCrlKsETo5h9gv1SskSIULbCh
	oJYnncA==
X-Gm-Gg: AZFdTZdzEFehuIRN6auuM3vI0fy3JjWX1BehFgMUSIvsJ5ab7ZNs8za12oRvXoLQDgv
	7F8/o7TUrQc5EwYtR1AfrI9kNOLbNsEv/0NaDiQzlgeU3U8kXjH8MUosY7IhgMHzhNP74GVgtB+
	84rtmZYjASnsXmQJKa8FtW+yZQqvZh3u0OuYYkGSNt7U/Qk1ZFQGHJFeihkE6/1OVxPTFoqkwpC
	tQk/Jk3FVIG5vpdDz/g84bcF2hZDi+265/F2P6UOaAYD5awMaWuuazkMh+w0dfb1+QWTpbi0vi5
	B/QqWvn8lb9gWI7g1LHn8JACfXSfLMlqfm1nbRI3+rskWHLXSXmIatIFbqaFMoJ9gO39Njki+ZG
	e7/U9oRiw0kpowOqPf/4+J6FaN2BN+iEjErGYTvRIyhI3vZvsDorNa3NYd2EBGeK+u1nPVaNDa8
	CI5pMgB667+COzjB9wZoYzqSNEjSBtSF0qy2SYiLWBJbAB/MrTXEWqCFccbnTG0TCNeNpY/0W7n
	KBGWRaJqya8IZnTTRQlJ1a8Eb2uLFGi59JWGCXFnBu3gxZHQHR9Sfvmp0cbu/VH68dqYNFhaxRg
	HUO4nmXcGJXzmCXpH8j2jU0W9IyfCuDpdkiX9PHDX4MSChgZGIRpy00BRGhjCZMCOOfZ2O5SlsP
	JGSiS5PN9X34=
X-Received: by 2002:a05:7300:50a:b0:385:ce95:2e14 with SMTP id 5a478bee46e88-38b27b0042amr9981639eec.30.1798071796321;
        Wed, 23 Dec 2026 16:23:16 -0800 (PST)
Received: from p1.. (129-219-8-28.nat.asu.edu. [129.219.8.28])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm44100988c88.3.2026.12.23.16.23.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 16:23:16 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: Felix Fietkau <nbd@nbd.name>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	co+827bbd373380a2af@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	stable@vger.kernel.org
Subject: [PATCH net] net: gso: fall back to skb_segment for a misplaced csum_start
Date: Wed, 23 Dec 2026 17:23:14 -0700
Message-ID: <20261224002314.3266624-1-xmei5@asu.edu>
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

For a CHECKSUM_PARTIAL skb, csum_start is whatever the source put
there: skb_partial_csum_set() accepts any value that fits the linear
area, so it need not point at the transport header, which is the
contract the rest of the stack assumes.  skb_segment_list() copies it
from the head skb onto every frag_list member and rebases it only by
the headroom delta, so a member shorter than the head is left with a
csum_start past the end of its own skb head.  lco_csum() then
dereferences csum_start + csum_offset and walks from the transport
header to csum_start, out of bounds.

Both GSO entry points test for this, and both skip the test on the
fraglist path: __udp_gso_segment() exempts SKB_GSO_FRAGLIST from its
skb_checksum_start() == skb_transport_header() test, while
tcp4_gso_segment() and tcp6_gso_segment() return
__tcp*_gso_segment_list() before reaching the equivalent test in
tcp_gso_segment().  The UDP exemption assumed csum_start is unset on
the fraglist GRO path, but it is unset only when the skb is not
CHECKSUM_PARTIAL, where those bytes hold skb->csum.

Test it in skb_gso_fraglist_ok() rather than in each segmentation
function: it is the single gate in front of skb_segment_list(), so one
test covers the UDP arm and both TCP arms, and it is where
commit ab5b219a7340 ("net: gso: fall back to skb_segment when fraglist
cannot satisfy checksum") put the sibling CHECKSUM_PARTIAL test.
Returning false rather than -EINVAL keeps the packet: every fallback
path re-derives csum_start before anything reads it - udp_offload.c
after __skb_linearize(), tcp_offload.c and tcpv6_offload.c through
__tcp_v{4,6}_send_check().  Gating on CHECKSUM_PARTIAL leaves the case
commit b128ed5ab273 ("udp: fix receiving fraglist GSO packets") fixed
working, since a csum_start that already points at the transport header
compares equal.

  BUG: KASAN: slab-out-of-bounds in __gre_xmit (skbuff.h:5415 gre.h:135)
  Read of size 2 at addr ffff888021c44600 by task napi/tun0-0/207
  Call Trace:
   __gre_xmit (skbuff.h:5415 gre.h:135 ...)
   ipgre_xmit (net/ipv4/ip_gre.c:694)
   dev_hard_start_xmit (net/core/dev.c:4072 net/core/dev.c:4088)
   __dev_queue_xmit (net/core/dev.c:5104)
   ip_finish_output2 (net/ipv4/ip_output.c:236)
   __ip_finish_output (net/ipv4/ip_output.c:314 net/ipv4/ip_output.c:296)
   ip_finish_output (net/ipv4/ip_output.c:324)
   ip_output (net/ipv4/ip_output.c:437)
   ip_forward_finish (net/ipv4/ip_forward.c:80)
   ip_forward (net/ipv4/ip_forward.c:162)
   ip_sublist_rcv_finish (net/ipv4/ip_input.c:629)
   ip_sublist_rcv (net/ipv4/ip_input.c:681 net/ipv4/ip_input.c:689)
   tun_napi_poll (drivers/net/tun.c:263 drivers/net/tun.c:274)
   __napi_poll (net/core/dev.c:8022)
   napi_threaded_poll_loop (net/core/dev.c:8142)
   napi_threaded_poll (net/core/dev.c:8197)
   kthread (kernel/kthread.c:436)
   ret_from_fork (arch/x86/kernel/process.c:158)
   ret_from_fork_asm (arch/x86/entry/entry_64.S:245)
  The buggy address is located 0 bytes to the right of
   allocated 704-byte region [ffff888021c44340, ffff888021c44600)

Cc: stable@vger.kernel.org
Fixes: 89add40066f9 ("net: drop bad gso csum_start and offset in virtio_net_hdr")
Fixes: b128ed5ab273 ("udp: fix receiving fraglist GSO packets")
Reported-by: co+827bbd373380a2af@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
A PoC triggers the crash on a stock latest upstream kernel.

 include/net/gso.h | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/include/net/gso.h b/include/net/gso.h
index 6cf6a6dee234..df7f20e0af92 100644
--- a/include/net/gso.h
+++ b/include/net/gso.h
@@ -69,6 +69,10 @@ static inline bool skb_gso_fraglist_ok(const struct sk_buff *skb,
 	    !can_checksum_protocol(features, proto))
 		return false;
 
+	if (skb->ip_summed == CHECKSUM_PARTIAL &&
+	    skb_checksum_start(skb) != skb_transport_header(skb))
+		return false;
+
 	return true;
 }
 
-- 
2.43.0

