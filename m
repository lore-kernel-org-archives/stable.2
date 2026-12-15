Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324638;
	b=niktZcn0vfAp8Radm6y7jbr4qXQcMAJ7qsGXJkVlJkDInqtgFsrqmOMglnFhK74QpJ0H
	 5LRACSQneSeSp4uKwwYdOmkAAmILlqilO/2B0bme8N4ayjIWtlGCbP9c6feiD030zDq/h
	 4aN6r1Aw/3DkEcbWfwAMRBHK2IEWFHzhC3MZJguF+AG4e72wGevjuPqCZAk6J9LlTFx64
	 M7NCWOe6SGCSbi/YWCH2pH3VT7reO7P9x0ruBoRklwlhCMUmengXhU1Sp+l2qFFNupQ5h
	 4KwhGK8vi+8AheNw8KT5Yr39vy0z6UE3jccXagccBKP2JYfiINt0aRPIwWCftm26VvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324638;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=5DAQ01BnOFDfgOkYz8IO0zwctzfwWdGcWc3G7MGLxLg=;
	b=GD2stQye4RSWkcE++zYPxT/YGC8A7y8+7BDEdQJPcxTl46oSIaAU4ZGNadN9MEZOPEcZ
	 e/eKcQk+EPhBIWxLgxf+/eFREm/Cx1tyC8W5GHXPw6dR2CpnBVLx0nXw98EWMPmTx/BhK
	 tgfilQny0fhCbeJIjj11rLZw40S3TtVLOFw/MpQUE3rEXClTC4OzTmDomhoUraSPoL7IT
	 ddGBHffoi0P0oCxlR1qecr69kxjjF3iz1h4ulaWutdhJvzFjWpio2+ZbJwQeDkqamH3ri
	 FZ9kGK8tVgTPBeUtbg7mj+E0ggt0rOrwMxnJ13RDN8b0P3uWsA/msmjvs+2dcGurIog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SPThk3Oq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A015606A321;
	Tue, 15 Dec 2026 08:50:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SPThk3Oq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 950CA1F00936;
	Tue, 15 Dec 2026 08:50:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797324638;
	bh=5DAQ01BnOFDfgOkYz8IO0zwctzfwWdGcWc3G7MGLxLg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=SPThk3OqILvns+mxm0ASnhdz7N9kzYEP0dzOM4kL5Yuw8VAO1Vntq5R9YB74f8z7O
	 54L0k2qrDpzA0R2o3Ak/6V6K4tcv37e40d7ZpDLOuMA9wrUx5+dbCSAgOda6HRCuP2
	 FOdiAAZdhOydCMas7YFD8OXd09CLgFUywAHi7u/KPxHfyVLzZbEiTZH2fuvu8l8JxP
	 srLPPROFTpijQb5n8B0Q6PsdhxTj78thLZu+yLxEikXh5bG+m8sPd1+k0O2x6WsjOc
	 myUA6AJFNzOMkTkDzjGkaOWaJPieyg54TvRLjxVHMdt6QY2EVXWm4d0it2VwrzsQYs
	 qYrDMfkZ0TP1w==
From: Vinod Koul <vkoul@kernel.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Bard Liao <yung-chuan.liao@linux.intel.com>, 
 Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, 
 Christopher Obbard <chris.obbard@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>, 
 linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261126-wip-obbardc-soundwire-qcom-fix-port-off-by-one-v2-1-c424edf85968@oss.qualcomm.com>
References: <20261126-wip-obbardc-soundwire-qcom-fix-port-off-by-one-v2-1-c424edf85968@oss.qualcomm.com>
Subject: Re: [PATCH v2] soundwire: qcom: Fix off-by-one error in port
 exhaustion check
Message-Id: <179732463515.204293.4773830416890090651.b4-ty@kernel.org>
Date: Tue, 15 Dec 2026 14:20:35 +0530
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
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3


On Thu, 26 Nov 2026 08:56:45 +0000, Christopher Obbard wrote:
> Qualcomm SoundWire master ports are indexed from 1, with bit 0 of
> port_mask reserved. Valid port numbers therefore range from 1 to
> maxport.
> 
> Commit 6ccec91c3535 ("soundwire: qcom: Fix port exhaustion check in
> stream_alloc_ports") changed the port exhaustion check from
> pn > maxport to pn >= maxport which rejects the last valid port.
> 
> [...]

Applied, thanks!

[1/1] soundwire: qcom: Fix off-by-one error in port exhaustion check
      commit: 14dd733a0ca53afed6e867773856df518f5a8432

Best regards,
-- 
~Vinod


