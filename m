Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843719;
	b=PO/aSuoVO3P3ffhSVxPS/6IDteXUqYh1nLgNtE9BgzvsZHwJYQmZiLfG/bl8lSuHpPib
	 dmdxlZrZcRl5zaVdlGCBvGyvCsAm9rGgaZSjMiGkO7WWkVJInZKo8+Ah+aINpjdg0sQk2
	 Zqv4e+QSxtKka/ztILzXsHWJD3AuRN/7SQQ9xkvnDYkHjiRFaQLRUduM459/Bh8pfjaKC
	 n9YJfb0958X/BYR36akUcWKYGdeYvJw92rhvBmiaHbil2FJTyeEZEUIrQ8mLwGX+m/n4Y
	 uy66Uo2VridB+j+piO6LojRsY1UZV2uPvgRJtopnuzNVjbHR38V7RBbRcxSHCSvvdVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=xjEDAjmJSnhrBIVTPa2380WTu1sFdHt2pKGz8zbxgfU=;
	b=iiUKfpweYIIwxJRJxWJIzT4KdRf/gP435E8wkhjT73PbzhTFvSzvZ882Ph9sdrjpQ+U8
	 2tKOu0uQTzMOnnhoeIX6jijYPICL2M3Bg6b2mJ2oAwhDkjhslEv9+QfLZ4S86WrN6tq/I
	 GZRhkWEzCdxqMaGjRbRa/n/foPTZCWLzSuawM2QFA3jNtUe+cCwNEA4GWiUgg9L4Vijbo
	 Qyq74Ua9oHxz5OwdlEyo0bETRlyemDec3fnjT5gOsApmHXkHJhx/OzC8XfdD6ZDzNGYEO
	 DuSFoKiRBgDfELl8be9xxUTXvwkpWC41EIVGodEMdEcdt5KveZyuc8IWpR9VeWa7k8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jAtCkI5v;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 658F5606A334
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:01:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 658F5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jAtCkI5v
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8f22cb83019so1178164b3a.0
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 01:01:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797843718; x=1798448518; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
         :subject:from:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xjEDAjmJSnhrBIVTPa2380WTu1sFdHt2pKGz8zbxgfU=;
        b=jAtCkI5vP6N1ccIeMWy/m1iiND+r/CRXpBve7HVQsIc/yM3c4H14LskNYriP33sHSw
         8KpxMuszPIptMWeDK3emwc1yvpaBpkfJZklZWbT6dU3nzt93FLFmgXVdONLqcFyvNF1B
         uYzgq0jx/Pc9O/BvfV1ophjAtUE5hYG9M+JjsyZFiBm1aKnT+feCXp0mhHRTPMOvMj6v
         0vj76l9kkqnezJ+PKs9B4UGbVhVpLBOWYySqO3TBuUEVtMj8sXQPSxuVzKews9ojoaKU
         VwBg3gh+aQLSWR7WzfAHqIKNJ/IsubovVYrgbBlErTNwozF6z2n2h61hmV/369caLHYD
         Rwiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797843718; x=1798448518;
        h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
         :subject:from:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xjEDAjmJSnhrBIVTPa2380WTu1sFdHt2pKGz8zbxgfU=;
        b=PvAa5CevlxUT1SAOakJM2b60wRE4vng6ea+Sw+t3my8He+3CbWQcXaIQHz0yqjPLJl
         w3Nl8B2no+uc8rNdaNA8hpb0K7wIuMw7ORP6AhtbjlXavJeaLvkIUPE0vj1UuAUQLbIg
         AMoyTlh+b/0ClLW87M45Nn5183kxbIaAOkd5/RUT7TMzIcJKQn9zHYAheGHIQItuUBtN
         t2G75swm1Z9Xe25a1ZaZWEheIwUhdMexJfLJ8Z4w/oaF0QzK+3AcXmKv3lSA6FqLUqSh
         1YPAd6Uuc4sKZrb+6OJ1cr9/WfBKYhEAXNceYt/nIGKxoPyeWCS2gE24XyBq4qaoNZF1
         cJ4w==
X-Forwarded-Encrypted: i=1; AL+hErGXwlxYW04P3F5UUr5Mh0zQGP56d+83AUYrG1jg7thY7iJXz2xOKX+uFCTnhECMDnE7QSUqN04=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQydQsmDux0rEs2Fi/ssRTi3fdgBZ8rbKz9Ew+gSFLvPbnH13v
	VZj4kSA8IeuFOPVNiEtQO+Cn8yUCzrB1fh8RTWFggN0FWZs3vN4uny1Y
X-Gm-Gg: AZFdTZcgd6bz/eFmqt6Dd+hv+4FzbXWUkEFlMTFyOtDRr7vWNMI4YAH1ykoWjjAbF+C
	j/sDTjmaNWH0w96pioi8EXNBZ9cklkP22EmPhWU4FkLWamXKvFflztdB2qBk8rjZFsHcGl1tiH2
	pgni1jEPpBofd/ztB27cn1fvcSYT85Jf6FY5xAyjA93iFHot/W3j6kO2q2T6kVSBIzboOH3+dsV
	xPXILiWNOFCqA5UI4x6ibGtDPLAgPy5bwJP2bGNXa3yetMxZL6qmaTkWzCoXOoETWG48fJXvEaU
	XLOo/hdol6slzFjVG2rE7k+NdFnG9FDHMb9R9coyhTw74huf7Sc87Mt06EUJxQR8DS2iIGHK8Aw
	aZjBGYNt3GXanrSgR6j8GRB67ZJ/ZbZbhVFgjrmxk6y88+/95W9zDPesAYBWvCcf5xWkX1tFPjs
	7+1gvOcZqC0iEgaVClxWGMLHIiYmjqfVOe42AFsiMD/H4l313uTtzT+tsAuWzpbxSQGEd5MAhR2
	CPe7csgdDCuVfFU5kGoKAqg6AlI+ZuB03/do45jFrC88339wi2rzSQMhoomD9JEyuIi4K8NFOCd
	gkfgMUiVczORa9H7MX3eLxDoyimVYIxO6vtT2CSSIrUG4d5Lwjk=
X-Received: by 2002:a05:6a00:2188:b0:8e0:8606:43d7 with SMTP id d2e1a72fcca58-8f2460df2b4mr4271114b3a.35.1797843717497;
        Mon, 21 Dec 2026 01:01:57 -0800 (PST)
Received: from [198.18.0.1] ([2407:cdc0:8001:0:185:220:239:110])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623bcfasm4959459b3a.18.2026.12.21.01.01.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:01:57 -0800 (PST)
Message-ID: <f2e3ecd4-9b66-40e1-8461-183371539804@gmail.com>
Date: Mon, 21 Dec 2026 18:01:50 +0900
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Wentao Luo <luowentao077@gmail.com>
Subject: [PATCH net v3 4/4] vxlan: vnifilter: reject IPv6 multicast groups
 without IPv6 support
To: netdev@vger.kernel.org, Jiri Benc <jbenc@redhat.com>,
 Fernando Fernandez Mancera <fmancera@suse.de>
Cc: Wen Gu <guwen@linux.alibaba.com>, Dust Li <dust.li@linux.alibaba.com>,
 Hangbin Liu <hangbin.liu@linux.dev>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Kuniyuki Iwashima
 <kuniyu@google.com>, Ido Schimmel <idosch@nvidia.com>,
 Nikolay Aleksandrov <razor@blackwall.org>, Roopa Prabhu <roopa@nvidia.com>,
 Andy Roulin <aroulin@nvidia.com>, Petr Machata <petrm@nvidia.com>,
 Antonio Quartulli <antonio@openvpn.net>, Edward Cree
 <ecree.xilinx@gmail.com>, stable@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <7818c9ae-07d8-4156-b2d1-98e220c3b11c@gmail.com>
In-Reply-To: <7818c9ae-07d8-4156-b2d1-98e220c3b11c@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Adding or updating a VNI with an IPv6 multicast group on an up external
vnifilter device without IPv6 support currently fails only inside
vxlan_igmp_join(), after vxlan_vni_add() and vxlan_vni_update_group()
have already installed the VNI node, updated the default FDB entry and
vninode->remote_ip, dropped any previous group, and emitted
RTM_NEWTUNNEL.

Reject IPv6 multicast groups upfront on RTM_NEWTUNNEL in
vxlan_process_vni_filter() with -EAFNOSUPPORT when IPv6 is disabled or
an up device has no vn6_sock, matching vxlan_config_validate().

Fixes: f9c4bb0b245c ("vxlan: vni filtering support on collect metadata device")
Cc: stable@vger.kernel.org
Signed-off-by: Wentao Luo <luowentao077@gmail.com>
---
 drivers/net/vxlan/vxlan_vnifilter.c | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/drivers/net/vxlan/vxlan_vnifilter.c b/drivers/net/vxlan/vxlan_vnifilter.c
index 7414947a641d..98d3e8a2ab69 100644
--- a/drivers/net/vxlan/vxlan_vnifilter.c
+++ b/drivers/net/vxlan/vxlan_vnifilter.c
@@ -10,6 +10,7 @@
 #include <linux/slab.h>
 #include <linux/etherdevice.h>
 #include <linux/rhashtable.h>
+#include <linux/ipv6.h>
 #include <net/rtnetlink.h>
 #include <net/net_namespace.h>
 #include <net/sock.h>
@@ -988,11 +989,23 @@ static int vxlan_process_vni_filter(struct vxlan_dev *vxlan,
 	}

 	cfg = rtnl_dereference(vxlan->cfg);
-	if (vxlan_addr_multicast(&group) && !cfg->remote_ifindex) {
-		NL_SET_ERR_MSG(extack,
-			       "Local interface required for multicast remote group");
-
-		return -EINVAL;
+	if (vxlan_addr_multicast(&group)) {
+		if (!cfg->remote_ifindex) {
+			NL_SET_ERR_MSG(extack,
+				       "Local interface required for multicast remote group");
+			return -EINVAL;
+		}
+#if IS_ENABLED(CONFIG_IPV6)
+		if (cmd == RTM_NEWTUNNEL && group.sa.sa_family == AF_INET6 &&
+		    (!ipv6_mod_enabled() ||
+		     ((vxlan->dev->flags & IFF_UP) &&
+		      !rtnl_dereference(vxlan->vn6_sock)))) {
+			NL_SET_ERR_MSG_ATTR(extack,
+					    vattrs[VXLAN_VNIFILTER_ENTRY_GROUP6],
+					    "IPv6 multicast group requires IPv6 support");
+			return -EAFNOSUPPORT;
+		}
+#endif
 	}

 	err = vxlan_vni_add_del(vxlan, vni_start, vni_end, &group, cmd,
