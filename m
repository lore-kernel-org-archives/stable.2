Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796623056;
	b=qUM/U6ITz47pU1+UOPtPonhxC3KD5cc7K+DYcpJCA1YlhXqPGI5xcE8vLJuG2XV5+lql
	 r5jsQXzdKSZNUnyIX1OVAIWIMqIGlYXTUjwUG6qOkZwHXdxoadNWsi607qM8jAUZgap7m
	 Mfd9xxiA5LkY8G3HITvMzfXoC9HiKHDwhUu6SKQ9An0UhTEQUd0GFQzL1uOhedhR9/hg+
	 aB0P4oLuatJDel/L5ZUypcT97FUT6Tciproox8F+6kFAuiwWkM/cudquUwIkix5hHKskL
	 PgKEtzUS3U+4JGVM8c0ql5+X12HqGuiFCmknvZ1WsElNKAdEQ3i6CsDJAthi76c+RTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796623056;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:CC:Subject:To:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=Qs1E2+m1imML3P/4TQrW/lS5whJ+DZS6yMWCY8M6P1A=;
	b=e1/kt1Bw/zxDDwn16I0W+aTzLCstFTHAxpU5g1MrRlAqGNyBlrpYuEPmmGYTnfoANaeT
	 b+tkR+OaYkxcXsllETo7Qm4hEvmSb++GccxXa31xhWLkKxmmPPj/xgruscDq0D251Tk0f
	 TH7qLecoNk1dQfvWyqhUVuw+G1T/OeOjjSjCGH03Co3oidgUldpz9jGFnTYyg4hzQqvd7
	 /x0ybm73BtBZV7/eDAXzh+J/9+qb78F/xImJMqKcBfg2NdaCLq22mtxbQasiMPcjsK/TV
	 4wQvOeCsxIduDK/v7AmzIEGM+JnpPpsqsWC1AYeCuoPD6JA9PMt7oi7foAI/OSuadiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=k2jhHqD5;
	arc=none smtp.remote-ip=113.46.200.221
Received: from canpmsgout06.his.huawei.com (canpmsgout06.his.huawei.com [113.46.200.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B5A9606A31D;
	Mon,  7 Dec 2026 05:57:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B5A9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=k2jhHqD5
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=Qs1E2+m1imML3P/4TQrW/lS5whJ+DZS6yMWCY8M6P1A=;
	b=k2jhHqD5fIMQ0bTIKbpGmUU6eCpAvNjP2plvNwNGEibBw8DmqWi/YmSfzyJhVMx8+KpvtsK2t
	gJOaB1RQSpMVKlTEH+NrB8b0u4YwEbD8EW+OOaQd6H0A1lClgKKkEOE9gg1XnPlDY9zxmwzVydd
	YxjJTnOG+dS7nnpj0VUlXpQ=
Received: from mail.maildlp.com (unknown [172.19.163.0])
	by canpmsgout06.his.huawei.com (SkyGuard) with ESMTPS id 4jjWYV1vX6zRhRy;
	Mon,  7 Dec 2026 13:55:58 +0800 (CST)
Received: from kwepemo500018.china.huawei.com (unknown [7.202.195.199])
	by mail.maildlp.com (Postfix) with ESMTPS id E6EB640537;
	Mon,  7 Dec 2026 13:57:25 +0800 (CST)
Received: from [10.67.121.233] (10.67.121.233) by
 kwepemo500018.china.huawei.com (7.202.195.199) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 13:57:25 +0800
Message-ID: <78a075ba-2810-49df-b9ef-b12fb0708122@huawei.com>
Date: Mon, 7 Dec 2026 13:57:24 +0800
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
CC: <shaojijie@huawei.com>, Frank <Frank.Sae@motor-comm.com>, Chukun Pan
	<amadeus@jmu.edu.cn>, <netdev@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: Re: [PATCH net] net: phy: motorcomm: Take the MDIO bus lock in the
 YT8521 LED callbacks
To: Praneeth Balasubramanian <praneethb2002@gmail.com>, Andrew Lunn
	<andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, Russell King
	<linux@armlinux.org.uk>, "David S . Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>
References: <20261204184945.1687040-1-praneethb2002@gmail.com>
From: Jijie Shao <shaojijie@huawei.com>
In-Reply-To: <20261204184945.1687040-1-praneethb2002@gmail.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems500002.china.huawei.com (7.221.188.17) To
 kwepemo500018.china.huawei.com (7.202.195.199)


on 2026/12/5 2:49, Praneeth Balasubramanian wrote:
> ytphy_read_ext() and ytphy_write_ext() access an extended register by
> writing its number to YTPHY_PAGE_SELECT and then reading or writing
> YTPHY_PAGE_DATA. Their comments say that the caller must hold the MDIO
> bus lock, so that no other access to the PHY lands between the two
> steps. yt8521_led_hw_control_set() and yt8521_led_hw_control_get() call
> them without it: phy_led_hw_control_set() and phy_led_hw_control_get()
> only hold phydev->lock.
>
> Another user of the bus, for example a WoL query through
> ytphy_read_ext_with_lock() or a register access from the MAC driver, can
> then change the selected extended register in between. The LED
> configuration is then written to a different register, or read from
> one.
>
> Use ytphy_read_ext_with_lock() and ytphy_write_ext_with_lock(), as the
> rest of the driver does outside locked sections.
>
> This was discovered by a static analysis tool: Clang context analysis
> checking the locking rule in the comments of ytphy_read_ext() and
> ytphy_write_ext() (an LLM was used to turn the comments into rules). The
> netdev AI review later pointed out the same problem as pre-existing on
> the YT8521 led_brightness_set series. The issue was not triggered, and
> the fix was only build-tested.
>
> Fixes: 355b82c54c12 ("net: phy: motorcomm: Add support for PHY LEDs on YT8521")

Thanks,
Reviewed-by: Jijie Shao <shaojijie@huawei.com>


