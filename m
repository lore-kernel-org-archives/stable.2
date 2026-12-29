Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798557978;
	b=CDPNfgrC/XjabTP0/ZTkUsWBiyFY0tYN1UyDxFG+p3ZRVXUZ14sqIp7EQzSOL5cv2Nlj
	 L/wMkZXC5mgNy1tx49KjrXzVhD50XANTVJnsMJDyNE6W4W8ihD/Ns+f11pMqvft51pCuW
	 FtMvENVgFuEXm1hK4IumAhUUO4OvaloW1Tz0Y88KmjbjqVH/DpK0M72I/A1tKEDpwblAM
	 N6XmyZvf8XKvFq2C0vom+CHTZ+tfjO8vXQumofTxQMMoOITfCp9pBBZ9kSNlfXHi+gZpo
	 jPkw+5upED7e3/KRU8PXlOz7hGW9zBww6QhoRPfcTY+KiZLB6XO+zJQrQdoMcz5+UpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798557978;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=EDKNHpcpbemLgkGGmVkD51SxrBP2BBni7VS8vVuWW8Q=;
	b=hSuMzQ1ePjmg7gEQ+WtBHBgd1UsU17eoO7jrnHy4z4sP/b3G0FkJcbM2vrzo9GOdH+ha
	 BgIqjv1N0j3xaV+13o1EdxR9NNGCDp/DdV3zcsTQPujKd9iJHxyYWWQC3X2EX4N5Qy08n
	 W5lL5tEdMRJMZu4XeE1NR26U5gv1Mplg7TlcbqrDOIrqhHAl0QJJeJJtY6u5u9UPQ/4hZ
	 ACXkyfIpHN1uMsuYrgY90RsqNjTwuuAbGdQJOfIoptLujCICurJuDpQ6qiHv/6/RU8F/D
	 /wUfq6bfjdbm60xkcfjo2JGTEjSOjfepSW4vM/y/ot9S0jgaCp0EvbNBueL1PQltUag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=G+ceceAe;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCC82606A335
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 15:26:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCC82606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=G+ceceAe
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso42166305e9.1
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 07:26:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1798557976; x=1799162776; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EDKNHpcpbemLgkGGmVkD51SxrBP2BBni7VS8vVuWW8Q=;
        b=G+ceceAebapvSLDF/Ce269ZfzY+hBK9DI5H98djuvXBTgekIuRbq+7xpKYQoUx44ek
         J6oxltm7jwHAUc5xe/IUjvo5BgYs5CVkHU2nlAp2t64ynk+aauGkTZil5A+6vOlsI49W
         anfUzTzud4SbWYiJ8bpoCYNmEQHrhvqO0ECd+IWJ/7shIat1PXDANmtmo9X2EX54eT09
         q7E0nyaD2+ulMufBkawIpeWkh568ND3FziQi057xKL92hkOaLgdDUBiik97SXdyVlxFQ
         66j0YP7u6q1FFoO/WEX82elgG01e8RWzzO+jaXKOoLVjxv8VnFnn+CQS3fhtqZRfed+Y
         sZqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798557976; x=1799162776;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EDKNHpcpbemLgkGGmVkD51SxrBP2BBni7VS8vVuWW8Q=;
        b=to/IrvHaJHc2JQ6Vf2WAPdQXOFxtWDtunSdc0cH6E+irb5bJ9iMdZIqvw52Xoa8LTA
         PaA2gmtbDUp7UlEZDWOIws+B7tDWw9jnoSuZpvXKtkcKH3cxUrQ7qCjycQ0tpfXdmfWx
         Jkqyb+KLshTTTXrGotPKn7J25sF81USGySKa7hYft1Td43mG9i6kZKVNKpb9aztV6ig3
         Sos57PMGc72Ev9+0hoJnyCwlOy/oFYoeo0zS3fPWKA9BIAQetVudUZCBy7Yv6fwD7aZn
         EbVBw5jyEn5/FRzIUy1Q8p+LD6/jiI/yYFMqSXAIdtNouvgUaa3ZKWNhYSvT7DJ3/3I7
         u6MQ==
X-Forwarded-Encrypted: i=1; AL+hErENMfKfD1rbBXCqdNyMa2rLc6XJFDySJtcWIcOJqTModmwSp4o+dPdygojI0+onsYUAvuf95p0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGdo9tdPv5Zd56jmKKBSLNO0/eIAT8YxLhiNLsa1CxOVQUV0U4
	0dML3eb61EUefZIgpuYaDfDjAAfohkGw7H+LydXFoWcFDSUj1D9SZzUtOL8CKBukFzw=
X-Gm-Gg: AZFdTZfgHcms4R42E+LGiSRdliu8d1LRVyGftf99yzlOn4/5L4yz9O9RRbm1+DUR5Q9
	zpc6aJFEUsb5wXNqus9p6vklgfQ1gn0+KI+A4zmznIVfnrw2QqjfxHCh0jRl/dPIA0esWj37++Z
	yQU/KUd817zrgCkPbHOfEr0LQ2D0ayyWni6uW3nIdobDoWXa8+4NznL83MbAwJt6kylSioVKF8q
	sBun6uN+Qip5DcKDk/piHTcRisoBpQX6AthO23kWv0sv9T6C0VJfvCdaiXsqUkdC2UmB1DqT+uD
	p3bq7YcOaxiyMyF/IxbR87Pmp7qoeiq63OsLBIyLqPqQ/3R+pApq03t3adDZNnyauu6za+GK9ZF
	yIzrwXsuKk6UpMbxFJ7lr/d0Jvt/BgZ9nQZypmYCdITjJZmQ7ITDg4zbHyD1wgV1O6p7AN/aubN
	P6UJmHDxUA9HCzMoMxztU/pDJbyFcBK4z/iXDEzPeC1T78UteLsdvayJ2WOB2b5Th4G8m7iA4lH
	NUqyM/lhf98PHaZjB3Ap0I7r9kxhkusCKXiNakYwfRgFVztfGls0G1SR1SWgiFgtTOqtyQm2oFI
	NZ/cYVz5pUJFDYMrIT8g3hdVWT6D5l+1QmYWEp4yFjoyDfQWIBnKums=
X-Received: by 2002:a05:600c:4e89:b0:4bd:b7cf:b1cb with SMTP id 5b1f17b1804b1-4bdcf8cc990mr389086195e9.20.1798557975912;
        Tue, 29 Dec 2026 07:26:15 -0800 (PST)
Received: from [192.168.0.102] ([109.160.72.185])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf61d5esm809288765e9.0.2026.12.29.07.26.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 07:26:15 -0800 (PST)
Message-ID: <16aaabdc-44db-4410-8944-9b751d3d371c@blackwall.org>
Date: Tue, 29 Dec 2026 17:26:14 +0200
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
Subject: Re: [PATCH net] bridge: Pass STP and LLDP frames through the LOCAL_IN
 hook
To: Ido Schimmel <idosch@nvidia.com>, netdev@vger.kernel.org
Cc: davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 edumazet@kernel.org, willemb@google.com, horms@kernel.org, jiri@resnulli.us,
 bridge@lists.linux.dev, karol@lacina.io, stable@vger.kernel.org
References: <20261229112549.769437-1-idosch@nvidia.com>
Content-Language: en-US
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <20261229112549.769437-1-idosch@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/29/26 13:25, Ido Schimmel wrote:
> Frames sent to the LLDP address or to the Bridge Group Address (when STP
> is enabled) are passed up the stack on the bridge port without
> traversing the bridge's LOCAL_IN netfilter hook. Only the destination
> MAC address is checked, so any frame (e.g., IPv4, ARP) can bypass the
> rules configured in the input chain by using one of these addresses.
> 
> These frames did traverse the hook until the commits cited below. At the
> time, frames accepted by the hook were re-injected to the Rx path with
> skb->dev set to the bridge device, which broke the kernel's STP and
> lldpad. This is no longer the case since commit 3b2e2904deb3 ("net:
> bridge: fix per-port af_packet sockets"), which made the bridge pass
> such frames up the stack on the bridge port.
> 
> Fix by restoring the original behavior and passing these frames through
> the hook, like the rest of the locally delivered link-local frames.
> 
> Note that BPDUs and LLDP frames are now subject to the rules in the
> input chain and need to be accepted by rulesets that drop or queue by
> default.
> 
> Fixes: 56fae404fb2c ("bridge: Fix incorrect re-injection of STP packets")
> Fixes: baedbe55884c ("bridge: Fix incorrect re-injection of LLDP packets")
> Cc: stable@vger.kernel.org
> Reported-by: Karol Łacina <karol@lacina.io>
> Signed-off-by: Ido Schimmel <idosch@nvidia.com>
> ---
>  net/bridge/br_input.c | 12 +-----------
>  1 file changed, 1 insertion(+), 11 deletions(-)
> 
Acked-by: Nikolay Aleksandrov <razor@blackwall.org>
