Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798107029;
	b=CbKjcaXp3OQGGj55ino0ZHjH0zumj2B7OTvkzaCnrqOINyrTALeWBPWHJs7UX225iS/4
	 Ctaxnu1eTealkZQ8sqvkVVhU/a8u/sdRPvYDIH6jHR43fczDNDuTI0/ckxKzvKvl1iA3S
	 L+JP5KBNSDQ21jllxpK/7hIWaSeNZ6kLfotWREI8koQOKlTY7RpyQ9p0bLRgYwsh7SxJ+
	 F1cRvk8qB60CWHn446Zboq3eg3MrOpyZXEpED00VMIN+HtQP/icT0GZCfuQEWHEKEKRe+
	 FOYebKhygdupyTpV1q/8UQmhrUQ3dte6KDzTcqynWB8g3/9e+5YuzMuTTrU9MkmQ+RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798107029;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-QCInternal:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fy1rLwPItt49NlIH3tD+MgybHeIPIUVjubgMyV8RnVk=;
	b=PEuMpjt0ohmB7dbAHdAK9t5C3uvkpGJX0ibTnng6x9p3N8MayGi1ke4pPAuvGDfqFR/2
	 4DjDJRp1ktvL+lM/Coi8BCQ3f9fTqgOsbDCfZA4yvx5wUEJRiSmua0GgQxleU9SP43sdu
	 mOHRM7XD1BOpnPWTGjXEusnNZseMiryA5gLhPbSKry+JCVWZHAlmE7aoZ07Y9t201giOH
	 A18ZH8YLoDOXZAjDVvNv0auvPpsmhYwm5KKAFF+jNNk0MtPluqtJuZ/F2Ox22XkNpwBbX
	 rOlqhjOsOyaE6oAeYW5+rbhl0yAtnpD/zxEYdE8LoD1EopX/xqnlwO1KP6Rxe1aD5eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Zadf/vEW";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84A45606A31A;
	Thu, 24 Dec 2026 10:10:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84A45606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zadf/vEW
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93O211000209;
	Thu, 24 Dec 2026 10:10:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=fy1rLwPItt4
	9NlIH3tD+MgybHeIPIUVjubgMyV8RnVk=; b=Zadf/vEWJev+bX32cJqPPCaKmxe
	5xaJMzsM0VtGDegLFnCebuVs++hSu1LH1JaRATeuA5B2gYIsdIyyJd2OME8DDGco
	lCw/zcyqRAlN4J0goxk1oRMRxk1KK1wQPybTLe+1bEPUBLNNfvbMAfGPyxll2kWY
	7+Qn1a1K3noekd7d0D+LUDRe1dQ6eK/00PGZ4iWAGPm85hLcBsHBw1/DKaMLfULf
	wQj6/ZV+tgnEEgvwkwpL+3lUNcvpJVfMwKJ2AAuNptfK1AdNAh7I80Z0V4mRHOrq
	niLdFgAzNx43Eml0yoIJm1LOPLiseXK/zVArEd5NBwGptBFagBXWHlBxv/w==
Received: from aptaippmta01.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com [103.229.16.4])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmamtcdm-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 10:10:16 +0000 (GMT)
Received: from le-cd01-lnx.qualcomm.com (smtphost-taiwan.qualcomm.com [10.249.136.33])
	by APTAIPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOAACvk045280;
	Thu, 24 Dec 2026 10:10:12 GMT
From: Jianguo Tang <jianguo.tang@oss.qualcomm.com>
To: ivanrwcm25@gmail.com
Cc: alex@ghiti.fr, aou@eecs.berkeley.edu, debug@rivosinc.com,
        jszhang@kernel.org, linux-kernel@vger.kernel.org,
        linux-kselftest@vger.kernel.org, linux-riscv@lists.infradead.org,
        palmer@dabbelt.com, pjw@kernel.org, shuah@kernel.org,
        stable@vger.kernel.org, zong.li@sifive.com
Subject: Re: [PATCH v4 0/2] riscv: release shadow stack on failed fork
Date: Thu, 24 Dec 2026 18:10:08 +0800
Message-ID: <20261224101008.708090-1-jianguo.tang@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214170250.341275-1-ivanrwcm25@gmail.com>
References: <20261214170250.341275-1-ivanrwcm25@gmail.com>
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
X-QCInternal: smtphost
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA0MCBTYWx0ZWRfX6N7OjQpZdA8d
 P2hepaP2/84qCnyy6o3T325dFVVnI6Uqh3/0LFtEp4ZX5oPc6eb93/Sttj5z/hQoKDO7wXlkDtZ
 H9jZY3xRQACNImQLo2WXQ4p01qGm5hE=
X-Authority-Analysis: v=2.4 cv=ULBIjyfy c=1 sm=1 tr=0 ts=6b2cef89 cx=c_pps
 a=nuhDOHQX5FNHPW3J6Bj6AA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8 a=pFyQfRViAAAA:8 a=EUspDBNiAAAA:8
 a=I6MierFSJMZcz7sdQjAA:9 a=oJz5jJLG1JtSoe7EL652:22
X-Proofpoint-GUID: u-THcTBCX-89w39IvZQYQ006PVgaWURE
X-Proofpoint-ORIG-GUID: u-THcTBCX-89w39IvZQYQ006PVgaWURE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA0MCBTYWx0ZWRfXx6e5U5g2Plnl
 hwk/ggTur/tBVw79e75m0xpyRX7dc8xrMj7oDqg5u3K63ogQPY+oZjjSuyHsNdwupSu6a5GxeRz
 cp8/R+e/eGTqujX0rBM/ubaNclTIMJDCCK+ukuQdETxk8XbXJpElfKYqZX2Ja0Wi3jZkh+BYZYO
 Rs7/TFFNoqkqxKu/UxTr6ZzgbF1kedrYLabc47AHOSOZoqRvPMbVG8/yVXZ7c9wWvAIL6H3/G/5
 gbHnjQAtjl7c+TNHulliBbSeALzOH5L3IZzLOXT4rGqHccF7hmy3fVmbtUzxswd207GDTnOtT1R
 wmaGUIpmkWSmmm+iQc6Y/XwG9SNl5dl0THfC5W+FYtAG+ju8enmdqd5/+U2XTtW/0gDxxp9cLS8
 5epEwxUjQSDZ2DH0xvAoKRsQRonZLrSXqqMMd8Tt6e0lua9LnLvVg5PmOtjteE0cSs0azE992n4
 g4AJigR4l3AE/gn/Rrw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1011 adultscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240040

Tested on QEMU 11.1.3 with -cpu rva23s64,zicfiss=true,zicfilp=true,
v7.4-rc6, defconfig with CONFIG_RISCV_USER_CFI=y, gcc 16.

Two tests, each run on kernels with and without 1/2.

Test 1: failed clone3, the exit_thread part of 1/2.
Uses the selftest from 2/2.
  without 1/2: fails, shadow stack VMAs 1 -> 17
  with 1/2:    passes, shadow stack VMAs 1 -> 1

Test 2: io-wq worker exit, the args->fn part of 1/2.
2/2 does not cover this. Uses a local io_uring reproducer:
  1. Fork a child, enable shadow stack, record its shadow stack VMA.
  2. Submit one IOSQE_ASYNC IORING_OP_NOP to create one io-wq worker.
  3. Unmap the rings, close the ring fd, wait for the worker to exit.
  4. Check the recorded VMA, then make protected calls.
Results:
  without 1/2: SIGSEGV on sspush right after the worker exits,
               the shadow stack VMA is gone
  with 1/2:    the VMA stays mapped, calls return normally

Each test run 20 times per kernel, same results every time.
No oops/WARN.

Minor nit on 2/2: the build rule for the new test sits before
"include ../../lib.mk", like the cfitests rule that Zong Li's pending
patch [1] moves below the include.

[1] https://lore.kernel.org/all/20261204090228.3304832-1-zong.li@sifive.com/

Tested-by: Jianguo Tang <jianguo.tang@oss.qualcomm.com>
