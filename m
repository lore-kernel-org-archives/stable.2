Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.99.251.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479651;
	b=UKiM9eRLgla0WEeQ0yhGVUQSuHY8K1nMTEavkPqQua1QkR/Y34cqcOqZdaY1dn0/+i7S
	 8kQQMaDNVisFlFSX2OrHtxr8HCR32ni1NJW1xtB4kk/uvtLiqITUHZdUxG4GvaXekA1Gb
	 ACek/DZTFSbIZGdsP/Blzr0NJFQK71ukGi/qdSe5767zDYoM9QWHyVAeqFx3mkSdQi1+H
	 EB3VHlGpy0ulcLK1ElG5T255YsPRqvJfMQv+zwaxsVEsDsR+1Fnb/pEZbAv7B1ONLASVG
	 XLgXC7tAeXk6Ty9MC7lLaZYdhfKU60IvL6eKFXdakscbBMABQsB99Nt07ylgaMkqbxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479651;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:DKIM-Signature;
	bh=VJ5BwLxgy0GQcIw6NiuTBf96aAaGHEFEvXUmkkx4hgI=;
	b=5PHv+ZxJ3mL7ounpT4xV5HV6sUhmYrfxNdgGGXEIMj3EecAln+fMrzfG5z9Epx1BpD2l
	 ag8HGDivQlFW3pLitx9jreEbVKEOZcM5OglL+0A9w0wQI1I3+AK0OCy4aoqR9zAp90bYF
	 NzYaD6pzGr4tYYlbnKeDI1rDhMkJ+uJS6aCbS77qLf83I1Vqlwqn1ps4NkZFkQ2zZaWsz
	 oDmTgu+PmAITWmn3B4ESrxubEHAaIwmMkTzCxArRnktTvovEXFwkooC7YtJBBxvQ6vCAT
	 wrnnRR62X2hQmahTDmYTXi3W55S6KvKW1cU54S+eQmu9xDVyPcBqgKAGrtL8Py15saQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fyffe.ca;
	spf=pass smtp.mailfrom=fyffe.ca;
	dkim=pass header.d=fyffe.ca header.i=@fyffe.ca header.a=rsa-sha256 header.s=20180930 header.b=16hlIA8q;
	arc=none smtp.remote-ip=192.99.251.43
Received: from mail.itperspective.ca (mail.itperspective.ca [192.99.251.43])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C2E22606A335;
	Mon, 28 Dec 2026 17:40:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2E22606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fyffe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fyffe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=fyffe.ca header.i=@fyffe.ca header.a=rsa-sha256 header.s=20180930 header.b=16hlIA8q
Received: from [10.10.10.117] (bras-base-toroon0569w-grc-48-174-95-154-24.dsl.bell.ca [174.95.154.24])
	by mail.itperspective.ca (Postfix) with ESMTPSA id BEDC77FE8E;
	Mon, 28 Dec 2026 12:40:37 -0500 (EST)
Message-ID: <52e602d7-ba50-4e93-b42e-cf39dbfc25d2@fyffe.ca>
Date: Mon, 28 Dec 2026 12:40:37 -0500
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
Subject: Re: [PATCH net v2] r8169: suspend and resume phylink during system
 sleep
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, regressions@lists.linux.dev,
 hkallweit1@gmail.com, nic_swsd@realtek.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, linux@armlinux.org.uk, javen_xu@realsil.com.cn,
 briannorris@chromium.org, linux@leemhuis.info, stable@vger.kernel.org
References: <20261223024427.8663-1-kernel@fyffe.ca>
 <179834025479.179043.4541627823345900684@kernel.org>
Content-Language: en-US
From: Ian Fyffe <kernel@fyffe.ca>
In-Reply-To: <179834025479.179043.4541627823345900684@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fyffe.ca; s=20180930; t=1798479643; bh=VJ5BwLxgy0GQcIw6NiuTBf96aAaGHEFEvXUmkkx4hgI=; h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:In-Reply-To:Content-Type:Content-Transfer-Encoding; b=16hlIA8q56cAwStJXM9Jf9QpP/lteykWiwk/8pK05YKnYOWs6bes3Vn42o1sRanqvBQfxRu95dTGZkKzE7M5B2IhGCV32ydnApOaMVINkKZqu7LockI6+0nTfmOZyc00sDBncBL9uHJxQUdQNfY1MnookTcUBQFMbb+HAoBAJiI=

Some of these are valid, so I'll need a v3. I'm now planning two 
patches: one to ignore link changes while the PHY is stopped, then an 
updated version of this one to suspend and resume phylink on system sleep.

 > can the PHY state machine and the phylink resolver now race with the 
MAC teardown in rtl_shutdown()?

Yes, and v2 introduced that. For v3 I'll do the speed-down after 
rtl8169_net_suspend() in rtl_shutdown() and rtl8169_runtime_suspend(), 
so it runs with interrupts masked, as it does in net now. Neither path 
stops the PHY first, so the speed-down still works there.

 > Can a LinkChg interrupt race with this phylink_resume() call in 
rtl8169_resume() and leave the PHY powered down when WoL is disabled?

 From reading the code, yes. v7.3 had the same window, because 
rtl8169_up() enabled interrupts before calling phy_start(). I haven't 
seen it happen, but in v3 r8169 will only pass link changes to phylib 
while the PHY is started.

 > Can this phylink_suspend() call power down the internal PHY on 
DASH-enabled controllers after WoL has been enabled and then disabled 
from userspace?

It appears so, and v7.3 also powered down the PHY in this case. net 
still does when the interface is closed. The phylink conversion stopped 
it form happening on suspend, but this patch brings it back.

I don't have DASH hardware, so I can't tell whether it breaks 
out-of-band management. I'd rather fix the flag separately, unless it is 
requested for this series.  If so, someone else would have to help with 
testing.

 > Could rtl8169_resume() take rtnl_lock() before calling 
rtl8169_runtime_resume() and hold it until after phylink_resume()?

Yes, I'll do that in v3, so nothing can open or close the interface 
between the two. A close from a kernel worker between suspend and resume 
is still possible. With this patch that would trigger the phy_stop() 
warning. It would also run rtl8169_down() a second time, which can hang 
in napi_disable() with or without this patch, so I think it needs a 
separate fix.

 > could the changelog say that runtime resume lost the same 
phy_stop()/phy_start() pair and is deliberately left unchanged?

 > could the comment in rtl8169_suspend() also explain why false is 
passed when WoL is armed?

I'll add both in v3. I couldn't reproduce the slow link after runtime 
resume on the RTL8125B. On the RTL8168C, though, 
rtl8168c_1_hw_phy_config() clears MII_CTRL1000, so that chip may need a 
separate fix. I don't have one to test.

The other issues are marked as pre-existing, so I'd rather keep them out 
of this fix: the phylink_suspend() speed-down order, the unchecked 
clk_prepare_enable(), the RTNL deadlock in runtime suspend and the 
RTL8127 ATF runtime resume.

Stefano Munari has already posted a patch for the deadlock.

pw-bot: cr
