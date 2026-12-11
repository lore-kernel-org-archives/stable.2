Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998603;
	b=e6aG+Ez7MhVUgivx/dxChLPInDDbn17GSudh0/66uRpXDZhhS2iHcze990QsJTH3yALd
	 hMmCzCjRFIuULaPhSfIEd3fq20xSs33dD2U8pbneQu3BUbvbzYY2SjRFuUK+q7srW8Ga/
	 GhvWbD1eOFXxfyB9oWzYp83p683l85n+Hm0DtA6WVgll2Q73IfuwUxa9RDuNM4cm6mjyk
	 S+Bk5c6SeWD2T73VR2Xct8QDFVB4De/SWD76q1J0eDi+i1yVW7dbBOyovzBgw+qUBRZ6X
	 swuwg9I/0wC/UpVifJLvGAUm50sxaM4jZjeB4PxLZQhvs/HTZxGqV4Ex9MjrAqFztHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998603;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=OkL8+slGZl8YI2s6P0lH52Oe+l/z7yoj1rxghIic+Dc=;
	b=FB40VTT8XfXQtq11gWYOcQZJSx37VCC9S169RBy0XBpq92+50tQzaCxpWk/UOeq8/9FE
	 ObwNMmRYojoT7rakbxJ9/lAIIVSBG7F7DlfDh/AtIlrwgr/FdJYjuMrflCk4xbror/A4N
	 UMsmU9Tm1DF64xLWYjKgn0t6ZEHwpKd6XgKhoeOrg31lUB/5zNvj5DaBVn2Phmx0Bs7Fn
	 K7Sqjde3EJiIu0DqAx9M3rz36iXN7hSCyPMtBJRXERm1Y0yuMEMzBSdNHRR4bNF76A2oN
	 z+3Cg5Za/0wNDZrGN1jnwm9U1iS7ndDIH8qMqIK+KUJhom3Fi/6Rt2CuyHGKE7Au1/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fh7usttr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CJn+qm8k;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FDA3606A31A
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 14:16:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FDA3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fh7usttr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CJn+qm8k
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pASF074105
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 14:16:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=OkL8+slGZl8YI2s6P0lH52
	Oe+l/z7yoj1rxghIic+Dc=; b=Fh7usttrV671tXaFYZFX9SOse8OYiT0N1fOQkR
	helk+VkuT9i0cm6CEo8AJJqxRN7T+ZF2ZsKv8Niqr4r8At/EqBMOq00YA5Q9U5eV
	ZBPrhpucMOXfXHp6yeTIVpXPy6AD80o1hkunsPB4tDw4tQuoQRVPg2YV23e05eW9
	wz8h7iNlvyqCoqhoPusKEkUfvXwmlu0dZSuc45MRWtApSWin5OrfKmYyply5hMar
	sKo9CMEUe08ESzQ/pAovxVJEAlZl/mgLV1+rmUV1mH1tkrv/Rbd1GBTif5WCwe/C
	FR3KrvFNYX06tqY1Px6L/plrYXfeYWC0VIjQ4k32T9bmo+0A==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt91m2r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 14:16:41 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9a129f08557so649361241.0
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 06:16:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998601; x=1797603401; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OkL8+slGZl8YI2s6P0lH52Oe+l/z7yoj1rxghIic+Dc=;
        b=CJn+qm8k8xxEiLpTUMvCmHmyGe7hUTzyJF8OwifcnAmMzmXCrUTRZsWOS5ZDcXiNny
         nBFaMiab1ZTgHPTC8QibVmoqHwEjvIyCaeGF7RYjLVy2sEXTRnM+OAmQRcolCzcs1whF
         x9mnUM78e1M8jl8lNTdkU6y5SctFALsKG8AoesiqzP3VU93Q11xU2nsMaSo9NltaREMO
         XOoNyXwaWrgUC8ayW3EKS7Dq0Cgq9Kl3EsA3RW8okP5EvWccA0WpTSviVwe5FEVbzbfi
         A7Gv4nNLje4+ZSwpbr2pZ0BJO76+rIMVv8YolhJq2FVOB0dOWPFt2KfE48N05EAq9Qyu
         5GiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998601; x=1797603401;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OkL8+slGZl8YI2s6P0lH52Oe+l/z7yoj1rxghIic+Dc=;
        b=sxgBax6GtwK5kRLonHtfSa8cD7DVwmJXfSVm4VTDew4K3VGDK24K4jOKBII4kVbd8c
         G3WFN3pMSE7KK86OfBc5Wv+0rHYKjmO6YhK2cHJODYzHBni4+LOZT80HHhJGKG5rknKa
         zkBzZPiAb326cyJBNzOyr/bf9s1lRTP1GleVMO+4+Wh+gvZnNiF95dunuxrBpFNpeUW1
         ao3CSUpiB1Yef647607vxZBdqnw4FL/m0DqzyDZgnrp60TboIMgGHgympeWRY+4talyz
         8USxMjQduZA41B79gGlRGE/WZfI7X8E/GfQP/PG2mBqtr7d1xZk+yNHbMO5fYY2W6SS8
         9LMA==
X-Forwarded-Encrypted: i=1; AL+hErECVkUQMJ1hU4q3emBgPUoFM4fs4sFK4jN3Mx5cDScCGc/LejMrOEoNc0N2mDA9JdB7wxHgIQk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrGeKxNPmtULdgnePmnIHhp0h7EZiJnB1IiCfCSlh6kZw/6CMv
	Te90m8nL3hdrHd/bBB2TFvRbDXiQcOCHB4w9b+uQsb2yWTGprlBsam6rSbgqqCtAozaK1Xy201g
	bbhg6i1eElaIxof0Gse/T1rqHvDNsp4UunaQwC+9BaBHE+ndrNDdpc4O6M00=
X-Gm-Gg: AZFdTZfFV4MAj8CX8wj5h9DRcaOu41nyybziqL1ay/auxsYHWJbluY2YQveCUwUUOD7
	IzcHkwXo9fxYWvruYkf/EOpQ89BQMTl/9Nu7ubeZMI2cdE7ZIOp8x6AzXoE5WFXo1LPl4uzovEu
	D+eFlMgTYhO8pQT12nDDHh9MFUzqwpohaxc+8cmfx9WMn+ewhVVjzHB2QmlOt1eZQS7qiFTqOZX
	tiZJLRUAqelKT0Ix4wq8fycRA0lJrTKMRes2MWBKpbekkqki8LsWJith5nTEfmoAvj+f0bhpn4b
	f/PoTGyiJEKkcoT7XLzpe6rdMEne8ajwnCNxCYZA/HicGu1wRNj2f1n6oocgd12AgBBaabaz6Iw
	u5NH0q53CRDcu7R3z25WQ0bkZdl+aJ7pUNCMsl285FC6QA5cLXBARQBkrXfJFZXvhGma6JxpTBL
	NIkfO5j0fQWkg2zRpGNNwXgnDxzGx3LS+YgJiHPB0cVXFBk6bFewSIFyhVK4BAwOcl1nXV7yRDt
	RYm1lp65z9RMVhvMzj2TU+zEEPUql9DMmYb0P0=
X-Received: by 2002:a05:6102:e12:b0:7d2:8999:7393 with SMTP id ada2fe7eead31-7db72d7741dmr2247584137.2.1796998600710;
        Fri, 11 Dec 2026 06:16:40 -0800 (PST)
X-Received: by 2002:a05:6102:e12:b0:7d2:8999:7393 with SMTP id ada2fe7eead31-7db72d7741dmr2247559137.2.1796998600214;
        Fri, 11 Dec 2026 06:16:40 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b8883sm5952145f8f.56.2026.12.11.06.16.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:16:38 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Subject: [PATCH v2 0/2] i2c: qcom-cci: Two runtime PM fixes
Date: Fri, 11 Dec 2026 15:16:35 +0100
Message-Id: <20261211-cci-rpm-fixes-v2-0-e8a9a20df636@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAMMFHGsC/3WMwQrCMBBEf6Xs2S1JmoTiyf+QHkqS2gXb1KwGp
 eTfjb17GXgzvNmBQ6LAcG52SCETU1wrqFMDbh7XW0DylUEJZaXsBDpHmLYFJ3oHxt5pq6apM0Z
 6qM6WwjFU5TpUnomfMX2O+yx/7b+nLFGgNr4XznprdH+JzO3jNd5dXJa2BgyllC99t1vxsQAAA
 A==
X-Change-ID: 20261130-cci-rpm-fixes-8c462ff3551d
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Vinod Koul <vkoul@kernel.org>,
        Wolfram Sang <wsa@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfXx20pFWGUEosf
 dMILOqzYVVNis5BalqVOH6+IbQxlryX//MtQUcgQPOPHb535fW2d4KVLtibyEQJoDTlsIDGAA9r
 5sGHVtcgMt7rbuIxEhlFZL3MKyH+GOI=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1c05c9 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=whGlhlPgaIFAImetTSYA:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-GUID: G6dAkLOm1SK-h_Z6VA6cA34Rt_iFlwpJ
X-Proofpoint-ORIG-GUID: G6dAkLOm1SK-h_Z6VA6cA34Rt_iFlwpJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX26BiDnLjoi5/
 +20Ay32KwaIbVoNIZut+Ggnz1r31LtlAnJInRCZP8pOqgS3ASamgqIDSLis2eqB+tlCe6Kcsyi+
 JNsnHlUPoRjpVz2T13ObZg0KRI3omCq4+jG9ucoPdLgWQ3EXvRPbkcIuDaK6ipN2PdQMNHTGr9Y
 fno8bketEBtoXW8FXtGPKjuteiwAyOx0YoRm7qEpUcGnsQd2fYxvjGtSNjvcpymyCIgLZWK58nj
 EExsfUZEexi+wATpCNvxzRzT2t7yFolJ6prgja/9OYnYdpJO1/sBFDn9V2IJJRuWB9AnaHKGAYJ
 9/kaWPCXvkgax7vkrIA/aOLHGMZk8JQKQ/KIEw2GRTI1vZazJmMy2im4lpqDWSPP6wQ7Yq0Y5hi
 VgAwjimAl11itVPMbk1vifysuRcPD6Ni0o/G+DkItth33G332ze//C0/4i2UmRGrNalywOyMXX1
 oCpUhYaGTDv4Hdmvh8w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110056

Two unrelated runtime PM issues fixes in CCI driver:

The first one makes cci_remove() hold a runtime PM reference across the
master halt sequence. The driver core drops its own reference before
calling remove(), so the halt request was written with the CCI clocks
gated and the completion simply timed out.

The second one drops the now bogus clk disabling on the probe error
path, which since the devm_pm_runtime_set_active_enabled() conversion is
already taken care of by the runtime PM devres cleanup.

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
Changes in v2:
- Patch 2: keep disabling the clocks on the probe error path when
  CONFIG_PM=n, where devm_pm_runtime_set_active_enabled() is a no-op stub
  and runtime PM never releases them (Andi)
- Patch 2: dropped Konrad's Reviewed-by as the hunk changed
- Link to v1: https://lore.kernel.org/r/20261130-cci-rpm-fixes-v1-0-45d80c6d6548@oss.qualcomm.com

---
Loic Poulain (2):
      i2c: qcom-cci: Hold a runtime PM reference while halting in remove()
      i2c: qcom-cci: Do not disable the clocks twice on the probe error path

 drivers/i2c/busses/i2c-qcom-cci.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)
---
base-commit: 52ef84e575b0a2c6a51fd34039518ef0edfe2a54
change-id: 20261130-cci-rpm-fixes-8c462ff3551d

Best regards,
-- 
Loic Poulain <loic.poulain@oss.qualcomm.com>

