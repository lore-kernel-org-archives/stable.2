Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585302;
	b=ebGanjuGZ29u3db/3I5z3IOAu1Gu6pZeSV5bMdLt+Wxr2AWUl+s9VueRFNFM03xt6WY8
	 CI09wAvKeGETIZ8/hvWY7R2bDMOUdEoPxQEhoO7y5zFepIxwBczwqzHYUKMi6vi1oJTQP
	 HLYfe4hBkyp37dQ3FfjXEWED5nJBW5++iSpcLPtkjRHrrDvcUHHt2bUlafYrvnaxDieKS
	 Esh49E7yIEZpSCoOUZQxIiUWSyGlRbua6ZiNd7O7TI/yFGEW9y77VktiakOGIsPyd0+Le
	 BCBQzHTe7cxJC6ukDHsufrkmnNxg4nsRsnlieJxVeBe1aCTPhiwOeaQNye7JapNHJUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585302;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ew+dJYPMu1A7Xq8wvi4wmRBeaSUyPKO1WG94wLIptJI=;
	b=SzCu+DigeGD3tSIWAZeltRALD0FlF2smVnczcrThDNWO4mzkCJKnCsk5BmZ2oOejRxkL
	 fhPUgxe0N/SkeHr6zXHbr8ZFRzRIrG+NsIXTCc2P6D6zfKA/5vm/hSnl/bu68NXDU68Zh
	 sV/M7J5cxKn4sDzCf2QKgn+XGIKlR30i5WDVJfpPTxuS005FEtr7Wa+DbjGh8+fOxQUO1
	 U5pNEsoFT6KW9AbpjRRrlOmS+NfBUtoKouN8rd4PbJVbB0KuExB5ZobXac7FDYaZzY1rQ
	 hze7yJ4n2wcotewiHmkZw5y+CxRPCY3lt+yA84NVysqOwbO8O4hW5ebeARgxHsEWV8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mY6NGaVi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HbaLDTCs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABB3C606A32E
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 09:15:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABB3C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mY6NGaVi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HbaLDTCs
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PsRr2852078
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 09:15:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ew+dJYPMu1A7Xq8wvi4wmRBeaSUyPKO1WG94wLIptJI=; b=mY6NGaVid7akkdWB
	YdYKJmsgRCG09zsk2UkYn3nRfGLq289dUoi9Xh9bqtza5hP0kMf1NbIf9QY4kkND
	uNfHyFi7bxb+jcWoFdGdJqFR3H+0GktRzvaGg6iE8d/ae2P3OqYxuIEBh/PrH7pP
	4Sm7zoJaKjUHKxT8d0s/ZhLHyJscDs+C4mukP3y74Psoj7+07+hw0qMuG++u+rhI
	SiEAvFj3Sq/Y6bVJC76QaQOd4wxS8TkhXgVoEaLDaNtePnOnz3npgDkUJrwfPzZJ
	6qmq00VXuijNOtOI7PUIyEf38yWFVuFXBa9OcUP18JdFRITSMPe6sVUDV5Yf3EYc
	GW28zg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb8nmx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 09:15:00 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94e09c4d687so309224585a.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 01:15:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797585300; x=1798190100; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ew+dJYPMu1A7Xq8wvi4wmRBeaSUyPKO1WG94wLIptJI=;
        b=HbaLDTCskipejl4Hg99bgiYHJeOdOvu+qBLtS3E1gMBTApkAuJFfbKJJeOfEezkK4a
         a4WapoSxMpx8uV/kNxcbnoCt7+6ZE9sHgJHOgAQioF9fyEgP2FTnFDmizzcyTTvzvTdj
         Gspc0F10boAAiGnsSvLBMgZ5uwjawjNtwTyy4/rw9SDFds9x6M+rTS5a6jVmzT0ay0kb
         PmMca8QHE/0UD1WNDJy2JhJ8RqH9s6s9KvqnruOy2PmEkumf+vk+8E1avZamgoywJbnW
         jOHd1xCLmvv8wYBsbRYZqCar4AfFbRdmxzxK3FF2XeCDDxuKA13yp5ONfKHas9TMdXZ+
         jkIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585300; x=1798190100;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ew+dJYPMu1A7Xq8wvi4wmRBeaSUyPKO1WG94wLIptJI=;
        b=0n30HsBNfReLnJhoPQ9/PvgVgCibTx4OXO0RFZXd2FbynhVwMBLYiz9DQv4cvkqdPK
         1TjAq8XZq9M91haSfQsoUGgmz3pd5uTdDkk4Oboi7eoN9i3NfUhGb7+005BOsMj45qEH
         9wSJD89qP5AplpBLKhNxdPuyylI+rsN/n2AJWlV5xBJUNQvFiiGvxNXApcReobVr1GLO
         joDLxjJp3nIbrsuSiOpYdNKBS2x4GLemY3/UAFUAA6kn6m19D5AQ+rDXIV/Hi7JgQNwK
         uOci+75AlawVy3wbCn2fSgsQuypspSSoKXkC8RVGPZUwfHjurJQdRojlwn0qhRwjfITa
         jkbw==
X-Forwarded-Encrypted: i=1; AL+hErEJw5oByDijc3vH/F9CBKoGSP3cMV31hb+fDzc/RUoE/xQAA0a6I+hv0tO3Wd4cO49H9TaBjSA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTirZBTFMW2m/75sj7tWeY9VqKGzLyXiMsBy9jiftTxcVoBN4X
	Tf7ySz3M7ToDVm34ULU5e0CjumtI/pUEBZ0TtLeWAuGsE/vWr4QKcB7QwUfbtvkJm8swoD5wyuK
	FUfNlEQ/m9su3wGSpS/QpR14PkWJrxJe8tHIasjkltm8rpr5K9+9x/+bW+2k=
X-Gm-Gg: AZFdTZdEH2fmcai0+HCy7hBWBV8Sk281x4IThSIxxwJ+P3Zu92hivbTq7+BrUhi5ngT
	5sia8E0RW7KamDL/sCS5gsLodYAiM4r3URyDpSb1bl4fnx9HMzrcCDGsQ1j58dIpSm5fzngUzrq
	ybN0jnRSdIpWw6XAavyj11/vEXutpScZFv0cy+y4NYeLIMlrFWWNyK7vgk1vd1Z6XQAZgVsWch/
	FmVRorRcXMcqk7xrqrbLYL2exEpkFpARtzYv/a9v2GXZmYaF6czAjAOIill2zTqfNkCwEBE7Ixk
	n23Ep5eSbb3keVN7cymLlxb9wu/ANYEhIxslbHXAXxpOl3FH5wyL2QcdBQNJTfP9spDf4uZEnIn
	CFPO8ednzHEAZFBH5+Z1Sudc+JVnUoUVwERrot+QWpMEb8IsiMNTGhcy0hvAm24XaYIm7Fkoljr
	10aZgVlYciOyKDtJu6GiaimtdTQBy5QiDZ982J5S5SqJC3GA8yfmI=
X-Received: by 2002:a05:620a:2808:b0:94b:7d6:683d with SMTP id af79cd13be357-94f11149dfcmr989470885a.28.1797585300002;
        Fri, 18 Dec 2026 01:15:00 -0800 (PST)
X-Received: by 2002:a05:620a:2808:b0:94b:7d6:683d with SMTP id af79cd13be357-94f11149dfcmr989467485a.28.1797585299508;
        Fri, 18 Dec 2026 01:14:59 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94dfe81f958sm503403685a.15.2026.12.18.01.14.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:14:58 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 17:14:38 +0800
Subject: [PATCH 1/2] media: qcom: camss: vfe: Fix out-of-bounds line lookup
 in buf_done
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
Message-Id: <20261218-vfe-fix-v1-1-fc08a3869f4c@oss.qualcomm.com>
References: <20261218-vfe-fix-v1-0-fc08a3869f4c@oss.qualcomm.com>
In-Reply-To: <20261218-vfe-fix-v1-0-fc08a3869f4c@oss.qualcomm.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Depeng Shao <quic_depengs@quicinc.com>, Robert Foss <rfoss@kernel.org>,
        Andrey Konovalov <andrey.konovalov@linaro.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
        stable@vger.kernel.org, Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797585289; l=2377;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=YzlnxpTmvTTPIW8WdykeBau2eOlVujuRScvZbqMyffQ=;
 b=It3DNe9b7YJe2qbci2X6tNUNB0ijz7bIL0Wfwfwp0m/toy4S1delRIn+p1JZ825KDwis0krwQ
 IXCTtOJGLq5C34BmaiYZwVIJ16VN/I+vMFQWBCJmz9MzHgwYZZ7PvNS
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-GUID: 2HvLvFCKvkuhDSADLxbll8A97itTZ6ck
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfX7yTMHjmVaarh
 vq7lHvvGJ04W/bGRRLTvWIxfvKP0vj+7O1WTG+a+esiteNIDHHZP1ZFnEjU2D5BTn4z6YQyfsny
 sgAFYSeFbt49H4RglWAMxxQRUz8xKWo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfXyJq5/JKia0qS
 l69gjjiCpri0mKz+yUldPiI11AK5xjZLsj9rdyLg7deIdbA/4kYh5bLv8pqrxRiqRwiIXPQrnGe
 IJ8GwWuVIrnc1QTP6SFkzYAOZBwgs/iqvr2hblhgdaZ0ih3ZPRkJC4hTKTbRcFslolg/NgQPyQm
 RCj8eWsiM3/e0Si53gQfHeWYf9t1q7SxQJLZOfOs7xg5ZbSPGdrJEIw2JQ9V+EB7wBwqR8BYpaP
 nb5TBSf/2+fj71cHO0mLj+Zbv4YN+MjX/pNbvHoPfnHDxjMaaFB610j1Su6d0wVHe4o/D42RAuh
 tKGGe3+wRsKIDAoJwqxKK39mOYH+XXvmzmuO6E1Nh67eTcY3qxGmTMbcU1FX/+2Ti+deVzDIr5w
 EvEontx3Jd89hgn4xzmPs/X9qlx66bzWjhZlBVZl7QDEZZBfwrhBTaT6LAOG6sMQ/gvDdzSQe/h
 o1sl4Yg9oSBNTlgnr/w==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b24f994 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=7jchi4dqejmErNQZQAwA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: 2HvLvFCKvkuhDSADLxbll8A97itTZ6ck
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180036

Hit the following crash during stream-off:

Call trace:
 vfe_buf_done+0x238/0x270 [qcom_camss] (P)
 camss_buf_done+0x48/0x60 [qcom_camss]
 csid_isr+0x230/0x4e8 [qcom_camss]
 __handle_irq_event_percpu+0x68/0x2a0
 handle_irq_event+0x4c/0xc0
 handle_fasteoi_irq+0xfc/0x1a8
 handle_irq_desc+0x3c/0x68
 generic_handle_domain_irq+0x24/0x40
 gic_handle_irq+0x54/0x140
 call_on_irq_stack+0x30/0x48
 do_interrupt_handler+0x88/0x98
 el1_interrupt+0x38/0x60
 el1h_64_irq_handler+0x18/0x30
 el1h_64_irq+0x70/0x78
 cpuidle_enter_state+0x294/0x518 (P)
 cpuidle_enter+0x3c/0x60
 do_idle+0x158/0x2c0
 cpu_startup_entry+0x3c/0x50
 rest_init+0xf0/0x100
 start_kernel+0x7c4/0x7d0
 __primary_switched+0x88/0x98

vfe_buf_done() reads wm_output_map[wm] into "line" before taking
vfe->output_lock, while vfe_put_output() clears wm_output_map[wm] to
VFE_LINE_NONE under that lock on stream-off. The two aren't actually
synchronized on this field, so a buf_done IRQ racing a stream-off can
see -1 and index vfe->line[-1].

Move the lookup below the existing VFE_LINE_NONE check, under the lock.

Fixes: 10693fed125d ("media: qcom: camss: vfe: Move common code into vfe core")
Cc: stable@vger.kernel.org
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-vfe.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/camss-vfe.c b/drivers/media/platform/qcom/camss/camss-vfe.c
index 3225174c063eb1b351d00d6f369c0c5c80a0b587..58fecb33fffccfde92c7459a0b569aea615b3e9c 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe.c
@@ -432,7 +432,7 @@ u32 vfe_hw_version(struct vfe_device *vfe)
  */
 void vfe_buf_done(struct vfe_device *vfe, int wm)
 {
-	struct vfe_line *line = &vfe->line[vfe->wm_output_map[wm]];
+	struct vfe_line *line;
 	const struct vfe_hw_ops *ops = vfe->res->hw_ops;
 	struct camss_buffer *ready_buf;
 	struct vfe_output *output;
@@ -447,7 +447,8 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
 				    "Received wm done for unmapped index\n");
 		goto out_unlock;
 	}
-	output = &vfe->line[vfe->wm_output_map[wm]].output;
+	line = &vfe->line[vfe->wm_output_map[wm]];
+	output = &line->output;
 
 	ready_buf = output->buf[0];
 	if (!ready_buf) {

-- 
2.34.1

