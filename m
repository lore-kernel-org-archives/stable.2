Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587879;
	b=kh6UkYwmzOdf/K9DZbyGbutacXvf1I5PkzljO2Q32uLsyT0ngOkqPts6oIx0RCXv3A2S
	 eFd3OVSDpW+8sOfUb8A3NF1vfvdt0V7e7RI0lDzCNNy0awuG8ciF9YWvN2ARsaV3I6ZjC
	 SNoVuFHk/3f2g2JHRyU2a2bToXpHna1B61g6uvc8b05qaOYYjDjoOrXe03wSIsBO90So+
	 Bh8rVMZ+RipjXN9+y1KKodL70P57QEAzoOx2oNvE1aJnzNbAtFcE6y0i1AJjB2durmDYL
	 S/l7W32L5kZY/cIClN68PB4V7VEVwSHSEh1YVmuAbsRseLfUgk0NoXr8I/uk28Yu0pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587879;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Iv4yceXhpjLh11Pdyk72mzwXX8GAv8ECYAyoZjjlneU=;
	b=s24KtZo1juCrmks4ox1c3I4Rjb/ZJVT4lAuV8UNgcIjruDKKDc9htbHtN2Mg+pcHrHI9
	 zSvHiekvCI4Xj6DPutssSZ4c4Q2obcs9eH52Mx70zN70q83puBx1qmcFe6XM6fZqRjg09
	 NdssByfE6IsdHcUnfb4hnohOVKb4RAGYyvDT6uLuK8j9dc5FcFvJ7v174dIAEJrXQ3u+F
	 nJ99J4rQyDKoNds7cyIF+W5gEOqFnEQn7yM699ANuqHTWZgt1WrneroDtqTl0MwTVbXBx
	 uI0yUN8N74Q22HpSBVCs7dJheWWa+/VvNEVW0wYr7rlgNFx6xhFLxDYUkMPKnLSoa0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P27M9uQL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=enGz6mRd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D709606A334
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 09:57:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D709606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P27M9uQL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=enGz6mRd
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Psaj2852072
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 09:57:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Iv4yceXhpjLh11Pdyk72mz
	wXX8GAv8ECYAyoZjjlneU=; b=P27M9uQL10UJ4r17ASCG/482ai+UiGyC4Yb3ch
	vmrcbE+4YzoN336B8FxNTzqX55SwdQj/p/3+68yzTJ3fX9XFGXmBvQuKHLnkn/+m
	vhJF0j2oRXHVRSbrq5E4xnQLpJXmc8W0/F5j49T5HbqIL+jR6e3pBpHPPE6PVvtu
	ggl9vFH95uOjHT+xirxQHVjmiTbLt0wkxdBAWJwZovkxHF5RFLLEHivAQQY+/Cj8
	zSCMrB8aHSl4q+UTazF5TizG7KiOM8nl1niPuAOIunt5uvqNw3W5NOXIBn0rA2sb
	nf7c6X+eopxxhiqjwxZBG8YNv/r/gXCDv5y95ShxErb+a2mw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb8udv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 09:57:57 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4b76a2b95so2445715a91.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 01:57:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587876; x=1798192676; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Iv4yceXhpjLh11Pdyk72mzwXX8GAv8ECYAyoZjjlneU=;
        b=enGz6mRd2wYT6tGUlU/A8Q8DJQD2/Ctg3BCv0GAyg/gqSs+CPDJpTUb5mWxqa27+3+
         pl8TRBIsBqjeeg/ATn563JTncwTmmUccUm5v5ra9zHfgviyURXyhgh0xMsgHNNqBooRD
         XNp34Gtg98OaWTr3VT3vLeIfYM3Hbw+1l2RED5KCA4gGdG+YNSUbkfSf060c6Qw9wj7+
         sdshZEVAWYLm136+N1uxv5Jzy5eEC0jDxpHKyQmJf3FUBiPaoPcPcy7KV6tqpTkluDDi
         TUVm1856PVaNjsq5WMcdHMwMt0SZx3Z06myny5lfq3hi573UGUyopt0xqkpODsFYw6ZA
         eHUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587876; x=1798192676;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Iv4yceXhpjLh11Pdyk72mzwXX8GAv8ECYAyoZjjlneU=;
        b=FSH/M+s4h1tbUgb8mmo/66jSvDMMsy2GD8BrBKsJj9loYPxrDcy8iMtnMgFBjsp8Zh
         SonMqAD55S72kN0C5KbSCmdascVZg3IA+qiqpyzojlEtl+kYnp7w0ey48Op4x+nNC1Xr
         4dN9RvDtmtxXuynOrVYahduWb0m+lq0aNQvC4G6yP9jWdEJ/gsbrKRxe/ukQAskRc5uY
         IXevSyrbTG7pkP6KTF9TusXOAgJNz/JBrKj3hdfVmWlJkhS513fqzuZQXquYHbILX1s4
         P4u9MFhvSvHgpeVK/CPCEd0HgRKdOirCf4j3ksqx7QXQ/SALzYkKToD+YT05bFeBJ+I0
         Apgg==
X-Forwarded-Encrypted: i=1; AL+hErG5gmDYeqAZyU5Djicb0RCikrHhK0Ckf66QdAwrNNOkeWZRRxa0jDx8uG7tL34YXlyGQOfjax0=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0dsEEjLM4qV6S62hXqCZAUVCdCg4Hd3KEpqY5g2VNZWfCCN64
	TYe9RHsIXZoIdCLBoNivT0VlyV6OrMb6gxJBR2jJthLmoJaq5QvanuAuRUWAtSKxkjNNDNl4u9Q
	uS6RQJqnZHjQE9PriZsicXbx0sGzivNUzOBSxz16pFjwAkG+7gvbZTXt5n+o=
X-Gm-Gg: AZFdTZft4HBEzJJ16wJI/TvSo5jGsBp9HG1d42lPyF67EEyiNvBEEcxfy/hPOuxt9IA
	/AV4Yjn6I3msFn6W95thqEQsNBi77nM9oHV6rw3vGE4HRZHVkEnM6Qs32BAEcvZAdM2RRGqJXpq
	rUU28oFG90GkGMZBkqQfhDUxRhdlZejx5+kAqKjJU9SYuvH8QniX0++Je3TRKJA8RRzEUiqh8iV
	ERANMa3ev4XjCTTc3LPQGMCKxQgGIhKGo41HtODc0v9XP9SApTWlqaApTyNwms8meO9LQKQfz29
	K4mzBrwjXZ38TfADot2pMpNolybwr8EiTHK2OfFPtktQe5i2PzAj3ShlulCIhvQW64E9GxIJyGS
	a0f4x7Qp66jluWTCUAEczYkxZ5eQ5BcIrpUHeRk3iN+n/L9RnkDOq3BYZgvFKP+ir5VTPEizuwm
	pzIR9Z8jv275mdUry3PQ==
X-Received: by 2002:a17:90b:4984:b0:3b0:d0c5:c110 with SMTP id 98e67ed59e1d1-3b98f6c7182mr1833497a91.56.1797587876483;
        Fri, 18 Dec 2026 01:57:56 -0800 (PST)
X-Received: by 2002:a17:90b:4984:b0:3b0:d0c5:c110 with SMTP id 98e67ed59e1d1-3b98f6c7182mr1833477a91.56.1797587876025;
        Fri, 18 Dec 2026 01:57:56 -0800 (PST)
Received: from hu-bvisredd-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4ccbsm20569323a91.8.2026.12.18.01.57.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:57:55 -0800 (PST)
From: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Subject: [PATCH v4 0/3] media: iris: Fix issues exposed during decoder seek
Date: Fri, 18 Dec 2026 15:27:29 +0530
Message-Id: <20261218-fix_dec_seek-v4-0-e05542fc5440@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAIkDJWsC/3XNwQ6CMAwG4FcxOzuydTDBk+9hDIGu06mAMiAaw
 rs79KAxemnyp3+/jsxT68iz9WJkLQ3Ou6YOIV4uGB6Kek/cmZAZCNBSKMmtu+WGMPdEJw62yCD
 RqoyzhIWTS0th/+S2u1f2fXkk7GZjbhyc75r2/vw3yLn3hx4kFxwtGSsQ9Ipo03gfXfvijE1VR
 WGw+cMAb0NK8WVAMEAKk2JsUcnyj6E+DEi+DBUMrTFL08yQheKHMU3TA0nSYhdJAQAA
X-Change-ID: 20261031-fix_dec_seek-2fa92563b495
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>,
        Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>, stable@vger.kernel.org,
        Shigeaki Asai <asai.6265@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797587870; l=1879;
 i=busanna.reddy@oss.qualcomm.com; s=20260216; h=from:subject:message-id;
 bh=mub8A3uXCuYEXYcYHH90Iv1Z35c75XleHFts4jpi7Fs=;
 b=Avli4qBH354TuXsUx7/BUo/dn2NAByolM426LRJHPo2JIZ62pvbyr5Q2yeYNXVfpOuzr5xhtP
 z1fsJ6uoYr0DbVSx1kUwG6jILNi5O/WO5GPEB8Fi4m2aDL1EforZKXb
X-Developer-Key: i=busanna.reddy@oss.qualcomm.com; a=ed25519;
 pk=9vmy9HahBKVAa+GBFj1yHVbz0ey/ucIs1hrlfx+qtok=
X-Proofpoint-GUID: aHRPyrU-N6ugaYne87eiPQ1U3mGGg6BA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX+xjARdoQO2s9
 q45lfeLkd10L7Vzez7YnQ91zeOZmQ+02SBsrt39lxMBNZajtvFqNj8q6Zn8YfaMoOrXa9pMG99z
 mFDtGmRd5aGbnZX/yWAyNYg4kqPQexQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX1EJ/EzJ5Bfph
 Ba0+NURVbdtrodlkCKWNjWFJVv+vjUBxEWP+r/5KK8GYXOpjBF+I7WvFN8ob33Co4E7txiaNhKK
 mT6FAhQlKMgi+DFDNWfZ0FY54Hdt9vLQEb3/CITaZOxMoT8lskJjluF7BCkjwFeMKHcCSLRZiCm
 sBCgxc/YbMO4xS11YIi12p0rGnhZ9ZQuzGWzNJxmKCJXZvMEnYnORAFk52YitRV5Xoqx6dXRudl
 pZb06Pc57PZyg4HSL7PAvEVMcJH3DR/eMatd2u5VlwjJfkK+uS80rDInyfqFkc701/LL+QcJLdf
 WnCIkA8kvWsdahfIhvWVOTfZ20+h/vDL9YpTXBGkMG10laMihE6wMBvQl9m10YJTgtbDGE08mAf
 Cjp4y9KNXoa4hadTZx0Kpq8f/AN7zNSwIc8oqCyMgvv/pz0rT4WxG55seW63DM3vs7k2CDpHjJl
 4aQOZaRrNveHkoSp1kw==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b2503a5 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=YTwwowrdTAGqPhEV0NoA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: aHRPyrU-N6ugaYne87eiPQ1U3mGGg6BA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180039

Several issues were identified while investigating decoder seek
failures.

A seek could trigger redundant port settings change events, incorrect
buffer requirements for VP9 streams, and codec configuration being
overwritten. Together these issues resulted in spurious resolution
change notifications, firmware buffer count errors, and seek failures.

This series fixes the issues observed during decoder seek operations.

Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
---
Changes in v4:
- Updated patch #2 commit description (Bryan)
- Updated patch #3 commit description (Deepa)
- Collected Reviewed-by and Tested-by tags
- Link to v3: https://patch.msgid.link/20261125-fix_dec_seek-v3-0-66c9889def2a@oss.qualcomm.com

Changes in v3:
- Updated commit descriptions (Bryan)
- Dropped HFI_PROP_TIER from the AV1 input config params
- Link to v2: https://patch.msgid.link/20261110-fix_dec_seek-v2-0-210d8c4fc31b@oss.qualcomm.com

Changes in v2:
- Dropped the TIER_AV1 cap instead of removing the set callbacks. 
- Link to v1: https://patch.msgid.link/20261031-fix_dec_seek-v1-0-cfedf0c267ee@oss.qualcomm.com

---
Vishnu Reddy (3):
      media: iris: Skip redundant decoder input config params
      media: iris: Skip redundant HFI_PROP_TIER updates
      media: iris: Use firmware reported count for output buffers

 drivers/media/platform/qcom/iris/iris_hfi_gen2.c         | 11 -----------
 drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c |  8 ++++++--
 drivers/media/platform/qcom/iris/iris_platform_common.h  |  1 -
 drivers/media/platform/qcom/iris/iris_vpu_buffer.c       | 10 ++--------
 4 files changed, 8 insertions(+), 22 deletions(-)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261031-fix_dec_seek-2fa92563b495

Best regards,
--  
Vishnu Reddy <busanna.reddy@oss.qualcomm.com>

