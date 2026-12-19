Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797715715;
	b=rls5pt1QlDUDbA6i80he+uWAEHiyVhMViuus7HRu73HDX/n3JGGK/CgNcXOq+fDJ/DCA
	 1zZLXgjhG3gREfOxyfhZ5eCh64WotgRaJOauC+6V7Q3q+4Gg0spSnxkoDHglTYciFk2aB
	 bfytiw5wK4M/XZuS+mMlF8qwNkCyQR3jax12z+6GRWA1THo+z4hOM6HcR5NAV3dn6rWDo
	 0MldEOvvwFVWOWevpcsa9OrI7xz44+POhdIR8JVA5FkLtyOUXdpDcaIIGtUEySCsQAoys
	 EzR6eM9SsfbkjSB/PmYXY8dKF840adxNTm7WVthulREN+UppNU9BILZWDkcsyKXWGPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797715715;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=34qvV5wK1mSCIw4+3P3NyCXblcYYtzYAdU0igrAwcBk=;
	b=S5AWeDK33Lr6G7pm8pOAZ97L18VX/OSFRu/G/iy0spSGRpKnGvSnNBoEwlM4y6Ds+So9
	 Z5r2Yqi6X/s42v1/W+SkpVKC7IfRxTvS6OpUEgKa0JwiI5WFomCuwYg6P761WSxcRpKEm
	 hxKFjdaJMU7IcQrPQpd2MwvvFJHwI0+9tY109V8IN99WO0qMy0HhEOi/dSFFgeDmOkvZd
	 mV58IAkxvnS7WMT54l9Cj3UP83hMUbN2ww3k6W6nYyIEm6DdVmrXl6gGrWY5rdGB7o2lb
	 u/sUhcs59B2tO3oS4gyyXdH/rTC7U1Z4up0wH25pSkVFKsZs4iW2fnuMrIoyZTvQMcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Ij2/x2MN";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ZeQ/oTUy";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF32C606A333
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 21:28:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF32C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ij2/x2MN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZeQ/oTUy
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJJaeQm2406152
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 21:28:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	34qvV5wK1mSCIw4+3P3NyCXblcYYtzYAdU0igrAwcBk=; b=Ij2/x2MNdWPX67PF
	MLsZYLlNAgnbRjJDfeJ9Yu+uXEjHC8+Vnn/AAt3sJgKJ05SJ9fJBMzJbPWAatjYl
	Nwmvo377le48/d/LEHm8CdOxFWDwJKI5CX44Q7fXZXsOy96iqbwPFceNBqm28Orx
	pyqr2pqVx41rwh9PUBd9RQDSct6Yn0MrhH+wfFe+j/dDuGSFPSmz9agkGnMh5Coy
	1XkD7HzINqRn78JmOXbirID3io3IpbYx3sCELB+muAnnvHFlHz5Hp2BLc6EdKntC
	TNf5ObnsSdmai5RoqEbOgxVCQuhI5Bvjcar4iPKHujXUCHQaoy5E3/Nma8xKucJW
	Lq5EWA==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngx6j0k0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 21:28:33 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b7c05e9dceso37678137b3.1
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 13:28:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797715713; x=1798320513; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=34qvV5wK1mSCIw4+3P3NyCXblcYYtzYAdU0igrAwcBk=;
        b=ZeQ/oTUy5GqWLq8ibO6Oype5ZpJGrT9iZPG4T6T2XUdWQMriqNiFWQPqu/4SXipXb+
         3Oj/z50077GA7hCqGQHTT24TBgVhCqxYtJK49PxiFFZOsuU72v+tVMX/l7RiD8sOT2VO
         3GxcdJGJ0SQG+8c5qs/qNCcKMBlIkA0WO+J8PMtbFp6/5CLpx54oKu0HLbZ6FioKusB1
         e13ZVuOiKBkk50UrT6WxCZThX9crHMx8dOhauFGoFcZMvq5yWD8HOVP2QA9aE5Pem8J5
         A160MbtijgdbuF2iBln4BVnii75mpBDqw13iqr8XA0Keu0fSMWX8Y7nuZh5RQV6EA+lX
         AEEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797715713; x=1798320513;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=34qvV5wK1mSCIw4+3P3NyCXblcYYtzYAdU0igrAwcBk=;
        b=dGgRolPTR3EqQngKHR75OCnajBUgP5xlI+GWDy1+PMzZeuTNc9318m3GR+gcrps2Ca
         OR87fQeOQ4V4ePYtb3lji9/oc+qOiqyCLlwek5utnKiZSqzUU0VB8sswQuvX/EtMvPTu
         93xcEBqWaFoCmEO2ylBf2MjY4QFRio418LNBrGyeXLUYHJU6Sxs4nzs/S7viAkRkiFx0
         1uS80u97WyFXWMWDEpw1pIBPzemrBLjDKhM0q4xH2Z7FZze4KlWM8NuISpzCrzkgqpRG
         2v2cqR1Xz+SWWxWdD9qWD2o8MVIcsS6V86n2SrnlEdcQpZyPlZZou421a95TD0ScEsAo
         bj6A==
X-Forwarded-Encrypted: i=1; AL+hErHfqsubbDfo4Ab+Lunq4lLdKO0YJCcoG26t1ONZPNJN/78Obiwhd6Gk44NPXxbJS3N2xrH3K34=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOBNnRJAILWiAVukKB7xw2kv/Ocu7fMOJ5ghG99pNCkegSi5Ra
	ftpsg6bGTyEoQmRkpZp1nMZHDlY/jetavVQ1+04WtoC9Y2+lIV0tkP8RQSdn5yyALkbQHrcXUtD
	i/ob7NlE/HC417rgScYDr2mdkcCmgzH/3ks9GeVGQtcnHHEzltkXEfwtFEqU=
X-Gm-Gg: AZFdTZeQqwWAi/z/gRJ12c2/ti7ih0GWQcxlJpbx5RQ4aL5FF1JSjj3GhmzRYtD167f
	WxMaXANoA00Q8tVrex6bTrj1PA5eoCWH90sLuURh1Irb04jjlXthXjLwOm0qbimtDkJBdgIi1s3
	W1sGsEEcxZz9c4Gl81XGvXQCbrf+xhn3Oup0alYIqLYysDGiF9EFxumubgSma8g/w7ZsWgBLjon
	XnYnNpHLA9zYCL9JR4KqaZLQQCAj1lJiOHLF9k2OitfNYCe1WB8gYcnOIPjiAn/I17Y9LNTS2iS
	2mAOxkC9r5aPBXw8/AilEx/R7GueIpQ1fv3ysHccz+qXF5Aa4xecdQbm9yeeHFQXNA45grk043D
	KWE+SjMZQY7M29vqPv4gw9q1PB9aT8sixqhI7RDdntRalj1Hklrp38Ofp8u/dFhb1f48JgmEbsz
	dJbwl2te58pUe6bNdIK/hM1dKOb7x0cG23DpMxSSHmxqVoWGEkwoGXXCQ=
X-Received: by 2002:a05:690c:31a:b0:8b4:c3e0:e175 with SMTP id 00721157ae682-8b8e342d33emr8837057b3.68.1797715713178;
        Sat, 19 Dec 2026 13:28:33 -0800 (PST)
X-Received: by 2002:a05:690c:31a:b0:8b4:c3e0:e175 with SMTP id 00721157ae682-8b8e342d33emr8836897b3.68.1797715712325;
        Sat, 19 Dec 2026 13:28:32 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2d3d4c6sm12940627b3.1.2026.12.19.13.28.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 13:28:31 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 2/2] misc: fastrpc: Keep compute-cb devices across
 channel removal
Date: Sat, 19 Dec 2026 16:28:30 -0500
Message-ID: <179771571044.86765.13883014140548494683@oss.qualcomm.com>
In-Reply-To: <20261213144138.99522-3-shengchao.guo@oss.qualcomm.com>
References: <20261213144138.99522-1-shengchao.guo@oss.qualcomm.com>
 <20261213144138.99522-3-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA4NSBTYWx0ZWRfXyembXniITRBD
 FNcPvLes4/xRdtnFCB0KhOWrQGKVwltFGqjaXasfOeBunbk158PEO61Y+QcvqmxgLwF/m8kaquw
 rD/e7STAkhoUuRKFpRHhvhuwiRUp4N7tklyHzfi2nvYAgOej5SGiziFAjkXlky2QDBL8kQslYze
 jZO6vvtCRfu28HMG5h4vEj8gJSmhLdXCuQG8ZMlSgYv4umc3SOZ5Yow4ReHmrjeqAdQsvP5QGQI
 doOtyeIKN4VNQxu7fkSFCxkI2GUcDLvHxk1rBe5ga6xWdJuHipRfIyKnfDNsdNMV/F3Or1lJwax
 XKdfstAyg/CU6a8n8phwO/t05yRQyW05k/B+dm4CK4bY5m+REgpLCFZvxWtS+L06xvimtPu9MLa
 4nWH8R9eGfPX2Z6+cx6t5keoGUjB2ABMMv4lkTkSMrI6pXObSs+5e3Gw3hXjklEC0Nd9/K9NjAo
 ZM8F5Cw7xwjBCTKzcRw==
X-Authority-Analysis: v=2.4 cv=Crcq4X4D c=1 sm=1 tr=0 ts=6b26f701 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=u6Py0tYC9dqGaUU-lAQA:9 a=QEXdDO2ut3YA:10
 a=kA6IBgd4cpdPkAWqgNAz:22
X-Proofpoint-GUID: ge_pS3lrn2RBL4dRYAQd0Uu4TFPAA3DU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA4NSBTYWx0ZWRfX1MJ4V0RLu3kY
 6Gj5vOrsYqw6o/Y6m7TzBjFZepJlkbNqMoPbrvxP2pbfFEk+rYJ11M74DMi6QMV+N43huwcRUYx
 KDxcaDbk2wRDpJxvpdLk1CfrVsKKkhI=
X-Proofpoint-ORIG-GUID: ge_pS3lrn2RBL4dRYAQd0Uu4TFPAA3DU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190085

Tested on Hawi MTP, backported to a v7.4-rc4 based kernel, by crashing
the CDSP during an HTP inference. Without this patch the kernel hits a
BUG in iommu_pgsize when the client frees its fastrpc buffer after the
crash, and the client hangs; with it applied there is no BUG and the
client gets an error back.

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com> # Hawi MTP
