Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582250;
	b=GpxkfadgA2QbAZP+3rCv9q0pSXCMAdLTBpaw0Enob0YnI49L2UB4YVn71VDxVmJBVe8O
	 dPjfzOD/CU0JY1iCKSrzhFWh5OWYsZwnSh2/Rgph+BTcNa9WtGYNzcGtiHs0QbgwWyp7W
	 UE3JqpqDg2x5dJEzuvpliJwB8k5f4jbAuHDcbiPX0EKomM2BFGxCo+wUUErLHzPZrPvly
	 yP9jJNyUa1k5bLRGMc3g5bBJ2/SBDJiDrN3YE1hadv/lyV6+YZTzE3X5aS9QIH7Zahead
	 Rwg8+miFLWTWFdmfeTB9Zp9O+C4EDc5M+e5/uwrliBhsiYt/pVk7qPayUo2q7K7O4Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582250;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Reinject:X-QCInternal:X-QCInternal:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=D1IK8F+WeVTTciuPygxUTjSItUOwLavZiA9btE7Y/fs=;
	b=PfJhmaA/MvzNUuPWVcpyucF3O6RSG6HRjK877mH6CKLHlwXsoAur6ZZWU+GdUxTM/18Q
	 fhyYV6CQhdl85t6f8UqgWYvzQ1FVE21nv9n/jeWKMg5YMuKZIgQldnFUVmf+1EQvdziML
	 oLjdh6LcK1PmFSiBIbhkJDA9s3CtXrGnYaGlj+rjgvRdfZIxB5L7pjDlvTPPKIC9hq+pp
	 ARPQkaXW3aeUICTqIj16FtBe04WJ1v+ap0MVonBspX46Xd0d9byiLDPUCokRbj3TjtSeR
	 879G/PbctEpQMSBPjWuH+SnSCY48qIAfza+50duZhwOx3RYbSxsMzqZLAksNdpDzZig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l1cSs9o8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15650606A686;
	Fri, 18 Dec 2026 08:24:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15650606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l1cSs9o8
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Pvij1470315;
	Fri, 18 Dec 2026 08:23:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=D1IK8F+WeVT
	TciuPygxUTjSItUOwLavZiA9btE7Y/fs=; b=l1cSs9o8cJdy1mF4ALW+qXxZ59d
	dfORUAmerhR3oy50mjgNw29xGiEr2OV/ydZbCvImo5g/KooZ37+805V7bVgz/P8Z
	F2yEQTMCyqAxzs8BZ3j75abLVQS8WCWa4dbhmAOGQGGVqfxHoy660wKY4pDgqJid
	z+TSIzgD/82fSGfIgFvy2ppaaAO0qvbyMrOns1TmMHPke67Auk1iv7Bz0res3dLn
	wGDQWIyy7DZHBmw4lZt9meoX8vkEwC1upm+Npk6VfHtFpwXF6vE51PaxRpMm2x7G
	surJMwpgLbN00sYORAN9g9QusDmaAvJ5HQ/4se6dvo6nvlz65F5bktbEHtg==
Received: from apblrppmta02.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum59aww-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 08:23:50 +0000 (GMT)
Received: from pps.filterd (apblrppmta02.qualcomm.com [127.0.0.1])
	by APBLRPPMTA02.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI8Nl9W4020367;
	Fri, 18 Dec 2026 08:23:47 GMT
Received: from hu-devc-hyd-u24-a.qualcomm.com (hu-jthomasp-hyd.qualcomm.com [10.147.253.101])
	by APBLRPPMTA02.qualcomm.com (PPS) with ESMTPS id 6BI8Nl2d4020355
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 08:23:47 +0000 (GMT)
Received: by hu-devc-hyd-u24-a.qualcomm.com (Postfix, from userid 4845913)
	id A3BB32256D; Fri, 18 Dec 2026 13:53:47 +0530 (+0530)
From: Jeff Thomas Pampackal <jeff.pampackal@oss.qualcomm.com>
To: gregkh@linuxfoundation.org, david@kernel.org, nkapron@google.com
Cc: linux-usb@vger.kernel.org, linux-mm@kvack.org,
        linux-kernel@vger.kernel.org, liam@infradead.org, vbabka@kernel.org,
        peterz@infradead.org, prostitisgabriel@gmail.com,
        Jeff Thomas Pampackal <jeff.pampackal@oss.qualcomm.com>,
        stable@vger.kernel.org
Subject: [PATCH v2 2/2] usb: gadget: f_fs: defer mm teardown during AIO completion
Date: Fri, 18 Dec 2026 13:53:40 +0530
Message-ID: <20261218082340.3402819-3-jeff.pampackal@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218082340.3402819-1-jeff.pampackal@oss.qualcomm.com>
References: <20261218082340.3402819-1-jeff.pampackal@oss.qualcomm.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX4LAjeEaUcsgx
 GAC0raEZmicckzCo6T6EyqIdKI8Qwi41ZURvgz527ExVBqKbCL0V1k9gZoZtt6K6nXgYQJ34OYc
 c3zFcEFfu47iaNNeraTuleDgDPrO5yXeOrRrs1n3edrXslcIc0mAZ3nWlFHHYPZeeB8PbgegRKA
 OmQ9qJ6+uihHj58FKmzobMOv5nJP4wEgEPvXUDs8aLo7r9iAHpOhUpf9RmToomL8SMmpwU0LQ4x
 prsevnkK1APAyDPqrc1kkCZv4mTRKI+hIzbXZBpp0K4DeBQ2XYtR4edLOa12raXGeL1lYruatWc
 WVqUX4wqi5zavqWXXfaRuVnCnYnv2cD4zAHMtOYKKMfKyDdonqXRrGK7ZQXyBjH0hvxTRyqpdlx
 K0RpJCvHPgvZqAJEIM/aUOACfWg3mhYfercEa7BlUrMaRT5XL3A7avBTNbHceEdmh738EzMnlgG
 ffY4jeTKwgW4Czd+TJA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX/YXJ8lzDvRQv
 r+plj3QlVeB5eCMSp+6BoFylaHIEgfhvVOKaucxasuJ2jb4YJbvBkp2Ct/pn28o5cBUSeoJZndp
 8BoSR98EHRG6DxkV1mzGUe8VXzmB+cw=
X-Proofpoint-ORIG-GUID: XNwynRTuJi7t3U2C-qfIEgLrhtMpPS3b
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b24ed96 cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=5IEb50NjEHd_YEL1Ve8A:9
X-Proofpoint-GUID: XNwynRTuJi7t3U2C-qfIEgLrhtMpPS3b
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1011 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180033

FunctionFS AIO completion may release the last active mm
reference from ffs_user_copy_worker().

Synchronous mmput() can enter exit_aio() and wait for
outstanding AIO completion work, potentially blocking
the ordered FunctionFS workqueue during gadget teardown.

Use mmput_async() to defer final mm teardown outside the
FunctionFS completion worker.

This patch depends on the preceding mmput_async() NOMMU
compatibility change.

Fixes: 5eb5c72c72fe ("USB: gadget: ffs: fix mm lifetime handling")
Cc: stable@vger.kernel.org
Signed-off-by: Jeff Thomas Pampackal <jeff.pampackal@oss.qualcomm.com>
---
 drivers/usb/gadget/function/f_fs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/gadget/function/f_fs.c b/drivers/usb/gadget/function/f_fs.c
index c4fba4d11570..81dd97a7c490 100644
--- a/drivers/usb/gadget/function/f_fs.c
+++ b/drivers/usb/gadget/function/f_fs.c
@@ -881,7 +881,7 @@ static void ffs_user_copy_worker(struct work_struct *work)
 			kthread_use_mm(io_data->mm);
 			ret = ffs_copy_to_iter(io_data->buf, ret, &io_data->data);
 			kthread_unuse_mm(io_data->mm);
-			mmput(io_data->mm);
+			mmput_async(io_data->mm);
 		} else {
 			ret = -EFAULT;
 		}
-- 
2.43.0

