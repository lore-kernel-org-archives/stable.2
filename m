Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798703507;
	b=Gu3KkCyoI2QfXZCi2C1sfpDHI2bez63jqBATzqqQMm8252SLUXsJekzZ7Gv2N+XbRIwp
	 6sfdCxHIZlMUqF/gJwZkbjc5rwHSDYjN2piBb+OmKfseJ13LWWCIjXu34ugAlHmKPYofh
	 uA9mEcRvShdB9zIQRbJjgpU8LhUK3pWYus1Dg5NKP38hbnkk+Y6Hi3EHiU1v9azMkW0Da
	 c8F3n9gSU3hEGkeGuXkZzfVS0vZz4dZuz5bUBgKySFSBHh+hqxxngAdN/9PcfoiemZox/
	 0e6Qczj77/T92Z0WClTpMAJd4BLJ1udJayurIIX9vyog3BYBFdkBRbH76/X30lQsy9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798703507;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Fj1D9pzfXZUFJdyyTN+rqbm/5H6RcLmuFFP01bU2DZ8=;
	b=qPtTHmDBIpLbUqN9PaoxTD5qcEiLE6aFaRGiR5r1X5YfUk/BQ3r19za/yZjE18yvNLSM
	 06XKQYqSigWKCTcubUrQwXWhl6is218Und9jA+HIQP5Yv0ArFw9VrBzI1UpI7/fzT8eeV
	 PpeM/4mrPQp0IAN19STvMWQoDSDlGiq6nzoxU2SEiD3Jzyvdt1yByuiorNQOyF4d6Q4N1
	 /FP+7oJdCmHZVT6ZvebmYi//NYZvggDxb0IZ4+Utcoh737EOx4ke0a3Ml5pwJvHwfNSZ9
	 qgqQUBAcIFfHaRKzN/JQ+a0UeHOfvPh/0T5gru/UJzXwAR7SmUTdH2lyEg024dswsgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=akGwBuvs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NbP0Ldxk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E93606A685
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 07:51:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1E93606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=akGwBuvs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NbP0Ldxk
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV5twCX4000927
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 07:51:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Fj1D9pzfXZUFJdyyTN+rqbm/
	5H6RcLmuFFP01bU2DZ8=; b=akGwBuvspUnn59qBeWcLgPTJj70/Sp2wS4vveIJZ
	yFCguHUKRt3edYUVELqtAsZ68Rfye+XRnxkk2hQy/O1ujD0RF8XcgSZCCbI/NZx8
	JKNUYBmkkrHogf0DHZePd8MpCTj88OadHjgD6qi6mInHEzebi3TJyAJACEZXSLzx
	qgI1KlEf5ofjyy9fRAS9cRq8Fx20AMj1zyHSQqHFCv/s14mofb0wNbM1IVd4/22D
	iKwXOemSYf0+fvXjUzwsObd5YBTVAg4b6yI7l4QoOxkyNM9CBlCk5qSFkmDRALoe
	msUrh9cNrGR6xjFsYo+Gn6F7dCzRHDoxs2wPcVNUoFuyKQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvuayut3k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 07:51:45 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f7316bfdd6so76476005ad.3
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 23:51:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798703504; x=1799308304; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Fj1D9pzfXZUFJdyyTN+rqbm/5H6RcLmuFFP01bU2DZ8=;
        b=NbP0Ldxkio2dfkyXnY+59MfHznMA8x/yj15vo1hXv0YR5Qdfy4AG8OluuGEMon/MKZ
         fZRI8hTquourjcZjfEbRONgnQekAc+hyvjKDbTx+rWnvtkQpDdfgY6bM6PxTb8zoiYXZ
         K19aQi0iNThpE9jvx9jmP3B8aP9A1btHnonDu5jOs9JxAwbG5At5MuBIpva/772Vsmpb
         hGBgh327k+bldWBxR62oTDw7gYB/q8cDl97gSpHkUX+G7QPrUwT7DyyZ0QFLUJjCVWDU
         VDkz0eAkbEl6LVfCpEu49PTd22LM/PS2Sip6pqNYQ4OW721QH8HUfov4khGzRaWYxYNr
         qA1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798703504; x=1799308304;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fj1D9pzfXZUFJdyyTN+rqbm/5H6RcLmuFFP01bU2DZ8=;
        b=0TbZZEJ07R1k+Oi8RXPiiwYP3jww8iu5yMk/kUUXwwDeXgLj4WiLR9rFutJJBQmiYH
         tyIdJB6DBHBB+2j4Wprp4xguHkRUJq/q9zMvc3bD/TbmV21/yX8X9/zf58Sf5O8TVQfo
         Rf506uL5Y56o7zxi/5pdWvhaLqRIP60o7Q/rCGy3RmqvTF9jC59HQttf+9wp9EYgnn77
         0aQc8SuFn/Z9f6GLMH1jtXLFoc1Jx5PvCCmELGFpg1i7DzK5T4nj/oH/D9Hxt6rkNidD
         4UVM5sDJiaUFlQCmFni8Z+eiCP7D/s4vu/50fQfDL1zhFHTfMgLzGF0gKBGXDRd7YvUK
         HcPg==
X-Forwarded-Encrypted: i=1; AL+hErHhdRsNBVavhzSIQMajwPl0eg+tQyOKyvB2I5s1++q8RR+lMLyEPOizJnUt3dNcSYjbIQFcxHA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEv9R593gPxmVG/QYgjDEn1GaH+mlPNAjhci2BBG71CmloXxYPi
	OFH/X6+PsqCQSOHrDjs3LBrkX9JCTYIZ/uxVOPOdDAvNcKd4orQSWnEzAIUybLq5NDjwDc6/Svo
	EGXZedVc6/lH2oa3xoYKFSM8/aeDy4gNO/5rRAQ6NGHJDlp3bQrIGumZQeLk=
X-Gm-Gg: AZFdTZdhZXU/nYrnUG3PYCzVbgdnv3yahMmTVEy7kv1SxCfX5KvnXdPYIVHMgP+pUD4
	4Rb1r3551NllazgqOoXbZTEUndhQJMtToH5gG/MX61qgzMjRNlkWtsfQhbknzgzfskSmnG67NBd
	h1sWHCJ0kdgYKwUGPFwlNarUVJC5szftfyUWBR95nC9h/bjaVTgyyG8DieHDWiNfCrpK59dNuVp
	K5d6rATbgPa1rjLznPP/GIuWcHa6kQSgRdCy2q22Z+qT+31i3tHIr/6mrIeeTgslIIgxId6ETRL
	iySRIpWyy2qj1M/tbN9CKdqAArWCMMn67KTJS8gm64HbuVFtyy4gcK5f5zyD4Ztou6VVavc1K2M
	IgGVS/5xPPwL5pX2jHKQSRXbqtngpKjcdI3RvQA9PAnoIETzMdXMmOeKj12BZfuA9C7qnEAq9W+
	wifrGr5cLDBn/YN9axfT3AfME=
X-Received: by 2002:a17:902:f60b:b0:2f8:8b37:5197 with SMTP id d9443c01a7336-2f88b37527cmr22100525ad.58.1798703504319;
        Wed, 30 Dec 2026 23:51:44 -0800 (PST)
X-Received: by 2002:a17:902:f60b:b0:2f8:8b37:5197 with SMTP id d9443c01a7336-2f88b37527cmr22100385ad.58.1798703503833;
        Wed, 30 Dec 2026 23:51:43 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.na.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7610e4ff8sm197094875ad.31.2026.12.30.23.51.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:51:43 -0800 (PST)
Date: Thu, 31 Dec 2026 15:51:37 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: Re: [PATCH v2] pinctrl: qcom: lpass-lpi: Keep the LPASS votes while
 pins are in use
Message-ID: <azYJiafmeRgS7ikH@QCOM-aGQu4IUr3Y.na.qualcomm.com>
References: <20261231034240.2253853-1-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261231034240.2253853-1-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzMSBTYWx0ZWRfX/MH43ne0L6Yd
 OteFACUCffbxn0bntmnM7LXJ8fEq/1OFdvypSUKDaxi+pDvfSXICytf/INQ/9teawsF9u5xAycr
 SVEY0B+rBlkYnupj9sbVy6BCZpNfeXs=
X-Authority-Analysis: v=2.4 cv=cMx1IVeN c=1 sm=1 tr=0 ts=6b360991 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ReKTXr2ZSnWCZxxklgYA:9 a=CjuIK1q_8ugA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: l_AJXgpoPZDzi_ffmrIFN4QxK9HJgDvS
X-Proofpoint-ORIG-GUID: l_AJXgpoPZDzi_ffmrIFN4QxK9HJgDvS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzMSBTYWx0ZWRfX52Me8e4DiWUQ
 qLd5c6+i9HlJc8aZM0Z6kkPOQ+UsclwBQ9XnSBB5PKRCh1Mcldhij+jK2R9cc99h9P62mXo95Zu
 Zfo3tD5W13L4PneirzugRo+iBhceNfDCrZyG/8EeulLWFcC2lFNvrrSlz3yv7iQ7sigyKQxF3oV
 aI0V2KLpdZRk/+kjd7v7ki9fxDHkXhF/vBAe8kPKO6t61omOR43iq4zuEt0Vyb5HTUsVRSneIHV
 XcfAxjLQjjtWImsIW4y/WWoSu+vtz2FuSu4eB9ctbjgChPcz4pbwLXvuJv+VgHwAjtR4pGdLeQ8
 0pa3sA9cuN3MDWfhTciBh4bW2eIkhC3oprbJA9YYaimek1WrEseHFw0VDklAKA1bNyKUvpyvmvD
 VQtLpXhstOkwKd2xdqyFg2GU3t6L3usxj9HwOU+0NmURK2gyQkh8XyuEumkhH7cKVgxBnpJZdDA
 BM8rX6/LuZ+siixcDRw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_02,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310031

On Thu, Dec 31, 2026 at 11:42:40AM +0800, Shawn Guo wrote:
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
> can still drop them. Drop the reference from a devres action that runs
> once the pin controller and GPIO chip are unregistered, so that it is
> also dropped when probing fails after a GPIO hog was configured.
> 
> System sleep still releases the votes, as commit 55d571be69fa
> ("pinctrl: qcom: lpass-lpi: Force runtime suspend on system sleep")
> forces the pin controller to suspend then. Without it, the reference
> would keep the votes held in system sleep as well.
> 
> Fixes: b719ede389d8 ("pinctrl: qcom: lpass-lpi: Switch to PM clock framework for runtime PM")
> Cc: stable@vger.kernel.org # 7.2.x: d4a6257af491: pinctrl: qcom: lpass-lpi: Move dev_pm_ops to the common driver
> Cc: stable@vger.kernel.org # 7.2.x: 55d571be69fa: pinctrl: qcom: lpass-lpi: Force runtime suspend on system sleep
> Cc: stable@vger.kernel.org # 7.2.x
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Please ignore this version. I will combine with the change below into
a series to make it easier for Bartosz.

  pinctrl: qcom: lpass-lpi: Restore pin configuration after LPASS power collapse [1]

Shawn

[1] https://lore.kernel.org/all/20261216131607.242430-1-shengchao.guo@oss.qualcomm.com/
