Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796508230;
	b=imtIi1jU2BI8Zy3+cVC4xJPI9QdzfOGXjA2tv+tZesm/7wmUUamMYeJDzXJubIvnMbgu
	 vLCUhV7QtNrwD73EQA0uIMFKmdE47t+AqE88EMWSW8MUYO4KS9elnZyXU5JPKZ1Qt0tNg
	 pq0pRTGpYz4LeGAum5ZdS9w+57ZX6D31LpMirW5k6GeEn8vZPvxeBr+jCxqWhGDxXHqAO
	 0xvvoLf7w2Jtyq8LxOH59AUoppjSmRA+/vKSIE/BvJpcDemN3M0xSntVsWEBgRHklbpIJ
	 cCqFlArUB1Ew5h5shVm8ieFCqafTTE0yR1PSeKRoWc/xF/3bcycVWjLvmLaE+LwvVLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796508230;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IdEnCFt3AJw7d1xBSKRtKl+DJIrrQnwK9ChBxuAiDQA=;
	b=EMkqB9OmaoBYu7ZmK3HIkNEY8v8WKBnKdjp3Q2o1tSzcJmD4OhlzNfPVnGHgYI8/kJej
	 6QbSxoCtQwetyFPDUotoL4wJlBYgJoyuSSkTUHj59/eYujROyF3SzHL94qGC1FpEfRA43
	 L4KkA4lxwWd5VbEG4veOzO/5eeH10H8jfg0W7WfwbFAHO4CbN6UKvdylZlIqTZk8A5Ezr
	 hRvbQ81jcptPMjNAouHz0tkiderq5F6sh3DtovqyWYcLpdGLfSZgbKWsKbW8LZdr721wW
	 Lxpebrmq/gS7btkg8RlFOd7BI6HGmrEUQdSzQnJX+txG9lGxYU3LXnT1YkHLaH88sXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hvkh3Mm+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LhQBRAPH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6F6D606A322
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 22:03:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6F6D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hvkh3Mm+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LhQBRAPH
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5K6ELB1784547
	for <stable@vger.kernel.org>; Sat, 5 Dec 2026 22:03:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IdEnCFt3AJw7d1xBSKRtKl+DJIrrQnwK9ChBxuAiDQA=; b=hvkh3Mm+r4RFcSOs
	7utJnZJggO+SV2kmooLJPJmS5EH1xlBWAw+tFilHNR2dUiQSbjaxgwN648u6Hsc2
	cpkBImTvJFWxgPdPVK5/gHwWR0JA5b3sbKsyLvwI7JT6Y7qJJivwOxLJVP2AFkzf
	hqJ4pinfgby+cA1Re0ZXVT2aNUlFAbHpp2k872e9wTzL6250XYFj/6pUSONZ1uoz
	DrouKqaodJH23uKdhe9ygy9tifPZ9xE80bUypS5okktehVZL0Nn/ZZ5CfSmvMjYH
	86u5bUUft30ctEzQxL7SOys79d6t8sKTI9dS5r04F3bdwKI13/qKq14B2Q+Piere
	30r6YQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbw8a72u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Sat, 05 Dec 2026 22:03:48 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-946038e22f5so467958885a.0
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 14:03:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796508228; x=1797113028; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IdEnCFt3AJw7d1xBSKRtKl+DJIrrQnwK9ChBxuAiDQA=;
        b=LhQBRAPHnqlSdLvh7udFFmXVFcy3MbOeZTe3v/KCWWp5YFWjtzKt7fGCh/3ZGP1OZy
         ToA0pObPkTiEcA6JvMVEhK4FxXnc+4QmfAvYKDbD3Gs03ri/nak/pdM0BDYDId/vKjMR
         TmeWyl5plMKIhWfXkpXYOPGwNJ1i4ztqzgPwEI2BJi5AEt5pdGMgNL9XnTDcwLdSBv84
         sVZv4pNm9jufp2AjYXCUX1xYbmEupj8kuXSELpwFsJh5E15OWS+cwjXWVTAoWtm89kzz
         7TAVmgjl+/VOhIKRdCYCRi/VD9wgblABZTAyIJKKXGvfLrAjkvSfQ+kGbq2F5vCT1cn7
         Q4Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796508228; x=1797113028;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IdEnCFt3AJw7d1xBSKRtKl+DJIrrQnwK9ChBxuAiDQA=;
        b=zLGRRb7APkrHJP/VAaXQySdIXfyNQPIfb7PLPp8/NGk44C77kzypt1jyLEvn+HT33b
         ozro9XQfq91gXUL8PjNgIbERIRXSYoPfpQwaAbF5AhwtN07Gl3uIM9W5jAQrpDqSO9bn
         LDOomrBTZMlvT2B4LRtks0qnGlbbasQ+nmlu0mghJwK5fghpdQHo7062EeuoGT3VGdP6
         DgELuixFs04PVW6k3qDW5Wz8emvooXtD+J3C+fFkiovGLtjjjk7UdJb4JJtFXCAtGGBZ
         xHbhIqblqCCr/6oCZqdfENbEwmMWDqBiPiAQhxcal9Oa+AbcxExBdA7dod5TTXXqLk/R
         d7/g==
X-Forwarded-Encrypted: i=1; AL+hErFWcY4nC6l6b33upSUoMm2MrWFxdyXTaBtB3Y04buJjvtX+7QPGkbRSO+X2iSp4cWTh77fcZEI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/IYTkQ9GZDaMsGrQjmRRNdUH7bJKbUZ5WGOrmWQ9HBKW1MGq5l
	9nj5Igvo81Tb/qxddfbSa37ZWqMlDp2Sd94JuvroAsjsjatSi4l/nM0OOlBriDAI+umLKVVWBDO
	B8i+hhEU215pcXgvd+2/AcTFxF+rsah6/DRAjPvqBcjzhqk/5Nptx62GaLdQ=
X-Gm-Gg: AZFdTZe09Lt9k9obCR0BxH1i40CofXNSnWInnBmmVvpktcXwokPdd+1tK0zU5C+JiO3
	sMK1y8NoEaDSYUNp3dAFDWqZzmkqInDlAwMhwXZUZpya4Q2v+EsgSjFs2FzAuV18u+cKdGYDo2x
	xXRhblvcJ6FFlKGPGIZdQnLmrl1Q3Oy4tIIH8fO/iCoYPzukmo/eibr1REkHhoOnyn8tRhYV+ti
	Wa9c/NY0ku1HaCPAfkV1x/7Q50sVok42TF8WXnnHR3Sr141pYkJoSG8PHsF290uv+e8nE/omGub
	ny5sJ7Vsr6XcSKEkC9WdhZ6fk48IBxZ7UCaSNfULzqjAh7YU/q4zXVJgvr2xDSUq2t9Igz7KT92
	tPdqB46/b/hPIezSLBmcj2FLfauHO0QXZONB+oVvfUrazcSeWJXkD3SSXbl5i/nEE1KyjANSMLN
	g=
X-Received: by 2002:a05:620a:450f:b0:93f:5445:c661 with SMTP id af79cd13be357-94a82de282emr952381585a.57.1796508227800;
        Sat, 05 Dec 2026 14:03:47 -0800 (PST)
X-Received: by 2002:a05:620a:450f:b0:93f:5445:c661 with SMTP id af79cd13be357-94a82de282emr952379085a.57.1796508227287;
        Sat, 05 Dec 2026 14:03:47 -0800 (PST)
Received: from hackbox.tail37bb1b.ts.net ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbdff53b41sm289977885e9.0.2026.12.05.14.03.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 14:03:46 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Abel Vesa <abelvesa@kernel.org>, Peng Fan <peng.fan@nxp.com>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Dong Aisheng <aisheng.dong@nxp.com>, Shawn Guo <shawnguo@kernel.org>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: linux-clk@vger.kernel.org, imx@lists.linux.dev,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH 0/3] clk: imx: imx8qxp-lpcg: Fix the clock-indices parsing
Date: Sun,  6 Dec 2026 00:03:27 +0200
Message-ID: <179650806957.1763228.5964750472600461124.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261102-imx8qxp-lpcg-duplicate-clock-indices-v1-0-1c3fc3fe727c@oss.qualcomm.com>
References: <20261102-imx8qxp-lpcg-duplicate-clock-indices-v1-0-1c3fc3fe727c@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA4NyBTYWx0ZWRfX0Wix6lupQnTI
 Czcga/REWrTqGWjorAToxB01PqDsoMch4RCi6TMIbsi1/x8JgcC0PW0Qqsgmhlg//YQzvHxYx1d
 tZz8lE43ZrpdqOPjF7IuEyd/JUhvPOw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA4NyBTYWx0ZWRfX9jKi8UhcKhxt
 XXYJ2vMJwnq6miFHjtnhynDSUqnxkAkdHzHg9CxZehf3dEi340gNh5c1uUF/YrxGmLFMa29yjZF
 4oI+XciK5KLIenwIOB7nBpyQTNonM2mBD4Hi5czAUywDv2nReA6u6jfS5+FF1XJB+wSTRRBqrIf
 eiAOAe//Kp564SWXaFW+D5lMGbpTv9q6pMs0MhKgrhaKIExRPdAqiwD/Jjqy8mvSsivx3gN380W
 TS2ybIeBXVbIuj678yCeAj6hd7FqFkQch3Ud+EWjYzNjx+pH6r0YeGiLQeN2svC0lXmFxHNgBTO
 c6b+JgBtSUikPxYewEyHKBTDkk+ZGJH04xkck+91M1VJfkOX0vmvYs+OeYkVzLLY5EjoKA1izAv
 BXyqovMxysFFvUf9edllsiXX0tZoXwg3BSZlP5HnwyS7/SgEmSbzYha6xhVqCR+GbgnWjdVgc/P
 VzOKmEAMvoBReUTf3qw==
X-Proofpoint-GUID: 3AANLj3VFtSIEB6UgAEl9hEeao9MJvGT
X-Authority-Analysis: v=2.4 cv=b7cncdGx c=1 sm=1 tr=0 ts=6b148a44 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=tLMlQ72j2-ukZg8GgxgA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: 3AANLj3VFtSIEB6UgAEl9hEeao9MJvGT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_06,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 impostorscore=0 malwarescore=0 adultscore=0
 spamscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050087


On Mon, 02 Nov 2026 13:48:48 +0200, Abel Vesa wrote:
> imx_lpcg_parse_clks_from_dt() trusts the clock-indices property of the
> LPCG node. Duplicate entries leak a clock and make the error path
> unregister another one twice, and more entries than an LPCG has clock
> outputs overflow the on-stack arrays the property and the related
> clock names are read into. The first two patches reject both. The last
> one makes a failure to read the parent names return an error code
> instead of the number of clocks.
> 
> [...]

Applied, thanks!

[1/3] clk: imx: imx8qxp-lpcg: Reject duplicate clock indices
      commit: 1c13bef128b6644ab53e08e8b1d8fc5ae38d171d
[2/3] clk: imx: imx8qxp-lpcg: Fix stack overflow with too many clock indices
      commit: 0e8978abd53e82556af0ce52a9ab4df961afb0c8
[3/3] clk: imx: imx8qxp-lpcg: Return an error if the parent names cannot be read
      commit: 6eba3fd48a2e8e488063e43fcabe1ea84fe5a562

Best regards,
-- 

Abel

