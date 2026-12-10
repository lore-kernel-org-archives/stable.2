Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944889;
	b=V4sm8C+KQ8z8k2wP1wrn9RYHUE9lwIh7DoEtCCafqzrlPP7v2Ql4NlGgFpU+qpQixBzd
	 jtnNI5UQQZnNpf/y+dWiseX4Yu3P23yLfhq7QSPT5mRExFqYKSUNJhsMOltQEVByc+J+X
	 S4nuTYmJY1FK1VEa2xH46Re0wBAL7GfM53Cym1rYeGx2H43qCgRN4P8SXORuueFE8A6Ff
	 beEk+WVNkOBkJqPK0hRS4pO7z/ODXHW1vq5LubeNW6cKGXTFvsJdRIb8LPynbzwX4+LyC
	 Tr4Xo7dZuEVjh19FwEuMEMvRc53kFJx9q9qOoBVhxRlrRYpdU4jSL0N/45A6JIr1O5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4oRI4kdL/HdkC/Myiz7GcfPjDjUMCW7Ut0CBZVWLQVo=;
	b=Iymq07Y/nfujQCC5Zuu59FcnbPLiLKz1jqZQdIbDkaFzH+iYrclJAbbjBdSKRNav5xxr
	 Zkp0L6Wv72N+ga5ttblGa2lSvkOtd5yzDgHuLRyVCDsEntgz5egvjpQHFLGOgu3F3kEci
	 GUJJIixFdvleAAOG3evBLEI/oX4iuB0GlcOxocdEFe/R+MM1oy7E/zJE/vY1tXPd7LDFC
	 /AGzOMD9pj/ndCiANg6Z/CTbt9Md7sX5oy6UJcVkhZgeZB+OkJ8uKUJopVTrkIJu+5rDx
	 9OxY49lw1T3kE4uuWlY4fFwNaqpjQZ+pZq8TRWezgvmx/LTHST1ZY9nZpwzwShtajKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xGjlID7D;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 419C1606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 23:21:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 419C1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xGjlID7D
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-49d611f6938so19244f8f.3
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:21:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796944888; x=1797549688; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4oRI4kdL/HdkC/Myiz7GcfPjDjUMCW7Ut0CBZVWLQVo=;
        b=xGjlID7DA3GwMA5j6eO+bF0BzADs1NItchsxC3zB2H6SkAPQR5z0UsfyRsrz5Av36r
         vrh32YVtboFeDVcH4gbWpcPFtgedq3wQWMLvTt92mn3+6+Igm9WgGCuH6HfGyoNGhZ2m
         vdn5SCbyZ2pvaWiF2kpH+g0csnBKPMLeMIi9D/046iOi8LAqVKunJbMxgX4U8rZUTv0N
         FNJsUJgX/cJQgQ3g5wF70K6OhLaMcpIzP28AC4ly7JbOM0gBoY2vfRiDgrg5GHvPZG8A
         gUh2cJaJTNRIMzbmAUflE282A0DFqH20cIKBLqV29oFDHUWBYDXFFbTIdHdqHzRBARJF
         so0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796944888; x=1797549688;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4oRI4kdL/HdkC/Myiz7GcfPjDjUMCW7Ut0CBZVWLQVo=;
        b=JQ/BfxHR3yVjSJfTWaAecLQKkICjb+DcRfw2IjM7sDWlBmn5NIEeqT5wCTxbRx45Da
         jKbLrd1tBTREcmC0kC4YbjZBILuJ8oH1GEnd6/+gRfjcU7vYk0vTfC0iDufKpr55Iu0G
         RHMndsjkkZTVqZw5BdjpslmEaOOi97qNUaZaW0QL6wprNvzaBiCDlXwbS9RI2RChkFW2
         xixzKjs12sKzS7lGM7wtrj8giJkx0h18riuPutUMTO9kGZ6xJTLr837LBQd1HFWNnifT
         8R/pnW+gPZ8jxHe7FgmkTxLuWlA18rGZ0A9h4NBJmExpHaU0PrPXFeBTxjlSnaWvIDyZ
         vbVw==
X-Forwarded-Encrypted: i=1; AL+hErF35FQsEu1phzoN7Lk57B1bBoE8puxb0Jxv3huxvBlum5hjz9U9fLk85o/t2mBB37CA/uOfYls=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5cEmquAUZeL8B2MTQs//6boJvWRD+95QsyiQzOfjCoPeHwaD5
	8lmXV3i1Vi52oWp8i23bSi9wJkAl4jZHj7FEZwfUGgYjqDKcS6f5dDPe
X-Gm-Gg: AZFdTZfL0DQ9QUlMl3CNRp6QGiboVe3QaZpyEb/wfp5K3PUf7UFmh05AbDL7rd4ywNE
	nKR+K7McUR0o01XO9DjnNtnhb1OdDbd+aR40qM4oO3FCuX1YGoZfkwYiqf+UTc8jk3xtnT5wdfr
	l+i5dXdiYugj8u3AGTPOptPZi/y5AbUbhZPjUjodJ/Kh+r/GmGV7V+k/sagUGutzyGTNd+/UlhB
	xVkdl2Uk1ugaZncWCKR2TaAkv0CSwHrwBd3Su4/7lamrANlsglLbjd1nMr6xSPv2MV/JUECpKBE
	7XunAjgExWeoyDDUcoAAILwDBdOnCTAgxajryaloXcnM3s9qEcUjLzEaGdX52D4VbqICdMphmCZ
	jDAB3PE45yx5vJ+9f72oWUbqlp+DxLAR3Jb8FL7J8bf9gpDaN54xL0k1rggBAs2Ko1C6iqKJL5c
	jCfRqTeESa5V/S2zMZxM5iTTrmOKbYq/8yla3aETEN93FRlKug65qZl2IpKlSoYV1LwUpF5YK6E
	crecLyQPUh+O2qbS65BhRS+aF9QV9gAI+LCKYVkytHAmHVntto6gqdzYzrBuTDNGTJcYKZHxgNh
	Mkd3zEAlcJGHXR1781nypQ3QMBpW9SAnVAxZrwOoFaXv5S3Xm+4gglSyP/d/hk6Z4FOhxz1jJEm
	g9Frxb+Do/BCLi0dIGn6YiqfWgGovMzUkXjYYuC57hn3ZgogNBJqE/u8wUcjKwAkWdgRN0i4Oj+
	tPyIetsFS9o7LmrP90vQT0WEfrDZH+JvESYRXuHHSj7QlkaMk=
X-Received: by 2002:a05:6000:2dc3:b0:48d:f4e6:7b2 with SMTP id ffacd0b85a97d-4e33da1787bmr1234863f8f.3.1796944887607;
        Thu, 10 Dec 2026 15:21:27 -0800 (PST)
Received: from ?IPV6:2a02:3100:67b0:d2fc:6cff:2223:f7a:b1bc? (dynamic-2a02-3100-67b0-d2fc-6cff-2223-0f7a-b1bc.310.pool.telefonica.de. [2a02:3100:67b0:d2fc:6cff:2223:f7a:b1bc])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342fc23f8sm1474336f8f.51.2026.12.10.15.21.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 15:21:26 -0800 (PST)
Message-ID: <f3b8a801-6ee2-42a4-8cf2-e06ceda6a3f4@gmail.com>
Date: Fri, 11 Dec 2026 00:21:25 +0100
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
Subject: Re: [PATCH net v11 3/3] selftests: net: hsr: verify segmentation and
 ordered forwarding
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, andrew+netdev@lunn.ch,
 willemb@google.com, shuah@kernel.org, kees@kernel.org,
 petr.wozniak@gmail.com, qingfang.deng@linux.dev, fmaurer@redhat.com,
 luka.gejak@linux.dev, bigeasy@linutronix.de, xiaoliang.yang_1@nxp.com,
 skhawaja@google.com, liuhangbin@gmail.com, stable@vger.kernel.org,
 sdf.kernel@gmail.com, lukma@denx.de, fmancera@suse.de, danishanwar@ti.com
References: <20261207213652.1989-4-xiexinet@gmail.com>
 <179693874679.3148.16785131524602559735@kernel.org>
Content-Language: en-GB
From: Xin Xie <xiexinet@gmail.com>
Autocrypt: addr=xiexinet@gmail.com; keydata=
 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
 sNySbH3veZ/55EtlXA==
In-Reply-To: <179693874679.3148.16785131524602559735@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 10/12/2026 22:39, netdev-bot+sashiko@kernel.org wrote:
> Is the order that verify_udp(..., input_order=True) checks here
> guaranteed by anything other than timing?

> Is one second enough for the cutoff phase?

Both are timing margins in the test, not kernel behaviour. I have not
seen either fail, and the test passes on the netdev CI in the normal
and in the debug build. 

-- 
Xin
