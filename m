Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506551;
	b=SpV8HnwC1inZtewZDd97fDKXV77ABWQfZ8SBTUZhR1qRGBe33/KU5t5kWgRAoFf/97S8
	 mz/BhWmYakFdC7rVzQZj21E4H/1PGc607hf7f1yFa4I2amiV/ys07zQXPtrA0wolfQZ2q
	 ow4f5kCA8fJZQSwS9u4gSZXBDvuqcAEVkjxWHME83nYRyFJETyZQm89woWOcNhK4ynAEt
	 wzgxyRtImrXuQ0zjDzPfryEZN7vVDaJhjNn0QzbT6GGboVda+PCE0AxozdD2QFOKSgIT5
	 nA+yvSFCF864oEFhJeo5Bh03+YAl48GyqKjyhKBqtlUxs7tCWZGGi2Admj3qghYDj4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506551;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=CUn62US8ErW0qc3MVze5YGN+6hM7OtkIFT9rJrSTP8g=;
	b=IIYSfX6F/oHRGsflEeEay2oiguIfkGcK7iXXg1UuoyL/Di5UIvYXlP9QHrobfH7C6t1u
	 BajT/d8D1U5BadYo2YqjTy+W8ErAHLv8znS+R39suE7seXD3ubycEc3pxGbYxcbRvw6rP
	 GQMvLHw8xHWJG9bSfqNsqOFCtS6Q2uhGHM5ZC67Z127Q8/a7xz0PhwviyZB9iODbcXY3m
	 RYaTScwWgPNgzCQUX8ALzUBw5vGgm7MylAQfuab0enHq4xqU0i5JfQj3nEnVao/koplFB
	 BKwUGK/swmH4++764GzzjUkCfl8dzZDeb2ZzQ2Pm/CAakgh33oFiG1hO7X9hMI1sQzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jannau.net;
	spf=pass smtp.mailfrom=jannau.net;
	dkim=pass header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm3 header.b=dTokLTKx;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="2as/jOg1";
	arc=none smtp.remote-ip=103.168.172.152
Received: from fhigh-a1-smtp.messagingengine.com (fhigh-a1-smtp.messagingengine.com [103.168.172.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71F7B606A682
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 11:22:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71F7B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jannau.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jannau.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm3 header.b=dTokLTKx;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=2as/jOg1
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.phl.internal (Postfix) with ESMTP id BA76414001AE
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 06:22:30 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Thu, 17 Dec 2026 06:22:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jannau.net; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797506550;
	 x=1797592950; bh=CUn62US8ErW0qc3MVze5YGN+6hM7OtkIFT9rJrSTP8g=; b=
	dTokLTKxOWaZ4N+ducMSvJ0J/hmPpqzaXKBbmf6C+nopGvwRFkEa59Ph3Rp2g6kZ
	9oqthJjQOEgSmyxeFwikZIktaZS3jK6Lb8kDExXCTtmYztrpUAcgpNtCCL0kAAvk
	iY9ZJ8uhVXz5lFEbAvLg/HalR45HPU4/Yp5/yJAnJga13TVNtzPzk8CZ+KI6lAOj
	jxypJ8cwmyQTelVASQxQATh0HJcd+l9Re7PGtUpLvDXnb6dY9pAx73hg0uheeUf2
	8smskS+kj7zJ0zer/qRlL1jVXdMJ71nG91wxlj8pSRZwNXvOABCHdSPgewkPATIp
	U3P4ATTZ8+IqaGYYmox5PQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797506550; x=
	1797592950; bh=CUn62US8ErW0qc3MVze5YGN+6hM7OtkIFT9rJrSTP8g=; b=2
	as/jOg1LuGX4OR7JQVrNNRvYXhFlzczLnZxQNi5vCXGCrKIwOIqxrcB6jN2IqK3n
	4pm1dE2q3YRTYNpuxZRG87BEhC+tXcWeREWGJpWjmEwdGuBHro7C9XbEHN/DN0DY
	7tvIJQ09Tm+liUgtmFGstLWrXFN32HdcbE5+8XbCS0uXX13/BITojhGDnvPPAdjS
	D83W5RyIxwzlAWIA7ZK5XK5LFfdAeMr61QP1FIeSfwkxZek6Im+imES62TUXYoFD
	dxOMWB3GTuDwKTIeoClhjPQ/ERtbpZ3rZYXup65YFzPaZHRdW5Tsbn6eIVjXIcs8
	rBz7iGPql8NqB/eZ6NjoA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=jannau.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797506550; d=jannau.net;
	mf=PGpAamFubmF1Lm5ldD4=; rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Hadzkt06ELpNgukBsFgdKNoSVzS9NkasN+HQhjyJkGS7xG2
	n+eHkLQr3EA85TifBy9X4sX0sD/uYRpuAa/ORAQhgAbOpKK444eDD+Gfj1HhI7ZB
	cQtbA/NofakD0GtZVBVEjxYZ3Yy8x/O4HD8t7JN0NixIlFuEBN4TAYxx3XflehKa
	vSwKEliWekA7ncUzeOjBu9+9E3nTPpRZ/fJ/mej8gekQRcMLpy6dGqL/d97A4cId
	JnyzjU4DlMGFyoXrOXwh9Ur9hZl1jx/iptwBPmBYDrnMMlQTbWQnh7LRSE6Q9+Q+
	zthcya9nWIsgM9+RT6+hXZKh+AKi2a3aB4d1aug==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:pPFeZ15D04EwABdJHDfO1WUUR6dMhyuLWtdi+pzQptc=:D/cslPXmHDYvMtGUwjiSM2i1GhrbQnRpDw63GJXWQ7I=;
X-ME-Sender: <xms:9sUja37D0Cv1NzmWo7jetu_e69y1A4KvdwkTbm-UfZ26s8cUhqS__g>
    <xme:9sUjay7osIzZl_pEMLMKS4UX-0M6OJnZFtcS00BVTDGvm4fx3C86yZD0-On2H5e7x
    dt4ZwCeCkwLpU8yy0NarkFM76Kx5yNiJmpK0m2zVPh2esvBQtqyYFlA>
X-ME-Received: <xmr:9sUja5SYFFqlzZhcGdajNYHV0ZH5OxlSbwj2eu9ElyaV5vphpDBMWosMNFb9OK6QeY3w5YSAXxv1bPPHMW0yp_sP-TzrB1lbu6ww>
X-ME-Proxy-Cause: dmFkZTEatkRFYpZ/whWGfDeMys1tXqiWYzcyrTroztNn9uduVSZrE14aBp47VDaPpvotuK
    /o8yfQP1ZmGSV6EsEEDJh/57+Sf3a0L742NIct3hxPqnRi4IRnSwpQiuG/HyDZ1oRllTwh
    Qpq8y4aPwaQjI2/buHUzFg9cDnoU8mIi4KGjb8ufQIoBjOBYSYT5nffKNiCsQ0W6K3+m5n
    elsKf3s7oC0TDhi8SvHOUAoNMBDoCxDwK3kMfHBvDTXNDACx8O4YkhOzAsqHeAPVVusxl7
    /XQ9Nk1/qVk6j+9xL03AV38HvsgSU/lnx4tmBgFEj8G15AqO1yISsHbCukqwDRLihpKfch
    IF+xclAz0QXUGXW0kENC6R2LD4wBQn8l26IOffUOmcaNkamrdWvkzk4XACK5tLihwJqQLJ
    62OO6XEVUukKbKsy8gEW2x27NczZgbqzlIyk1UqpWMy3Paj5jB9SV9LsVagF/tp0/jYXUS
    nByIrSMJpXaZyacfOup5n7E53/XBRkU+Ayw+OecW/zdpbpwfa8W/nioaTd0PU8V6izIZUv
    LiEqpw5yUQGN7rNXL1ufZR09r3uaAy+gPwWKSt5/LosEEFvPvTHQALTww84WFXv03H5STn
    tTNkZze10b995jBmZHH0Uq0pAW/1X0uMQxjF5ZAgRIEGh9/RLnR9sjcs1O8g
X-ME-Proxy: <xmx:9sUja6__u57KzMXWCI_fBtjtbhw9BD7RDYhgM2sPHq4tjmu6LVpSHg>
    <xmx:9sUja6bZkX4kLbRh0tFGP4GXAFaa_JO4ncxz0UuxtMZwqPrkHqDbfw>
    <xmx:9sUja7pVJelnFfnkjqti3vXyStQ8X9KCwv0_spd8jqNQhYLvnFUkHQ>
    <xmx:9sUja-TfsBryFNrJmDe8gKtcgMCQ86AzPtAS-oNs6ak8XXvXbyA_IQ>
    <xmx:9sUja3sf4IzGgcPPSBBtS1BN_JvFRlesS4ia0kD_uNlfUQg_LZG-Ru0M>
Feedback-ID: i47b949f6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 17 Dec 2026 06:22:30 -0500 (EST)
From: Janne Grunau <j@jannau.net>
Date: Thu, 17 Dec 2026 12:22:22 +0100
Subject: [PATCH v6 1/3] net: atlantic: AQC113: Clamp L2 filter count to [1,
 38]
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-net-atlantic-aq113-apple-l2-filter-slots-v6-1-5bbdd0c695f1@jannau.net>
References: <20261217-net-atlantic-aq113-apple-l2-filter-slots-v6-0-5bbdd0c695f1@jannau.net>
In-Reply-To: <20261217-net-atlantic-aq113-apple-l2-filter-slots-v6-0-5bbdd0c695f1@jannau.net>
To: Sukhdeep Singh <sukhdeeps@marvell.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Janne Grunau <j@jannau.net>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1686; i=j@jannau.net;
 s=yk2025; h=from:subject:message-id;
 bh=D/cslPXmHDYvMtGUwjiSM2i1GhrbQnRpDw63GJXWQ7I=;
 b=owGbwMvMwCW2UNrmdq9+ahrjabUkhmzlo5/EpZ3dd5+yimW+83aHdZLQLYU4nfOThbRluH2Xz
 nmbwPugo5SFQYyLQVZMkSVJ+2UHw+oaxZjaB2Ewc1iZQIYwcHEKwEQSRBgZXov/k5haXvksu7CG
 cYrq51m16rt3zPyh9ktos1ulpyJvKSPD3vD3H+2Ced/dLv+/7EbzJhOL+qVC4vIehhYtG7esZTN
 gAAA=
X-Developer-Key: i=j@jannau.net; a=openpgp;
 fpr=8B336A6BE4E5695E89B8532B81E806F586338419

Clamp l2_filter_count to 1 to `HW_ATL2_MAC_MAX - l2_filters_base_index`.
One slot is required for the MAC address. The validation of the firmware
supplied l2_filters_base_index ensures that at least 1 slot is
avialable.
The upper bound ensures that only valid L2 filter slots are programmed.

Fixes: 6c1ca112a6e4 ("net: atlantic: fix AQC113 HW init: ART, L2 filter slot, MAC address")
Cc: stable@vger.kernel.org
Signed-off-by: Janne Grunau <j@jannau.net>
---
 drivers/net/ethernet/aquantia/atlantic/hw_atl2/hw_atl2_utils_fw.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/aquantia/atlantic/hw_atl2/hw_atl2_utils_fw.c b/drivers/net/ethernet/aquantia/atlantic/hw_atl2/hw_atl2_utils_fw.c
index dc9b2ef4640b..38e9dd0477ed 100644
--- a/drivers/net/ethernet/aquantia/atlantic/hw_atl2/hw_atl2_utils_fw.c
+++ b/drivers/net/ethernet/aquantia/atlantic/hw_atl2/hw_atl2_utils_fw.c
@@ -4,6 +4,7 @@
  */
 
 #include <linux/iopoll.h>
+#include <linux/minmax.h>
 
 #include "aq_hw.h"
 #include "aq_hw_utils.h"
@@ -628,7 +629,8 @@ int hw_atl2_utils_get_filter_caps(struct aq_hw_s *self)
 	priv->l2_filters_base_index = filter_caps.l2_filters_base_index;
 	if (priv->l2_filters_base_index >= HW_ATL2_MAC_MAX)
 		priv->l2_filters_base_index = HW_ATL2_MAC_UC;
-	priv->l2_filter_count = filter_caps.l2_filter_count;
+	priv->l2_filter_count = clamp(filter_caps.l2_filter_count, 1U,
+				      HW_ATL2_MAC_MAX - priv->l2_filters_base_index);
 	priv->etype_filter_base_index = filter_caps.ethertype_filter_base_index;
 	priv->etype_filter_count = filter_caps.ethertype_filter_count;
 	priv->etype_filter_tag_top =

-- 
2.56.1

