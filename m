Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436746;
	b=d3azfUPTL6Xz9K1YLhl/NVCmrbjEbau87crJuUpkNoRJGOIJBYzVkJkrXJZDnMUE0U78
	 LXXmZKQgJ6lobxGEMZ26a1Fq3CqpnK7H7DHhw79ZPbDmWhNCvM5kacl3Z9COPP0A1sZI9
	 ddoYpSWwi+mOSxfBJX18ZdspuRNVFGID0Zvf6zqkBPfwnrq67qhXZaVH21OfVNGGgeUC8
	 UR7cjvLq8gb0hc9xS3FmkiM5IZqiDTVEY97IB9n8CPqFR9I+YMA+QG1me13OuHUKWbdR+
	 D6Ph+BSjo7/JI0XbI5W+mbQSV8twflB9ZVnk18CcpPlRLlUGQPXo73fyT77aVtaBG3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=AMylSktDCGHPkKiwCOP8xs7HwS8sWF61YvRtuP7ejIU=;
	b=hTpWNGw2C7+o2SQOztxW35IuZ6CtT8X4h9PMSA55Azu/vmselKqzrUIpglSu+mYXLIIy
	 aZ1agOwj5xzWFoqzqXgn89976fhguG+HJWdDXcTHh60GjY9QWxhJZjXjpDzSJIinNum/I
	 zU6f10oqv3vlSoKauof1GqREzc4dczaqIAuT+gG1tTulDvc8OVUbi/kz8ayOZ7+7z+UHI
	 k2mUeQxseZwY3M42YVFKVeq0p9CaxBMFOrWdWSbANaqo4Qs3oHAzgLEFRB7U3C0N5upwD
	 xYmB117hFdlu43a4lEPUzKvVz5uX4uekhs9Ftp47+Q7CAf/JsCQoTnlt+n3Z73NLS0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=LeFzvf49;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B07A8606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 15:59:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B07A8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=LeFzvf49
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a456f1491so5835880eec.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 07:59:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1797436745; x=1798041545; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AMylSktDCGHPkKiwCOP8xs7HwS8sWF61YvRtuP7ejIU=;
        b=LeFzvf490nI3eITTnFmlI1/S7nXZAgKocUI7tYJk5dQHmbrKYzM1Q4Uwzc7e1bBgfz
         ZOPTteejZ1LUDcnbKE3PyTTYO83nc5Eb493drP7brxvvO9e8QpDh+GNAump5cRmoJiJB
         k7GG/IaD6p+gLQaziWf2WXQS2BdMmLNB9Z5sAvpSHLtPq6qmrqu/4/fMEE0CSy4i3Q2m
         GxP7bsMMW2xEX0rGNdcE5GmxsojBNpXxeF8L8wmywS0eP+h5mTgHlIhLovv4965muOtZ
         mvmpoll0GUkY9ju0OyFUEehApPXqUkXIifgyzROUARFSpEt4usyYqRGQ565++jpsdA6i
         89IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436745; x=1798041545;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AMylSktDCGHPkKiwCOP8xs7HwS8sWF61YvRtuP7ejIU=;
        b=Folu+o85gJCwCrRdKnf5B+aOhRVw1w+r+AlYnJprJrfbN99Mdip+ldvw0635hBo7s+
         Xfbr1RjjPe2J2sgRl0X4djYSkg4Gh1l7mwzIWyQypA9kDbFxpi/XsIcFSnbTIiuOQc79
         /XgtDJvArJYVodQOmjZkHB0Z1f+/zEo8CYDGefjpi8szxGIr9XQbbdfL28vCuKb6u7vr
         +Udck9VEDR3tnT+aJVOzAufXcJe7nybsY4OMFQoF5mbKDkJNfS6BaGisZmKcKGBfWE7t
         jKYwjgc78zVTfeRY5AH1WmjLL15XckT2CF+xohfbBCW9iCFiRFP0mhYbtbSdKd9o1l8m
         JDYw==
X-Gm-Message-State: AB4q+uG+LTRVyGiYhR5yb1ArXgb8Ojh6nP+G1CgUAl2AxuQ/x1WZrV/+
	/MYZXeM+zzUZu4WWg3+PzahYQrsy2tBr6B5rtqon//z+7DucmPKNOSGUKTODpD2ChqWY2xOZ1Aj
	OPSTw
X-Gm-Gg: AZFdTZczvX1YMZd8Nl9DzvcQA+kODYk3KO65STaGP05It+HB7wY+I4f9iPTZF58ojMS
	YKrHaWzTnGk64twIWGgcVtRfWpVLvu6loGZoux48+V0wfRItAsfyOijpd78DgNkqVQ32HV//U8H
	bpLQgUCcKMIv0lGwF6YjG/5ONzCrX1ZHCjRpe/svSIw0hP0Tw4ZbwjE2rXR6sA0sDLs6cfNP7PG
	JdmF3n22+VA/OCNkfgsoCkfZ9xA9OIJ8lLQ+QjpDsQ3PAL+Fxxzd2Km3s5Pqivl9EvsTYsMFNzC
	O5Fqt3buU8F0utpiJeXT+D8jgXCh8WkWFnE88elFT41Fn1Zj6tc7LUiQHDg1gNxG9zySDL1i4UI
	ndJ5HkH9i1qmJq/NxBMKj3A2U4YCgGYl9kka6bt6TqwcvqPAFkRisTBjv6uStOBOULIYoZu6kj0
	04wIksfsy7rLzBSnQqTTDtWW+2bU8Y3DORSO+DtQsKIliVtXxfN0qcW/6o1VNkEbqa1oYC4mUWL
	OQ4p6q04daBpQC2dNbpnkzsqODd5QoQF29NpRMN6hTw+/99facJmmngJXUNnIJ6gj2Nimbw67QD
	srhXq9kaIMSluydcUkifCFRQ5pTpOpyHG9W1PAruNUWd
X-Received: by 2002:a05:7300:503:b0:386:c850:1f25 with SMTP id 5a478bee46e88-38a546813eemr4621122eec.21.1797436744684;
        Wed, 16 Dec 2026 07:59:04 -0800 (PST)
Received: from 9d4d863af3b0 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841dd718sm11651941c88.14.2026.12.16.07.59.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:59:04 -0800 (PST)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: [REGRESSION] stable-rc/linux-6.6.y: (build)call to undeclared
 function
 'disable_work_sync'; ISO C99 and later ...
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: stable@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Wed, 16 Dec 2026 15:59:04 -0000
Message-ID: <179743674341.314544.12667382053975781389@kernelci.org>

Cc from: regression/stable-rc.yaml

New build issue found on stable-rc/linux-6.6.y:

---
call to undeclared function 'disable_work_sync'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration] in drivers/mmc/host/dw_mmc.o (drivers/mmc/host/dw_mmc.c) [logspec:kbuild,kbuild.compiler.error]
---

Log excerpt:
=====================================================
/tmp/kci/linux/drivers/mmc/host/dw_mmc.c:3597:2: error: call to undeclared function 'disable_work_sync'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
 3597 |         disable_work_sync(&host->bh_work);
      |         ^
/tmp/kci/linux/drivers/mmc/host/dw_mmc.c:3597:2: note: did you mean 'disable_irq_nosync'?
/tmp/kci/linux/include/linux/interrupt.h:228:13: note: 'disable_irq_nosync' declared here
  228 | extern void disable_irq_nosync(unsigned int irq);
      |             ^
/tmp/kci/linux/drivers/mmc/host/dw_mmc.c:3597:27: error: no member named 'bh_work' in 'struct dw_mci'
 3597 |         disable_work_sync(&host->bh_work);
      |                            ~~~~  ^
2 errors generated.

=====================================================

When fixing this issue, please attribute this report according to the
patch submission rules:

Reported-by: kernelci.org bot <bot@kernelci.org>

For complete logs and details about the environment used, see the issue
on the KernelCI dashboard:

- dashboard: https://d.kernelci.org/i/maestro:0fcc5fa51ef3b01ae9d3a2e1d87ff276e72f2fe5
- giturl: https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git
- commit HEAD:  f3a897cfb19716e30b35b18e02d6da552c713242

# Builds where the incident occurred:

## defconfig+allmodconfig+CONFIG_FRAME_WARN=2048 on (arm):
- compiler: clang-21
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b2298bc1849c4b872307907

## defconfig+arm64-chromebook+kselftest on (arm64):
- compiler: clang-21
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b2298c51849c4b87230790f

## multi_v7_defconfig on (arm):
- compiler: clang-21
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b2298b81849c4b872307901

#kernelci issue maestro:0fcc5fa51ef3b01ae9d3a2e1d87ff276e72f2fe5

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
