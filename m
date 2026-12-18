Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594979;
	b=YFffcNssddwgLUgRtNgizwaCNCdalVWoleWbmpaOrFIjwIU37/J7VK++UNuKjxmtoocX
	 rQ7K+/VeUgyhs84jrHgzWD78EDPrjLlWu3TN/bhlgyGt5ZBHDyacTEt8JRAZ+CsphPBWD
	 2duycJEaUpDeJHkoD4KEBxz/8SRetWqRMKKjHFJXmWKxKgqRJib4sUyqIK9CPZHR3H7I0
	 9lvtPuVsAHQVtSPL5/UOXQuC1SlJgDnjHKnxijCxeqXxdMlFVysrzx9xrjysBXMd3dPlX
	 7Vs1QHuRZxxqesnzVu5vZ+/UAnnyv2HdEN88lQq4aNn9Q1aBsKgssherDuSyaQ/LxYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594979;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9NUyyxE98uH5B+BmZMMqh0kv1Cgk6o2n/3T0UHcSHbQ=;
	b=0hySjrWXs7Th8Z0+yiRhKPdPzvgw4fjEbvbCK56FB88OIN60vjm0LIzgMcti+OAJ6DLR
	 242fhS2HqUWtyWPRRaql7iMEmQqqrWgNaikCcMmk4ekWrY2I8QFLXKrwXy+7Xb7lzoChq
	 WCN/ZWLjrvRCKShnpuHtFCPIyf1TF32Qo835sJijz1CM/U3Ua7tDGVFV0rO2V9P5ir/2r
	 O78JpikdZYw64VZNKeQHTijmUVpspaXrCM+C98TMk7TfEwDl6KGkERx7GRAtnhsJ2c0R8
	 mREoQyIznQsajy11z7Eb4NbjZDJ5h3lciq01EjDcGcNtZifgAjXo2o0iNnwI0UR9Wzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mnxwKceE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T+vgNde1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E799606A6A1
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:56:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E799606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mnxwKceE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T+vgNde1
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfm2P3727561
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:56:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9NUyyxE98uH5B+BmZMMqh0kv1Cgk6o2n/3T0UHcSHbQ=; b=mnxwKceEPiT+VdHh
	yE749ckd5zEYlFoy7z18XcwBB9zDvC1NVBOPYkdENAsJpG8MNrA20MwUgQkv4VzD
	D1K8GAHRH8ZDg5FTtx9z2VOrvGwoPPvd5iXIYS9ICrZdwE6e9EM8t3NG6Ro2BsQo
	v+VjwVITqrhnpc3CireuY0dTbfCjdd5PWUsjNoxewj0J90rt1M15BQvDMMP+nJtu
	LYwZ2j3hdolKEvf+6LBmQ/s6sAMsFSFcoUXX4sJ3+IEaPYnde2N+98oNK5Tm2bI7
	FHah/m0FszLdz+ChBlKTXXOj4ScSHyuWBwBsdxGa3FLyhQhKXIXWu6j1q+l1+DYJ
	x440AA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea9a3t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:56:17 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f5844e383so359486485a.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 03:56:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594976; x=1798199776; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9NUyyxE98uH5B+BmZMMqh0kv1Cgk6o2n/3T0UHcSHbQ=;
        b=T+vgNde1X9kbtDVvb6iU0IovVRfXC5uNxlRY7dnttwf6P/8AbTKDMFrqJz2jleY8yj
         J+Jrt3QF+ak+gEBJMmJjtvUwM+MPpGlUWkrxJZP0R5nk15O4YHgUYrTTGEVdSS81DfFs
         WQjrlgBNvSDDKjyO6ZEorFHOMAmmyoP32+Z3bQLluzjjuzOwzoZt2QC/W2qSFHy4h1eV
         WGSpLFUQ5mCOytqjr1muo0w8I6byEINBY2aJHAq+osnXiJ08/OYARrDNipTv18JeH4Vq
         g8ELnZACdpQDxHCbNNqk2ZeNMkUNhpUPNaDKg5xFgcidQTaqvFtYbMR/KDCgyzS6/Cny
         X52A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594976; x=1798199776;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9NUyyxE98uH5B+BmZMMqh0kv1Cgk6o2n/3T0UHcSHbQ=;
        b=C2JF8nM4r4TyQfeMPoTuB5k9sQiJm8wEHufe/tVRGQKGGND7NAzRFThQLbOidVp19L
         3wLrHiVQvBsCgJSSnMV+t42KefRLn/KDrwjHH6tasX35KRwvg23uuIMVorIBq1OPZQMz
         qDc/KUJNdthxdnoFN+6aeQQeC/ReF1uqJhQwYB3JSpqV0/BUGP4TQuGAWaEn+d5fXl8F
         D1TsoTScT8rXJeNZHhvXOEZbLaraKb2JW4kzmp7L+Ei+bCIGpQJZSokm/YXvumT5mVls
         CGitXFUvFgz9WaMqYkGtg+bsEUOf3u6A9SznQpSocWEZcGEo7xyqYWaOQzJ8ElilQtQs
         vXnQ==
X-Forwarded-Encrypted: i=1; AL+hErEkiq8DlE/VlQRUuC9UEEv6JRs31BEp0Wrshx8+xJPqtSR7PUB2IHfzAkjSHwOeitwzjS8TCRw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmjI8UIsxU5fozXygwEIcR6LdShDGVpAcn2jx84X4gd7Te+jyq
	mqAi79B2Iy2vUNt0paH7EFOncyhTZBg1GgE4XZUERhb+e3sw5SKwf2YONy9G7nrOFDUaxZ+EAP2
	53WFk0+XHJEPalFi2b/SgEW45goFeOVYn9k++7UBPdrMXVqMdnM3QX0ppGDU=
X-Gm-Gg: AZFdTZdXymRmO59Xe+SLsfkUZC2HKm3hQW4nAnQR7rLbGCwbFMDRxBjWQm5qBoyHzmE
	lWiS5hpSyT07dfHZaW+xdQJSaieTIt/F6Z2LQ/TM5X53ZgUYyVmu6xt0u9G2qNWbK1bZMICxZqu
	Ofgwz++up6fNZIpCkuRNNjkKdhlvRzU2UH2drOw+Omr7kicH9bHX8oNt3V2v4srSe1uJxJC16Qa
	gXlLdnfVn4+BVx9cyd1g27+TpeSxKB6MOAbUQzR3twvLCa/Pd51RDtJHtXN1+Tb7+/WPuatpZv2
	tWUEKoGl4JynDapdxJm4clcegHbLP5J3epdJkOXb28WjXLrbryL9URBWv2OKNCuZP/89k5Co0xW
	9gp1VJe8HHiLq/6jfzLf98IXYJIsvHAReWSOjNesN+5mrfMF/KyIyTaIC0uAnuot1nBogDW8W56
	Kwm8l3yVSHg5jWfJhRe9e7VmX+IpwWXFyVFcKeVUWsisApYwgxhRbzAOPOAtlsDfvfArwq9Bfj
X-Received: by 2002:a05:620a:28cc:b0:94d:7587:2d76 with SMTP id af79cd13be357-9504d8002f9mr348753685a.43.1797594976521;
        Fri, 18 Dec 2026 03:56:16 -0800 (PST)
X-Received: by 2002:a05:620a:28cc:b0:94d:7587:2d76 with SMTP id af79cd13be357-9504d8002f9mr348750485a.43.1797594976095;
        Fri, 18 Dec 2026 03:56:16 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.56.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:56:14 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:37 +0200
Subject: [PATCH v2 14/26] media: iris: free the DPBs the Gen1 firmware
 returns after a resolution change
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
Message-Id: <20261218-iris-gen1-fixes-v2-14-5eaaf1d8b652@oss.qualcomm.com>
References: <20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com>
In-Reply-To: <20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hungyu Lin <dennylin0707@gmail.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2296;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=15VMOIn7CKsXERVQEtj5TiCcx1za795NlPZyZl5ffqs=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR84Euj7UK3RXb4xGH3iaqt32zNDTL9Uux1Ic
 eQEjY/mSHCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfOAAKCRCLPIo+Aiko
 1QQTB/9T/tfQQp+yBSGUwQjCvjPvAJ1/Ij4RgFoHNwA1mF12BUiH4RLUg0sVb9lR7qmAnfTlBmO
 r7GImTS36SHmbBobTHHUjFAAvWk5VJ4hFFx5gmmYhos6aASDnu50Loab231AfT/zQ+FYql6UyGy
 HV1n5ZxTxvohCRv4fqUctLDF+BdKhDr3TBcuVLyaasPhKFZW/ALs5f04Ek9w5bUxOuTeGR4OrCY
 Ox+IHO6Ydb9Bvng9hUpLgB3/d2RQHnWnwFAnum8Zp486EAvM5x2IYZw3p48ybM/Sxx2wX4QNXPs
 /0lT5DTQ5oE6xAyK16Uhg6ZWOttMKXrMmsDcatCgWt0jkz0m
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX15hn1NBa4Qqd
 rHUROKLszskd0ixxGjK8TdbXT7ZhKQgldhA6W9+ejId42LGVS9V06unvvMHvB9WDEWBTOa1fAWm
 rVU9TXoCkjtEDE4XWxK21u+vCHFdcwQQNWbx+cFW0tTqdbqxry3mcJYEj8wrRu8FZBQ1L3sMgow
 LEFMfS6oZC9ES81kwnNuk/BTo/EJm4nuZpn1ZqzoWyWbS8WADK4IeqfOFjodTvNr07FkF6EQaI0
 fxrMS3YIiYYhtqZ+ca/1iX9yZNAX8JqH+J1LUYjSnOZrQMvy3hh1zxv7r7V4xslLfd222IWZYp/
 a+0IGmxQ1F4jMrNLeB1gzHnQYtoba+muqLQRlPKLAu4dBjiHJh3tMNsl9MUlw+NjdlaSJZNgnMM
 Bnt6Bf6s+votCaLpsZN8Fl7IzZYjUlOL+bpIGzRQtk4g/MsB3+3rzqQqytybfIXf5GQCXFbc49b
 kgqTZa0LZ/wsNN0urIQ==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b251f61 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=uWSumr-rqZn6uDwCHqUA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: vxlfQxUXeGJ5Foe1lt3000-kWJPcoqa_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX/bZvw2GnZ1Zu
 j66d5Br836OdfnkSkL+YpWffhv09T42PzpUCVV1I15kkW4WkDEC9o31cadpJcXRsYekoY8LgqXT
 yENsH8XG3AEr+1/AaJ4cFWCElDPjrwA=
X-Proofpoint-GUID: vxlfQxUXeGJ5Foe1lt3000-kWJPcoqa_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180047

vp90-2-22-svc_1280x720_3 crashes the Gen1 firmware on QRB2210 RB1 and
on QCS6490 RB3 Gen2, after a resolution change that needs bigger DPBs.
The firmware keeps some DPBs over the change, as references for the
next frames, and iris doesn't destroy those. The new DPBs, however, get
the same indices as the old ones, and a DPB returned by the firmware is
looked up by its index. A new DPB coming back is then marked as an old
one being returned, while the old DPB is still in use, so the next
resolution change frees memory the firmware is still reading from.
When the old DPB itself comes back, iris treats it as a free DPB that
can be queued again, although it is too small for the new frames.

Look the DPBs up by their address, and free a returned DPB that is
smaller than the current DPB size instead of keeping it for reuse, as
the downstream driver does.

With this the svc_1280x720_3 decode no longer crashes the firmware on
either board: 6 of 6 runs complete on each, though the output still
doesn't match.

Fixes: 7c452ffda30c ("media: iris: Skip destroying internal buffer if not dequeued")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index 7f32c16f75a9..94c40209c32a 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -447,8 +447,7 @@ static void iris_hfi_gen1_session_ftb_done(struct iris_inst *inst, void *packet)
 			if (!(iter->attr & BUF_ATTR_QUEUED))
 				continue;
 
-			found = (iter->index == output_tag &&
-				iter->data_offset == offset);
+			found = iter->device_addr == uncom_pkt->packet_buffer;
 
 			if (found) {
 				buf = iter;
@@ -473,6 +472,8 @@ static void iris_hfi_gen1_session_ftb_done(struct iris_inst *inst, void *packet)
 
 	if (buf->type == BUF_DPB) {
 		buf->attr &= ~BUF_ATTR_QUEUED;
+		if (buf->buffer_size < inst->buffers[BUF_DPB].size)
+			iris_destroy_internal_buffer(inst, buf);
 		return;
 	}
 

-- 
2.47.3

