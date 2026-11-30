Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796071460;
	b=ZifQoSD2RF+R5gb4Uhy+oIwAHW756pIb3pUokKvRet95OvJkoLQGlTMF0vrl2IGJ7+wM
	 VEhRgBgW/TJ6q2FMUd6EgXj2/iWhFvU+TYRZU8jUPzUnyhigo3xwLzC7PLq7l+E+HKJfT
	 VPvtpexxOPbD5GR27lwhno8pu9MiZ+bBICKuDYEtUBpGOGG7+R//UzQiIBJnN4u+K0SOi
	 tZ4cbYteNqOajVKNt1cOkM/ZxlykDZTj3pQPsTw57gG9ZnSz6HZxu7Th7/jtKZuWlcMDe
	 FBSu9wtYGUwvbhNDzr36zugIfcu3a1pZwh80to7zS0LLdwq5En16O/fBpOY9yyiUv7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796071460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UGs/QIj4gB6+uihVtcbZRTEG7ljrA5X+4csPHQoC8Sw=;
	b=48Tfhq2/6znvJ5aMIhOf0A1jQFQDNm72HszPzctqXcMr3MbT8smNbJEZzqnXc6IZ+5hS
	 BAzQnCbdGBOWBlXyGJE+ie3aiFaMOMK2HtVAb3ZqsoplYe83PaL6XbsdwBjHp1zMnKl8y
	 IAbFlQoVN737T6nb5kM0fEpscpEx9TZng+4u5a18xlQ1A5KeV1j4QEoql5SxlufAi+Lo/
	 S3xtOlyVssn20Qdc9aW8nOSuYfL8DN8ZZa0VI8Au26xQqCeng0jyqN2lVjGqXe7HyLqln
	 UjlJjDM3F6fB7fVyRXfPF0wYTlKIPg7HjdVjjm36QEm+Xa/RWTiaDtD/7Xl01GA3skw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=nM5IslV4;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1A79606A320
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 20:44:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1A79606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=nM5IslV4
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-170135e43c7so3406560c88.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 12:44:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1796071459; x=1796676259; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UGs/QIj4gB6+uihVtcbZRTEG7ljrA5X+4csPHQoC8Sw=;
        b=nM5IslV45aTdr3g6ahajoVkzBvpxg4LYnp6o31wV4Ofc/B6Oo16xvL8MqeDYiwSsov
         j4UitGu/UBY1ISuwUGfhxFwJRrL+bqPMuosTEkmR8CLQw7tH9nRUN0mK5eG1EJHi3Y3j
         kpLeLObCzobyG+va7H48QE3ryLRKpuA4LhksCg4Z+zVixN5QNMSyNCTJUCSHC2/JmL6m
         sFd+bE0weoUzM1TaRSC/D42W+w5fOAgyFXbOOwCvsWA7gBPwPwb0RbEpG/T5DULWm+0/
         5PCVwhTFwYh3e4d4dL7Ql9/dH4V7JS2l8Mb5W2GvmGTBp2wF+c6zDtVTWwD3dsV3Twx6
         G6UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796071459; x=1796676259;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UGs/QIj4gB6+uihVtcbZRTEG7ljrA5X+4csPHQoC8Sw=;
        b=2svnM5FYEKBk23YFUEpit+kVZ9Obu/QQ4y06DyswgqNpD+Gv3NdwC4vM+s5u9+Cs4u
         +HLvv0Jmc16cb/QMN3bP0iWHYytRjUn3592tzGlBskHGEtDsT+py3eyvpps7LNPa8ilw
         xTe7bMDH1ylL9+iN2kzCP+gvOPgOodupkmRlPe2CQQeu55waZdVz7wocL1AVjiZ9YgO1
         lifvQA3xK8nquxsrLpiNsOsUnvUouxW8r6pn5Th5ZhdtbDlJ1Ty+2/ApkuViCAJpj3fP
         /0p99XYjcWd2XFXfrBW+CSZXgVHjPClQBS6Cgm7t0crwb7x+cr+ReOT5fCWQzoJ1V+sJ
         wvhg==
X-Forwarded-Encrypted: i=1; AL+hErFzccp8WY687ua9SENlxRuR8/vBmxuDVkHqiKHP1EiZTEYwB3sad19oIauqOXpkU54UmypJz4Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z/D05IMYLF8QcrK6HDCFCtqZHnlOqCJmAEwnWrrgyFekYmjYm1A
	NRa0IRPmIfQb4jGxZWy0r/LLGCyYuI4O5jOJ8Jpqjw/Xxih7tHEqDWeBmStSPzjHzA==
X-Gm-Gg: AZFdTZcUTbnZtQNwKFt2JoBCeHaZpfDEt6gMXSIG5jUN0PeLes7ht8Dl0v46JEJrswe
	X4ndFbN3KwEPscSvlFgHtsrCvm0Qx5TfuQgPGYWwoknwtnzt6a43Ods6O3H1iXBtcxyeBsQ8mtM
	mBkW46A94e3dD9L3v//vcAt5j9tytqA/UoHOuJzaen5pJVsHBQSsfrz9skEow8IEVeeD4qPRBln
	/XSvfA2dtTU/nQ/tazL2jRuGq5L1Y4DsrGlxOmYkHxfwAqa4JnhhuB0WB4NyxW0KGb+9eQtV/qE
	feIgS7/hjJ5skOGNJ0u1AY9bVXRszUFv4CuUJElk9uPKgNsRkKD6j9ZdLaqS7IuYJe7hJV6q9ps
	UhorajqAvrFINHClrejrmvLaD9dcK+/C8SmXng0az6J+nhYz8TV93IWm3IMDhcnktHvFs4zYWz8
	7Vv0Ip9vVcL+4EeSoc2iDoFZPkoiIlVkehfI9l6MFA2DEP8+e9Ee9BsWBDtmYbYU0AFj1uGbHJS
	ZD59I5bqtLWfuxCsB8j6EmJIJL6OftU2NXWqGX7n65U2Uqp6Ljdeexgeo3xbc0/dCcYurbBSbEF
	czBLj7+otF+nL5uEBHvmyGDMqWlJR2p+pr2mwLzdyJDgcuwDn9eYKL1dKmBKYJAAwb5OwKRHBNx
	TaoNbpSPNmTRAeA==
X-Received: by 2002:a05:701b:2918:b0:192:e5a8:6bae with SMTP id a92af1059eb24-1b570d52afcmr23968205c88.40.1796071458893;
        Mon, 30 Nov 2026 12:44:18 -0800 (PST)
Received: from p1.. (209-147-138-4.nat.asu.edu. [209.147.138.4])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5569bffd2sm74814111c88.0.2026.11.30.12.44.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 12:44:18 -0800 (PST)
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
Subject: [PATCH net v2] vrf: pull the full IPv4 header on xmit
Date: Mon, 30 Nov 2026 13:44:12 -0700
Message-ID: <20261130204412.632027-1-xmei5@asu.edu>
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

Drop the frame if ihl < 5 or not all ihl * 4 header bytes are present,
the same checks ip_rcv_core() does for received packets.

Cc: stable@vger.kernel.org
Fixes: 193125dbd8eb ("net: Introduce VRF device driver")
Reported-by: co+bfd69dd4e073f1e9@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
 drivers/net/vrf.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/vrf.c b/drivers/net/vrf.c
index 79d433f49f80..d90b7e8fb158 100644
--- a/drivers/net/vrf.c
+++ b/drivers/net/vrf.c
@@ -499,6 +499,10 @@ static netdev_tx_t vrf_process_v4_outbound(struct sk_buff *skb,
 	if (!pskb_may_pull(skb, ETH_HLEN + sizeof(struct iphdr)))
 		goto err;
 
+	if (ip_hdr(skb)->ihl < 5 ||
+	    !pskb_may_pull(skb, ETH_HLEN + ip_hdr(skb)->ihl * 4))
+		goto err;
+
 	ip4h = ip_hdr(skb);
 
 	memset(&fl4, 0, sizeof(fl4));
-- 
2.43.0

