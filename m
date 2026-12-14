Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262864;
	b=gwBYJrzDZlO5MRqsjcdXv5V8Rqv91XQPM1CvedRcJpl4TQ9lrYZGGHKZKf4EQDbOSXYC
	 wao70/mOFonOHt52N4WjqynHxUW4TGx/vnFhW61zzYJpe29YBWfRoeal1uJ6gPvFvO/va
	 dHgDL2tVw1KB0tmDPkXoIyX6ZxxtBv2GvJr6gI9iLWbNPDmVncpNBcUyZZ8SYhNdrRTQT
	 M/ueY6JNnU8NTSx5st0hMPGw3P29bilHvqhqPBPU9Vn8Ih1Wi5OuWG0RFFtSpJwUej4rd
	 EM+gx2ErAWtCUVXdG4ZE+MN0UsUH8Rwb08BaTdCxnAYgH7N9qVig3E966jOi3CBUFcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262864;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uaaTZKNfVsGNFdigz167TzEkOVPY+xSkdxwUfqwdpME=;
	b=gsB1rDd85yMDc1fJd7l0Zw/XStPmEoLpKWs5p8885w5kVi9ozC7HS7mpnt013jdmnQyv
	 +8UxmrbEk+C4vX8Mm3hHFBIzt0Ry1kr5qeQskTlArxaTdnT87Up5psmK7C6N3mqBQq84p
	 jIdorgulzN9o3FrUvXfrlnAvHDHTLlczMUeMjR8Y5BsUQ3/9MfIWYlj+wTjBGeSZZnXVN
	 Bzh48kekv9MHYDl7/KeQE0BAzRqhKSaNfIX5e3dnhLjn2gaHAKyBr5zLKV4sEPWRjv0kx
	 plf7GM1tQI9XFI//VFmr9Pb75/mGWOnPrVlS5S+FE0V3NOdjS1g+xmR/+PKrBFHWTbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TkHbkmm+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QkPBG2e3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA1BF606A327
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 15:41:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA1BF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TkHbkmm+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QkPBG2e3
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjvGr2297348
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 15:41:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=uaaTZKNfVsGNFdigz167Tz
	EkOVPY+xSkdxwUfqwdpME=; b=TkHbkmm+aTFCoQ5S/7Wz5jZuyr7Ll5/fbp8bql
	bXCW5b++gzgRZLr+AjJzDfRvCtyFh8iYNFLiS7X1edpm+p/J68JEYOlALwpU+AXs
	bXLDHUhv9NkkjtoraS7Jn6OpJTuSle4EyTBSF61a/qOG7VKXoiBtICRScBLhC4ln
	YZRzs+PHFJ++Jh1S020mZ9tmady8gXzqC+Dm7BtgtyWfF93qw+PqQjAnSdBXTlzm
	SqDi1n9Cufg5d6h1XbTwHUj1DGm595fJratMQn28P06qLWc3Ff1iL7S4LeQYD5Jj
	eeDPIP61/buBA2Q5ZeV7mxfj8a7O6o6/1o1+iq1h1qYaPsWQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu9g2j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 15:41:02 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-536778a8137so61624691cf.2
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 07:41:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797262862; x=1797867662; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uaaTZKNfVsGNFdigz167TzEkOVPY+xSkdxwUfqwdpME=;
        b=QkPBG2e3m8r6QVCjvkM44H4JOWZ4gmUupbH5jBYiTwALFqLPqBLRUu2HmAi7w1o3yA
         XNw6CH4/thzJJiXVcD9Npj0l7M4GRlU1S6c1FZqn4m5zT/0YCnT5hgfUygdAkrY3HWc3
         PhcbaaH5kKgdk1VGRwfjC/Wwr51DKmcZQGTm3grgwOCwsQdHnHX/YcpDGrRUmuezAE/x
         ndB04B8uZhnEDuAmmzd0RVXHIwQQvz9UENXXxK3LbbcWNXh9m85KjrsKPGl0BcHaqd1U
         HCRNMI6fWsVuFTpQQS2XCAIS/7x7XIxTEE+phgieEHiPbf1gcCVZeb9v4h22sKGPAgdp
         ZvrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262862; x=1797867662;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=uaaTZKNfVsGNFdigz167TzEkOVPY+xSkdxwUfqwdpME=;
        b=waQCORY4NKKPZ6kjyNQqC2JVYbXClW5HkHUyME2WBigyke5tN5Ji6Omhkj0BRisNz4
         vEVYVijm/ZWfmT5XQCs/n4CFx44G5fj8fm09pvJ6b6gxGZLqGd0UW0apBtrfZ4za+Jyx
         4/eymlrSyCy+MYo99UBNgdSNtcf9druSf8TQqaO7E0V4hFmIL/BMyQy0DF4DykKjuXKZ
         onczlnIMlfYe/jDQj4xb55hFRC4jMxqRMvcNcQsAMhvODK88xJGo6Ky0SfBi3UMUJt2B
         /hoFGrkbHOTFH7SnGpq78R0+EoITxGnz3gxEMKX9sZsio39BiydoGgnXJrFIZ8uk2uGv
         gc5A==
X-Forwarded-Encrypted: i=1; AL+hErHBN/thm7rwOlbNQDQCwXnpJb4mQhk/JjrzeQnw3L63abQi7nV1AN6BS3wkfj3wN2KEW1ubGKw=@vger.kernel.org
X-Gm-Message-State: APuU4Z88rKUO/8jWtuDpwtFuvi3ZagBnEItJvf1fk2KCqf+0qvTsX51b
	9vvzM4rBmbhVYE8kvbM0LA5AJmEOKl3JMe/DuDi6TqBnU5HvS3shSwQ4EnqplYPPjYhHHqF9n3s
	lt+NstzNIYB3vf2nbheJOmRCdpjEa2WHSG4TfBnG7Jn1DeGHqgqJtBhORJrI=
X-Gm-Gg: AZFdTZc9S67acmwVsVVyTy3lVVUCX4DDSmHU75AV0GDmzZ/Uxp7lkVey4BSdMsmNuss
	m5iysx6aS/NKKNlxP3rBw89PixGsOkm6yKGmW4+GEKob+sxyt7/kkWX28qkvjhrTR/VZtAdmZ3d
	znoj2dDAsEdV5LUO31z+sVSOWMrjOj1o3jxWb76u5LmC+4wHuVkrchOxYq70snaPO5rbx6Trumz
	z8CjmTZu9VE3cbs7vb6tT44/hXYvyJZSszOF3+arUl8ApJgTYa71R35Oehc6qo3yjmKfLRebQtS
	Yh7w9e5Zz4c3akM/aA8TvaOgXFmH8wc7vzrvza5qG6X1JFILyUMWlU4gOEIExkK1VfuKkSHz98k
	WiBzaJMvKYGXxpWBYD26A1cktWID1P8PgDbYV/nCtvZK6Z5mYEEqWOXc+Qa+z5Eo1/sse5fQPMj
	A8c2CukQAcG4X5qZI3T/7mVpPObO9wfZPMw50EMYZJfY/xjCRZb2C+ikBO9mL/e/zXtxuvCb0dN
	Q==
X-Received: by 2002:a05:622a:1386:b0:55f:62f7:6260 with SMTP id d75a77b69052e-55f62f76539mr78556541cf.66.1797262862033;
        Mon, 14 Dec 2026 07:41:02 -0800 (PST)
X-Received: by 2002:a05:622a:1386:b0:55f:62f7:6260 with SMTP id d75a77b69052e-55f62f76539mr78556061cf.66.1797262861438;
        Mon, 14 Dec 2026 07:41:01 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28ae4e83sm323545915e9.3.2026.12.14.07.40.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:41:00 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:40:55 +0100
Subject: [PATCH] misc: fastrpc: hold a user reference for exported DMA
 buffers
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
Message-Id: <20261214-fastrpc-uaf-v1-1-336423ccd663@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAYOIGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0MT3bTE4pKigmTd0sQ0XVNTEyMzc2MTMwNjAyWgjoKi1LTMCrBp0bG
 1tQB3+/ReXQAAAA==
X-Change-ID: 20261214-fastrpc-uaf-554267346030
To: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Kumari Pallavi <kumari.pallavi@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        stable@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1693;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=AZ7lxEhz503ANzsQ3CWMm985WKoEomd7WMjOOHZ89Hs=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIA4L/MvajXCYyBslXaoh+RKf1NTs44o+j5q/T
 rXQILQegAGJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayAOCwAKCRAFnS7L/zaE
 wzf7EACXzRYc/RVDJZPuMfVZ3x4TZLUYPUG08ZabukVUSXDzaWu1rGiE2XjzqO8jZ8UL49QXA4N
 0aSTOpuTEiw9IaBWnToiKDYeIxw4qByJGjT2bgsURUYd9IvQ8tPpo71znVoLZKN0J0uCBmV7Ei5
 pRr3ZxlJu2r7VmktZ+9s+DTEyEIigGuMfjKiKsUO+5CZwETDPV0KBTPnsHOW4MeIH7S8jO4hIda
 4g2YY/aEoZHXw1sLPl7uEN3qBIUhxAcl7rAJ4f6geYKndbjySOHh/THLkhh6hp4R+bAuMz5gOYo
 ltw3lw4VqDQC9x9dPWHOg15IDj7uWkZiknNtqKX0lty2612W9J5h/BuXtxTTLIC62hRHb+PRd8G
 eGcBfYmUD9Ly3e+p1ZHmjq9HIodBE6JA9Ln7I+YN8KOD/axuiS3DII4A9HLjBuo+u0cQJIiYD2C
 S09AxBA51InW/JKIT8zRilPvWuVyqsiEex7lDxZpqpL6c3eZ+/BbP8vrATvkqGy2C8toolhMW1u
 uzAIvTeiNMQox5v+VzTRt8GoeYVFs0411IitlXIfB73WVqXw+Pr7uddTMo9vbL/xmkewLOdpjKl
 sEQDHeQdsN58+KfLDUvFwWSKnB+WPj+zRef2Ty4/H6yyIIySxwEjZZavydLS8+TNBYggAwxn2fh
 uLWNXs7S5PYpFMg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX8Pu2vB5DoI37
 vl5barO680o/xFsmVZ5EefU6vZoDaxlr/9J6LD+HqLqmEE2J+bb1SmC0snYRgQ92fq+/EQGvWsC
 lHH9Xd8GfrnbRBMWhapWcz+u7tSCA2UfTIS08JSoewI274di0bznTUw7kHF7iCgHcJpRNhec7tm
 YupNiDQJc3mgDNhFhZhLrlCMSKJNnr/GVYauuSC8F1/0BC3hpj5r2VR4At90NWWItYgElPReS5u
 WX0NsBUFHfp0zajFOwbN/NM6IBt9FdWflDQI1J0w0Vl6zpW7E8Jp8ml+hOZwrxWddPpqnGbyK1a
 fkvq7ewoy/rQW0CL8gncnx5lvByKDSrmZ7OXI0UjJ9K2Bi9YJeZ/RJJG534yr2OSCTNEU81ntYO
 R8MzL1V89oeNfLriwVJnKprdkcCmF9SBpIi6cadewX/5wRBRLxcK9e4BrmhpMqEKdOccoxiaekX
 kUbmBXbJ+4FlwW9JLjw==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b200e0e cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=dZ6x-4DbMTBakphxtDkA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: n88sCJCv31qen7gfarS8iM7le235Rhkv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX9gzaSup7A3T0
 xHbSsuL4GIDU5t6xc7FQ61Mw21Qki5CXZ3606cEn1wHDAMQh7QkkDZl5RV8mxGzoA6v9gJhM+Fn
 /zRcpK9lTTZ2wKPbM05x4TGuhVzL76c=
X-Proofpoint-GUID: n88sCJCv31qen7gfarS8iM7le235Rhkv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140062

Buffers exported with FASTRPC_IOCTL_ALLOC_DMA_BUFF dereference
buf->fl->cctx on attach(), mmap() and release() but don't hold
a reference to buf->fl itself.

If the device file is closed first, the dma-buf release results in a
use-after-free. On Seca this oopses in fastrpc_release() when a CDSP is
stopped with cdsprpcd running.

Take a reference to the user for every exported buffer and drop it on
release.

Cc: stable@vger.kernel.org
Fixes: 1d94ce8996d7 ("misc: fastrpc: Add support for new DSP IOVA formatting")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index ea0adc8f8d7501db44e7441613c61c63b6e42147..7ac72ed57c729badbb279ddceb4e0bcf8751dfa7 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -871,8 +871,10 @@ static void fastrpc_unmap_dma_buf(struct dma_buf_attachment *attach,
 static void fastrpc_release(struct dma_buf *dmabuf)
 {
 	struct fastrpc_buf *buffer = dmabuf->priv;
+	struct fastrpc_user *fl = buffer->fl;
 
 	fastrpc_buf_free(buffer);
+	fastrpc_user_put(fl);
 }
 
 static int fastrpc_dma_buf_attach(struct dma_buf *dmabuf,
@@ -1937,6 +1939,8 @@ static int fastrpc_dmabuf_alloc(struct fastrpc_user *fl, char __user *argp)
 		return err;
 	}
 
+	fastrpc_user_get(fl);
+
 	bp.fd = get_unused_fd_flags(O_ACCMODE);
 	if (bp.fd < 0) {
 		dma_buf_put(buf->dmabuf);

---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261214-fastrpc-uaf-554267346030

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

