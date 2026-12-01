Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160528;
	b=mkrvdqUUgsBmasOfRu7RGq7y76SbQkc5m76OPzALBKLHFHjfrCicHSVCyOC+wOmxxLUs
	 nEZCohWN2yyeooU/kWnAlUAX68TAak4puNjpnpvZTxthFmxn3dGpjQvwgnAA6C7qQQdIE
	 FDGQottNEmI1eEq9i4apcAlxX+78ShVIymyAMZwi2WgxbVOuwnAMa++jC1TUpta3+KR1s
	 F4a04NZQ+cC0LpgRaZHnEcS6AutrdDB4rWnVL8BVC14rvcXLgM2ri9Zb/biJYW2vK9yy6
	 WDMGAy51E2YyrNfJ6ZhzXaj21DcQUqPK1kUMJ4QtQxGe0/ZVJyZFjTAP6n4uvbIpssA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160528;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=RmpUJVx0YReYdUyAwuifWCn8tJ1V3dPlxIIX+fbncrY=;
	b=bMvUz/ctALpwoaoSIhXn0OU5S1QDKIxUo0kaSidO5j6oYs4YBHi3Lz/v4W6XYe/oA1bB
	 Ks9DlqTDi9n38WNHMr/Ug5nZg+1Es9jBqGbMNq8ogmUXiv13ETEWFWx1CjZ1oPVG5T7v0
	 Gp7VrrdiRtScQjvDcEp5CaBH76Mc/Bm+kEalwVb7KZmyKzyyNRI55kU2KOgbYUyKCaGyQ
	 JDlpgFkUkzqSwU3DJ2/3SKw5+fkE+SuvGFzCyKsEPYanEuBs+1OyIeIjaCsMD+0X29qVj
	 1FyM4OSmQRUeEbM/I8atKKcaQrOOwNC3nqtZx3Ikq6RNE4ZEC7Utb0qF4ZkRySDWirQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KJpZoHQ7;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=oSiBqrF1;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CDAD606A31A
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 21:28:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CDAD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KJpZoHQ7;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=oSiBqrF1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796160527;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RmpUJVx0YReYdUyAwuifWCn8tJ1V3dPlxIIX+fbncrY=;
	b=KJpZoHQ7NyJIObCoHFszN6h5jNPITWYSaiuiEHmoM4dIc8FoA+O9byYUsXbk4h5zTQ1L4J
	CToR2Oma0rlKKZdP+Jsb2p6yBcwqUAWFJ5A0dojBjMrVv+OFSdzV+4eAqnCgIbxze+qWee
	iibJ6u0oxOeldrNd1PJnhzKiFw7ogfs=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-124-doBjNZYxPNyP9pNYOEw7Uw-1; Tue, 1 Dec 2026 21:28:45 +0000
X-MC-Unique: doBjNZYxPNyP9pNYOEw7Uw-1
X-Mimecast-MFC-AGG-ID: doBjNZYxPNyP9pNYOEw7Uw_1796160525
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-48e0461e040so10403030f8f.0
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 13:28:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796160524; x=1796765324; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RmpUJVx0YReYdUyAwuifWCn8tJ1V3dPlxIIX+fbncrY=;
        b=oSiBqrF1MyJ3GVgAEcE4cQTcAm5BzGqIF+iDV5rKt5v2QMSk0CzZ6Q9NXR8fmDYye3
         iED0GegKUH1UqVOrBxpNhM7iSkmnEU2lv1ibni+gX8r8qOjVo5hBnlm8Z99VWlZ/+TqM
         d1DqfMoodw5LJB4EyzUsul2A4bIalLwNAnDoZMZWtQ7l/QvKAUcQ6zON/8xB1iEL7X4K
         bwwWKg0DNUDrt5W+rV74Ez8jz0A8rbirMo//iAsyHjJz1r722wWHWZdYRAoDzxBHIWpN
         pbajK4dUAXlb69gAYtRxPO9Dvnmp/V9qdbZNZGoo1S9I/lc9ZnWAuGVTiEpn97uBLXhA
         KbXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160524; x=1796765324;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RmpUJVx0YReYdUyAwuifWCn8tJ1V3dPlxIIX+fbncrY=;
        b=Fcjgkzx1L4IP0VtpW7TPCzblNGZbuiq2zMMahGwwzDetEXU7azjFfsm69ciBSC97NZ
         FiS7/+pPYHtd+aSYX5g+H6w+SEIgGG8N94kfoKIxMGJHGUn5u1AMYq9xdd2jIx7VMDEz
         t4K5eYEtHZKLx5QGLI1lkHnG+4DbHep+P3Nab49UJj++SyR83tGtKA9QCXx3x7xdbYhF
         nG2ZU0uQccFtVjfISP0VSrqxQDqSWwCIAWPB1kPkUdM7e8/f6fhErjsFwscXJSGxCmfi
         EfKxh9j3+n4Q2jE5AYo+94AMWdHuCyZJrAdjBtYudS7Z6ZxxlSt67O+nmax9X1ZIiAsG
         o5cg==
X-Forwarded-Encrypted: i=1; AL+hErH/wgVWNx0Ujw+9+ArBtVhSAu9oSZu+/LaJUJXj+X9ojb1tU4NXSCkeRlA1PYJvrB0j0yIlZbE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+JI3SSyCL+NmksyLsUReSTYPHe6dX42qJnj001y0JiIVUX5bAR
	MMafBDTWWrWU6o4IaH7Xb7bLZ0vS8Z0n21e9LKWIQKIQvio8n5Zr0SEbJo6vNvzyF7KsbCv/QMl
	BRApeZG9Xfx9GfqF/4X0HSq4lNhq5KZ0wVWE6lVA7TqnTO+MdwQeKt2bcBg==
X-Gm-Gg: AZFdTZeROalJ5je7+JEvzPV7lfZQpwF/C0GkQdigwLfloIF7/Pg4/Nk7d0mfGbd9pvv
	O+eWMqcsQBnQUQGX6bQH+eDUWioa72i3pVSHhV5vsVSH1kt/MXrkHWModLTD1AExrbdCASFEAn4
	NAYa2476v99XKxJFttHyy46aAn9xpBZKRs9+PrF5nlGxZ9pS5ggADaQq8h+QngkvATI2KB2j+Gd
	qbLuR12aSv+BDIrbliD5g9wCFg/ilQYC8/dpp3lcZFuzcL13fkfZGwJ022Atmy2+po3TjKbFBk6
	az9DL6N3w9JTn/dNY4rfP3yQTOdBU5gYTgrf6N9DXsUsEJA1OtbYWkjTa1tn3HXzjrP+jYyA/Yq
	mYPsVUc+PmXLjjuwxqaY26QDw87FPRFC3vhwfkzpl3MWGVKiFUCQ8J5OzE5UNg7jTksh3TohYWu
	N4p89c2EIDHtnRuKlaTL1wxgEE8Z+kPfmeQNBJcjOWlbw=
X-Received: by 2002:a05:600c:5395:b0:4b1:4017:c4f4 with SMTP id 5b1f17b1804b1-4bb8880ca2fmr749026855e9.20.1796160524577;
        Tue, 01 Dec 2026 13:28:44 -0800 (PST)
X-Received: by 2002:a05:600c:5395:b0:4b1:4017:c4f4 with SMTP id 5b1f17b1804b1-4bb8880ca2fmr749026685e9.20.1796160524163;
        Tue, 01 Dec 2026 13:28:44 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906640a2sm638899055e9.0.2026.12.01.13.28.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 13:28:43 -0800 (PST)
Message-ID: <eb393b07-f5a4-4c75-8069-0f1729c3d511@redhat.com>
Date: Tue, 1 Dec 2026 22:28:42 +0100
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
Subject: Re: [PATCH net v2] udp: gro: do not match tunnel-processed and plain
 packets
To: Aviral Srivastava <aviralyash27@gmail.com>, netdev@vger.kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 willemb@google.com, horms@kernel.org, stable@vger.kernel.org
References: <20261124013823.96835-1-aviralyash27@gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261124013823.96835-1-aviralyash27@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/24/26 02:38, Aviral Srivastava wrote:
> diff --git a/net/ipv4/udp_offload.c b/net/ipv4/udp_offload.c
> index b77ae2f00c62..a9368a6abde2 100644
> --- a/net/ipv4/udp_offload.c
> +++ b/net/ipv4/udp_offload.c
> @@ -723,6 +723,19 @@ static struct sk_buff *udp_gro_receive_segment(struct list_head *head,
>   		if (!NAPI_GRO_CB(p)->same_flow)
>   			continue;
>   
> +		/* encap_mark is set here only if an inner network header
> +		 * was parsed (UDP tunnels, IPIP, SIT, GRE, also when carried
> +		 * over FOU/GUE). udp_hdr() then points at the inner L4
> +		 * header and the network offsets describe the inner packet.
> +		 * FOU/GUE carrying an L4 protocol directly clear it and
> +		 * leave udp_hdr() at the outer UDP header, as for plain UDP.
> +		 * Never match packets across the two cases.

The above comment is way too verbose. Please condense it in at most a single
line.

/P
