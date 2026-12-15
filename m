Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797310818;
	b=HfePIXwctEAdhBiXFAK6DzRQBcg/HntT6TEMfDJgY6Gjz6Ih8c1xTW2FelTCob7YzWbT
	 CEzj0fsVTIN66gETxcfbs/sF192NJC3tWTe8lRnbfVkKBqyHZ35ghvM+vOydBu+Y5lEq2
	 H/uBqUQxFoYcQ4xJOGh4VEsVnMhlUTULlxyxH3c2Tjm0Yoa1ecEltgzzzfZYCE+ECDOvd
	 vZvl9d0+bhbrq90B0aGrTx+qFuxzKcW3f62i/j0PzH1EEzocVWVuBXciJycBKY+ZxZHhP
	 3FekZdlckQ9tjiWglQgJAxMFfkTuI29kB7b7lk5o/fPGhICDw21RYUkRkzXv5djV3qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797310818;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kS/BqH8tJHg/syR+6Y3sTFoMGKXgefbib+36AampKIg=;
	b=nSsR6HeW8VSRvrh+D2bS2Tz8SeSTagcgqM5/vAj1x1+4laY/DbPiXO+lwTuOYZM/c0gT
	 WDG4p31XcyepETVPHBdEz6Tky9RfDD1SMwSDh4g9GaLqXfAdGAhBSAxuMhLEoXovAuu9N
	 uISVZ/B/WmQk+OWVj9WVKcn/0OsluFrqcSbUrtQIS+aVr23kdwHg5RTaZ5fySr0HaydP5
	 q5aPiFYzKUrPsRHWmsa9y1IH4xbVTXX6oGENIMwgLuw4wvA3VTEUTvtc3kF9znvYzJErR
	 GPO8UpwpjD83hnSboo62VvoF1AYnfFYNqQY1I/X5q4hhYyDdYQC4H4TuOuDgZ/iF1mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q9FCbdf0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 261A9606A31D;
	Tue, 15 Dec 2026 05:00:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q9FCbdf0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF9961F00936;
	Tue, 15 Dec 2026 05:00:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797310817;
	bh=kS/BqH8tJHg/syR+6Y3sTFoMGKXgefbib+36AampKIg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Q9FCbdf04RxOw2GC4f5u0rdmfSGP5thdA30El+WKPMmJaiOiKsbZwF0Cx1i+ovf5R
	 uwNYMr4KMcctB7/Fq/cDmQcZx0VhDVIW4zjEIOCKVhqm6hQuduSVilSM/sfV6Ok9MR
	 djcL5VgETJHzNc4udorgF8ug7xamFSjKmg7NdBU2LF0EDnt7eqxuODWJp2wyR83JIn
	 y5EpECl68bLX+9R31szf0gSlTWejA/qKQIPgWYE8bNPuTQio6vTzfhkaE1IMHkBgWo
	 e//dZRebtl6T9HGnslxIXV03cRdcxVhM6NLOLLlnkrZM0orWXrN1MwsqWhL81XfDM2
	 fOSz2ScArofew==
Date: Tue, 15 Dec 2026 06:00:14 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Erikas Bitovtas <erikas99876@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	Bjorn Andersson <andersson@kernel.org>, phone-devel@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Stephen Boyd <swboyd@chromium.org>, 
	linux-remoteproc@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, Nikita Travkin <nikita@trvn.ru>, 
	cros-qcom-dts-watchers@chromium.org, ~postmarketos/upstreaming@lists.sr.ht, 
	Abel Vesa <abelvesa@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, stable@vger.kernel.org, 
	Manivannan Sadhasivam <mani@kernel.org>
Subject: Re: [PATCH v4 5/7] dt-bindings: remoteproc: document SC7180 CDSP PAS
Message-ID: <20261215-unstoppable-myna-of-inquire-783caf@quoll>
References: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
 <20261211-sm7125-samsung-remoteprocs-v4-5-6373edc3cf60@gmail.com>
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
In-Reply-To: <20261211-sm7125-samsung-remoteprocs-v4-5-6373edc3cf60@gmail.com>


On Fri, 11 Dec 2026 18:48:02 +0200, Erikas Bitovtas wrote:
> Document the SC7180 CDSP Peripheral Authentication Service which is
> fully compatible with the one found in SM6350.
> 
> Along with that, allow the compatibles to only contain SM6350 CDSP (or
> ADSP) PAS so SC7180 CDSP can be matched by max items rule for interrupts
> and power domains as well.
> 
> Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
> ---
>  .../bindings/remoteproc/qcom,sm6350-pas.yaml       | 24 ++++++++++++++--------
>  1 file changed, 15 insertions(+), 9 deletions(-)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




