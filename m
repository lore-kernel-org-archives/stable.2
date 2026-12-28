Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462559;
	b=K+m5ArIZosm5/0M623GTnKceNtq2X1yzXVLCOdOo2wWRIdPknIFTu5TuJukBARh9C3Un
	 P0LyEKZ55LwdPAERl+JSVoo8W2LyNwzlSpoqtPn/Da/7J1Q2geSE9OgX3v+EeAtmAmShj
	 IO0xwteN4S8g70hQC9jgJmQ464YYmMRBL1Eu3UqnpAUnG/FVSIWAnyjEMp4whGJxmiCbJ
	 72VM3fAZa3+s1egrBxe5OZrRO30M4T8s3wC+Zqq0sloM3tU6bYRlhiXxOp2SlhnSRfxZT
	 muYtQBBmGQjHVMZVtpL1EyL56FVdR0Un+at9f4Xk10b8zu42+iiwU9cDCS6QFxR36/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=T/Mesl8BzlGIh1zMQRiOQnPbEKORzUnlW89PCqLil3A=;
	b=YNjkhSwy+WFDU6fzGEjmjHCbGXAvXx6lwdUGQ1sfeRDaaPASxNaDcTaIgumpTashMrPA
	 Lyk3GYD8gaQsKiVCk/331Un95HDKBHk1qtkfS/uA2VujjhAtVb/Xb7VkpeAtqmVCu4INp
	 Q2vBGyw6KgZIOV03Ca4RdVsNL00gL+vksZQwLGppy2cF3di1/yKz7+c/77Z8iB/hN6hGZ
	 OhFaUeXU18vyvq+yoPdv4oZ5vCX4cRKhdruTv7uK7HhNwN5OfqoTnW0+hR+EX8iLk9wTs
	 fIK6ao80regsCspwoQUw2qiBkJ6/EVq1O6RBQWRY29ZFL5E4XR1HCGRwEdEcUTpwKFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=STyQCN1d;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80EE6606A695
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 12:55:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80EE6606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=STyQCN1d
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8b2f59de176so3706377b3a.2
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 04:55:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798462559; x=1799067359; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=T/Mesl8BzlGIh1zMQRiOQnPbEKORzUnlW89PCqLil3A=;
        b=STyQCN1dYW1qYLz3q5VLiNcyPpely0zeVyP+pSbFtgAq7Ts/gZhrtGigwvBnAvnPJ4
         T4R9VRrngrlpTS0laztjsFsgncCs6tzSv/jHa+T7RQ5IH0qNscaFAYyrYQtNrMU9V3yF
         1cHwFh7aqiUyOPzMmFF1gHKMnlflYHVjxUwfYY2MitU5UlZRsyijn+a+5x1g4dIdpgsh
         rrplx2cO/b5HLpzTvdoQvMFfheM62x6VZHFdpV1/TFFRI6KzVx/qyVeTcPLwduRstM/s
         lnyBwzLQRrGFtAI1wUseW0Q6ltyTnfOey/T9Ksc6lopKvauEcdn7/TGNN9SkiGiiNz3j
         ucOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798462559; x=1799067359;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T/Mesl8BzlGIh1zMQRiOQnPbEKORzUnlW89PCqLil3A=;
        b=QN63ndzdOB61aTm1A+2p0RMOSQmz5NKSuuUllU378Ob5kSDHU3P8M9su4DpkdeQym/
         GMRbgoKM6GQECs4gd58WWKjDEJ4F3Z74EqnkqoT3A/uhpwXfnrdX9UKN7Iwcl3isBqOh
         ckLPOKSJhyAAuYb3/zE6N5eMIcyuauX542y2FwZRAMItTuoHZSxMLVaUVPQQ/aQoa1tM
         7FPfdxRvADHU12NKbPskZgEYLmCXyazG7SN/K3b4GO6SfBEO3yt3yOCy4ev0QFmh+rK1
         6Qclo3IPLUwiEmhNg9PlKaAIYVdrTZJuYuQlchHCCA24Y1Nrmem1xXF79hudxHhnpaDq
         FLAg==
X-Forwarded-Encrypted: i=1; AL+hErHg8prul26XITlUY8MpBjddezFauW5KcqOBxqZzLpGhwvLM0rtVzgdSm0YFjPXVAqa2NZPzrQE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOt6OhjW3SFAG/Pf8uKRjnU4IvqwTHMVQEliF8qjfX1Y9pN9og
	gUtqwF3y8qYFWcCaS6KL84eXvD080TITKdIUT1xo6LaNCYenNJ9cxiJc
X-Gm-Gg: AZFdTZetnOplHGNk3GqVPdlWtUW4QgB3cWXPWb42Xz2WUSNt34Nx7tckuwrhSZAb5WF
	GomRqyseNvv2QOSWa/P2UhZgeEd4kv/nrWpc1ksVSG2Cf4vwdqRUGdkYg0Wxn+ulM7y4YArSqdt
	qt2ouqln7Srmsh04JnOEybgS91mL0Mfum5CjmA/NETd7VRIt0jbrkK7FDae7Ze5PTyQ4Zianh9v
	dFptKFO18z7xiqK50Ky2yuTPk6niKwqL56pfUXYuTY/x0l4O5FrksUVOl3rieJV8NYM7cBhv72x
	qbfQA0xtaXgTLSdN/tqN74jann0KnRjVkcmDwoo0lMcBHxycAVh5V+bV4Bs8Ziyfzdk3PRaLuVH
	+fAJTBOyAasQZUq6Ya5mC+QMKEBRzHM0he9uG2zG5t4HEwUHxK0d/eweBSQlzbLZyazAkEKH/Yi
	9Jvdr1rpzKFyyn4q/r4zTrq6fcZ1W/Nv+8f0ZJr0M963OpD6UXE7EX7WtkCqmpu6G16GRp1Jw5w
	vDwc4oHqm7IMKMwkq4hfXg7LC9+r6OTdWpTxfhiBrKMMwJCNJwO5fMFFwKaN+D34n7hN5jklQSZ
	eW+TeLP+T9wdgAnUwXpErQQ7c1LKlTetoY0QhWzeceLSBRjKkeFGTvvOQcua0hwFQg==
X-Received: by 2002:a05:6a00:408e:b0:8f2:3ad8:43d8 with SMTP id d2e1a72fcca58-8f274e269f4mr15398383b3a.41.1798462558910;
        Mon, 28 Dec 2026 04:55:58 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cf3csm20353028b3a.39.2026.12.28.04.55.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:55:58 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] net/sched: act_ife: update the network header when encoding at ingress
Date: Mon, 28 Dec 2026 21:55:39 +0900
Message-ID: <20261228125539.1483-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

tcf_ife_encode() puts an outer Ethernet header and the IFE header in front
of the packet. At ingress, skb->data points to the IFE header afterwards,
but skb->protocol and the network header are still those of the original
packet. An IPv4 packet is then passed to ip_rcv() with an ip_hdr() that is
24 bytes or more behind skb->data.

pskb_may_pull() counts from skb->data, so the IP code can access more than
it has checked. With a nonlinear skb, ip_rcv_core() reads the end of the IP
header from struct skb_shared_info, and ip_options_compile() writes the
address for a record route option there. The user can choose the address,
and this makes it frag_list:

  Oops: general protection fault, probably for non-canonical address ...
  KASAN: probably user-memory-access in range [0x41414140-0x41414147]
  RIP: 0010:kfree_skb_list_reason+0xc0/0x700
   skb_release_data
   sk_skb_reason_drop
   icmp_rcv

Also, raw_rcv() calls skb_push() with a negative length, which panics. An
unprivileged user can do both in a user and network namespace.

Set the network header and the protocol to those of the new packet, as
tcf_ife_decode() does. act_mirred needs this as well: it compares the
network header with skb->data to see if it has to push the Ethernet header.
Until now, "ife encode" at ingress followed by a redirect to the egress of
another device sent packets without the outer Ethernet header.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64: the
reproducers run to the end without a warning, also on PREEMPT_RT, and pings
pass through "ife encode" at egress, at ingress of a bridge port, and at
ingress with a redirect, and "ife decode" at the receiver. The last of the
three did not work before.

Fixes: ef6980b6becb ("introduce IFE action")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
The reproducer is not posted here, I send it to the maintainers separately.
 net/sched/act_ife.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/net/sched/act_ife.c b/net/sched/act_ife.c
index e04c59291b3..7517e28a890 100644
--- a/net/sched/act_ife.c
+++ b/net/sched/act_ife.c
@@ -869,8 +869,12 @@ static int tcf_ife_encode(struct sk_buff *skb, const struct tc_action *a,
 		ether_addr_copy(oethh->h_dest, p->eth_dst);
 	oethh->h_proto = htons(p->eth_type);
 
-	if (skb_at_tc_ingress(skb))
+	if (skb_at_tc_ingress(skb)) {
 		skb_pull(skb, ETH_HLEN);
+		/* data is at the IFE header now, not at the old L3 header */
+		skb_reset_network_header(skb);
+		skb->protocol = oethh->h_proto;
+	}
 
 	return action;
 }
-- 
2.43.0

