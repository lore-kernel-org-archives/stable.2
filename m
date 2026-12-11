Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011143;
	b=igPalDhwIHwmSxZcR3yxdTyoGLz1VgBgoKV68KnZ85tOe1l6vS5rKN05yuJ9p7OK7dR5
	 DnPqzd/Ecg82mHwpTg4PHY8o+7RC4dthz6jXD1jPAgdtu/f5LyCV8VOqkToHdEFZI58WG
	 7FASKNldyxZ+DdfGv1CBWJ1uygTjjWj3BC1SUdyKTdTEusxOmh2HCV8+Zv0lBquQrfI2I
	 Q5cnCCGFRYSeGFF5+hZIIzgP8qqfNSXnlyifhjjhIqxknqzUMgmp1XuXNZnFPf70QPQZU
	 n8PJpzanFrI74pT1Y51aHKJ8t9II1D/j2BHNGwNtPm65OaxEVk9w2hrmJt9p+nMJ5/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1phkJDGbr7rgyWmIRgmluPnLa6st5FvA9Li6ExjJx7E=;
	b=MeLFy85Qm6bDGAjR/RBDQXBUw1dofEa2z6D+W+nVFhWYI64ernO8e0edN/RtIPZ1+YUO
	 y2gh5pOcifsq/AcVIOeOb1RzaYXdWDWizxyiRYtS5lAwn0N8WeOwBF23fwLafmGoKC7ef
	 nVg5OkGAAToS1Vi2GSSdG2629ZQx9F2ncbKbE2L94vHfhYInqi0eswhKrPDvqk1nDNAIJ
	 jbDgZ9KR/KkMgVyt86wzybQPHdabFSjdZg/ZtSNG3rUOzuEVvN17I4wj/dU4FpvhrYmUk
	 12muEylSvgsJB3md9s+tcAJ+HZrD7+/aBRvAuFxMJDpmu+l1S2AiXVUVCPqlI26ur/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=r75XZdwD;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08CF0606A32D
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 17:45:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08CF0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=r75XZdwD
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so9446805e9.0
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 09:45:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797011141; x=1797615941; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1phkJDGbr7rgyWmIRgmluPnLa6st5FvA9Li6ExjJx7E=;
        b=r75XZdwDpnLWQ98131vvIwymtcbl4kICggfYHdFrNbD3zmtftcXdQLH974fDGTx9qM
         6N4vfRDVko6/NjQYUA38OHSVNgbD/vb7zYBLjP0FVUIfiIJacOfDylDEK4a+n+gaGE4k
         bx1EBa9nqVf9RcsVzaXMbfmvSAIsowhkKcYhtyYQWkgQotKlnpj7at0Yt245VufwLFy3
         I4u/hbuedDGTNgCEMS0SGzwNEL3iyyIj+CP6eZsCE+uGwazqq7C2vPoD8nXtsbaHXJN5
         UUpR2esAaLm/D5O8E4zgmHvM6rWPHa7lW1haRHzKqf4i8lmBAy+CKaNWJLIFZ6aahsQb
         eEFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011141; x=1797615941;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1phkJDGbr7rgyWmIRgmluPnLa6st5FvA9Li6ExjJx7E=;
        b=ZUCRhMNjOB/+16oB2nTI0JE2R6YLhbf2UCbcjWzT1cOe3o0chPMMuuNd7UbXAC+3BA
         vCOc2PfJEQUR6IcocovFvcLK1UuL5YGMVQQzLZ0CnBlFzbG9PAFo/J14lyoQXNrz1QFd
         4ZMPP+MYly/EsRbu9owjMqA23H3OAuhWG0Uu66SGneDdnbuIMIDKOZWEIOWtH3+vOzcn
         2Q+rDSg7C4ZCDjwGe0jWZiVOurAUH+TUxZxiqVgE/b1ocF4+BD4LBfc6WNnQOPJLURDj
         1F0ac6iyyOpd8yZz0Vac02MPG12PP7n3PSFjkM1qeXHO0qYOQHEO6o7zNMFL5Ei/qAIE
         mvgg==
X-Forwarded-Encrypted: i=1; AL+hErE6a3MIS6M2vkxH9W5xmu+ZAZGP/15TTj+ngBhcYmdjCT5tKeGZFr7Ih/+nsBLfqCg5uvIML5o=@vger.kernel.org
X-Gm-Message-State: APuU4Z+K0z2awjAYgmj4fqW5lWiFg2l1k5jLefpJfvcR1QepBj/2+Xg2
	7o0jydUPG1PkarNrqjDGzLLqKsV+a8frm6QOyx6Jf77fVpHPXvUdOiI=
X-Gm-Gg: AZFdTZdUL1UaY2eUSW6XmngGqvMVtHTFnpW7rgG8w8pqLPXCMznOpvNLz/Zf62mgw4d
	RULXYae+bwuKdLTiZxfpWetUzek+ce1w3ezpfaLLcqeI3v1pl/0G+y/9SCysASWo+Dpff/yy/Ku
	ugA+0zivXH2gunYb5QnTb41sBIQDmBHZxs3bp2wuy4eUOpu+uSiw8EjlHcJNba9m06ue3kxQ+t2
	GHm2yB+d/LPSiY5eqJ7hr943SyaG+WzswEV1gDbgQhiDCepmEFI0wtSzg1v5rHyIcCJz4PnKFA8
	Y4L+5lFVWbRx6Yw8rG+ZXkx9w2aAi+EcGvAXaJwhdCl/93Yu0yoAAfLF8J70dTNpguTqpGm3xkm
	DzZpciuvZX4/AEIrQca0+tUJ+KwrXUu7E0M4iwvMBNRRtlMOU4aX1Sp7agAtm2GrlhY3VK6oo0s
	5uVKdu1NXWnIH1RjpNP9loVkn6omVab/qrQsPTGkeDO5MmNO5qq20SZNP9asEY0d0kdebjtilDV
	lIO3oFiZOPDcn6NRZM9NAUNfI7hf4tPUF1ZRaNFBJkVpVDZGtFNiXY8E3bVTMaFw8Gj51fCaJJk
	r33sTQfmKyktb9zICgxBOubLblll+iXDi3mjxSQhU+mWkcXlZKHeUBxRmBMLi39ibOwORQEtKYO
	3jLlW
X-Received: by 2002:a05:600c:3b1f:b0:4a7:8fe8:130c with SMTP id 5b1f17b1804b1-4bc27a3f11emr70352365e9.28.1797011141327;
        Fri, 11 Dec 2026 09:45:41 -0800 (PST)
Received: from [192.168.1.3] (p5b2b42d7.dip0.t-ipconnect.de. [91.43.66.215])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a0e290sm49055845e9.0.2026.12.11.09.45.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 09:45:41 -0800 (PST)
Message-ID: <77824114-bc0e-4116-9eb3-87e97ab45c4e@googlemail.com>
Date: Fri, 11 Dec 2026 18:45:40 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [PATCH 6.1 000/436] 6.1.195-rc2 review
Content-Language: de-DE
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261211105151.464985274@linuxfoundation.org>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261211105151.464985274@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 11.12.2026 um 12:05 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 6.1.195 release.
> There are 436 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

Builds, boots and works on my 2-socket Ivy Bridge Xeon E5-2697v2 server. No dmesg oddities or regressions found.

Tested-by: Peter Schneider <pschneider1968@googlemail.com>


Beste Grüße,
Peter Schneider

-- 
Climb the mountain not to plant your flag, but to embrace the challenge,
enjoy the air and behold the view. Climb it so you can see the world,
not so the world can see you.                    -- David McCullough Jr.

OpenPGP:  0xA3828BD796CCE11A8CADE8866E3A92C92C3FF244
Download: https://www.peters-netzplatz.de/download/pschneider1968_pub.asc
https://keys.mailvelope.com/pks/lookup?op=get&search=pschneider1968@googlemail.com
https://keys.mailvelope.com/pks/lookup?op=get&search=pschneider1968@gmail.com
