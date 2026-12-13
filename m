Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797194218;
	b=dpMxoQ8GaWBkxnbO6YLpU4yPxh5Ab7m3qoINhaBgi/x0QS/xgVNJuxGm8XEPwDK6gdmc
	 +wWkXX97roZsDvt/4I2jwNXbPJrLIrpMBWwK4cmx4AGHv068hKZyQkhTpDp7cjWrRvfSt
	 31DaSQBeULg2lCT6N11GxDNdPg3n95bI7DvUhRagUZ8Mz0yuZKqTNWKjAaqaL1vEYsa/M
	 yE8cEvjawQOzVd03MPWP9eq+wvtURTHhJbdyWqFJkVb60d2fErBrhz5E+vVFUVs15YKTH
	 hCZxeq+Bpq230AgY30ioNpiI0a2M29eYesR/zrBv9SAAiYvz8j67YFWn1rqmJZ3X7qg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797194218;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8zoLXc727I/5PIbQxKuoMYZjUJTJMGn/eff5IgTGquo=;
	b=c9Q6JEWgpiLzAs33xzAYo/BIHrjIlMVSfT9NotAfncWQCywUMh2xszSz3WX2cBAHSuOY
	 UCPYRAy+z4wgtzUnE1jTbkfMIRKl6Hk57MyFEKei3d9KRohFQvl1Kbtu43VWGVEv9ITB9
	 rLk4burshxZR4Y3tm4s67YbylkjYQ/IldOwvsHTh2VqgA1Y1e35+hKbQocDJO+Lp2JfMa
	 CHxaVwiz2ZtAJzv6en9Xt1+uDJZBx66ijmA1IX9sc0Gm4Nmte+2BBdUHRqxZa0dkaMnUu
	 hqQQXZ3Uipd3UoGkHhx3qoqa/OCD6lg+gCHkEN0UG/aU22Eer+W7A6EHvssPJIwGgWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y6to5Epp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 990C5606A327;
	Sun, 13 Dec 2026 20:36:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y6to5Epp
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797194218;
	b=O82tJKXjO2Ahzn/jzzI9MmIAq/sXufReYyAiZmHDkETPUiA0tdPQNpg5eEtIdaIyCwZx
	 tRMEemQzsIsfWfzcRYaae+0VOsFo4U5Z9YwBqdz0o0ZuqUSEA/n7SirxFutAWVSD7BKUX
	 Hbv1dUptFHvlmHPvU4xe2QZbZr58qg2rpXRJ76hNvbvgJ8YZnfH8Rfg2hRJXNKq9gNk0k
	 R90XXO/Yp7orWRV5W3xz1HqZX6P+9/TsVHPxnI/f0/4GAjttKY5Suv6Fni/ZyS6EuVYjZ
	 lqGyrmf/txL4MXCqM+8eqlcgZQ4VgTYQjE/wD6opEqf3kbtbePFfVjs6QCJtV7UBScg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797194218;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8zoLXc727I/5PIbQxKuoMYZjUJTJMGn/eff5IgTGquo=;
	b=FGj7rosywbpKBJpq5LVzjgk/gIKH41cDCcRwb6AH8w9QIa1zi0/vM2ax6rgHpGfd4Wky
	 /AXD3sTH8chDlfBNfuJjFJ/oONIqY2dMfeCrQsywuHOCf4Davb9teJaaY3rrrdAyeajkY
	 DNaPhdT68mHdZZYYW/cvpxT25vAySB6lPxrDqcp2gjg8jr8FfJVB1YA568C2nUnqy9MHQ
	 z6Q9u3lXHVdbNR1x4crUGHDVu2I+zEomaGWcZgFIyKlWEWZFVXKIn67v7pX2nqdHyQ1Rl
	 k4+eFigJvgwISM//49ljF/6k8/hEboNlCQ3bmm57AR7iXr/BnAO6rQQLEhMHsOIv7Zw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C2BBE1F00936;
	Sun, 13 Dec 2026 20:36:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797194218;
	bh=8zoLXc727I/5PIbQxKuoMYZjUJTJMGn/eff5IgTGquo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Y6to5EppfBq/nsRLxTEP+rhVEax/p4wPex88LkMJYXTeREExwYiFOw4LVV2HxKO7v
	 iB12XUXNYzq4fXu3tW5rJGt7eB2sLd8PX3uuS97kbbXFykt8Rr5s/zddJy6WgCjB+C
	 ySMgJn5uZQarwsaFO4tjKp6IzjWyG8qVksuPylS5zWRscSzJZHYi43wnskhvoRtz0G
	 61/lsd/xYTFh+pUqzVKpD0c3Ci4VQMI18tCmO8HuQukv9MBrda5XYQGpcWogz/Tb23
	 dUAHW6WZLLXxlJytj0yG9+dSB87t3iJWBqS4a1g5udeb1fXOttMLDsCKMycm8TVAqg
	 vlxWbhYGYQOeg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5015953697;
	Sun, 13 Dec 2026 20:36:57 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Sun, 13 Dec 2026 21:36:52 +0100
Subject: [PATCH] arm64: dts: qcom: sdm845-oneplus: Enlarge CDSP memory
 region to 9 MiB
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
Message-Id: <20261213-oneplus-cdsp-mem-v1-1-c386559e11a0@ixit.cz>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrB1oJhC0VxEXNo46pcaQqaUg3
 t2oy7f4fwPlJKzwLDZI/BOVJWSYsgA/dWFklD4b6EHOkLG4BI6fVdH3GnHmGR252lPVObIWchY
 TD/K/lk17W9fXm/33/MC+H8AjOvZ0AAAA
X-Change-ID: 20261213-oneplus-cdsp-mem-6269c28a6233
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Casey Connolly <casey.connolly@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 phone-devel@vger.kernel.org, stable@vger.kernel.org, 
 David Heidelberg <david@ixit.cz>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2650; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=Hph/YtH48Go6Sd8ki5ZvGI9kgqq9l81S7PZ9iZCz8yE=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrHwHosawWGdVTjMGMVFV8HFAwE3sDiBayx6a4X
 zzwJ3HfgJCJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCax8B6AAKCRBgAj/E00kg
 cjkND/4491QMPja3oPOXj8oaxNT1v7ovrlYntdJNIBhbU5b2CgADROYdRtsn8SDPIZihMSMlVfk
 BSTd06rGmO2QQG7jY85z7XPkJDP2pt5EcbbzHiiglXZQakkX1fkYKrwuWPXbSnPq0vxDKHyHU+S
 ObO+Tb1rKD2+MoUa8ImHxHZZO9zCtxQPbUUWr7XLfl8+et2eDVUY5zJescWynjQ9EVyrpEGNYrl
 OX2NLaCeHz13lUwHEO6w2zWgjk3sUS35N3aGfIbW9is5cTTnRubdqmfJslAO2Xy8gC7ddazqxSE
 9NvGOK0VJpq+nDcqoFvUhyz8260imdqIXdR0snnqUCbp4NMRV0UbR7S6AlYTQUAk1E/j5mP1xGp
 YAx2mAPQnOHsZf+yzJis73PULGOZLm0cAe56iJ3U6reooypyA7woTIrkkrdlefHTVc3aFd5FQOG
 XP3A+X/ecpsbr5uUcM+3fva+XR3f7NkUe3VY59fKaKrFa62VSJNYMkV+KcI97SPe2bJ9h2LGk47
 ef1zxG/K8ZigNNrJSIGQcMMS7H24VpG5oKLNwKQJQxZ9DFA2lh/6DTdD2FyVctNoICBy4gPe+iP
 GSI+SEWdrIvCVR3rTSQEO9wNgrxhdsyVgjDnJ3/ywIuNyMhYv5Jfh5aZpPp/NDc6b5RXBiS4BqE
 qxHzjOhyr64rmJw==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz
Content-Transfer-Encoding: 7bit

From: David Heidelberg <david@ixit.cz>

The OnePlus 6/6T CDSP firmware (cdsp.mbn) has LOAD segments spanning
0x95d00000..0x96600000 (9 MiB), which exceeds the 8 MiB cdsp_mem region
inherited from sdm845.dtsi and causes CDSP boot to fail with:

  qcom_q6v5_pas remoteproc-cdsp: segment outside memory range
  remoteproc remoteproc1: can't start rproc cdsp: -22

Override cdsp_mem to 9 MiB (0x95d00000..0x96600000) and shift the
following mba_region (0x96600000), slpi_mem (0x96800000), and spss_mem
(0x97c00000) regions by 1 MiB to match the downstream OnePlus 6/6T
reserved-memory layout.

Fixes: 288ef8a42612 ("arm64: dts: sdm845: add oneplus6/6t devices")
Cc: stable@vger.kernel.org
Signed-off-by: David Heidelberg <david@ixit.cz>
---
 .../arm64/boot/dts/qcom/sdm845-oneplus-common.dtsi | 24 ++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm845-oneplus-common.dtsi b/arch/arm64/boot/dts/qcom/sdm845-oneplus-common.dtsi
index 4996ce24fee36..bb4f0faa940fc 100644
--- a/arch/arm64/boot/dts/qcom/sdm845-oneplus-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm845-oneplus-common.dtsi
@@ -14,17 +14,21 @@
 #include <dt-bindings/sound/qcom,q6afe.h>
 #include <dt-bindings/sound/qcom,q6asm.h>
 
 #include "sdm845.dtsi"
 #include "sdm845-wcd9340.dtsi"
 #include "pm8998.dtsi"
 #include "pmi8998.dtsi"
 
+/delete-node/ &cdsp_mem;
+/delete-node/ &mba_region;
 /delete-node/ &rmtfs_mem;
+/delete-node/ &slpi_mem;
+/delete-node/ &spss_mem;
 
 / {
 	chassis-type = "handset";
 	qcom,msm-id = <QCOM_ID_SDM845 0x20001>;
 
 	alert-slider {
 		compatible = "gpio-keys";
 		label = "Alert slider";
@@ -118,16 +122,36 @@ key-vol-up {
 			label = "Volume up";
 			linux,code = <KEY_VOLUMEUP>;
 			gpios = <&pm8998_gpios 6 GPIO_ACTIVE_LOW>;
 			debounce-interval = <15>;
 		};
 	};
 
 	reserved-memory {
+		cdsp_mem: memory@95d00000 {
+			reg = <0 0x95d00000 0 0x900000>;
+			no-map;
+		};
+
+		mba_region: memory@96600000 {
+			reg = <0 0x96600000 0 0x200000>;
+			no-map;
+		};
+
+		slpi_mem: memory@96800000 {
+			reg = <0 0x96800000 0 0x1400000>;
+			no-map;
+		};
+
+		spss_mem: memory@97c00000 {
+			reg = <0 0x97c00000 0 0x100000>;
+			no-map;
+		};
+
 		cont_splash_mem: splash@9d400000 {
 			reg = <0 0x9d400000 0 0x02400000>;
 			no-map;
 		};
 
 		/*
 		 * The rmtfs memory region in downstream is 'dynamically allocated'
 		 * but given the same address every time. Hard code it as this address is

---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-oneplus-cdsp-mem-6269c28a6233

Best regards,
--  
David Heidelberg <david@ixit.cz>


