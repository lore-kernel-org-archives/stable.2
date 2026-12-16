Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462941;
	b=qZ5qL0fyr5AMiDUl2QC33hzePyaWwR6L3p0M6HRCs2d7yPzBSAWJ90cEEFHKO+L4QiVw
	 eXSJ8qOuiM6z4QKKxF1Kv4TMvuOKV1aVvkS/ZW0VUAJx51VNSxWp4aEAJJRFpSdlw+aMu
	 z12Qif1A9mkbl3xiOLIyr7djkwPC0uwuR5tkZOrOu3GRBYeUaXw3rFwLGsk93QFYXrD4g
	 ims5ZWcYacA0Nro0HDMKvx9OA3VDx8mGZhE/vJ88JLxaXwJfa4vQilahe4NDBEsP1Tu2U
	 En1gZojJcFu+9UbTLoY0yy6IyispPBFQb9TJOqidmeiY2iKC8jeHf1zswrUq6axsLyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462941;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=49agGjz473xv57i+0FGJgR6gRjIdCbOwWpK7QXfmFOc=;
	b=QKincfcJ3618u9nf/PYWNkNzcmj8l3GZj1L84BvGcST4Osi7Kw394GiqHFmHEBgc7MKr
	 bMkn1S0BAmkJglM+MKDWuvPbW+jY1YkwEisXmeroF6JIsaU2VPQwotfbIvhzubL1rma4p
	 kN63yFepx5f08bVR8Y1IKzsiuXE5INH3tA8OyDzR6BX4Nr1ucLunZaxWYAsdPCOuSsDaF
	 nmDaSpNz+jnP9YHg8DeA6WzCXy7i3A8DPPM0J7Q1rOUcQH7qERVKRQAmh9gzfCMOlIEKi
	 cpQKMvezZRo5932R4Q+mrdELdW7bRHL/UJoTv8XSBC/VhxxxFkMxX1wS3tAnd5WBqKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="T4k/MnZs";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LcbBaiJZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88D3360A2615
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88D3360A2615
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T4k/MnZs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LcbBaiJZ
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6XEI1242259
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	49agGjz473xv57i+0FGJgR6gRjIdCbOwWpK7QXfmFOc=; b=T4k/MnZsOZvqD3Qd
	8XacyUGimN6uxRyDxdPITRnUxwDuGz+Iotzk67+P5TqHnLS2cLnr6WJ8HXAaMA7e
	OYYskFWKr3OpkmpKsU7sheLiVb1U+pKCrjZqmq7BLC57A9ZsV1Mp5NVQ352But2X
	9UId/dv9CR4RxC1MIlHV/d0v4XeoLGrrsUAZkU0IibbE1qB+d7eAF51pu9JS9gY4
	4hiDWxgr1lIaQzonpOR80W+kooO8wEHumX39BCXf/BYx71xrlFrRFcouHa7zFFFI
	OC7RgFzXpqpWtrksAlKJPo/oTNAf7O9ijqS5BQs3in8m4+fTSXpDzZKMmYC1HiiP
	NZ9Uyg==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscsty1c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 23:15:39 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921dafa1ce6so1167356d6.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 15:15:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797462939; x=1798067739; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=49agGjz473xv57i+0FGJgR6gRjIdCbOwWpK7QXfmFOc=;
        b=LcbBaiJZmBp2gTEJ03/K620ReLcuvc71ZM3hvEBIhURXkAS68XdQJPVTpkcBFtl3GR
         kLv5FrbReuXNI8R4syBL/DOZ6jqgNISKyQy1PUP4+xTmDXxuifTXGs6gzNj9+7VeZXy2
         +CMYpRPhq3A6CyGMuEMkSfdGVzpTWW/Ax2pyP6qM5zIA94Wir3I6/+F2jKd61q830vHM
         vt3ElY9MPztWuCz155QjGZW0iviMeBZVQsE1zFwtMxMM/ineXiuvcQklQnODJuLJ8ROM
         GCfOBMwExKkgAA9Cnbk6ftkCM+rG0sp1Wd4arZbXe6CYU2XDkUWMvai+0aMnBzZ4q5Kv
         Pg6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462939; x=1798067739;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=49agGjz473xv57i+0FGJgR6gRjIdCbOwWpK7QXfmFOc=;
        b=yt5dI1E4QpzzB9pcvtvVuo9yB2znfK0tkyLlFQg7jNHwrYnyuatLTGwnQnaadIxk25
         GvAlkDYfQGxb/4LNx95PjMRguxBCj42zFpQlJymIFP4vq1Pdgq2/G/5jOQG4Tse6qY1s
         QXKGtl2AYAUmYnhHN/OyxyqSUllylS6AuwFuRqsktT42fLmQYXyiqxVqFNsG36K42BBx
         YxQfW8jUkDWMbpymzFhYeZE/c/bDtaVJA3dMDSw2iGNWeoo0IQkOzJjL0OIXzVQjWb/f
         RHj0+J/6eS40xDTVoWhbTLnAfzCroRIzqWmkdmlCWk0buvniKyl4xKuOcGCoHNUwlcrk
         sfYw==
X-Forwarded-Encrypted: i=1; AL+hErE8F7jx/tpiAYCx7Nus4L9OSHCjFOFh2GPB+1DjAxLJEl7vKdED5WR/AMCpTKPDAiQ7dbEnzY8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGk1pB12X5nDCFNWoHs6hcUhOdV2BIgsh4g6ArayMDvXLfSvia9
	pzmEaG0vykg1t3Ce740m2YWgId2kyb8bvOQiVP02vh48NJ4CfdFjPBXZJ3JGI4VSwifjf5RTdk/
	P/96vrQvXRHOyMDucV4hN/oCcZZkQzv5D6zNOxe8WDwSCf+DU8cdxLukzkpw=
X-Gm-Gg: AZFdTZdF6VZw1zj7OUl1UiLZIdLIgXQ2w0avZYL1Lu+rMMwwjVBJqkjTu5JygQu0X/0
	K8ur5RbXqy5aRCCf6qzcY8j57kyYJNCjvi3wj8RpYWZ0UgkKgr2Vw3Ox15irhkIhYeha/aH5pCz
	qt2qs8y61p3uSclOvrOlH/ExSvv80fP17pkGP1vnsxIKmR0niLzz8Llq5jKWrw9T9fufWlm/LdZ
	/VHVVnN02Bj9tEXbS3Rbv3vKShNyPLBpnr0O3Un1C+jUIVyDZYQO73D2WIJHKOJ99hrLyB2W/Es
	wTB1yEbZjCPrNfuckLyGsGV2k/CJVrd0XNJDgrEZ+3Ob7EyKWLJ5u5aaMPdqjNjm5bLrursDBmR
	1l0PmVaaLjEPn2U2zFqpWLQ9IeicPye9fIe7Xx7kxqOG3e+q0plN7AGDvGKIZyeWvvr5PqojjM+
	Wm6Snnxl5+QhDaeouHEFrjYrSrHQwxnoa5olWYvCnPKTcCgtqyVz9bbeLmqPUOGihLWaRB5STR
X-Received: by 2002:a05:620a:4096:b0:949:7502:69c with SMTP id af79cd13be357-94edce2892bmr79869285a.73.1797462938831;
        Wed, 16 Dec 2026 15:15:38 -0800 (PST)
X-Received: by 2002:a05:620a:4096:b0:949:7502:69c with SMTP id af79cd13be357-94edce2892bmr79865285a.73.1797462938399;
        Wed, 16 Dec 2026 15:15:38 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043b238sm1439337e87.70.2026.12.16.15.15.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:15:35 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 01:14:47 +0200
Subject: [PATCH 16/27] media: iris: don't complete buffers queued before
 streaming starts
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
Message-Id: <20261217-iris-gen1-fixes-v1-16-8ee658176c5f@oss.qualcomm.com>
References: <20261217-iris-gen1-fixes-v1-0-8ee658176c5f@oss.qualcomm.com>
In-Reply-To: <20261217-iris-gen1-fixes-v1-0-8ee658176c5f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1529;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=i8a3Kuk2xXfbLv1fdSgGa0UuFdTdUOcT/ZBwCyWXdHw=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIxttKpPRtqegdEX3mXRLr61YFwrij4LV7w4se
 E5v6rq+1fqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayMbbQAKCRCLPIo+Aiko
 1RHICACfKhBYNwvC/ABj36vobTs+xob0ShCgUNAJCU4cmUhX704aUoCOpByohJ4Wns+WxGpT7y6
 3FvJ0M7bSLuodWjoziyLWcdw2bA8JDFHMGHb/7lFxuT9PjDNIEMK8R61RB3wzfgc1aEE3ikEkL1
 8pWYabrwlOOz9J0EsqD7gJSo93V3D4hyJJvlP2ivKwd4qUqrUBod0LEVtEgxod/WillJeCEWONg
 yK+guXVwFCuaNQj3+MS3TU26DKlbl3H17+SRsPa3bYx16l2kAt+6ZAJqTysxrXgrzpw+5EAimA4
 pRXJtzGD33lLu6JC/Hhl3OtbBiBSqoOx2XuQXubtOodLqokV
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b231b9b cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=Nl7hDzQt6YNVkS3qEvkA:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-GUID: lmW5FqENjHJygRGMyw040j_JEeawyR8F
X-Proofpoint-ORIG-GUID: lmW5FqENjHJygRGMyw040j_JEeawyR8F
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfX2GKWEThOv8mX
 D4JsAKRhfTi+3c5oHj7Bq31tkprz0h3mGzpiyEdDqbJSPd4rDnTFD6X8PXucPvfZ4uQN/iYu6Hs
 fGCCV08iBtVPU7OB/oNMPKeus2j3ALTQ1CXiA78kXm43TJniPvgSbfcK5DIPBjnkTLh0F07NWuQ
 HjDmWQutjn31eUZb1D/l/EKCCmk+gNUDWsSf3zV/PGnRofu4yMdBICuefAjLtIyI9yqiuYDiGsb
 5dsKmJZVHb1LVF4zCnapiQSogx4wFmvu/5fSVK/m7DvM0pZlIq67bzYE67fbvuQ1c0ZT4ih8OHE
 pOM8NXdDXEDqPHxQ4xnr5NBBOG2Kp6FZ+OopZofU8S+aB4PpcITRv3K4VnDbKco7kso/9oYVCPF
 WQ0ke0jyWSEV4X+rkT9w9mVN6E1tqkHcKSMQJZdmmieDmFW2jqwBrtv6xQphuoEU+FQ71fPBLu7
 F3pBSz2iqfwEBgulwGA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA5MiBTYWx0ZWRfXxeFHWLkFvWei
 j4u3//HgRNVzVfuHjI5KSYLMXoyq1JCi6/ceJHtohVL9SQQU+MHNPKqDJYj71+jfXtJUk5x1Ur5
 xXPbeBoKWJgnW7pbjABW+cWdC1JTVAo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160092

Starting the capture queue of an interlaced H.264 stream on Gen1
firmware triggers the vb2 warning about a non-empty done list after a
failed start_streaming(). The sequence change has already put the
instance into the error state for the unsupported content, and vb2
hands the buffers queued before STREAMON to buf_queue() just before
calling start_streaming(). buf_queue() completes them with
VB2_BUF_STATE_ERROR, which drivers must not do before streaming has
started: start_streaming() is expected to give them back as QUEUED.

Keep such buffers in the m2m queue, start_streaming() then fails on the
error state and returns them as QUEUED.

Fixes: 17f2a485ca67 ("media: iris: implement vb2 ops for buf_queue and firmware response")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_vb2.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
index ae95bc45f2ef..c5b5cfee938c 100644
--- a/drivers/media/platform/qcom/iris/iris_vb2.c
+++ b/drivers/media/platform/qcom/iris/iris_vb2.c
@@ -316,7 +316,10 @@ void iris_vb2_buf_queue(struct vb2_buffer *vb2)
 
 	mutex_lock(&inst->lock);
 	if (inst->state == IRIS_INST_ERROR) {
-		ret = -EBUSY;
+		if (vb2_start_streaming_called(vb2->vb2_queue))
+			ret = -EBUSY;
+		else
+			v4l2_m2m_buf_queue(inst->m2m_ctx, vbuf);
 		goto exit;
 	}
 

-- 
2.47.3

