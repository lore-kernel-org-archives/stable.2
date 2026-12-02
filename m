Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796186648;
	b=R5mzfVy1OtonLxYcBVQamKRp+y5X+ZIHiHD33g+GFmYtdayuGZJQ9B6phl+sHPzmqEF6
	 oaHTo6BI6fIDPlDXvmmRksdbRFAfC8eC69amFBfivawbvvIZ5ecDzvcy43BkVkT+7FthS
	 TDBd/WIC5rgah/+uUVVHy8R/WPEw1pgecDzPVQqCW92FSybjIOOWYTkWS+CXeLn+gttVM
	 bFMiVXjeW/l3O2eAJ8D6DzgHKNdOaNAblHzrw7pjli5yCBo2kwgl1GQySf1MyqlGOFxmU
	 LhITv3RtPbPwRDYjceR28rdzeXzNNe90BjxDk1AjR0xOvNbhXFyR75IpvODhuFDX01Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796186648;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=kBPe6Q/6APlQ7zzRz3BY4ib9xsCRJxK++RgMG3Fbh0k=;
	b=m8+KHf13IulNt8mSNW6+Gzs51RFTZbmjuWNXbghtNpuOcojjCg4p0YXgCLyzGM8bTfKN
	 O4pMXzBM59X+mAkIiGW9JbgZZG/tA8BEOnQXua2ph0krCH299PB+rmk0veNOcQmEOLp6j
	 ltpeXjHcki6VhQtROMOTd4beEWNhgC+3uiMl5Ah87NCsB/LAuVhZB+j8UXf5kCCnnv5Dd
	 n/UhvScXPGd5XSI6jmdCa5tnLlXknEP5Mbx1a+upoz7S+594SDSzdssGinmPyG81nQcHa
	 DcCL0vbmed1vm1c2oEqejfv5V8S0I4whlKHzw8BldrqMqmCKRIvNgAUswQepFEeSBqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T5PTycn9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 345D4606A31A;
	Wed,  2 Dec 2026 04:44:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T5PTycn9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FD4B1F00897;
	Wed,  2 Dec 2026 04:44:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796186648;
	bh=kBPe6Q/6APlQ7zzRz3BY4ib9xsCRJxK++RgMG3Fbh0k=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=T5PTycn97PIm8VprOtDhHk7WgI+24h43fEOh89fpaVoqCi2HdIPJ/oGrxCmNx5IdD
	 +d8jzFOHL/cS/pNEBIEK/KF5KKy594ka5TK/i5WkTEXAJosu1kW7AMYTcMPWqgYkBc
	 dwEM3oZHpaqEQFtftpvrqj2Acl+yhNVCNQkEWp/6KIDovvT3u9iqrD00hU7pbN2put
	 tR5rwMoSaLlfXqTaU/b+Ad4MClC3VPXfTf5KS9XWNa46U24XIci4Wxl9NTOG3EbvbY
	 ufEH11hK20YmTl8KqU0O+lY+eEcn80XEZXrDxdJb+KwKiZQccLW3FAaa9tdi3w2ihv
	 yCNFOe/3WUIyg==
From: Manivannan Sadhasivam <mani@kernel.org>
To: jeff.hugo@oss.qualcomm.com, krishna.chundru@oss.qualcomm.com, 
 Slark Xiao <slark_xiao@163.com>
Cc: loic.poulain@oss.qualcomm.com, val@packett.cool, mhi@lists.linux.dev, 
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261021105434.29897-1-slark_xiao@163.com>
References: <20261021105434.29897-1-slark_xiao@163.com>
Subject: Re: [PATCH v3] bus: mhi: host: pci_generic: Update the default
 autosuspend_delay_ms as 5000ms
Message-Id: <179618664473.208125.12997051171977261303.b4-ty@b4>
Date: Wed, 02 Dec 2026 10:14:04 +0530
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
X-Mailer: b4 0.16.0


On Wed, 21 Oct 2026 18:54:34 +0800, Slark Xiao wrote:
> For some MHI devices in some specific scenarios, the default value
> of autosuspend_delay_ms may not be enough to handle the last wake
> event, potentially leading to device timeout or link drop issues.
> This can lead to a runtime resume failure and a subsequent system
> error:
> 
>   [ 8749.089545] mhi mhi0: Resuming from non M3 state (SYS ERROR)
>   [ 8749.089573] mhi-pci-generic 0000:73:00.0: failed to resume device: -22
>   [ 8749.090218] mhi-pci-generic 0000:73:00.0: device recovery started
>   ...
>   [ 8752.940324] mhi-pci-generic 0000:73:00.0: reset failed
> 
> [...]

Applied, thanks!

[1/1] bus: mhi: host: pci_generic: Update the default autosuspend_delay_ms as 5000ms
      commit: 75ff80b389e37c0fc777f174852a9e51106a588a

Best regards,
-- 
மணிவண்ணன் சதாசிவம்


