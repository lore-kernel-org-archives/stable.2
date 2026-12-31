Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.206.34.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798702680;
	b=t+bz1VUJVmO+sEzquv5DnF7iXGlRydyIrVe60k6GoCjDKGXIpaKE7ClR2NUC6GrxzSSJ
	 UwWGSwsdN0yM8UwNwV8e1Z67gokfSLdZmQw7TPfJd3XMokczln8LQKv0D/T5v/SivqGN7
	 5iqhWzoz4h9MOSHPXA5nR/OwUjV7+Toc7ud1oAMEd8E9zDaSeVmOd+CueY9sj3etCBANt
	 Us91F8ZEpC+3nsT5O2HjN13OGRUoGmeYY1BSfro3i/Dz0M8qF/g8qsm2plkfznTF84Wlp
	 Pn4e9oq6IHblreTqNWNzJ7kS8PKOKld+F8ikS4fa4rDMRkbQ0CIy9/xKaXt07OGQs9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798702680;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=e0ra7OQvZOskowFRHicxN/pracZ60kW7Maq6UmCn74M=;
	b=4gHYA896NUM1j+lgj11UHFXOvnfxs4baTLPv8g345OlQJTWtklH+ez9fXcXiNhRHHd+n
	 hUTr3V87K6/uDrhbpxwNRNIBeUjemyuFPJEUvd+uzNXt3F9f3XghNqYuldRGPQ5MXpBhD
	 x24h088bQ90oYnrwz7MK9ZjqyuECz/0s6GqSKBYRKmqeM/La+qIctyn+ZCE7pUsvPBg6U
	 UbAUFNGsG9GPMgWUWumLenJ+87GRga82veiRkuzlc0CbMgX9zR2ZG3DyQYk6RJc6QBtXN
	 kLOD+mwe/TyvgLAU4NMqrKb2Mzjax6OG57cUtfVeMmhbeaAUghGBOJfG4JGj04QCdmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.206.34.216
Received: from smtpbgau2.qq.com (smtpbgau2.qq.com [54.206.34.216])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8705C606A31F;
	Thu, 31 Dec 2026 07:37:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8705C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip4t1798702668t05b1d544
X-QQ-Originating-IP: e8LMEoZof6kMgVafzFb03ydBIMTixtVoJjsUCMXxGIk=
Received: from [192.168.30.32] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Thu, 31 Dec 2026 15:37:41 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 5749175894093995126
EX-QQ-RecipientCnt: 15
From: Xilin Wu <sophon@radxa.com>
Date: Thu, 31 Dec 2026 15:37:38 +0800
Subject: [PATCH v2] arm64: dts: qcom: sc8280xp: reserve the Audio PD remote
 heap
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
Message-Id: <20261231-sc8280xp-audiopd-heap-v2-1-6336208351c1@radxa.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNQQ6CMBBFr0Jm7Zh2iICuvIdhUdqp1ETatNBgC
 HcX8AAuX/L++wskjo4T3IoFImeXnB82oFMBulfDk9GZjYEEVZJKgUk31Ig5oJqM88Fgzyogy+5
 K0pZVoyRs2xDZuvnoPtofp6l7sR732G70Lo0+fo7jLHfv30eWKFFVJLTtLrWu7T0qM6uz9m9o1
 3X9AljKq5/MAAAA
X-Change-ID: 20261230-sc8280xp-audiopd-heap-e1b921f368a1
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Srinivas Kandagatla <srini@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jianping Li <jianping.li@oss.qualcomm.com>, 
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 dragon@radxa.com, stable@vger.kernel.org, Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2877; i=sophon@radxa.com;
 h=from:subject:message-id; bh=TAIEpDIJhVpqpZrnc0IexklC1H7j12/se2GtqEPpiqs=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNlmbG6nJZ3Ud274E75nyirP4y3e1+aKH3nh5n59k6fHN
 c21byr2dJSyMIhxMciKKbIoxDPMZa/MvfZUrFQPZg4rE8gQBi5OAZjIoYmMDPO+HvuR8Yw1eM59
 tc9WczzMQtwWt/An67y5OUV1+vS3kusY/ruaH9/fYWATtSdKuVmRVya0ztDoX84ssXkzVh3TfVK
 eyAsA
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: ORqNQdnYjakCZkr5WZUPcChqhj/Jn8cFp8RsHRlEC9gvy5uwuh9tLHa2
	uGGAefz10MHUQkXfINwT2Qsrw3rSZ8/UBq+B0xYPXi7T8bmnseYqY73UTeGHAW681di7Get
	ZiicBKL9y/UWB/zq8m9g8lYbJtqRBo4A0vNoyjIyjqJaYjt7avHW/apVCNZRGw8YFuMLtWF
	r6TS5Gczi4add9hfd0YRn9ge/RSbAVt3E0UbIaZ6EOOLK4Z9hEK+6SWPa7glPHsMKVJ6Cxo
	uVY8yVyloN2+RGEonK5ku/zuKzPyOQh6Uxz1EOjQkJadZDFi9/vMI88OSQf9nvXSmVy5MXC
	QMZjnmYw/vL46H3aHIQ1bV0NOMuZE/C/nt6/mndvY8v9c3F2242QnnmILdZUjK5BxdrFO+w
	mLwClmQoN/QUUgTETu3djgims/D788Q9iCKolm+afY6IVbAceOesSwhtJBBGHlHgNWjn+rS
	6IDBIVWyDO2x54ibqoNV/ligDlw7dUW3sDH11oSovyir+ebnDCjkb/VIu4ytBEnsBDhlGkx
	5dgEeaOI+HPnb2xnyrtYMCyaJsL3tqqFn3zEokDJAsnc95zZGazqg7lbAPkRV6+2ewp76GX
	TF9AumqtM9fYsBL6rfJZ2aQioFzhKsgtb2o4oBxTNQtbCNCM0jI5OptUlgFbfAZsfRV935N
	N8Fx2ItQO9QQBEcIbOgrDi6bBkRxE3ErrgirvdO+cfLGZyYGCMzegfUKd1IE75b1ZCJhh5s
	LsAwJVC1P7JdIli5MMSvkxNmBDH8taiGJ6m23rh0rIBUSrQ/M7bt1BomwrDSxO8XSXYyQwP
	KGnRiHkaDpfwaIKUlmPWPd5RHS1FuXiioxU0peo+5UM/7J530r6YJ06zcW9CyBVk8VuzcIq
	05/3pwCa0Z16f++VcFnclzZ0s6bCZmQKLMRNnfQZzPZdIGdnDsJ6sup819gNSFWJULHhHD4
	0OfIy2cgU3mwXOPWUTh1I9MijQAhg3/ha4aoMcS9RdhV302Tzhxi+tyZ7MKTuNJU1Etc5ez
	GAn4R/daZELrXVCgUfv75/D36Dzs+qehYsGBYihw==
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-QQ-RECHKSPAM: 0

FastRPC now requires a reserved remote heap to create the audio
protection domain. On SC8280XP, the ADSP FastRPC node lacks a
memory-region property, so adsprpcd audiopd fails with -ENOMEM.

The firmware reserves 8 MiB at 0x84a00000 for the Audio PD remote
heap. The device tree currently includes this range in a larger
reserved region starting at 0x83b00000.

Split out the heap, retain the no-map property and reference it from
the ADSP FastRPC node.

With memory-region alone, the Audio PD starts, but loading the FLAC
decoder can reset the system. Set qcom,vmids so FastRPC assigns the
heap to LPASS and ADSP_HEAP.

Fixes: 9e47ad9c562e ("misc: fastrpc: Allocate entire reserved memory for Audio PD in probe")
Cc: stable@vger.kernel.org
Signed-off-by: Xilin Wu <sophon@radxa.com>
---
Changes in v2:
- Set qcom,vmids to LPASS and ADSP_HEAP as suggested by Sashiko.
- Cc stable as the FastRPC change was backported to v7.3.4.
- Link to v1: https://patch.msgid.link/20261230-sc8280xp-audiopd-heap-v1-1-a620cfb57c7f@radxa.com

Tested on the Radxa Dragon Q8B and DragonStation 6 with a 7.3.6-based
kernel. With both VMIDs set, the Audio Module Database (AMDB) loaded
and unloaded the FLAC and AAC decoders 21 times each on both boards.

Codex helped prepare the patch and run the AMDB tests.
---
 arch/arm64/boot/dts/qcom/sc8280xp.dtsi | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/sc8280xp.dtsi b/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
index 6b5d4a065c5f..06a25a46fe5f 100644
--- a/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
@@ -13,6 +13,7 @@
 #include <dt-bindings/clock/qcom,sc8280xp-lpasscc.h>
 #include <dt-bindings/clock/qcom,sm8350-videocc.h>
 #include <dt-bindings/dma/qcom-gpi.h>
+#include <dt-bindings/firmware/qcom,scm.h>
 #include <dt-bindings/interconnect/qcom,icc.h>
 #include <dt-bindings/interconnect/qcom,osm-l3.h>
 #include <dt-bindings/interconnect/qcom,sc8280xp.h>
@@ -626,7 +627,12 @@ reserved-region@80b00000 {
 		};
 
 		reserved-region@83b00000 {
-			reg = <0 0x83b00000 0 0x1700000>;
+			reg = <0 0x83b00000 0 0xf00000>;
+			no-map;
+		};
+
+		adsp_rpc_remote_heap_mem: adsp-rpc-remote-heap@84a00000 {
+			reg = <0 0x84a00000 0 0x800000>;
 			no-map;
 		};
 
@@ -2970,6 +2976,9 @@ fastrpc {
 					compatible = "qcom,fastrpc";
 					qcom,glink-channels = "fastrpcglink-apps-dsp";
 					label = "adsp";
+					memory-region = <&adsp_rpc_remote_heap_mem>;
+					qcom,vmids = <QCOM_SCM_VMID_LPASS
+						      QCOM_SCM_VMID_ADSP_HEAP>;
 					qcom,non-secure-domain;
 					#address-cells = <1>;
 					#size-cells = <0>;

---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20261230-sc8280xp-audiopd-heap-e1b921f368a1

Best regards,
--  
Xilin Wu <sophon@radxa.com>

