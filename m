Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917399;
	b=FuJqvmtNCiUCbqCMFXm2pcy6q//yhTeICpUOM8XbVW1RHAWjMDD7SdMWT72VFGuae67H
	 5kzID50YqNgGsOPAJkM/EHXSzD/nKvppZxPwITNU57AdKGYIMkZG9u0z6KNytpIb9pEbG
	 8qEhAZPdDL9mUdcDqalqoloOpo6obkUwYWjphq20CAlIm2MPKVnF4apVQJh6HcmqWht5G
	 SQ1VdxyRVPfY7uPRRTXIAg/8IUlhXbi4IcVzaMrQzt+kfvGZYCvp40RUYU4KmrFaUbWo1
	 oMnCZ2i7UbHgJ9dDB0o979rI8/iLgWWNnSgAVM8yqiIxLtEOx3xkFI3eiTEkNVvFUqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917399;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=h8lvnSz6i8H8DVBxhbsiUp5dPxV4hVSz1G2oR7csOKc=;
	b=0fl4DxYBa4C3mV9mG4MHQ9H/LD99ukA9/wvIQzi4SDeSKa2gnQfeoJlCwguS3hkvvBkR
	 ySIUZMdLEVav2DLKOKlwTPJc4o+SNbhky2goY20NXwUYdjt8XQXxihTARmri2CJ87uak0
	 XPywr+KkZRCj3BN6UYRQefs6ey8YKRN5NazYri+wLMEukVmIt849M37YqnwKjn01L4leV
	 FTFoO6X0ckm28cWzmMra53uzVIXKHYDklXarhBO3Oiwlav4bJsUWHeuqDli6E7rn09QGo
	 o+E69XLnGCVHAnWtZn8NGhBf1ziO5Fm3l+lgn7haNW1VGjLjRCtFgs/4NbXznkl3FuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YVo4MK8b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B5F1606A325
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:43:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YVo4MK8b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 841671F00A04;
	Thu, 10 Dec 2026 15:43:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796917399;
	bh=h8lvnSz6i8H8DVBxhbsiUp5dPxV4hVSz1G2oR7csOKc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YVo4MK8b3MI7sH3Z7B400UiirE4mwmZ+2Eq4UpM5h9HafbQdIBA6tkBTOpIagWo8j
	 vnpRv8YfUGd/4uQCnkcwUVYRMZZCfcDFp78BnP8HkGlhJNGGCzuxTTu6WqWH4ZcZYk
	 pQ/bJocGvVjfj+qq0G4fG1g+7Ry4QfNSBpqFtmYdtAfTM6MxcReKjl5ILTiwboHdoP
	 ylxVeP1Fa5Ec0JSkEp23GMDzoq4XIUlVrojFAcpSZdI+UCQ3hkKkUTeuDyeGGUpFuo
	 w7ixYVE1rdGvxBMWr0QWAYAY/z4QNiCd36qldyaq6e2gSxFdJXHYHzh/CWNtoka8hp
	 2/Yg3k7t1wsDQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sewook Seo <sewookseo@google.com>,
	=?UTF-8?q?Maciej=20=C5=BBenczykowski?= <maze@google.com>,
	Lorenzo Colitti <lorenzo@google.com>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 2/2] xfrm: check inner family via skb_dst for small_ipv6 DF clearing
Date: Thu, 10 Dec 2026 10:43:16 -0500
Message-ID: <20261210154251.3496652-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210154251.3496652-1-sashal@kernel.org>
References: <2026121016-wafer-halved-b965@gregkh>
 <20261210154251.3496652-1-sashal@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Sewook Seo <sewookseo@google.com>

[ Upstream commit fdec80191ba24cfa4f6f374156efa2dab3828bc1 ]

Commit 6821ad877034 ("xfrm: do not set IPv4 DF flag when encapsulating
IPv6 frames <= 1280 bytes.") intended to clear the outer IPv4 DF bit in
xfrm4_tunnel_encap_add() when encapsulating inner IPv6 frames of at most
IPV6_MIN_MTU (1280) bytes, by checking skb->protocol == htons(ETH_P_IPV6).

However, its caller xfrm4_prepare_output() overwrites skb->protocol with
htons(ETH_P_IP) before invoking xfrm4_tunnel_encap_add(), since
commit 0c620e97b349 ("xfrm: remove output indirection from xfrm_mode").
As a result, small_ipv6 always evaluates to false, leaving IP_DF set on
outer IPv4 tunnel packets even when encapsulating <= 1280-byte IPv6
frames.

This issue was observed on devices in production use over IPv6-in-IPv4
ESP-in-UDP tunnels where an intermediate IPv4 link has an MTU smaller
than the encapsulated packet size (e.g. < 1362 bytes) and ICMPv4
Fragmentation Needed errors are either filtered or not actionable below
IPV6_MIN_MTU, causing encapsulated <= 1280-byte IPv6 packets to be
dropped instead of fragmented by the outer IPv4 router.

At the time xfrm4_tunnel_encap_add() runs, skb_dst(skb) has not been
popped yet and still represents the inner packet destination entry, as
already used a few lines below to set top_iph->protocol via
xfrm_af2proto(skb_dst(skb)->ops->family), while skb->len still holds the
unencapsulated inner packet length. Check dst->ops->family == AF_INET6
instead of skb->protocol so small_ipv6 works as intended.

Tested on User-Mode Linux (ARCH=um) with a four-namespace IPv6-over-IPv4
XFRM ESP tunnel reproducer across a 1300-byte MTU router link with ICMPv4
Fragmentation Needed filtered (verifying 1280-byte inner IPv6 frames fail
before the fix and pass via outer IPv4 fragmentation with the fix, while
larger frames still preserve outer IP_DF), and verified all tests pass in
tools/testing/selftests/net/xfrm_state.sh.

Fixes: 6821ad877034 ("xfrm: do not set IPv4 DF flag when encapsulating IPv6 frames <= 1280 bytes.")
Cc: stable@vger.kernel.org
Cc: Maciej Żenczykowski <maze@google.com>
Cc: Lorenzo Colitti <lorenzo@google.com>
Assisted-by: LLM
Signed-off-by: Sewook Seo <sewookseo@google.com>
Signed-off-by: Steffen Klassert <steffen.klassert@secunet.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/xfrm/xfrm_output.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
index 3353205c61e46..6d86a54d8cce1 100644
--- a/net/xfrm/xfrm_output.c
+++ b/net/xfrm/xfrm_output.c
@@ -277,11 +277,14 @@ static int xfrm4_beet_encap_add(struct xfrm_state *x, struct sk_buff *skb)
  */
 static int xfrm4_tunnel_encap_add(struct xfrm_state *x, struct sk_buff *skb)
 {
-	bool small_ipv6 = (skb->protocol == htons(ETH_P_IPV6)) && (skb->len <= IPV6_MIN_MTU);
 	struct dst_entry *dst = skb_dst(skb);
 	struct iphdr *top_iph;
+	bool small_ipv6;
 	int flags;
 
+	small_ipv6 = (dst->ops->family == AF_INET6) &&
+		     (skb->len <= IPV6_MIN_MTU);
+
 	if (!skb->inner_protocol) {
 		skb_set_inner_network_header(skb, skb_network_offset(skb));
 		skb_set_inner_transport_header(skb, skb_transport_offset(skb));
-- 
2.53.0

