Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399832;
	b=pFzjP+rq7qFvUAPuk75hh03Kb0ejCaW97eCRRQcHCYzEsq3X8LXUaC8wrU6sXHg2hF2g
	 +4zvIpcGkojZoJKGqLh64Xpu6ZZsvckF16SCbFE7vsa+u7pqDKhNt1yStpBX7jEO9jWw2
	 W8H2z8zC+i0HKoGNc3vAK1fA9kWjVB9rRtitZYrwJo85DZrXxzGUA8d5lhgUo9wYxDOQ/
	 iLUcdwJaGt/LNCKoEHq2qMPtKQeu9K06zJRNkrvrsFigXf0HZh160i9JwhOrjci5X6gau
	 Dz6sIarq7TX1Hod6nLOWdvWN+xN+koA4Oc/Gjzvyr9+ZdGrEPNFfMv0otGIb/f3Y9Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=JxM931vWHcLwiom5oMHBsx0OJulF5y7NqFr9WEyy4ac=;
	b=Rovp/dPdxF+b7nJ39fcp/pwggvb5HpRUV46KjwSqOgPjPHEubpRd9VazrN8iqkv5Bbgh
	 LvCO9XgdoOrF1EoFYbniIkodLrgNqzorwUMMMWk5y4GwUfefwccetFhadCjfVDHmTZh9Q
	 jd74VuVSDOuHSGWV9lhFQ+U3rFZl/DJUT4PuBHAz8RHhYluGuz0uKrx6Qeu3tv6Fpz6oZ
	 3CJ6+U9TbQyzoCnEn9moqCzlZEXTo1mFjrcy6W2y9WoVQ5Q2p7quGXp5j201M2qxIEFy/
	 9mp8Vx+NrMlV690yInOPaYPJ8OLdrknrWq6l9mBVUtAgjQr88Jgj6X88QZguEssoIkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RzffVFBv;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8175E606A32C
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 15:57:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8175E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RzffVFBv
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c525b413cceso190500066b.1
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 07:57:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796399831; x=1797004631; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JxM931vWHcLwiom5oMHBsx0OJulF5y7NqFr9WEyy4ac=;
        b=RzffVFBvEokqnD92twMZUjPhtkTmKBJTN9cef58hvDz+HFXP+fHaSOF/YzlgflhMKP
         A6+RWsiTY6ctmBaL4cIuVwNVqkLnXXR/6KYXxL1/bunGEAS2nPWlqCo/WoxVRp+EkR+6
         0rWZXu3wysiPEUsAxbzfYnBXuDphL+vyG6ogNWimjAUhhvcTpIcPENm8X6P8k4rvRffT
         kVBi0f9bJeQvt+9+D434jwNzdPOcdvafHF1tUELefMMYv2SGodq+kscG3wv4TimkGeJC
         N0QvI2gne3RwYAnNAf365aVGg+tkx/XfMHTBW7GOwrTxLAYTmmPzS9AyH0X/XRoSFpBx
         Z8Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399831; x=1797004631;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JxM931vWHcLwiom5oMHBsx0OJulF5y7NqFr9WEyy4ac=;
        b=H9qd7IqC7oFbfSmdxxKsetK7aZXdCCbZwg3IQ5uLU2z3T7WA6p213RfYiHH522yzFt
         BRNkpPrpQR6pmNSLX/hkMkAOjga0XWsUzHWanDGGHzhoR+ulTQChfO7JGEkBNacD2bNw
         g9cyvnsy/HSXEfLcoLM2wUhLwoYnoUiIkZgKnZHJBXKPXD2nscXFEDYXI3tG9wwfD9ey
         AufMDLlPzRf1L1Uk+Mmr8VQ/Wg/z6A2k2zwaE8zk72FR6iolXWMFPwM0aZtliTWnwdj+
         uhmc0VSNLZdscPtWnssHJfDl4ZoaoXr5DgekE9BUfklrs+1qNL2X4ZSiVApBzY3kNS5s
         6Ksw==
X-Gm-Message-State: APuU4Z811QybTCqhenUDIupSVQ8CDJE8NpaE7U89yIFEkjhHbsM6Ommw
	hKFDl/z5IC9/M0Lu9iH6bt2Y673l0cqbMUE6xit7IOI+1H7swHp//5zVaek3Gs4w
X-Gm-Gg: AZFdTZe36cUegr8yQjqbkqAHvoXCbfQAERJPzmxL5Vfk28SS8jtbgNW/zqgX6AuvhfU
	jx01Sp9j1H0Bs9375CQPT+R3yiGDyRHxSFsDyAmyrPDt3bLg+TSW3e4AVotdEJhFYXR6edXYWvl
	8UECbKdRlz+vOq5SnP1rU08yKM92JRyfBGYKxmLZwn6Nh3lGvzH1kV8zafbWNdifurGvrr93ov6
	WFRA/hulDwO3AzwD+AngWcPpUdpeZzZeoRNT7ZfMhxTULLcAhc8B27LA0Arqc62cxA1wUPMoAGh
	uY+yflgz6hBPyFcuddy8HHXR/g/Zco8agKlzBLR8Q0/uJMvM34x/a72KasAVy9Yfjzh0ZG8SsJa
	Jfou1O0qF5eDmdBuuDAc2hxHWRabgLlrwY1X17DCNkET7nyI9S7smWtObfhj+PbM4FHlm0wmiQM
	BMJFLIThcEDI+hszuG7ZbhV/5bWmmc2Kt13We60YF47Sbo+g33GCYxOS4lbT09FGf8BLoluSBx7
	URVeDdIMqa811FafFMWDOAK/CGWXfaRmLtDy+5RPHNLIsNTEasp6TfCmv9NP1c/kIAQdT1SDhS1
	c6uqZ37AtggNYE0hUOZRdrcyIrk0uH8=
X-Received: by 2002:a17:907:1c87:b0:c31:9a1c:de76 with SMTP id a640c23a62f3a-c52624e5626mr178065066b.14.1796399830837;
        Fri, 04 Dec 2026 07:57:10 -0800 (PST)
Received: from CachyOS ([176.88.127.1])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b40075dsm135370466b.54.2026.12.04.07.57.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:57:10 -0800 (PST)
From: =?UTF-8?q?Asaf=20Nuri=20Bertizlio=C4=9Flu?= <asafbertizlioglu@gmail.com>
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org,
	patches@lists.linux.dev,
	linux@roeck-us.net,
	ricardo.neri-calderon@linux.intel.com,
	sashal@kernel.org
Subject: Re: [PATCH 6.1 0233/1059] hwmon: (coretemp) Return -ENODATA for invalid temperature readings
Date: Fri,  4 Dec 2026 18:56:52 +0300
Message-ID: <20261204155654.68274-1-asafbertizlioglu@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100650.308201234@linuxfoundation.org>
References: <20261204100650.308201234@linuxfoundation.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri, Dec 04, 2026 at 06:56:04PM +0900, Greg Kroah-Hartman wrote:
> [ sashal: adapted show_temp() to the older rdmsr_on_cpu/sensor_device_attribute code, adding a separate temp_valid field since the existing valid flag means cache populated. ]

I compared this with upstream f63aaa529cbc and with coretemp.c in
linux-6.1.y. Keeping temp_valid separate from the existing valid flag is
right, as that flag only tracks whether the cache has been filled. The
first read always reads the MSR, so the zeroed temp_valid is never
returned. show_temp() is the only reader of tdata->temp.

Reviewed-by: Asaf Nuri Bertizlioğlu <asafbertizlioglu@gmail.com>
