Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944177;
	b=Dn9U0xOY6nZVk7tp/V/CTjxuR5QR3HP9+uL9Bnxx/dG12FaVN/zAEnPEMtVEjZSVmvuB
	 0eTCB2m7Tg9CksRSd4PiCgsL4jTi6pjE3pPFClCqtqc155ZQ/TBAv4cv7K6NST3OO7kzY
	 pZITECGgfAbP07hrcitRTm5lCbudbVnZ1I+bPW/rQUY1YPZJDST1TEFxOk0HHKB6ik9Yo
	 yVJ+2QfYKbruIKx6lwDawkLINXpl8DuY7TpchcKDI0gaIA78++2OB9PY2Pu3dPtvrDBPM
	 JphJPFe82HN+CTWFkUJ0cS7hHMoXokYGaYnwdh3QAjXSNtDPd7pG0OQUMKDz/1fRgdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=XUWiEoVJzJz90RlS3QKHacKrWmVABUqNjqiezU0Ub+8=;
	b=SXqFN4ozthFxb9SqqK1VF6/NJjcmzqIwDiuEg7+M6FCJmKGlYHAz8sxjB+H6luox/MtR
	 8OBDWHICKBx5gZF7Nx9VH9g5lqvKn3DEA62a5e39Tv+geBDzNWbxzuRt6zlnGMslpA4ba
	 bEoEh5lIZAyv+0xNBHNrLYaz2xflpdxsg3wxXMBfYvZoyyMSHkfLJOX9F459y6KuJB3cr
	 NU7p6/rpB2o4NjZPk+xH2ArcAE4v0tHdhI4Cx0axecKfkXIKX47GM8w283y/0ZPiBqD1A
	 USvzAYA5rz4IRueQCywBvWYXFim/B1OXmPC4K2OwMi9+dsrWXZF8MO3lukNjozDDUJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XpfwRFMo;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C484606A32E
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 23:09:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C484606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XpfwRFMo
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a41f145599so22433f8f.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:09:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796944176; x=1797548976; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XUWiEoVJzJz90RlS3QKHacKrWmVABUqNjqiezU0Ub+8=;
        b=XpfwRFMo9SpruUPTz3Dw3XmUUdZN+XvofSaxeqCIaQQK05Vbb0Lfvz/JjSI/yju6Hy
         OYX+Gyq15SMCkoDCfkDpki4ZFFTzHo39q+g2oE/MZS4FeJ60xSDTLesKW7OSf8Zf3WYX
         yjtf5e6hwlZeMTPCRlYqmUMFteFs+pRIZY2jYLiHfKHeuzpBnZZPreXgtA00x1jXkGmX
         U4xzWyBqWJ51brkiN/qzbt1t+sgEiXH34sQVu9RjRfscveYNmG7IHc/g3vPGRkiL4nmj
         wClmLqJZ+Y+/HM1TJySZjZHxa/ycu/1sXxpLkxaH6fCqnf0t3Yp+Lai0AHsoKAYaKVo5
         ew0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796944176; x=1797548976;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XUWiEoVJzJz90RlS3QKHacKrWmVABUqNjqiezU0Ub+8=;
        b=SQQMm+H9WHlH+e8U1mfBhHmZxAXWRk9u52xY8wmDd0ikqdF5bMySLrYQ++LnNTqjqn
         9/KpJPoetiU5cYvqR/NShv1fWJESTCMTfuYpaN2oj14Fhp3U+0vQWnPd0ctKShNzk8kA
         P2we9OBOPN7vU/F+RP2bkFxPL4i33ew3675leOCN41PdlY07PoTjlXMUQjlSpTNmvomN
         vqzQ8bTse8osmtAtPHqBpf5mfMnBFJgRJO02VAN3GteETlkwrBVxfCjOBh1q7KxOfEKE
         KMR87ullu3Tntnd0ZxAjcCd00WduNh8Qpp9LeOF2n1hHZtfBzT5z9zybjSbFr7SVJuG7
         fEqQ==
X-Forwarded-Encrypted: i=1; AL+hErGqI/F6DeTwN/w8+HQzJudvv3NI7PFqqP3EtogxE1klH5S79kiHZsDd4nMvKwAMGEWDX+Af3k0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/b3/45gEx3mtynW5tU8zlRpnXC+MY09iWQJXZQXvy/vjg9MOjZ
	8Ty9JsiD/lETOr9VAo/seW1gLuaNa6U2oMrl+ANDj7VnXu8JxY1/rP3j
X-Gm-Gg: AZFdTZcD5ktAkkKUbhzQrPDqcOgCnWwLoSTmWYRPrigY+eKdjrNO8dSJ+5llqPuC39/
	WkX4ALn6q15QJzJk6ZHChfp0IKTaa9OgS+A01ldj0ClFsEKl6S23yeEhBYRWS0SXb+IDVm4Ze/F
	aQJ8K+6VyIgTysMoD7uPboBLZkw+/DetRK0E/k1sUSEvh8GWPTZ+3q76AfwFVm/+MqJ9UUDMC6Q
	VuVh0w9fRRM0DLViC1DCTb4VsSePdFC2+DaCGWxn4Pn8wJQd2kRP6bYFksWizq6KB+dm3FjmOV8
	Ufks05SkLE5RchqCaAoTK4Y6v6h7IOA0sHt6gHhnEBtRs59IMwWX9kXypwQXCsENFmJLSDSVyU4
	SlkGt21wJ0awk8gWxq1o6JnNhi///ATrDYTfKPaN9QnwZnlJuKR9fXCvmXrMFI/G+eyfIZAVa0J
	4bZMZy2uNhamg6nB5ybEFel00FlVLFAeOEg1DiS2rGzfy+GEZELjqMBJ4/d2OLBzbCoUj62GpeT
	JZ4tlL4dGtdhNlVhH4pIpHGqklDPJPFRM6+3Lwl9e5uyNWRP5NRC9jtxxagZpBuy1QLvnBwI6yO
	9y8q51aEflqOiTao6W05S+Bn4MemV+KJnOggGBZ+b7kQFCGD2QMfAXUpyh5SzxNewO+H7fHR2Z6
	ADYktDtAQFalPeT5LBXEmxRbTsYZYoofyl3Dj3md430FQoMk0+/9QkATCfXToaGBLvZnkUOolne
	idIIpuvVhYtGEApUFXNLoi8ecXG2Ftx4VR7cxo3OI1zrcW5QAGfT/SMWqICIwk/K9l1CF5
X-Received: by 2002:a05:600c:c10f:b0:4bb:bf7e:e264 with SMTP id 5b1f17b1804b1-4bc279e907dmr9409975e9.2.1796944175503;
        Thu, 10 Dec 2026 15:09:35 -0800 (PST)
Received: from ?IPV6:2a02:3100:67b0:d2fc:6cff:2223:f7a:b1bc? (dynamic-2a02-3100-67b0-d2fc-6cff-2223-0f7a-b1bc.310.pool.telefonica.de. [2a02:3100:67b0:d2fc:6cff:2223:f7a:b1bc])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm6982615e9.4.2026.12.10.15.09.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 15:09:35 -0800 (PST)
Message-ID: <8463d730-464c-4b64-9dbf-3d9d58322031@gmail.com>
Date: Fri, 11 Dec 2026 00:09:33 +0100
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
Subject: Re: [PATCH net v11 0/3] net: hsr: fix super-packet forwarding
To: netdev-bot+sinfo@kernel.org
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, andrew+netdev@lunn.ch,
 willemb@google.com, shuah@kernel.org, kees@kernel.org,
 petr.wozniak@gmail.com, qingfang.deng@linux.dev, fmaurer@redhat.com,
 luka.gejak@linux.dev, bigeasy@linutronix.de, xiaoliang.yang_1@nxp.com,
 skhawaja@google.com, liuhangbin@gmail.com, stable@vger.kernel.org,
 sdf.kernel@gmail.com, lukma@denx.de, fmancera@suse.de, danishanwar@ti.com
References: <20261207213652.1989-1-xiexinet@gmail.com>
 <179667978591.3307.1766115082988706789@kernel.org>
Content-Language: en-GB
From: Xin Xie <xiexinet@gmail.com>
Autocrypt: addr=xiexinet@gmail.com; keydata=
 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
 sNySbH3veZ/55EtlXA==
In-Reply-To: <179667978591.3307.1766115082988706789@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 07/12/2026 22:43, netdev-bot+sinfo@kernel.org wrote:
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
Patch 1: I found this in testing. TCP through a PRP RedBox on a
100 Mbit/s path only reached about 30 Mbit/s with many retransmits,
while UDP at the same rate had no loss. This was on x86 with igb ports
on 7.2-rc2. Turning GRO off on the interlink port brought TCP back to
about 94 Mbit/s, and from there I found that hsr forwards a GSO skb as
one frame.

Patch 2: the lockdep report is from syzbot, see the Reported-by in the
patch. The deadlock with a tc redirect from a port back to the master
was raised by the netdev AI review of v10.

-- 
Xin
