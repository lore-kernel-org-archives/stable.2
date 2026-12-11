Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984057;
	b=1amsSkNlj7omlygPZMi7OkY+IrFwGcppR4W4xd+DoAr6jVmdXFiHetRDr43IEnUK7EDX
	 4TPfflLB4uqUfjlCdS3DTnVoEC322Yd73IM6v945EYeym49mcN+Mw/Fo2WpzsD3+PUN3K
	 9Qc8pmsm3jn7NWwLNl4i2Sm29iSAJQt4pZbOKb9Hv42fov0O3XYY+vBaAjMVWeRF9pjy2
	 WJEQq4OMpMtROCSEbN1fsrRqQ3FS90l1WHoJNwsIOQKRctx1B40nDKFNrworY4l6pnlU0
	 g2mar1SxFtWT1jUwLyQ0Sn9WixH/12YafXlJJYJqtjVK8FQMDTm0rI2JZge+2MHuSOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984057;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=eyaqkWI+2usFIgLpzYy+lwVb9u85zBh7QEbcrMmnAyw=;
	b=MHlYQ5yrqQs11xGv8NPPs9rfff06MRU+3HLR+ULMrc5rFy/u7Zy5H3Bi/Uoc/igp0Zyn
	 kgOcIvH+f+pb06IVKlMVoRpCTnXCVa37UeZozSN0RzV1V+gnd6UP7+5iMlzIEbY6x2Tme
	 3tJC/DpjrifBKpP91XRML7f7x51Y7xZJJru8GcfA2synWz1y767JG34JYMrgEvW3on0pl
	 YdQ0p1p/zAzzHBUT3+o2tVh8RqOLVTVl+CZWBSJADZSXx54dLmsDXeW9hvTlEohARom0F
	 XoWWcgFZRY9LvpOq1Yn1srUEKfPLrYOsFTRRLWD+D1MQw9mYxVOAamQKmoki0iqjTEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mPEXuN4y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MEcD1Fde;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9A41606A327
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 10:14:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9A41606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mPEXuN4y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MEcD1Fde
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pVQj3513019
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 10:14:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eyaqkWI+2usFIgLpzYy+lwVb9u85zBh7QEbcrMmnAyw=; b=mPEXuN4ysV2CVMjO
	3x4A5JKQ5idTT9Pni3ziMJBCnnRvqbpFe83ymvrkJBbhMT9FOvsTV1Mgv4oeU5UV
	qak9E1TLI2aYRdR7Iz+NNr8cGc50Ix4+aZEhCHDV+md64VPS/NhsGMoY+FPqzN6k
	cCoFI7GdLCF36KCGGYXIIlZJ4m9UikAjTHRMiycCwh/4c4uuCqm8oapahzmuhuoO
	mpvZ4NJPDCN8YMu/tZhtRHPB6Ltymb4X6HNg00LOoGjTnLSqgWwzDDZXKG5Y+a7U
	HLH6JBSFJk/5N6YneqUt0V/E1k/8qcM1Ao1GgfueNELdC4e7nAAXEHVG9HhMVySP
	Num2WQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdatr6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 10:14:15 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55c950b47ffso8155191cf.2
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 02:14:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796984055; x=1797588855; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eyaqkWI+2usFIgLpzYy+lwVb9u85zBh7QEbcrMmnAyw=;
        b=MEcD1Fde+aiAPLcS6pp46INmuzXyRpyiLUVkV6njpf1DkMJ87aZG7Pq2KXeBLsUYdw
         Tui/Akla5uSOwTEI96VRFk3ay5ycipZy+ZOLRg5Oon0fYxKw8DmgC5Pgr7DGqyzn09Sj
         dBO9UfcbndSHDOMGxHk5HdZ3kbaWLWCVRRN9e8EyOoX9o71kiJm4s68voBuqdYJTzULd
         Xwrgo0qAfJwHTGbTGciQoOeDjw8/jFptR6Rg943yGu7EH4QEdM5pyNBKdXnOHISeM8/U
         Hgkb2YirjLd1NktUXoNMV4bdwI+efKUwDvNzUa2lmhfTXKOSI17F+rYYOaKH5PeSkHdR
         3vVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796984055; x=1797588855;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eyaqkWI+2usFIgLpzYy+lwVb9u85zBh7QEbcrMmnAyw=;
        b=1GOWJ6rW7BCME9rddXI+QnEGnlYm8OLJD2CHPeCFpq0qssENP5XYoTK13Vzm+AAB9r
         3EbxtDuFum1JXS9Gzl++iOYcahDxea63Hngue6EcXXFFnm0ozCK39wo7nJ93K4/kE5Ti
         sWxrqky/tsvOmzgOvJP/LJR1Besqa76r7Ccf3seilMn/C9pRS7lmxCK/sFDY/zI9QndD
         kckrcdu5hXKOEyhVF/QY3ZXh+tVYh1MvvViScz0eAT8fJxvHzR7CV+GAvFzKXGgk2Q5k
         mVeJ9Poaw7WNMIYt7BQWuNoJzKcn2IpwyEfsoAPGQM2yiMdwTlrtUTt8Pt7Xjr260MMH
         2V0A==
X-Forwarded-Encrypted: i=1; AL+hErE4S1Y5CumLQ6BDYy2knxd1MMQvfnA0srWn8aZ2Nst4CmQKvX6Oj70AuyxoyMDrLXJIYEaxYLQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/d8PeH9Izf432++TayfZsX8ggEB+zLJZYZVv+lpdTVrmx7pWvM
	61S6d6/JQUXOlq4eeocs6jmRs1TVSXsB6QfQrGwHLYulK7TkQ6RH+tu3siWXOFWndfTnp+L5Rl4
	+PeMXTtJH3NW0tXDtCpCWPmyH5iN2FUBilHIqlJ0V6Ccv4W7KLgv+vH85iMw=
X-Gm-Gg: AZFdTZdlFxeqjs6AZU5TIdHzgtiNLU1zuEIBXqdxBrXBAQMtoTc24mCqUS5F269uoDT
	mis71zPMgxkUqoAF9wRZDFtHD637w7a0pUXtDxetDewZAOKT5uEYUxOwST34HE9N05tFIOX5rc9
	TTe7o9pC4bZfee8QzKzr2WSrLhjG6ute2wFIFHXE5CiedA5spaCr16US0gnAwR6lJKOywGNDkxF
	pp1p4itrTYd3TTXhngvtMMWaxzXbtO5ZtXytdfJh9eB0d83mSgaezuzfjUiTnzhvBBn3WhCxAEI
	bYgrhzaavWR0Zg1fSno4mtuXY2QYMGDxjO1ASOvOKHcxGmU7Sf+ekSB80aGzahrbGk94WFAmULi
	teafGwyoWTRMH6deTbmSNAdI2Lr8IqB8lfvwEVOR+Y7BHoto3wxOcX468xgpoh9B2w/8Ag8navH
	McMGThuclUQWDVnBe5G9oQhSRNWDXAAY9A5bgRqmpKogfKECZfdJ1Zt7dsl+Oj/LNophtJKDi+E
	Q==
X-Received: by 2002:ac8:59ca:0:b0:55d:3743:c793 with SMTP id d75a77b69052e-55e992170d7mr35311481cf.76.1796984055087;
        Fri, 11 Dec 2026 02:14:15 -0800 (PST)
X-Received: by 2002:ac8:59ca:0:b0:55d:3743:c793 with SMTP id d75a77b69052e-55e992170d7mr35311101cf.76.1796984054459;
        Fri, 11 Dec 2026 02:14:14 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27bc1a66sm30881625e9.1.2026.12.11.02.14.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:14:13 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:14:09 +0100
Subject: [PATCH v2 1/2] gpiolib: don't let -ENOTSUPP from GPIO drivers leak
 to user-space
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
Message-Id: <20261211-gpio-get-dir-no-warn-v2-1-6da3cbf3896f@oss.qualcomm.com>
References: <20261211-gpio-get-dir-no-warn-v2-0-6da3cbf3896f@oss.qualcomm.com>
In-Reply-To: <20261211-gpio-get-dir-no-warn-v2-0-6da3cbf3896f@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        YuanZhe Liu <25031212351@stu.xidian.edu.cn>,
        Kent Gibson <warthog618@gmail.com>,
        Alexander Shiyan <shc_work@mail.ru>,
        Alexandre Courbot <acourbot@nvidia.com>,
        Andrew Jeffery <andrew@aj.id.au>,
        Russell King <rmk+kernel@armlinux.org.uk>,
        =?utf-8?q?Marek_Beh=C3=BAn?= <kabel@kernel.org>,
        Arnd Bergmann <arnd@arndb.de>,
        Jonathan Cormier <jcormier@criticallink.com>,
        Andy Shevchenko <andy.shevchenko@gmail.com>,
        Jerome Neanne <jneanne@baylibre.com>,
        William Breathitt Gray <wbg@kernel.org>,
        Michael Walle <mwalle@kernel.org>
Cc: linux-gpio@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        stable@vger.kernel.org
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3712;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=OAIUZzadqEOTKk3xzE9jABGGkD41DbHXePYd1rtOmK4=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrG8zyjIN/FIuNOOV5OOH0OIUHpz/5+5zYD0Zru
 QgCE+gckLmJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxvM8gAKCRAFnS7L/zaE
 w6JID/9PK1EOxWSqXWAotxE/fErqtPIUrs8p88k8T4tukBYVgR64QzyFIWGhRT0koM9yI+HE0lE
 X8MNpCz8iiBrFaqwVA9aIN4KXCxU8e/vTIQttqssGhSs+9+tcBBzRyU/kZLmmPY87p/BbIVHRxY
 Z5suJiRK3SAdf01iS8FhvXFbJUy1+3MSqmUZ0IO3TBhpB7ITaHP13ax4YH9duFoSNNwEwNWacN5
 ssWUZIobIJKLDT98YvcPqEzHPrZdQ5oaEsivgfpTwwlUsCilrTTzNMp/IuR6bCMLQP0rRucTM5w
 I/9AGVQQz8lEqhRv4Sk/MfZkIrACBKvAY9fY6UuASpYWQ6dqSV7BZAZhs3hcFrzyCYtXsaKTNZw
 xGGsMgzd+5nEMz0VSFRf9F7aBGKQ+LEHxT2c+yZ1kGXGh4eC16fB6pL6vaEYiShT4OgZ2VnDJqq
 TXqF9oHfitNv4vk1uTM+Z0lQJVG3wDc9ugXD+ffxradiEdXzJpFGJtTQBFirfwLAUhOdhn2MuGT
 2NhS4OCCV9LnyariReEdTTzrl/yZpTZG/iiEsMpbnjBuCGuSYb7KtzIF2cmzoZdEDtCOIQsmG3s
 WXvety+IOTJgSviv+MdPC7rN89jMyuuS4grlmrPNh770RnjCOvTBNVhSlyxjSOpF0vAVKc73eMX
 LzM458x2ElWkI4g==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: IEOg8UiPtrJeeXdAMI5SaqFxm1TyxOox
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1bccf7 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=PamJBMBCNLtxmjAbr9cA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: IEOg8UiPtrJeeXdAMI5SaqFxm1TyxOox
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MCBTYWx0ZWRfX36/rsSh6lCbD
 tQHFvKrWJiA/9wqochbGog8Q7DTMJM5hM6aoFLcEpC6UOAtCIXqjGQeY2qlRkp2qaMM1xFtQ0nh
 MkvwnsUcn6EqWENBgfKSO608Roioj6HqYL4AxyJ/SWckkKpndxEcfnZyMvIc3tRRrB6rcp0S1il
 xZVqavXKPHMhWPpMhLlfbBrzjrZ+O1AFuDcpkvPm1U/UTScS3k9xoBwp3RXRKV5SLfiF2X293ed
 3biJeyt17p4KU/CR3K/i4dDl/D9qjslmPsiQQV0iAdFZHZWoCv5ufLRfQNSGhEKQBc479D7FQUG
 SSmcFWO42n2tZlHqQL65GntU8hY35nmeZQJkqN8tFRziG9TAlauPpAKZV7PqpYWW/umJGoW60AK
 ABxxecWLa4c8gZTOZyrUt//hTxkRaWesHyGgT76X+j+YnNJxZw3h5+DlgOeCoeAo5XPKBx1qmmr
 d73rD/A8XUsRMyOcVsg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MCBTYWx0ZWRfX92RmBZTasKjg
 ygNLw6CNFi4ThqIb0pQMIY1S06W9MvDWC5N+EbGhqsfVTlQAEJslQI9RT919dLyuC0mX1RlwqRt
 XDTqqe5h4/VSsBVmISWHEdLkPlY7F7c=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110040

Several GPIO drivers return the kernel-internal -ENOTSUPP from their
direction and value callbacks. GPIO core passes it through unchanged and
it ends up being returned to user-space via the character device or
sysfs.

Convert -ENOTSUPP to -EOPNOTSUPP in the gpiochip_*() callback wrappers.

Cc: stable@vger.kernel.org
Fixes: af0a33e26c1f ("GPIO: Add driver for 74xx-ICs with MMIO access")
Fixes: 1736f75d35e4 ("gpio: aspeed: Add banks Y, Z, AA, AB and AC")
Fixes: 380639c7cc78 ("gpio: add generic single-register fixed-direction GPIO driver")
Fixes: 856ed97af5cf ("drivers: gpio: Add support for GPIOs over Moxtet bus")
Fixes: 57e30e00bd5b ("gpio: tps65219: add GPIO support for TPS65219 PMIC")
Fixes: 6219132cad6c ("gpio: pcie-idio-24: Use -ENOTSUPP consistently")
Fixes: 8d1e84ab0176 ("gpio: regmap: Use -ENOTSUPP consistently")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/gpio/gpiolib.c | 24 ++++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index fe2d67c5f8a47e8fa2c4fc4e7cb5e548480852c8..e0262281116a881b21613014b334727915321514 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -425,6 +425,15 @@ bool gpiod_is_equal(const struct gpio_desc *desc, const struct gpio_desc *other)
 }
 EXPORT_SYMBOL_GPL(gpiod_is_equal);
 
+/*
+ * -ENOTSUPP is a kernel-internal error code that must not reach user-space.
+ * Some drivers return it from their callbacks so convert it to -EOPNOTSUPP.
+ */
+static int gpiochip_sanitize_errno(int ret)
+{
+	return ret == -ENOTSUPP ? -EOPNOTSUPP : ret;
+}
+
 static int gpiochip_get_direction(struct gpio_chip *gc, unsigned int offset)
 {
 	int ret;
@@ -436,7 +445,7 @@ static int gpiochip_get_direction(struct gpio_chip *gc, unsigned int offset)
 
 	ret = gc->get_direction(gc, offset);
 	if (ret < 0)
-		return ret;
+		return gpiochip_sanitize_errno(ret);
 
 	if (ret != GPIO_LINE_DIRECTION_OUT && ret != GPIO_LINE_DIRECTION_IN)
 		ret = -EBADE;
@@ -3019,7 +3028,7 @@ static int gpiochip_direction_input(struct gpio_chip *gc, unsigned int offset)
 	if (ret > 0)
 		ret = -EBADE;
 
-	return ret;
+	return gpiochip_sanitize_errno(ret);
 }
 
 static int gpiochip_direction_output(struct gpio_chip *gc, unsigned int offset,
@@ -3036,7 +3045,7 @@ static int gpiochip_direction_output(struct gpio_chip *gc, unsigned int offset,
 	if (ret > 0)
 		ret = -EBADE;
 
-	return ret;
+	return gpiochip_sanitize_errno(ret);
 }
 
 /**
@@ -3127,7 +3136,7 @@ static int gpiochip_set(struct gpio_chip *gc, unsigned int offset, int value)
 	if (ret > 0)
 		ret = -EBADE;
 
-	return ret;
+	return gpiochip_sanitize_errno(ret);
 }
 
 static int gpiod_direction_output_raw_commit(struct gpio_desc *desc, int value)
@@ -3478,6 +3487,9 @@ static int gpiochip_get(struct gpio_chip *gc, unsigned int offset)
 
 	/* Make sure this is called after checking for gc->get(). */
 	ret = gc->get(gc, offset);
+	if (ret < 0)
+		return gpiochip_sanitize_errno(ret);
+
 	if (ret > 1) {
 		gpiochip_warn(gc,
 			"invalid return value from gc->get(): %d, consider fixing the driver\n",
@@ -3540,7 +3552,7 @@ static int gpio_chip_get_multiple(struct gpio_chip *gc,
 		ret = gc->get_multiple(gc, mask, bits);
 		if (ret > 0)
 			return -EBADE;
-		return ret;
+		return gpiochip_sanitize_errno(ret);
 	}
 
 	if (gc->get) {
@@ -3892,7 +3904,7 @@ static int gpiochip_set_multiple(struct gpio_chip *gc,
 		if (ret > 0)
 			ret = -EBADE;
 
-		return ret;
+		return gpiochip_sanitize_errno(ret);
 	}
 
 	/* set outputs if the corresponding mask bit is set */

-- 
2.47.3

