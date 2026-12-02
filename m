Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204111;
	b=pPtf7X5XX8uUFg9JPJ3vBHlnFUV3Nx3kC5DZtrHoysMpcMorDEj54ueFbsNSyZC4g5qR
	 yX8ahr1UyP+jfWWD0XuGhKHET/IPNeWJtYeZ+t9BlQ56v5jF8Illfi25/dph8QpYUiPOi
	 0dBBS8WFreIQSeh6cY055Y1QrNEdhjAjED/2gUChdqAESfYljUNr/OE5X4WHtvzDn+u7L
	 gwRMtDdpCOJl1qxkwXH1cErZZz6LAH/A0d+95MWTG1Hd48lSe/nhGS+SfCv+fUlsl9D/t
	 MrkvOOL7KfFM4dobI3lr1h78M/6VnlzmV3Vr+xH7a7xvYiOh3qE/akPvdmAbd7pBKow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204111;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2AonrlBEeskPIRmMjlRJibKWGBoKnC3A4r/IWE7ZZas=;
	b=f/qqH8OHazOE+hRv+iLkqtu8mCRCMUrBvD317J6Fj1fPf655/leAI67IUwkx+zta9hFm
	 h3KmjMRbs4d9y9gCe1ug2dWrw4nJXYusOyika7plD27on8x9STq3y6apQ71dH8N6RjvIg
	 7ibPdFz54nae8O+Nn8Pl9cPv1BFc/l5IWLcVnCZ0Yj5p+qZbfIwvStwKkv7iZZLBcjDnn
	 nmelQPe/aO+0qcXVdkYQknEy/lpcd6HiCPe0Pfz8ovjDCV16xGLI44JcZ3EvV1JJrSYww
	 yQeHmYnuM89Sv36JkA0dZbGdUF9lw1AnnzBJOHsN73FsvH+HDOIcYe2DVzmdANKAYsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UEPvEkiD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00086606A32F;
	Wed,  2 Dec 2026 09:35:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UEPvEkiD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CEC61F008A0;
	Wed,  2 Dec 2026 09:35:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796204109;
	bh=2AonrlBEeskPIRmMjlRJibKWGBoKnC3A4r/IWE7ZZas=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UEPvEkiDRGQRj4jD7FkESONEDil/jjoUwzhCrvWcFekD+cp8hCuaP6isUmxBnGoqi
	 s35z3PCxX0dr6H4XbvQ/Fl8kWE0MB+2q/GGMb49yUZBdPcnO5GhDvly9eYzTHmHorP
	 4Sq3KE9CR0rChTGIikTk9VGAC2hZbGHre0ovQ8qNfnKF12dud+OY8+B8sB2tBI8+9c
	 WYESiUulTW0opBix3kvDXCRJWWnd1tvS9vjFnxxAL5Z78O4ipI8vC+xlXAQ7YUba2i
	 7LgmRcDSeYtT+1EM74a7dOHLqSloKHup2sePKAn3xnKVYGOpf6JSLzLulw+1wgtixI
	 cLFXKonTcna4g==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Patrice Chotard <patrice.chotard@foss.st.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Christophe Kerello <christophe.kerello@foss.st.com>,
	linux-kernel@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Cc: stable@vger.kernel.org
Subject: [PATCH 4/8] memory: stm32_omm: Fix double FIELD_PREP() and clamp for REQ2ACK
Date: Wed,  2 Dec 2026 09:33:51 +0000
Message-ID: <7fe1628eee5eebf1cd584af822dfd423aadd2083.1796203994.git.lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <cover.1796203994.git.lee@kernel.org>
References: <cover.1796203994.git.lee@kernel.org>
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

stm32_omm_configure() applies FIELD_PREP(CR_REQ2ACK_MASK, req2ack)
twice in succession.  The first call shifts the value into bits 23:16
leaving bits 7:0 zero, so the second FIELD_PREP() always masks and
writes zero into OMM_CR.  In addition, CR_REQ2ACK_MASK is an 8-bit
field (maximum value 255), so clamping req2ack to 256 overflows the
field mask.

Drop the redundant FIELD_PREP() call and clamp req2ack against
FIELD_MAX(CR_REQ2ACK_MASK).

Fixes: 8181d061dcff ("memory: Add STM32 Octo Memory Manager driver")
Closes: https://sashiko.dev/#/bug/linux-92be9e12-b6dd-44b3-8d8a-00635a3c1527
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/memory/stm32_omm.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/memory/stm32_omm.c b/drivers/memory/stm32_omm.c
index 5ff63870421f..588e67bb1cc9 100644
--- a/drivers/memory/stm32_omm.c
+++ b/drivers/memory/stm32_omm.c
@@ -240,12 +240,10 @@ static int stm32_omm_configure(struct device *dev)
 			if (!ret && req2ack) {
 				req2ack = DIV_ROUND_UP(req2ack, NSEC_PER_SEC / clk_rate_max) - 1;
 
-				if (req2ack > 256)
-					req2ack = 256;
+				if (req2ack > FIELD_MAX(CR_REQ2ACK_MASK))
+					req2ack = FIELD_MAX(CR_REQ2ACK_MASK);
 			}
 
-			req2ack = FIELD_PREP(CR_REQ2ACK_MASK, req2ack);
-
 			omm->cr &= ~CR_REQ2ACK_MASK;
 			omm->cr |= FIELD_PREP(CR_REQ2ACK_MASK, req2ack);
 
-- 
2.56.1.911.g883d8bcb20-goog

