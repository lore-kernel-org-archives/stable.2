Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932304;
	b=5P+94BfMzruOC1tj39m7PM4LeFCbXyfmr2+V2JDgufI6VHGyAZT3ckWLwX7uds6ItvJ2
	 huZ5WGgo7Qnxc2dUqUitiE/nHvw028e0/twoF0fGb7Nrf+hAfPc9L9tNongzREewa6tJP
	 cDjXvO7ZzcMBJA5OJuxISe4XuhRUxB5WDB//iOrbr2GCK+ud7CmG1dpPGX+rWAWp7cTZQ
	 ku+jkZRKDt9XM7acFffGG2wvsZfOj60QJsn9a7EKL9bBpMuOOP4G+N0DBqe//OqtuYa1+
	 fXwy1kVZQFdBT/4YjBqaSIRaTfZM7eH1FQmcMa1SnG55+tyqydP6Hq4zNChx/VrqBWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932304;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qdrkk/rN2VKR05D9MG/hoXggZEHcGgi8p5fpqAx2Psk=;
	b=j85BZ16mltehYGgcmNj+7XI6A0X2L/V3dHzkh9nsaff3NRtAYQ2HWEchtHhaN4o2rcXO
	 mKVfsz0RY/rSFnnKtX3al2e/A332oPoF0sDddalIyqyItUadRb6ln4v/N1oR6phKeEPN9
	 m5gK1mcibO7PP7GMhdn4ej5FxcxJiOx7wJahMCuXLxu3EDPWwyQ8/Pl10H/5k+008fMPU
	 zPqZDMXx0bXucGtWxw/JO602ylWa9kk7ibsmjt3cInphTMczFJa62qp5KoVAvUkG5Pz26
	 PnQ3zQhIIodp0fIJXTvJEC0vFNPgxzHb2bGO8wITOQsTp3GMesVkl4CNwpZ9qcZtnvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="R/1Yvaxy";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gWjR5elt;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA219606A336
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 09:38:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA219606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R/1Yvaxy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gWjR5elt
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BLSY610081
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 09:38:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qdrkk/rN2VKR05D9MG/hoXggZEHcGgi8p5fpqAx2Psk=; b=R/1YvaxyJdkTOHRZ
	cHFxla6a4QocNdpF+3PZWB/v0DgdH/04f6hNaq2GT0RpHrPpqPj0eRJ3xV191+Kp
	jQr3oaUdvWtS807q7bd/J9tBElrl8V6mhBYhNStxJHkYBHjVp9jMC6/LRdKCFa7F
	7DrP5o3q4MCTIz3Yn+gTKr7GJSS8EI7RwF5i9jsgJjOIQ7zYYDvBmKFAZNQxV/HM
	awowD74M0bTxr8lTCAy5jbN03M7bFuT/7yeIl+1j11oX1QQerZBXRD/NFbSaPCDK
	EzrtJ8igtZ5l00OhWER2Jw/K66kRIwGQGFVrNw33aaMrNGhep4vwRCsWiDlIMGFi
	PRq38A==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj5t92hq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 09:38:22 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9308eafb465so81718885a.2
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 01:38:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797932302; x=1798537102; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qdrkk/rN2VKR05D9MG/hoXggZEHcGgi8p5fpqAx2Psk=;
        b=gWjR5eltp6i6DawhJLnVC+muvz6C4FY4bvqW7lgl151O9oko8F6TE317ztraJQpRIN
         1jQSZ7PZGwE9neGQssH2wQu/8g43mU0JST2wzUYvTecFpdb0zl7kZcw5DuVTHX2RDT22
         nFWENNyVUbuBK99iH1S0nV5BtAcvuMOZnyEGxDxpgshE2FFlwG5+FnE+xGB+kVqcgvyR
         X1iyx1adKpPhD8Y8EGogegK3fGVYLprX1SvWks5YnQGJSkcox4Fu2bBGf3c4OVKSzOzc
         1wISNX2LgOzEMgJ3oiZfybrK0zmdXiSheS7l0aeTqeyR3+M2uAJ/bqEFvsj/7aJGg1jr
         0e5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797932302; x=1798537102;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qdrkk/rN2VKR05D9MG/hoXggZEHcGgi8p5fpqAx2Psk=;
        b=iA1CDw6uK6QcxwuN5ObnXFrENUWuesYo1lTboYcDMqRmQ5fJjpy/3bUR8oeZB4b3xD
         j38EQOImT79DOwHbUGczuz679lp+eKa3aRgAGSTkiwQt+6AZNMrwysLfLlyKUh+ix5vD
         L7fEBbPc5gVrr4taqaHhKXd8saSuNWp9oBzuy8bwVvMI/alPd9X6UH+r+SAcPGtYJ2Vj
         QcjNht4Skq/+6qSFem6eGIMlmf+zZJzlrsoPrTCIdyn/j6ia1MwJ2tbP+Ga6ljiQeALd
         LOLrnGLhZRtMjRFrMoROjrZFkZsawU+ndzknZicKqCPpAeTNGT2mcC5oW2XCQDJgO2Iw
         yZ3A==
X-Forwarded-Encrypted: i=1; AL+hErGi2AgucnZ0QZ4CiqI/UWLYsGOGSdXzwi3ZkNzbKRLk5tNilHsXzI2fRpaVrY85Y6o0AXptaRs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqllDxSzHi6gHQ4d859GeQvtUpgAe8BlMmJRGTgWGkKfrXlP8U
	bFY2qvwUBufSpZJhfN6QlKr7AgJHrpY5haXaV0vVwicG5pJZX73Lnee2fO5MeyEIKBYhOoxpOav
	YSXwyjjRwUr+kALYGzH70Fh3LXw41wgherzJIez2dzb4RprGXrzpVLIzm0Ok=
X-Gm-Gg: AZFdTZdLfMcUR71fzYEYFh4T8Jd730x4WRNzf6ERCUdWXK7xTevXs6ure2ZrxxYMsEU
	VgiSoRPUYvkbXiw6SvpF98LUOC5GuctpPQsr0tWEVS6RSrpnzCZ3pUpsMYfOWEaJaQQWS12+jx+
	F1kM9m76ovTnuPtxD7UgghkAkudLs1ZJaeg83PgwTMjKgZgLHFURa3K8qYR5PwwPBHnjQW0dbhw
	liQ8rICiuh7FWYmJwDKtDhveLvVXTZ4mm2TRXoOVWbGXOePmVJD36ZDTcz9P5gqR0gLgqCDfPtx
	ogaq6qrEmflk1YPipaW9na4qcZgay2bTfCKcEybG8w6fuEGziRD/2CpcZ/oKM1rMgKQcsfhoVFH
	OfstP3xNWDYmxNrCghFzy7xCnytDvf0F9BzZ1b6F+rIrx1YXnWMgtISONEX9m9KMyvb9t875I8m
	KFrHsJVtVL0ic1teVUteyj3Hi01+iT4If5yI46WaKopReYNN9kHN/mmLN7INEJOsmQ8YVoIjnKf
	NzG0D66FF2OHw==
X-Received: by 2002:a05:620a:4412:b0:954:517a:57d3 with SMTP id af79cd13be357-9562b5549c2mr214868185a.15.1797932302142;
        Tue, 22 Dec 2026 01:38:22 -0800 (PST)
X-Received: by 2002:a05:620a:4412:b0:954:517a:57d3 with SMTP id af79cd13be357-9562b5549c2mr214864885a.15.1797932301722;
        Tue, 22 Dec 2026 01:38:21 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efb1526b15sm18183548f8f.0.2026.12.22.01.38.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:38:21 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 10:38:17 +0100
Subject: [PATCH 2/3] dmaengine: qcom: bam_dma: synchronize outstanding
 callbacks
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
Message-Id: <20261222-wwan-fix-remove-abba-v1-2-b46ee0968956@oss.qualcomm.com>
References: <20261222-wwan-fix-remove-abba-v1-0-b46ee0968956@oss.qualcomm.com>
In-Reply-To: <20261222-wwan-fix-remove-abba-v1-0-b46ee0968956@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        Andy Gross <agross@codeaurora.org>,
        Stephan Gerhold <stephan@gerhold.net>,
        Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        dmaengine@vger.kernel.org, netdev@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Hongyan Xu <getshell@seu.edu.cn>, stable@vger.kernel.org,
        Zehao Gao <gaozehao@iie.ac.cn>
X-Mailer: b4 0.16.0
X-Authority-Analysis: v=2.4 cv=XewcX455 c=1 sm=1 tr=0 ts=6b2a450e cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=bC-a23v3AAAA:8
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=QDUUISKxfnAYl8vDM5MA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: w55fxCuhXIQ3uxnpUpmt9ytiD56CDoxW
X-Proofpoint-ORIG-GUID: w55fxCuhXIQ3uxnpUpmt9ytiD56CDoxW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMiBTYWx0ZWRfXzJF4ki1GkeAx
 yTCRyh9AZG33ceeMSjfu+qa0O7gHDHre7Vi1ufkvH5aIEmT67bGq4QiySLZ9OLT+E95xWxrrx5/
 kZx/3J66+vzKy99KqDVl+oiCx9uhn6s=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMiBTYWx0ZWRfXzofAnvsws6KG
 MhUAd9O327v0r0PkJEIXTpad/KCPNEVASgz5xpCLwQ1TT0uG+tCg85VMwaZ21wKGPjn5X+1rPIF
 WRXkhFfLZNOIcBu6J3cWEgDOpOvAsAelq7lRScmKc8YsvLM8o3ipe6uNtqG5PXhU4zjLZZHhNMw
 EHLtGhNA4ZR87JV/K3m8I2v8ksiRzELiqMjrf0+4/txXHC5IP2pIZey/YpM66AktSxgEoUK5qQz
 pVuYc+xcXbZ5s769MN6xOJnEbKD7KWqB9S8/3SGYxxzAra4a3X8V8aZ9EjUQEGmbBgje+ulXZ4c
 QC53JhGtT5IukfO/J7qHLPl0q/sqpYLT0B86o5OsBum/YqkP2Ykwdj0l1XdihDeHaYH852D9lsn
 EFPWeg5pi9Mts5vPZNq+uzPLcKixf6PILTMT2pPUN8umqGTUVcfzurDwsi0+KtVXkTj8msK1e2X
 dwWvwDtvMfq/9ZWoaIw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 phishscore=0 clxscore=1015 malwarescore=0
 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220022

From: Hongyan Xu <getshell@seu.edu.cn>

BAM uses virt-dma to invoke client callbacks from a tasklet, but
provides no device_synchronize callback. Its terminate callback removes
descriptors from the channel lists; it cannot wait for a callback
already spliced into the tasklet's local list. Likewise
vchan_free_chan_resources does not wait for that tasklet. A client using
dmaengine_terminate_sync can therefore release callback-owned data
before the callback returns.

Implement device_synchronize with vchan_synchronize. Clients must stop
publishing new descriptors before calling synchronous termination, as
the DMAEngine API requires. The BAM-DMUX client-side publication
boundary is handled separately in this series.

Found by the author's in-house static analysis tool.

Fixes: e7c0fe2a5c84 ("dmaengine: add Qualcomm BAM dma driver")
Cc: stable@vger.kernel.org
Signed-off-by: Hongyan Xu <getshell@seu.edu.cn>
Signed-off-by: Zehao Gao <gaozehao@iie.ac.cn>
Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
Link: https://patch.msgid.link/179474327837.103840.1575327107966587170@seu.edu.cn
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/dma/qcom/bam_dma.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
index e62e411dc8f8..8cee883c1822 100644
--- a/drivers/dma/qcom/bam_dma.c
+++ b/drivers/dma/qcom/bam_dma.c
@@ -784,6 +784,11 @@ static int bam_dma_terminate_all(struct dma_chan *chan)
 	return 0;
 }
 
+static void bam_dma_synchronize(struct dma_chan *chan)
+{
+	vchan_synchronize(&to_bam_chan(chan)->vc);
+}
+
 /**
  * bam_pause - Pause DMA channel
  * @chan: dma channel
@@ -1359,6 +1364,7 @@ static int bam_dma_probe(struct platform_device *pdev)
 	bdev->common.device_pause = bam_pause;
 	bdev->common.device_resume = bam_resume;
 	bdev->common.device_terminate_all = bam_dma_terminate_all;
+	bdev->common.device_synchronize = bam_dma_synchronize;
 	bdev->common.device_issue_pending = bam_issue_pending;
 	bdev->common.device_tx_status = bam_tx_status;
 	bdev->common.dev = bdev->dev;

-- 
2.53.0

