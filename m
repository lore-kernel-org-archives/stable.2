Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796730632;
	b=HXqWdqOe8WgLjcmMdbMVcjd61/oFQkvR8JM4OfpjpRJJrAxnNwR1La81QsP2WTjeIXrM
	 lyVtqcAfeQrR5Ng4OPT96qAhZBf40ZTLIVmCNIAhtJaGgS5Xes8uK55Ke/MPGOgI4ranu
	 wMiotY5JTgtChO/HaV37w5jz3A0Ra9ES744aQpQnCLJD+a2JYNksaNG4FGa2R2KevAVNy
	 XawiqJNzqwT//Ne8SDv3A0NaHQgZ9BFPpfp6dI9DNFq0u8LVCj/H+sEoPdGq+kF3DR3QJ
	 vyydduCdOKUuQ3jAh8SKMBoeM5YBP7xXxRrPqtzweYGQVdTvhr6O7/OtW7X7Ij2U90g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730632;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kl8G63k7RbMkMYJ2H974PGmavJRs+7n2MCPFB1N/BAk=;
	b=dA6OMZucYfQpNz/StZ3il+jLZok5qrvFf9givyAfCG8YQviCAeiUJL/7JcUqivmL/TpV
	 ImuS5C8wCAGM2Om148J06iHLIA4+XTeWx6a8zjj14YFQYA9UP6pHeFaI0+9LC9nyb4LPy
	 fAHMuB+SXXDVDeCuKVObAO+jjwwtQ01ByJH7Ifuv7yF02LJzY9sPUkZY4QU+X1rl1yf8d
	 LY4bAWL/Ps0lZ9SRR4WbJ9IEAoL0mxQDAjlmGlPzT1TlO7inoUbR08eBAeU/AkDYroawg
	 1ylegiCgKjcAnsTDOzirkov9K8k4xPC6eEI5aAKxcxZH/YEMtRQEBEp4yqxyounyJ0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T1wCgW+A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F31E0606A338;
	Tue,  8 Dec 2026 11:50:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T1wCgW+A
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796730631;
	b=LGapvgU1dj0T/SPB1gHGAVPllnETfUMkhb7IIbNnA6yljUxZNz8u8RHl9RL0n4Jp8Uph
	 9jNwqU7RWqYZtvQKONYM440RgdiVndbClH5iPA16DKxhPryo1Eaalu7wCIHWVEsaxje/m
	 /MihToAeveSXNcV62E5l3i/VM3xyYBkW2zVqd0ePQVnRvCrXaFrrpMUqFN2Q1SS213wln
	 /Ir/7RoPc8nZTMSowSBNOaVBxVRRPOKAVA41vMj3HoLvyamnOxzANBlT6TUPJ6wvMSZU+
	 Ia1HZmoHSSu/tv+8vlSAxzvQ0BOdaMhVbzj6jJ4E/q1utZJTpgLiPcff82RWxDLoxXA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796730631;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kl8G63k7RbMkMYJ2H974PGmavJRs+7n2MCPFB1N/BAk=;
	b=gESVU6hFINTMZ2nZpQM+m8yLj5FutmTzBdghiWraXuJs5TCmbLoBvnj86U/Dh5CLPd9k
	 iSxbKw67gYqNHwKcM9+N4NH2HlBmJkX6UpjlsHdCubwYsQVOLLSCG8Ph5Jsu9oEWDkpM1
	 h2cvmmA3/erHzKGXzF/zwNvbSkpQu5YzsUuiLraKyiuXuRD5KMhxIwkukWrvQkrHybwmJ
	 Qi9pOeUvyBqni7g9U0V0P/hpvAEQRwPMv1zYyu0thyrdpgmyG4jEErD+gZ+RKquKkOFVL
	 lPniLbWXoD132xe93q13ZQW7BcTYg7nQI4gvW31rNSAz6gOYsfpG1oSVJEGKQLmM8Sg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4ED571F00A06;
	Tue,  8 Dec 2026 11:50:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796730631;
	bh=kl8G63k7RbMkMYJ2H974PGmavJRs+7n2MCPFB1N/BAk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=T1wCgW+AOZPL0xVfad5aX0gIzSRgyY5rmCZLoKPMp/IV0RkH+ZQEj/JFmDHYAgcfk
	 +NbAHydlzAm6X08HGFN3J6WHm76RYYHXwUBZMPD54Hykt1uCQUBm3EoKIhM/OxIQ9R
	 RFRPr/RJCyzXrYddi4ZbTy86rtzs0YvQQQ7X9/mGvHxeHtZLClu9R3Kc/Nx+BxoYNI
	 QwHR3/m6QqumHFaqpBT/2Xrpmmtb6A71J4jiNZfX29HTk348qjWgPyQBvLuqwAHr91
	 tzCftSGFYNs3fUC8NvljRr21EmlBWyjx52fByP5oyl5TSkgcQJt8A/sxNIxEVyguzV
	 zyq1GxIZxQDqQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CBFCC512FD;
	Tue,  8 Dec 2026 11:50:30 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Tue, 08 Dec 2026 12:50:29 +0100
Subject: [PATCH 2/2] arm64: dts: qcom: sdm845-shift-axolotl: Fix battery
 minimum design voltage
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
Message-Id: <20261208-sdm845-battery-min-voltage-fixes-v1-2-5146981795fd@ixit.cz>
References: <20261208-sdm845-battery-min-voltage-fixes-v1-0-5146981795fd@ixit.cz>
In-Reply-To: <20261208-sdm845-battery-min-voltage-fixes-v1-0-5146981795fd@ixit.cz>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Joel Selvaraj <foss@joelselvaraj.com>, 
 Vinod Koul <vkoul@kernel.org>, Sumit Semwal <sumit.semwal@linaro.org>, 
 Amit Pundir <amit.pundir@linaro.org>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Casey Tunturi <casey@samaritansolutions.net>, 
 Alexander Martinz <amartinz@shiftphones.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 phone-devel@vger.kernel.org, stable@vger.kernel.org, 
 David Heidelberg <david@ixit.cz>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1685; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=bQ5sQaXsDhDZ6AmTC3oOCsA4vtPtYkQoFHPWiRNQgXk=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrF+8EcJCxuD2a0zfHPgJn9wUlFcWv/7gOYYrAy
 JlrWjQ9l2yJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCaxfvBAAKCRBgAj/E00kg
 cnfdEACk/qDr6jvHADlRFqLYyRrs3jGchYmyoWnJBxZy1EudkIbUoJFLjiMG0Ao1rndGY9ksbiI
 R7OVRmjWZEwdrdo61Eeu4f/eIcA350bFbK9A3yPz53ts7hm0F+hBj6vscKiZxNI2tCs95MMYKu5
 GH7rW/dmIg7reywaUvb1r/zqDh0tT7ZpA/rof5oARhDvp0KLKTTvB7rfikr17uF5f7A2iF3RnFv
 3mJJX5i/y3jga2zESykd4q3ts6LOtH+84Gw9T/mnvPZqqWBnGHSGxi0qMJJi5WcNfpgzcjSLcFI
 y4dJYt4LAf6WtEX2BhreOufkO0FC2HdMpOQrTq95XrgDP1oJebZ2PAJ0X75l0RXxhWyglSfZgfK
 RQUjJnKghV4uTRas2V0uaQ3Rg+QrZGHTxp1AXgXgzr+SdSW9YJo1EHf2e9GUMVwWUuRPtR9lMg8
 gTaDVDXOknWVTxBFr5I6LMixrnn5PFNVpsAOg9MuIsYMiMLaiW+wHyQ1g6u4kQn/JVe7DF1LoSm
 l+/YZRru2Px05xsjs3HZ8Lr/25QXaRwZoAcwSRMuEGhcZa79GQ4ayTZDKFN92zl/RVzDxxRTFT3
 p0dokPK1cwq919nzEl8m5DLGyK4hZvkHWKDGEsPGgjlbP9v1ISTMBUAkO95bLY0Zoa4vC5R0QFY
 Jnas5msKjS2xUiQ==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz
Content-Transfer-Encoding: 7bit

From: David Heidelberg <david@ixit.cz>

The SHIFT6mq (axolotl) downstream battery configuration uses the
PMI8998 fuel gauge default cutoff voltage of 3.2 V. Setting
voltage-min-design-microvolt to 3.6 V causes fuel gauge drivers that
program cutoff thresholds from simple-battery to prematurely report 0%
capacity and trigger low-battery shutdown while substantial charge
remains.

Update voltage-min-design-microvolt to 3200000 uV to match Android
values. In the future, after careful testing and verification, we could
potentionally go even lower to 3.0 V, but let's play safe to not
accidentally shorten the battery life.

Fixes: 45882459159d ("arm64: dts: qcom: sdm845: add device tree for SHIFT6mq")
Cc: stable@vger.kernel.org
Signed-off-by: David Heidelberg <david@ixit.cz>
---
 arch/arm64/boot/dts/qcom/sdm845-shift-axolotl.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/sdm845-shift-axolotl.dts b/arch/arm64/boot/dts/qcom/sdm845-shift-axolotl.dts
index 7d3a81fb35a03..174830dfda2c4 100644
--- a/arch/arm64/boot/dts/qcom/sdm845-shift-axolotl.dts
+++ b/arch/arm64/boot/dts/qcom/sdm845-shift-axolotl.dts
@@ -80,17 +80,17 @@ ramoops: ramoops@b0000000 {
 			ecc-size = <0x0>;
 		};
 	};
 
 	battery: battery {
 		compatible = "simple-battery";
 
 		charge-full-design-microamp-hours = <3850000>;
-		voltage-min-design-microvolt = <3600000>;
+		voltage-min-design-microvolt = <3200000>;
 		voltage-max-design-microvolt = <4400000>;
 	};
 
 	vph_pwr: vph-pwr-regulator {
 		compatible = "regulator-fixed";
 		regulator-name = "vph_pwr";
 		regulator-min-microvolt = <3700000>;
 		regulator-max-microvolt = <3700000>;

-- 
2.55.0


