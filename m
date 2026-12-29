Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.149.156.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546581;
	b=s8VJAFrUru+WwfxrXMH0VCkCNp7uj3JK8FSJq/DiiX8yClWHw9MHOVgqtC8E+k9Xdo3z
	 MCYg98fXZB3pajXwAJYecDW2saHttiHK4ZscKBqHQO+4CrDb7pNvzLRU/9ZIvm+9ZROgq
	 T8qLUQTSrOctarPrF7R0PCArn/p38yI2w4g+Uk3qsQWjGZn+MXMsOdUlcMmrHoZBHo5UT
	 7vnofSwIXbIxI42wfV86ftWIfvmawgtfs1KHNAz7zU7co9yEeV7+n4LJl8LvyTtk41wbE
	 ioAnkrDssUJJ/cwJSD8onQaPg99Cn2T5R/gFdZqwO4edH+aLQckhwruZpb0CPh+UEMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546581;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=0y+ri4L1UiuSf1crse8HJhG4v9vQImGKadQctlJwKWA=;
	b=JXu2Igqg1KDvWEPh2zfqktiwV6jQf5LAD+Pi7TmeDepORoy2GDYl35FCGvjAVf1/JFS7
	 aRqdcOAq45WmThMWWZblfIQcWD0Gtd6RmJIoSbG1S0YPxMZavmXUfczw6z9twDnfNNua2
	 zxQkmfhQ4Teg51k/dRf4TH8Rr2GuPYXHa5D/57vs4lRgxNjttBMDeKVqBD3Fq5ZPqoM7P
	 I0P3a5igaseKsMhkZHKBtNi1iKe2xbxNrB2ZmpPwctjj6eUVC5C3tM7xKN6lYg9Sw6JnK
	 f2qbO7O7ExL5zz7vHrzUmRV2TCq/DTVdE0BJXArNT10ZfQKT8MNBxRiRtNKloDmRQdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=enneenne.com;
	spf=pass smtp.mailfrom=enneenne.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=A+X3GOp4;
	arc=none smtp.remote-ip=62.149.156.176
Received: from smtpcmd15176.aruba.it (smtpcmd15176.aruba.it [62.149.156.176])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8091606A683
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 12:16:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8091606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=enneenne.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=enneenne.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=A+X3GOp4
Received: from [192.168.0.186] ([101.57.122.26])
	by Aruba SMTP with ESMTPSA
	id iW7UxisB275O9iW7oxRzLH; Tue, 29 Dec 2026 13:16:20 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
	t=1798546580; bh=4riOYf+kUDL3hMK5glQUIJ7zrAPmWo7WAG3DpTT3zmI=;
	h=Date:MIME-Version:From:Subject:To:Content-Type;
	b=A+X3GOp48O3kHByluO4k8xQEVhqxCKZKGX1teA4nxrEIcz5ql6lyGQ+dWxAWOcHsf
	 opxRUR2pupU6MU2giU5RjiHYJvJBHTCY6Exw0AxA61xk8W9B1efwYZ+89GMR3/4gef
	 k+hNxZsf53nIPop/v1B8pFO1o+jgNUS6HIznlfWAFcPJBDN3HBsJInuvqXBL94e+4G
	 1NWqorE1AmGurKDvjCu6+wu32KIBrvUQb+4u48sRfpqRZDds9gSYiqxW/5Oew6puCp
	 YDrByNJXswMVOExPKa3i+ukqf0SFLmCCPBJupF5SCcI4nj0f9bXQ6Z6hKxCF3P+SRP
	 2GhFWE2LP/PSQ==
Message-ID: <f4e959a1-a389-4839-8c52-20c1dde56a8b@enneenne.com>
Date: Tue, 29 Dec 2026 13:16:20 +0100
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
From: Rodolfo Giometti <giometti@enneenne.com>
Subject: Re: [PATCH 0/5] pps: generators: fix races in enable, disable and
 removal
To: KhaiWenTan <khai.wen.tan@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Thomas Gleixner <tglx@kernel.org>,
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, david.zage@intel.com,
 weifeng.voon@intel.com, hong.aun.looi@intel.com,
 christopher.s.hall@intel.com, khai.wen.tan@intel.com,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261224170008.2261788-1-khai.wen.tan@linux.intel.com>
Content-Language: en-US
In-Reply-To: <20261224170008.2261788-1-khai.wen.tan@linux.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CMAE-Envelope: MS4xfFpIOk1aUCugsf68LdYPfSrtqbMNd2mf8iFyGGU8D5J9VhSH0FUYRQBUJ1X9sJwny5/z0TI6xjETpR48UDck2WvrbMjOIhE4H/+RaIASFx5q1/F/RtlV
 1ipM+Lj+LX98F75gw+0UrF2lQPoLmSYGQvLHUBrVDq+BpKKvQ2KuVZ+Kig+RzYeqw+FsB2zlrVDTYNgcjQy0sqUFvwjlvV4qgxUk6eoTq/uGf+bB92vf/O/W
 MrzKQpc9rBro7hcfFNs+uRqaAbvmR4rOg1cfV8+UlDjNsrxb5fhziLP/bqAsHqiq8GyGZIAgUqr9VXX3Oei0A2rIPzqe9Z5ERBZdQKAzpH3X35QqOCo3fzOo
 T+NwFCH9egqlBfTD43tqf7rBtWgTUDRiuOJdTD7P+2ba1jcN+v5MBCx6SIsPyPPRrxFQvgTHqHhuHwsk61BukscBb67HNeJMKS5NXpHVW7kNI8Ls3zq1bsw0
 4nosiJUzKECZROw+FRhKD4vXMWiqxUNrEbt6pIVNWQpyEIGC8B/Sv7wZYOygdTjhxk6dq26coZnZ5qbl9mhTDw4XnqrJMdmLMsAgxQ==

On 24/12/2026 17:59, KhaiWenTan wrote:
> Voon Weifeng (5):
>   pps: generators: serialize sysfs callbacks with ioctls
>   pps: generators: reject opens and report a hangup after removal
>   pps: generators: handle character device registration failure
>   pps: generators: cancel TIO timer outside spinlock
>   pps: generators: stop TIO driver from writing pps_gen->enabled

Isn't there one more race, in pps_gen_tio_probe()? It registers the
source before the ioremap, hrtimer_setup() and spin_lock_init(): what
happens if userspace enables the generator right there, or if the
ioremap fails?

After 5/5 pps_tio_disable() writes tio->hw_enabled and not
tio->pps_gen->enabled, so can you add a patch on top that registers the
source last? Something like this:

	platform_set_drvdata(pdev, tio);

	tio->pps_gen = pps_gen_register_source(&tio->gen_info);
	return PTR_ERR_OR_ZERO(tio->pps_gen);

Ciao,

Rodolfo

-- 
GNU/Linux Solutions                  e-mail: giometti@enneenne.com
Linux Device Driver                          giometti@linux.it
Embedded Systems                     phone:  +39 349 2432127
UNIX programming
