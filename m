Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.181.97.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798152654;
	b=ojQ6obsUelBem4DCY5PvC4CrEfXEUtT5vxzGdfFhZQTSG8jQlpLB/V9nY221atO8mEd6
	 A7wbxR9qtk4HSaSR5glTgQt3vMxV8rIpueVS+IuRlNcsQxURK7ODQ1CSYFXB2N/5h18Gg
	 Mht3NjTdeJ3WDo+nhS5MDEHRM8e9nacmKe3locDZCK+OVUXh+LTwe2hM237VP0hFVfkma
	 2jhFggPkvgy0ypSTxz5HNKlCPBLgD9JS6vJBpFyRE9s8MFJIKomugdwj8Stqxaos7jx+x
	 6JAYcwjzkibWyujjgRymH0PNq2VaBGC5j90vSa2kwLRKIJWPMArwjMnw4o1Q/hhngMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798152654;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Virus-Status:
	 X-Anti-Virus-Server;
	bh=EcfAG9HBRC1vOiMjHDKbYZ4pi6ykb7mQyl34+Ab6ZPc=;
	b=bntypeVWb0xQq0LViku/1ZgZbCtoYyS5ACy0MQ1WnJfV7XH/RpSN1ohW012m+f4EWgxd
	 7QFebg7jsiKPa8NJ9r/AsUwVXn4+bUg+6us9n5/wEkuZgjDUq1G6C+C8wu4Hyu8vPg28F
	 dYetcQvwynCl3Qrhj/PfpnBc68G9CY7R+yanjHCdAy2SCUxeqf7WbFJonTiMX5PbvwNJw
	 JHGdCCAjrbv8466mIdgrErvWWIGfROrxE+wWkUws23CfWtZgY3gXPmUToB94Pm7NrIiar
	 /94xRA60rxNGhiBlPtbuK/kqMOU+HWWGME2sF/0/tfn4LOC0I6ZB8o52anle55+QjGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=I-love.SAKURA.ne.jp;
	spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp;
	arc=none smtp.remote-ip=202.181.97.72
Received: from www262.sakura.ne.jp (www262.sakura.ne.jp [202.181.97.72])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB970606A31A;
	Thu, 24 Dec 2026 22:50:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB970606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=I-love.SAKURA.ne.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=I-love.SAKURA.ne.jp
Received: from www262.sakura.ne.jp (localhost [127.0.0.1])
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTP id 6BOMoBIQ033178;
	Fri, 25 Dec 2026 07:50:11 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Received: from [192.168.1.6] (M106072072000.v4.enabler.ne.jp [106.72.72.0])
	(authenticated bits=0)
	by www262.sakura.ne.jp (8.15.2/8.15.2) with ESMTPSA id 6BOMoA6l033175
	(version=TLSv1.2 cipher=AES256-GCM-SHA384 bits=256 verify=NO);
	Fri, 25 Dec 2026 07:50:11 +0900 (JST)
	(envelope-from penguin-kernel@I-love.SAKURA.ne.jp)
Message-ID: <a75c520a-97b0-4bfb-80db-239a50a4cf56@I-love.SAKURA.ne.jp>
Date: Fri, 25 Dec 2026 07:50:11 +0900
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
Subject: Re: [PATCH v3] can: j1939: cancel ECU timers in j1939_ecu_unmap_all()
To: Tristan Madani <tristmd@gmail.com>, robin@protonic.nl,
        o.rempel@pengutronix.de, kernel@pengutronix.de, socketcan@hartkopp.net,
        mkl@pengutronix.de
Cc: linux-can@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org, Tristan Madani <tristan@talencesecurity.com>
References: <20261224164315.1910684-1-tristmd@gmail.com>
Content-Language: en-US
From: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>
In-Reply-To: <20261224164315.1910684-1-tristmd@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Virus-Status: clean
X-Anti-Virus-Server: fsav211.rs.sakura.ne.jp

On 2026/12/25 1:43, Tristan Madani wrote:
> Fixes: 93a27b5891b8 ("can: j1939: add missing calls in NETDEV_UNREGISTER notification handler")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tristan Madani <tristan@talencesecurity.com>

I think the Fixes: should be 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
if we want to apply this patch. Actually, I don't think we need to apply this patch,
for I am planning to submit a patch that waits for completion of destruction of
all struct j1939_* objects before module unload.
