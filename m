Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099548;
	b=rOuTGHVWDI+Hspi8ldTaCJxm17mR8oyf2LZqgNYKsSCY+bTjDj+tfDtCvBo6w1c27XBQ
	 EgWbKucmuOu93FMumWxXFMcbPZG+vASv8conBpEyObNWtHUY5sw0iMyhKMz3R6pfrIkZw
	 7u6O54+YlVYnhDh6ekbs74/Q94XQsDBHROZ5w8KummLi0X+k6KucgMdvCbAQgrqnccU0C
	 HQueG4WKv+Q01HLGf1ToKF3UXZXI0IfR5sAOplVyQX+8NrxowglhVN6Pe4vHAK3dCWMaP
	 z37nt65x9KFYQXDnznaodEOoBZGPCj1XvJveGTN72rFOm855IvDQtSkORVFmD69YTBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=QLpFvAEsrKIZwuPh19ebZMtZTAztcrRu8g8PaQm+3rY=;
	b=voxq4BJKryuAr+62yIy7WVX/wUjKl9w33mxH5WTMiXCgyaLthk6BNT20GvpXLw0ihpXz
	 xukleGsW+5Xs1isywEKwvfz7WbvzSo7U2rYFAXTg7t86jHz4B/oYliqEu2K69nROPHfA5
	 fV3Lfdbgmo2x+hoqvLPtyHh81QBnwZxkyDlxdTBTlBcFcPYD/TD7KWgvpv1+K1N+S6uu+
	 8eDu/KBlpnBu8bQD8eKhKQEFD9YziM64xkXbw0flQhTYNjsvnR6UD5h399avh3p2R+ZJw
	 5CBLeYXK/VJaRrnvl1tGTPgXJlCEMioqmU7t2bBbND+YJ1nWKLlg4a3ftlue2WhF28g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uaO+fjWT;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFC27606A31A
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 18:19:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFC27606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uaO+fjWT
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8dfd7870927so1209898b3a.1
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 10:19:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797099547; x=1797704347; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QLpFvAEsrKIZwuPh19ebZMtZTAztcrRu8g8PaQm+3rY=;
        b=uaO+fjWTxXMRbVaj65hasSUfvziiFqEJPtu7J+u5Tca4CFBFqbikJI3vbHSprVaO/F
         p5+ew75MBI+ny53z1BtavK0PyQgO+xDieUXsCKb+wp8+Q82F7p+t/Z/Xd4wWVyv0M4YV
         1haedOmCjHm7gs05wxUimMAaNVkZ6iFFN2eu6kiy91XuWi6O/I9uotkNSvu1qsxTmF0S
         7NaiuZCh94+io4ZQ/vn8CjcyeSH0gI9J/mRH/VI4Ygir1gQLzx4vgWgtZ9bR0DAi51V2
         SaPTsOaMdsdzo2HgYMpakga8SM/GH5X4kTo/v6BdZovEAhQLHMARc8mqXq64GvzijSGJ
         EHvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797099547; x=1797704347;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QLpFvAEsrKIZwuPh19ebZMtZTAztcrRu8g8PaQm+3rY=;
        b=jIeSNERRocH8+gGFdOINMRanOZMRJEWEIoW+LoPgAj/gDCqKPCIa71npgQu/w0tG+Y
         tPrIIeucK0AW2XS4pORGtGiqOi0BUQWLBuXm+XbbcpP/83fT9JI1/yfoKYLkgcPEq6J8
         IiFt+NTTKQBDyKh0+giJfqHgZxBhjPWVeu2Jn+P3gtL6dyA9M0rkgcTlepG1lLKU8H2m
         kHyM2z3Hcz1BETS6bh1YRqY3o4h4KU8FbQsND27oWF+Dm0gjEx8APG2EweS7/i7I2xMU
         EsCKAEgB0o0qdGVR11qZcb+7q2tYFVkC7ky1oZf8+pypSn22ZMi7CSV7LY/tNPG2bm3z
         jHMw==
X-Gm-Message-State: AB4q+uGX00ntX3P/8T85fxkFcF9jYJziaIqopcAPmccNX+yjYv4KNm8/
	YplfQ53JmvCScJXYVn0NZFSYqOWPZq3zMlQNwH67z7p1UNo8gbjvQJZMCyeZ6g5a
X-Gm-Gg: AZFdTZcIDa9LzNK6wq0bWkR0DahOnozUzTrw8PfIkG/rg2xNTt5YmNWo8FnBHNVfct+
	tXCeJKeZsAlN3TdiBoCmxMnb08FN2wOHq80HS8irBI+ekdT+3kvAXIxlKyZEh13mRv5CLoDCMNv
	Limw7yZvnvVbqFv/jZmsoryrnss7FijmZ5nY0AZ/EdBSwcZ8Y7DLd4bNs12dKb6xG5HL/VnAHtW
	ygWgZ+DMvFsG8+wDh7vMy8AMbjG4sQAnLCxFCWd3P4WoYOyFqZTHJt2c2L8546L6JZgHlhWYYVp
	G8gSbKsUqHW4rdtNOZd8ASlC2Af2hmjfWdlQiSWxwFNl+IECYOr0miwt9sh2t3uKfstyTuJrRUE
	NoXjPYoVkb4T0eMxRWXziDULS4wehF2VgiGhcUtaZV/l0nRMW9n8vcyJ2/8HCtPXVq5jea8Xals
	KpS7Gy5YBVEOGP1o5HkJ03UaZh2bCPLwwBWDIBadBzGb7VesgBnxwyQ0mGY8vDr/3eEfnoclBzt
	vSJSZIvZ5g7vN2dGhNsLxvKLsvQEAIFHuNqigFNmdcSZbMdoF3+tgX0s/DlaxnVqqROvwPeVaZk
	XZEk/FPcXyEoT42T0LEjhxeDl9T/Lq8g+uWS3WnHjlIJ8H3tYEHf23wuRxtqqZ1JQZECZM5cyzd
	AEQqoUDbh4X2EeqIYX1sDbJLUG9BqOJ/4N+Jr8iB3otizwvZqNi3fkO4=
X-Received: by 2002:a17:90a:dfc5:b0:3b0:ab34:afc8 with SMTP id 98e67ed59e1d1-3b8e05bf17fmr1743164a91.20.1797099547074;
        Sat, 12 Dec 2026 10:19:07 -0800 (PST)
Received: from localhost.itotolink.net ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf508c5dsm9310960a91.15.2026.12.12.10.19.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:19:05 -0800 (PST)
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
Subject: [PATCH 6.6.y] ipv6: fix potential UAF caused by ip6_forward_proxy_check()
Date: Sun, 13 Dec 2026 01:18:55 +0700
Message-ID: <20261212181855.59396-1-ihopenre@gmail.com>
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
index f00a4058030..ff8662fddea 100644
--- a/net/ipv6/ip6_output.c
+++ b/net/ipv6/ip6_output.c
@@ -457,6 +457,7 @@ static int ip6_forward_proxy_check(struct sk_buff *skb)
 		default:
 			break;
 		}
+		hdr = ipv6_hdr(skb);
 	}
 
 	/*
@@ -573,6 +574,8 @@ int ip6_forward(struct sk_buff *skb)
 	if (net->ipv6.devconf_all->proxy_ndp &&
 	    pneigh_lookup(&nd_tbl, net, &hdr->daddr, skb->dev, 0)) {
 		int proxied = ip6_forward_proxy_check(skb);
+
+		hdr = ipv6_hdr(skb);
 		if (proxied > 0) {
 			/* It's tempting to decrease the hop limit
 			 * here by 1, as we do at the end of the
-- 
2.53.0

