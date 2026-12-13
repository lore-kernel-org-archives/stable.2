Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148515;
	b=Q8+25Lk3WcYTuBGPEtf2+wOnrw/6Gw7VCu3phDTjNkW02IMW1zL7LiZJ57uq8uVpODIq
	 opoeLkAKjv/2eozuJJE1kijKf3aovRd9uPBbZJVDpL5uqn5Lq6a21nsAtayzU2U9lRYb9
	 ME1bqX0WFhc1B3DejZ7sWYGrFEfHoBXj6/6mghtJLEbwJx3a8Ar6Laqb7ELn9K+7uJYq9
	 82x8UEcaAv7kekycIjRtsfcCteAaNa76Lq6kTCUBK+oIjzlHCwi3MyVqevmWeiQmDVrK3
	 3xy5u7dUESEcAcaPVG4tVfSDOIa+Em1Te4YJxIhDwe82YveljsyExfphf3vdor2KJgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148515;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=N/Yclf98wz81d72aTVc9bLi7tZABV/qA5OAGmXMYLzs=;
	b=wiWFAjpeOFeK/0q+Y4q3s9I3EU0An+RTZg4HHybY6F7DzC5GjLa7YMcHtSAwuB9j963V
	 83G9gx73OhDHenybT0aozHABWuooBwPQFr0RVg1yUXB3Qmgwj8aeIp/+VIqAIM1dxL8Tv
	 wGdo+Ux70wqnMCPpJMGKaDucW85xvjYDrbp20VldXQC/SF97Ke2iYb0TcATEocRzDdF8U
	 ZBojirj4ZvuJhuDzfxvkcvVCSFJcNWoUzu60cGrrsRxZk2wTdBL45Ry+qxocZCSOpvB4w
	 0AzdauH7aPWS07b+mVJicoXiqCQP3fzxwHC+UiCC42URUc+1QWoVKn9+VR/Om6YKTpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XJL+Oomg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=czsHdgWs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF24F606A33B
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 07:55:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF24F606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XJL+Oomg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=czsHdgWs
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIb088829608
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 07:55:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=N/Yclf98wz8
	1d72aTVc9bLi7tZABV/qA5OAGmXMYLzs=; b=XJL+OomgEa5imPd994mF+h0qnhF
	uEXBPKhnRWemfHddMxFdksIoc9YvXu0wqbFNTVjFA8orAc6REkdde+NCTkHKzdQw
	erIQUfkDezXLD4AjxR3Jr2oWrBkpgn5WIwGkTDYg12pzoZXYViK64M/TdKjH8wJ5
	GGRAHTuI5Q4nOQrz8Fa/F5MVQygYcm8TiMyHE0719CMxzlnD1IL0XxrHiGB3Jjtv
	vVJa9KT4fVKQiVip8jhF4FUe9dZ79u44dkCxAnXXjnEz31UoXZyGud9KN7OtRWG7
	O3qSXCZJRwwe5aUZaXwMzaU5cUO44wNu9IORy+6B5P4nk93qz+HjSAtWMdA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfha9yg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 07:55:13 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-341eff9e381so5444234eec.1
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 23:55:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148513; x=1797753313; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N/Yclf98wz81d72aTVc9bLi7tZABV/qA5OAGmXMYLzs=;
        b=czsHdgWsLFe+tN2lSVf0Nn/m9KcThBmKOwh9eS/rEnpvakcU717tuTHMFQT1SrA15D
         rGYt/Jw+fV95RPAxunrEYUHnpIqZVHyD6uGv/MjFP90lmyNUwOxcgxuc884qMZ9Mgbo+
         gUPRHHsnADR96YfZwBtLcea3z7xw8vQguuHWh6x6q5HKFfgsmGa74XOuWplEMtF9X97C
         mu01vUnmMZ6RlyCGyt+lL3S3beMo/FrnBtlVO9cfSKbcaZj75Iz3DvaZy0tWrzgIC8YS
         jwSvsoM7J2YR4SQ57iv87ffp/AEMMFJ3zhAUD38KIR3pxT0iS33CQJS0WVfos87YvW2z
         fRcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148513; x=1797753313;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N/Yclf98wz81d72aTVc9bLi7tZABV/qA5OAGmXMYLzs=;
        b=xvVTC25GdHPPGOu4b7BamCV8aL/Cf8swtfHOBt3x7gNSJ/rFn5bz5lG8rnXAB7DFx0
         CK8jaw1LN6w5drvE1KISnv63tmjFhaa8vf/uzJ45Hy5VIVkfrG9Q1v6WPJPsNX2qarut
         iEZRchQ/ZBcqoOs9Rj3RBcTjWCsV7rUPqKEh5S6L+aKHHPp0G/GqBYPO9ECko93S10HT
         HEHEC+MyzTni1INWfeqYRYkfhbUL/LrOWypHC67v6DQzzL0/16CRo2CRDnmu1/zd9ukJ
         6GPDrKeSZd5iruiNwpIfHdLn8eqKGR8aEYb9RdHXNsLgnzzcOmKXwCvtI4UJALCMNizj
         QvLQ==
X-Forwarded-Encrypted: i=1; AL+hErFq4SCGQDYS05rEp6IbgUIlMqMM52ctapiZxwAbq0gK0CzU8v5QcQ8fq1+S4rudPLUk0Q9D9Ug=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRWVsEYzro3a2lSasW0EA6GJcf47RgQ9laVigBiBx0vnQAObKo
	BLJSW8tYuTmDVpKuTn6sDLsaRv7nD+jtDeXp5cfXy98nddAKZm9q1uriJbwS7k01YG7ImL/Ct7M
	SmazMwuaKwPCa92QdGjVRLOUqydLxbVLx5PHpRpkphjImnx/r86M/eGfJa6M=
X-Gm-Gg: AZFdTZdzJrXDth3J+h4w8RHbPW1JmDOrs1rl4N/eoVhcmHCJjOJP42+0FrTVW7DMH0P
	BpW5zWmAB53KKF6f5gMyOmZ2zDQcQyhORuHEbo2euplMoEgu9kOQFLGulI4aL5yPwSnkA/Nrq5+
	RkfU/9/0B/75/4GmMNxYx42dQM9FzscK+vAYTWLka0dNzVRqIfIMXY4DWjer25N6hSkFUsiqsKs
	9n//ZGVZmr2IJeRcpe9dFj9/c/g2WIr/6WCtLXfDF2cAWYljZQ9YSdaJRq+RgA7JVYm5FFtVw99
	aLZQJ3iD0VyVa7adcZ/W4ePN8uA1hi7iE8+FAgiXTPvrt8paBV+czQd2BuUF+rPNw7gtahN0Qcc
	xnWYI1ExNRUpNTipoiI60kyym5+3t9h6L3UNrEgyI9aMDvVUabEwtOlfT9D0/l+H5dSQbHBbwuI
	i4uNiMs3iohZU6AnjJDWV7VaM3u07PHCj0u9A8sdTtwT8=
X-Received: by 2002:a05:7300:2d07:b0:387:db0:ed7d with SMTP id 5a478bee46e88-389fc9487bbmr3545977eec.15.1797148512686;
        Sat, 12 Dec 2026 23:55:12 -0800 (PST)
X-Received: by 2002:a05:7300:2d07:b0:387:db0:ed7d with SMTP id 5a478bee46e88-389fc9487bbmr3545952eec.15.1797148512224;
        Sat, 12 Dec 2026 23:55:12 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm27465322eec.14.2026.12.12.23.55.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:55:12 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>, stable@vger.kernel.org
Subject: [PATCH 02/14] arm64: dts: qcom: hamoa: Fix fastrpc compute-cb reg values for cdsp
Date: Sun, 13 Dec 2026 15:54:29 +0800
Message-ID: <20261213075441.37369-3-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfXyfyDg6khCUen
 8Eoxhn0KjlZD1EK3vRE3nlFT2mhzqRam+fREtcliP4ReuFPlHuj0aISKERtwVJI28XnGNqqatwW
 M3GPNPKEBiK+DpKMZe/zeVXCzbVmLVQHk37E5skcu+imdtLCwFsVgj9ad71cSpPMTT193r7bg2R
 TEvWeTNJ/JdU3uMzXViNncQyum8UZyvstt/FavLMsqD41jELuyhaIsZRrenFVl5oN8TiLvlhg/q
 jKBzF81dGQ5xgTReoSnOxJKOi9yjt8MUvh3C7NFpXerBmrexVj/dgrlyXoWtcFB2EaidaE+LrdN
 CzHP7pIxYAEGjO6Rt7Fm0RM1BIa0WjFsimsxp41yimJirDaFJSG0doRNJTFJMHvmCF5cM8POfmj
 2citk6qzSxw9kbKLErk4t65x14fdq1D3qII/zxl93XbBKddVQ0khfwB4RLiHeVMHWfq/PEwsy38
 AeNXyN7P3p7b/Q/PZcw==
X-Proofpoint-GUID: oOCLGwxSj8MWemNv4E9Hvg3uvU0MmoOo
X-Proofpoint-ORIG-GUID: oOCLGwxSj8MWemNv4E9Hvg3uvU0MmoOo
X-Authority-Analysis: v=2.4 cv=M6nYuCws c=1 sm=1 tr=0 ts=6b1e4f61 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=y7_o24euCNJqdBkyqwIA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX21l0JH5utvb2
 SnTdKuoXeCr7iMi66BX6TANskoCqwMLDmCC1Pv1UhKIkcVt5IH7HLatrR3hp30JziFIcsPOzEYI
 JvEUVEsfZqXqnTrLVfFXxT0W7b620q4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130031

The reg value of a compute-cb node is used by the fastrpc driver as the
session SID and must match the context bank (the lower nibble of the
IOMMU stream ID) it is associated with. In the cdsp fastrpc node,
compute-cb@10 to compute-cb@13 were given reg values of 10 to 13, while
their stream IDs 0x0c0c to 0x0c0f belong to context banks 0xc to 0xf.

Fix the reg values to match the context banks and rename the nodes
accordingly.

Fixes: 653f0a1e7d61 ("arm64: dts: qcom: x1e80100: Add fastrpc nodes")
Cc: stable@vger.kernel.org
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hamoa.dtsi | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
index 7d540e839452..c8b754831f56 100644
--- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
+++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
@@ -9292,30 +9292,30 @@ compute-cb@8 {
 
 					/* note: compute-cb@9 is secure */
 
-					compute-cb@10 {
+					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <10>;
+						reg = <0xc>;
 						iommus = <&apps_smmu 0x0c0c 0x20>;
 						dma-coherent;
 					};
 
-					compute-cb@11 {
+					compute-cb@d {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <11>;
+						reg = <0xd>;
 						iommus = <&apps_smmu 0x0c0d 0x20>;
 						dma-coherent;
 					};
 
-					compute-cb@12 {
+					compute-cb@e {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0xe>;
 						iommus = <&apps_smmu 0x0c0e 0x20>;
 						dma-coherent;
 					};
 
-					compute-cb@13 {
+					compute-cb@f {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <13>;
+						reg = <0xf>;
 						iommus = <&apps_smmu 0x0c0f 0x20>;
 						dma-coherent;
 					};
-- 
2.43.0

