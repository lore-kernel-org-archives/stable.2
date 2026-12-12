Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099583;
	b=IFEdmMLznTV75+KwUVmSeo2TAPGtPiExICnS+7p0cDIliq++ZoenUcdQSuFxnysC1qCm
	 3kvqdY0E/3Lnm9JJisTdJYROAzDrzCY8AzeVV7M35Eewc4XK+yMCOWPHuQWsh1fVjcL+g
	 zvJFopiq89PI/KCnGRW4C0YkbvZFy/7ionfqcCeGqN3hZMc8I7GRZw35CNmXvyK3DBYcH
	 OzIYz3Wm8q/NJ50E1K9gBS/c5W5aBufozMPTc53wq36+q9I5rT+D/R6rhcCoGWSUrc5mT
	 E2NT9edYO2jVs2tFr2aDD9xPJAG0HXcBiH3z3unPhoynI/+0skM8JyllKJTQGUh7KNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=6LwtjLwOLOdOeLrosCFp/Spbp8NCHIihpbIgizTV2e0=;
	b=VYIgEVFhYwwQDKsHphPgV4lwSBMMzXOkZ4NJBaG01OOwn7C/kohyQfupkg/fb/aFr6sN
	 oBKtKNIXlsGdb0YcTDXizWt0BbtEgUg/Ya/qCKI8EbP9oG9dgndgMnHTS98kNa1ZjlKtK
	 a9yDTtG7RdpRcC/1AlBCgScHmDwsRTG1zp482+R1tQ2PVOihrLlmJwISKII/dJGCvvs1P
	 fXRCq4XnrXfOp/vD5bP8SqXggUOjDJHSsrOn+PfIdMj+3pDsCB6QWv5znnWCZCseX2P6A
	 7JqduD7lO53KnzLVLOudmLSJGTUgJLkvtMpsn/sxX+TTXq412BI5d1crXMycO2XcZ0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MWXSyYTT;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FCBD606A31D
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 18:19:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FCBD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MWXSyYTT
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f03eeda984so11228385ad.2
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 10:19:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797099582; x=1797704382; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6LwtjLwOLOdOeLrosCFp/Spbp8NCHIihpbIgizTV2e0=;
        b=MWXSyYTTKxQu64xdy0hbvCevgQfnoS8cUq0sO3im8szm4oU9ijQ+bJaW1rhAo1L6In
         GsJM4bcxfhPk5YOFG7W2gDeljG8tOmzL35MzLh/RzuK4Cqg0txu6B9y1cOPDCLW1Ss4h
         7W97+eWVVVWoLEzhVSBGKHNxTkhc0D3lOB9ocUQnFN8FtMnL40Bvu2yBxmLC4ZHj9KWf
         hZNSjR2XfKIW0x0lbwYej1xoSQtCSd/tOBzEQyBoTm+j9xQ/QDubFvCBptM8tsGuxd3w
         htVqKGFCNFa6gxKRpt5OzbDz/M+pE9bmz8zxMWx8FKGGGdUZoN/KIhHGzRH5g7i9RulT
         BFTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797099582; x=1797704382;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6LwtjLwOLOdOeLrosCFp/Spbp8NCHIihpbIgizTV2e0=;
        b=RqmlQeLx2PiBfH6v852dZVXAMEKh21yV3GVcJox9mzSA5z/cKa9/E5ACJxt3SzSSo9
         Yaal3LEVPNF5FraGlyaY6rgo5yvIZAAOZoJuRxW+wk+WMv6mrA96itXYQNxab4OmRm/k
         M3SOUmwF00kCeICUkUI+xoeeSAACcy70QEzt1ftyZv8Sfo6t7IvlaXmlZMDndWy7vo20
         GSd2GNGVpALA1yu6V0e7R7gOIJMeQFXkqloX/tyjGM35TQ/dAbLvI/2B7ltW14/0dutO
         jLvKbjP4Fr6TLRtOMxHas7Y+Mw3AH4KO7USjJ5GmnegeSeoBYUyIItRrU1tpZG47w0td
         f8Sg==
X-Gm-Message-State: AB4q+uG5htY/FS2xSpYRjUSKsoUR46gg5CXjHxFpyJWtZWzlOEnCjGNe
	r/AaD14+UoB0Gzz6/qpCNGqKsUeQuVI78WKuHwqQvYW4vLA93tR2iqwKaGE1kAq8
X-Gm-Gg: AZFdTZdGVw42KHeQ4yi7ZFABf9LTCgnygx7MKhmZlXe0GyTMHfCcnhJQZ7yJroxRloH
	YIRMkXRMxGMp50azkc6i+ehHzGHNIhMR7pzwzS7PbNyyirdJJd67xTZIlqtEc+kaXyKyfFlADxK
	rAiFNLSUu9cytgkzYZSFEv4jvfj1jWDnPTEcM0s5/bhEa9JVfyC5Cl5zoOR53lKiKfjtojxFouW
	08Wns8BR03GTLuvzKSk4f2HDgXkjubMc2PXj5kgynnKSQZ1anrGK0ocHIgJJDWeO08sfMssDaXS
	qpa+4/msibuH2MyHpxuRdcUpjbZGPGl01wxUkK0yERt+RyUWTW9S8aRe9QK2jXbSQme5nIhDW/M
	sPTFKYKnkywXpv23GD/XG7GWfeeq0N7E4rKfkr4/e0Z/1YeZMmULhp+dDqfBgWU9MD6PYKgElzK
	SDhhoDWgFCOfhJzXy2O7gvgnhpNJ9rX1K0tOoQcFhaKb3wHqKJOfVRDouI5HR9/9pgVNMtDwUoT
	WU+37ymG8gkQu69jC3RKpSCM42+9cYTA+hybKHxbApf5Lzb0GyJcqq8BW63N7qooMpYBfDd60XR
	i5zL8yeQAlZlxKaRmICQqXtoKey752dtpgP7CN7kcE4jbQvY+Z7vcw/0naSSJgE7DklgUF+AJmF
	oqFE8/KB/bo7I8LYFpoJViIslaneAvdkhwKF0EGt+Ku2KOkqFh7QGc3k=
X-Received: by 2002:a17:902:dace:b0:2e9:5714:6087 with SMTP id d9443c01a7336-2f4a91f1e82mr13474055ad.5.1797099581832;
        Sat, 12 Dec 2026 10:19:41 -0800 (PST)
Received: from localhost.itotolink.net ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307863fsm6490155ad.18.2026.12.12.10.19.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:19:40 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: stable@vger.kernel.org
Cc: davem@davemloft.net,
	dsahern@kernel.org,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	netdev@vger.kernel.org,
	Damiano Melotti <melotti@google.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Lee Seong Hyeon <ihopenre@gmail.com>
Subject: [PATCH 6.18.y] ipv6: fix potential UAF caused by ip6_forward_proxy_check()
Date: Sun, 13 Dec 2026 01:19:23 +0700
Message-ID: <20261212181923.59445-1-ihopenre@gmail.com>
X-Mailer: git-send-email 2.53.0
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

From: Eric Dumazet <edumazet@google.com>

commit 7aaa8f5e45a92678256c1e17f1fa2c2f45c61dd1 upstream.

ip6_forward_proxy_check() calls pskb_may_pull() which might re-allocate
skb->head.

Reload ipv6_hdr() after the pskb_may_pull() call to avoid using
the freed memory.

Fixes: e21e0b5f19ac ("[IPV6] NDISC: Handle NDP messages to proxied addresses.")
Reported-by: Damiano Melotti <melotti@google.com>
Signed-off-by: Eric Dumazet <edumazet@google.com>
Reviewed-by: David Ahern <dsahern@kernel.org>
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Link: https://patch.msgid.link/20260505130056.2927197-1-edumazet@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---

Notes:
    Build-tested only: make W=1 net/ipv6/ip6_output.o (x86_64 defconfig + MAC80211/IPV6=y), no warnings. Not runtime tested; no reproducer was run.

 net/ipv6/ip6_output.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/ipv6/ip6_output.c b/net/ipv6/ip6_output.c
index 9abbf9129e1..35577f5ddc7 100644
--- a/net/ipv6/ip6_output.c
+++ b/net/ipv6/ip6_output.c
@@ -463,6 +463,7 @@ static int ip6_forward_proxy_check(struct sk_buff *skb)
 		default:
 			break;
 		}
+		hdr = ipv6_hdr(skb);
 	}
 
 	/*
@@ -577,6 +578,8 @@ int ip6_forward(struct sk_buff *skb)
 	if (READ_ONCE(net->ipv6.devconf_all->proxy_ndp) &&
 	    pneigh_lookup(&nd_tbl, net, &hdr->daddr, skb->dev)) {
 		int proxied = ip6_forward_proxy_check(skb);
+
+		hdr = ipv6_hdr(skb);
 		if (proxied > 0) {
 			/* It's tempting to decrease the hop limit
 			 * here by 1, as we do at the end of the
-- 
2.53.0

