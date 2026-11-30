Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.244.194.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055172;
	b=THQewWHxERFVabDOKRXVyq5ckXP3v0R2VHtLsCmJ/9uf2V9rMMx/2efoo42xPNCZdt8g
	 kXP9DaJ/nKO0JeGBWnrhIahoIGn9UCOKXyVxqJ6+L17KKVZxXXAq3VrUqza3KhLSRXzBr
	 0TldkmtY1M+j/8mZyyObG36HJkUG82WHzS1VfF3m+lvG6CpnBSQeT9iRosZ76IAbwYany
	 /bG7evUIka825Qm3yYiMA6qVCYor+2em1PTdH7dRON2GLtrB7qgKmEZl9NhsY5IJl+hsh
	 t5gN9cNtnK8gqlvujmqNv9czDS9WTQDIdxfeMzYfVFAx2HmIuWkMZ5IIq8sIkbAJ3HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055172;
	h=DMARC-Filter:Received:DKIM-Signature:Received:X-Virus-Scanned:
	 X-Spam-Flag:X-Spam-Score:X-Spam-Level:X-Spam-Status:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-NC-CID;
	bh=9C5T+24zJjZzoi0+Dso1jtGvZbcfFJ56H9AneOS0Uo4=;
	b=5P/5YyClN65mGPkEbpg6vJDbxQE3fh6Ii1E/nNuY5bjItKY0rlQjArlVGVzs4Rd3VEnB
	 EMX+80/8DZpvVUQUsUEYADbPzePqWJXkefxrPLE73wpwfZoVSAA0W40EdQXno9Jaq/TpT
	 TPjAVO9tbee68SM55yIpBSyH559LwYf3oBIgdP6TuPfVcXro7VL/2r5+LziDvcPaughaf
	 9OQQ8zx5f2MUPoH7CI7hOAwnf+FDCCnuYP6jAbZeo6/bP2dw1sExJIeEfz4AVTrwwM0LD
	 cxqq7mNTGirVn0AVdRHKcFwijRTlCMkgPoKcJ7cyosKZh05HqihFyw3TEcFPOLyrRUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=Tt1vxL9L;
	arc=none smtp.remote-ip=185.244.194.184
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [185.244.194.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69604606A688
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 16:12:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69604606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=Tt1vxL9L
Received: from relay01-mors.netcup.net (localhost [127.0.0.1])
	by relay01-mors.netcup.net (Postfix) with ESMTPS id 4jdTYC0PlMz9L3P;
	Mon, 30 Nov 2026 17:11:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1796055103;
	bh=9C5T+24zJjZzoi0+Dso1jtGvZbcfFJ56H9AneOS0Uo4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Tt1vxL9LhVCfR8tFIlR61X7B2oprRThWk+/7SxtbJJb2ULNjHW/dkd+kUv643kweX
	 3cdcR0cyxSSWiIx/vkpJ6oeJlSjhuloeY3SMg1QEl8ixzI5cyceDv2g7x7C5xF3yzb
	 KTgNzD+DtGQfh7ZyznOgUozeneyY9U1gQ6m161joWInkCFuJMhG3bwFEGLErkIsfh+
	 9ip9OlyNMJ11cMAdAl412lBOen6YVIDyK2/EGYRRb9meNrcTOqpUK6ggQCCGtOGjsl
	 hTFVdsaXCkQcWrbQRt6e+kQCx2lUzptgbavHqa4ALpITGjWaHlzkKs276csDjjPqBq
	 vhKiIUnb+7pzA==
Received: from policy01-mors.netcup.net (unknown [46.38.225.35])
	by relay01-mors.netcup.net (Postfix) with ESMTPS id 4jdTYB6pvxz7wGP;
	Mon, 30 Nov 2026 17:11:42 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at policy01-mors.netcup.net
X-Spam-Flag: NO
X-Spam-Score: -2.901
X-Spam-Level: 
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy01-mors.netcup.net (Postfix) with ESMTPS id 4jdTY9310Kz8vKB;
	Mon, 30 Nov 2026 17:11:41 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id 386335F9D4;
	Mon, 30 Nov 2026 17:11:12 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <87236b94-f411-4599-81a8-4fa55da75cb0@leemhuis.info>
Date: Mon, 30 Nov 2026 17:11:10 +0100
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
Subject: Re: [REGRESSION] 6.12.118: nouveau skips devinit on GM108 (MX110) and
 hangs the boot since "drm/nouveau/devinit/gf100-: try to avoid double-running
 vbios scripts"
To: =?UTF-8?Q?Niccol=C3=B2_Viale?= <xnklp0x@gmail.com>, lyude@redhat.com,
 dakr@kernel.org
Cc: nouveau@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 stable@vger.kernel.org, regressions@lists.linux.dev,
 Sasha Levin <sashal@kernel.org>, Dave Airlie <airlied@redhat.com>
References: 
 <CAO7JX3mskTrStdbiLGAoCAfvTEYiuGF-1_nFvvGhZ4WyG8nHyA@mail.gmail.com>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: 
 <CAO7JX3mskTrStdbiLGAoCAfvTEYiuGF-1_nFvvGhZ4WyG8nHyA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-PPP-Message-ID: <179605507268.2487927.5186312856932544148@mxe9fb.netcup.net>
X-NC-CID: 84QisF9+S0td475307zVgOj8Y3umWUUBunlOHoKmy00oeVTTsE4=

On 11/28/26 18:59, Niccolò Viale wrote:>
> after a Debian 13 (LMDE 7) laptop updated from kernel 6.12.117 to
> 6.12.118, it no longer boots: black screen, recovery mode included.
> Booting with modprobe.blacklist=nouveau works, and 6.12.117 works.
> [...]
> Suspected commit:
>   3bc8829ce429 ("drm/nouveau/devinit/gf100-: try to avoid double-running
> vbios scripts")
>   upstream commit 2139cb633d48ebbbaec88d2e5a8ebe8e774df4fb
Thx for the report, there were earlier ones and the culprit meanwhile
was reverted in the latest 6.12.y release.

Ciao, Thorsten


