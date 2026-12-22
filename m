Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797948128;
	b=MFhSJ/HoFr19yLBUgz1INOshEs47JzBK/nVmLX/4ZqIzNLhyxoKjsceycYvgKs7OJaoU
	 KJ7kP4TMYVUGZYX4Zx2BT/oVpod77QC7SXOAICqV11Kn/VBKA0zLklZ8tRqVxf2w74H96
	 m5Avat/4sRxTSnvDMmQaAMI8y5wptH+uEY7lwnFiXnK1Q7q6hXWnH+Q1nfG2PW/gFnR2v
	 HxfRtwdGv37h9IQXodkgoRu1lR8NYYk9fMmoe8gWGQ15n3Dahrxm9vUnP/Cd3VdG7btMn
	 euQmyW+EGJjDT36BQIgo5smjihlma9TanVn+A6C/c4LKXW35ednwvCOl7mjittA/JDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797948128;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=XmdS6mddDDr8IdaHFQCW+3QkpDxPDBxL2Lc8GYQUOT4=;
	b=ayfqTl/yayqkh7j38R8L7u93sON5O/CwqqBXnbD9Y9MS8WaqY2jERAjZ+4xPPmhgRLdX
	 jbQLlCIdHlIgZfQKq+xsfuE3uxO/5EPEohxQIQZFI+pXWhPjuwdOdveiQ6n3qvSn7Pbk0
	 0ChWrq9ZC64tdkcfyH6Igl3qLXRBMBojkp7GiggHgAZ2D/+VV4GA0aROQZaxfsEeMj7q6
	 zkn/v/Pxqp3OZCuYgq2/l7gY1Tz76L8hw1HV3HPXu8dLuzXYJhJZuJv4kcQABzxilZoxv
	 ZAxWum5xcHOmQOrRH5OnBr5b6o+Q4TKniaOVhWinjQk8Yra8L+xEB/Xe5nNNakzm0bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=wNHXOa6H;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF28B606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 14:02:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF28B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=wNHXOa6H
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso4208895e9.3
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 06:02:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797948126; x=1798552926; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XmdS6mddDDr8IdaHFQCW+3QkpDxPDBxL2Lc8GYQUOT4=;
        b=wNHXOa6He/5OiYnJp6KZePqV3B3Rcs3s1MyK8TaDLXcFogO0fKi9101TKmm7D71mTI
         Mp0AhUwsh37TjbRJC5QlwiGZaQDfiQSdOIBo2ixWlEhEApqNbREE2hYwm2YIgNz8J5h8
         UagEaOllbT3Y1W2dmZ4Orai0+N9uPfvYFwQk2NHB7Xbq8lyi9BvbhIEGUJxn34B7D7xw
         4OgVxlrw2xeFGvloLVcKrf5MgPcBCgTAHX3ksWSLd2uPxAaO3Slqh7Ue5Fjdroaw4ra3
         zdCRQ4C/2/MKtetNJ4vwp9veomJzfskLUY2auZZ2Q3DLoqSMGIZ3Tp/KhqSw1iH+Z7DH
         /HLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797948126; x=1798552926;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XmdS6mddDDr8IdaHFQCW+3QkpDxPDBxL2Lc8GYQUOT4=;
        b=uAojCdOKPbxKXrHFNMNIoiRGjDqsqngLkF2Qdui6kbg+OP5SWeg8U40iO71tILT9FB
         hv1rfbH3pj+jWZKWK/8AgiPZt9qWFmVjj/5pRljahLSNarKVck6dGSPdGREafW/vz/ir
         O9pgYPKzOp+Byc8ex6F48jNJFImUSXZTjKWMER7nDsDY7TPLm+PSTKXYhNOEWZw+V3Od
         SSvAqMAEbFyjuJ0eZEoO0gR6cO3ZJIa3s5UvHeRzbAFSZQyjZaqh1tkjFipee905+hK1
         9nKC/QMB2uqaGVuhL14hcPxxK5dtOAg5jI1KNXaVGyquBRVz1oIiM6CNzWCMqd1WmG8Q
         D5sw==
X-Forwarded-Encrypted: i=1; AL+hErGDLEcIKPqa1ff+WJMo3EfRhmf9ocvu7z+J1i9/QbS5dhjKnVFgwDcxL0vKsekWo0+onOJJDZg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGeea76qgE6F0oyi3lno2/Vr2oZxSBqvXdbEvhnEKNiD5sKpRJg
	WtWiMHD7S/tdgbV8NlrHTcMt8xNiXr5BoQHIqgvaF0glflU15g+AIhA=
X-Gm-Gg: AZFdTZdnWbpK+Ce6YHzQYwvRqic5QVgiU+10W7XN5c+ZaWPmwgkFF6KwLSKuGyKlhV4
	UX2wqroSj0CmuTqasFFiF1RdXjvKKKHieNH33WxOjKICM12TEOU94lyGG2y6jzFRJjCda1leGzH
	q3cxZDDSIYnSaL52WixgPVj76D7R0YRiojfLmde3c2CG8iTM7UJuPE6mVhq0t7kWxIljTIKyluv
	H+hLksz6TwMYJhlI3iJ105Ri66X6pyITJG+shdon2I6sxdL9N4m2m8rj7WHW5wXO/KLKtXOnvD5
	9ZEU7Noxus/nYf4FVNO9i4FnA/S9auKVPE18qH3p+pMsk2ScbaYuzCJYJ1gaveGjOQTsmEhVd++
	6IhQ0s1S2L4x1KR75UIPJQDxnyRh5U1VYUcu/lQYJ8rjitAPFTFF+wjnRByCmU2XQcUX7Rug10Q
	wYWchgwePkFdnwtbB/srdvF2Ujmd5QMMDceHKDME06HnscUmvM97603Ke1ZJ1qtCg6qLh6oOgQ6
	u6D2p0/80ffgAgs+y+EMC6M39JKqSC3xo1oBxNrFHU7RTvDahv7VHl+1Hb3uMVPjXg0W2FTA+Pr
	LQasLImr/QQi2hOCf8YV0c9k+aUAkTChxC2sHYt4W4qxBLrzb7EIH5YwHFlMf3fZbcraPcij3ia
	Xn6cN6BvUMULuag5aSoGyeCX3
X-Received: by 2002:a05:600c:a00f:b0:4bd:c852:6e34 with SMTP id 5b1f17b1804b1-4bdcf8c1cf5mr45601815e9.17.1797948124385;
        Tue, 22 Dec 2026 06:02:04 -0800 (PST)
Received: from [192.168.1.3] (p5b2b4a5a.dip0.t-ipconnect.de. [91.43.74.90])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102afe0sm237470475e9.6.2026.12.22.06.02.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 06:02:04 -0800 (PST)
Message-ID: <e736ab00-81f9-4c1f-a6f8-8923658eca4d@googlemail.com>
Date: Tue, 22 Dec 2026 15:02:02 +0100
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
Subject: Re: [PATCH 7.3 000/359] 7.3.11-rc1 review
Content-Language: de-DE
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261221155105.993400613@linuxfoundation.org>
From: Peter Schneider <pschneider1968@googlemail.com>
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Am 21.12.2026 um 16:48 schrieb Greg Kroah-Hartman:
> This is the start of the stable review cycle for the 7.3.11 release.
> There are 359 patches in this series, all will be posted as a response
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
