Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031703;
	b=GWZkJz6mNeDuQ0osSEtmYJZUPcIC1owVp/9LePfac7UphRalys1GPPkNL3Pq2o7f8Hsb
	 NbPRhzkxGaSMzPk2A065zCJfXgB2Ayv6Fe8/FNAOrWxgTp4ozYMYtUs04IYqvlzayTjoJ
	 CspSjAuV6ddPdBIAzMhp20Jrjhjwpbd+xGNZkgi68QhkjO+WSDr7mNf50l7PtFf1Sj2Mr
	 w3IMv8QMn5NUI4rUdgDhOMG3SCtAWSrxgC2aqCPK1Br8TOja3LiGMC/jyV9DJA9CSsNW/
	 0boyM9B5kAY4BdxwAg2Dty2N5g19Rd9EOyY06W2iqVSMx6cfBWs97zHpxpKaD0a1t7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=3LQPdL/qGj4GgY+LlWsSv/XYn38ePb+lIGa8hqEgGGk=;
	b=DNb4RZ23jwEi9XFCYtUSGL26tr0zg5NNeJNYlbueHHNnbYTl3slYsaVD1wGh8ypSQrOu
	 W9aP6iTn5M8rH801p8uxvROnqn0ENmTyaVmqmSqXBAQ80oR7IOmA/gSF0b/V9o+Kyi6IY
	 vannrztVkm95uP8h28fS3yKJUgSsGT426FwrjDrdwH0AIAZ4LL0Z3qN6QlmIKRpZN7n/8
	 08sPp9qeGqt2LOHEE6q9ryZu7ZfOOGjNs2ZAqTPOlvgUwAcHF7vxpHUz9p/ghPIPJdghv
	 r+8NBDLUhvgi8AKMXWBTPD+KSi0AwHd3hNQYbLGI+Qdnji8KI36KI6re26IwU8YoXww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YwKRp3qW;
	arc=none smtp.remote-ip=209.85.222.44
Received: from mail-ua1-f44.google.com (mail-ua1-f44.google.com [209.85.222.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5900606A333
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 13:15:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5900606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YwKRp3qW
Received: by mail-ua1-f44.google.com with SMTP id a1e0cc1a2514c-9828fee1b4bso496914241.3
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 05:15:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798031702; x=1798636502; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3LQPdL/qGj4GgY+LlWsSv/XYn38ePb+lIGa8hqEgGGk=;
        b=YwKRp3qWU8ixrpUQ8uWQDPm3DMXFpvsHcL1q3wGpwl7RTC4QmaNmiSlbJ4d0p7rVwl
         XArpjhxXEq+2xVwSCJNhm0Y6WYy7Xy3Jyv8KgX87i3FgfT+LPUb7Wb3xvNDvsqwNzQb7
         ySQ9n62AB5lONa9yV6ZQJ/sJzg2aLW/cXJyHa0QjsHgxuUplMhBbTbG5qgu9z/AZ9yVO
         v7idlScB6UIOyeOQCyO9f6ctlbeavX+bHAql7sSl8fSHXNHdqh1nOOlSUqyeNKzNa0Ez
         PeSob5GqWXP/Ngfmjkd/zUkpBFGLxDQnuXLhEdsVVmDXpqFkhBMN858Ha+8jUCXxY89F
         Jm4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798031702; x=1798636502;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3LQPdL/qGj4GgY+LlWsSv/XYn38ePb+lIGa8hqEgGGk=;
        b=l9LTZ+/Qx7VNqUdvjpMKe5aFHKURmbUKlCY6k9GqCG8gNXCvGBe4p3hAoT9d1AbS3V
         SFGwr86BeAb8HyAa9r0nMjYB6+pFA0MPgfS00cY+O2i5T0xnsOwlb7Gc9HOX1NNCocha
         HsI13+4CGXm3mD1wEGYy9HvkmZTDHSy2qcNKN3cELoTObDSQcS318iCF+NLimNA+r1mQ
         yrH1HXwGZYyR+Wz++aFEIvraAp5/Y5+pC9Vc07/auXUuSlJrqwZvTarUg4uFfe/Dwhlb
         YnjIQNQ7Rrswa4r35GxDrfw2jZJ47PUxNWfAojun5z/wd71J3OZu0uC/zFrPnHDPr5RR
         Fk+A==
X-Forwarded-Encrypted: i=1; AL+hErEnuICf3o8oUjd17XJGgM1UR9PyL8v3ir1s4X7iWkSyaI0XabPs9VN/4bG6NSDfxjZFwfsVNIQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjDDtZY7+En3nYs2N+XJMmbhWaQAQPwjqj3N2E2T/ovWYT8h+C
	B7q0tUY3eJr8jVRQt8zDRlRs0Jy9rYeh7nBfclaEUPhAzW3+K0AXufsZ
X-Gm-Gg: AZFdTZdNA1EWZnBuLT1v4jQO/vjFttapRrfkFtUkd3fgmlrwUVEd13XxxbmBgiOEA3Z
	9KpdQdQXE+9LRXHUuqQzHVClUKoQNfyQeZC1RNLHNDaB8FvP54Qq2Z6LnY3Jo2wQy6F0QzKwDHo
	4QqNfo3r+sihdizDq3jD4YGHkuMP/hdwy83sin0tps0N4VIXdTdSsE704Q6u0cG1582eYblGowk
	QEZREpmVCKnn0rJYGI5HOiUsi1KiERR91elqJ0ernNQbn1m7iEemqTP74DrJYHKwhNrJECx4Mqc
	40zPh/QkLUEmhmpfjDPN4PrQ0WidmGEJReRE8ff86KN+xnvEfSglyKxY/SK5FuM87d3lDft+9pW
	25xKoT+jSoXUvVfkCneq2xoua3JVwGNsalb7KgPjt+qlwVYIhM2Hgk96Muawt/DEJUhyBLh0s/O
	GyXolXzsEpSkl+63F5v+pxG5i7eQO20HQyp5IdweSfhuXM/CYFV8wzaUd8wvN5CT1dvN0EaNCc2
	OQA+78kKzm79PxzOI8ZLrYbK5W2W1sKQtKPFby0kgtJ7FX9UNOAvAbZjX3/9yJKlnvfoZq8+XqL
	wvM3n2S0zqUhxTHP8njF8LgGVwHSwQw7irxHXGM6jKy+OvNSRaniqqpddCsDppEiNnl9IJfEoRo
	xYe89Rfvq2CiCcFA1Ab4684WfhYeKjdkbSn+Vl4r0OccFHaB4ZhmbeeLjVKyVrhVm3G8jaRMntW
	7GNKYYDy0jDxsB2g==
X-Received: by 2002:a05:6122:4907:b0:5ea:91d2:32f8 with SMTP id 71dfb90a1353d-5f1f4b78b50mr1713960e0c.8.1798031701723;
        Wed, 23 Dec 2026 05:15:01 -0800 (PST)
Received: from localhost (2a01cb20411d7100bdb7ed5f58fe8dbd.ipv6.abo.wanadoo.fr. [2a01:cb20:411d:7100:bdb7:ed5f:58fe:8dbd])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d902913esm3872744e0c.10.2026.12.23.05.15.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:15:01 -0800 (PST)
From: Jerome Tollet <jerome.tollet@gmail.com>
To: Vegard Hagen <veghag@gmail.com>
Cc: linux@roeck-us.net, jdelvare@suse.com, linux-hwmon@vger.kernel.org,
 linux-kernel@vger.kernel.org, yahoo@perenite.com, brian@bmak.me,
 vegard@stonegarden.dev, stable@vger.kernel.org
Subject: Re: [PATCH v2 2/2] hwmon: (it87) Select register bank 0 on IT8613E
Date: Wed, 23 Dec 2026 09:14:09 -0400
Message-ID: <179803164996.8367.8201755523464244673.it87-v2@gmail.com>
In-Reply-To: <20261223112410.48011-2-veghag@gmail.com>
References: <20261223112410.48011-1-veghag@gmail.com>
 <20261223112410.48011-2-veghag@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 23, 2026, Vegard Hagen wrote:
> Select bank 0 before accessing the chip, and restore the previous bank
> afterwards in case the firmware depends on it.

I tested both v2 patches on the same Intel N100 system with an IT8613E,
running Linux 7.4. The chip probed successfully, and all three
temp*_type attributes remained visible and reported the same types as
before. Repeated concurrent reads of those attributes and fan2_input
all succeeded.

I used OpenAI Codex to build the module and run the checks. Patch 2
needed a context-only adjustment to apply to 7.4.

Thanks,
Jerome
