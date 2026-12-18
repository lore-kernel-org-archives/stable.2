Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576223;
	b=vV6HGngyxJbP4h+kzp74oAjaikd5i/AHPQYyZJOPha3azxRVexDlwXeedIAw9rKf2Bnx
	 3JLuMWHG1Jyav4MD2PXP8UNDfOmv5XeQuU1eijnfBnr+mZgPgTgJYuzkqANj7eFmVjrDw
	 zgDM4UmuajXcM/hFiSZfOmORdHl6aibbZ6dXr8gI1Y5Z+lasNnRhUpKSSGiegPu5jb2ea
	 gmd/Ifc3HucwIrPSNSt2v876y5CWGmQaOW5U2FLwNpHbpB0rFySb81R9dB/bqvBNFg6Ai
	 BTbm5TlJPZ5yXuaCRIW90CGGnnBPNR1bUvOosp1zm2bJLzslQh7gJndHdxy3ohjHEvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Be4JD9H7BxCCGizAkZXuj8vVDqYaGvqjKZ6fdeg8q0g=;
	b=L/MokVs0v8EXv05g9wEqjRDhQvJCNU19yLy8JkSlv+rwl3V2bodJ0OjJBUoVtFAeNZuJ
	 4gfedoav+++9WROKsJyhY1YpY1Ue20I59fRBFKV+zWgGDbXy2baqMQSBFC6fZw3bPxjhn
	 H2MZfMhShKOiJhCjE9RM/siQIdph+ZSrrp8dqGQLPMwKXfBy7OUQ8mbFYyyrKXUU6UDdw
	 9ykwCtxwELbfU6mtd5JDpis4/mjLNAc14SuCh1UUkZZq4yXYGUWTf4uzdt+WVAxmirY5Z
	 gTvReWkYVcgtOjbyoGScyDdOV7Fu21bzHt4l9Nx1jNEUFB/leVodtqWMD654GeCpk4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=ILJsi4Au;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B853606A32F
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 06:43:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B853606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=ILJsi4Au
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38431138772so1892596eec.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 22:43:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1797576222; x=1798181022; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Be4JD9H7BxCCGizAkZXuj8vVDqYaGvqjKZ6fdeg8q0g=;
        b=ILJsi4AuZrHLmiwt72LA9DxCu935zoNpqwq+mW+sChhDuU4jm5N+Kx3Ykd9BSKr5XY
         UuqraA9cchHenW88ENpiPgCLlsJlKTgpAauT7qTR+l4bub18F0YTKOaiYWGEVvRud1Jh
         oWSVXgX0fMP8A862JwIIdj6PuVid+HjCENaru3QR9+NkkNGHMOa2q3nHcFaBgkEtcFIV
         IVpowZKPPTfz86WetKvq6H0UwnEmPCXHcZwapvceNUkYnomklgSD9o2NQ95Z3PS5S/G3
         DuFgs/xCwxDzDYERXV6k4MaqQbK1J6pIAOBCiqXYaBp/kEdCSEe/cdAQh5WJfwiVUkOC
         o1mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576222; x=1798181022;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Be4JD9H7BxCCGizAkZXuj8vVDqYaGvqjKZ6fdeg8q0g=;
        b=L6+B7oKGJD/27T7L3RFp3NPTZiatAUWfp/nj51NHAyCpHZUqzS5jfXJjH5kekNziKT
         Dd12AP7GdAd2IlV9D8ElgIbSry+pddYcmH/J1VtNWFeTMN245+zCWeHrLwSlErYrKykl
         a+b4f64bmK4UYhRwOnz+7QJOw9ABF4uiJpglWrSXpJhrpoq1AFSdRTifeq6ApEMaKDKi
         ZQTus7MY00jSC1WH/io7vD6gQ/hTZHwW5ZFwe2GsE7pSv28wwomGO0+RiXW7+9t74yd9
         MxwONoyCc/XPc30SJzjqSSeOagMtS1uIWXq4VbXJ2DKbX3UefHNHBlsbnUpAHa3jgtdE
         7Y0Q==
X-Forwarded-Encrypted: i=1; AL+hErGNiTHCQxysbyUhT8IJ8akFs2NYq8mXvoMSsDziXAwjyFuV/fbGIOEjVr8DNv92IzCi4DgDeno=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvXbn/GfGsFS+0SqRj2TEkHteJOhxQ3daJ7D1Bg5JuexKygaiG
	jXbbNWWLL3LrCBCKULzzwY2JNXEbsDNfD9pKo9Vxypi6n0RD7ctHWa3bkF9P1rGV4w==
X-Gm-Gg: AZFdTZdD8siqU58fC6JI6QgzN4B9qj5E52xRDnKUeRtOtj1f1i2CY+LZ4CbnHsxA9Qs
	lYZqUwakFMoja9ATOckzqyGQz6E9vojbXlA7jKic4l/6RF8/Og9pe0C7xdO/7wGPgpfxPDh8HD1
	OJgNYdZRFZV3aE/ReQF79LZI4tRq1gUR7S+XH/9w/VEkRMoFGUdzlLx5I9egIyAXTuXQjeKfWxq
	8WCDBwpOlmPhHe9QpiF47ZdGGiVZzPz5eCTptI4DQXJvDhkmjUTdQtdrvPf4kUe0S2mpRWNoONY
	gBdhj1qVKd84nGjbBh/shsyOr+ttGVHyxKMqV6yofqySCm0T07xVA5IP4poVZVbKdihgjF3fCxe
	hYs9ANK8TOrEfMpjoi8aoYhrAOj6fv/d69z4yNZA0VTmm70iUpcuWeNl18glPVsbQ1TcCy67HZB
	0O7CPCkmMvADk7eIcTEjGChj330TgGc/BPfntJPYI2c8guE8+i54upNq5c/2jvwR0Sr0naLxJLp
	+vl9ftYPDeXnURP9Yiy0VcHUWO41zOWVppfJT19zTHX2AVoLjz43bWVTPC/FM8vRbVC28MrM31v
	D5jkPYZTSIKoQZqGwbXXrb5LWwlp4XPHz5Wl0R901G/DFKVk2UilZYgC6zC7fXN56CVP4xaBBm7
	g9g+zpbjvGPwB22RCqvlS8sNZVLN/PvJO
X-Received: by 2002:a05:7301:37c4:b0:387:312c:1d5f with SMTP id 5a478bee46e88-38a84dab495mr1417529eec.21.1797576222092;
        Thu, 17 Dec 2026 22:43:42 -0800 (PST)
Received: from p1.. (129-219-8-28.nat.asu.edu. [129.219.8.28])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a77fadeffsm7862022eec.29.2026.12.17.22.43.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:43:41 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: Aaron Conole <aconole@ovn.org>,
	Eelco Chaudron <echaudron@ovn.org>,
	Ilya Maximets <i.maximets@ovn.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	dev@openvswitch.org,
	linux-kernel@vger.kernel.org,
	co+8aaecb7730dc51f3@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	stable@vger.kernel.org
Subject: [PATCH net] net: openvswitch: use skb_set_transport_header_careful() in check_iphdr()
Date: Thu, 17 Dec 2026 23:43:38 -0700
Message-ID: <20261218064338.469489-1-xmei5@asu.edu>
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

check_iphdr() computes its checks in unsigned int, so it cannot see
skb_set_transport_header() truncate the 16-bit offset.
Commit b9b77e243003 ("net: openvswitch: use
skb_set_transport_header_careful() in parse_ipv6hdr()") converted the IPv6
call site; this is the IPv4 one.

OVS_PACKET_CMD_EXECUTE builds a linear skb big enough to push
skb->data - skb->head past U16_MAX, reached with a chain of
OVS_ACTION_ATTR_POP_NSH plus OVS_ACTION_ATTR_RECIRC. The truncated offset
points back into the skb's own headroom, and ovs_nat_update_key() reads
udp_hdr(skb) there without re-validating, so OVS_KEY_ATTR_UDP returns
uninitialised heap. The ovs genl ops are GENL_UNS_ADMIN_PERM, so an
unprivileged user in its own netns can do this:

    head[08..0f] = 0xffff888016d5bd00
    head[10..17] = 0xffff888016d5bd00
    head[18..1f] = 0xffff888022151b00
    head[20..27] = 0xffff88802219fa00
    head[28..2f] = 0xffff888022d48700

Use skb_set_transport_header_careful() and return -EPROTO, as
parse_ipv6hdr() does. key_extract_l3l4() clears key->ip and key->ipv4
before it inspects the error.

Cc: stable@vger.kernel.org
Fixes: 1a37e412a022 ("net: Use 16bits for *_headers fields of struct skbuff")
Reported-by: co+8aaecb7730dc51f3@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
 net/openvswitch/flow.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/openvswitch/flow.c b/net/openvswitch/flow.c
index 5fbeb0cca9dc..46c26a693b95 100644
--- a/net/openvswitch/flow.c
+++ b/net/openvswitch/flow.c
@@ -201,7 +201,9 @@ static int check_iphdr(struct sk_buff *skb)
 		     skb->len < nh_ofs + ip_len))
 		return -EINVAL;
 
-	skb_set_transport_header(skb, nh_ofs + ip_len);
+	if (unlikely(!skb_set_transport_header_careful(skb, nh_ofs + ip_len)))
+		return -EPROTO;
+
 	return 0;
 }
 
-- 
2.43.0

