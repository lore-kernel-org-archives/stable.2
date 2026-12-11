Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021822;
	b=yO0iF4vtKQX6Utw4RTRlTGuL5LbwP1mCSDGBXb2qvpfa88sz47Ap4Vcom/+F6ANWrF+p
	 y2QXtO1uaJxtfVxpIeA5iPMRTnkLnaq/ZK5qBV9Omh9nAT0jl2cLSopFDpr84vWRCSwYR
	 60HaXyntn1eWdMg1Zi8uZzFGDZTsO7POjXDUtdacb8n621mM5cFPcU7AL/tqJN738vapM
	 6XDlWihVphaaUdbzWGl9aUJimMn7xVXblANBVoLoYh+VzLRPRmotLIGV2mvPgfonOOrux
	 yfhDKbuO8j8E1hjceUG90XJSZjojDMh05CCFWak33gpEjVY/VXOg/053Pc+ZFe5bz4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021822;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer;
	bh=/R6yEAvC07+YW1CX7YHQfnGl/2+qnuJkvOt80NICijs=;
	b=j2oV0F/MLu0sVh+WzY57heil1i+iboadBCIxB+COikcZA3sTVzlzZRFLDO9YKOSOcYOC
	 +AXKvXjkqkFOepItwpowgG1axnlxfhnURFOhTjiq4Dzce98IH+RLOU2tj/BEcC5Jw8mfH
	 d3B0YHPMQEnxx72eTqTe3l7zw3b3GZ5PHEcpZZ4Ie9MeDiCPJPEvGNivbR93eqJxSV0bg
	 /UQlA2IXtn3PBLEixKLoPU5icmsbwP2O24Q8v1NlUj4+aVrTz9Y2mIoARk1k8Jqx8xQC5
	 T8IxyikaM0hnnGL4wgGQ8TIgK3ZBegaUitNIw3vYo5emdR/bWaz12ClpRVaC7jfXvUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AOkEymR2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6476606A31A;
	Fri, 11 Dec 2026 20:43:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AOkEymR2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73B881F01562;
	Fri, 11 Dec 2026 20:43:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021822;
	bh=/R6yEAvC07+YW1CX7YHQfnGl/2+qnuJkvOt80NICijs=;
	h=From:Date:Subject:To:Cc;
	b=AOkEymR2omIoq5/hyMbNXQ7DhkRmPGconEb29NNZOP0VL6zhvk32g/Ng/fMdrVm5H
	 MiJkSZSLOAeL8KU/ZY+ZSZFM9KodbVyWL6wtLh78Eh7sagbHkuYvLNSEnH+VMpBSZJ
	 8/D51DrrM33AE9VJBI6PY5Kb3+LJ3zcgfvuznkM7U2SinQmP4pIXVy2BdROHhvVyu7
	 DR3rHOf8cpIQMAvVM0yK1O05Glx54HSHpSC9w++Tx0DWAkqAF8JNhP1SSYgObmjQek
	 X4A6p3zSxz4Wpbvc74uPsw4nvd8slXRdp2ZQ+boRIW0INjr3NjTRnboLRSSssI7YuZ
	 win2IBXKjUh9w==
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 21:43:40 +0100
Subject: [PATCH] ARM: dts: ux500: Use the HASH1 peripheral clock for HASH1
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
Message-Id: <20261211-ux500-hash-fixes-v1-1-1a63b837b51d@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3JPQqAMAwG0KuEbzbQVurQq4iDP6nNotKgCOLdB
 d/6HphUFUOiB1UuNd03JPINYS7jtgrrgkQILnQ+eM/nHZ3jMlrhrLcYy9JGN0XJccpoCEeVP5C
 oH973A0U4o19iAAAA
X-Change-ID: 20261211-ux500-hash-fixes-ed350b5ef5bf
To: Linus Walleij <linusw@kernel.org>, soc@lists.linux.dev
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0

The hash accelerator at 0xa03c2000 is HASH1. The ST-Ericsson clock
lookup assigns PRCC6 gate 4 to this instance. Gate 2 supplies HASH0.

With the HASH0 clock selected, DB8500 can return incorrect SHA-1 and
SHA-256 digests, including HMAC, after unused clocks are disabled.
Point the node at gate 4.

Cc: stable@vger.kernel.org
Fixes: 024cfe880b4e ("ARM: ux500: Provide a clock lookup for the Hash driver")
Signed-off-by: Linus Walleij <linusw@kernel.org>
---
SoC folks: please apply this patch directly for DTS fixes.

The patch was aided by an LLM.
---
 arch/arm/boot/dts/st/ste-dbx5x0.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/st/ste-dbx5x0.dtsi b/arch/arm/boot/dts/st/ste-dbx5x0.dtsi
index 912d2505318e..bdbfbf5a5ffd 100644
--- a/arch/arm/boot/dts/st/ste-dbx5x0.dtsi
+++ b/arch/arm/boot/dts/st/ste-dbx5x0.dtsi
@@ -1230,7 +1230,7 @@ cryp@a03cb000 {
 		hash@a03c2000 {
 			compatible = "stericsson,ux500-hash";
 			reg = <0xa03c2000 0x1000>;
-			clocks = <&prcc_pclk 6 2>;
+			clocks = <&prcc_pclk 6 4>;
 			power-domains = <&pm_domains DOMAIN_VAPE>;
 		};
 	};

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261211-ux500-hash-fixes-ed350b5ef5bf

Best regards,
--  
Linus Walleij <linusw@kernel.org>

