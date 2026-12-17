Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508912;
	b=zMFgo5cjAK5KXF0jSZt5KlGS2Y4BGa0FCo9iA8JCqlrKHEfApecPOr4veMYMrBCs0QqX
	 l++vrJ4ck9H+y5Dae/ZePbM9olPFwmkxiEwc1JkKxiIgN7fO2d6gA0sczmJgY6qxOPnbn
	 jo4muDBXFAJ2Z/vwUozmtDJn73N0or5+IIDy9qLzuuYRazibEihE+c/mn0dW6CoPTwwns
	 VaISscnw1dgQcbCOHtgdOxpk6IIvN6x07LoRdPdGmrWhb5IMErCUxHnVN3fiQgQQJ8y2p
	 hhF5gD3XY9zlhN15ChgHx5oRUnponx8V+6Pj4HEBNl9E8FXyXinvVr5PRqRL7gDNp8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508912;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=vuXqpye2uFVUSQrB05q4NZwO5DO6TKwhHZYTG+JjGL0=;
	b=LQCePD3OzFVHOTmxbzjYCIzPihl9fOU58HMV5bc2vIRFMZfOeHS4JO/HydhYSu9i7IUZ
	 BlL2smJ8oXmbRhamEveNg+UqP/cWCF43cC+fqC+vxo+gVpajb0qQJhopRVxrBNCtHLZtj
	 8YBOnKHIzj/VCo+3K4zUhdicKVx5cnTMd787BRVvvyengfsGxWZxJB/rNWEGZNdoT9hEs
	 kk3wLYfL5E7Nj9zvBXkaC7MUtPwKQVy1lhgSq1vRQdIUEimrlFS8Flj/0whGMaq+BbTLJ
	 Nq4wjrP4mP5Q0T6J+mZTikRlvL3DuBca/dViGa+LYWUrKYXn68SVa8DyPf+HgwS681g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NGbdAsCf;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=AAo70neI;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3616606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 12:01:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3616606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NGbdAsCf;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=AAo70neI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797508910;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vuXqpye2uFVUSQrB05q4NZwO5DO6TKwhHZYTG+JjGL0=;
	b=NGbdAsCfkeA5u3CR7vPM0eIVbX8jdUhnqW4wK5B+Git1Rx8aL3BPfegcaX3vJHKVt4xSFR
	XAfB45nAVTr/qsMNqvczjQixFSDkyKICYppfQ7UyEcQ6fWh4XE+I4AwUpgXdvRZVX8d62t
	Ygu6zuSrwl4lGPcNiDZ7Az3v4qVagAs=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-696-FCzczDXFOkKXTpzpV9tWWA-1; Thu, 17 Dec 2026 12:01:49 +0000
X-MC-Unique: FCzczDXFOkKXTpzpV9tWWA-1
X-Mimecast-MFC-AGG-ID: FCzczDXFOkKXTpzpV9tWWA_1797508908
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4a0284121c6so10089955e9.3
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 04:01:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797508908; x=1798113708; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vuXqpye2uFVUSQrB05q4NZwO5DO6TKwhHZYTG+JjGL0=;
        b=AAo70neIK/vOaIyr4pLmQ1TOWp5jtgIW1ADoFeYAJNf14aWr8JBv4jOjLdWH4osqaL
         nwHTkBev1S2C/TjGE2ffxFPxV3x3OZzFNbWDuRusN4db7VpfbhcNqkCkW4+3Xtv6cl37
         gMsxBN8T901JSKMK32lJCJnTEk0+QqY8m/hsz7PH9ab/ZcdtvsBwccgBIBfEJKPDCiqM
         7l75gBUcxHlRz6xlPUH7KX1mGz8p/BSeOFV4QEWca/JcjCsaofZ16zOqreFNGpmlTHB6
         FOBn10cF1Zq/ewu2SsUj4LWQDITKsEIz/wwopvvw7RscctWvJrjJW9GYZUMIn+sv5yJM
         BZng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797508908; x=1798113708;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vuXqpye2uFVUSQrB05q4NZwO5DO6TKwhHZYTG+JjGL0=;
        b=JxDmKQA0jPuTKfxMPG7kGsJ6FriaI3Qqs8wKwBADc+0KWibHTVD9EPPPkiI2jC3R5T
         4OpYhkC+ud6kZCAgE7TWg6KOcy4AInh3Qq2+iM9WEu7QcRfwSxuWsHoooDMAHta5zKeo
         QK7DIIMgNMq6ip4qe0edv2jkss57C0hq0Nn1KLWCdwk5v0LA5L4O0ZU+VlL3kHgRAdGp
         nm2+uYfYeFK9iQXk8h56JhmLPsjF55kKJDvhgmkOUmpC/byb4QECi3q9yoxMWvvfJT5k
         eqqlhpBNC3pe5XO5O/aoEO77Y5Pmkw0O610ADInzn2rDM8g1Wv2GA0OJMjhuTCcSw8lX
         4y1Q==
X-Forwarded-Encrypted: i=1; AL+hErGZVdECUQFnNjm31aj0Z90pT2LPRoo17NCAS1rEEML2ajOg75rkGJPUaHK+QpPH26zvLqWV4Gg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgP8VNYz3gpA5lt5Us6t62H0g5dB/Wa7KmLkP4P7kaFrFlvKui
	zEdf/TZ4Vxo+PpD6gCEHVarqJtbyQcxEbkf8M5Md8uou3EHXjeL5I1orHOhaOpFpN0L36HA48TP
	H0Ago2uE9lBoevwYzozziH3ZIDYV7qWKFPb3xlCw6DSoPu4YhwLnQK09WcA==
X-Gm-Gg: AZFdTZeqUbrOlAQMvL9Oxcf1K4co4vP+pYPMEKDQvXXFeWAj8XQ7sM+zxVtmm9L1YbB
	WBtZVft56p1xAcSI2mKwOzSuPEK4trVs3N1n6aoyrW9FVpRe6vfQdHRKqDmaNVXUaO75CCgVurT
	ahHRzi69ER/RwSTF7L6xIq8Y24KsJmBAL5bbhJdSNEoVgSChLOj4OxbqehLe2fqV/QLVuYv2sfN
	DLNJssuB6aRA2Pawc1WUCdjOQ7hFB7ny8Z9VXEz9hRCupHOQZXDL6dLsfUcjfV91KPLmbnbrjNl
	p1FJpkwe2seokUwhavbnXsH5azbpQ8OWDudXX2nURMJQfF3gRc1mr5VvVKeq23FMVg96DtdRfVS
	ZbIt3ZW1bMC7hir5QprqFJXsFyCksGvJ8SSBTJB7zmcyh8KRdz15LPkFMhJX6FnUO/chlQ0Q0a+
	rpNyUusTmFtBsHwFkietnQospL3LNcJTFD0pWuSA9dF9rc/NJ1R9gyJmY=
X-Received: by 2002:a05:600c:5397:b0:4bc:316f:8cba with SMTP id 5b1f17b1804b1-4bd9e0bbc6emr27141035e9.18.1797508905956;
        Thu, 17 Dec 2026 04:01:45 -0800 (PST)
X-Received: by 2002:a05:600c:5397:b0:4bc:316f:8cba with SMTP id 5b1f17b1804b1-4bd9e0bbc6emr27136115e9.18.1797508893108;
        Thu, 17 Dec 2026 04:01:33 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c55dsm214590575e9.3.2026.12.17.04.01.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 04:01:32 -0800 (PST)
Message-ID: <b19e20fa-4e9e-4bd5-969b-efe61109661b@redhat.com>
Date: Thu, 17 Dec 2026 13:01:31 +0100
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
Subject: Re: [PATCH net] net: phy: micrel: init PTP state before registering
 the PHC
To: netdev-bot+sashiko@kernel.org, yuanfuxie@stu.pku.edu.cn
Cc: netdev@vger.kernel.org, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, richardcochran@gmail.com, stable@vger.kernel.org
References: <20261210125019.979393-1-yuanfuxie@stu.pku.edu.cn>
 <179725276247.3136.15874756186597466474@kernel.org>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <179725276247.3136.15874756186597466474@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/14/26 13:52, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 1 (1) · Medium: 0 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [High] The patch is incomplete.

I read this one as: there is 2nd issues producing a similar splat, and
such issues needs a separate fix, in a different place.

AFAICS the issue is mostly theoretical and present from day-1. Moving to
net-next and dropping stable.

/P
