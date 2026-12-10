Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891407;
	b=kFlTIHrO8k77WQXaC4MIdXxkcnWUT6uLp7sgBGWlzk2EP+fFcEvX/pk6OfKw8KxHb/6p
	 +V3ET5siVrqYAOgSDlo0JBL7fFPs7sMb90bC1cUGjEoYUg2sOW5vApAA5GueH5A913jl3
	 jQqehmI4Dg3asfImL6ozM4p0AGvnRl3REG59OctVYOXormh04c0fqYqzNrGMnEVGXpdnd
	 yEdJOwKywlXXo0yt1D4ptBrqixiwzUhhdkX+ghs5uqna2eYy1SdgKgpShjbyX3PRKYAiX
	 y+QZJF4vXno++4DJuRpNypMSptK5uyCJ8vdNj4KDskbfCc4xXmgxymRGboch3tXltJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=bQXK1zU/FLJtWr9GQt73Sl3FAHIIZTDu/iYXOUFuJcw=;
	b=MQHeadEk7UBBtwrhsYZhcRcvGAJll3iAVNjKWachYcuAbcdQZuY4JvrEHWPhGtPIBxTm
	 xtw31sc1KywYslzqUpUWn3qA3alH3rANNlj87zKEifDG/JgVziWW32OJIed7Oh7km1pZ+
	 MSSP0o+aMtcmUkxG3XrvPyRyzlOSwWaKtzzhAgarj+A/enyWQ0q0ix8OUMU7GPCnX2kBp
	 i6vG8ZNZaMhK4hgphhWLhJhhZfE9vuoiA81lhwoqU89jj2jupB9eRsnkF7YGIkDw+Hvsw
	 W0GDd4BjsijvJKK7KlvDkON2Lh5WY7lOCJuC6KUMvYcLv5Sn+Bgc8CdkFd20YAf0bgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=D1CWLK8t;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F4C7606A335
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 08:30:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F4C7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=D1CWLK8t
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-49412eb1474so1251490f8f.3
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 00:30:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796891403; x=1797496203; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bQXK1zU/FLJtWr9GQt73Sl3FAHIIZTDu/iYXOUFuJcw=;
        b=D1CWLK8tmBupj9g+5RyG1OvbvSGFThRzstVZE39hEaOka1cEinPk29YZXVXqbTo/ZE
         0+/XUzbYxab3cMAamoic+PqRf17bFm0dCfWjqp4nVUbc6rX/LLM+YRjm1bQj9n3ve8gU
         SBg7vBEpEot1FYFlenTuEXyy0mzxy1ToNseZnJ+Z3REj/AJWRloVJ/zz4i0XN1HFR8A2
         Z5l6gy4SZWr37S/u2tEblV7BAD0QptIRajuSdrelw359w9YnOu1sXkXF8Bq7SaFF7Sr1
         /hWgNxvsIL7a2w2oHcsaH1tZNgso9E3rhfkLYsAiGpt7hNMGsRjXj0hZQiS1G4XwuRUM
         uAWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796891403; x=1797496203;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bQXK1zU/FLJtWr9GQt73Sl3FAHIIZTDu/iYXOUFuJcw=;
        b=XAWJsKd2IHflefg2Na7OHMyk8wIcU30IVBRi7dmpPxXddzMii/OqJVmk1lylzHbLuU
         dvggCd133ribdYbxqKrA+l9JLoBMlPT05Ve1yPkqVw/E5jr5tFmFphevsO+itXvzu9Hp
         APMuKG4kB73BTQy45Hc3635RZrZ6vhX1DZGOtsO0YPxTw1ewmTJWsnhosN7xFYuJVzh6
         t1Q64Hvf7yh1dwc/QXVAuolVNdlWYdI87ym8y4OdMaEGXB20TwO/vlglnn5X7VRSVw64
         9o8gJa8SsYW7GRBGBwJS/CGkCFgZChnfZZdMzWoSfcXZ6h+olomwkNBGllAfU8lU8aCr
         UVrg==
X-Forwarded-Encrypted: i=1; AL+hErEJCUl9JyEUMY+8ofjAKQbeeJgs+zHuLKTp7qK8INwa4uy1Z+GTQSddtbQ0kP99pV/c6C2tw1A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJ2jMlqlLbfsoCvB5lSPDK3LkWQ35z7dl9cv13DVFlL7V7czfN
	GxvCtLAWjhdJScRTYOLK6Je72XHqlrYKCC/Z3is3cP13UWyMEGE3RKNwg68D+sX1txk=
X-Gm-Gg: AZFdTZcFfQd5GHThQxp16cr54UPqbYYFJX6dzvGmYc4QqEKS0lulQ5ERmNz12HVwR59
	wTpIwpfoni5EGtjropMob5gcaTVQUKII0UL5rQKGeh/zx6eLPq2BHkObdQg4uNANty3IuUhKGGL
	OYYbN4UQwD4q1mGr3uu0G/zPytRg2J8pU8V7b88hzT1PsA4KaPb/6tBK0PSAYA9+ssdBBEctTZs
	dqrwlAQXrCGjjlGvaokmaBgCEiV88YPicx8sG/IdIlqvdPpmjQwksjor+3tvAmXYMkW6O87N170
	AqoG3ke/DsuGwBU+Kr9tLu0UIDUVGFVEpUXLu/cxmsG+sORzF1e8GfwKl5/InsLvrlUukh8zk8/
	dQm0v0LsrHO0QoA0MNnLVJ7BdGEZyeaRS+K8tC4PO05mwzdulMuh1gXOtKkCH8NBN770Ho5cHIS
	gAO3YWp4tVuX3fft9iQzMfNZmMLcFqFsyyEWf9CPTpCsh/iPNYZKuoyFKYO4YbD+c6rc5MSSwXr
	il5kp5n+OFCW0GGwEGL2H/i+L9YkU8yKiXgQDc9unBs0DjyzIpsy9Ek3BRQZb503NPUma+ls5yf
	G+vMCuVPsdupLuYgewkyhkRJxTuvNJZIZSBEGRO8QN1RgZxUntsi1twCQxnxzQtwcJsbAZv3Cl4
	0ECzHbasJwuTVVhnge19tRJxRL7ds+U4lu/8Jek/AEMoxt9NuUpXqHdw=
X-Received: by 2002:adf:e008:0:20b0:4a7:a7d2:eb45 with SMTP id ffacd0b85a97d-4e04cf72869mr6533906f8f.44.1796891402178;
        Thu, 10 Dec 2026 00:30:02 -0800 (PST)
Received: from ?IPV6:2a02:842a:9e22:101:46df:f92:fbe9:3a2? (2a02-842a-9e22-0101-46df-0f92-fbe9-03a2.rev.sfr.net. [2a02:842a:9e22:101:46df:f92:fbe9:3a2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e1b6e4e628sm3864025f8f.24.2026.12.10.00.30.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 00:30:01 -0800 (PST)
Message-ID: <9f41ac88-96b5-45fd-8e79-1831d8fcaad9@baylibre.com>
Date: Thu, 10 Dec 2026 09:30:00 +0100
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
Subject: Re: [PATCH 0/4] dmaengine: ti: cppi41: Fix suspend/resume issues
To: "Markus Schneider-Pargmann (TI)" <msp@baylibre.com>,
 Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
 Tony Lindgren <tony@atomide.com>, Daniel Mack <zonque@gmail.com>
Cc: dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org,
 "Mendez, Judith" <jm@ti.com>, "Francis, Sebin" <sebin.francis@ti.com>,
 stable@vger.kernel.org
References: <20261103-v7-3-topic-am335lpm-cppi41-v1-0-d7213446c5f5@baylibre.com>
Content-Language: en-US
From: Julien Panis <jpanis@baylibre.com>
In-Reply-To: <20261103-v7-3-topic-am335lpm-cppi41-v1-0-d7213446c5f5@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/3/26 20:37, Markus Schneider-Pargmann (TI) wrote:
> Hi,
>
> there are some issues with cppi41 regarding suspend/resume. This series
> fixes suspend/resume when the device is currently runtime suspended. It
> also fixes an incomplete restore of QMGR_MEMCTRL during resume. To make
> the restore on resume more reliable the last patch unifies the register
> writes for init and resume.
>
> I tested this series with am335x-evm
>
> Best,
> Markus
>
> Signed-off-by: Markus Schneider-Pargmann (TI) <msp@baylibre.com>
> ---
> Markus Schneider-Pargmann (TI) (4):
>        dmaengine: ti: cppi41: Use td_queue to restore DMA_TDFDQ
>        dmaengine: ti: cppi41: Fix register access in suspend_late
>        dmaengine: ti: cppi41: Restore QMGR_MEMCTRL in resume
>        dmaengine: ti: cppi41: Share register setup with resume
>
>   drivers/dma/ti/cppi41.c | 74 ++++++++++++++++++++++++++++---------------------
>   1 file changed, 43 insertions(+), 31 deletions(-)
> ---
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> change-id: 20261030-v7-3-topic-am335lpm-cppi41-b180a2d62987
>
> Best regards,
> --
> Markus Schneider-Pargmann (TI) <msp@baylibre.com>

Hello all,
Will you (maintainers) have any chance to look at it over the next weeks ?
Julien

