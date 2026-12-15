Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356690;
	b=qwH1WnfVg1Lm2uNBbjZTz8A32Mmyip4BdGkYqw9664RoMtQ1/c6bmeaLehFjPcO8BuMU
	 01kNVch7TE5JH+/FcvqbsKNNUzv94q0ZodusxuI2hnStcRdFfUzZBRS9XSCMsv4A72M/p
	 8NwTYYtmFflz6T6KRY1i1Isbcmb5nNCgrqeKsFjZti2eMTT7JbcroZxU+/jtdAzPabmc8
	 88q90/ZtTmsFhO+Gxt4Tor0Op7db00tuPN/Rn8CWR7w40LZAkKw++0zgzl/7YPorPYYpF
	 Ek70oDqdxdOdfCUgRsI+PZmE6K/dReVv9dgTYmX9H3vt80TjCn+PjzidCTy4ITHXcNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356690;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=fwg1xkl2rsKHwq0FGXp5xEc24jI4hMAbIS12Tsn9WWU=;
	b=qpVctuUPx3UA98bZrDcYSzjgknSywI/pO9fka/7r+7qJHKfVHgycPYKbCDChRTTh53A9
	 C/sUwQiFLsno53OuXR40BCMAa39RGyzix/alKk5n5nm9rZtqgIVqXENd1V3N05gLP60Kl
	 I4Pa8g+MApE3AR+9YtignCsGIvtZtCD0Lok/M4J3hoKMXNxTlpx3f/oAy0WWcPC4IoGkV
	 Dlwf0bBBAxmZglHkdnEna6eaaJHeidp1kq6f3Eu+g6BsM3KLQt2MYPi+FPtGScR3pieT6
	 lgj3B96eXp8pGEzMXV+uU6BcygkZV9xSY6wC01Qzie606zIGESOKvLwEdvkE6qamurA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dvmR3V0p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E818D606A31D;
	Tue, 15 Dec 2026 17:44:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dvmR3V0p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 568251F00936;
	Tue, 15 Dec 2026 17:44:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797356689;
	bh=fwg1xkl2rsKHwq0FGXp5xEc24jI4hMAbIS12Tsn9WWU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=dvmR3V0pX7H/WZuOU7hI3Z6yu9ZkPDXtzj2lUQQmcrDuue8O/XyfRmyxtvQQWugvh
	 tFUp+RJGYuL4nSRYMb58EtJqgzucZXfDWYGVjjKDVLokY/Cuifr4ek7irSPIpjKvT9
	 uwyI3wxe5ee2b6xESulOfPrLkm2w3+S8Ii67jHhUIksOyFIU1yQt4FmlkxgCB2eigV
	 IuEV75fyjVYtCOB75xU/0vReKnA8mNtpcm9G24d3XnqrSCFQxfTaq3sMl7nVZI8NNQ
	 JGVKE58wNa1qNuB50K9gn8nNXLsmbEl96mZIi/taMbvp/H7D6pOROJU2BEUl4QkrjT
	 Mr1GHU079Mb+w==
From: Lee Jones <lee@kernel.org>
To: Thomas Richard <thomas.richard@bootlin.com>, Lee Jones <lee@kernel.org>, 
 Markus Haberlander <markus.haberlander@rosenberger.com>
Cc: mfd@lists.linux.dev, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261202-cgbc-conga-pa7-v3-1-5964985b95c3@rosenberger.com>
References: <20261202-cgbc-conga-pa7-v3-1-5964985b95c3@rosenberger.com>
Subject: Re: (subset) [PATCH v3] mfd: cgbc-core: Add support for conga-PA7
Message-Id: <179735668657.9275.11528627491235270513.b4-ty@b4>
Date: Tue, 15 Dec 2026 17:44:46 +0000
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.17-dev-80538

On Wed, 02 Dec 2026 17:06:25 +0100, Markus Haberlander wrote:
> The conga-PA7 is a Pico-ITX board with an Intel Elkhart Lake SoC, like
> the conga-SA7 SMARC module. Its board controller is of the same
> generation and is accessed through the same I/O ports, so the existing
> driver works with it once the board is matched.
> 
> Match the board vendor and name.
> 
> [...]

Applied, thanks!

[1/1] mfd: cgbc-core: Add support for conga-PA7
      https://git.kernel.org/lee/mfd/c/ffd0449ce1a1

--
Lee Jones [李琼斯]

