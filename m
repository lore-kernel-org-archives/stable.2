Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479376;
	b=HGTGaQ6t9vK4vH/pViCQC/K/B9HLVMyXubVfDC6JofnKtLvgxMyx8kXLXqzyguXb/pzY
	 dXqp8j05t6L6G/x4BuXsoOYDVrsy/ymTKo8Pht3JYNoYIhzAPos92Mb/VE0lfvEnS3D70
	 PvB9Uo8ZWw4RLmKVsaFpf6Vidzcv/tZZ+yi+tM69kz9qL/ImNRCvvYoybRGMkHihXf5EM
	 zW7neQ40GVQkwaAXB9CQwid7NkWax6uEZXNyCGLfLFjBg0gPyvWk/UWSN3bIaq62DgDgS
	 gLBBkck5i7agDCH3vd2XiKKRH8vKmrae3r1K53AyceM0EheC7x09QuuWT6d5FTW410A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+dp//KWh1BuAQS1UGuSMpEoH8k2TzbNCJ+D+3ieMtpI=;
	b=g75XCyiOlQf75rfdroZ38Xh7M08QlwWpT8+6UAjAyKZVoE/4sGV5/tf15BeKCZVPo/sX
	 3PNRg1Z2LpWIlCDRTSXWzcxJzkfn1cLcbv9jTKj5HXuYbLIeI1ZdqqEfRNUTJWV1xDQd9
	 GMwHeB0dNV6G7uMTm4QrRtS4nvBT5uyeRbg1C9efZOMrww4EenT1mzfap9NtURtzjMP3q
	 L0HYJ4JnzwWxYfvYdPTGPmmiJSrRMhOq8PSbemPx7J4jzBS3P2lJhVYTfjetuRTUq8dFe
	 fCxU/aepxAMiCN5/sPHZZ/hhrgz3K8XT7IpUc3Faddu97lYBmEL6JL3rXqHn8/V+G6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tZ6Vv8HF;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE005606A321
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 03:49:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE005606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tZ6Vv8HF
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38a3a7cb097so437283eec.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 19:49:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797479375; x=1798084175; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+dp//KWh1BuAQS1UGuSMpEoH8k2TzbNCJ+D+3ieMtpI=;
        b=tZ6Vv8HFKjjnHqlam0f+kBFN0CyB3JuxjT1zQMCM4Yy8IQXQZwmXzLTiWLWhvOJwHS
         LLZgPhneKdMYFVjaFQcytEwqZCE/EHPzKRtCW0gdSPBlZZu2QRmFc0eDQDBSAvcaCqm8
         m8FYt7QykeDEoLWK3Qr3DGG8jo38z5204ZMOmMc/MfvkUhL4jKokpXQF11r04HTDEUkY
         ucPQCTRA7mjqvspsZMv9YOnoruvdtcx+kCR+Q+2UDUOLHzvpps/DXGN60HEACP/tOEYh
         VTO2Q3gp3pj+Xb0jv9pq1pGJa4/9ksXh3OAGyeaUmrFCSAqKv7j/mMY4rNfzZVz/fLo/
         C1lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479375; x=1798084175;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+dp//KWh1BuAQS1UGuSMpEoH8k2TzbNCJ+D+3ieMtpI=;
        b=oAWOZLRODoOYeR1f1dsTlreMekq+AUzMn5jfEtVkBJLmGuV/mduf5FaVtRSaljeEyn
         bd16ArKTXivEHkc93tk/gtNDRRgSP9PGnZCQNpbKATm5QpAx+RPfpCwHf2R+xgfl17l8
         cZP8gUlU2uqvTmGM1Qc0bX35veWGMWwGSMPeFwmnKZ3vl7W74r1gKHxjsfBXVyK0mUVl
         GIMIlmGG3RcFSdKdAiDHRCLEqVl3g6vYuWwxVVe3o4DRLDmYd/YZPuDVUYy0f8owDOKl
         QMsg8P8zIs7DAoym7b4UT+NV9tY3tlMYrCwLFKnIkyyPRzLYosPvkdhWhKVs98uJKuX2
         eEBw==
X-Gm-Message-State: AB4q+uG02IuZefut1JYyve84Hziq1/kHgtrGYrGZVUXO0uv0ka4Ip64S
	GlGgWxwLHgjPnhHt02/jD/vxM2iW21fULERJfHZyc3CVlCH1c+4rarun
X-Gm-Gg: AZFdTZeYydrS+g+WWHj6gxDCHYJS67RSQuTaGtF2YcjxP/+cgzgpG3DEhRju8JU9DEy
	1DeJkviF0rOfW8PGxgAcFElmOyObYSa6/Jku1MnVD/xXlk5CO01J4k6ZOwGri/NaxhVGPm7H2M6
	k+P/qI6mCUta+xYypJUkGgBq25d/GlUfFFzwSwiVGRox0teC1Am9+2WpOOR/oKiNkOhPPH8r0XF
	w2IVU9vDFMjgFpT22HYQ4sGfMp7C+ytlBnvGTIseP1y0Zrec8QKeABy6vwGMWpO0DxMihAIUovP
	OtU8aJM1tR/0q5ug+4snS3T9RHBnPhm+bjmvRYktGTGrvEsFaCGO/C0ookh1prF3SMLHybVFpNZ
	ICdI2/kGu3TZ1R+rGFDSfQ+ce/xL+KNY8bJ4CMalS4OFTqklKnvBQ6ZLznvT/0saytP5DQG2EYb
	jJbXka5kVMbE8X8mp+mW/ONLXtTsK5HItKNDtalqGVeTgq+xAUXemreF0tRglSaOn64ZuTan0ED
	LlqNcMJA9s5g5ZdmXQES8RZd/xo/CVMCpMzaj8bzIN/47JfIl9a8b6ZlMVDS5/WAE3GhNX8vC+V
	aSj0nW4ACRXkOgFNU8+eQMbbAeImRNB3DK2fgDNZn7FG224H4u5I9KydAmlvxvQLv50dVhNNG9h
	/TGXtJmop2ZTAKacKeQiA198gjcQk4zs3sEtqYXuxBQ==
X-Received: by 2002:a05:7300:730a:b0:37b:e01b:9f15 with SMTP id 5a478bee46e88-38a7268e4b7mr561560eec.24.1797479374279;
        Wed, 16 Dec 2026 19:49:34 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm9875810eec.18.2026.12.16.19.49.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:49:33 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org,
	patches@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	torvalds@linux-foundation.org,
	akpm@linux-foundation.org,
	linux@roeck-us.net,
	shuah@kernel.org,
	patches@kernelci.org,
	lkft-triage@lists.linaro.org,
	pavel@nabladev.com,
	jonathanh@nvidia.com,
	f.fainelli@gmail.com,
	sudipm.mukherjee@gmail.com,
	rwarsow@gmx.de,
	conor@kernel.org,
	hargar@microsoft.com,
	broonie@kernel.org,
	achill@achill.org,
	sr@sladewatkins.com
Subject: Re: [PATCH 7.3 0000/1124] 7.3.10-rc1 review
Date: Thu, 17 Dec 2026 03:49:12 +0000
Message-ID: <20261217034914.2230703-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

On Wed, Dec 16, 2026 at 03:35:41PM +0100, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.10 release.

Built and booted on a Raspberry Pi 5 (arm64, 16K pages): the Raspberry
Pi rpi-7.3.y tree at 7.3.9 with patch-7.3.10-rc1 on top (three hunks
resolved by hand against the Pi tree's own changes, in ahci.c, gpiolib.c
and mmc/core/sd.c). No new warnings in the build, nothing in dmesg.

On this bench:
- cdc-acm: the CH347F MISSING_CAP_BRK quirk works from the stock module
  (BREAK on all four ports of two CH347Fs, a CH583 taken out of its
  application by it, no probe error on the vendor interface).
- Bluetooth: our hardware test of the advertising-set fixes on a
  single-set controller passes 5 of 5; mgmt-tester 507 of 518, with
  /sys/module/bluetooth/refcnt flat across the run (the sk reference
  fix); the failures are in Read Ext Controller Info and LL Privacy,
  where this mgmt-tester (BlueZ master) also fails cases on 7.4-rc2.

Tested-by: Weihong Guan <weihong.guan@gmail.com>
