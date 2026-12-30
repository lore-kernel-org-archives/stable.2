Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635118;
	b=LoIOjfYBanY67byJ3d4MLYNbUqMoZJFrwaA+0IGn86G4RGe2EG1asvaWiobIQszH0a6L
	 RQZgzQolxt3oTqMxwtDtnWpRJaNhN1jJLEmmE9+DKn721v4vpJwBqmrVyCy6ZFLvog8JW
	 YH6BSSxwDV2oXEQPYmYw54cTxJ5Nm4oMn7mk5RslZZ/b3mCYt6A0CV/w20JRTMiT87DG4
	 9D3uQZ1ii66IK6e3oLyuoGt+Oe01fSSyUO1zBntH8oj4bhztThkF24I2B6IVMwywnvMsX
	 vpxdaFw5jAE1Q5gjErxKorIFuEJUYU1E2FWA+5iXbgg3YtkMpUQ/UMtoomm3PskGM3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jpeycP+/dI90lcZnBSSWqg0AM7KdNiYfJq1mViQhX6M=;
	b=lVoh+tXWUuQh9ZavQxqkvKIq8rZ5gFmg+Unzn9sTUP/F8fm9rnGbmzfb369EEA9363rf
	 MUlQfyw9kP6vEEUOYC7uVOag7Cz52zehrVivJ/wF9GQHAvICDQqJ4yFqJyKWX8JFe2Ua9
	 5+LBiw8f373pmWP3TpiNjcoMu0IDlE4ERlZhIjlh0sO+QVokWDjGRhHiRFsZaG7t2y9Tb
	 bjyjBhmjZV7SLGlnB/eD+Qwwvx4Ut8hwXA22K63jXq9O+i4dF60+A+NMXhNPmCpl/JM9M
	 OM9P6FoyUzLdb3MVbnohVcGxQQtBUm3oVxjTQQl8lMyhbd8zIQ+19+/tNC2i7Pwwa7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kYn5q9BB;
	arc=none smtp.remote-ip=74.125.227.133
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBB57606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 12:51:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBB57606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kYn5q9BB
Received: by mail-pj2-f5.google.com with SMTP id 98e67ed59e1d1-3bcb3fd35bcso1426179a91.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 04:51:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798635117; x=1799239917; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jpeycP+/dI90lcZnBSSWqg0AM7KdNiYfJq1mViQhX6M=;
        b=kYn5q9BBIi9nUqQqasiE1WPKxvhaEUoq0K1c39Jc77krCmVRrSijhEKh1+jYwPGh31
         hV5Volx8cBqURA/j0oWj/ix9vwWMsb0c23klQbcalXhzbC3rWaPc7O3IPVv2MLMgtWru
         vl1RVRLglqLr86K/GCSgBGxFbee5k9rJNFngl7gIR6Bhe0AC4U3K0E/lQIWwHYH3wlYh
         PISDLpKCPnGce/5JoBT/G1ZlTiB8fVGFbYHGBk46pGsBRlX6nf2Id6kEt8HqYybdXCDv
         UIeK/xYBPPz3pwcX/U6RxOeFUl8uXeLOWNfHpwthh0Rut+0fyuqLlcfMx1DkmttWaxJi
         BjCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798635117; x=1799239917;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jpeycP+/dI90lcZnBSSWqg0AM7KdNiYfJq1mViQhX6M=;
        b=SG6pWe/b6VheWcaxOiC05d7CIancUksyZ6zyymjmsn4xvcz5k+Gj1nyUDxi6/OpC8o
         IrSKC2Ao/Ysz2yrUHI+zpb0pfkjw3wI/+aEtHYsPlfLbx2nwHSgwd1KWVIhOTdLzD4QS
         9SVZi4xvdKewnSMfu2lBqVJ136lX/GUMUSaAKZwFT7gcN9XVwMWQQywhTIeE24fBemLL
         ZY1Wd9iZJG4LqRxykIx+zbPKrKCb2sDcKQf5koIIM3xRZJg0+YpzT/f5s0r+6WDJacLL
         OMzxnrD5veEEjLSCHOeApOzlSDCzPweTVvELyXetOmQz9Q7shXw0JbIDSIy6POx5bbxr
         qxEA==
X-Forwarded-Encrypted: i=1; AL+hErH489BACdeplwi75hR80zCq/Ue/XqVXJrZ8fJZsCqtXQNpewzx9KfOgtg9svMA8Zn5OcrgkWno=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+FdK1gxvAA1W4M2lN87WEjBm6LaOXrTboW8ToCwe0d9G7l/v7
	QZBF85ACRn+ctone21sYYlxyNRdjuioojclEknp+bMJ61dDi7cMmTFmS
X-Gm-Gg: AZFdTZfdH2aurEvvyviJICLgWHx6Kl2doquDQC8WQQMYEjMF1sVKKSG2COogW9cI1Yd
	lDwEJe1HYhvUShqAaReKrW4C/wNMhgocuVXWA8IUVwEIbdJqAqv5ERq/3dsY6QCOtcLY9hEjvRm
	riFAi+PUQvdgwSmqc2cIAUwppLxXuDlC8daMHlz3emwSgYZcYqblzsTc1q7QTxo1BU2hUmduiuk
	eFu9yqApouxUI53+OWxkSFcWPdKwKNwn+DZH2nHgOd5dEx9RPN+0eCEI3AOxx2dlCPFrwtDxp4V
	hLXYPjTHVcG/xKXpgxaFuBjnCaukNTx1EHHef2D1S5FaqZvlonzcfkIt86NNvOvLzHykAU75pCS
	gjTlFcE5tYq3Dh6L6c8mgo3VQm16hLKlNbwO5WJUculx5xG4/28aMFcN5LylyaMJwcKnzR+e5DC
	2oHv3512H7IZT3y9HAnrjBQ2LSDouX6mdpRsaryKYFPFU7YhpcMJOE+g7SaG5oW2WhTPEjojym9
	uiE9jS64DiwZD+lFaW9e4hKOeulpwJKMFqepZxSVbnXKNSr8EqzUx0T/hGyrvfRg/r361qLnEQx
	vMT8kBk+8iWz6QMAjcWPTbxjkReoCKeZZoNzeRHhGT7O9euXBq9430oaQY4=
X-Received: by 2002:a17:90b:48:b0:3b9:be4b:9850 with SMTP id 98e67ed59e1d1-3bbbb43f497mr19569304a91.14.1798635117048;
        Wed, 30 Dec 2026 04:51:57 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm31603016a91.15.2026.12.30.04.51.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:51:56 -0800 (PST)
From: Haocheng Yu <l1za0.sec@gmail.com>
To: Aaron Conole <aconole@redhat.com>
Cc: Eelco Chaudron <echaudro@redhat.com>,
	Ilya Maximets <i.maximets@ovn.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	dev@openvswitch.org,
	linux-kernel@vger.kernel.org,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>
Subject: [PATCH v3] net: openvswitch: only use ND keys for zero ICMPv6 code
Date: Wed, 30 Dec 2026 20:51:44 +0800
Message-Id: <20261230125144.4078193-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

parse_icmpv6() initializes the neighbor discovery fields only for ICMPv6
Neighbor Solicitation and Advertisement messages with code zero.  The
netlink serializer and the flow match validator both test only the
message type.

Consequently, __ovs_nla_put_key() copies ipv6.nd for a nonzero-code NS/NA
message even though those fields were never initialized.  At the same
time, match_validate() requires OVS_KEY_ATTR_ND for such a key, allows an
ND mask even if the code is wildcarded, and excludes the overlapping
CT_ORIG_TUPLE_IPV6 mask, although conntrack fills that tuple for these
non-ND messages.

Use sw_flow_key_is_nd() in both the serializer and match_validate().
Only allow an ND mask when both the type and code are matched exactly.
This keeps ND key and mask handling consistent with key extraction and
conntrack, and restores round-tripping of keys and masks for NS/NA
messages with a nonzero code.

Also zero-initialize the packet key in ovs_vport_receive().  Otherwise
the uninitialized ipv6.nd/ct_orig union can still be consumed by a masked
lookup even when it is no longer serialized.

The issue was found by a static-analysis tool using LLM-based analysis
and was reproduced at runtime.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: 7c988176b6c1 ("net: openvswitch: fix overwriting ct original tuple for ICMPv6")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
v3:
- Use sw_flow_key_is_nd() in match_validate() as well.  Allow an ND mask
  only when both the type and the code are matched exactly.
- Zero-initialize the packet key in ovs_vport_receive() so uninitialized
  union bytes cannot be consumed by a masked lookup.
- Add runtime checks for flow installation, lookup and deletion, rejection
  of invalid ND keys and masks, and CT original tuple masks.

Testing:
Built with GCC on Linux 7.4.0-rc7 at base commit
9e74372f2d5d53703018ea93805f0f3315399193, with CONFIG_OPENVSWITCH=y,
CONFIG_INET6_AH disabled and CONFIG_INIT_STACK_NONE=y.

The earlier QEMU reproducer still shows the nonzero-code upcall without
OVS_KEY_ATTR_ND.  A second raw-netlink test exercises OVS_FLOW_CMD_NEW,
GET and DEL without a UFID.  It verifies that a type 135/code 1 flow can
be installed, looked up and deleted without ND; that a type 135/code 1
key with an ND attribute or an ND mask with a wildcarded code is rejected;
that a code 0 NS with ND still works; and that a nonzero-code key can use
a CT_ORIG_TUPLE_IPV6 mask.  All 12 checks passed in three fresh QEMU
boots with the v3 kernel.  The same test against v2 fails the nonzero-code
flow installation and CT original tuple cases, and still accepts an ND
mask with a wildcarded code.

No sanitizer build was used.  The zero-initialization fix was verified by
compiling the modified path and by code inspection; the runtime checks
above cover the observable key and mask validation behavior.

 net/openvswitch/flow_netlink.c | 11 +++++------
 net/openvswitch/vport.c        |  2 +-
 2 files changed, 6 insertions(+), 7 deletions(-)

diff --git a/net/openvswitch/flow_netlink.c b/net/openvswitch/flow_netlink.c
index de0053f70..d68d57b88 100644
--- a/net/openvswitch/flow_netlink.c
+++ b/net/openvswitch/flow_netlink.c
@@ -271,9 +271,7 @@ static bool match_validate(const struct sw_flow_match *match,
 				if (match->mask && (match->mask->key.ip.proto == 0xff))
 					mask_allowed |= 1 << OVS_KEY_ATTR_ICMPV6;
 
-				if (match->key->tp.src ==
-						htons(NDISC_NEIGHBOUR_SOLICITATION) ||
-				    match->key->tp.src == htons(NDISC_NEIGHBOUR_ADVERTISEMENT)) {
+				if (sw_flow_key_is_nd(match->key)) {
 					key_expected |= 1 << OVS_KEY_ATTR_ND;
 					/* Original direction conntrack tuple
 					 * uses the same space as the ND fields
@@ -281,7 +279,9 @@ static bool match_validate(const struct sw_flow_match *match,
 					 * at the same time.
 					 */
 					mask_allowed &= ~(1ULL << OVS_KEY_ATTR_CT_ORIG_TUPLE_IPV6);
-					if (match->mask && (match->mask->key.tp.src == htons(0xff)))
+					if (match->mask &&
+					    match->mask->key.tp.src == htons(0xff) &&
+					    match->mask->key.tp.dst == htons(0xff))
 						mask_allowed |= 1 << OVS_KEY_ATTR_ND;
 				}
 			}
@@ -2207,8 +2207,7 @@ static int __ovs_nla_put_key(const struct sw_flow_key *swkey,
 			icmpv6_key->icmpv6_type = ntohs(output->tp.src);
 			icmpv6_key->icmpv6_code = ntohs(output->tp.dst);
 
-			if (swkey->tp.src == htons(NDISC_NEIGHBOUR_SOLICITATION) ||
-			    swkey->tp.src == htons(NDISC_NEIGHBOUR_ADVERTISEMENT)) {
+			if (sw_flow_key_is_nd(swkey)) {
 				struct ovs_key_nd *nd_key;
 
 				nla = nla_reserve(skb, OVS_KEY_ATTR_ND, sizeof(*nd_key));
diff --git a/net/openvswitch/vport.c b/net/openvswitch/vport.c
index 083f7a8d9..a10944533 100644
--- a/net/openvswitch/vport.c
+++ b/net/openvswitch/vport.c
@@ -422,7 +422,7 @@ u32 ovs_vport_find_upcall_portid(const struct vport *vport,
 int ovs_vport_receive(struct vport *vport, struct sk_buff *skb,
 		      const struct ip_tunnel_info *tun_info)
 {
-	struct sw_flow_key key;
+	struct sw_flow_key key = {};
 	int error;
 
 	OVS_CB(skb)->input_vport = vport;

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.51.0
