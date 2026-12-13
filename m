Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797163513;
	b=Tj4TiDAcZpGDmghsziyU7kkAv2bKbUO1+f9JVJUeqOiqkaooXYJeYi5CMzZGuAB3Wias
	 h7XGPgT+SWGSqsTGJKeSe7tSGwFnpVZI5e8PIvH4HhFxHrL5c0dq6LoRpjnE5OiarQWgf
	 g49kMsNlltLT6OFRUhs6awIpaWOo/jaa2PBaUxfJZgfe4Chx+9WUf11bixGwLT+rS3lCk
	 762IxjAWlPJYlMS2YgwrX+y3/v9xZUETeJLjVs63YntRIlv62cbat1u9KOuetCBiyx0G8
	 1PF8/MI7i3Qj1eXElXliJkn3n1R43o9TI0o0AhCElPgj6Gg8F8tpbwYjyfpvNp/g/3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797163513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5+JBphGql5UARZ0tHF4itDLcIy4SK7cUZWv8pP9+yQ8=;
	b=c8/tjNkIScdiKxqv57hEPi7an+qQj4P5GdJGrOd0nJTY3gIfY7xcmjL5hs5TGrD65Pul
	 WwXfUrpKD/jP7q5mCO3Aq6yPqGdzSRv3cIcRcc49s9IpJxlZPaj9wr4Fzx3SZ53MzTd1Y
	 bw1WccX8HwCiGlE5oVf64Cl3BtAMb6qAw0DfAcRbeoe9ErmeEsaP7gX+9Dx2ZwqNS9ot9
	 fzuufafdjaCEu2wJCSAcOxBhR3HzM3QnXTipeq2aud6vbIPGx9Rf/pO6PJc68YOwhGT8W
	 S4sHqITpLi5sIHqNxkn9VQsGfQSPA6O2fIC4VEuuYZnoZNiiQ6hzWAK0ROJcNdMz8ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=pardini.net;
	spf=pass smtp.mailfrom=pardini.net;
	dkim=pass header.d=pardini.net header.i=@pardini.net header.a=rsa-sha256 header.s=google header.b=CqJovvZa;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCD46606A327
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 12:05:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCD46606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pardini.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pardini.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pardini.net header.i=@pardini.net header.a=rsa-sha256 header.s=google header.b=CqJovvZa
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c55abbe80d3so414060266b.3
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 04:05:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pardini.net; s=google; t=1797163511; x=1797768311; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5+JBphGql5UARZ0tHF4itDLcIy4SK7cUZWv8pP9+yQ8=;
        b=CqJovvZaNFkAtBLWVgm4Bz/3Hkr3q3VhFZTVgIQplw45u6GJf2a7Eso79bSqKzESJs
         ryVKsJXgXIQvZumx+DAWFcF1CeU+J9dlp0vn5FOSc+vgYQ2yDXKmTzwnAi61AqXHDXYZ
         IoL2/uPmNjD44QV7+bSwYBww4bJGNSnzbqe0twGG3hrrqhdwr3EQae/DgeZzveyC73HA
         jmTP5G9kGVTUc6OBC4yRpfUf9xw2P20ukevxN5r2yfRd+kBXbzsvDNZcyDAASCput+eD
         iN2M6BicJUW8Z6U1Z77VbNc33MQMw1jriXQ2CPur+vZrDpuM3n/gjQAcgYE5+oDcldeO
         9dEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797163511; x=1797768311;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5+JBphGql5UARZ0tHF4itDLcIy4SK7cUZWv8pP9+yQ8=;
        b=Jxrm8XTQV8ZCx5XZeIgcjGo1soqReCMPPqpDK6cUSv5hh+5AiUqN8j2SfFdr3g/2pO
         w5QLnmsT4CKEYQQH2uu2iRK1IPI5mJFe1xo6cqZ2HZYo/5bylq6FtDnC1KtQ+UuRYCD6
         FKSM8HK/10x7mZ4cKKcwnQWEiFSoNrAUTvHpwiY1Y20EYLM9eDrODIULH8eK13eYGb0Q
         9gcfIF6Q+srtP14y9vt3puucHdhTU343XUgVr3XEwVNBWB4WJCNRMEOc5CFqRZGPGygr
         bTspLo+i+3BA2SMc5OMQQotkD7HFvBZdb8RlIbuVHcnTsjKjv2GZkrW4qrh08SsKXHp+
         D+qQ==
X-Forwarded-Encrypted: i=1; AL+hErFpvugzC7TRm6sT9wQGGSX+NzyAn++UTu/BVr0vlYdyLa4ojs6lei9PILZpRGIapFu/K6C8QyQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJyXpCtKi2yifogsjDrBN+pjdD4XGWwtdGh6NgUVJIV4PgAzyn
	iVyj4CE1gJP5uZdVfsePu4M07yfhFR3FwStNSKRZC+qA0dTtegaV7xs3kuAHvWACiw==
X-Gm-Gg: AZFdTZfB4iES1z+66yQtpuaXFRec97yVTU97dPcZWdXPbK9PykKo0fWnOeP2f9oSQRa
	Gc4Xj05n1yjLIUbBm7avNqnZ9Wm9f0ydDHC9nKDFlySwq7m7ARbDGOsylk70nEjKg1JOk3+jFkH
	G0/Q/ANNuVk8T44qtNXof47Eyc7DnB4w5x82fvEBCfaLB/GNuN59xou1ZR7N5HaEPsGRNzoB7sA
	+3xc5ZudfhETF8JOfCAcO9ItoFCTyUnLD3SbcqCr+uQh/VvD5xqzHcus+WWjY+256VG02M//xJO
	8iPRuCdpqvbXMfIM3GKAIF/j/3bOfNLfzPansoPmg1/S4x8nRb+zbx2MqJ6qZU0woqm7V1hyAzJ
	kkjEh2+85TaPxnJysw5t7hFP4vq/ovoF/SAFkSkTU3L7mssrZMpbhbeVKWdUJLJb3nrsSzfjPeW
	NmJcpB3XP+HsEioyVtXUQlKXWBbKz0IKamEOKjWdnm53G8wAj92rzD5jcXAIRj4SjG+1B/eAUOE
	veerqmzlsWoByc1qVa/KvWflP4XlRLNLDGeRL0ApMCX9DDQlDrGZxbfnEQng703y1OlJVr6PVT0
	YpDkFtwrluni8DkU6HeTJX/oY4aKc/jO4efMR7ikjz9Lbf5tUOMTmjOoeUwD5Rd1/xoZ1uEwa5u
	PfXi+J+y/cIe9kw1eCqVkK4td+MrRX4q9HBs+Hk4/ohMyIhcvmiV8nUvi59ul/rvneR9HuSiCpK
	H9QQ==
X-Received: by 2002:a17:907:d0a:b0:c42:2f4e:522a with SMTP id a640c23a62f3a-c55edd8a1b8mr228248466b.25.1797163511169;
        Sun, 13 Dec 2026 04:05:11 -0800 (PST)
Received: from ?IPV6:2a02:a466:4d7a:0:30a4:f750:3818:f3c5? (2a02-a466-4d7a-0-30a4-f750-3818-f3c5.fixed6.kpn.net. [2a02:a466:4d7a:0:30a4:f750:3818:f3c5])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c560168150asm58700866b.11.2026.12.13.04.05.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 04:05:10 -0800 (PST)
Message-ID: <9905e3f5-0600-4b08-90c3-cb01ea43bb9c@pardini.net>
Date: Sun, 13 Dec 2026 13:05:09 +0100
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
Subject: Re: [PATCH] drm/amd/pm: use the VBIOS trained UCLK levels on the
 MacBookPro16,1
To: Andre Eikmeyer <dev@deq.rocks>, amd-gfx@lists.freedesktop.org,
 Alex Deucher <alexander.deucher@amd.com>, Kenneth Feng <kenneth.feng@amd.com>
Cc: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Jesse Zhang <Jesse.Zhang@amd.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261024162109.307247-1-dev@deq.rocks>
Content-Language: en-US
From: Ricardo Pardini <ricardo@pardini.net>
In-Reply-To: <20261024162109.307247-1-dev@deq.rocks>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 24/10/2026 18:21, Andre Eikmeyer wrote:
> The Radeon Pro 5300M and 5500M of the MacBookPro16,1 (Navi 14 boards
> 1002:7340/106b:0210 and 1002:7340/106b:020f) stop answering SMU messages
> as soon as UCLK switches into its third level.

Tested on a MacBookPro16,1 with the Radeon Pro 5500M (1002:7340 rev
0x40, 106b:020f, VBIOS 113-D32206U1-020). That's the other board ID;
the tests so far were on the 5300M. Fedora 45, kernel 7.3.8-300.fc45,
with this patch applied to amdgpu.

The patch corrects the levels at boot and again after S3 resume:

  amdgpu 0000:03:00.0: UCLK level 2: 736 MHz -> 598 MHz, as trained by the VBIOS
  amdgpu 0000:03:00.0: UCLK level 3: 750 MHz -> 736 MHz, as trained by the VBIOS

With it, the desktop is stable. After years of trying, this is the
first time Linux has run properly on this machine. Thanks!

Tested-by: Ricardo Pardini <ricardo@pardini.net> # MacBookPro16,1, Pro 5500M (106b:020f)

Thanks again,
Ricardo
