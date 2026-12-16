Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441408;
	b=hXNoZPi4/9PxFPgDnqA0rMI9KFPGOe6h4WxIEF41pvRQoxlK80EyOoMZ7iRjGZ2zk1tG
	 oUbgtORbKcFz9nSH7c2kGwdCPQCgYAhMTCJxz98OQapgJ13hrrwKih7FWnn72Hz/MxkNU
	 +Uibs4mccQ6PB6uRsmzslvxCbUdst57dbXtTLmkhiHOgdKV9JzRRN1556KLaPlG59p/r1
	 im9gsH7BMQsPnDZ96IxK06WZq6CBdG8y2WbjOl3bTQCnC5gsoqgp5v/JonpXMcHoXaV2A
	 kk9a+htxkhLIjktUask5OOoiifCNBIu06FrEEPZBhwv2cHjGhrBuCAexPiiV9L0Bx3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441408;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1R1CKjRVX/pDvgL10AswFIxeygHbr1yU450CZSbLnIU=;
	b=dyBg6BbSptMzEdvQOekvS+bW/ZY1TFKrbHwPOWKrz3++X6RZdPGfiE2daoI5MvPb73xs
	 tRv4rnbCs3vAsGex90gjPYTmAXagZo2tCg7k7ylb1Rmu5GXnGS/8roPSw9kYflHlJ4swY
	 u/uuFt1bugE9hCs6SmFzFlmttAIZQ7SPLKLgyezGmkPMb3xGYMPJCaRXdGRMl3+eSo9ga
	 wGZb4c7WtNWgSi2I/FJ0442r6quvQBVHeOX9/UCUkSoQlAZwzREuwJnqsILaf/IK18YeJ
	 OvDUCAORVYE+KhpGLjjKgzPvud+Nt2ENutHjqdWVMsIPqeB8ENzNwSKcGyDdAvkcyUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oUjmLQOK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I4YvdfDH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96956606A32D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 17:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96956606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oUjmLQOK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I4YvdfDH
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpqNe1467643
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 17:16:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1R1CKjRVX/pDvgL10AswFIxeygHbr1yU450CZSbLnIU=; b=oUjmLQOKWg37+d1y
	8PMkMtlAAks/OoSpvjaQcntR8hD8rH9Q6mwKLS0hwVcq1vPl+V+jtUTlF2QXvyqV
	mVcSKPcVp9hgAG3krdDxq/p65e7s0G9mPvLKPS++RXrFXvDTcu+WY44X+ZkSsZTA
	VT4mwKZxY547ku597TlEiIbbBbWK7y7mpvnd0afDHdb8iAbsBPLJ7bfLXiLvQSOX
	XoOsHogTo6B6t50sEYfa+CjSopTPPpHAyRZpuub+pawZFAULiDqlx70cp33BLNgO
	m9UJ1GW2okYI7Xe7IqndWqeLOElhpt7YkoHPh/vkCxeN/r637QC9264rxG2n7s/3
	Pag0ew==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1u056-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 17:16:46 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b41b099809so2150709a91.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 09:16:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797441405; x=1798046205; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1R1CKjRVX/pDvgL10AswFIxeygHbr1yU450CZSbLnIU=;
        b=I4YvdfDHSECjqpLWejH4B/Nb7QIIIK6zZZLucUTgbMzX9Yd02/iYTxn+zC3z/KNs41
         DDkrDRFGr04aELZmEcQQbnn3dTOoem2h75MbjLebZbqwjERGN0ULpwjT/n9X4CLcw73w
         +SWrV+g3jiP21cqageqWqB2DqE5zFGJTktxdS1cRWitkt6OOhKe5fK+vhqIhXxxfnrOU
         w854HNjRiyaFf2jMWMnyI4mR8sPtzKXmEc3IMdLoxGBWQQ2Aadce48oKpMUCApdigneN
         Wc1DaPO8+UhQbBpnNmMwOKszXepu/zBFp/whURIPCRVGP1dNfCwuLzyOFYgyW4fEqf+i
         Nagw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441405; x=1798046205;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1R1CKjRVX/pDvgL10AswFIxeygHbr1yU450CZSbLnIU=;
        b=cam2g6GFfqfCy85BvVPUQZ0ycaXNM+0BdyneNH2vCT52YglLH33w/zi9QSmldSa1aU
         9BzwRFsF1RAZZpno/t2Fcdqv2xW4S/lbVNalE1GUAt+XDBj4A5R9ukxLiG2/ysoFRqOd
         P1Q1C+sYAsJD1u5pisi/+73U5yIpwMQKZ7U5eAiZXMUQyWv8i0Jg/9L2TCD97a3prpoi
         q9H8H7HcxLZ54fI0eyNyFYKjRWwmvr4heti1yYz0VrFWaHrBA8vsSONCTEQLBTyzC8Oh
         Brxs8zDrY+EiVu3k5xzM1zS18EkCtbANXN8ppvMof4cspZygni2mJdjfFcligBRbPG92
         dh1A==
X-Forwarded-Encrypted: i=1; AL+hErFslogOWMJQfbJmkfPO1TpSam+SEPsikLHNyQcASopOFznIPmLq7Osck1z/MwF9XKRoiTFSAY8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbX3apb1cgs6FZ2ysFonIhcBzLlH8x/9rtkQRpM5QSx/7uWv5Y
	Yoj9boBR9mrFGSF4MwyuhV5YQwzzjoddgtyt2dVu4P11mptc5CQ51SqclnkZB3ic8zF03OsWfAD
	ocoOfRYPTA9tMXo/DDkoX4A+0TrdoM/7OXXwrBhDE/4gytoix6Ym5Fz8NtcU=
X-Gm-Gg: AZFdTZdKWCSzG26r3xiZ2u9Y/dRIybnjvaFWUMc6szBBd03uioMksbMx32fBUnqdIM8
	n7PqN63rEk2EJTNhxQsCM3qsaCuvS4IY0czmgbduog+2pqNnNZO3julNoyr+NPaFzWMYoGt51Ru
	le/dDvpppF2ayklVfvpeKZkiopzsAy+LelfqiLlQFzroTjfFM/b8CqQ/kvruK13thz57hW5jS19
	/R6YejXTxu1GK1POPUafYx2QvVUGsuCkLSpY5wDhLKrBbR/Yskh76Ic+IhSCyB07sv52Dv4KvD5
	iBxC4ED/gGBMT/B7j5umT2fZlXWF20rbl8h7aG58b809t7Phm6G9PKAt+kc98ONaL9pKhhTzAx3
	YC+zru+/+bZg0Pg5sgXGbDrBo8oydMlJSSYVHK33uFnxNmqMKp/+5Hbv5G7AP55M1s5R4YAVWkq
	XL+R27BgOcebZ7vHUQeQ==
X-Received: by 2002:a17:90b:4c8f:b0:3b4:fd89:5f57 with SMTP id 98e67ed59e1d1-3b94c940a9bmr2609756a91.35.1797441405079;
        Wed, 16 Dec 2026 09:16:45 -0800 (PST)
X-Received: by 2002:a17:90b:4c8f:b0:3b4:fd89:5f57 with SMTP id 98e67ed59e1d1-3b94c940a9bmr2609737a91.35.1797441404522;
        Wed, 16 Dec 2026 09:16:44 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351ee680sm11806311a91.9.2026.12.16.09.16.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:16:44 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 22:46:09 +0530
Subject: [PATCH v4 1/7] soc: qcom: ice: Fix clock unwind behaviour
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
Message-Id: <20261216-qcom_ice_pm_enable-v4-1-2c5ffbbcb1a0@oss.qualcomm.com>
References: <20261216-qcom_ice_pm_enable-v4-0-2c5ffbbcb1a0@oss.qualcomm.com>
In-Reply-To: <20261216-qcom_ice_pm_enable-v4-0-2c5ffbbcb1a0@oss.qualcomm.com>
To: Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>,
        Eric Biggers <ebiggers@google.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Satya Tangirala <satyat@google.com>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        Avri Altman <avri.altman@sandisk.com>,
        Anjana Hari <anjana.hari@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>,
        Ram Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-mmc@vger.kernel.org, linux-scsi@vger.kernel.org,
        stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfXwvgyCGxnu2y4
 GiP91GvfttwsPFgZyUhhQHY2BcmTifvHGn9R5wdU4+ENQaa/DcVXmkFetwgPaxYmwBOP0xX7m79
 Eslimn5cShqnXRs2UpRrWtdsDThVGCQChsdYTU7lIClLIFIFbrazt7vjNj9v7/yFGQP6Ix6Qd0B
 vEeJ+FIykejhWdmeCCJjkHRY8byN3cb1iRjDrzkiRcXWh01vC/eURGUFwm/+GqsdtbsB2A2YKts
 By0TeoSIQNU+T48KSIW2GMai0gjp6hdFbrbEPmohnUkfryeO8qt2N3ZZc6Mx33BYk/ss2vacggu
 GwefevsbqGbAGTPkQIIwo7XlOVEozw64AvTsxRsMVryP7ztMoNVfdSHcFI3QorqJeXPBNnRZayv
 5SDqU2V/n8/N+Bk6KRHOJm07bhOL4syLuL9vnMdyyU4yHFAolckaNnCemMGQCNVXkPnDO/P9CT6
 yXRjO/n1ciVHa7BUnsQ==
X-Proofpoint-ORIG-GUID: XqDhxbToKuaZo96Aq3CQ14LHyE3woZIP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2OCBTYWx0ZWRfXzUaczYevcIXc
 63eff8B1QnVbI3Uts14zlqaxFMtesLv+UrxFILHU7KYBiP79xWM7bjq+MHUZom3QeB5thGf2Uvh
 8WLuKTi/RTBQgS7YGCPH0QerdviiBkg=
X-Proofpoint-GUID: XqDhxbToKuaZo96Aq3CQ14LHyE3woZIP
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b22c77e cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ctY5mSvDS7tt1LxwiYMA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160068

If enabling the optional "iface" clock fails after the "core" clock has
already been enabled, the core clock is left prepared and enabled which
is wrong.

Disable the core clock on the iface clock failure path to keep clock
prepare/enable count in balance.

Fixes: 0d5dc5818191 ("soc: qcom: ice: Allow explicit votes on 'iface' clock for ICE")
Cc: stable@vger.kernel.org
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/soc/qcom/ice.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/soc/qcom/ice.c b/drivers/soc/qcom/ice.c
index f9ac45505908..65114fd76f77 100644
--- a/drivers/soc/qcom/ice.c
+++ b/drivers/soc/qcom/ice.c
@@ -324,6 +324,7 @@ int qcom_ice_resume(struct qcom_ice *ice)
 	err = clk_prepare_enable(ice->iface_clk);
 	if (err) {
 		dev_err(dev, "Failed to enable iface clock: %d\n", err);
+		clk_disable_unprepare(ice->core_clk);
 		return err;
 	}
 	qcom_ice_hwkm_init(ice);

-- 
2.34.1

