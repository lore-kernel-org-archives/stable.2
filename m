Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796432789;
	b=QbpKXJw6qiRRe6R2oDtncCcK7FvQzPG1OyfsJkh5Y3cNaFEKdp6w4YNqHiUI3px0AVKx
	 L2lUzyqREJMbx7LSU4GNSTkjR+NEminjk8h+a/1t0GIJF8st0P7lOMFqnY+8nrxcrwTyE
	 APURhU42cOIrzB6FT6RiSsWaXefEXBtAvpra67Gc7FFRGnJQEEaGN66bzhz+DAaA7EPUz
	 SjsJB4GSHr+Gs/iNu96oIkJGvG5MBU6tJg9s7LqzXwYUFGiqRwjUOsYq08Hwd5X3GDbCj
	 jgr7fNDuz/XtVFf4GZM1OoXvP7szejCIwVLiemyvpJy+WkzReSLOyzUMPwl1+tp5G6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796432789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xwt5BJig0com8/i+3wrbMgwRxRTbzcFtlA7CPiJrIOM=;
	b=R/RXN+M69uJMDY4sIStKKQlVZqeNDuGfQILCBt6iVqHVRTLq5QWOjBLztYZc7Jd6PCw7
	 CDhS6JFpB8wD54F7BZskVMrVjSbhuo9WtiE9JHe0IPEatknq9pVp0pxD1WveW5i/q66cF
	 lqfs/z6iPLgYEQ1U4IzqwqHY5o/b3Gwcb/uon6DuvF2nK2WTjIuCJzTRtnGWlzZB9hRGc
	 dEu0IvJ4KhLp92sgALCbffoLb709qA5lNsqrUR6iiju8HuAZH7ytaQ142RcKCdRRkmwag
	 KjT7UzxnMBI5B6i71W7HJJV8tBQrE+QI5y6hFpwot22yHlsnUgXCity8smd76UAwcTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=znW6XPxU;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6800606A32C
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 01:06:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6800606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=znW6XPxU
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5366ae57896so13717461cf.3
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 17:06:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796432788; x=1797037588; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xwt5BJig0com8/i+3wrbMgwRxRTbzcFtlA7CPiJrIOM=;
        b=znW6XPxUKET0VGuXcIc+gKLHZvK8SJHJpQ1u3ltgfpLgZdpAnm4Idcpt6+IchiPQ6f
         3bsB0H5TChasDamiMxIVHvOecukFBu5up3wBgkmZveYbnKzcVPQv3ZNlLG25Waj4n1JN
         yIMdQlESSjAa2ddf+PYnx1CO31d4AFaLALuoOVrROWdXRNk1wga6J829PpMvUXMdd+kq
         TFAVdSoimlIMs34DGwbtNipHM7Uh2kiEisFBILr+BtuYdouGBL0gvqBAcQZFRmu9IwcG
         gqT2jeo8MUPEE0zkEX1AWjdP51Bc/oxkPZ/HEZu+3hS8Txf0i7zmHnpACzPeEIWk7Lgq
         ZhJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796432788; x=1797037588;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xwt5BJig0com8/i+3wrbMgwRxRTbzcFtlA7CPiJrIOM=;
        b=fcX/ok8/F8IUDK/jgpFMbOh7KWvIuSfwhg938bpWXwWqi9PpEhT2czAW7MLKe7UF3x
         aMnewx51MionA6ekVhbU09ahn/+gZDJUJHtuG7N8rhN413FUe44J7cDE6CWtMw5obPeH
         968EkQlYobHud3O3dXtc9EG73LNGGuL9NUwWtbp5M1pkoeOEu36jw0y8D5i/B/kDmRZT
         NhXAhWbOkCB9EijyhZZ3gzGFO96sTp+a+GNAHQFWJXOnHI49I3GDrkjjD8HdUQy4Ls80
         mxlFdbelXM4fL9vlJHI7pIe4PH/EuwBjIX5JQM/gKh3nAOvHztqWOlAgl2XTUCWFXPAl
         EwKQ==
X-Forwarded-Encrypted: i=1; AL+hErG62rmPtYwMlLqkuLI9CTSnccIPYW2kwnc1o+fEvWodwNEmJ/hgsZim1bNpLf2GdPs2eWIv88s=@vger.kernel.org
X-Gm-Message-State: APuU4Z9bW3QT4cGnSXK0HL2kO/RNPNYsawVtQgl7GdYOGnj37txnnAI9
	PDmjiRBkW58KE426V/igEHKzcodGVc2MXB6YSoHRHzQTuog/fV0T3utNgnxmaw==
X-Gm-Gg: AZFdTZdWx0feEzDa5lEY82ejL7W2Jx0xrf9s+ISXkwVMWs4HKvWy5fh4PPfrKRA+SJW
	UxZ9cfV16Olf4IkQGQD8/59QGJAIXEJ+NciF7NMik3K8Y9Pj82qmfS7AaIsgNtKcsDwNJjjDGTQ
	K89HVucMUlxx85Hkalkmb7OR97qzbTUg6ENX0cLRYnXAceZqW/vq+zQSwgI6jjLF5OjnYiGJ7ZL
	EQPZJVAk+vjhpIhvgD66wSi1KG3FydDoMEYpebyGg7LG5ZW8M0bNRF1+PTcKfjB4LDFqhbLHN7w
	U7VQBIIoO9iD8EFICGxt770CFASvsQb28K0wfXcd92GhSERLyyiU/r7so8/HbmKONaGoGn9w+hq
	zPzzBuayRL02lHO+FrfPrUfXLrsvcZpbwXz405CA3r3RDjgP5MVU+94+ShiYRdkdEBwi4SWyN+K
	+rHhY3OxByRwE1xi1z7r4/gcGTV8kjMU28rBc//bFdVplhNBQCpURomWjPoTJL2XtQDMIejzgdH
	zxNaUg1bISiMkI19z7/fTYmm2GHei31CucvGjshv1ITFaFmzcWiuiCaOdso6VuFEHPk3VJcutBL
	JBvMckZeOD/ndbaszT14NxV6vLwukRW2KIq0LaQUp7QVawd0gxExI0o=
X-Received: by 2002:a05:622a:64b:b0:533:3d48:37ff with SMTP id d75a77b69052e-55e38d63d20mr68560861cf.49.1796432787601;
        Fri, 04 Dec 2026 17:06:27 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e3666ee05sm33539071cf.20.2026.12.04.17.06.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 17:06:26 -0800 (PST)
Message-ID: <de4bfcb4-ecab-459b-8846-81c94ced00ef@gmail.com>
Date: Fri, 4 Dec 2026 17:06:23 -0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6.12 000/555] 6.12.121-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
 hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
 sr@sladewatkins.com
References: <20261204100603.988357525@linuxfoundation.org>
Content-Language: en-US, fr-FR
From: Florian Fainelli <f.fainelli@gmail.com>
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 02:00, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.12.121 release.
> There are 555 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.
> 
> Responses should be made by Sun, 06 Dec 2026 10:04:57 +0000.
> Anything received after that time might be too late.
> 
> The whole patch series can be found in one patch at:
> 	https://www.kernel.org/pub/linux/kernel/v6.x/stable-review/patch-6.12.121-rc1.gz
> or in the git tree and branch at:
> 	git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git linux-6.12.y
> and the diffstat can be found below.
> 
> thanks,
> 
> greg k-h

Seeing a regression with suspend to DRAM that is not present on 
6.12.120, I will bisect and report later tonight whether this is a local 
merge resolution gone wrong or a real bug.
-- 
Florian
