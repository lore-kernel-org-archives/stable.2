Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006017;
	b=MLlPr2e+7Q/w0vkZvWh8w4UkgCJ3IVdGTCBC1xjCsT2+WhljpyPf8exk0BrXMU+kDR65
	 rTbxjlGs2KRFusg2MmrG5DXzb+EpHyECooiOb9RZSksbmDT2HgcprrT6b/X18aQxhqDfP
	 TdL6KeuaI5utzxR/84IH3jJCcWlSvFDZ7QcFq88Bi3pq2jncVwe+VBQb7jzkZnzOHEC4a
	 mjNeoVsxcaqCb4hvWN7LzS/XjmfDkTT7mIZyz8ht23e7VRqeT/hzv2MqD+JVEllC3whfr
	 KWhm1kyASrIBpoaYzTh4S5xOcccn/MIjQGkDFtjgNuzgzmp9IzhMS4FpQRX6caJa6IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006017;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=7TMQV61Ff4zSEAkf4hOPo7Wdw93xxU58yEcjH4AKCbM=;
	b=Rrm2IyLqx9ncyYkdosSej9PC1ETDfSCSvbYo/Cm3Wwwsu74DeljH/iI7Fj1vBXmyZfso
	 OAbxjUJgOJBxJB3xb5JZRhukdwEaelwxWwMpkVJnetf4kANQjqp/vjgBIqw+uFiz/Mq+k
	 KTY0TF/0RE5vaB5obULXXeYvWrUzcVRzJQCyTbX00lZ0WkPY9p16eD/I659GzQykBYokj
	 gbspYaiFOLGkBc9fkbWOAKSOXb6Xl/P0x07SOH2wORARMSbvKSgANi6yxskN2+XWQGCza
	 VZpG0eNzYE1nXGzHjNtXigzfkZ0vo09vphPntLNKHx2/rn3hrwnMFweSzUW5ZmCWJVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=t7fOn7n0;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E64C1606A6A4;
	Fri, 11 Dec 2026 16:20:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E64C1606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=t7fOn7n0
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5FAC8143D;
	Fri, 11 Dec 2026 08:20:13 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id B88E63F632;
	Fri, 11 Dec 2026 08:20:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797006016; bh=JRJzkBaB3FqoFbXdKaPxpMUId4CuF9K98ywBVw404qc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=t7fOn7n0RPfCn4MzYbhx2Nya31LSLMTDOpGRCbdmNfSX2se293egE0LsnVKlm6oCP
	 7xmYtWDousQTGd6Wc+ozwmM/q662VNzgcu7Olg2++phMaQ1gayiNiCqRYwGNOW2Fml
	 ydNh75m4/Gk7GILOc2eRbT+OPINV9+RG1YISO3Zs=
Date: Fri, 11 Dec 2026 16:20:13 +0000
From: Leo Yan <leo.yan@arm.com>
To: Eric Chan <ericchancf@google.com>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>,
	Mike Leach <mike.leach@linaro.org>,
	James Clark <james.clark@linaro.org>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	Sudeep Holla <sudeep.holla@kernel.org>, coresight@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] coresight: Add missing dev_pm_ops to AMBA drivers
Message-ID: <20261211162013.GA7232@e132581.arm.com>
References: <20261211155614.730489-1-ericchancf@google.com>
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
In-Reply-To: <20261211155614.730489-1-ericchancf@google.com>

On Fri, Dec 11, 2026 at 03:56:14PM +0000, Eric Chan wrote:

[...]

> As a result, when these devices are probed via the AMBA bus, runtime
> power management does not invoke their runtime suspend/resume callbacks,
> leaving device clocks (such as atclk and pclk) unmanaged during runtime
> PM transitions.

Agreed.

> Move the AMBA drivers next to their platform drivers and hook up
> dev_pm_ops to their drv.pm pointers across TMC, CATU, and ETM4x.
> 
> Fixes: 70750e257aab ("coresight: tmc: Move ACPI support from AMBA driver to platform driver")
> Fixes: 23567323857d ("coresight: catu: Move ACPI support from AMBA driver to platform driver")
> Fixes: 73d779a03a76 ("coresight: etm4x: Change etm4_platform_driver driver for MMIO devices")

It'd be good to split into one patch per commit being fixed.

For example, commit 73d779a03a76 landed in v6.6, while the other two
commits landed in v6.10. Separate patches should make it easier to
backport to the stable kernels.

BTW, would you mind checking the rest of the CoreSight directory for
the same issue? From a quick look, I think the cpu-debug and tnoc
drivers may need the same fix.

Thanks,
Leo
