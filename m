Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709735;
	b=DcLuMKdXIPSPAKedYMKLqLLigAXj1QDR2I/5l1BzrtXxXrtsYj2MHrHYsBvgF1J/XXVR
	 EiCApx5SI31zMu2gf7atc355fJLCeEi9T80X+tNZDesNap+m3U72DbCZ37veH2YC0gtHa
	 73X/AqztsL3eHiQXIHYUE/7i23wuNZpejLuf5LNclIauBcMUsJcH70A1WMHK6ijOTvslJ
	 6iJA+fsJW3qGATUCCEGKSc26IhhxmMhGlau9iNBXIb3iwSp60hPXVVFi65gpvFdzT1Nbt
	 d9tO5GBTVAs8TDKy0XG6kguUwh0/GVdc2HqdCVVvyUWTNgI6vKZCIIjdy3Hc+pbzaAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KqJjstpMURinZ7NMJYXSgQxXx8x0JWFYSEeXebT7LMo=;
	b=Bi8ObUtr6LmXPVi3O7DHNwfOK8BWg7IIy1P1zx9Umg1XZH9CAwsL8f2pQhw8v1OC2sWl
	 YtHApSJ3Ievv3vTWlWJHjqA7QeWq7JVx+8qVmCB+Gfm1+EDwlwobxxbL1qib/wfhqN2DE
	 sfnlMGZhnPaFCxycY5yl8muFGSq80TsoFC7FABQCtQpaQt+MM1H4OpP5EvrBgAG5w411g
	 vnpep9U2ZbU1MxtPkpQ8tAOWcoZJpTSgv/auo0cmKCbGrhFdU6TTL8n8R7Cpn/FWy+V9v
	 mnCb1/MPnp90nXmAib7LwCBt50EKT+4kUt7Zy1CKfO7U65gfoRbt9k/r4Llw8FFsidA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DNr2XuGy;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51D29606A31F
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 09:35:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51D29606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DNr2XuGy
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38431138772so9413073eec.1
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 01:35:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798709734; x=1799314534; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KqJjstpMURinZ7NMJYXSgQxXx8x0JWFYSEeXebT7LMo=;
        b=DNr2XuGy7YxHT+QX0JMQJCrOqRzKnhhq1R0yAyiBVxAMdvNgSDbYAfTon4eItV3PwC
         J4P2JWEqdVySpwga9HzAgJy3vhTE+ZaZH/HpmG7M+OYGcWa3AF+mT7GMeqDRxZuSIhZM
         73Ls7ZjrDbTNBZ0J1QocHunasYctkRx0XMlXZCNxigwmZXqVV2WL9rRw6NryU4uZ4H79
         MVjoKYZu8InfMviRbsuARuyxdOD45bzIrdhkR56gp2Nz7ii/95bhFJw6yDpB/SAgUdlN
         FsjqI4VQADLT714ORJ3XNezh6PpOAk7Hd2Ir/uxBN+fYpIyjWfYmAMifKYpqOS0goTZM
         8gLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709734; x=1799314534;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KqJjstpMURinZ7NMJYXSgQxXx8x0JWFYSEeXebT7LMo=;
        b=I3voHe0FSw8pVufhfFNO+0qnBxoC1ocHmgfPT7ZSRf+742eOT/WWd5ypjypUrPH0IB
         BQ42u2h3yYl2wtM8sYKXjxfPCWHXkVCKrsRVhPoz27waeKQBVHDUVgsb+xp3LBVA4wSQ
         nPhUsPSwNdJAizOXvDtboCZM9m9rPtUDD6u0N2tUR/FT3tGa+U1lUIoAm3HZSbSAtkLT
         83wCEdxlCa7pl6Mb+Gv6bXJJHRkLD1Gp8uJ0eqO2ZWmuuEFzewkj4mTOh4t34ysCkEa3
         7FqXGPB44eeZ5nYHyEceQFGS42hcBMaFq97yrNMbBVikyyzg4uUTNmNJst9+AuEoF3oz
         cAXw==
X-Forwarded-Encrypted: i=1; AL+hErEVARcz9F+Rl0Qd8q75IBobINHq1dnC7zylSB8jUP65ig002JbQdtCebhG7GAwpEyXVDASUDyg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGua1rfYeXFw1A0CLOz+kcXCUpLVX5HRQvhxipOifM2gOteC5hE
	Jo1o5uRbTpjAm6TS2dzGn0czXQWpT1QXmMYGdX8omBryYImpgrFRD8rg
X-Gm-Gg: AZFdTZeM6wqygYv+fUQHCXBnY446y4525x8Pfb5kKp1d50Q/gPcJ9wppLiguqGAd6uX
	nRA7lthQLhpSb2+//2yKMfRyldI2/bQw1bGQBQR39/9IGhdV7bcXYqIbx608z2F7kiukYJKFJbi
	02Wy1+BwpXLqUU/ifs9YKMXmlIpAne99MS55k04o5FGdy7wGA5r7DNzvv4ph0Une8lNo8zcF+3q
	46vmt29XksJHYU7CWU/0gZFPy0jacB1FdbcFcRochIOYyrBoRxZVL5y4NZB04lXEyKKjdsBbqrS
	4SkdIdUnzO3YwHZEe19S7qIdP0ZQER0/KptK3ACbmRhbOcEd7kEOV6K4KWC+zKpw9VDx7VGTN5K
	e31PSIwQbHahuJgPgzJ0hC6eGhrLjkCL/TtuotBszoTkfzfFagYVnhlRgrhztTMhOegbJ2tgLTH
	v3xab7RrJXfgjXMi3VxgKLCxtnxIPNjUIjFE6JIl4jwd+HQIFuka0Hn5TaPzbSkjt3M5Jl0qbcf
	Wcad95CxA3dWgKUIRBCeVLOWJOBb3KMy1dKVVMO+7TcfyY6RuMtgCpXAHp5t1AheZCDWemtpPfR
	+Kh2gBgjqJzDN/jM23sqnEuktJ5Zhh7Inx1STd6uf7R+3JhxIOrObmZOsv4nNgXM
X-Received: by 2002:a05:7300:f692:b0:38a:cbdb:3695 with SMTP id 5a478bee46e88-38b27896b1dmr45379209eec.8.1798709734380;
        Thu, 31 Dec 2026 01:35:34 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d372e570esm56055400eec.21.2026.12.31.01.35.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:35:34 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: sbfmt06@gmail.com
Cc: Vineet Thakran <vineet789thakran@gmail.com>,
	edumazet@kernel.org,
	dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	fw@strlen.de,
	magnus.karlsson@intel.com,
	netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net 2/2] ip: fix use-after-free of sockets when fragmenting a frag_list
Date: Thu, 31 Dec 2026 09:35:24 +0000
Message-ID: <20261231093524.198775-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229015145.221-3-sbfmt06@gmail.com>
References: <20261229015145.221-1-sbfmt06@gmail.com> <20261229015145.221-3-sbfmt06@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Minjun,

Tested together with 1/2, on net (32e1a4804), arm64 under QEMU with
KASAN and PROVE_LOCKING. One large UDP datagram through a vrf with
netem (500ms), socket closed right after sendto():

                   before                              after
  IPv4   refcount underflow, then inet_sock_destruct    clean
         warnings and a suspicious-RCU-usage report
  IPv6   same pattern                                   clean

Controls (no netem; netem with a 9000 MTU, so no fragmentation) stayed
clean on all kernels. As far as I can tell this datagram already has a
frag_list from the UDP send, so it goes through ip_do_fragment()'s fast
path rather than reassembly; that's why 1/2 alone leaves this case
unchanged.

On the bot's low-priority concern about the 6.18 backport: I checked
both. In 6.18.71, __sock_wfree() and tcp_wfree() are not exported, and
CONFIG_IPV6 is still tristate, so building ipv6.ko there with this
backport applied as-is would fail to resolve those symbols. In the
current net tree both are EXPORT_SYMBOL_GPL, and separately CONFIG_IPV6
has become bool, not tristate, so mainline is unaffected for a second,
independent reason the bot didn't mention. A 6.18 backport would need
the exports added too.

Unrelated to this series: the same reviewer raised a pre-existing,
unreproduced concern about ihl handling in vrf_process_v4_outbound(). I
built a direct test for it (an oversized AF_PACKET SOCK_RAW frame with
ihl=15 through a vrf with a small-MTU egress) on this same base kernel.
Fragmentation did happen, but the four fragments I captured all had
their header bytes intact, matching what I sent; I did not reproduce a
leak. Mentioning only as a closed-out FYI, not asking for anything here.

Reviewed-by: Vineet Thakran <vineet789thakran@gmail.com>
Tested-by: Vineet Thakran <vineet789thakran@gmail.com>

Thanks,
Vineet
