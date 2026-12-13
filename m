Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797172325;
	b=RQ1KgZeg7IxUkgBZPU4KJPGspvRVCrYud05KXL9hVoAA/SIFjkFUWhWIjcsbl57cCCoU
	 j+eVtUg/fWX0c1X5LPCDYXBOEH523bYYowQ5ccyAFYl/YEXFAe1MmMTL+f9bCVMhburHR
	 AbDsDC74ruk/bPe5kqK/Sp8V1BOTXWSzkwwsADI88foBxRI3iOneGMyIcOQwaf5SembRJ
	 aAesrliGgT1xOUVSxHjfkK31M4wHdNfDUjx0mtfETcwdwck31C0tU+Njr8P4U+x/YiucL
	 Gbz8fPKlEXc68ykwOxsiZJfbZKWvpjdW8sAkrZqriYjltYxDRcQ/6fw5VuFQTRPXRFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797172325;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1Q6RWyYNtAzL1y94CqfSLOenR9DbB5XeRL00MOSv0d0=;
	b=wmLCvPHfP3usEGdRG8FFxB65FExfPzPOZ8VPMHfvxPePt++qODHUy+4ZrNlXQGNPEZXR
	 CDjv919iYAuca2lcSZpXiGznpG6V6Jd/qZDSjPptwUcf81L4ewitC1T+GH4Kg9tIVI2nK
	 qWXNA/4v1CAgP0TT0OIbqxYilJtgZLlwRpWwc8kr5S4aJLzcpDBLJ9iz5PNsk5o4dfRam
	 RUvoOTwDBwYCTQ7p8CU96yNJ1healaMiMmJzLkRu4NpS/l6HA2LN0aRnVKHVfLTqiR5WN
	 D6ViXdrei7Ua4InhGvZScYrN1135aMd1sP7Ls595xcANLAx4MIYaUprbjEIZp6U92TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g0b+uXeg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VddDBozv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B17CF606A329
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 14:32:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B17CF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g0b+uXeg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VddDBozv
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaTMl826195
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 14:32:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=1Q6RWyYNtAzL1y94CqfSLO
	enR9DbB5XeRL00MOSv0d0=; b=g0b+uXeg7zqLwIUTY61H44doBY82t0YMjgWw5E
	T+jsiCk4A1QpTRwUYkBHP5Iqm58cmmfU6QqJBmanAG5juV4oO/D3vKS+LJ4iTxq7
	gHINsNmKLX1YvGY/Vw4rsyUmEw8oGCUncf8tmKFoAO8ELZu672b8C8TGOMgex/O4
	zIGRlDzeoxL9pdp+B6197w6DXZO3/HHShYExf1XL3wU93sEIYa/58WGBwqv4bqq7
	QD8E/Rix8BRSjv3mGuXhug0Ab0rnnaliNuXVYM8Ig99XZIuORR2irLTOxMIujHNq
	vQbwSnKHipXLrUFf/cJxJc88k9SP1KV65istwYjYWjv6BaDA==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfhaw53-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 14:32:03 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b56c696405so4297568c88.1
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 06:32:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797172322; x=1797777122; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Q6RWyYNtAzL1y94CqfSLOenR9DbB5XeRL00MOSv0d0=;
        b=VddDBozvHZsShW+Bp+j2wrJuh/t/DW0Wac7TcPLUTZPETnck5udfHRaR4VpoDYljnG
         Viyar/eLvg2n6PEonDagSyAHghe0D3NmVRItu/pIjH+1bt6j3nQ35eUubUQyOh/2sVMs
         znf9qyuaVTLasIpAKgHc4emcmnYiRp7/VAaXy/Qc1PmomdcqVfcBR5Fs5Oq3mKyVTqcg
         9UPZPTNf4jbfZEG/yoyvz7gw1fExXGhbm9pBRM8O1Z+T5/ctuNOOzdvc4EmhkEbF6Kdm
         vInMfbWh4hx3i8iB+joMIwvdCpARqnbZnTFxknd9SP8moUOM2zMmZ3gPeG6u50jHgFVE
         6DDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797172322; x=1797777122;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1Q6RWyYNtAzL1y94CqfSLOenR9DbB5XeRL00MOSv0d0=;
        b=p2sRzCy6K6jYM3E/Kc0QxufNV+0mFBh7+x7LEPVphKIMQPvoCUjiBYbNSzabcNWhhN
         f/E1e4WFO6JMPncQMSuJvfvCJsskN8FxOSs+xdfP6DH7XbIZYlGHQQj8jyB+wZiczlCu
         RP7pK8/VT5MwWki3qI9Yu4RL6bcHcZ/+K2jpCBwFIxx4YgaORuopzpHiquJRzTUVpQP3
         X1C5QM0LPWXXiXwtuv6QDfVHT6BH0mwyl11JUw/+pN0et7tDiM1VqGWrAztjU7xV/RQa
         Inm+0jcjI+CmzlYwngNhNHGUPQumbsU+G+4yrJo/6ERLTq1B7fOsGwsLPmZRfQfzoYQ4
         5VRQ==
X-Forwarded-Encrypted: i=1; AL+hErGJVC+NCUTY5amtM8x8rf7dW/DF8n2dtcLNIG8FwWGc5d5pigN+L6LFWyYyX8Ymk4j/L7PPfsc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9DV/VGxk4oKzadvu8FcWoc9G1LUagWil1tz9HITmpdUDZzIfdg
	T9hLYSQH4tLE2bZTWfpt1ESK6NhjngQoAQebS3S04pNOWkc42svZL8olFCTAPhKuMohD8C6KFtJ
	g+nxfqTr3ELw3AGED9MzYixT1jIPpMM7yt1S2j2rDDBjx8j7tAXtTftaswbY=
X-Gm-Gg: AZFdTZdtvW3Kx0KctWzgeK/tWwdU35ztkui74CciY+cuKr+mufbDIfW+2/RwohQ8drV
	P0H8gqEY3oxSit1GwXGvVfM4ImoZyyRjNApmHrwROcqep77uQz2Ew1setIjHEq7nH9OC46Fqeju
	jIoGC5bzI0JdjhvaiJTpXb0PLw4gyVoklnG9fvJjgsE17E8U3AL1/PoptioyQrAxsU06/HjHoEv
	sRk2tAogmCM8nbuFb3J8unUwfvvA5Tv/Ws8s5wN8A4FcPs0SoJKtFBSc8R8+MA4FzZUxRGVOBRQ
	0LoKRmJ8+C7IxABWfxjeYBGWX3k9wfnlegyy9BXHB9xyA+RT9IV8uSaw0Z6mhbp6QNnXZgj9bxz
	JP2T57gShzRyYwth9ioysuCFgKGGccsjCIOOgZRnYL82fFu6RTMEJEFDkSvJtdBSfG2rrTIPVSB
	DFWfntj9WXJ3AlDPNoRvZiuFTbUDPwGaImkaQhlDcdCCE=
X-Received: by 2002:a05:7022:b141:20b0:1b6:29be:c104 with SMTP id a92af1059eb24-1b629bec7aamr2288212c88.8.1797172322345;
        Sun, 13 Dec 2026 06:32:02 -0800 (PST)
X-Received: by 2002:a05:7022:b141:20b0:1b6:29be:c104 with SMTP id a92af1059eb24-1b629bec7aamr2288177c88.8.1797172321744;
        Sun, 13 Dec 2026 06:32:01 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b621faf433sm14811979c88.0.2026.12.13.06.31.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 06:32:01 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>, Oleg Keri <okerixx@gmail.com>,
        =?UTF-8?q?Lo=C3=AFc=20Minier?= <loic.minier@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>, stable@vger.kernel.org
Subject: [PATCH] pmdomain: qcom: rpmhpd: Don't clamp nsp before sync_state
Date: Sun, 13 Dec 2026 22:31:51 +0800
Message-ID: <20261213143151.99447-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA1NiBTYWx0ZWRfX96Httli6FxuV
 XzsbN7bvMYSHew5ZGMvhcU8W2Ux8fQZT0qnOqIlh3ZU+TMAgip5+HlZ7WYqr+hxQJ4O/uwNGrVo
 SmX8s1rLjYAeF6XmjVjyK2ASmocxb26ALtCbjzRzqZevo02mBn6hBJI77AkxpaLGensI9N1O+c4
 ovJbNcGc1vdqjappSYXV2CUbDnD3l0npTkiWFWfEjjuP3zv2cLpvKlbfUsvYsx4PYxQ6kCWK+43
 C9pdaTaALvdTqptgDVQscOqn8oBw7CbmCrqOZAwdQWXM9xE7gNE4J3vf3hFAg7Av5SLN2U1cuHH
 1bspLSnGYMgu+0gfkRjHc/nScKKpenBA2js0WJA5V9YdknqAEUELDPRzcM+Z5J879tzYdorMxhs
 rUtsgCf3HKOXjpbdtnXRriKZcat0ZsoogfpmpAonFJZxZyMWZYdyxrfqYKEbNT4T588pOUsyB8k
 OF41bV4vCst95oY/xug==
X-Proofpoint-GUID: 4J3CRio-gascsP_A0scz-mHzhCYR0EOn
X-Proofpoint-ORIG-GUID: 4J3CRio-gascsP_A0scz-mHzhCYR0EOn
X-Authority-Analysis: v=2.4 cv=M6nYuCws c=1 sm=1 tr=0 ts=6b1eac63 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=BeaDG398AyGL3gxsSecA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA1NiBTYWx0ZWRfXwxsaa7BUHuWx
 Ms7vYf9RVV3GUkArhV+PsCwveHH6giCU8rSQWYq0+fvnuMB1VvJ7x5a1QygBGKIZ76EboF2nkUB
 bj440XXQonNcT/BTENFET80+PGV1STk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130056

Until rpmhpd's sync_state every vote is clamped to the highest corner,
for both the active and the sleep set, so that hardware the bootloader
left running keeps the rail level it needs until its driver takes over.
Nothing the bootloader leaves behind runs on the NSP rail. Its only
consumer is the CDSP, which Linux boots itself, so the clamp protects
nothing there. Yet once the CDSP's proxy vote touches the rail, nsp.lvl
is pinned at its top corner until sync_state.

On X1E80100 that breaks the CDSP whenever it is booted before sync_state.
This happens either because a consumer of rpmhpd has no driver and
sync_state never happens (e.g. CONFIG_VIDEO_QCOM_IRIS disabled, so
aa00000.video-codec never probes), or because the CDSP is booted early
from the initramfs. The CDSP reaches "running" and announces its glink
channels, then stops servicing the apps side without raising a fatal or
watchdog interrupt:

  qcom_q6v5_pas 32300000.remoteproc: timeout waiting for subsystem event response
  qcom,fastrpc 32300000.remoteproc:glink-edge.fastrpcglink-apps-dsp.-1.-1: failed to create endpoint
  qcom,fastrpc 32300000.remoteproc:glink-edge.fastrpcglink-apps-dsp.-1.-1: probe with driver qcom,fastrpc failed with error -12

The CDSP votes NSP through its own RSC, the same way the GMU votes the
GPU rails. Commit 89625a08484d ("pmdomain: qcom: rpmhpd: don't clamp gfx
and gmxc before sync_state") excluded those rails from the clamp for the
same reason. Exclude nsp as well.

Tested on a Lenovo Yoga Slim 7x (X1E80100) running v7.4-rc6 with
CONFIG_VIDEO_QCOM_IRIS disabled and the CDSP firmware in the initramfs.
Without this change the CDSP wedges on every boot and /dev/fastrpc-cdsp
never appears.

Fixes: 3a39049f88e4 ("soc: qcom: rpmhpd: Use highest corner until sync_state")
Cc: stable@vger.kernel.org
Reported-by: Loïc Minier <loic.minier@oss.qualcomm.com>
Link: https://github.com/qualcomm/fastrpc/issues/434
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/rpmhpd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pmdomain/qcom/rpmhpd.c b/drivers/pmdomain/qcom/rpmhpd.c
index 3f50e7d5dd10..ab0565bd1220 100644
--- a/drivers/pmdomain/qcom/rpmhpd.c
+++ b/drivers/pmdomain/qcom/rpmhpd.c
@@ -1006,7 +1006,7 @@ static int rpmhpd_aggregate_corner(struct rpmhpd *pd, unsigned int corner)
 	unsigned int peer_active_corner = 0, peer_sleep_corner = 0;
 	unsigned int peer_enabled_corner;
 
-	if (pd->state_synced || pd == &gfx || pd == &gmxc) {
+	if (pd->state_synced || pd == &gfx || pd == &gmxc || pd == &nsp) {
 		to_active_sleep(pd, corner, &this_active_corner, &this_sleep_corner);
 	} else {
 		/* Clamp to highest corner if sync_state hasn't happened */
-- 
2.47.3

