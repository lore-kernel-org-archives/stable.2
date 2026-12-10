Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898721;
	b=1cCTWCeK+MKAKWljlQ5J8vxV7cuokOZ1VhTwV1MGSDdFYhn/H0YAphEF8PDlJjO4gXQ3
	 eIDBNS9kijtPCAQs+7GbOQjX8yJkPt+XtoJF6WWlE8wpd3Iagc47vY2nnx3d0Zlp/K/aL
	 RYqQtU5V4nd0QtQk3pAN4HCgX57YB03QNTe9ZqIsH3DRh3AgKCVTlOv0AEyTJfudp8GfC
	 n68LFisAD1cv/+FqkHCQjuUuP91ilxVMLffaxaxOMcj8EhCqUIz0M/OdG2ZRYr4IKdu2+
	 +IqiDCTKQvy5+dBZlIu+IwlXA1IklpNCLHezaf34AdnOldsM+lLltSMN8eD7XAXOUgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898721;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=X5byt3vClgKo3Uo18++kZjxhn5Scvy53mdDxbW/Irt4=;
	b=5mopa3noJR5Jkq0S3gafFqB6QWr6uGtyivVzIJnPr6wBnWSXiRxgFSzgdQX6C5uOFVD7
	 YU59PYaXPUIPF9iyHMlwevGgcGwNNJJXjq6U6J5gRmnClvVShq//00U7UsrxaXODuyTOa
	 z8IpG4EsRKXw0lEmHqoOXpufIocI1G87ksqyTDv7MKeJrDxb27hhiXD/cVxL0BuVYQ3Cq
	 b/txE80HsmXk7+0Sn1KK5xLRikVq8qaiOhRqtrr+VkbrEonIIiF9OMI5RRB+2hI2NsymN
	 JLgu1XUh6MlOhyLMYm162EqeqDJkTLplGXSt7IWQRcWHXJ5TH8t7ghe7GTGH9S33r4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Su2IKbB5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J4lnKRYc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D4FC606A329
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:31:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D4FC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Su2IKbB5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J4lnKRYc
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7OCMO3749417
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:31:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=X5byt3vClgKo3Uo18++kZjxh
	n5Scvy53mdDxbW/Irt4=; b=Su2IKbB5La4vO0Adb5yFcBT5N+L7+n7OL6rBvoGF
	0My1PwT5dNyy4i31aKX8hwRMgqNOchqO9rtgy1aZC7r8C3ZOdz8p4raZiq41XaW5
	yDKYWJsJxf6EsD91ZmzLCkj+Q5i3ZigS+52haWfSOObR4xtVmDhTD31z8VgBEK8z
	o7cEF7naGpyiY3Xd468aFTjR7c2gsxV+kAOUHYe/ifR+6MeTCUF1pQ1585MRaYWM
	bKyqefiM+jsnw/g9ZXRjdeKpuoJFJzk2T8uof2In18XvLdh1FnMFgle6Ym0WD+GH
	uvjFwnbl5/4ramvqUW3JFc6mJ0WgLFvJjfiXnTYzxBhW2Q==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnpgq2h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:31:59 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7db196d1845so437093137.3
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 02:31:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796898718; x=1797503518; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X5byt3vClgKo3Uo18++kZjxhn5Scvy53mdDxbW/Irt4=;
        b=J4lnKRYciJTRdLyvoqhZZ5EmlNaXAGYQvL9AfktB1yegeUwvo/6cEDLaO6YKWKE5bU
         NoM+dloxII4qLB4wo1iP1DsuUtIY1QhKKbIkxIkiWcI9Z9zJAmP1hHjlhEE7NmZ9vfJe
         iTVybN2w1IUZA9ulcufLYt442SzbrrtagBn47NjPn47LyUKdu8kDVqp60VXNxwmU77UK
         br3hTBDC+YQrpPtf9X/LXsaJxp4auK1sqbgs/EabF7AqOu7AzBnd5+ZFgHDUER3Y6Qzw
         dueS+NagA5yPpBobVsbStFcfyd8vDCORkakNL1CG4Ov9qA5XNkToDvMDXv5M3Xoxr4ml
         T4rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898718; x=1797503518;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X5byt3vClgKo3Uo18++kZjxhn5Scvy53mdDxbW/Irt4=;
        b=SchF2v3otMpp5Li4NAANko8a6p0LqHk9dGbLj6HLOrmQT+LSKFhS441BcjRxv8GdcM
         JR23k5WFXo7Ok3e00Sot8UlI8vL9AGmkA5VxfkmlodjbLforvm1gUw7gz2+96sQ2OHDv
         NiHuJ0gKTv5sZN8arHbjnDrjhf1nTyvxS3WOJz5XZ9yNjtrW+/mmWFKYKyEIyT3wQ0hs
         ylHSP88CERMeVU6by2aKV70CCTMB7QojrmhfZtqscy1lBrhnWKx4+B/lc8cfbxLMMx3M
         YDQJAnSl4AdOBI2Qz716hhPHGfck6rQN5AtKdO517yAmkBXG80H0YMjQbsiR0CBKWf6U
         sX+Q==
X-Forwarded-Encrypted: i=1; AL+hErHdQI6SnivNNjBELjwsn36e/rh+YpVbCVZvWMoUOe9Qe3ksaOj2JqgLuttPHAmKxFmdnkEaaU8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEb2ehPisPohrJcPq0qHiHUYv4bx9q//2X9r31VONcqpRb9A0O8
	C6nfJUc7qgskOLpt+CoKQ0hgoGcDxgPhHboY4BocayoxPDbsSA1oQwQ44xHhUjehCWYDiCSa4ZY
	yoMwGsnHUq6lCO+vDu199Q7oyUfa0zATL+EFP7TYAWAMM2ZTgtlVWgwFZNVjXCyh8SmQ=
X-Gm-Gg: AZFdTZfHkGNONSAXN8tYwaJ4Enq3ISQKbTVd8zXTY4mropXFyg0hC+9Wqtep0OuoSPq
	BjPJIAQaXt4vklXmub0N6R6sZXp3CEhinSOsRmRun725Xc/t/eeCL2+hru/wTMKi4vye9fpzSS6
	2A7b4xvwPJdTpVKMRL2M7OLAk9UlGQ8NnhVEpvsakq1n3GwCpM7kq2Tq8LIgNtrglu7gVCgzGma
	MWBb4zyi+z3/mrPFf2t2Zqhf/Z5ygzWA+WBWG//gBvs/2FgKn5HjWW7aHBpv+nGuoZbrjGVMJ25
	ZQJ4dK66YknH1qBJuhB+WzBl6ZzxtIfCAJlu/iR8stfgzxNQK7c6nnXjbfl+K+io59W6FHxeaVO
	gAOg4n2tcuji9QTN6Y8VjYdm1q8XwG0wmk5hYz2jUKAC9jgVuLabLPaaxLIjfCBdJaVNkRQ==
X-Received: by 2002:a05:6102:6f09:b0:7db:1ccc:42dd with SMTP id ada2fe7eead31-7db48ac8f5amr2634289137.4.1796898718404;
        Thu, 10 Dec 2026 02:31:58 -0800 (PST)
X-Received: by 2002:a05:6102:6f09:b0:7db:1ccc:42dd with SMTP id ada2fe7eead31-7db48ac8f5amr2634273137.4.1796898717919;
        Thu, 10 Dec 2026 02:31:57 -0800 (PST)
Received: from mai.linaro.org ([2a05:6e02:1041:c10:7d20:e20f:a77f:4ef7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0291f1608sm12439048f8f.40.2026.12.10.02.31.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:31:57 -0800 (PST)
Date: Thu, 10 Dec 2026 11:31:55 +0100
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>, Peng Fan <peng.fan@nxp.com>,
        Pengfei Li <pengfei.li_1@nxp.com>, linux-pm@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 10/10] thermal/drivers/imx91: Use
 pm_runtime_resume_and_get() in imx91_tmu_change_mode()
Message-ID: <axp_mymRyrg1-cyN@mai.linaro.org>
References: <20261203195529.3063246-1-lee@kernel.org>
 <20261203195529.3063246-11-lee@kernel.org>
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
In-Reply-To: <20261203195529.3063246-11-lee@kernel.org>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MSBTYWx0ZWRfX+yBKLRzZHTc6
 2tAfgup3njNzLwb+BEw8b4PvI/vU/b5nmNoR/3nxzQPvjxxsliRcW/V3k0Tc2ji+t3kd8jVRUoy
 M5yIIHU6C2v/jqEzq6TIEw4A6zS4g92phZP9vc1juBeJ1X2jPjpTb6WuevWjeAaQBj5vgp8/ubo
 +ZQ5PRDgi31HH1lG31GWW15cKb3wFLYo+usMd9Y+mbPRk9ZJY63lyOMc3B/5+aBmDI2X+wSmlON
 y2eMfrd/p4dAMJW7g13b0XsCH/eb77g5qOh7OXxvECICsrsuD8feUSaqdkaFsunOH9M64F42Fgq
 h6t9L2kRDDrcmqGYw4Hl41psuPgU6NPO8lJ2U+PGGRTb3jByUW1YhQDr0dWssYmZ3IiKdKiUAlj
 P+ZNM950qtnMB6mmXJrSw3RyGuuk6sc5Nrai7aI/Wca+qGFr1aS4EsI1P0BKGi7VMbMFa3gFhRm
 DaLGfK5EkT0Q1Ca/Qrg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MSBTYWx0ZWRfXyWb1BVw6EXpp
 t3XX3RMw6RvrD1QB2bc1udeqarhjXotIlP8pAeJtNI8KNOPI1CaB5MA0da6qU7Tt0N3LQ9+t6da
 ltlpPWn5dAAVT2c03ONWfflHtXmry88=
X-Proofpoint-ORIG-GUID: okQcl8s3RNnI1PzfchSycDMxapb5AW7M
X-Authority-Analysis: v=2.4 cv=QtbLTlyd c=1 sm=1 tr=0 ts=6b1a7f9f cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=c92rfblmAAAA:8
 a=VwQbUJbxAAAA:8 a=NXT0im3LJDLon-yWyvUA:9 a=CjuIK1q_8ugA:10
 a=-aSRE8QhW-JAV6biHavz:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: okQcl8s3RNnI1PzfchSycDMxapb5AW7M
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100041

On Thu, Dec 03, 2026 at 07:54:21PM +0000, Lee Jones wrote:
> When enabling the thermal zone, imx91_tmu_change_mode() calls
> asynchronous pm_runtime_get() and immediately writes TMU control
> registers before the device has resumed and enabled its clock.  On
> error, it also returns without dropping the incremented runtime PM
> usage count.
> 
> Use synchronous pm_runtime_resume_and_get() instead.
> 
> Fixes: c411d8bf0699 ("thermal/drivers/imx91: Add support for i.MX91 thermal monitoring unit")
> Closes: https://sashiko.dev/#/bug/linux-c0418783-a24c-4ee1-a794-72b47eb4dfce
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---

Applied, thanks
