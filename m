Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577045;
	b=12J5oVPHSgSR9dkU1ifuRmo0qbkerfG6IKFBXf2vOhBB/HS13o5hBjbarWod4du6osvh
	 PpISWcnVjshfjlaYCA5TcJOU9kAhHPK7VFiSHGLKWzCsA5rQM+G2hpJN2D7IhfYdCADdC
	 77pSY2um4yUXnenHd6G+f1mNpzl7ZiCogK1mAsr+ppA4EWTU+lhY+fkqVeJiw1qEWCc+I
	 AR00EXXtd9xL+31NwI716Gb/TpyvRqE1WeUQ1aDupehl11Q7QX4ZWT1Tb6RJyygzmZIEE
	 33REkWVpZcmv2rPqSlLM5hgD2FSvhkRXebEkHIdaEUEWnfhNpEdbBj9lOmwowE2W4/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FZ+wOVWTnb9HuDbA1krG94mV5FUC+7gDa1v6+UEHwB0=;
	b=FJ+1GYV9qEYn1ZAQbCcSBoE+Ucn+RbDdu5BUSS6BT/G727v6pp5tEbdXUQBbFrzNEUem
	 Jr0yoyv7GWFFscNZOER8zHtLnZLK/vtOBlXkdzIeIJqglNLg507cIUzNI3MehEJJL2t9v
	 PZ1TAmVAR1NpQarVju7jArMTSoTd7bjLDH5se8hh6XTJ9JPaBdslXGCQcNiAGKkS8txk7
	 V2In/6nh2RE1xBYLP00oOTu/R0XXCrDhxm+cqswVH9V1g2yo3am2q8F7DWhdcDU+G/FbH
	 5kl57ucxl9QEE7vvr8WU4rQLB5tgU+fJpGrIEuELTqks6NiXX1i92Ca14Dnm68OlV7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=sQF6kPHn;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75868606A6B7
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 06:57:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75868606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=sQF6kPHn
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1a3c08d6928so2464568c88.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 22:57:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1797577040; x=1798181840; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FZ+wOVWTnb9HuDbA1krG94mV5FUC+7gDa1v6+UEHwB0=;
        b=sQF6kPHnhxUld2qBtovFdo6+S0vAEdk3LCZjhWSIqRMH7bOsT12N63kJuCWD04p1IN
         FdPIOY4iTLHZFkX8F239hqUsU2tXVRenBAN6R4yb8ywaNBJ5E2UhPNAvZgL01nt0Osh+
         f4xhZv9+yAHBoOrttR7lwbm0dJDtfduq/qi+bByzDmFHFVeU3qrTulnvKyXc2gzgqjnY
         IqXaNrNkrAVio4Nr1hvMqOTUwKy4NDUg10/aHrLbPGkmW/ci0VA46SG9/p8Fbvlop9/h
         jLOi/WdgGvcNANVKc/J1RMqvExvvx6vcxqYlgTos8nI67jH0Ir/tqUC+ipI+MBjmWmd7
         xmUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797577040; x=1798181840;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FZ+wOVWTnb9HuDbA1krG94mV5FUC+7gDa1v6+UEHwB0=;
        b=dZr9X8EVLJgZSGR3/WliNrfuw9kIhweh4PzzkcvTnSCi3XDTymD81gCN4XA3JMQVNF
         0yFRSTg6Aqi9sdv3drfFq25BfApYfEwYvyubBs3t3RfnmlE+URmofBYQdMzcRsd5l+3l
         MIPgLQhnELU5BxRsMStnYFuwASgRgq7RCh/4n3HfPKe+npcbQ0penWScPoSY1Eubc18c
         Do4jC+hyn/wi3IttV0W0x3CaWZRJMmEwIQ6ARJz7o7gDZyIXcda9Y7g5FPy81+zSLmA5
         MeJt+F7/QFhZ9JjMSgItr+3gnAYyUuPRsZYwc5pNS85NTTKj7sdepOa17wmk8VeBg/5+
         0dxg==
X-Forwarded-Encrypted: i=1; AL+hErG9GxOcvDIo1ozxzlH9fOnA9vL2IkeG5LrDyTXVchU4OowbL8jv0d4qXfkXL2D/r3CwErF5/1M=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZx2FAIhc3vpgzDLqxA8p5RD4GgriSOQm5sZuoIk9sZmjM3uwt
	sEM84Ujlkynkjg/GnsI6F7g30xD4dOlBqr54d6y2EI0sgu0pHKXrgBo/sbwfqZNMWQ==
X-Gm-Gg: AZFdTZf8/vzoPiahVhx9rolWAeDtW82veTH4DWMJmOKFEdja2BJbOJm54GqfyI3i+mA
	5TwSbiHj3uorQivWk4pp8DoLtVI8aldXsBykDczjAtbepyF8ONO+ECrwwBIUvdrGCzIHLfGcycY
	H1hmC27/xdjAw+eAW9VAQP8aUXELgDrNbb7QKfUaP81Fhq/csZFef/0MjwMsRZmblAMoeQaqdZt
	WzTRYSIYAmwGCykBERGYfHke3XiOOe9IQ3HLBWeyoRmKq7dQqP/s4evxfg6HqfiXLuUb1e4Fe3C
	9ORvjJD8wRikZwgjagmcddX2f9AUiis4UWMKPizrWzH95WKByAbYvhErigTUwJIHXtZZLtmtwew
	Azuxn/whaCBWCrdCM1qGJV1csa5jtqxncYc0cJfZOlAnFVpvJE9CinH1mzpNvrueSNQIHknBkjH
	ouqoSJXrESQLu3BAYGu/91Pb1GggmFW9MiOyq59rElHW2W4nn0vWuk4qJDOapBvav1dDuCVcS4Z
	oAcm2cVeYgDTUOeCULmum4nD4U+DWjMCQI7Hael5wrzMQw9ZoDU2FNQrydc1ILXkuf4O0xB+Whe
	PYzcjUE+pg7RZaHsgwP16he05qa0ALamWszgbNQ16W7CGPWwF6z0Zxmj7RRqyD3OMw59Q0ZH1dx
	fUSTPybgL+C7HUt2zuRvNMFuKYrW9IZtz
X-Received: by 2002:a05:701a:cc0f:10b0:1b8:fd6c:9cf1 with SMTP id a92af1059eb24-1be985ba153mr1063264c88.6.1797577040457;
        Thu, 17 Dec 2026 22:57:20 -0800 (PST)
Received: from p1.. (129-219-8-28.nat.asu.edu. [129.219.8.28])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78418aec6sm24220548c88.4.2026.12.17.22.57.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:57:20 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	co+ea8c0b8f07b41260@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	stable@vger.kernel.org
Subject: [PATCH net] xfrm: interface: cap the headroom inherited from the lower device
Date: Thu, 17 Dec 2026 23:57:11 -0700
Message-ID: <20261218065711.483203-1-xmei5@asu.edu>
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

An xfrm interface copies the lower device's needed_headroom verbatim in
xfrmi_dev_init().  The field is an unsigned short and xfrmi_dev_setup()
leaves hard_header_len at 0, so LL_RESERVED_SPACE() can reach 65536 - more
than the u16 skb->network_header can hold.  skb_reset_network_header() then
truncates it to 0, skb_network_offset() goes negative, and the unsigned int
__skb_pull() in neigh_connected_output() turns that into a ~4 GiB forward
pull.  __skb_flow_dissect() dereferences the result.

The lower device is attacker-supplied: netkit takes IFLA_NETKIT_HEADROOM as
a bare nla_get_u16(), so CAP_NET_ADMIN in an owned user namespace is enough
to create it and the xfrm interface on top of it.  A VLAN on the netkit
device launders the same value through a device that does not set
IFF_PHONY_HEADROOM, so honouring that flag would not be sufficient.

Cap only needed_headroom, with ip_tunnel_limit_headroom(), which already
guards the same computation in ip_tunnel_bind_dev(),
ipip6_tunnel_bind_dev() and ip6_tnl_link_config().  The adjacent
needed_tailroom copy needs no cap: it only sizes the allocation, and
skb->tail and skb->end are unsigned int, so a large value wastes memory
rather than truncating an offset.  Transmit still expands the skb when a
packet needs more headroom.

  BUG: unable to handle page fault for address: ffffed1024448000
  #PF: supervisor read access in kernel mode
  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
  CPU: 0 UID: 1000 PID: 201 Comm: exploit Not tainted 7.4.0-rc6+
  RIP: 0010:__skb_flow_dissect (net/core/flow_dissector.c:1215)
  Call Trace:
   <TASK>
   __xfrm_decode_session (net/xfrm/xfrm_policy.c:3525)
   xfrmi_xmit (net/xfrm/xfrm_interface_core.c:570)
   dev_hard_start_xmit (net/core/dev.c:4088)
   __dev_queue_xmit (net/core/dev.c:5104)
   neigh_connected_output (net/core/neighbour.c:1665)
   ip_finish_output2 (net/ipv4/ip_output.c:236)
   __ip_finish_output (net/ipv4/ip_output.c:296)
   ip_output (net/ipv4/ip_output.c:437)
   udp_send_skb (net/ipv4/udp.c:1200)
   udp_sendmsg (net/ipv4/udp.c:1481)
   __sock_sendmsg (net/socket.c:798)
   __sys_sendto (net/socket.c:2281)
   do_syscall_64 (arch/x86/entry/syscall_64.c:61)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:130)
  Kernel panic - not syncing: Fatal exception in interrupt

Cc: stable@vger.kernel.org
Fixes: f203b76d7809 ("xfrm: Add virtual xfrm interfaces")
Reported-by: co+ea8c0b8f07b41260@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
 net/xfrm/xfrm_interface_core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/xfrm/xfrm_interface_core.c b/net/xfrm/xfrm_interface_core.c
index 52c0dc28ea74..9c06d420e336 100644
--- a/net/xfrm/xfrm_interface_core.c
+++ b/net/xfrm/xfrm_interface_core.c
@@ -791,7 +791,8 @@ static int xfrmi_dev_init(struct net_device *dev)
 	dev->hw_features |= XFRMI_FEATURES;
 
 	if (phydev) {
-		dev->needed_headroom = phydev->needed_headroom;
+		dev->needed_headroom =
+			ip_tunnel_limit_headroom(phydev->needed_headroom);
 		dev->needed_tailroom = phydev->needed_tailroom;
 
 		if (is_zero_ether_addr(dev->dev_addr))
-- 
2.43.0

