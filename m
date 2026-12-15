Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329073;
	b=bDGbExhSmEFNEeotIACEnIMdkvEgGof+w2fOS1SW3HwzcZFsrGVBMt94jrgHovbLZqKf
	 xOPzQZU+fHKjx4xF1BSYTgspxN2V5oLzUwu1zKj7+9DmI4hqamUjdB2rbjpReVSsYwVdg
	 FHugilozJ05rOdx0PYBY8kSGGsBYLUtfeko9oUniyXD9EuLVpAYhqgFRT1OzsF2bVKX1k
	 LLnd5fJqzbXlf31hemd8HUeMu8ZY5nzbvYgkAHKB9bR49b5lDygMhJ0o1i4UtxDyDCYIX
	 FYBDNRDP5xoLTtWCUSX6HSOKEUHPjxKQFIFwZfK0KJO7wQ1bis17deU4QzXMQVfTMFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329073;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cLj8fbnquegxVC/WI2OEjkE8VSjBoLZiuDky9fADwqc=;
	b=TP7pocNQroC2FE62WsZnStAjqdHz5ZgvYQp7sGELlnvTg/uyAEcK6jMgsW3rP7SQhHRL
	 ffw4LkTbUNe2iVa+Co96sqnVkDNRfXBc/LF4wFgbYKudVnwVwFJdhcxnHBLJ+Zj3Vz7Uy
	 UaI66Daj5R6kC4gXdslOIg2lGlwtUQeLmpYo3k+VG9IfAYOfB+5MbXdWuLJvu+eoAc/LP
	 7y3x2MHKaZ2PDYAp0bGstTLbSQYviCHOiqgAJawfA9OttyLlN+EQURy+YSSf+vAuPMo9r
	 I18JeuGZGLJ+N7No+7DKAOC7YTyZRt+QemQ41NJBY4vdLJ/qWwwpStOBFQwS/i14g3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TIuJuUWY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jZQVUVUj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE068606A339
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 10:04:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE068606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TIuJuUWY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jZQVUVUj
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF4tpS01465285
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 10:04:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=cLj8fbnquegxVC/WI2OEjk
	E8VSjBoLZiuDky9fADwqc=; b=TIuJuUWYdObiHPPtKTbCQPjmJAGjykHjNBCJ9Z
	UfCo/KyqBiAcjIlGDrX5DbS0NGyhIc04JSyVAa25lBoVDzjKw008AtuYAU1NUJKZ
	1hzlUEdjM9VIQD/bg0mhzoSXS7p/ntsi8uhjAFYxC9pmfnP63WmWsyZsbF9g6RJ4
	n14EjA7GSAVY9gOE8yjpU/+4d8J/Apug/StchyaCjaPvR+gAu65IMo6gycT/SvJl
	YoEHES8zk4yA2tm9Q9AlWRl/tHtEpLLQuxdNEB73/Fyk3hiI4+IBxU748sw0uuWa
	LE7GS7UarOVAxM7G4SgNtNk2aBFtBSFYJ/1Sir6dBTk2/G/g==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy418ax-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 10:04:30 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e09abcc92aso480270b3a.2
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 02:04:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797329070; x=1797933870; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cLj8fbnquegxVC/WI2OEjkE8VSjBoLZiuDky9fADwqc=;
        b=jZQVUVUjCBqoBjDYtYFzjkQP2Et3XyiQ3Nq52Bh/qBPZFKIZZXPKrg4BEyB1EBS2Zl
         huUcmQ/g/TQCst+Fagn++iMOt6KT1AJV0/PPmJ+ukmPoOeM/ZtcZXLpGmgMkD9JGrhoN
         pG55+4iwCJfaFSeSkzndtFjIUW6isW9t40vWC9k1YhqMa7mV1D8YErbR9Ixb+vZCFUhT
         u1idk42I1Kx9Xv50eMMqzUEyPWtvV9UE/02QB0H2QTyfE94DNkQpytUaglVEAtzGJoIQ
         aA7EwJPeuio6rNTqekZoECsjpIPMPD5p2mU4BI2jeSSGfCOO2TEwxCLWMlObA3/Q9pX7
         idAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329070; x=1797933870;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=cLj8fbnquegxVC/WI2OEjkE8VSjBoLZiuDky9fADwqc=;
        b=pXQnLOmbvfW+XnoAUEtoaEeZWRRdezyE+U2qczRdM5jK3psQKWhKaSP3E46uVXHY7m
         /2Ul0qICvvkFqH8DZ26MFs5kf6TmdrOdJp3oFLDZCBxo/fTjz38FeFNsmzApGwmxzL1j
         0jPvfRzobu9waDvGi3nvijR3Jo+9BnMMW/c5ElMADb3O4EQBubwNyHNjzyzskxjQHDRO
         51DPyOc1Lzgj93UeuDSnDLuWfklTDxWf+DlIv8FIKJUbr8GDu7kZwFTtDQH0aQiC9z7K
         xLRYcPegVoIJ1IAstAl5Jb+njqv5aCBQTlMLPIj66+ryRBabZ3Y7ImabUvokR/bXqyCx
         dIcA==
X-Forwarded-Encrypted: i=1; AL+hErGkYccD5+t1W7YEVmy7lqgrxdKHOFzO5xdBOdPX5HAXsE4Tvy6zZPPWurdE6wHUZPSnc3ArRQ0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHz58WLTFqiwNviYaE5SjpBfnqP7kYU6FII0rlKmNYc6pWNTGWi
	loREG6OmStzImL0a+GXuI0VVQ0oXqcHUAKs3nrlEgMF/h9z6IzN9qb9ozouR0IMgXoCgIKTceO/
	ieD/3j3EYsJcpqswMW8GEGfrpudJdjM/i/0wOE5UF2fFJ31pXAyXLoxzNQKk=
X-Gm-Gg: AZFdTZfHisR+7KnKdwHEvL7gdAUZoyR8CHxiXrAguEb844Fzk44Ox8LuVD02P01Kheh
	c2GZJ6eC2Y8ce78rp3+ShH9l7dCdGV4/VmGyf+eYjPJOJN4sqgBN8x4EBE9cVZm9kf08yZAEaKh
	O9oJw4rXQyg38cN4s98CJxpqsOCDDiO9EgZ69UOgpdGqJcn97xr6OM5z/SKGuaD6LX7YfZLRZoi
	qWxn8K4Kf2/1PQ0HOIN74xCdGRgV6SPhOPaiapMKFABN1ZzEO/ZYUs0EJ4JZrG/yXq9UJm85bli
	P5WwT2xYQG1C2EtnOqe3TKd19hW5sk8XMS0DGeWasCIfne1/5Syay5FMe8XZd34nHy7c0GziXUO
	kmrCgIOP+3EhrOm4ypxrqsgJkeQB5dvtiP+GE3NRZydYaG3yGxdvk4tigCbVT4Gw5CC9sd9slTP
	WCIFV/rygedw==
X-Received: by 2002:a17:90b:3c11:b0:3b5:a01a:2bde with SMTP id 98e67ed59e1d1-3b93147a250mr1419181a91.20.1797329070035;
        Tue, 15 Dec 2026 02:04:30 -0800 (PST)
X-Received: by 2002:a17:90b:3c11:b0:3b5:a01a:2bde with SMTP id 98e67ed59e1d1-3b93147a250mr1419155a91.20.1797329069495;
        Tue, 15 Dec 2026 02:04:29 -0800 (PST)
Received: from hu-hdev-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b930521528sm1780125a91.4.2026.12.15.02.04.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:04:29 -0800 (PST)
From: Harshal Dev <harshal.dev@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 15:34:05 +0530
Subject: [PATCH] efi: efivars: Use uninterruptible down() in
 efivars_unregister()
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
Message-Id: <20261215-efi-null-and-lock-fix-v1-1-f53be10a348d@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAJQQIWsC/x2MWwqAIBAArxL73UIKPegq0Ue5ay2JhlIE0t2TP
 gdmJkPiKJxgrDJEviVJ8AVUXYHZF78xChUG3ehOadUiW0F/OYeLJ3TBHGjlQVoN9Zb1QF0PpT1
 j8Z7/O83v+wHwhuLTZwAAAA==
X-Change-ID: 20261215-efi-null-and-lock-fix-dbcd7fe28d67
To: Ard Biesheuvel <ardb@kernel.org>,
        Ilias Apalodimas <ilias.apalodimas@linaro.org>,
        Matt Fleming <matt@codeblueprint.co.uk>,
        Sylvain Chouleur <sylvain.chouleur@intel.com>
Cc: linux-efi@vger.kernel.org, stable@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797329065; l=1320;
 i=harshal.dev@oss.qualcomm.com; s=20251124; h=from:subject:message-id;
 bh=XtRhBzBlZGV0nXTaLL5oycdmeyIeWSqDXrsVjDPB+qs=;
 b=7Zg3/Uch5Z9j/K9SDlVE/T8YjLqQgN2CXc4Px/pFIQguat7r3mkpgCPuUEpCH8bxCVtOtQFAK
 7yRA+3TZSVXC+FaRG+Dw/J4mD9MftLOCbU/RsQRR6qoKXDJUQ8/bnMI
X-Developer-Key: i=harshal.dev@oss.qualcomm.com; a=ed25519;
 pk=SHJ8K4SglF5t7KmfMKXl6Mby40WczSeLs4Qus7yFO7c=
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b2110ae cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=EMC_cGH7r8lbL5LBQxwA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: tBzKvUk8y3-Q7EkohM9iBtMYjG3xAaqc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOSBTYWx0ZWRfX1gSLkBmSw3vL
 BJZdrsTgqvRAW3JbrArh0qXc1rqohLfkd5H/9KRCjD/Sb7hlw1J4ysyHuyQg/ZeDNKbEzVXIpoR
 evlYDpe0rwjz9XOLdp1iMjKD8OtyYLmyu+ggveAPKaBpIt8YXWFKgS58iYQM5ixX7E3tvJUbmCr
 /O1348xnkMB20PJwpunNSjb0uKWJ/tfx7oxMCZqQnyjcJ7g9BBUe2nZhnZyqCqh43ko0dk/fh+F
 I/aCh8GERUQgc3PCFv9+9BDgIBzRkuGdxCvgcNdY/ceOwV3GwKEGQse04dgAahxrIX4nC/l/6ui
 wuLctxKeoh9JPQF29kBR55140qDQHsLKXxP6IFpJWrJAgZP03VaszHMNSvZM+Wodg3E6gXbilu0
 NY/zEjLuW8peCzI9PN3/mtzrR0YZNfkjZmEpjxhCub0UGMfKuw3nqcnqBTpgq8Oll/9oweQkkCy
 cAvUYy/VYWwQvHfUIUw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOSBTYWx0ZWRfX/mnvUTETzYGu
 3bUAap370XINjtC4jaXbkHRnfK5QlNQhVEXQMv4XGljXHbgGJ+ztczld5f+B3bruDXQse/Lkz8q
 caV5gxrsVM0gVe6NSuMlTslIe71yO78=
X-Proofpoint-GUID: tBzKvUk8y3-Q7EkohM9iBtMYjG3xAaqc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150039

All efi drivers call efivars_unregister() in their removal path and enter
and interruptible sleep via down_interruptible() when an efi callback is
already in flight.

If the sleeping thread is interrupted, efivars_unregister() returns -EINTR
and the driver is removed resulting in dangling __efivar->ops pointers.
A subsequent call to __efivar->ops would thus cause a kernel panic or
crash.

Use down() instead of down_interruptible() to ensure that the driver is
not removed until the efi callback releases the efivars_lock.

Fixes: 21b3ddd39fee ("efi: Don't use spinlocks for efi vars")
Signed-off-by: Harshal Dev <harshal.dev@oss.qualcomm.com>
---
 drivers/firmware/efi/vars.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/firmware/efi/vars.c b/drivers/firmware/efi/vars.c
index f9c28fbdb26d..5771a09b060e 100644
--- a/drivers/firmware/efi/vars.c
+++ b/drivers/firmware/efi/vars.c
@@ -105,7 +105,7 @@ int efivars_unregister(struct efivars *efivars)
 {
 	int rv;
 
-	if (down_interruptible(&efivars_lock))
+	if (down(&efivars_lock))
 		return -EINTR;
 
 	if (!__efivars) {

---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261215-efi-null-and-lock-fix-dbcd7fe28d67

Best regards,
-- 
Harshal Dev <harshal.dev@oss.qualcomm.com>

