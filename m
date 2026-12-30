Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627920;
	b=GuhfbJeKPsuoli4QPPA3wM2m+ceRBbPxaAvy0XHvqQ1cFeSVMQrs/2YyIP2s/wgtCK2c
	 U9TlfEmFRc2HFdlpmZpKUNPA6TvQGkMjYApHCPlJYwABmSFFpFYtQPURraIpnhQJI5Tru
	 +DyOuT4uJ9B+VyCmbKVwkevI55pwgpywpM9ZrMOLNxfPkqFHdqJtIYp1zC3X91d+OuWJ5
	 BNnNlbxX29k6AkecLwEz8VDgXKk6mKfrRNbOjeWQl27KGS2tY/96mSE4tSuw4tETd6pqS
	 4yUsiJkOrcIOtMu+NydgwK/MA9kUOzFcrkWufpAJ2FHIQ8ouZ16PmS5RIzwWxv8AnoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627920;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JyAttDB4fvQLZr+/KnZmGf0+LrkDdWPOOAmGzfpAx+0=;
	b=nADaeH9khlX2ZmMt/At+sjtrcoIAQHuj+6dQyMVSifEiEZnLU1jTZN/lAD3P2enr6iQA
	 nNP8OPl/adQZqPjgk7vPEO2JwOcRl3BJCEaRWkiPLeIHwimLh6K+5GROd2Mi3Orj5gwL0
	 EvdWCXe5subb177Ah8HNx68PTv7F6nT2yOjIdIZSHpG2UKVt+GCOsOfjuyFBjed4zC1Kj
	 Vr0OuV62YkKFVhSVbuf2Whrc9T3+NEiJoLUAMgKRZWBRCXcUHFEPkwDp0Eu3znztV9/y+
	 1cw2O5YfHQ//g0qOqUUTOoukgGB01vDtYbfCWQTqdR8kUNiVWx/1Q+2biKizcpEFtqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UbTcpqnE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EE2C606A31F;
	Wed, 30 Dec 2026 10:51:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UbTcpqnE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B9DD1F000D9;
	Wed, 30 Dec 2026 10:51:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798627919;
	bh=JyAttDB4fvQLZr+/KnZmGf0+LrkDdWPOOAmGzfpAx+0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UbTcpqnEDv/9ztJI8hW9H+RxtOlG0mdWC+HHtHGCSmvLJ8KxMtF7wgkaJJ6b/BYjz
	 9GpHOho/R6DqgimJyQlf4ceX/FLWbIPgI77m/zF90aWCT+IcDXgv0sNaCIEfQTSvjr
	 pzCj7Bh80t1TWTIlDtffyTGyorcfFpKyhRegXGTWZ2kOmXDwRKJ5FYMx9duJ7Np2TE
	 jcA1dls1sGv7qtRXR4KhmPRQlI7dRq7C+a4IqVRZEm0BNILfC2mOZnvnXzZaR/WziW
	 zmWy5m11niyprYlhS81qC1ylTKFosjny7xsJeOerFEUBYD2d1lDOEnvn2iaB/JMRik
	 qMVaMG6laOzSg==
Date: Wed, 30 Dec 2026 11:51:54 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: James Reilly <jreilly1821@gmail.com>
Cc: andersson@kernel.org, bod@kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, konradybcio@kernel.org, abelvesa@kernel.org, mchehab@kernel.org, 
	vladimir.zapolskiy@linaro.org, loic.poulain@oss.qualcomm.com, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, linux-media@vger.kernel.org, 
	devicetree@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sc8280xp: Require nominal level
 for CAMSS
Message-ID: <20261230-curvy-proficient-gorilla-baa9eb@quoll>
References: <20261229192320.30-1-jreilly1821@gmail.com>
 <20261229192320.30-3-jreilly1821@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261229192320.30-3-jreilly1821@gmail.com>

On Tue, Dec 29, 2026 at 07:23:20PM +0000, James Reilly wrote:
> The camss node requires no performance level for its power domains, so
> the camera does not raise MMCX. On a ThinkPad X13s running 7.3.11 or
> next-20261229, the first capture after boot then hard resets the machine
> and nothing is logged.
> 
> Require the nominal level. Capture then works. With SVS L1 instead, the
> pipeline fails to power up with -5.
> 
> The problem was found, and this patch written, with an AI assistant
> (OpenCode with Claude Sonnet 5.6).

This does not belong to commit msg, but changelog.

Best regards,
Krzysztof

