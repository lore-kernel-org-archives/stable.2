Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445727;
	b=rhLXmIYOlM+XG4OhcCVD+31/qwWn+1tmX1bIebnvOv8xCEgSl0xdIVfghsqRxHcSZ4j+
	 jjGBvsxRe2oeY10O6GVJRJbhP1Kuf+us2mVK0Hv+axxfvzjRMb24CVVR6d/UB4WlEVkHo
	 Wpgx4w8Jky217JZ2MqUfM4cYWgkLILJO4KmG0/aSo5b12A6LX5+VtGdH15MdUxdwQ823B
	 /CKBWHj99IM55juoOH4u7g1ZPzFh4MS10KPDr1pnlEKzSlI2meuk4gsgwAwl3007za10F
	 iMa7Zvb9Zw23MI/LdnXbFerJGRrxGOR2qqT81fsg6Z1EcgOBhxffJMInDPqPOoreVUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=U5l+w6eFGyMQMnUWwvrXq4uR0zuWZ13wOVA5X9YDiVY=;
	b=hxTXTQFrn3opg9dxRo5affkm3l0F4+JrZK50HuuFU63S53mitI7VRr0nY7ESDvcu9uo4
	 nuoo8YIEIHR5SFm/AiAXNvy+AirrE/PAxwy8b5Dlt+NYnH97IKQM0H0C+8HZAraMzZ/0d
	 bUUOOnhfVLmAhQfk39InFDMGQKd+TjN89nrICI41QLf6x73OVi+rSLkioPUShxh6uuBw0
	 906V+QDNPbZnvh8m50I4wkZ57O80zYV1XB/UTY4OF3IkJXPzNcko58AhDBXgXuHg1tMpg
	 7cUr5++LglPZigUFFPlP9/i160VGmFzpBRr2rODoCP+LM7hkR9xI/WguWey/o8Fjx+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RqJ7lmwo;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F51D606A327
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 18:28:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F51D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RqJ7lmwo
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so2980475c88.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 10:28:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797445726; x=1798050526; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U5l+w6eFGyMQMnUWwvrXq4uR0zuWZ13wOVA5X9YDiVY=;
        b=RqJ7lmwo5MGwGq79y6vqVA5W42UKhwLHkdB9R8bhN3MeRgxwypTQg42eCswq6zVLIn
         2hVmI4fejqbsblWqKQXWLnV0LPxKAf0HuP5FLCNqC6af0COBzu+p98Tca8larqcIaQpJ
         0lro/nln4S8UzOksYGXHKjhtnHGo44FzzsxfE7LXMkPslSbmmwhxM300DiOdveqvGrB4
         mYFk7zoGmUffdQmrEABxqUULt2IpZFWqcnz1yTLKrm4wuWTikeFIbeugrLhX9G65WA2+
         wV4YvYnF+bch7jJ9rqeddY7Q9EkxMqt83UU7QxR36PiZNYuwwFSywmX/JvKjalHtyAWw
         dlCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797445726; x=1798050526;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U5l+w6eFGyMQMnUWwvrXq4uR0zuWZ13wOVA5X9YDiVY=;
        b=VrD+pN24h/9urq+izJL7Cz9V0q0erChICMHUxcSpxw1r/zgNJ/uPeyyLk1wYIf/4QX
         ENeQajZRgL4OYLgmoKx0h32hxj1OUxAqyLNMCuLFx675KNmmg2i+TwG1x5hLeS0AhgdG
         wDZTapwcvqnUgpfQYc/qFRruvR1PfV3TCY5mj4TOrn+7Vcz/C7APkgQyjDe/AUwBEf7l
         /02r3P9l9GLYVbcFDvB3FKIvtqJHqOwmghP/ZnTsNxTyYuTtxYCkJqgH6bK7WbMH/swV
         YoIx/qr/2HSu12bgEzK/+PqM4fURfPcLAqyVfnB1L65Ll8fFCL6TuAM7+PsfEAprcnHl
         HWGA==
X-Forwarded-Encrypted: i=1; AL+hErEz6tvJ9ON/htymBANYhubAC9m1lG2HV0fRVHOMCRHK7IEvo9FYPem+ttFsMIyNA5Kd+nWPqy8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGceFcqw7xOAZdzoLvi03HdggtcRnEC/UhRLT4r7evst/jqVKY4
	VxJp4DcipdFvjvM5DB61k14K4U5uvDjd0+Q5fZnA/DSXNtLDET9p6sJVkGJVUBX5
X-Gm-Gg: AZFdTZd3UoEtKmfDWo3FYewG95LrpPiAMZZRwGNfgo1J+KAJ4LWPytkJ2rLFMC3KNbR
	dlB/fLm8TcCsMh75nbKZ9MWhJEM+yeD+mmcOlpij1fyNpQ+QvSG+gvA0RE3ixoQFFOkp29VrDUg
	hfOUUwaJ5Hi4xWILdjKuhf8s2gzUaEZKXaBlqKt3o9UN2XyV8pci4j4AA1/VYu/89kYUMZiGcH3
	whcDLnNXjrYyAxLB/tjG9qRUtCEWQDuqMZ34wBZTfiJ2spgFlehUqUtxVouAznTVjOAq88jKoJR
	oU570mddsUzjI3ptXdCJzLBH5PtNuCytu0Hu9RuAjXn7doJbf0qvKXGRFDjIavShMpQQYnEHldo
	HnAIYoIOZErZ16LInx6Tvtsim6e6HVS06vXl8Ite4GuS7ysa5ckOr6GGBVpRsq8kVK/luLLGg+U
	DcofmJpqwSXmUB9J6KTye6hkxjh0WvlvN4jdCs8Zb/yp3fbBsFxaq5oxP0FbchdsfwvMjwWMp2b
	4JNbwAJUrG+RnaxYMlRqI8RtdvbSW6sT7aULs6mvLANVO+49waPh5PDri+g26SseKTFmqfJXmJz
	HVuP6/JJVDJIwCcdnBd755MuQdxaOJuYUwDFJkLA9aUcQOwUjxk4gIBt2rJ8LJPhbUMcuiPYInX
	R/2vKDK/p1Xu3mDgHsdq4SPG4CuA=
X-Received: by 2002:a05:7023:e55:20b0:1bb:4ee3:95d2 with SMTP id a92af1059eb24-1bb4ee39974mr105856c88.21.1797445725569;
        Wed, 16 Dec 2026 10:28:45 -0800 (PST)
Received: from [10.1.10.3] ([181.103.2.51])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b93sm12286152c88.5.2026.12.16.10.28.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 10:28:45 -0800 (PST)
Message-ID: <c21c9a72-0bbb-4957-89c7-68675cd56153@gmail.com>
Date: Wed, 16 Dec 2026 15:28:35 -0300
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
Subject: Re: [PATCH 7.3 0000/1124] 7.3.10-rc1 review
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org
Cc: patches@lists.linux.dev, linux-kernel@vger.kernel.org,
 torvalds@linux-foundation.org, akpm@linux-foundation.org,
 linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org,
 lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com,
 f.fainelli@gmail.com, sudipm.mukherjee@gmail.com, rwarsow@gmx.de,
 conor@kernel.org, hargar@microsoft.com, broonie@kernel.org,
 achill@achill.org, sr@sladewatkins.com
References: <20261216145342.712504757@linuxfoundation.org>
Content-Language: en-US
From: Gabriel Almada <gabriel.lmd@gmail.com>
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Greg,

I booted 7.3.10-rc1 on a Lenovo IdeaPad Slim 3 15Q8X10 (Snapdragon X
X1-26-100, arm64). The build carries one out-of-tree patch that only
adds this laptop to the qcom_scm QSEECOM allowlist. It boots fine and
the hid-over-i2c interrupt storm I had on 7.3.8 is gone.

Sorry for answering patch 1119/1124 earlier instead of this thread.

Tested-by: Gabriel Almada <gabriel.lmd@gmail.com>

Thanks

