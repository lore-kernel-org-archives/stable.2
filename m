Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750893;
	b=0zdKKXE0S9t/zoyC22wo4hbpHuMsvsmZyh+F7Tz8A8Psknppx5oNYPYk0mJFVhXKyr2X
	 as1X1mrjIdKE7ZWrwmEoD+7Uyfer/6Z3xj6ouO4pJV/9fVRMtiZEJZP/BaJCtJOeFMj2l
	 l1UKVBxWwSTgvKeDBWSVPezx5G9UabeeK8cHbrEcFmTzLrzNrZ18io/aOi8oTE28zzkY+
	 3ltIsR+x2rNZwXgB7w7vjrvWkcjEuc+xEI9ZHwcX8qh31Bcf9exOKnm9il7kRlrAfBFCK
	 jCnP8i/MSCUWXsMpB7g91pzFiLPIUgcpnYGu3/uIUsufkMO0B89L4IeSC0uWL6DwXSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750893;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=CUn62US8ErW0qc3MVze5YGN+6hM7OtkIFT9rJrSTP8g=;
	b=3V4ogbGw5QSjVtBS2f4v7jUiTZTosoJfOJ+Z7Lj1bwVm/V9jNNIQipnn+2sCgQyOE0kD
	 rvhzOc7LWViMGZC95tBshVNhJOk/tFd86PfhTsT11YHaAi2phVB9kzloi6JSjhvJj6khn
	 VxVBXVmOiEdYEH0It3y1hELCY7KkM3nRT4QOMmfgJ5DvA+w9p1tWDdTTk77ojYlJvKiox
	 wg2+fFupHNcDEyi0cAj7eXsMD8pPH09ayW+cQV/1DWYKg4JfmoL76bi6ZcOvmjLnYviCv
	 uEt+ePLvTgpYCYKh9Oz3TiKWy4SY585qDsrPiQo3lv7ZQSgRppPDsDzlfve51zOX+CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jannau.net;
	spf=pass smtp.mailfrom=jannau.net;
	dkim=pass header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b=2ECN+IyI;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ngzfPIj1;
	arc=none smtp.remote-ip=202.12.124.158
Received: from fhigh-b7-smtp.messagingengine.com (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 594E9606A33A
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:28:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 594E9606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jannau.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jannau.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b=2ECN+IyI;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ngzfPIj1
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfhigh.stl.internal (Postfix) with ESMTP id B4A537A0231
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 12:28:12 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-09.internal (MEProxy); Tue, 08 Dec 2026 12:28:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jannau.net; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796750892;
	 x=1796837292; bh=CUn62US8ErW0qc3MVze5YGN+6hM7OtkIFT9rJrSTP8g=; b=
	2ECN+IyI2z8uCNNiCDCxF0H70dlbXv+1NFW9y1qzkhpIKqopq51Lkq35SpZ9ylBZ
	r51U+kHS/1MUaNr1OSByo0PjH76qEjg2KFbH9hKC3JHf9V4835rPEqSuQ43QQkMu
	nv+iot+d0Q527KE6z9OJyvWiAy1uf2qoyJyVF86kAZkNInvg9dAAoLO3YsdpGO65
	EKuuCJQU4zd/He2+0l0O97AzRF85FMSr4IlVYVOMJZjRWlAZzJAatQgWH9KzqCkw
	NTcevnwJEKdqzgLJp11drAB6NWZu/JcSec+b5ZwFMYasybvjQvAdhPgmy1P8o8xg
	0CoFO0fghZdCFYGL6WcxAQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796750892; x=
	1796837292; bh=CUn62US8ErW0qc3MVze5YGN+6hM7OtkIFT9rJrSTP8g=; b=n
	gzfPIj119W5eyilxqV+IP1WikyZPArU68KRgizrT89bo7hiGfJhi77o3EgSxRFXA
	NAZ7sEKds3LRixdH8QueL8lLL7XCvNMESEQem0noChqLYF8KVPipX0KJ9WHaH/q4
	WXYSn9/Jv0/zopiZQYLYjPnWnhnx18IMgjJ9kNmAAsMcgrCdkl9Hp5f2acwcZSQh
	th9WWHy/YOaxKOX0ftzl/YMYMFNciTOSDDk0OdL/VqirD4mESpe56OJC+u7BBulR
	97iNqAGTWmi2+tI9jWWelhB6wTmCekXlawx0Tf3SRZ4SL+MrIGYBygx2A6E8alpI
	5Oa6rQHCX3PWWsasHuexQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=jannau.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796750892; d=jannau.net;
	mf=PGpAamFubmF1Lm5ldD4=; rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:yclXqCvwOjrXvldhEA68OTtJMXWes/gFQ6T1kxdS1Bcp9Gs
	nWD6n4GwefFzsE/YtBms19fxByswvU9JWHpf8ht6sewREaDBM+pcMvUjuxWC2wrl
	8DeemisMGONRewVw1gg3T9sUTqz+p+H2r9271dY4MYK5lw+taMuIn9f3Y3rLG0AN
	GurcZL05fky9os301AhTOQgkFPupIIvA+Sao9Epc5o0clMCr3TvUVWLMS3Bq+2Fv
	lgVOqfdSHxqzs5kNFPAmZi/mRpX8Io11AoFZGcwp3dusVViSzNiEvbyetnnRW+jh
	NTvBUzOIg2WSL7zAHezfn9Yhar4v6yTgiRc44jQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:wO7K3feAiuAHy1Lph8bIqq+ZGUC5l7pzucPm+7btOkw=:D/cslPXmHDYvMtGUwjiSM2i1GhrbQnRpDw63GJXWQ7I=;
X-ME-Sender: <xms:Kz4Ya2KRr6oTZ3hu9Jqblg4SKfoMovhhF-OXC1eiQ4e163J1PdlMwA>
    <xme:Kz4Ya0JquUQuxv6pbQUs7h7Ag-dt9rbCKZtt4c_xkpEXu3R2aQ1ogVfSjC_jsVGQs
    LGaAC2kjXY8wydqSCvpTnx5wc31WOhfsBLUFot82rcjk6GWs1cWAsI>
X-ME-Received: <xmr:Kz4YaxjzAZ1Hl7JXK4wzkrzsDUtKMR7t4FfwkpAeXnij9iITh8uX9hSUIR-8nFsFKssWGu9EJ_86KAzB0GABpZ3QFSoSgmUxM-w7>
X-ME-Proxy-Cause: dmFkZTGjjQMBcxG1+ftBUNBrhrwfRKrv8LfH3gtUpyWhj13dVj3AOHMVEeEF9h1QN9UaOI
    r/S5mi1GBG9TP9SOL3XuIGg5OdvHCp9j1lE07VpDnJVOZ2evlh4d7zmfX9a5G4AeM2F0HS
    neaqbRZ0BT+TDsCCExrsRSuQt/f0vGEZtB/GPLKNJF6Mz+/EiEZxEYmOaxHcysihOH4I/K
    oRvppnk5NQh8qPJyyXVh+LFgzj8Fq/T2kVL5YaVl7lsIuZOIzCo9BkVy8/OciDY58fx1fx
    ngphOF1hs88mr2nS+7e6Q8J4pH8EkLLCwdy21PApSuggo0NR48l0o2QSdiHoihFz905pqk
    8pgqYAVngd1i7jGWKIGO4frjp5tHxLmNNdPG7jEDLpdFE8mMwHaf66q+A/2jh99oEbjSDj
    /r6w+t0sMtkrJstJOIAn0HhIAfvunktkfYMH3eqU48eTp7K5QMgi4dtihI/UZpqgrGJney
    8ZTgUoTpX34o3Erl+9zOtuATNcPdaNFNW29aoPMMPSUmvqqYZWCqfupNdSdBRp3uaxSOEZ
    g73pnvu8A22WY7NoO7XDfZFlhCUzCgsv2quNIKMQNzhl9Gcr95HIotO86RhwxzMia2NJyO
    g9rjb/YF3gfH08V0LeGyC/72PuVbxjUFScJFTtVP8i5dfXXCVoKzhdyA/94w
X-ME-Proxy: <xmx:Kz4Ya-MhzkbAFErTlq3QigLS9tJEZ3EGwx1C6ogodhR4CKRN4zzhiA>
    <xmx:Kz4Ya8oh9fjj7yotjjRN1dngE1-8Yke2B9fIPQtSE6r1uBuiKLPPBQ>
    <xmx:Kz4Yaw5la_GIKQJo0SbvzGHmff-Q3roU02iNSt0aa4j8EiEiNqwA5w>
    <xmx:Kz4Ya6jeuovMqTxMRInWumaZqa56RaehY_4EpeB5cBYavk7AdIXRSw>
    <xmx:LD4YayHqyYLqm7cKf1ACvXC3PjTJ82uC7YnDuTc0fUAhEc1hZJeWqqPr>
Feedback-ID: i47b949f6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 12:28:11 -0500 (EST)
From: Janne Grunau <j@jannau.net>
Date: Tue, 08 Dec 2026 18:27:58 +0100
Subject: [PATCH v5 1/3] net: atlantic: AQC113: Clamp L2 filter count to [1,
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
Message-Id: <20261208-net-atlantic-aq113-apple-l2-filter-slots-v5-1-0eba42c741ed@jannau.net>
References: <20261208-net-atlantic-aq113-apple-l2-filter-slots-v5-0-0eba42c741ed@jannau.net>
In-Reply-To: <20261208-net-atlantic-aq113-apple-l2-filter-slots-v5-0-0eba42c741ed@jannau.net>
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
 b=owGbwMvMwCW2UNrmdq9+ahrjabUkhmwJO9WV3E9mvWl9GLo498eCIoa5d2QE3x5K7o6bcuKN8
 b8V7spTOkpZGMS4GGTFFFmStF92MKyuUYypfRAGM4eVCWQIAxenAEzk7iZGhtXrvpksKGl4ucZ5
 dcQHs9elfc9uT3htGtwVaHd32cSWkIsM/wO3n+zMXB924OHES3K3t/33ftAjLrw9cUvs2W0X5bs
 09vAAAA==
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

