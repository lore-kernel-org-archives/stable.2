Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131902;
	b=Ya8SSaUMPVc/kuhfZsvFjDBExEBQppYXuobP6tR5Ic19Mw7nZggldzlRSctcIbq8dQN1
	 HQ9UMI4hr4d7UJGx+7HDyYi9tnls4PFEnQWpw2PZChNTUlp7SM6PKADLfYItZUlTlCAUs
	 52oEem/QEacG3AeXXgFV04lLdvzSa22zlf9aeJ3Qc0YhAZbPCtd5kFOujNqNb3Jz+tRTo
	 w9c6rIApLBuavYLP7uNOr8neGvLPt5P57STDALrdo6bOdJpejquPbg5LDuohleF/hI6/Z
	 9p6HgTS+4yu8WKkxJ01NUDKTxcDcRxxAcD9SypqB/8sRr3qe5UjyK8XcfnZrb+VGdig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+hGV0tPTKF7bkfPGxaNvxPJOiw6wWNnvowQtyyN4PeY=;
	b=hROc5bIEyWO0rajy2pK21Qx+OOfyvFTFThsKKgoU3otS4A7Oqi3bEetbfA9wJbQ6G+r5
	 iq+QM4ysATtd8Z0Z4+ccU+hYuphJs0dBAAsqdb9D3thXV/RkPTtONzgm6P9eNdI5ET1aQ
	 noo54hC7TWyHx3EFsGaSYAbcuycvmvnS1EAckzD+/pYt/luaWuvRYKbThK3lTNgKJb4FG
	 kgcQ6qrhCzm6CunBAPh+LwIqYZti9bLUQUFd+qi3DEIqYKgDqOHgJ3FHHLoPYMjdg+Cmx
	 ori6lp+J7Zw0QsjAbDiPeQ0JZtPtJlzN5djxI8+2i+bDG4C1XSPcD5ehvR7JR4ATueQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=openvpn.net;
	spf=pass smtp.mailfrom=openvpn.com;
	dkim=pass header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b="J/8U2KP/";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9180B606A31A
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 13:31:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9180B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=openvpn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=openvpn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=J/8U2KP/
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso118454625e9.1
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 05:31:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=openvpn.net; s=google; t=1796131900; x=1796736700; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:from:content-language:references:cc:to:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+hGV0tPTKF7bkfPGxaNvxPJOiw6wWNnvowQtyyN4PeY=;
        b=J/8U2KP/s6KQ2YR+j3xJuUWUyFt7XmUEDJiqnEvlWaoeoO/cRwhmauBdlw17VJ3jdw
         YX0lLoZZJi/qG2KiIgHETHL8uLhCFoMOOi9zZCu6MBPIY/jPTNr9ZIa/U4iz13mDqrQX
         zBlTCKhY2qL4uQ34fGbubpbXoGbHqz6GoXk0LxJuuQwzr4YfKl8HjMZL4PH6RPkUt/xs
         sZSDHGTF4Kf/TxQ0vIhGV6t72CAWMN4UYTyqP2s0OffLiV2CanWHcLqwGB9HRYtOatgO
         X8hNpdH4H8emidn44e+2wVAw5C0K3dHtsvc4UTfPeeMZn/BPNB7BMGxwpbQBBzm0/33b
         ke8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131900; x=1796736700;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:from:content-language:references:cc:to:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+hGV0tPTKF7bkfPGxaNvxPJOiw6wWNnvowQtyyN4PeY=;
        b=dZ1Lgb3YZlfh8t2Ba/+KXkjwtVLPinMAHVi9CukTD90u/aGpQtUJngfeN192OTDcfL
         CWh0D/HUV8mZ14aVUgJQ5ulba4yGAt1f+yc6Zlo7t1nhk6pjuSFevMPIlPm03T1rgtkR
         PdFQhBbcZ/9OVRexYDxgUeWyGo4sPIu8Pnjo8ZoeoZmmmzNSY2SGcJs1rr25ksrGmHwL
         J8J5Kl8xoGaZaTheBGY2+gTPN0NLyct47JDEtC/bPeKERp6mpjMZ4a2uuUgKEA3IlxNq
         cnxCo/tnN8BVLC/7tj3dbMFKSuTR53R8QtJC+gx1acP+yLQPVu4swtjRDqbfz0c5+GLR
         kJyA==
X-Forwarded-Encrypted: i=1; AL+hErEaPELkLgfmXxbui+T0TsfRNYrmlePZahVFeD7N8oH1iKWUS4+FrVLWRvbdUQgn0jeJ3D4+f3Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z9YMGu/ZJZG+Bg7gfnUmmH0/2EDPppJ9NEQqQDWqlC5EIofE5LE
	YxslO/3fDrbHlVD6IZSCvnfzyFmRIeO21MgvMENi2uCRibksnTrppoYby3/bvOuBcakxvwms82t
	0WeR/vXxWruUn54xRsOjqmJOF2F04WYXkJrGZ60tMiOzwBU3vpLk7K3En1fQfX4RMA04=
X-Gm-Gg: AZFdTZes6GaVyaeOedvN1pY6Ul7RYa0BhFsXbKd+2Az1Y83nJjiT6HeXrNy9zEu7Y9E
	wTOHUiYg/8MCypcuvvHEcEd1LFPOumfcIn99F1sI9P0+GHwV3QJ38ws7OsmZ1W+87gdchAwfv7K
	/4SKMgbr2IHpNbBa+SOV5sodoWrpSE6mJkfCrMwGRk3QkZtX3gSW1doD8ohuZ/9I+RCcyL28aRi
	q7oPRPsz1d3yKlb9OTwnrUGxt7W59TnPbQy7omKo/bNRDSErfqchYWAgdyAON0yZo1R7lYnviaS
	sjoBRpAyvyLYVqhT9tCKKsUQPbFbOCmnuVjwx/jvcpSVCq+5vKmYPPQR59pGL+Po1uU/iACA+VG
	1w0hMyInSPJxAsfIbbW4SBAjIwhFBiw3XKWjvYm8y1wH4dMpOTyjdu6LwGplJPpao1pxQLiGOCU
	2qa10bNywcmPIDclY8kh4I7zZ8cAqwQiFSttzQQVhoPt33NimRbN9wK6NFqF+jgNPky7pEVVnEJ
	Lct+pQuBWn2W+xvFCwfsrnZJMat+waOfto/Hz05oM1fibO1qKkqmqtMo6xyjs8qKyskZCb9Nek9
	ifUx1Wp/BoJianGJ0pNZLRZlYYkkCQ94lJv5TQqx3QumgPG3z2j24L62lqgd7HjSHBk=
X-Received: by 2002:a05:600c:19d4:b0:4a1:f377:5c6c with SMTP id 5b1f17b1804b1-4bb8880ac6amr738421385e9.10.1796131899533;
        Tue, 01 Dec 2026 05:31:39 -0800 (PST)
Received: from ?IPV6:2001:67c:2fbc:1:90fb:a66b:4fd7:5726? ([2001:67c:2fbc:1:90fb:a66b:4fd7:5726])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1597399305e9.14.2026.12.01.05.31.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 05:31:38 -0800 (PST)
Message-ID: <49174fd1-ed78-4a60-8c7a-3b9925cdd406@openvpn.net>
Date: Tue, 1 Dec 2026 14:31:37 +0100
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
Subject: Re: [PATCH net 1/7] ovpn: avoid sending UDP packets with source port
 0
To: netdev-bot+sinfo@kernel.org
Cc: netdev@vger.kernel.org, Ralf Lici <ralf@mandelbit.com>,
 Sabrina Dubroca <sd@queasysnail.net>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>,
 stable@vger.kernel.org
References: <20261125002239.1191542-1-antonio@openvpn.net>
 <20261125002239.1191542-2-antonio@openvpn.net>
 <179556652736.3294.18442154339903637484@kernel.org>
Content-Language: en-US
From: Antonio Quartulli <antonio@openvpn.net>
Autocrypt: addr=antonio@openvpn.net; keydata=
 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
 ifS0+hzvnPVD9wXa9kdjO+0H
Organization: OpenVPN Inc.
In-Reply-To: <179556652736.3294.18442154339903637484@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

On 25/11/2026 01:28, netdev-bot+sinfo@kernel.org wrote:
> Hi!
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>   - How the issue was discovered, e.g. hit in production, hit during
>     development, syzbot report, manual code inspection, LLM or static
>     analysis tool scan.
> 
>   - Whether the issue was actually triggered, or is only theoretical
>     (e.g. found by LLM and not proven at runtime). If it was triggered
>     please include the symptoms, like the stack trace or kernel messages.

These issues came in as pre-existing Sashiko's findings.
They were then confirmed with human code analysis and ultimately 
reproduced in our rig.

Regards,

-- 
Antonio Quartulli
OpenVPN Inc.

