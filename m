Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102193;
	b=XDy7EPPb6NMC1z1QIcVmV2rarfdjGYAINgni06P28TSWHKO7A1KN2xSjrSSGP/dAoj5x
	 mQ9G3Lm8Gsr96M0o4+z0ZXZKZKgi6FwQ3KP3/eDwFDbQ+jSsWhrOyQtXG4T3JGzJk3Zy3
	 xPF+iwmvPUKQ3CXkEzIg4NeIpuudCRXcjO/qwIrmeYjP5zOIjmfxJPb+3bA9asZjR/TYH
	 GaF/Dv1XGJpV+veFqghevrtezXAo7POUng5CNyWA69TadxwROOqkhXTGIjruq+NCxCvNV
	 RiB0nmjahFzzE++3eg2AxZgiEv3Z21vc7voiP3ept8gyofY418ey0c9pH44j437Et3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102193;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=TLqXInH5ai2svoJhov/0TbFjSnerpj8hjCpqP59fxF4=;
	b=OqLw6ktbWasqBHxnIYQ42Qdg00ooVnPcDN2lIOu8CD9nMsrqMYvVptWjccZ+d9oCNE7H
	 ztsgGeqgnjPlixKD2BewYItnQSwAl+BeT73XdY3WGKaFg1EAJGFAa7eOknCwMCBmnC1zp
	 6L0NHAFcBjfIiMHbi1U1RCUiGmevGnlt4un/1VZkGksgITTaUp0slhJqsGaU8kXiTYhrg
	 05Wb1pytB8ofc5jyPKk4F9spqKn7dj8vJPg7tA16vk7kVTGmQ/rUc2MEhDFkLTgZZn6/q
	 rCWBov9lxr/FM+Ik5R0s4IVI6KqqdIumHoSx+yLQJy4qVSieSeldg7eSg4gjqpTAT/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j9bJmk6r;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12BD2606A320
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 05:16:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12BD2606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j9bJmk6r
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8b5c3288e6cso4466779b3a.3
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 21:16:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796102192; x=1796706992; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TLqXInH5ai2svoJhov/0TbFjSnerpj8hjCpqP59fxF4=;
        b=j9bJmk6rtvqjA48HDyxtQDZHDCGx2ls0qz0NksqlD8mebXrimlzfQ85Vw5SVGAQyQ1
         G0Vin8yM29q3nfcStBIVcOoUNEsTJM8l1ZzVrZQg0O8fA+PflUl5CS/DZeku8N5lEwfD
         4ebD/5Jm12Bfgl5QYbxEvkaMgYMGU4J4M7pq0Qsgt0NO5gf9OJC33NtwcStu3QJEzBlC
         Xadd8stTJY2nICaoROEm1o6k4OlCS3bL8+eQR7hv7u7SNhHqlBeWu8q323P5Hrcm2GLA
         UnUcThSNMhXhQsbtS6iX1MpmnHZ9JxdC3Y0w42remeG8EIdkGTLvWS/yZQ8LnI7Ky4Jv
         EGIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796102192; x=1796706992;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TLqXInH5ai2svoJhov/0TbFjSnerpj8hjCpqP59fxF4=;
        b=eYeI44UJxTkT8l4MWsfmJuGeyxs6g4lj6vo2wy+0VMp05WSuv5mjdUnbQF138nfRN1
         3vnBK3WzOzX74RzPTHAsXtGOE1aXXwf+70V8L9arqq+OB6ceOsH80/87jJRTprs9h28W
         E+qPErGfFAy/yR5fQQgn1om1A2UJ4kwTAiNEoGa0RYHMx9iZylmE5G952zxJVBO2+OHM
         m6Q58oMKNoG/uKtmEnKkk35T2fUm+aTsf3NKGrYLbKKQNVqWDFQsCdYGXS7Xzhd9Vsuq
         r7pBOR0UDAsA/VkiTliGCx9TwA07U/ZclfquEfXHW6jiP6bujvkLun+NfvTxbwayutE4
         ANwg==
X-Forwarded-Encrypted: i=1; AL+hErH9iyTalnwg5aKoSadvy+076BpZIcpJ5mt4l/iFFkusDJTJg6LugPLuH5Ivz8jDFiOZNKcq8YM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9+3N+PrUoVYMScjvxPZ3Qf8LqV80avaoJor4l8L0185Vi/iN3L
	fCXu/g+T1w3DgUM6tI+3LORvc73xuo632aKpKlSEgyYp1Mt29vF2RKG7
X-Gm-Gg: AZFdTZd9iVi5l2D3hww0Stb8NyecLYXgp45q8VuXeD+wV1FypRPFqPQGP1viDMl7cMa
	WydTgsowV+U1DF3U49sz7LghZKq4Cv53T1VQPEPyD5g2Bgwv8jzReCs4vuo/XBS5453BTMP4LA8
	Nwtzj1llinya9wrEe67rBMabY/0pf3shtMYGnu7Auf7dXTBNe/SA+7dHUjwMNYvpKC8/NhAjk8h
	LbeLmOskOku/+Sq9U1ffIFuQFMslJMFWqmHrt3YYxag8IHuhKhpw1MTLsVGAOefjzOrDeNObj53
	sCOYE2vYuGrGvXVOaZaWJOXL4mC9t3Dt4YwnaKNtqr0WyLQs2z8BJiLzioHa/z+P95zRqpTQA8W
	sUPPyOkA1NcyCPAvA8N1U+cq1+oHksp0ar977fF0Yz+hOGM3iI8HD/w7BP7Yzvz74EHihz+60UL
	m6bt+r2+jEEFRDqY9wTyUAnnu4DsDKbzG6cy+U4fcaxKwWnQPUupU92yEKCaslHJX2q+7zRZKUS
	nSVm4oLLHSnuO+DsGRKcJXSFo522swcTxFVEorCNvd0/7dsf5XOkT45X4BJWdwpaa+R0qOhqSIe
	pJ6mJQA7iPWLZeEOtZsVpaLSdlNYmVSOMXl4z9diUvt2DLlCKesPdI7IlNVv3JBS5P8w0bberRZ
	3onJKpO83TDK9jxScDmnx2VNN8fkLFWgZtHHk7jShtT9DXWWF3orKNTrc
X-Received: by 2002:a05:6a00:2e14:b0:886:46c:8a1f with SMTP id d2e1a72fcca58-8c87ce317a2mr35397989b3a.35.1796102192042;
        Mon, 30 Nov 2026 21:16:32 -0800 (PST)
Received: from localhost ([153.61.198.243])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8d3ba36fb92sm6314120b3a.46.2026.11.30.21.16.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 21:16:31 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 05:16:31 +0000
Message-Id: <DN9537NXMM11.13Y9QB9S3EIL4@gmail.com>
Subject: Re: [PATCH bpf v4 1/2] bpf: bound arena allocations to the user VMA
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: <fadouse@pm.me>, "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii
 Nakryiko" <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>
Cc: "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, <bpf@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
In-Reply-To: <20261122-b4-03-bpf-arena-vmalloc-oob-v4-8090cdc58ff8-v4-1-d542d1233623@pm.me>
References: <20261122-b4-03-bpf-arena-vmalloc-oob-v4-8090cdc58ff8-v4-0-d542d1233623@pm.me> <20261122-b4-03-bpf-arena-vmalloc-oob-v4-8090cdc58ff8-v4-1-d542d1233623@pm.me>
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sun, Nov 22, 2026 at 04:35 AM YanXin Li via B4 Relay <devnull+fadouse.pm.me@kernel.org> wrote:
> An arena map initializes its free range tree to max_entries pages. When
> map_extra is zero, the first mmap() may cover fewer pages. Fixed-address
> allocations are bounded by the VMA size, but automatic allocations use

Already fixed differently.

pw-bot: cr
