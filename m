Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342955;
	b=MljMKo1ojgR7Whah8s6vlxVxro9YjB/RhuHRcEl88vvODFFIEd4GJxRl/bAEBw7P2ec7
	 O/4v83qGWJlTGM6rydy3lOffJy/d3MZ8Q/SbOWlT7t85UlZ/QFWm478csGv6Sy1ae7QAS
	 IZKmS7K+Qy3fO7+9YmQBNEx5sXugN19Xh+foaVSRsWzeF68R60L0PUBDreQgKL3ry2S1p
	 UXAhB+ZXh1DnrLsnGemdClI06VNWKLdSEDmyCHxLxWIPDYlp26Y5ciYitd5p92Hq+Ds5E
	 Z4LeDljZKnafLl+3siCDvlm0iVqzIpz5eHhjdfj3U/0gqbO+LR4pb+0jy0A9NfUyVtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342955;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:X-Change-ID:To:Cc:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Date:Message-Id;
	bh=muSojZwrycS5kDi9z12jN/ENcRUIXRCwCOr+BCaDBvw=;
	b=S2rQQREx6Nfpa3naJFjyXbHob9i4DYe/au6ef2Bl00Fpm8cjg3KRJ6uDvFRQTcjWD+2D
	 9IGd8FmfxVWqYoQRWjJkUaT30mxWuW4Kx1teEbaHroeinQXaTIXQNrEdVd+hLbkZUjquz
	 v1+fHhUTOck4l9sqJC/aRmAuHkImPInvEvzVksWGaq26evH+7snnIgtjlAaywMInHMPsE
	 86y2aHsB6JKy21qrnClgKnU3XLSdze2jBmg/PkYOuOXBMow7ENyoxpu3Upqdbv6kf5Ttb
	 7go44tXv5BNM4/v0rRPlaBu1Q3VUPhnVZc+beYdSpW9LI+qZzzQvG1SOw2KFrcewqkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cressey.dev;
	spf=pass smtp.mailfrom=cressey.dev;
	dkim=pass header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=qY98VRW8;
	arc=none smtp.remote-ip=95.215.58.157
Received: from mta1.migadu.com (out-157.mta1.migadu.com [95.215.58.157])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 422E6606A32C
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 00:09:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 422E6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cressey.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cressey.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=qY98VRW8
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=7gNQ6Fq2RYH2OKenWu4GUhodny6zEQCGuHFav6N6hhk=;
 c=simple/simple; d=cressey.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796342952; v=1; x=1796947752;
 b=qY98VRW8wCseeAVU/6skPNi+1LwHcPoP6umWiC/TOqa5724QfCENUF/+GjGcJuUEBtnHhEff
 TRhZ7WfRu1+5BKaj1OmIoY7GHoK9dHwQ/zb8C0jIjr0euRitUggxd+jCE0kvhhGpZh022na2CN/
 oN/gr0BQJlK9qOyFu0oN0n8Mh6MEKXSlmd2UDY3t6MupQVGC6ysxQ7zqO4gkAZkS5gk98OZRq3o
 vNeqF0wuCD1pddcyciXeoC9zcolTqxT3wzMqwRhG0egqkcaBETRSSBPl/W9rxhoJddZVn0eBm6l
 rzPtGjvWe2f/rq2rEix7Kp0IjQapaWKK4fsSggDYKLWsA==
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3dcf6c34dc27e5f7;
	Fri, 04 Dec 2026 00:09:11 +0000
X-Mizu-Trace-ID: 3dcf6c34dc27e5f7
X-Migadu-Flow: FLOW_OUT
From: Ben Cressey <ben@cressey.dev>
Subject: [PATCH] phy: cadence: Sierra: Assign .num before accessing .hws
X-Change-ID: 20261202-phy-sierra-count-order-dbea75e514b9
To: Vinod Koul <vkoul@kernel.org>, Nathan Chancellor <nathan@kernel.org>, 
 Kees Cook <kees@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 linux-phy@lists.infradead.org, llvm@lists.linux.dev, 
 linux-hardening@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.15.2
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
Date: Thu, 03 Dec 2026 16:08:56 -0800
Message-Id: <20261203-phy-sierra-count-order-v1-1-eb023a382fdc@cressey.dev>

hws[] is annotated with __counted_by(num), but
cdns_sierra_clk_register() sets num after its helpers have filled the
array. The count is still zero with Clang 20 and 21, where
devm_kzalloc_flex() does not set it, and on v6.6 to v7.3, which use
devm_kzalloc(). With __counted_by enabled, CONFIG_UBSAN_BOUNDS reports
the accesses and CONFIG_UBSAN_TRAP makes the first one trap during
probe.

Set num in cdns_sierra_phy_probe(), after the allocation.

Found by an LLM-assisted check of __counted_by users.

Fixes: f316cdff8d67 ("clk: Annotate struct clk_hw_onecell_data with __counted_by")
Cc: stable@vger.kernel.org
Signed-off-by: Ben Cressey <ben@cressey.dev>
---
Functional tests ran under QEMU TCG on arm64, with the driver on
RAM-backed registers. Mainline was built with Clang 20, v7.3 with GCC 15
and Clang 22, and 6.18.y with GCC 15. Each build reported the accesses
before the patch and none after it. Not tested on hardware.

Code and text developed with LLM assistance.
---
 drivers/phy/cadence/phy-cadence-sierra.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/phy/cadence/phy-cadence-sierra.c b/drivers/phy/cadence/phy-cadence-sierra.c
index c90e3cd6365a9..57b341c725b06 100644
--- a/drivers/phy/cadence/phy-cadence-sierra.c
+++ b/drivers/phy/cadence/phy-cadence-sierra.c
@@ -922,7 +922,6 @@ static int cdns_sierra_clk_register(struct cdns_sierra_phy *sp)
 		return ret;
 	}
 
-	sp->clk_data.num = CDNS_SIERRA_OUTPUT_CLOCKS;
 	ret = of_clk_add_hw_provider(node, of_clk_hw_onecell_get,
 				     &sp->clk_data);
 	if (ret)
@@ -1380,6 +1379,7 @@ static int cdns_sierra_phy_probe(struct platform_device *pdev)
 	dev_set_drvdata(dev, sp);
 	sp->dev = dev;
 	sp->init_data = data;
+	sp->clk_data.num = CDNS_SIERRA_OUTPUT_CLOCKS;
 
 	base = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(base)) {

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261202-phy-sierra-count-order-dbea75e514b9

