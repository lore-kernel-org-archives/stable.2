Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798688019;
	b=v6946q1CvoPYH3MBtFJl2Ct7f84upffrM0KnqknyS1DjcyA1TKCllHy2pl5gm0kwdC4F
	 LXEwQq3Vt3VuHIviXG7Mg1Vk6D9fIUcnKftruYIPmWNADQB6v0YEXThBS0BM6IR4y+WI3
	 0s/FnDljnu2bxxMsbuxK9p8sO5SwBVv4glyW6jLEBH1OHFoJ4H8wmlKn85+ybSh510BjE
	 XC1MdXgnhW9YKkOGxP+GklxdHk/mayfd9qbleiyAO83ys/C2tgD0RO9vqZ8KyMTkGiinL
	 pQG420K8rvR88KWjlrmKkEQ0GUyuTFiiOJpiqnhydZEUr3nCa+wFNJj8muDCFFLfaeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798688019;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DHA6bCHPwqVE0N4zarZs2p7H2eNg/7siuFihHzVo8Fk=;
	b=Tsa8Tk8D8CXKHMjnceR7W7ocI/5kyIH7/HAaFTwjlv/hvkZocpyHQmr5iVj+pEaOeC0v
	 8bjtGmXqzorciFjbahytt7UNm4Rlz5/738IDEMHKzWchp+Yx2XtJN7dgMtYW412aRThMM
	 hR+kIqggHKkQ251FaEdwyAYSXyaED+mxipWN6aXFDwSrnYbnLNz4GT5lKZrc1SEtx3vwB
	 OrEzsIrPey6MEfNfHumTgXyIhtvvDf0hnGmodW1NmC+bQck4mNyTJPBeMkaVbjTNIXOdE
	 ZHdhVZSqmSGyOWIQtKDOm+wqiZ4EbUABYqG57VsTp5cnGsITfNtOMjOsdjEoQkQt1rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BXxRc9Na;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iem+cn21;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 445F3606A684
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 03:33:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 445F3606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BXxRc9Na;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iem+cn21
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV26PxB2347255
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 03:33:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=DHA6bCHPwqVE0N4zarZs2p7H
	2eNg/7siuFihHzVo8Fk=; b=BXxRc9NaL7N6i0GfUBOumAP2c5P6boszGEl9llTG
	2tOqBKrN2ReBHyvhJlYdtYWH3J0wfNWmTyQkm+ttGaZejbrlfN73jtKWqmwujnHM
	4pCne/pbyTOpos8WpKBXTZYpSMcdxWEP5n+VQ0JX6TeDTnmahYO5RzJSqJLOs9sv
	8XE2IzEKQWln24MYoSadyV3fZC9VDHL0VXclqEIa2le9ic9LYTpnPs/1c9tq3asY
	+VBt/fc5q38dHiQD5ysR51InEu092LSAuhotBeeEizTc/P4RIJHPrqYhIC8Uw0SI
	Tftp922iXdq8QL/64a0N9fYQa6ykqxgRDqndTQ9FjW4+Wg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvmawmab9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 03:33:36 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8f13f7adbaeso6711466b3a.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 19:33:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798688016; x=1799292816; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DHA6bCHPwqVE0N4zarZs2p7H2eNg/7siuFihHzVo8Fk=;
        b=Iem+cn215/LrCGbBen0rWsknOp4VveYlO6QIWNA0eXkL2ti+u5g60Otft1/h6GbBot
         KrPQDCs2RItZJPVcA1rWSSV7FZLHYABUZOzA6Pz3LOq3rxgNPAxv1nVKgfHTtD3BxaRr
         StLnL/gGovkAkY5uPD8eG2W2MruK5HOiJoM52Ecq3aWI4GGifFz1U9xQkaULFAPCtKrC
         gefiuGHUOIidGtN1gLtu6y6367WClInww9lmYK6Sz+gH5WywE8kJAcTd+rQ3fHLL3/pS
         eumNJ3Mv6sJZ+mtkKnM3nMVJBHPLelnzdjA1Qc4/Hfcfq3e+RQXSY0CJoH+keENQkupf
         ux1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798688016; x=1799292816;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DHA6bCHPwqVE0N4zarZs2p7H2eNg/7siuFihHzVo8Fk=;
        b=XfLN6kl7ui702OzdZ5VSxa63/iy/KIDaUzGifXEsH7a1v+sK6hUQtQNx43xP/Ao3i1
         dO5T+aMBug7yejbNG5x/OzbBl3mLsvYG2hVbDBihZxkyinPR47aavl53Zcr4UVNNiQhv
         4dn75qILAxFigwxbYhPZCyRMcnAAj1jpcdFgGMroEHckO6sO4cAZPf2G9guCY7zgH3/h
         PFKaKtAd30/u3g1/23/yyYL+X/wSnvaPjPjTr2w2YBXtl9Lwj21ddhkpGMzFBvtN5wUn
         ilSxjWKoDmVPcg1Qtov16ugOLjepg8xoGDcObo8IvFYDfnxVAE9fx7BkCIB8HCFj3rnw
         NKNg==
X-Forwarded-Encrypted: i=1; AL+hErE0bSSylZ/J1tbRZLMWcg69R84rsyrI00MV+otSZ4WYxdqjVnUh+NRwTQjcOn1UoymLE3nWegM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuyQ/9RYmJaLv4zv2KorKRycyjy2jDH4ydfgfQ3WrjZ59xJlAj
	e6pPdkaSFp7fzUeCFqh5hWEHC+1xH9iRgb4EOs937JJYT/8ffq+z3hnmUXDI8G38FgpdT9IC/Ml
	49UEABeWmV4g8zk9lvFNDn3l9+F5/dwf+vPDfr7aYVbeosBt3+tCmi5V5tAY=
X-Gm-Gg: AZFdTZfigOee3LB6B5RGqBwrIOvxXZK6Te1+P+uXJryxaT8TsRQdw6H+cNiRiU7K3Hv
	keC2Lv/N3FPomwGcmxnurIWiEkupOUsiqeMFAttzHbx0Xz4bGCu5b30ko6Qk6Srz94kTEw1cTRR
	6Izg/dIqFJieQ7WR0X3fUUirOp2+/aPNvWhVFX/Ttc8DQaNWssY/R5SdXuJWei2czjsRpXdLqRK
	h8miH+c1ThkcpxgZIZWIX3jSxc5VWytrLb1esRLvLplaKFqNfzQMy6iulKV7nUI3H1JPJHEbJyQ
	JfRTuSW5kv5jSfr85eAbMN62M56+0MEWruytLbI6fNOZe0jhjgG2Jxi3tv5s3PUiVH+JF/42wQ9
	pcOmnM3gzfVuVynOVjcibb/ljFX4BFgTZaWui0R6l9bcJdpmMTBF01qouAQL1GpLsiOWm/2SY1B
	COV1UprVx4QGV/01+Vh8mq
X-Received: by 2002:a05:6a00:2e09:b0:8f2:3f2d:3812 with SMTP id d2e1a72fcca58-8f274d930b1mr23614833b3a.39.1798688015940;
        Wed, 30 Dec 2026 19:33:35 -0800 (PST)
X-Received: by 2002:a05:6a00:2e09:b0:8f2:3f2d:3812 with SMTP id d2e1a72fcca58-8f274d930b1mr23614817b3a.39.1798688015428;
        Wed, 30 Dec 2026 19:33:35 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.na.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246252457sm26084787b3a.22.2026.12.30.19.33.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:33:35 -0800 (PST)
Date: Thu, 31 Dec 2026 11:33:29 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: Re: [PATCH] pinctrl: qcom: lpass-lpi: Keep the LPASS votes while
 pins are in use
Message-ID: <azXNCdRRJDqwTEAu@QCOM-aGQu4IUr3Y.na.qualcomm.com>
References: <20261217034527.259113-1-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217034527.259113-1-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-GUID: Eqz-CJZuv4libS_pi3LWF9dzBLayErks
X-Proofpoint-ORIG-GUID: Eqz-CJZuv4libS_pi3LWF9dzBLayErks
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxMyBTYWx0ZWRfX+YGkdAXUmB1e
 JP+f64zMAcXu6zHrVEdiDvWoMLcPXqywDLbJLKKqHVx2Y/NCdnrPJDAho6e45/wvCpDD/X4rkFv
 i8WmgZYxQDksymWmyV6Cg+JC+SPGzgk=
X-Authority-Analysis: v=2.4 cv=I+/w19gg c=1 sm=1 tr=0 ts=6b35cd10 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=PSaftAtngRhjnNTBEN0A:9 a=CjuIK1q_8ugA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxMyBTYWx0ZWRfX+PgZRbglSiRL
 BLqXQLhRFbiYPuD8zTpADqnC7nRFdKEoPTvrlMMmzzMSNTGFnDG/JrVhzwfmHuL+DHv/cAPwnLE
 aaJn/jIXnV4S6nEPQjy+rFONliUg4doRBA7j+eePqfSGqIj708vBGuci2LaA0/hROxEf88uSO0z
 whiXYJFsYI5EBhRXpYuqYYdObShh7QmYqIm+6Oz9PmtH1CDrG7CTD8LaLIAiIlIpyjL/Iv44tn5
 P2O+DIp8CfulSxsJ7ArY64dAGud8A/1FREjerOBUTU4SWxnO+EOEhObsFEQmHw/V+EIUtQsHiM8
 nCYPB4GFUrcbswnyoH/coBrWshv9z/sPX4vAyTykAauiYCH8uwOzPvoHPtsYutSw3kDs7nX+T7G
 Ni2XEn8slUJi3TLqWOV/50g+mxehnrW88Ip2AoglXIXLD5uJnd0kikSdCr/E4NiSIEZozryk5EZ
 Cdfjsl8HrJNPkF9sE5Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 phishscore=0
 lowpriorityscore=0 impostorscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310013

On Thu, Dec 17, 2026 at 11:45:27AM +0800, Shawn Guo wrote:
> Since commit b719ede389d8 ("pinctrl: qcom: lpass-lpi: Switch to PM clock
> framework for runtime PM"), the pin controller drops its LPASS clock
> votes whenever it is runtime idle. Its consumers being idle doesn't mean
> that its pins aren't needed: an idle SoundWire controller stops its bus
> clock, but expects the peripherals on the bus to keep their state.
> 
> On the Lenovo Yoga Slim 7x, the SD_N lines and the SoundWire clock and
> data lines of the four WSA884x amplifiers are LPI pins. Once the pin
> controller has runtime suspended, the amplifiers are found reset at the
> next clock stop exit, with their device numbers lost. Enumerating them
> again doesn't always succeed, and when it fails, the speakers stay
> silent until the next reboot. Keeping the pin controller runtime active
> avoids this.
> 
> Hold a runtime PM reference from when a pin is first muxed or configured
> until the driver is removed, so that a board using LPI pins keeps the
> votes as it did before that commit, while one that doesn't use them
> can still drop them. System sleep still forces the pin controller to
> suspend.
> 
> Fixes: b719ede389d8 ("pinctrl: qcom: lpass-lpi: Switch to PM clock framework for runtime PM")
> Cc: stable@vger.kernel.org # v7.2+
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

I will send v2 to address Sashiko's comments.

Shawn
