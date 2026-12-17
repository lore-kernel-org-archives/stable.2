Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511417;
	b=fPxpUjqNn6sgkA+pvirZz/r/btXW0xvoJTooJwuGca0fSD8izBRSVsrbY2pI1AMbBFNC
	 tnA635YPGh5NqK2xmgjUCu9BKBfXFBxhqzwbyZbMW8SIFolODtAD9Ky8EW6L1XNLn1ozc
	 9gfOSlOSq/AFN+JXOP75X9WH8z7kYOQ6d9Tv6rEByMcdH43EsdMCZS5jjYNNXR48V430D
	 h7B/95MFAD5yifMQTeCYi2NTVeTUKA+H8bMuF57/ikSZDgC3cmkq5XG49cgQ3eovRArWB
	 DtVTp00Zq7ixNNNLFr3j0kEaySQqqjEW9hssRVWylk7+P/YTdbeEyRJf92ldPkut/nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ddx9PzrW+bEAEBzWbPREG87PLVFGK68iKhryMIQ3qEI=;
	b=EQpIb5foN3qSUdd+Ep4dbpwrXnl3eLBAB55SZZSAuemmA/c+Ob0MMxlvaMP7CjfmmgZm
	 fojcIQzvGhXyIYxlqoITb0ChqB+0eQLiuKoW9Fdj0y0iq01AmaqoKsXWSCMfM6hR+6ptA
	 FwW0W2cmWzJi7GAASBup01rfSDUb8GyTr7nqgRZSfHWcCfXnDNv5mfk02h2oI7sehS+F2
	 SpmmBFI8QgLa1xfLcuudEbUk423O723xQpau3MlZ9z2bDlj7faeqJgdVCESvVTf/RRSqU
	 YMT8JWWmJtbisRtNhUm95jOwuINXADOTl1iaHJrfWm69Rmmf8rw/94v7fW2jxV747Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=lywrAHEQ;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B1CE606A337
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 12:43:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B1CE606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=lywrAHEQ
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a9be758734so410422f8f.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 04:43:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797511416; x=1798116216; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ddx9PzrW+bEAEBzWbPREG87PLVFGK68iKhryMIQ3qEI=;
        b=lywrAHEQno/ZvL58udk7zMHHJk8S3QkKNWvD+R+Qg3zuvFlheadgFK+pRSaQIZMj2a
         UW8wZ23HPGIrCRRwuNckRRQNCjHwDyRZppsD1oHY3DFnBByL+b8XoqfZ8o7Qa6XUEdsn
         tSVMwqDSYh0mhoJ5rzzvtb9oOTbRdFPNXk6eISrEb9K+UyCKd8+sbyK+cQHpb5/HfTcS
         vaYJJbhKu+fmuvz5Zv8DN8Wzza44NfoW3TW6r3Z07Dx/I/WruRHLtTqszeIMMrecj3Qs
         WVoS7XhU1Yxr04zBnPrt1QJyY/x2oFuyhBvFebCCjQ5y0l3OI9UQhn1ntoijHJb4SmZd
         yIlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511416; x=1798116216;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ddx9PzrW+bEAEBzWbPREG87PLVFGK68iKhryMIQ3qEI=;
        b=FYB4C2Ayi+mFUBNu0ZgO/ua5rHSGmgC+MaJmr2o8lTxtxtQx+zel32vJPDSpQzMabP
         FerWfvOQzaMBoIU8FLgeyj+D3g2NAYRcTn6BDFRwwn1XWawgozJsf4ffgtXQaybzS9ce
         sut8a6J9i1OBbHCJ81JmErBxmmjSlugjwDfFI7PZ5KamGgnfZrlQQpsW+9MWX4VKivqo
         qdKwf3IWQcHKxph5cb3FmuuP7721lAsSvpxJRU5JtHj9uXgexm7DZguCGDZI4OfwiA4J
         yvUfKJoUIMdaPifp4N3t5RLL+s+Ezh/CzELmcDZP6Kevr6YRj+22lWialm6PR4RjhlDY
         sniQ==
X-Forwarded-Encrypted: i=1; AL+hErEZ3uKwOJ8LqCiqwDAJejja0vrp5b6y3BKUZy1isnRelFd2Rx6FSrpaCg3QbONr7tlt5N09Pdc=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9dgXpKAQ9HeBBSJTTRO/4f7ToFGMSW2NzpnKddzu44Ro5CDxL
	cCQXAr40+xRVnt21PtpgczNRSt6ASzU85srah9KzQIMoqSevcK8fuJk=
X-Gm-Gg: AZFdTZfn9+oSQhOGtLKoBWMoUtIThz2fuxA+fDBl+4R2XVUXed8w5aMKTIOX8BJocO+
	HaxX05XHdPvGN6046AN0szqNr8aP6cVkwoFGAHyf36mk4a7aafQCLjl/I7ZNfZ7+M6pOFjNsb8V
	NgpAKIh+tM959T/U60Nj4pcm6hHT+9ol01XZDQsZhzXh1/M0ZEeQT6PklzrczDTBOmHdPZYEB+4
	TPzFrkCg8h6MqM53SyYYN3+ctxtgOztTW/wCA0kmhuZei4diuzTpmjLap8U8PXuN0uIxMvRhh9J
	H7UULfHWb2zG8rY6ICXScNEBZ1nuT3hMvjbZ+IbE7075yRId0EhIZS+IVUKAPz3pI8rJqZA6WIX
	39YlKJJ38g3D4R20SircA9fzd+J0ordHTT300ZVvx0p80Ks9gclUyo5DcsYxcOGAADboph4LN7v
	heiVi6ruCWnUCeKTTlIf96orPJoiarIlq410UEPkFlx+FWtcpa3xATGzxMGV++3gYNq/Qid+O0g
	IDyNR002o2U3dLQz4XyoO6JpTkGTGSR8Z2xW3Al9+yMCX/oD5l7Ovbtyo+nHMwNqnCX5Itwc+h3
	K0m/ccJ6bB9Q5Cddp1IjgaXckL/Jtli7JcaNW+QEguS6pPyl1RrSZbei7yQ4ROcv+ODI5QrZ5PT
	67qxUFFwZ3yCTa9fSPWDTZhdF
X-Received: by 2002:a5d:6dc1:0:b0:4ac:84c:70df with SMTP id ffacd0b85a97d-4ec1e8011bdmr2703712f8f.45.1797511415402;
        Thu, 17 Dec 2026 04:43:35 -0800 (PST)
Received: from [192.168.1.3] (p5b2b4153.dip0.t-ipconnect.de. [91.43.65.83])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89efe9sm11893605f8f.20.2026.12.17.04.43.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 04:43:35 -0800 (PST)
Message-ID: <ed3a5d48-9633-46c5-8ac6-ceeba0baa7b9@googlemail.com>
Date: Thu, 17 Dec 2026 13:43:34 +0100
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
Subject: Re: [PATCH 6.18 000/986] 6.18.69-rc1 review
Content-Language: de-DE
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261216145329.350441726@linuxfoundation.org>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 16.12.2026 um 15:37 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 6.18.69 release.
> There are 986 patches in this series, all will be posted as a response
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
