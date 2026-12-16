Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385477;
	b=WUNZDsf1xZjTBJpyCQ/V2zHnsMpbj+Vv/jcB1DqQejo0zRg1Atw3Zqk9iGWOGryBLfhD
	 cH75cjvlzm8ZUZmFYLsLlj9e9Yvm60taEVMsYKZ9ZCU+gTKobIjhB/P/yoiWDfrPOhCoC
	 QSzGpeGVnHuzeiBjYrGGEIF2uk318oVHeUn8lTB1HuYJKC051g0U8IhLF935KQQEEti21
	 G1LCWJcQ8d4vjsmvyEFGTu3zXgII4RCLUcKd85mug7TvcLGYUx0JcXNq+fv89y6EeEUNl
	 w6K8VyNJD/XP12+2csWR/uz8M392GACOjWESEXXCy23fUI6y2qVkXpO21JnoSfWDLEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385477;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Jlvf/OTjS496rVqdTlsOx4ta+YRxxStgr4kDPXoZrY4=;
	b=F0OXkBVCmc8uMV4G9uBV4ZS0INjcOfoz4Uqx6ytUoO7mbH1hF8makknF0G5PXqlpTEBD
	 X6yMuEN2AXTqs2mV/dWe/Vh8TimGli9lzaeY0zdVxYnipyEHWabTm8Rb0LjosFUowzI9W
	 aNTjDxWEn/0gnzdm+kitCNSq/AQt/Z3JzlXX+qUfE2KPhzL+buOEt0itI+5J5T2IRYCBE
	 VkCy+7BMzMK72iDJbJHJxoyfhcx82L1SIisoqCPxT/f3bEzF16XbtN+KAeplzvlUBla9I
	 DMTG9LehCYYXReYjgJH45tA9mBjKn/JVmyEt05yrrsB89cs650VTl8782ImI9awFc5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LNg4iQ7Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBD74606A33A
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 01:44:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LNg4iQ7Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D30411F01562;
	Wed, 16 Dec 2026 01:44:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797385477;
	bh=Jlvf/OTjS496rVqdTlsOx4ta+YRxxStgr4kDPXoZrY4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LNg4iQ7ZAoxaLYJQ6VEt+rm1AvVELPfTAUJo8F/tBBiV676qdzgDLwwQ2pXz6+SAQ
	 xR/HB50CNZAeO6iQdOESCEr36+Jhu86OJKO9296oWeRz8BUADc30Jpi95DkmJPx+pP
	 yN1i86P1itkSdH2xrXM/qlOHUTNPtnuzV0Fe4eLwoCV+OvTQsS6zzbrgJhHkvgK8gQ
	 Gv/f56JYzDT1PPKg32Vao7wGmPCsfoggNNKsWPQviPQuuGNJW7x527PRHg2mPwzxsF
	 jI6YW2+a6qRjKrrLd+Vk6/oRzlvo/Q+Nb9q8NhQMena1BPX7K/e4MIic9RhhDy4XT9
	 frqgaxEN8nMhQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Biju Das <biju.das.jz@bp.renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 1/5] serial: sh-sci: Update rx_trigger size for RZ/T2H RSCI
Date: Tue, 15 Dec 2026 20:44:31 -0500
Message-ID: <20261216014428.1438628-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121516-construct-subfloor-250b@gregkh>
References: <2026121516-construct-subfloor-250b@gregkh>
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

From: Biju Das <biju.das.jz@bp.renesas.com>

[ Upstream commit 3a3ab10245b6779e32114bc70052ec7a8a380152 ]

The RZ/T2H RSCI has 16-stage FIFO. Like other SoCs, set the default
rx_trigger as the fifosize.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
Tested-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Link: https://patch.msgid.link/20251129164325.209213-3-biju.das.jz@bp.renesas.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Stable-dep-of: 36a24da14378 ("tty: serial: sh-sci: set the RSCI RX FIFO trigger to half the FIFO on T2H")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/tty/serial/sh-sci.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/tty/serial/sh-sci.c b/drivers/tty/serial/sh-sci.c
index 20a833a80baf4..692b239522f86 100644
--- a/drivers/tty/serial/sh-sci.c
+++ b/drivers/tty/serial/sh-sci.c
@@ -3156,7 +3156,7 @@ static int sci_init_single(struct platform_device *dev,
 			sci_port->rx_trigger = 8;
 		break;
 	case SCI_PORT_RSCI:
-		sci_port->rx_trigger = 15;
+		sci_port->rx_trigger = 16;
 		break;
 	default:
 		sci_port->rx_trigger = 1;
-- 
2.53.0

