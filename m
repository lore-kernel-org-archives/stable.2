Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798189188;
	b=D7v4NZlq3GGyLcheercvtjdm5RN1mmB2M6qlHxZ32B0jeIFqXZmTdZ8inDba61emeXfj
	 VHoPd9OZrWB2j5+TvmabDPNgyIIy/xnbBoincXWo0TN6glGO0V5It6lgIVxmi+Qb1IstV
	 6P+2N8pFCSNypavY+28hkWFTytKepYu/pvxComufBnup+sl/+zvJdETDC5SH4zSTbVof1
	 SLwZy2f5amrQ1zaXZJI1ocTBT7PWRsEpLNYoOzzqEtPlvDgZ5W7vCC8XDn1vl9n7oHhaV
	 65NVIlNLELMIN40gFhwpidgi1D3doeC+tELP/VF8ZyI9cnAvE/Q0j8DyX3wx2yn/BhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798189188;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6XXEE0wrDcetqV7OAM55joEH/KgGH1y7OFeRYyTTlao=;
	b=Ce3miu7+O63+9ObX/ZObr0/31T6XwGbdcRmUV0Qf1dgaMZX/GcUtiRz+Vjp4/n7KMbTq
	 7oG74VEF26rMkBbFBe2ZhcnkYZmRFWGsjDel2ipvnUkAIjCHZDznTRCsgKKn8wgH/urFY
	 NxtIOHdqiJEVDbpbZAXavf7VxY78X448M+0iCEtGcDFDQAElGnpXgOqvoh9ewcZd6UIsv
	 lV9KiX35qouimeykgvZjn6Z8nAkOp07+s9im1F4pkuUuWjm/rWYXyMkjPkKOZhuQm2QD2
	 Ta+A3TtwjglQpZc+Z19WI1Pr0G8muJPKGbmnnCs5pRFdT3cmiVWeNuXd7m/XwyP1aCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OWiozThH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T5qNnS9H;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6412606A31F
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 08:59:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6412606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OWiozThH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T5qNnS9H
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP86BID731837
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 08:59:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=6XXEE0wrDcetqV7OAM55jo
	EH/KgGH1y7OFeRYyTTlao=; b=OWiozThHLyJbrYv64kw/Sq17rLb455jt3aR+cr
	/XVcNgL4DwPLWALUrMNJFyeeqf6Kn5JYaGCzwtFVs4wbtNaoQI8874vK6kWC1Icy
	fEFmKZl4b+qjcGWNjHB3S2kFJk+4fWGl81VARpx4p0g0XshIaMvvlow0931sgaJY
	TxGe2h9rfg2UCVAdRDVavDH3iovGHcQF7BQ7zxirHZClVdm+rKPMwf3tT852L/1t
	7FmYew60RiKehRfa1ewusQp+rv+ipftgtjerilC3yOt9FmDiphnL+NC3WN7b9p/+
	4YEGjQO4Tfm3HQUfRF99en9dHRWTbSwt3i1eYcjaLlkhIoJw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk3wgbup-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 08:59:46 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8f24493769eso1926856b3a.2
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 00:59:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798189186; x=1798793986; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6XXEE0wrDcetqV7OAM55joEH/KgGH1y7OFeRYyTTlao=;
        b=T5qNnS9HLVes3ZyOuzYTqecsuLaT4+8iq3dmouMW789GmwN4QYip/MgWTgNKisFT2P
         5A90U+yKHzPwfa7iXyEWAZYiJf+nWLbir17xm0l38KYeKOY4j7YXMEigM4gBftCvdowp
         wkS2kOOXJH4sw0+BU24+USAWXy1Z83EHiegw45WPaEbfndCSa2DsM4V77YoDinVjxBE1
         x01DDOfPfoP23Norb9wPQ1O7OAsNN1qbQV8V2tUjIC5GSzIpjKWm++uCAa6ivEiweaAU
         ilwSr5YSETWvtR8Gwu/D2V3xcJm/UxGoLJfZXWPUtdBxOMQ7U8MQXvP1JKVxK4VNdNYg
         htCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798189186; x=1798793986;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6XXEE0wrDcetqV7OAM55joEH/KgGH1y7OFeRYyTTlao=;
        b=U2syjIuaipz7AzAx5i8ylcQHt1VRCtdGPY7QyeCWRHnJGQMOpOA4D4Czh2dBndswRd
         OQoZb8gFYndJaR59OyY2tdxlQkdVGRc8f1GKNDXanmtEVL7s4BcuyRPa8OV2IuWTXesY
         qAejS0yM0mBtqzTPOfElIIpxqFcmZoBAD99T+pU0cVgeHq/SvyudDQxgFVNv9A0lr0Fq
         4VJHd6pET10KS97a1s7mixR4kt4OMOSlXdI2ksyq84z/C0rTsIqkkW1idFxAGZlDoxlI
         S6b7urnfHEYPaSEjnKxTxY5HY+DAHF70gv7EeGEhkYcHuzjJZpYx06S386enhzaFb4lq
         MM3A==
X-Forwarded-Encrypted: i=1; AL+hErFYfzDcHVJ2wf7RJXkhOR5AAs2RhZv4cygBoxPbSV1pfhJMfbGB8d5NLfFRjgvS4HkqMLSOYqA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTvU3E0GcyRlye6QcZbhpEszKZsYe1BBgm5V2Kqkdw2dCKakpL
	ykfAt9R++7+cc2w1L5eGWkTR8Db+fUBrjZRpVfuuPoEFVI0OL0OCrCOffgl1a/OtF3rwCCmXeDs
	RFIRH7Pp9BfkLIncIE/TSH/jxainzDapkml8ciptpVFE0za8smJ4jeWlPZSo=
X-Gm-Gg: AZFdTZcSc0Wf8IMIIFN7lYZ+CyTQz1v5lPCRLZQt7wjGY1UIYO4f7uJo8prX46q5TMf
	YWSzgPFaD1BHaP+5RzAi9l30CT0XRL8knM23joKAhSujvdb2q0e/389IxbBxqZ685lT0fqBNBFu
	0JS/WGlrDlWcxVQdSllSmwmPSRWOND1nOST5pU4U4gIYAqeoYvXsnxpcU72QcgjCPR6sCj5zatz
	115SH663BjNtSEHOql9vep0fD6am1Nj0Dw/eC82O7rj3XpHzf2zCrc3qLYAJbbQsPaqcErYRV8n
	WlagKyicjdze9MAMZqn1RHYSrkaHW4MZIwgs2J7aoPqIG5BFoXm/+127f4rCzA2dm6EGAfYS9wk
	3ruUbNxwLmpwpZthNFnRRkFVvXQoaqRycu6qJeHsUhkVBkvOm/kU4O5Zbvl+orpU8w8tN1+0kwy
	Y7vU4y70ADzm74En28
X-Received: by 2002:a05:6a00:2ea3:b0:8e0:b503:ad94 with SMTP id d2e1a72fcca58-8f274ba1d02mr9633747b3a.1.1798189185933;
        Fri, 25 Dec 2026 00:59:45 -0800 (PST)
X-Received: by 2002:a05:6a00:2ea3:b0:8e0:b503:ad94 with SMTP id d2e1a72fcca58-8f274ba1d02mr9633732b3a.1.1798189185445;
        Fri, 25 Dec 2026 00:59:45 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b244sm14546611b3a.12.2026.12.25.00.59.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 00:59:45 -0800 (PST)
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 16:59:22 +0800
Subject: [PATCH net] net: stmmac: xgmac: add missing dma_rmb() after RX
 descriptor OWN check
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
Message-Id: <20261225-stmmac-fix-dma-own-v1-1-d09d20abf9f2@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAGkwLmsC/yWMyw6CMBBFf4XM2klkDA34K8ZFH6OMSYvpFDAh/
 DtVl+fenLOBchZWuDYbZF5EZUoV2lMDfrTpySihMtCZTEtEqCVG6/EhHwzR4rQm9GYIjs3g+u4
 CVXxnrvcveoPEBe7/UWf3Yl++Odj3AwiIlzF7AAAA
X-Change-ID: 20261222-stmmac-fix-dma-own-c69dbe69b853
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Jose Abreu <Jose.Abreu@synopsys.com>,
        Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>,
        Rohan G Thomas <rohan.g.thomas@altera.com>,
        Jacob Keller <jacob.e.keller@intel.com>
Cc: netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, hongmei.xu@oss.qualcomm.com,
        sagar.cheluvegowda@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
        abhishek.chauhan@oss.qualcomm.com, stable@vger.kernel.org,
        Jichao Zhu <jichao.zhu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798189179; l=2614;
 i=jichao.zhu@oss.qualcomm.com; s=20261021; h=from:subject:message-id;
 bh=wIVqQONSFAjTq25fqTMmRwKz9CeFnZSLB7gulU7CEGI=;
 b=oMKTaHA/B3oRKLf8NNwWDgFXw08CWeA7Zv42sKq6PSIizEABRsr0npgQ81kNGuNPTqn94Hu1L
 VrN1XWg+fBVBtA/LH5PVt8EebeAeoJBzHny7Gc7vlbRCT6H1mJf8hMH
X-Developer-Key: i=jichao.zhu@oss.qualcomm.com; a=ed25519;
 pk=1s8jEyvQad1T6Qyynddcck8l8aRFphzV1wjxMOmG4NE=
X-Proofpoint-GUID: IYLHaqB7BdaCqUk4Y_YL_JN_iRLJIOrW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAzNSBTYWx0ZWRfX8xLM0aJcpWLJ
 zMBy67syUsp995w2KUmpg8P2BL0hOYS3HrUU/a2RMbRs1bzfke7o17gAP7AWvUFqRjVOSuirw3U
 N21ejb3JX+P/w0JR1e0yj65Nay4vGiaWnAjl2/VGjViMMchJumwf4VgHeRmgV6xCVEbGT9dcbTE
 h/KIDtc137H57N9vKzvNZAXFelNgpSTVPAawCFBbgZL5bErpCJ/mht/zTyhj3u/gGMDR5lgj0wp
 MHw76RZGgqTAhQogXN2c8QvU07N2L1wS9WMQMsQycls+JE4o/VsimyyENddo0PdQefWDnv82sNv
 8R461zBQxftxC3MLACmrA/kN+wq2C8Atp5uh6sRtkxyj6ak9xxSRAgipVLO5MrmDYkOY6+0+Hit
 UIW7mqs9anfLT6GjqyK6lmvYiUyr1ZkUt5KO74e8+XoRw7gXPKglHaRVvM8EJyvxNU5vPVsxX87
 Bk+VvClDxsFwF7onmxw==
X-Authority-Analysis: v=2.4 cv=R5OWitRX c=1 sm=1 tr=0 ts=6b2e3082 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=FSO4RzhUsW31MTrQ83wA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: IYLHaqB7BdaCqUk4Y_YL_JN_iRLJIOrW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAzNSBTYWx0ZWRfX9cn+epc8VLxM
 KlHemukEWzn2+JQHmJI7g9TxJenUbJUng1oz85X9NJlIQqsqluPAB07o/BM/oczl6QbJj3IKX0a
 D6EPLjc9FssOwf1YAC0sSKNbDZbL0ic=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0
 clxscore=1011 malwarescore=0 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250035

dwxgmac2_get_rx_status() checks the OWN bit in RDES3 with no dma_rmb()
after it, and since commit 903db046d557 ("net: stmmac: xgmac: report
L3/L4 filter match count in ethtool stats") it also reads RDES2 before
the check. stmmac_rx() and stmmac_rx_zc() then read more words of the
descriptor, such as RDES1 and RDES2, and the packet data in the RX
buffer, without a dma_rmb() in between. Documentation/memory-barriers.txt
says "do not read data until we own descriptor", so these reads can
return stale data.

On SA8797P, IEEE 1722 audio stream tests showed corrupted frames that
were longer than expected on the receiver in about 1 out of 50 runs.
PCAPs on both ends showed that the frames were sent correctly and were
corrupted on the receive path.

Add a dma_rmb() after the OWN check and move the RDES2 read after it.
This also orders the reads done by the callers.

Tested on SA8797P with a downstream kernel, where the same dma_rmb()
fixed the corruption.

Fixes: 874dfb65a484 ("net: stmmac: Add descriptor related callbacks for XGMAC2")
Fixes: 903db046d557 ("net: stmmac: xgmac: report L3/L4 filter match count in ethtool stats")
Cc: stable@vger.kernel.org
Signed-off-by: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2_descs.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_descs.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_descs.c
index c9231948dc33..f9dd0d2e667f 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_descs.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_descs.c
@@ -27,10 +27,14 @@ static int dwxgmac2_get_rx_status(struct stmmac_extra_stats *x,
 				  struct dma_desc *p)
 {
 	u32 rdes3 = le32_to_cpu(p->des3);
-	u32 rdes2 = le32_to_cpu(p->des2);
+	u32 rdes2;
 
 	if (unlikely(rdes3 & XGMAC_RDES3_OWN))
 		return dma_own;
+
+	/* Make sure the other descriptor fields are read after the OWN bit. */
+	dma_rmb();
+
 	if (unlikely(rdes3 & XGMAC_RDES3_CTXT))
 		return discard_frame;
 	if (likely(!(rdes3 & XGMAC_RDES3_LD)))
@@ -38,6 +42,7 @@ static int dwxgmac2_get_rx_status(struct stmmac_extra_stats *x,
 	if (unlikely((rdes3 & XGMAC_RDES3_ES) && (rdes3 & XGMAC_RDES3_LD)))
 		return discard_frame;
 
+	rdes2 = le32_to_cpu(p->des2);
 	if (rdes2 & XGMAC_RDES2_L3FM)
 		x->l3_filter_match++;
 	if (rdes2 & XGMAC_RDES2_L4FM)

---
base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3
change-id: 20261222-stmmac-fix-dma-own-c69dbe69b853

Best regards,
--  
Jichao Zhu <jichao.zhu@oss.qualcomm.com>

