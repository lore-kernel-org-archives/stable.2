Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797783174;
	b=q/utMK1Cg3k/TC+pTuURy+QawntMmkayxWHZ0w089geArQDITIHwnzMQYDnCZGeW+RbM
	 CID81hi2eTLDWO4BbtZGEm+wJNaZTGyuoxvQtWLIpI2NUbjxN7jxVuW4wEAjNqnKiStrJ
	 MMDFgdFzJ1UolhIKvTX4Zaj0L06xpam/JOApwUeRWFgccAD6sprclFkLt09+EZWdhz8F9
	 1pBbepTBmwhi0bnC2nRnZuI8QjIs8cL6Ho7sBpP0fm4L/N26G5pF6csancGKBOz7ccsJG
	 Hew3NIz88bTuWeHMHSH3ZSRmmQvEG7NKeYn1RMzlJPLGRL5DAoXgYaT6ZWmvc/s8dVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dEeRuagjGnx2tPJ353dBfRXFCAiMDAvG3NlnlC4ezN0=;
	b=QMpUqr24LsbF+VmvQ9K52BnjcwCIbPvIhYW/aLy+KqnsD9Hzi1Yc41JQGSG8ZlRUeYFL
	 g2G1YlB21g/CBrI+6HP1GIt3wTucP5gDvpMIzN9F5AsZniEzcaziakuKYr8Vlu9lZbZjo
	 P2ykDo6vvLTU0EQG6AdpOPW4RX5i04iT8zhpLfoW0iPjCKVpM1YrXqxWYFW1XQcvjdqib
	 PlaLI+oHkpWyXlgsM0D7isUXbMRL1XChqRNlO7sej7vOS6mwvzPUa6ZeGP1hrxLzk7UGz
	 GrBaaOomb4T7IYA2tFIyjK+IhMHTuZLTG+sDPA0xp+qUxxE+/YZLdPRSthGcZ5bmjxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c1Lpefy3;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF490606A32F
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 16:12:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF490606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c1Lpefy3
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5ffcf160dso2739333c88.1
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 08:12:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797783173; x=1798387973; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dEeRuagjGnx2tPJ353dBfRXFCAiMDAvG3NlnlC4ezN0=;
        b=c1Lpefy3tsu8DOyPunBS4xUrmUt2b1DAO5x+DmMcbfOpYDVmpHOTFdTcl257f9KP7G
         cPX/8d5mXEYoiwmHDYXOgB3FoXsK6DjQb6+V2FJwe4CRHsIo0sxKVv0XzW/3cvjRtmv8
         0n7ZnnUdAg1AMVwZ2SG7QWM/8t3cJMEgEXPswuzhXf0ltFqYMFs0oP9Jl8zqyJKJiuE7
         7Poif5l+y5D6Ql5hVlID/LQ/72XT1P9OyyweLxc3WAApU+ZJW6QWopHhSBtdTuuDpj9t
         Jw6dS4WVPDpNgvXxEgFJlb/ByZLLQK/gBd7db/rXeqxo3Uu+7J3KVh8zgpc+s8pHy8G1
         301Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797783173; x=1798387973;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dEeRuagjGnx2tPJ353dBfRXFCAiMDAvG3NlnlC4ezN0=;
        b=EZYGeyPrsg6vmtYn6HKIc3LakftKmXFLOqWGzYN/o83zG4HvhrfnWpcYJ1AGGqZDSO
         W3TLs0LFeoWUO6hwQ4D77EYJKAxGwEmLFc/HXXIEB5Dn1KL11nV4E4aSvCHegk2VX1+t
         w+l2ahXrDkM3eCG2c7X3XvNIqZgPWdQL26YpNLJXzCufXKKa7UpEobCneLdQRb0f4uXt
         qPnrBmRWp6ZITHK/eLjkOT+n5VUAiCU2hMAZVbwtOcemQsp6CL9lDOKAvfvtBNlrM3ff
         Y/XqUJaKIgP4nHwVXzNuMmsv8inqvb2JLXPZL/3IufU7asI0g9FYs5UHWjlK4xh+pU5J
         XO/Q==
X-Forwarded-Encrypted: i=1; AL+hErGfwbMiwRNdSzsJnCAPAVJf3zzmBH2YIIG5e+FkZ03eMAbANSrdx8a7DH5luALvaQ+Z68FKeq0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFkh25TBjVXWtcTnKHI8eeNLEn3CgRZLV0L4VJi6tT7qRLe491
	HV1g+UsuN3JoEQEtOADBCmkXK7DThQyG8ffrx79oakUlmJ5D1teBBhj9
X-Gm-Gg: AZFdTZch8hR7pl48Rigv3oUNb6MbPNJp5JdyNZx8WvSyEnmrLzzDB+oVkDMy71WFe0I
	LqQshPuL1lxpR+XwbeFxdz1ZHm3HMH2rqvU0JG75DUboJboTJXYMp7TY++qSk1u76gL+Fvxqp66
	0JJnfI4r7cIOc+KX1tOjoMYROrlcJEYfDugAZ1mpKKj2aNcu9KHLjPdt2xGorwZu4+NTZbfwYtl
	YftVpjZOFLQXpXNtkp4ikcRD93pHDlhiGSUsEENZW72VV18bElwP4mSFOSxuZIWehYGnFonqRqW
	920i4N1ELnGMbKsg50nOhSOPaHGgUqPA9hGF1KSiXVTQYMtZRRDGJUqzql72zcn3H0B1QTG/7Ud
	zGhs53TOdMo0fFlzjjmaFfjYwOty6HLTGQAWKb7OiMc7qTe4vXCMlFiU1Uvg+j64CIClWGPQCtw
	n2k1mBI3ZiBwGz1r8CaxxDMACSwFLSv9PHQobES0zxacf/YAuITYqFxkLBhJLqReBVi12kF6aO0
	Q3mFcADIhD9Qvrc2H90cpuQwK9L6voRqifTgk6Vp5PltdPWY6Q2b2VnhoSURFqP2qSXUSllBGZz
	EOLwmJn+w9RpoIgS8lS9DWu/jP7pr/wZj3TnGIjgWqnHy/+pg3h3THUgi0qRTJgQLlzrV4lMCxk
	M/gAhcwyWVWnT24j7EhiLnm0=
X-Received: by 2002:a05:7022:ea24:b0:1bb:de30:194b with SMTP id a92af1059eb24-1c14ff01c7cmr5900636c88.13.1797783172889;
        Sun, 20 Dec 2026 08:12:52 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm15803767c88.12.2026.12.20.08.12.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:12:52 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	stable@vger.kernel.org,
	co+388b6aaeaf83499b@bugs.sh
Subject: [PATCH net] net: neighbour: reject invalid skb network offset before __skb_pull()
Date: Sun, 20 Dec 2026 05:27:02 -0800
Message-ID: <20261220132659.75794-4-bestswngs@gmail.com>
X-Mailer: git-send-email 2.56.1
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

neigh_resolve_output() and neigh_connected_output() pass
skb_network_offset(skb), a signed int, directly to __skb_pull(), which
takes an unsigned int length. When LL_RESERVED_SPACE(dev) exceeds
U16_MAX (for example on a netkit device created with
IFLA_NETKIT_HEADROOM = 65535 under userns CAP_NET_ADMIN),
skb_reset_network_header() truncates the 16-bit skb->network_header
offset, leaving skb_network_offset(skb) negative (-65536). __skb_pull()
converts that to 0xffff0000 and moves skb->data ~4 GiB past skb->head
before dev_hard_header() writes the link-layer header out of bounds:

  BUG: unable to handle page fault for address: ffffed1040930001
  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
  RIP: 0010:eth_header (net/ethernet/eth.c:86)
  Call Trace:
   neigh_resolve_output (net/core/neighbour.c:1632)
   ip_finish_output2 (include/net/neighbour.h:554 net/ipv4/ip_output.c:236)
   ip_output (include/linux/netfilter.h:314 net/ipv4/ip_output.c:437)
   ip_send_skb (include/net/dst.h:471 net/ipv4/ip_output.c:131 net/ipv4/ip_output.c:1536)
   udp_send_skb (net/ipv4/udp.c:1212)
   udp_sendmsg (net/ipv4/udp.c:1494)
   __sys_sendto (net/socket.c:798 net/socket.c:816 net/socket.c:2281)
   __x64_sys_sendto (net/socket.c:2288 net/socket.c:2284)
   do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
  Kernel panic - not syncing: Fatal exception

Validate that skb_network_header(skb) lies within the linear data region
before pulling in neigh_resolve_output() and neigh_connected_output(),
dropping malformed skbs with -EINVAL and SKB_DROP_REASON_NEIGH_HH_FILLFAIL
(device paths that allow oversized headroom need their own fixes). Found
with LLM-assisted review, reproduced on an unmodified kernel in QEMU, and
tested against IPv4/IPv6 reproducers and tools/testing/selftests/net
neighbour and FIB selftests.

Fixes: 1a37e412a022 ("net: Use 16bits for *_headers fields of struct skbuff")
Cc: stable@vger.kernel.org
Reported-by: <co+388b6aaeaf83499b@bugs.sh>
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
---
 net/core/neighbour.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/net/core/neighbour.c b/net/core/neighbour.c
index ae2db3912454..fe6e485f709c 100644
--- a/net/core/neighbour.c
+++ b/net/core/neighbour.c
@@ -1614,10 +1614,22 @@ static void neigh_hh_init(struct neighbour *n)
 
 /* Slow and careful. */
 
+static bool neigh_network_offset_valid(const struct sk_buff *skb)
+{
+	const unsigned char *nh = skb_network_header(skb);
+
+	return skb->data >= skb->head && nh >= skb->data &&
+	       nh <= skb_end_pointer(skb) && skb->len >= skb->data_len &&
+	       (size_t)(nh - skb->data) <= skb_headlen(skb);
+}
+
 int neigh_resolve_output(struct neighbour *neigh, struct sk_buff *skb)
 {
 	int rc = 0;
 
+	if (unlikely(!neigh_network_offset_valid(skb)))
+		goto out_kfree_skb;
+
 	if (!neigh_event_send(neigh, skb)) {
 		int err;
 		struct net_device *dev = neigh->dev;
@@ -1627,6 +1639,8 @@ int neigh_resolve_output(struct neighbour *neigh, struct sk_buff *skb)
 			neigh_hh_init(neigh);
 
 		do {
+			if (unlikely(!neigh_network_offset_valid(skb)))
+				goto out_kfree_skb;
 			__skb_pull(skb, skb_network_offset(skb));
 			seq = read_seqbegin(&neigh->ha_lock);
 			err = dev_hard_header(skb, dev, ntohs(skb->protocol),
@@ -1655,6 +1669,10 @@ int neigh_connected_output(struct neighbour *neigh, struct sk_buff *skb)
 	int err;
 
 	do {
+		if (unlikely(!neigh_network_offset_valid(skb))) {
+			err = -EINVAL;
+			break;
+		}
 		__skb_pull(skb, skb_network_offset(skb));
 		seq = read_seqbegin(&neigh->ha_lock);
 		err = dev_hard_header(skb, dev, ntohs(skb->protocol),

base-commit: a970e67a3d506df5cde346100bfa6a81ff32ca72
-- 
2.56.1

