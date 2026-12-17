Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521408;
	b=CfCYuR9ij2FL/HoxYaGwDzWl36o/gL/EiZvxFGEjjwtHV5/KAiogaaVP5yaOfVhIq9MS
	 LXirSTsy4hr5ZYMtX8XU+JhJPWMyJP9vfZeUz0FU+Iey7aizgXmHJDqeldSrZC8VjWD0C
	 FPDFbLKH5nsDpPWAEyaPDSiyZ2+RoySoaL3inubBPGzo6C+S3fPqZqL5dH2s6mKXSFIOe
	 +YFJHamYdjVj7FdRzW1+zc0NsnwlCaNASOEY9yHtXcVnAP7ek4wkJWjMWOhud+L998C2S
	 0ZC2zextOyLRv/sX9zvKxFcNmZg8wIi0VY1evlyMN7gzawvrdlX1dq65dQpZHaoILdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521408;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9Gf+A3kSoXzeZAZ5v/P6N6YDenueFIau23C9LDZ0TbY=;
	b=HfSZ9rjYIQM9bUkfOLk0R0PqKXWlv0UCuN0JOc+zJSMpgqgI8Pujd67bGFf/ACkx++VI
	 pzpMO2tIT+YmjBgKuS3538dGSsgWUX1paTJAJVyGn9YgwoqE96QGoJR6XgYhwiuzlXAgU
	 6RNAVJ/a0GQfe9fX7rMOMTAwP22NjjvZClART6qft77Ui7eNXlzMTNLhliOGf9lWEWleY
	 vlm6UxZqY9ZUx6OWcZd2lGSerkL046FopQo5Q1vnSzgxn4D8LoERoNHhOsbS/ttU4CExD
	 BHQDTtTBiXePoxVgwiBxbuZGmHuO+/O0nBt9nr56OwoMXd3sPYna0WCnvKKzDfKHW/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RnSi+h22;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I3VJYNU0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4BD7606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 15:30:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4BD7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RnSi+h22;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I3VJYNU0
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFAxFU2881637
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 15:30:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9Gf+A3kSoXzeZAZ5v/P6N6YDenueFIau23C9LDZ0TbY=; b=RnSi+h22PxAA6OT7
	mkzLPFuX2kyEYdhqw6rrA4z5yCY38DFltVyjiaSbLtwgki3SAJkABJpTMvsB0mYA
	PfwzKtqcAUfeL9efAO7z+331pMXiIxVEWjboEiIbpU4br8Tgl5h9CO5+mS+tWKZd
	5+Zcmock15S20w3PnBqoBsH2JT1f8fMHejK01mBNpQpk0N09M7U87CNb8oGe+lBx
	P3AoctD+NiaJLdWv2oBF3cLWQm9T/aeVI2/KgFdVsX57CyZRFf8RfCngmY1zDsc3
	GzjLFX4YjhPkpASUYBTKOpcOGC3eyBVWDciispUX5/Makms0Nu3wyj1eeTACUrBo
	e2DBLQ==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51ckamr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 15:30:07 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9997828d6c2so154291241.2
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 07:30:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797521406; x=1798126206; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Gf+A3kSoXzeZAZ5v/P6N6YDenueFIau23C9LDZ0TbY=;
        b=I3VJYNU0KOpDAmKxOyTVqtBP/sFaPl/5QeIzjp9j7iSj2RlPrxiKevhBtBULD4IBB7
         epZG5mtNlb+kONmGUBb9WdIRYg05vTFBAhtQ/tlLi9p7rbwQ7hyp8dPD9arKY0cBdiW2
         WrjhDKu2g3I4D5U2/ZPPsHQihvMhOvZFoyM2o70OWIjbuJ0VFMcH3MPXqCCOAucArT1n
         2iSbMfs8Ik0Ub4T6hiyKjGu59rJaWkJ9fenwl7jLw/FgSo0M7Tgay9AWaclzUtiyvgQB
         dct/1IPocNvLXEWy9DpiNbtS4WCvTGINcR6nH93ANEbrnqNzyjNeD5griU8fWlch79XD
         HwLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797521406; x=1798126206;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Gf+A3kSoXzeZAZ5v/P6N6YDenueFIau23C9LDZ0TbY=;
        b=BwD9pKkMqEuSOGtJgC6fifBCBg1UNem9jQWJnd2CrplYlhAscg1m1Tia8BktSlAoTw
         si3F79XgguF1fcR5JE3YiG7bHppZosDUwFeI6A0Rnbc3PB5wmbWhQlv8nkBTLsRGt1sI
         CJzOJV+BHHa3YvHVVGqFl0TOm+1hb92AuOo5qe998uOMzY7pp2x0b1WAokyedyKG8dfX
         vDmpTNpBhUHcjqGhL4g/pZnuqFqITwTGyfN2xisnYxcXWeS6MmO76kAbc9X9i8KlrOF6
         YLharI0PTw+6guKNlIi0vC00vB5htq9XIrZuYhDuG8W+GAj2lIewZQ4WutK702Q9S7nD
         E9bQ==
X-Forwarded-Encrypted: i=1; AL+hErHGW9P05W2wtOINHjoQizv3ssvndwZ3V1n2SrNSWdn72hQ9pnUFRUn+9miYkvW2mxABH1EWp/A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkLDqS4KLIz8PqKj/LD3x52I26PvOXFMksPOx/5yhyuK2NIx5T
	+UnLeu5GqSOEiZkJ1va5eB+w7wkaQyW9x0/RlQia8BMM/j1+cD0dYgdroyUVeHbXk68r8oYmxso
	JKmnJhA9gv4lmbDe3m03jkR+vxJVC7+VI4F6FNxDfWm5eIjmnOkWxI8NVt88=
X-Gm-Gg: AZFdTZdn211U0fUtEJMOk4gSSvsCVodRAaHgxLpPy9CIIwNCb1fbAMRlvHd564zYwZL
	SjOow5s4m6it9TZ4F1BTW46apWIEkF3r0Y2j8tKLtqeZisqOSyTfM7g+yWQR1oObl0//UzGRf9v
	MnT0UCk2tslgjT1l1V0jIxC6Jm5Ftzot2B/IWQM3pUuofE9xdml2fC6cuJ0gG95TjyWg4Ggg263
	jU6AHXS9aup0FEMHiREL/7k2NICQDaH7i0FzvRBr6q/dTUM9q+Amdr36ZC1aSra0RO2nReTDUe1
	zlOcpWM4/5mopJkzMQYTFJm/+92WVWE6M99hgeibe2Tc2ncaDFsZ/X4GVJzWIY0YC0JF1c9wWuY
	bTd+NS/hPfIFCALd5zHBua1IkVqJus2EFmhROLBItBZ+jPot9oS+m7cr28wBfZav5djuEuTJKGU
	HVzIU3rUtYDSpVnJsj3VwoimDgNF7mL1rQJq2icvZ5WTR0S1aodwSZzcTCLBAkhoVbm1KZ14Kdp
	w==
X-Received: by 2002:a05:6102:a1cf:20b0:7dd:76d0:3a9b with SMTP id ada2fe7eead31-7dd76d045d4mr382422137.29.1797521405962;
        Thu, 17 Dec 2026 07:30:05 -0800 (PST)
X-Received: by 2002:a05:6102:a1cf:20b0:7dd:76d0:3a9b with SMTP id ada2fe7eead31-7dd76d045d4mr382355137.29.1797521405396;
        Thu, 17 Dec 2026 07:30:05 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfe1070sm263171105e9.15.2026.12.17.07.30.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:30:04 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 16:29:58 +0100
Subject: [PATCH v2 2/2] misc: fastrpc: pin the module while a device file
 is open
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
Message-Id: <20261217-fastrpc-uaf-v2-2-e2a0130694cb@oss.qualcomm.com>
References: <20261217-fastrpc-uaf-v2-0-e2a0130694cb@oss.qualcomm.com>
In-Reply-To: <20261217-fastrpc-uaf-v2-0-e2a0130694cb@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Kumari Pallavi <kumari.pallavi@oss.qualcomm.com>,
        Thierry Escande <thierry.escande@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        stable@vger.kernel.org
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1091;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=U8v3M56dQDOr5fbYcU7/JVUxSCaECCsaEwvasNyyvEw=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrI//3dAfQ85pYyfaEzR6nCZPodFK7GjgNcaz3L
 IRUhZilGIWJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayP/9wAKCRAFnS7L/zaE
 w+vTEACv6iuFEWBRw9oVdM2xuwPZ8G3F5XGKaFTYL2gB7I3iCz3959GrKBocTGctxXOOx8pDl42
 sJvqF8diVeLTx+PyuQ7G8he8TdP+fba4QKa02d2Vs7DskFyvPUO82RNvYgYzfnNTqfyo5K6Hg4k
 ro3HfIoruRl5qYhOdqn4il8hch8BLYcnG2RGk9XU9digtLsZHF8ilXDZpGWKvmBZnFctKYgbxqw
 IFkEugrFCsgOyb4/CzkNgTmviecdEldcpcc2+SkOnR4cqtGHDLBpZgvtT4/IXuy/BS/eBNG4Lar
 gOr8FHO8BOBDGehpH3b2jXnDx/BGNnqjFqGNvsXl/Y2v+bXyvdIV7GCAvyAd47snTvdwts2Gc9O
 VhDnNF5T4v2hieiG4AaFUdrU+9pAb6seq4uoQuX4WqFQa1H9TUCH0kYeKlI8h/z+coikfUvEQT/
 1pkZ2UVxtnpY0kjG6W2Mire4aicaREhXJW1ZsxsU70h3+UUa+wn5dc1tn9jkLr/FyQJziArz+DA
 xsKIa7CGyNMbFhErLdKaiSO6+MGNLZK/Kfiyz4UWBUwjY84O99nS0jrpxV+rsEg/a0i3bv6yu34
 71s88FEAdYd6+oZncHE3Tir6ewc57HZASl9sfK/FEcqHCgQR1xQoF3XeIpzv8D9AkhacXyqB80l
 9yEK27i1qrRTRPA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2MSBTYWx0ZWRfX9AsOZRH08sWS
 ac+gUlmiqA0SdwqWxhlalLJaguQ4sy/EBCY6JZu2V/ic1rlSFhhBasoD8RtPE6Dfd5z7DfgrkMO
 S5vLSeJhUh/CeYDJj8OwXb29V6wn8h0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2MSBTYWx0ZWRfX3TkSbe+PcFrA
 SfmvO7cPZWFfUx8iSrAUJTp9CBsj0KPwz79r9CAS84rvmL8M0TF7gEnvmSj2jTjTIC97JhX7OTm
 EHy9jPhhXwixwxeCb2HSTp8T9gLbveD0yCZUvRr6pvcynxittBNAWnRjkxsnkxIH92v7od556Sr
 cUFQBOAGEcYoXe/oKBC+EC/7+dsAWO/RAGcMOx3IvZ9PMc3JdD3ONE39BM6f5APgusXRdrq2l3O
 JmsQbjfZbL/1btOZin9Vbu3cin5TmJPUvdExlZTSN8NaM0M0zY4UDoMN8TUe5Bajsuzmr0UqQYQ
 whoBjxDDKdpAK7mkJZ/XBRV1fDlkupIK0DV48iCGJWhCu/8e7DxeZf7cb9ar41AFo+662Uw15LH
 TeBEiG/6kTjoYUfaF+iYXIh9MPAdg2Y7Z3GigWAVf7kUdvzIVqFokneEhkFnsDcWuM/N+y3hPyV
 2GP59Zov3H4mqL688KQ==
X-Proofpoint-ORIG-GUID: KCf8M4k3haNq-4Hzq1Npm_I6pnG5erFS
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b23ffff cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=w2FnJ8ulBEEaZohKi74A:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-GUID: KCf8M4k3haNq-4Hzq1Npm_I6pnG5erFS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170061

fastrpc_fops doesn't set .owner, so misc_open() doesn't take a module
reference for an open fastrpc file. The module can then be unloaded
while a user still holds the file and its buffers, and the final close
runs fastrpc_device_release() from freed module text.

Set the owner of the file operations.

Cc: stable@vger.kernel.org
Fixes: f6f9279f2bf0 ("misc: fastrpc: Add Qualcomm fastrpc basic driver model")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index b93d441ff033a3102068490f46d9d08c0fe8a0f4..ea6adb265c75907ae204640093a1efd47b11a9d9 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -2451,6 +2451,7 @@ static long fastrpc_device_ioctl(struct file *file, unsigned int cmd,
 }
 
 static const struct file_operations fastrpc_fops = {
+	.owner = THIS_MODULE,
 	.open = fastrpc_device_open,
 	.release = fastrpc_device_release,
 	.unlocked_ioctl = fastrpc_device_ioctl,

-- 
2.47.3

