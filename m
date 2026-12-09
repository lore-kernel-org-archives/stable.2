Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796852472;
	b=ODeCyG5FCW6JxtSx/MGBOYk+O1pL+wTnI9xtQj92lv6V6O9ScWbOZaSjVSoq1E2uiSc3
	 RuglmhxjWDQeRqG9m9WJtO25CZEKY6//FGBvGpu6hlve9ZLPEQjrYlO5GQEN5DR9HsgYl
	 OED2jZe6SAZDUsDliwLGbeL07RZxt152OGdj+DihYpCsc1QzPLCWAbzVH1/yvlLGLMsD6
	 avSKmHPz1heQziQk420d18O11k6UPSJ38t9LuSp+fnkg76Nj7BK/ED+RustztAl+P67wZ
	 4udF1FISkoZTynKuGeV7Eg+FGzz4i0CZoODeRu2HPyR80Ik/pB7G5iaLVf6HSO0zQVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796852472;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zi5Wx9BnTxnOTmGZWmmpZjVhc/Xj/O4ids6xxwXD5Lo=;
	b=f4GL9owrbyQ1EkjWoR796nKTDCZPBDKogNJhmUtz1bOeZjysqkT3jPhjsrVrt+fsTrPc
	 6VBaJolb24ACyu9G3Tf3cxDwNY4tbu91rs9uhRP7kbW3b7eo915Pl9EXLyECSMCcnPSd+
	 H9iZhDEDHqquZg1WLPEfANkNIy/6pKaaDtm1CNA1flBsXA1u4YLnRwl0BPvplDPWLtuJO
	 xzce9nNDW/M7mrSDRu1Q+BgPgHkwARoedCafOopRib3rKD8uigRwtxC+8ApPzjeTXsAmd
	 ncbh+/OBpx3LGeF+0fXvQLrj8JeWOitf7A0ewnzgGkI8xrenf6gwO6N7+oJBCIz60Tw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KNurPjMQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAD82606A31D;
	Wed,  9 Dec 2026 21:41:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KNurPjMQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796852472;
	b=WTD6bfhbE8E0Z7Iw1U3K6JHj9/RRU3vqMMNWDzCoNp0CM6Ln8JxtnjzO3rKQE8P8qosg
	 Bf/gDOLy5QuTl3LFbaEiYdsZ4kjVlArirFtYoA7HZYe0Vjt5Yt/iym7qgcBOO1vR1Urot
	 sFFwCjsf2A2DaGfzg/EWUcWPhkge9PgUD2fo661sjGBBOBu6VUxd+/wkQWf0XcHfVbc+E
	 0gTRUSLwVbExTnscnbtLAovRx0A13ZT7af80QWZT1Vb+kJjrU+ro807QFN5h/h5KLgY6P
	 ov4ryEI8o82OMwDMgyEqvsyPajL9PBh1MqsbsdHUcGkW7wimrAyOBtVik8W6lNvE8rg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796852472;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zi5Wx9BnTxnOTmGZWmmpZjVhc/Xj/O4ids6xxwXD5Lo=;
	b=FiEEm/uIwNd1BKZptc8jT6N6H9vNw9Gwu9lIstlUUftoXnKCWknQ6JJnpXXztkCFJMUY
	 SuOPYnA/z1pyuM/pRVaz+Uz+HDbsk/QBimKVHU30KyhRg12n0dKs+i3fsvAd62zX5A8Ef
	 lCFwWYukkOjViXCuS2bzJwozohPCjW2zU/vaWiEzEp64QyY/GFQrG1e0FsReDEkVfEwCi
	 lqKbee3Ii3eGwjaDPwfg5P/Fo3nXy3KxoeKSu9MeiOr8QTcqfoptgOsXMPY9QlqsJZhPU
	 sokUVTmfjrS0PgbzTX6kk5zsKk2mIwtflL/vP0vPHpRtoYc7h4ia5P3H+FCD5crCNmg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E5A3F1F0092B;
	Wed,  9 Dec 2026 21:41:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796852472;
	bh=zi5Wx9BnTxnOTmGZWmmpZjVhc/Xj/O4ids6xxwXD5Lo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=KNurPjMQNO0I2f+XrtSBqmQjHzxl+BV/8FjWWNpTXkF9HGe9RHEuPHXXeUj/sLPJ1
	 F+1WKDO4/ZH232rDt3gZf5vxoYZXtUYQT58V6KV0Tlt95kviWYZpRK2zylw3CiQ1dh
	 6hGGcFVuO7jiJxQJZrQDQZLJfvo8fjHKHHaoRFQgPUdFyMSMY/nEabpULZ0Fgx74l9
	 TchFyOUah+zyriy5DMihm6vZWrgEEn8JFjOgS5iMZwwtlg1KWM5Mm9Iq2MA+5UApFv
	 PjRqwHq5fAG0LziSfMvZWGqmRo34Np+gpaAS1R0oGdcU6Gefu0CGkkL/vhDQUY2x4a
	 Mi3t3WlJ1sN4g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 41BDB51BFB;
	Wed,  9 Dec 2026 21:41:11 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Wed, 09 Dec 2026 22:40:53 +0100
Subject: [PATCH] arm64: dts: qcom: sdm845: DP output must have
 sound-dai-cells property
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
Message-Id: <20261209-sdm845-sound-dai-cells-v1-1-10b05e531979@ixit.cz>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ6CQAxA4auQrm0yUwR/rmJYjNOqNTiYKRATw
 t0ddPkt3lvAJKsYnKsFssxqOqQCv6sgPkK6CyoXAzlqPbkTGr+O+wZtmBIjB8UofW/Y1uzFUZR
 AByjxO8tNP7/xpfvbputT4rjdYF2/Ncy9x3oAAAA=
X-Change-ID: 20261209-sdm845-sound-dai-cells-63d1e02cea27
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 phone-devel@vger.kernel.org, stable@vger.kernel.org, 
 David Heidelberg <david@ixit.cz>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1317; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=W/DMymWmErmJ2FFImVbZjX1Q5Whh4Wf9doT6Msw3Mrw=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrGcr24pw7eHtK/RarfIRRUUF/94YPrcwoMwkn0
 N9vNbEX5TuJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCaxnK9gAKCRBgAj/E00kg
 cldSD/9xmfJhhBMmgtTN8mv7TDOX7dSALF6xtpJqPYAIZJCYlnnRoaHF3OulFzlSxP4virsjdt1
 dCDvSKF0ahdqTqHgvmx8eRaQX6lLgnHQ2WoEBZ0Mgy6wApT/GXFEmAI5I7RBjDTnl2dZToXfNv9
 iCD1JYhDB9hj5A3NYy+nCdnRqAyOub+3wPONxeBa9jMgAcMSd2uoMXGFQwKmUgx2/oPf9f01+7m
 M0nsGIjX3g52IL7GfFhw6c5OIJ2px64ODCInpL9IqgLdPLAgtVuHwtVUypOOjWufAV3KHp1B7iN
 3/2VGO7e0Wau8hMFqMx8ofjYn4/+1UiLOB5QVldAezmw7eguGqtKs5jmpNIdKQas3n3RSrHNB0C
 Io1m4gpjTH2lCecAEGdzSmSJk0Nq0N5MTzwfuVawVTxHyUeGOXWOxOeVozAeNRWdqIRbfnqxQIJ
 1517Bic2Uyrwol6sazQzlmIh41R2yo2QGFJj4s18g0g4e3wZTqFsI4cxxH0tl7Rs7wOQxg7ZSJm
 0ml7rg3z908sd/R/DrBCpDZyAFCeXvrYm4u9w8glLc8tqKFVb8Xa6TDhoD54se1+Bl8JIOqs2eF
 tOw5B+h0rmxl3SCJABiXYn3rt4haXCVEPlP3TvEuulCwz7+loXzipU6AP0r/yCAhVHvwUjY1q0l
 3ljtPDfD9l9isjg==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz
Content-Transfer-Encoding: 7bit

From: David Heidelberg <david@ixit.cz>

As documentation says, every DP output (excluding eDP) has audio output,
thus must have #sound-dai-cells property

Cc: stable@vger.kernel.org
Fixes: eaac4e55a6f4 ("arm64: dts: qcom: sdm845: add displayport node")
Signed-off-by: David Heidelberg <david@ixit.cz>
---
 arch/arm64/boot/dts/qcom/sdm845.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm845.dtsi b/arch/arm64/boot/dts/qcom/sdm845.dtsi
index 97897dd1ecf8b..c69fe753fabe2 100644
--- a/arch/arm64/boot/dts/qcom/sdm845.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm845.dtsi
@@ -4744,16 +4744,18 @@ mdss_dp: displayport-controller@ae90000 {
 							 <&usb_1_qmpphy QMP_USB43DP_DP_VCO_DIV_CLK>,
 							 <&usb_1_qmpphy QMP_USB43DP_DP_VCO_DIV_CLK>;
 				phys = <&usb_1_qmpphy QMP_USB43DP_DP_PHY>;
 				phy-names = "dp";
 
 				operating-points-v2 = <&dp_opp_table>;
 				power-domains = <&rpmhpd SDM845_CX>;
 
+				#sound-dai-cells = <0>;
+
 				ports {
 					#address-cells = <1>;
 					#size-cells = <0>;
 					port@0 {
 						reg = <0>;
 						mdss_dp_in: endpoint {
 							remote-endpoint = <&dpu_intf0_out>;
 						};

---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261209-sdm845-sound-dai-cells-63d1e02cea27

Best regards,
--  
David Heidelberg <david@ixit.cz>


