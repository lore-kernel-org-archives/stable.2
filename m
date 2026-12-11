Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999506;
	b=BdS5DG7+bb81DgptCO0EJxXLdWZpQ0X9XDTWCLfPvXPYrKtFTBbwtkTF3DWLtP3E+vkf
	 D5lAGur+aybCipRfHtt9drW4fZmWKwNmzRyzWU8ajFkZ4WYo6tj6w1FVOtx9WRX2/mLxh
	 Zc3naWQGYZ5vZOudCx2KE7+gZp9pyi8xYiXJOGu7uTgdD+FBQiaw7ndE7j1l1Iv7rqDIJ
	 JNh3Xu2kD6oNZPzgTjsHt2MuE99JdaGihRPTot1JERmK8ruAu7jvMX4R+TyTzUg1vkgba
	 wnEUgpna2hJy7hZ1+TjKOALlTXqyivn8euIODRJbIWh/cJgoHD6Auw8Dh/Y7tA2fbPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999506;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=31beIg4OkmLRCPaQe6echI49vbde3gae+I/4GjDbfvU=;
	b=mIrH/YtOWFgrfjd9w9lkGvNuKfvCBCG6msWUL95HSCE33v0IpIQmJVEVGafba4pVNWBf
	 d0nPomI/etDV2IeG4OW9b99M1dbCZNrBdWy0cuqpkwHJ+xhZRTe2hBy8El2b6MAWZPpJ4
	 HSEyl1yYZLGOkHc1QzoYueIH/OTZ0Gp/7m1IDdty+wItI1UPdzSx1VsrRE/H+VYkJQfqO
	 0v1MSps1QOIsh8VgaOJPP30ubyszEE24XnOuSoPZXK04bSJ/njmIOu1VCnDlAbUFcN1Ct
	 ijxWAss0CNYSuNeYYoYik02NZwBvG3gd69cXR/EuMWsJ85xF+ZqfYNPu3gZOimGbxbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=1IgFy2Ox;
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3ACF606A327
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 14:31:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3ACF606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=1IgFy2Ox
Received: from eig-obgw-5003b.ext.cloudfilter.net ([10.0.29.155])
	by cmsmtp with ESMTPS
	id c1QLxXBG6V16Ic1ezxMcnl; Fri, 11 Dec 2026 14:31:45 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id c1eyx2bE9hDA5c1ezxXvfl; Fri, 11 Dec 2026 14:31:45 +0000
X-Authority-Analysis: v=2.4 cv=DLaP4zNb c=1 sm=1 tr=0 ts=6b1c0951
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=KrGXPzT_9_ydQCK5TTIA:9 a=CjuIK1q_8ugA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=31beIg4OkmLRCPaQe6echI49vbde3gae+I/4GjDbfvU=; b=1IgFy2OxzRbWzqadNRqHPGnN1h
	LOGJvIuHQG8u5tsFG0pBunBGLSH0IFdezG5sI7N92uTUijzExJLu4UNzy7ru2jUc5MBDv9rBMkHed
	JaK+PsfiWerqFJhm2cbbHpkN7uDTE6C9nNaiQEuEbZdehkIaRTP5vn7whEpZDa4clA093UV7nqgHn
	B5lD33ipblHk3kqjBRx/XLYXvMfkqX+2ZJo2Q5XU3zHBW0UdB0pfE49VcXfRM+0JT6VJdzVq2kVmm
	Klx1wioNbBzfu26HSPi1307fFJP7NQEA09siv+9fZ1HAqgilwkpjUqDVdoDTh9QXYP1MQbaZuZF3S
	jMEYS+Wg==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:58248 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xc1ey-00000001adA-25JC;
	Fri, 11 Dec 2026 20:01:44 +0530
Date: Fri, 11 Dec 2026 06:31:43 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Rosen Penev <rosenp@gmail.com>
Cc: Jean Delvare <jdelvare@suse.com>, linux-hwmon@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 2/2] hwmon: (it87) Fix the pwm4 to pwm6 automatic fan
 control attributes
Message-ID: <cb0e2d63-ac9e-4187-9166-d1fe69953973@roeck-us.net>
References: <20261211042431.787217-1-rosenp@gmail.com>
 <20261211042431.787217-3-rosenp@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211042431.787217-3-rosenp@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xc1ey-00000001adA-25JC
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:58248
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 59
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfBZToLfZrxyOfDjrgLu2psyporAfC0h4xrmDAAgyHZiTDvhgA5MBT7yqjt/RjclRFW7tYw2hLtTerAw3tsIZcjwQHm/GR2oQryBkjKsidz5KtxroYx3i
 4HQuoz5YaalMNDH6mlZDMp4XDbCEYV6yt7S4MNlvLzOyW7cHXlvg2GxGKjGPyFQlQmmAijXpTXM0IoK/fzyy4QlghZeEK9FODXhH4cpOu+oAZr/4O+iwvzCe

On Thu, Dec 10, 2026 at 08:24:31PM -0800, Rosen Penev wrote:
> The automatic fan control attributes of pwm4 to pwm6 have two bugs:
> 
> - The auto_point1_temp_hyst and auto_point{1,2,3}_temp attributes all
>   pass channel index 2, so they read and write the trip points of pwm3
>   instead of their own. Writing pwm4_auto_point2_temp changes the fan
>   curve of pwm3, and the pwm4 to pwm6 curves can't be read or changed.
> 
> - pwm4 to pwm6 have no auto_point4_temp attribute, but
>   it87_auto_pwm_is_visible() maps their attributes as if they had one.
>   pwmN_auto_start ends up on the auto_point4_temp slot, which is hidden
>   on chips with the newer automatic fan control, so pwm4_auto_start to
>   pwm6_auto_start never show up there.
> 
> Use the right channel index, and skip the missing auto_point4_temp
> slot when mapping the pwm4 to pwm6 attributes.
> 
> Fixes: 2cbb9c370fe3 ("hwmon: (it87) Support automatic pwm control on newer chips")
> Cc: stable@vger.kernel.org
> Signed-off-by: Rosen Penev <rosenp@gmail.com>

Applied.

Thanks,
Guenter
