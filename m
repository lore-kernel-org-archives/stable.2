Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797936763;
	b=C0I8j6OOOI20mT0Vi0v6DIZATQXpDS6egzg/mcG5zKOD3uHAgFR/uvGd13U46TeMqVM6
	 FL+6nNEHIELssfIoMr/SxxKIpjVMdTbqzbEZBmVQVQwnp26Jt4kOf/5enI83t+sXjjNPm
	 SdN/XUTyHax/aBeqg6BHLL9G+HJjPT6OxdRCLjz+9geZP22WqNqRkKYCxgRni16IEtgOz
	 5oaVJDwu4oSKwJiMr4ypcOFJIOJqs0ttSrPE6iddPwmN0d1LKZJ/nGPky2kqmoD/p8pM6
	 0Q30+Ej7DE1/8smvcwuuRYb5s+Y9L753kFXDXqzjaIDKKOzr/GzwDtgIgEUdIuUTZkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797936763;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=9Qz3kQU/P/xJqOMvtU6ob3JGyr3Z2leUOqAEnEIBqLs=;
	b=sJAArhaGvy6bbYSogeR7LJTlwYM0xylxQd3BDtZTy9Cwcsx3GsiL6RO/fvU/0cnTqFca
	 rjCn31LqYfYlThrj37732Ro7x4cEIsDopzTXddG2rqAUnzPXFQkbT85QInbM6IQt366Vi
	 xbIflXXjwyO3pc5NA7YG2aVGIrUDQsEP7zV03ubQPmH2T10unOXvoiHnp7mOI87hDM9cd
	 UR/w/1Md78H11dUVZ5iQHCEkdUIbiLIAjgH9RL2hzpfAzkQ+iBAeoA2WzZrbPkMxkjcD3
	 jcJFw7R8ZX/83grVLo7T0GjI4PID4lnHGiTLhrToRlNr0q2fSoLetMD+e9Fz/M0nRIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="JCKjVW/9";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 50138606A333;
	Tue, 22 Dec 2026 10:52:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50138606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=JCKjVW/9
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id EF082152B;
	Tue, 22 Dec 2026 02:52:39 -0800 (PST)
Received: from pluto (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 1CDAA3F628;
	Tue, 22 Dec 2026 02:52:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797936762; bh=9Qz3kQU/P/xJqOMvtU6ob3JGyr3Z2leUOqAEnEIBqLs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=JCKjVW/9lUxah+HRwcieX+qK+cY0Dom2s2IdHohtz0dpWP9O73f+HDAQ1CTIALiQ7
	 Sv2mCJMpZ1MTePcOJ0HKshc4RsgfEcVRTdsPVZQTdXcPkWVQocAWrsndBTP497RcDh
	 3UrmLfKH3mV0JCuhJGJjKoyVXs9h3pzSsptCx8JM=
Date: Tue, 22 Dec 2026 10:52:37 +0000
From: Cristian Marussi <cristian.marussi@arm.com>
To: Liu Weibin <liuwb@xiaopeng.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Cristian Marussi <cristian.marussi@arm.com>,
	arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-clk@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] clk: scmi: check the parent indices reported by the
 firmware
Message-ID: <aypWdQx2e5VWV_Za@pluto>
References: <20261222084014.895803-1-liuwb@xiaopeng.com>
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
In-Reply-To: <20261222084014.895803-1-liuwb@xiaopeng.com>

On Tue, Dec 22, 2026 at 04:40:14PM +0800, Liu Weibin wrote:
> Each firmware-reported parent index is used as an index into hws[],
> which has one entry per clock. An out-of-range parent makes the driver
> read outside hws[] and store an invalid pointer.

Hi,

This is indeed a missing check, but I think it should be done at the
SCMI protocol layer when each clock has its parent list enumerated.

I will post a fix in the Clock protocol layer that check that sanity of
enumerated parents.

Thanks,
Cristian
