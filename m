Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797483265;
	b=Gll0cYoxFDXoLTeeg+pEoCfjlpBHpn60Cq/mOASIZA4RWOEjAbkq5hJXrTQhFZFjc7oq
	 sCj1i3MA9vywYgq0RzLaJRTdtBBTQ9/+nCjUNnZIzDltQKQeTGJDXF5I/fBW5LslNJqNK
	 IwqbZlPZCN1SETGwfQVSTkn/W2OvLqnXh4ADEcAnTIjFwF4TB0IxqA5di13agdSCGdR54
	 VgluqS3zkXXfZst68ZnAdZMuOQDXoM0TCWmFByjnCZeSiIv+gjK/e5lN0U2IVcCI7/NXC
	 9RrKZte2SCkn6YiGuJmfnuPbvOdpB3o08m2UXVK1u+Q8QHCvDpp6D4hwgZR22MMOGrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797483265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c/ybvcQu56qypqNI0k4pvwbEjPN9EuDYMkveeN2vN8Q=;
	b=FqKuTBcVVnfm91U5v1ijF2AweQ14aw1cD72E4g+zXPKqEi1xwXcHAnoSF7DIBX3YRmTE
	 RkuDZxLj/a+5uqHTeyMmKbty3EN1i9HmuiP0HGG6ZPreV4K9QpDgGbqyaUyEECwRE8NqU
	 eTHODU2TiEq/I/EEaTcsX6fN9Oq0MEU+xN2mvUi5K4Z0Eu0QXNaFfQnp9cXmkQgWwufZN
	 Smktr1fuHvJIjFobTAkTwQJZ6kNxbbTcsCAYYbLL6D98wnKuOKwtkNFdbNRGlT74UsYua
	 1jnTk9JvlSxtXjACF+1qzMuSExG1XmNZuiNxa4k693IkVlp+ZqULRyXCbo+qf8FZ6jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=nvtq+zPo;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 898BD606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 04:54:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 898BD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=nvtq+zPo
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b546061d58so870994c88.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 20:54:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1797483263; x=1798088063; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=c/ybvcQu56qypqNI0k4pvwbEjPN9EuDYMkveeN2vN8Q=;
        b=nvtq+zPokRydC35As7A5K17gGyA9mDB7xKJCr9/23fJ3jrBdyl+NJ/1cTvlMgab6sM
         NL9JIm1AouuZjt2JJpx1QyC5A9Ef/eJu8Ad2Uwbl5i0dUy6U1J91PpRtJpbQIBaMHA5n
         SugIFR+M1zHSt21ZrIq7FjZ8ZqDXJ2haVCx+IroQsY6jvaC2zQUmTPV6KuYJBnAH6Pcq
         XTb6fOKPSVDKOuOEoKkVzAznEFnF1C6IsNwAS5UWuUHUDbGZ6u3GavBoasxrj8hUWcgA
         twQPKXkRHiNyUhl0lb2Hac0dAtRtYCiIuLkzmuuqUKBgudDTxfk0TAtbVoQdz3AOqkpR
         GBPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797483263; x=1798088063;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c/ybvcQu56qypqNI0k4pvwbEjPN9EuDYMkveeN2vN8Q=;
        b=XvCc++VHukVPq63LwizxpNKgYMH/BWxQfl7Yx2oaqNLJ/Lui5a7ADPXNbm0jaTXbgm
         ec6oA6NK6GJL0+EUUenEbJoSm48kLf1jYK7GwLzU1x6daiiwruywmc6i0gLCb5RFPT1Y
         XR0FawKF9j2cn9qWrAy0ct36mxjJ6ngDuGOdsVcoO3OxOeesNNNCoFUcc9hnZbhpgG4Q
         e/6ojAMosMdDxuM6nKlm2DSgwFL5l8bri1hq6N+kpZLye9Aybs6Re+0B2CGacZGdNYgD
         qe6sdBbVI4/fu0nxEO5Ck+eUBSm0jgOyBIyf08sMk+rF0enV/a+l5+3stbKBX2G953uJ
         10TA==
X-Forwarded-Encrypted: i=1; AL+hErHLlDxt92B0F1vLpYR7z8CWOyI62fEF/XDFYOq/1IT/fOLWCH5kiz5v25wvAffLrsLkYkljCao=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6eL9WIJA0wB7RllX8yta2g58luAI7uVtPm8W13ry0MXl60aM7
	BEJV5w94H63rBt/wABIsVrBlvsH+/gWEz+8gpxioHNygK66ITRNXRqPCzcG/ELin8A==
X-Gm-Gg: AZFdTZfq0uh8frtdJx3wMIjgYsVeA8Yt0arfvL4clg9ry56VYEl3EslKRlUgZ0hJ/O4
	kGkJQMzNWx2petnc3wug0yt1dwlZ8cuLFgQA4YK3sNMExBPrjEqwatkLv9hzJTFyKo2QF9aLKFe
	s9saRO9C1PHt1coKVVklIB1FkEvtTr56697CYSfS84Gj/doDSmoQArZKuKUT9jKmT7347iY0+TD
	wf4mhYckerozga5C/gZciMYiSJWvEmLcn5Okis/i7J7Q1YMFogI9EqZs+I3iLhFnRIPtL/neCQB
	lRk1TKdHvPbt+X0hT4zjzpeuE7QvFqA6ROtTGC61K7i+EF4OaO+q8yh276GWbI86fX/BjQroRyi
	9YngQAI5c+HVa70GMJCkEDrNFqtmSuw7aISoGzRA2qAo+T84wYjkwk+NIo644hpAxasF6wecZol
	CB44gRkfpxcz7NXTFBH8TDdadOpVZ0BNbFdx1m98IJJe1HWCBqiIhXq9W0x04a8UHhl8svJ+pUr
	PQCxcTt4DHxDqDDyDoXQbrGWjf6ghNouxYkK3RsZf8OtyC775ENAuTotagqrgUIsJGrEPAFTBNx
	MO3qQwqHl3qLPX5DKsVXmR9zT8ZPyBLe7Szi3/UAVx+qAqrmwjnNj5zEF7Im7vRJv+GgS65PAYl
	p1Fi9UsTMyKzD
X-Received: by 2002:a05:701a:cb97:20b0:1b6:2b65:a582 with SMTP id a92af1059eb24-1bc0a21fa9dmr587248c88.11.1797483263452;
        Wed, 16 Dec 2026 20:54:23 -0800 (PST)
Received: from p1.. (129-219-8-28.nat.asu.edu. [129.219.8.28])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm15597701c88.1.2026.12.16.20.54.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:54:23 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	stable@vger.kernel.org,
	co+8a042b878f695f2b@bugs.sh,
	Xiang Mei <xmei5@asu.edu>
Subject: [PATCH net] net/packet: clamp macoff to the frame size for TPACKET_V1/V2
Date: Wed, 16 Dec 2026 21:54:18 -0700
Message-ID: <20261217045418.3747867-1-xmei5@asu.edu>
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

tpacket_rcv() places the packet at macoff, which includes alignment
and a 16 byte gap that packet_set_ring() does not account for when it
validates tp_frame_size. So macoff can point past the end of the frame.
TPACKET_V1/V2 then set snaplen to 0 but keep macoff, and the dcache
flush loop walks h.raw + macoff beyond the ring block, handing a bogus
page to flush_dcache_page().

Clamp macoff to the frame size, as commit dc808110bb62 ("packet:
handle too big packets for PACKET_V3") already does for TPACKET_V3.

Crash triggered for this bug:
  BUG: KASAN: null-ptr-deref in flush_dcache_page (arch/arm64/mm/flush.c:79)
  Read of size 8 at addr 0000000000000008 by task init/61
  Call trace:
   ...
   flush_dcache_page (arch/arm64/mm/flush.c:79)
   tpacket_rcv (net/packet/af_packet.c:2525)
   deliver_skb (net/core/dev.c:2567)
   __netif_receive_skb_core.constprop.0 (net/core/dev.c:6401)
   process_backlog (net/core/dev.c:6921)
   net_rx_action (net/core/dev.c:8242)
   handle_softirqs (kernel/softirq.c:669)
   ...
   __local_bh_enable_ip (kernel/softirq.c:473)
   __dev_queue_xmit (net/core/dev.c:5139)
   ip_finish_output2 (net/ipv4/ip_output.c:236)
   ...
   udp_sendmsg (net/ipv4/udp.c:1481)
   inet_sendmsg (net/ipv4/af_inet.c:866)
   __sys_sendto (net/socket.c:2281)
   __arm64_sys_sendto (net/socket.c:2288)
   ...
   el0t_64_sync (arch/arm64/kernel/entry.S:606)
  Unable to handle kernel NULL pointer dereference at virtual address 0000000000000008
  Internal error: Oops: 0000000096000006 [#1]  SMP
  Kernel panic - not syncing: Oops: Fatal exception in interrupt

Cc: stable@vger.kernel.org
Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Reported-by: co+8a042b878f695f2b@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
 net/packet/af_packet.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/packet/af_packet.c b/net/packet/af_packet.c
index 77b2a7700c13..a06dfc30a013 100644
--- a/net/packet/af_packet.c
+++ b/net/packet/af_packet.c
@@ -2379,6 +2379,7 @@ static int tpacket_rcv(struct sk_buff *skb, struct net_device *dev,
 			snaplen = po->rx_ring.frame_size - macoff;
 			if ((int)snaplen < 0) {
 				snaplen = 0;
+				macoff = po->rx_ring.frame_size;
 				vnet_hdr_sz = 0;
 			}
 		}
-- 
2.43.0

