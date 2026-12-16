Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797456983;
	b=g8V2kY7rNdr7TEXHHJAYSFQafLaj8I70+UFoB2eUqk+4okTJhykc5Es53NFOQ3fK+s3r
	 L3kQo+UT/RVKXjt7aEobCEzUUpHfPyZ8taDzeRa87TVh7pf26Tce10ujrLF6+yU88sEYi
	 IVeWiLwFAaRsWlwO17Xsa8SjDPjTJNzUhT8pThTlr0f657g/U3kyfyPifWa9dQfGVYspA
	 3OBxD34oworrqGqNKeLS3BSX7UTAgx1nmjDfs+zcqQX36kK5mmnZr62tiEiDmTPoMqMin
	 wFMWT9+uee+JiL2uaaxr0a4e9yhksEnyZczrbqHKZuZ81vBqwzFsRUCPWuqgpaGD4vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797456983;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GwGPdFMAnBRjxTQpxB/mH902tk8td8Tz6+3gd4P3NVo=;
	b=4xr6ejLqBxqDHm6OwjkqvCRUnyKEHdNK3FtnP9ODpZmPhvzBu6pbumzwRDLmb1T6gM/9
	 /9p2P3Ng+Xi8uEBFZHp3UV0m5KndHXvEQPUB54HKM9U50lnAHikW4Jgs4UnxuxL/nBh8w
	 w47IeIb6NKnhZR64BP4WvKuFcGceLngpN//N6jEOPu7f/CY/WMIyZ5gqT4EJb3uq1zUbK
	 jNy9ttQXE7XuCvDBmnxEZ1g79otUkry2NUlxm5mRGaWBzsWVmQZ9zTQUcgotl/lW9FPvg
	 owV5fegf6wP7NLfJgvGu7mcMSi0jhvZ0D6IKYyP3FpQOdR3NR6IoPvZ0zQVhZuUpscQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XdMF5OPe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ik6i9TrH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01E5C606A32D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 21:36:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01E5C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XdMF5OPe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ik6i9TrH
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK75Di2040454
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 21:36:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=GwGPdFMAnBR
	jxTQpxB/mH902tk8td8Tz6+3gd4P3NVo=; b=XdMF5OPeensUf16By9DQoUrdwSn
	Y5ZjTljgsp5gyx5HAQ2mP48JVCQQAf6k92g0XVpR7k3IuFzbUu7qmqGi7pBY3dAy
	df1TG/n2VS3lOIMYrV//738ubJp2hzIAxpsbjkPcOUX7WC24I1nSdGEaXzt4kOMd
	IApt189Ci3MyJgHV/IbdPkkG5S8cshiN4m7ByndQg8DIPxgiLIqvKQ+NcMwBXNQF
	MgjRkp/7qClJpEtVpkIFhoSO90PI8xH7r/NTk4sFehvtViY3T8VQQNrhBiTvEWno
	a5XVx/6SdoPOSEqSRztyaikWYo+Tqzaom4WSNSFdsX/VkEr1pXjDLGmbQ5A==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01c8qjc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 21:36:20 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5363b06bcb2so1873291cf.2
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 13:36:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797456980; x=1798061780; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GwGPdFMAnBRjxTQpxB/mH902tk8td8Tz6+3gd4P3NVo=;
        b=Ik6i9TrHnVgigRTijsGeduEjVWc2iZvunqILTink8Ptdf/Twl2iZ5zWgLtzyE1/6nU
         AoXGt4qk6UqisvyCbTar1KhllzOTvf8qtpbcHyt8vJ3Fpi7zN0DRKyXQG9DpQ/UIc9rL
         o+XOIx/qvXbf+RoxAPUONU2nZ8mMuZcCgC6Ub660yTlzNobdnWkcVSvtQpjGGyG6IvNd
         2i6Fs6u0bSNbxfipbUeR8GgVrFgBNY/zreJ8KYYMqUZh4qtMUzitYIPhUQxXr8pdLtIg
         bWAfoQyomM6eVTndB+ZZ55LfbKQySQ8uk/28yTCKFU8DRquprxKenrmR1NbKGYTiju2W
         mChA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797456980; x=1798061780;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GwGPdFMAnBRjxTQpxB/mH902tk8td8Tz6+3gd4P3NVo=;
        b=XnaWzPdyCaswvR5XatM11fkatEg1nQBIJinli0sCl4Lc6zvM0xF8p17BLhrnhZ8/Tb
         MkmyTDeHPTmwwUnnHUf5FcOdcfkJMBgUF5rvWMSGlt8Q6+8vpLzEL0f1xlyAGlztM98Y
         zVBoqeleZSyTwn+60MJP6Por8bNpiQrvuxChKEOHCjitFcLd8gchOYnuk/ZY4iLcTpun
         mdFG4m1o0wHt/sTnwDZLPvd0MPJyhC0Uc7Sy0Sv/MKEyJiC1N/8iIR357BA3X6QoWjPW
         4SQLXhgbggJEQbUbKtXO9m2wqzjloELPs2w0NP1S8B3hW8djwjCbC0xnvDijJgRnCw27
         +3Gg==
X-Forwarded-Encrypted: i=1; AL+hErGsbbeB8b1Joq1UWI516RDF/Vq8qmoDvmyUA/t0vM3I4CcebKp5g7ZvKbSpA1Vq0/cskg/ny4k=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6Edarics8erwK6UkV2L5vLJY5O0Qk1N1LM2q07evrElRdj5vP
	KG29h00LpdReq/QUjjhu/MoypoQ75FgDU4Jz77Ofk3X6Jvw/C53o7R/XEdO6KIEJZtOPv6g1jsc
	7Av9TSjQ9IW0BAmKajF3eoi7Uj4iL60jddJUUthh76CttZCo9zpYl4k0gX1M=
X-Gm-Gg: AZFdTZeoX/J8pd086X+EUYshpKHgmFN+/LpqcqNU4M6U+dQANzMxApx5h7uxEc9REEh
	JRCc2aTkB6FcG6ethBPZL5gBLOduCl+xossPdIM/SpHTE3TQE1mzcI2ojrf6CO/WrKRrbT4yPRk
	LdWk9FjTLnFHUaG0kXKX8T0NgcYFFDdLGs7zMMEX3J8HR93HJqemldSbnjPMO0DSZOHByM6Hxws
	x5PblRrEANG6azRAdhDG2nckH+2BFrqd66mwq8o6XwzPAsXIKNF6WH072hcPE1wm7aorKPYFTq+
	JEqaBe7OzhdlYqKtYJs5g6sHCVchkxkc2osZvxKC3KKoH6SHXgVU78bKDZ/pkWRRfOm96WRdbDR
	/ORxbFRQFuFRHbMu7JPQ34izcwBLn+Zti3FZJh/jUZ7ebZ9B7Lvl/tkgQvJK4qVLFk+jHn9AUgl
	KmnOpwJ1AdBHu1fGc5sOFud5iD7JC1lNdqYIVpUOw113qdsrNHvya8TtiMAUihnURYzYnslKK9C
	U8sKemhxpJlipTUlBE9Qr1CkA==
X-Received: by 2002:a05:622a:17c9:b0:560:3a6c:a97e with SMTP id d75a77b69052e-5603de2680bmr74341051cf.65.1797456980006;
        Wed, 16 Dec 2026 13:36:20 -0800 (PST)
X-Received: by 2002:a05:622a:17c9:b0:560:3a6c:a97e with SMTP id d75a77b69052e-5603de2680bmr74340461cf.65.1797456979308;
        Wed, 16 Dec 2026 13:36:19 -0800 (PST)
Received: from shalem.dynamic.ziggo.nl (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90dcbsm112346766b.28.2026.12.16.13.36.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:36:17 -0800 (PST)
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>,
        linux-media@vger.kernel.org, stable@vger.kernel.org,
        Babis Danias <b.danias@tutamail.com>,
        Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
        Charles Drolet <linux@cdrolet.dev>
Subject: [PATCH 3/5] media: ov8856: Define system suspend and resume pm-ops
Date: Wed, 16 Dec 2026 22:36:09 +0100
Message-ID: <20261216213611.417299-4-johannes.goede@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216213611.417299-1-johannes.goede@oss.qualcomm.com>
References: <20261216213611.417299-1-johannes.goede@oss.qualcomm.com>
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
X-Proofpoint-GUID: xd1r03aFU_AHBRF6YzInyQHqIHF-coYT
X-Authority-Analysis: v=2.4 cv=LKPz05W9 c=1 sm=1 tr=0 ts=6b230454 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8 a=opkI-JdcAAAA:8 a=P1BnusSwAAAA:8
 a=EUspDBNiAAAA:8 a=TsTdLnWl6O-lNTUWB2gA:9 a=kacYvNCVWA4VmyqE58fU:22
 a=Ww8VKtPN2Pdc02dhIGwG:22 a=D0XLA9XvdZm18NrgonBM:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NiBTYWx0ZWRfXxFYKbDppPPd1
 RzA7Cfi+qtWIZ3cPt2PImAZkhAZ5ptHNkgsfJPnDjpUaz3iLGrf+lyXA6LXyzQ41LASsdlc1ABI
 DRXhMYNLufSQVqIlAEy0wPf6wZWjzXM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NiBTYWx0ZWRfX3F+JLSacoFnr
 KpulMHfYiaQu9C0/+7mQOsVWbZQkG8q1fUs5OiqTG2iIMtmN0JbC/HCjOkN2WjNd1sNZrqtsb/k
 KPtrXWVivu5cHAH8gQ5txYETVHlhCitWO0adH5QGzw1q6ItlUeVElsdQ2ut06Mb5Awun3C7jotx
 2fbqYtKn26Lxsqyi/x+f3A7rgBlKYBRfE8n9QnL7ErqYSWX9GdfS86IFoFMfUqIVNIvcTApPWGS
 zvJyDBm8nmPZQc8EfT5hDWUiCL4fa/mEGni9MEVzc7mPEXc+bxNL1iWEhchbK5bxDG10KlMfv2l
 tdQziTgGvddCVryhtMMOOJsMA+IcMpEtyIRAWxxwG4pynvWp/+3Ky052nloGkPnepe9+W2yJKS0
 /bEBI5Mzvm9sTYTuLkSD6QtZzP/WmtZfqPPBaka7/LkYN12fiEV9cSKOSfb860pCJzUkWn57F44
 SgCP/ZRS0ashAeLuhIw==
X-Proofpoint-ORIG-GUID: xd1r03aFU_AHBRF6YzInyQHqIHF-coYT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 impostorscore=0 spamscore=0
 priorityscore=1501 phishscore=0 clxscore=1011 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160086

Currently the ov8856 driver assumes that the sensor will always be runtime
suspended before a system suspend.

But the sensor is not always (left) runtime suspended during system
suspend:

a) On a x86/ACPI system with a VCM the VCM will have a runtime-pm link to
the sensor device since the ACPI power-domain which also control the VCM to
handled by the sensor. This leads to the following sequence on suspend:

1. The VCM does not have a power-domain itself, nor a prepare pm-op
so after prepare() its power.direct_complete flag is 0

2. device_suspend() calls dpm_clear_superiors_direct_complete() for the VCM
this clears power.direct_complete for the sensor

3. The sensor's ACPI-power-domain suspend() method gets called because
power.direct_complete is 0, this method runtime-resumes the sensor before
calling the non-existing system suspend handler.

4. The sensor is now left unsuspended (runtime-resumed) during the entire
system suspend duration.

b) The sensor is runtime-resumed at system-suspend because the autosuspend
timeout has not expired yet. In this case the sensor is kept powered-on
during the system suspend due to there being no system suspend handler.
This has been reproduced with a modified autosuspend timeout of 10 seconds.

Change to using DEFINE_RUNTIME_DEV_PM_OPS() so that there is a system
suspend pm-op defined and the sensor is always suspended during system
suspend. Note that in scenario a) the sensor is still briefly
runtime-resumed before being system-suspended.

Note that if autosuspend support is ever added, the sensor being idle, but
not yet auto-suspended at system-suspend time is another scenario where
the missing system suspend pm-op is a problem.

Using DEFINE_RUNTIME_DEV_PM_OPS() should be paired with using pm_ptr() when
setting driver.pm, this makes the compiler optimize out the pm_ops struct
when CONFIG_PM is not set.

Fixes: 19ae6ba57f88 ("media: i2c: ov8856: Drop system suspend and resume handlers")
Cc: stable@vger.kernel.org
Reported-by: Babis Danias <b.danias@tutamail.com>
Closes: https://lore.kernel.org/all/20261104-ov8856-pm-fixes-v1-3-1958b730ce66@tutamail.com/
Cc: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Charles Drolet <linux@cdrolet.dev>
Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
---
 drivers/media/i2c/ov8856.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/media/i2c/ov8856.c b/drivers/media/i2c/ov8856.c
index 8e5fe1af47bb..f7a36c295c83 100644
--- a/drivers/media/i2c/ov8856.c
+++ b/drivers/media/i2c/ov8856.c
@@ -2458,9 +2458,8 @@ static int ov8856_probe(struct i2c_client *client)
 	return ret;
 }
 
-static const struct dev_pm_ops ov8856_pm_ops = {
-	SET_RUNTIME_PM_OPS(ov8856_power_off, ov8856_power_on, NULL)
-};
+static DEFINE_RUNTIME_DEV_PM_OPS(ov8856_pm_ops, ov8856_power_off,
+				 ov8856_power_on, NULL);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id ov8856_acpi_ids[] = {
@@ -2480,7 +2479,7 @@ MODULE_DEVICE_TABLE(of, ov8856_of_match);
 static struct i2c_driver ov8856_i2c_driver = {
 	.driver = {
 		.name = "ov8856",
-		.pm = &ov8856_pm_ops,
+		.pm = pm_ptr(&ov8856_pm_ops),
 		.acpi_match_table = ACPI_PTR(ov8856_acpi_ids),
 		.of_match_table = ov8856_of_match,
 	},
-- 
2.56.1

