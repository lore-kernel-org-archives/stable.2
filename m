Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221545;
	b=IwxM+3/Wo2FDgfa8RbIAfxIzyNMQaYXO6BcR864b8YonOCihuAWeYtFFyaWiaZqXZFq4
	 oHaoJZsuHI8vOzPfoL9j5YZptoiD1IrYeibXXiNsch1wPRuTnwTVTEfaU2LmX+IFbIehq
	 hD/q7qFvdKCZrekNAHIdxRPPTEWLCKZC+D2MOMhek+xiD2Ax0RCLa0t+o6Hjs3vGyA2NH
	 0LNz1Gl40oxBPVxjbjG2VYS9Bin11PYLfDgHtCpXbEpXjNK7csaMbu9DJowW1JvoAwh8m
	 Y8bsVXfg6Og3N1rEOxJCPFTmur4GVimLdkyo+0qAGTOF9MTn4rsh+7oxMXon8oRWh+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221545;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=nyrK0wOxAOymUo40etV9xD9FtXQO4fIjQ37U/Oyt4S4=;
	b=MmK3HayyFr8m0BRfr2AP/VVd2OKWrq+g/TeAHtIW92ApMzUq+x34BmY6HEDX+M40B6cm
	 Xu5FEFdEzL7jHlvjRe45eIlANdqIE16AVu4rZgx1Yvh7QkE9UzDgCAI0cWa/HKyCSWg/I
	 HiSIzPi2gmhBOIwulqRPE0NcoPXdFq8uV9fvRQmJ0TyfSoQ+NwM8T4eB/bqBKWRZR0ddN
	 4UqG59WDo1nZLKrqLiAhPyogZVkPqrLJTtwUnW2m85IFIDJfqvwCq+UBHBl6qWNa32m/d
	 hK6v6KYzNPZkerrtqfZyUz5BZgSj1w3CysDWd0V7CnAcjH5WAhTeKIIkm9LwAQEoCIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQJRlZJL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CECD5606A32D;
	Wed,  2 Dec 2026 14:25:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQJRlZJL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F063E1F00935;
	Wed,  2 Dec 2026 14:25:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796221545;
	bh=nyrK0wOxAOymUo40etV9xD9FtXQO4fIjQ37U/Oyt4S4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TQJRlZJL6ST0BAwVi1yaG/QqiudbhLFJzc9HnZcADdAYq3QpN0VGiHu91gf4mbnX3
	 HwMZHA73hzyfP6xn01f9zC7D746QxCTEG+JleouAZJ5YE/Difo7+MNO8Trf6L5Amsl
	 72AX+iqkPIfzFlCuKjHgf4fuYjc5n7NTU99+LAS7F0T90m6LCNSQYamR5mk37IaIep
	 y4TzVT8V/7D9P42g1IeggGlC59oIpYDgGsC8Qvs3d6CQU+eAidg8p3MvXYuXbTZhao
	 BrUrRXWppY6mG3RRKmAG8qSuiDekjlmVmaQWHquiVxntIQmcF61jCvOTB0x0lE78yV
	 wdIyqYC9rqBOg==
Date: Wed, 2 Dec 2026 15:25:42 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>
Cc: Lee Jones <lee@kernel.org>, 
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>, Werner Gartner <Werner.Gartner@congatec.com>, 
	mfd@lists.linux.dev, linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org, 
	stable@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
	Markus Haberlander <markus.haberlander@rosenberger.com>
Subject: Re: [PATCH v8 00/11] Congatec Board Controller: Add storage devices
 support
Message-ID: <axApzd_cVguO1VWn@zenone.zhora.eu>
References: <20261130-cgbc-i2c-storage-devices-support-v8-0-83734a668a98@bootlin.com>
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
In-Reply-To: <20261130-cgbc-i2c-storage-devices-support-v8-0-83734a668a98@bootlin.com>

Hi Thomas,

> Lee Jones (1):
>       i2c: cgbc: Propagate hardware errors when polling read status
> 
> Markus Haberlander (1):
>       i2c: cgbc: Fetch the status of a write transfer
> 
> Thomas Richard (congatec GmbH) (9):
>       mfd: cgbc: Fix use of negative error code as valid session handle
>       i2c: cgbc: Use real I2C bus names
>       mfd: cgbc: Add I2C platform data
>       i2c: cgbc: Use plateform data to get bus ID and adapter name
>       mfd: cgbc: Use PLATFORM_DEVID_AUTO for child device registration
>       i2c: cgbc: Add support for fixed frequency buses
>       mfd: cgbc: Add virtual I2C bus support
>       mfd: cgbc: Add virtual storage devices on the virtual I2C bus
>       i2c: cgbc: Register known I2C devices on the bus

How are we going to merge this series?

While we agree, can I take patch 2 and 11 through fixes? They
look to me independent from the rest.

Thanks,
Andi
