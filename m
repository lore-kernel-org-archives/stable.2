Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385546;
	b=zocVxRZhnKiBfTIf7IjQY7FtuxNB7d99MlfePC8m5fHmbt1AviGP+Gibh/4JyIct1eLb
	 WC00ws5zamiNlFHrgBZ0I5gp0eV/nMnawRbbKvVeyzT8TvJe2xQIQFWY+o7Tm1OzMBbIy
	 g3cx0M031HI4HFQ6aVYxCeRyseufPUDQ2b+uErjzH+/uwXgZwCaB2vpxzRwcKv886Y1Y+
	 Ro4l5HJzjIbtQtXecOfM7/ah62Nar5tV33zJLEizVJLIEGsw/ZyosFZJGhyF/C8Af7c+d
	 FIhGToQi/h0ANLOqXsv8ExJTh8RRjCWvfsxO9/+y4QjBTwGq3UdqgnkQPAFc+82tQJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=0WlLeR0XuO9diTHBvpXUYBYAdWxai5gAGQPW0AOBXp0=;
	b=ETZ8MzA3pVn8hMlkrvZE+gQ4AZQODGt9brSLgg2JM/YGe9F0htvT6hbY3RIO3tTXMz3b
	 0Yk4DwowaBS19KUB/D9QgJNeekeeq8XD/+PiK0MY7XvRJ3jtXC2n/vSve+B4a8bDfEZe/
	 K4GAbb5s/F1KRHbHdkAFXySjrrbHLceTukgUtuCPMO2fxhVhN/33ImJrDfzF+51EbFzz1
	 hAtA5W1IqLMN2LpEaxUYye5FwxD7fbLBOE4/aGZCoTNz8O03EfQsVMjBqWtHFXAea3/AO
	 qW3/UJFkdjYoSFXeRIoIgDHkTFK230j9CLe6Ma2TkyL7ht1GYYKg+7fxHThojvPjlvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=VXgXYjyZ;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48A90606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 11:59:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48A90606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=VXgXYjyZ
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386d1859e1cso850595eec.0
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 03:59:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1796385545; x=1796990345; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0WlLeR0XuO9diTHBvpXUYBYAdWxai5gAGQPW0AOBXp0=;
        b=VXgXYjyZ8Fa/zmv/qSVPMLbbk3gRv1FslgGtVh40LSMxF2dLEmZ4XN/k9pJkkz3Mlo
         ZJa46z67EkOwMtNO+ilm4WCp7pGlQHXeGtISpzLQ0dpPujdsu2LOG3U7QnRN2dAm2gyR
         vf+ZrVIq0weHY4QrVxuxXlNwq9ZL0jDLhOTwyzc29utRfPUhmvXlWupvt6RyVjuDBDF2
         Xyz0D2/dN31YwmzF1tP7xBgVVqkFD57fh00NRpuMGLs4bpeRt+p7HWHt7/2roSnuUawb
         e/i6s4yZcUilEk6Ztayi80FRR2moT04e8znSuoKMfg6J8FuQzNtB1/FJO+DJ+QSk7SBS
         rk9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796385545; x=1796990345;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0WlLeR0XuO9diTHBvpXUYBYAdWxai5gAGQPW0AOBXp0=;
        b=nMHo1AzSC/Wn+B0sR3hPuMK1uiXE+rd4Jw21Aqp8rDyiMYL+OzJ1km3LJZ/jTTpmOI
         CzV1epaJ7jzM7MHGk6Eew/H3i3CvV/ccS1jbcElAOxt1YTCa5PZNZeSCbbHCPaF9N3+8
         PBdctSZdWFSFTl/rySqvO1/Yni0/5Wh/flQuhDhkc4GGtSdCXZCRmkjnWKkDYQk3hkM3
         6TWl2RoHpGoVpiWTBlFJddt2rtHEAiwTHVqAr4eXp4UVq+Ynh6YZR1EhdtMBUecD5DZj
         sq7uElGZ66MLBH28IMVnnVlyHVMAfuR/ACyy5KXANa6xcedU99/n3VB/tU/jre5v6Erw
         3rsw==
X-Gm-Message-State: APuU4Z96ht9D8+eHQ7bcYBXnRV2wf0RHhGe6BfjAtYQ4ySL8rZGGZB6G
	kXS4LH9/SPhcLmYEvaU2kdxHFTXvr6GmxXViwyDAxwo52rY/xFp9t01GenklZFdMAESDo94dXA1
	wV8qG
X-Gm-Gg: AZFdTZd4YAt+m6zvF0MEZwHh77JYoBn4l6tqQzao7fObGzqejwB11Wn4hEnxm7FixJf
	rXqOhYCgnxonJhn5rpPSfPMWYqYpynqkRoGZLQQ6CkS9PiQzj0U5sfLJ93HZ3XyhLgFWR/MBrPM
	8hN3RMbgzKlAQrVuKQ4ES+jh64U97L8bjNXbEbKpOH0p5IM3VEWh7B3FPLmw0wLE9RQerfRh6aZ
	jssa3Tku25vryYAdX1mvnOy5Udhxf5abCxyMqzkutdboftw6D7sZDxG/dr2ypjzpPjwBuLb5sO7
	COERBJykWN7SfpdR/eZnszC/sywdpbKmOeF1HMHyY7JMexexu7eGs3VNGnxwWi2SjJtBoLv45GG
	fp04a1EVkNjHx+JcFDUcghXhOluCR+hioh37iJ0O3JhV9p/J+nFLnJ2+dpw4GVR6Z7r7D77sng0
	rxxmuvNyV9ihAqQyQc8q9pAUrC5/kSwUHSFWwbPBvMhB1rOLojAv7eEEiD5+jc8bEAyLb/H4qmX
	LpxPmnbzzGTXtwaG2IA870yj5DME6ZWCUOCy3NM1yKw17qoJfFX5BrmOvbnbrY8mujuDOs9Gijj
	6C3IJdQQcutFQ0TzZq8d3vU=
X-Received: by 2002:a05:693c:820d:b0:386:ac78:a2c4 with SMTP id 5a478bee46e88-38742d8caf6mr4968778eec.17.1796385544952;
        Fri, 04 Dec 2026 03:59:04 -0800 (PST)
Received: from 52d83ede7c60 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm8089982eec.8.2026.12.04.03.59.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:59:04 -0800 (PST)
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
Content-Transfer-Encoding: 8bit
Subject: 
 =?utf-8?b?W1JFR1JFU1NJT05dIHN0YWJsZS1yYy9saW51eC02LjYueTogKGJ1aWxkKWltcGxp?=
 =?utf-8?b?Y2l0IGRlY2xhcmF0aW9uIG9mIGZ1bmN0aW9uIOKAmGt6YWxsb2Nfb2Jq4oCZOyBk?=
 =?utf-8?b?aWQgeW91IG1lYW4g4oCYa3phbGwuLi4=?=
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: stable@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Fri, 04 Dec 2026 11:59:04 -0000
Message-ID: <179638554370.581550.8575136402922781935@kernelci.org>

Cc from: regression/stable-rc.yaml

New build issue found on stable-rc/linux-6.6.y:

---
implicit declaration of function ‘kzalloc_obj’; did you mean ‘kzalloc_node’? [-Wimplicit-function-declaration] in arch/s390/kernel/cert_store.o (arch/s390/kernel/cert_store.c) [logspec:kbuild,kbuild.compiler.error]
---

Log excerpt:
=====================================================
/tmp/kci/linux/arch/s390/kernel/cert_store.c:427:23: error: implicit declaration of function ‘kzalloc_obj’; did you mean ‘kzalloc_node’? [-Wimplicit-function-declaration]
  427 |         restriction = kzalloc_obj(*restriction);
      |                       ^~~~~~~~~~~
      |                       kzalloc_node
/tmp/kci/linux/arch/s390/kernel/cert_store.c:427:21: error: assignment to ‘struct key_restriction *’ from ‘int’ makes pointer from integer without a cast [-Wint-conversion]
  427 |         restriction = kzalloc_obj(*restriction);
      |                     ^

=====================================================

When fixing this issue, please attribute this report according to the
patch submission rules:

Reported-by: kernelci.org bot <bot@kernelci.org>

For complete logs and details about the environment used, see the issue
on the KernelCI dashboard:

- dashboard: https://d.kernelci.org/i/maestro:14e07815b82c433082190673060e64b30a6b10ca
- giturl: https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git
- commit HEAD:  b0c1855e4ea966753189f251d526cdd52d3372f9

# Builds where the incident occurred:

## defconfig on (s390):
- compiler: gcc-15
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b12a08a1849c4b872a19887

#kernelci issue maestro:14e07815b82c433082190673060e64b30a6b10ca

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
