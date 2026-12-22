Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953464;
	b=DBIubHNGacNo8tbf/ka0JyE7XQ+QoKsOQAw4X47yxbPUaOpT/i/li1yXAN0FrVLWbwEf
	 GYRPxoNx/zBb55uEnKumkUhhusaDqWUZwcrrStjltE74tqywax4ZAk9J4PBHFVLDpTU2s
	 KHcQECugnYhdqSDOQuZ3IzAGhSOMRzTSGtuxA94YgunmZE1cSV/8j1g3svu+5xYQwFmwS
	 S+2ozfKlBXdd4LIGksvxNlpawAj42N6zd1v3a3jQ46GBRz3UzSWrLQzmuppOtOqZ4x8z9
	 A65E8iTgi1ko74n1hYEOBRQ7K4xiDGJ+enXkp3Zi0zk1Mo+Zj0KacIeWMBtXUq9c0vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953464;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1iCJli4tZnCn7IQ8xSHwyS7xFENtXC9kt71mYl+yJ7M=;
	b=YTFdJIHfuc64CCN80AiE1f/z35NTqzfWhzvr97o6HPV0mIaPqm9r6P4tAzecPwF+akrT
	 74vgFh5dDtMbnx3vPhj65Nlg6xGbCfO4afORs2dlZDyHkPJBFy9F3B+TWlD49bgStmKx2
	 ldstO+Xpbm5khkdh2oX8bn9diUTF7Q6xf+8eePSmQccW53xkKto5JA8fiWGWW8ePc7U44
	 ME47gWHUuB+e+ru1s/zpv2NNoDNwjRellhIjzOfr83CRofUsC4C5uGQUJVJMK/+qWdeSg
	 TC0enp/8NUwCH1BMh1xOCaS8+QaUMGU2UbGWiK5Ke4DWPUgfz2HBDNO6byzFQ/B0OIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FLka3GKh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="E/M9ls8L";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAA68606A33D
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 15:31:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAA68606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FLka3GKh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E/M9ls8L
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMF6Nge3584542
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 15:30:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=1iCJli4tZnCn7IQ8xSHwyS
	7xFENtXC9kt71mYl+yJ7M=; b=FLka3GKhBv0KiMTSAj6Y66rx3y+lX2YwevhSmS
	kdERDOKQxibwFOAd3lczinHVKpJL0I/na4laYxHR3MsMDWj0zdjp5gXunD4CAOtY
	FAbBQOu3ESeb5L11LpV/DTnih2+sefS86nWRDiQ1v2ewaGVFz2ZaNPthlLQu+qWU
	AyfPbJ6iM1Vag9Lso9AFLf+ej0ZxVjAO6W1kKKZPghn5GsC5bBjaLgwpC8BHSYiP
	6l1n8ajGwCWOeZYUA9hWeWhw+cxE6aayMUeg8dBIZayUuyfXhZvhLixOSJrkKC+1
	7t/HoZu9FcIBmW7IgVaRJpZbD7RFN5meeD/TpPO3mtjgz3Pg==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujb02ww-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 15:30:44 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b903310cddso13205127b3.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 07:30:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797953444; x=1798558244; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1iCJli4tZnCn7IQ8xSHwyS7xFENtXC9kt71mYl+yJ7M=;
        b=E/M9ls8L1EFfE2PKDt5FdiZG4B4tQCa6oRrIIhU7HMRcfnfrhRbtXVUOLAGXTA2EOn
         yKQSC2VuKNDx+pk34ksms2/1PNHOCeKjEXUQiaLjcgMBF6U2lRtYbNUopyuAutqfOqxB
         8bRSrDhJWE1cwi7NVCnkpyL1uKKsHn/yKQh6xFt1vQ/Mf7A2dS9Fk5k710CSXdI0cbjT
         M1uqOddoGSz1pplD39UoFueD6LWzUI4iioBv1Vd52HdQB4n352oFIuJd5kC5ZB332qi5
         oJrc5lGYyk1hxupoyEVYVYSS/stDzOfLX0c2SraBTASuCwRdaGHKJkNQOqLS1d+pKQT5
         gQPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797953444; x=1798558244;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1iCJli4tZnCn7IQ8xSHwyS7xFENtXC9kt71mYl+yJ7M=;
        b=oIjnVZWrLyNqPrpSvhuavzOYgi6nnOd7utsR+q1X2UiW0r6JMf9K5SFoplIxlcED06
         abwekeWn1oqa2cQW72WrUTUre+CZJ8ajNQv9ccJLLlZvq19kr9Z9HUW+mChHsySDS0Uf
         W1Hs1nbmVsSw7WGUa5eP0sSOQECtbuxHZammvbGtWGBe3X3LkdhJ8GTKDIP29ersB5z0
         JJ2hwOc2OH9y8R+Ke/qbSL6xKqtRwwGxC0lfUZzXE+ZIuc47txgqDBn5hqXyAQzExx7B
         s0uN+W4+poGCEmpvtUqPpyRj6Sy50tC4ajDhrYZ+CG1rS/+3Ym93JGlPX9GifGqTs5ez
         0DxA==
X-Forwarded-Encrypted: i=1; AL+hErFEj7G/SwlChOc8DbFcJO8CgZ1/gTw2ha8g3YAy+K9jKDeoBvvnm9yKZ+TweED8yFlQ/0xipQU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDtrwhZW6Dr0dU+ePaQ67D/nD8sLh3WykYrHei8yOJRvockWrG
	TfOTAWQtzrCm8wH2ZwnVHhsCQXQCiBTfrPp3NJM3mPlOMUY5Hg6QYOiSoa57Gv7kszzhN0mJz2y
	0Jh9pt3rIcQKMO0Bj8lUoPyvcpjnTt8ORM3oXMwbqWx31GYZBYwy6wO0jVgQ=
X-Gm-Gg: AZFdTZdUBbuKxcuRy1JPyOhN56C79ujntBDczrbacKDBw2ShziWuvOhcZLpo0W1/WUG
	NEeun/vf8v9Y5X3gOmJVR9FtQgTcmFn7DOLGV/i4gKMbz9UN05s1ftk90V5AYGzU3V63FrA8OD6
	fGs07ySDmyhc89MrDsaGnBLoZxA1xoERSTUrtQc7UMo3E4n5wt35FOCyFe3jTZhUwubR/ekGdut
	Pwedal0BRWqtb9eEzDBg4zYvkVHSojK7ZQqRN+Fbcbj1O4mx9pe+2sQSD/JvPqjV0At6+jFi4cg
	WYPWzEx9AwIKImnsoJxZi42blsxQcgDMdTWn5apBCM/0zMa3HZAfSfczhngrBvQ57pvhyYN8J7r
	DSD0ilLYsTboKYfyOENxc3ifG1PqPx7QCRh1NmNIEEcBuGeqbipUJAf+fgHPHTll2T/uVOb216+
	TgX8h3JnzhAvgdk/9JhCBJnRAHee8GMhYyn/UeO7brxBJalJxaS8tUzeQ=
X-Received: by 2002:a05:690e:118a:b0:680:ae75:6db6 with SMTP id 956f58d0204a3-6820eb3df56mr620707d50.58.1797953443613;
        Tue, 22 Dec 2026 07:30:43 -0800 (PST)
X-Received: by 2002:a05:690e:118a:b0:680:ae75:6db6 with SMTP id 956f58d0204a3-6820eb3df56mr620699d50.58.1797953442994;
        Tue, 22 Dec 2026 07:30:42 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681e8949b64sm3305879d50.19.2026.12.22.07.30.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:30:42 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Deepti Jaggi <deepti.jaggi@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: [PATCH v2] arm64: dts: qcom: nord: add the missing CRYPTO0 stream ID
Date: Tue, 22 Dec 2026 10:30:41 -0500
Message-ID: <179795344121.59411.1885552752422548633@oss.qualcomm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Proofpoint-GUID: BoZtS6ZGmcaYeOR-pWWmJNN0xc7PbceC
X-Proofpoint-ORIG-GUID: BoZtS6ZGmcaYeOR-pWWmJNN0xc7PbceC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NSBTYWx0ZWRfX62mTyVhNrwGW
 UHPoPZ+7sADymQAK6EYBZ3RiinVFRtug8ivJ2VkEUk/ADtiYEgmeuSlGBxEXNkGoUArjg79X3o9
 m9dpj8UbFzTkHVa8S+masonBhzyg4CY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NSBTYWx0ZWRfXyKJLH97b3GTf
 xkbPprB5bLEsf/lmyG+/y9J4XwE2a70bf8ZbTtnL1uqlvaIRGEOLDJ34WllELnAHcMMKyyq+Ze8
 89KIsiUi6lHHBqodVmkyXhtvKp9FMuvPjJtMRGC0eTqWPzeFQcTlxQWZkfrguWUWHF594k9gYtP
 XGT2m1sOQmm2GoID3FUaIVCKJ3Q2yQ80qpclKrLL6OWI4+VDnlPwbGNyjCTDPkeVPqlObUQlkrm
 SIO30vWXP7eSCLkXgpHEpRf3WBIhAdYrZ9jpfcWT8Vf/ywRY7Ko/wX7Q8qXWp0yFsh8jOCEgZK0
 e6cv+I4iZ/EGNNpBjA7eGM6w0TOJm+H7XXNtpJVYkGU+pzleaKSuARUbnFqCeR8TCt+H4TQrCBQ
 7/E3Zi7cknUHWiK4SOjk2zGZh/NPa1PP4dBhflWiv/Ryr6L+7TNrHeLr3AvRe6c1iSQqoy1oAev
 DoCt6mcwwjJOmV7655w==
X-Authority-Analysis: v=2.4 cv=KKrPn1Fo c=1 sm=1 tr=0 ts=6b2a97a4 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=L6gP8EPq5Kji612S18UA:9 a=QEXdDO2ut3YA:10
 a=kA6IBgd4cpdPkAWqgNAz:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 malwarescore=0 suspectscore=0
 impostorscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220045

The CRYPTO0 BAM on Nord fetches its descriptors on SMMU stream 0x1689
while the engine moves request data on 0x1681. The crypto and cryptobam
nodes only list 0x1689, so the first request pushed through the engine
resets the SoC.

List both streams on both nodes, as on other Qualcomm SoCs, so the
engine and its BAM share one IOMMU domain.

Fixes: 5e97460df08d ("arm64: dts: qcom: Add device tree for Nord SoC series")
Cc: stable@vger.kernel.org
Reported-by: Bartosz Golaszewski <brgl@kernel.org>
Tested-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
---
Changes in v2:
- Cc stable, as suggested by Shawn
- Collect Tested-by
- No code change
- Link to v1: https://lore.kernel.org/r/179774152738.10793.9216951725057115256@oss.qualcomm.com

 arch/arm64/boot/dts/qcom/nord.dtsi | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index ed6ef7bdc4961..fc4814f6325f4 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -2183,7 +2183,8 @@
 			reg = <0x0 0x01dc4000 0x0 0x28000>;
 			interrupts = <GIC_SPI 272 IRQ_TYPE_LEVEL_HIGH>;
 			#dma-cells = <1>;
-			iommus = <&apps_smmu_0 0x1689 0>;
+			iommus = <&apps_smmu_0 0x1681 0>,
+				 <&apps_smmu_0 0x1689 0>;
 			qcom,ee = <0>;
 			qcom,num-ees = <4>;
 			num-channels = <20>;
@@ -2195,7 +2196,8 @@
 			reg = <0x0 0x01dfa000 0x0 0x6000>;
 			dmas = <&cryptobam 4>, <&cryptobam 5>;
 			dma-names = "rx", "tx";
-			iommus = <&apps_smmu_0 0x1689 0>;
+			iommus = <&apps_smmu_0 0x1681 0>,
+				 <&apps_smmu_0 0x1689 0>;
 
 			/* It stops nord-gearvm variant from booting to console */
 			status = "disabled";

base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
