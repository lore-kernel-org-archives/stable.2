Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512981;
	b=TKoz6UxWv+m/pW19PbURRGW6o8LlyxR+I8oh4H+C+WyUv7gb5uhu2lFxaV1L1IGADtIP
	 nNi1BG007YtFgDjMQINVpRe2+dkUP2vvp7lmfrJUz6utMIhZVRJ605ADuEErnWBGf1HHe
	 JqUpLqDhdSLrrfIUQLqTpzridySVGpw+TQEoCdumy9p1YCsMHlKKcI8kQq3Jw13MkTl5i
	 PNnEVI+Vid1HoFpWlMFkp3y15omdOKLgh7VG62PWQDEs0zPQcDzGyAGZ8PeHLgtDou/QC
	 ZtvB2XDvVAA1lvggYlUxFM8G3KH+XrHE8Dm5ihmAA/2m812qwdFcYUgfCg2uTsaEbow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=p7HyLfY99nX9dgcINRW32XtQHeOLhUazlsPVyuracs4=;
	b=W5TvaLNXJN+RTpdY9qp+5hQvbC4tawn7T9hkaCR/D+6fm+V6zprnI7sXkoRdfbnOKCfT
	 l6+sAtdQ8HIyUxXqjR02xoBx89zDYjrWz8+Qhfhx6rmxSW9dOdfdHLz3nFJuC+N1WBmpJ
	 rFi26m5TM1nn8N0ztheA4hcdWeIyEVdZkWxBsGT4d2xGbrWq3dnb9OD6LE1OZ9MdsRMFM
	 JbEso9o3jU6J613k3ZARNc7/zNQWlVdyWmYc9YJx4FLSHjXYn+/EygnPIpr4pi5BHYd7K
	 247n+ARAzPWakqGxJHpGn1K3ZKiWLL6Aygl7YStidjaFV8Ei39d0K7QR2bZeTuvK3yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=rY4of28g;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D571606A329
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 13:09:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D571606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=rY4of28g
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so577508f8f.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 05:09:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797512979; x=1798117779; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p7HyLfY99nX9dgcINRW32XtQHeOLhUazlsPVyuracs4=;
        b=rY4of28g/Cva08ip1JaKn0omjAI/tdkl/fsSbrzP4o0XVS0Gxwq69Yhy6a2LWwitir
         dVFXClrbOWXkKLeXa7zzIDVVrv7OmU38cioIrHygPAqilHztZf9XiwqnvXvV/kmNjnSD
         oRuBjOVkWfQ8VnDF6akHKsxaSvmGNNRNyJ09BbBiDBx4jrZnnBv3qZ8y1qCuLUbnrxae
         SnBKLO20rY/lOwwrvUvUGSA0tcwesg2ZLjh8hb10anVBidHv+ZxmVWoS0iI5e6JDlG1E
         ueCFxvpsSaTwAG5ASZFaTJ2xqLQiKjDD8OWNB2aRvKYo65izV7Q7udiauV5sfzTWJc3z
         elsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512979; x=1798117779;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p7HyLfY99nX9dgcINRW32XtQHeOLhUazlsPVyuracs4=;
        b=AKDVX7Sv2AqaqgBfPD89ACwcfdvZWWgiumRUfcNTYc+pS76APYh6eC7ucE2H1QgGpZ
         446hcQeJ+yWYx0LRZOo3ZSLhAsoMreByF0K6/habLmOIUILPkrunGdl1zNxNuH5WeWwR
         WwY4ZJwojUI9ug8594jhkcGf+4tavmVgZsuO3MNSjNqkObD4Db2l2XwPTvrzcRDTNt0w
         p2CETbRo0xTY949D1tQoqOJ7v1eZm+P73T+i9/SOMbaSfqvWPyvyP5+xTlNbY9059WWP
         g8ehgVg2Xqr5xD52ep8eJWeWRgNiz0tvo9qo6Upsh3vCaV3zgx8DwKMq779xtxx9Q1Wq
         KD4g==
X-Forwarded-Encrypted: i=1; AL+hErEfNlpAtA60G1hJRjnyzz4QCDkATuA905Uiy4+ADV0Ez/JRdEIaxRLbZvOhZCrbr+fc4Ih32wM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgwK+K5cobW+sHbk2o7UeIC5bf9zVmurBnGDq7jIm84G9bTunb
	dCrhGwyl0UuL6U1tecKNxWUt2dZijEfehaX208XinX2cfIRHtr1Nwug=
X-Gm-Gg: AZFdTZdVpOSitET/iHA31g5ywc3bWAlZ6/8x86LCiq8d37kh7cKKOA5xnETaoPbHtp0
	cyMDEQ/VGwW5VLBKDtK2qqBmJNIiVgjqUBPzp97gdqlhU8wMUxqhmxj6xQt2mR3XlTMd3Ou97wk
	w2wqFPThmG8Xt46kR48A9kSkr2G5kUFYjOeiZ1NkAF3EFr1l6gpBDjnlKd/J9VouBDeLl4lPFIy
	8tuj8MV5KKhgbwF5P268+UbCuwnbYxJhh5kK62+3j2U4tRhw1i1zwuWTh+l2qFfi9sPhnJBWBL2
	Pz1qipJQ3hmq6HtkjoXfaOKLQmq5uezLvjduUkx34YpjPfD0s7YgrpXCn7WtIGw9LpjReP8H7po
	VoJ9LABoio6NQ2Y54w2J3yqYu3RUrf8oPzsfY5FVx43By8rF2KIFi4h1kVFUmJEp9dcsmBnzufK
	Q5RhJgETTtCkACCNha4TvtlWuQDxPTKMPhk3Q+aNmALYp5il7W7WJXNCNuyZaCA2lFIRLrVGoCe
	9vZH2jhNTg37eQM8McCWDXlO9ssQ0sC3reh9+cxXfHU+KAcWG5Ym6X3OmTS8hEqYgeq5dfLyiO/
	+iWge4ewlzI2BfbCjMy0G0RYD7/K+QXCbC89cnThnbD/wATXgk8V+pNvWgIsaRa31wxGZrApOpu
	53BmxxrqEeFkU6aWDVAPKWen7
X-Received: by 2002:a05:6000:5c1:b0:4ec:6816:7c78 with SMTP id ffacd0b85a97d-4ec68167d53mr2110944f8f.26.1797512979328;
        Thu, 17 Dec 2026 05:09:39 -0800 (PST)
Received: from [192.168.1.3] (p5b2b4153.dip0.t-ipconnect.de. [91.43.65.83])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ebb679bb54sm6105481f8f.49.2026.12.17.05.09.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:09:39 -0800 (PST)
Message-ID: <c5f38f06-a2b2-49ba-bbd4-0756b2691031@googlemail.com>
Date: Thu, 17 Dec 2026 14:09:38 +0100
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
Subject: Re: [PATCH 7.3 0000/1124] 7.3.10-rc1 review
Content-Language: de-DE
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261216145342.712504757@linuxfoundation.org>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 16.12.2026 um 15:35 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 7.3.10 release.
> There are 1124 patches in this series, all will be posted as a response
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
