Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178507;
	b=q2XDd1ZhhhmKra30hOb3dtc8+1Oto7t7IVp/3BjcdYvm0qz+Okgm3ahVMczr9oOXn4q7
	 gUTSKAqOIcXPDScIYN4BRzq7mFdUG3Mf2hdwlbchWfL5/w1dRukP9ko9aO6t5y/kBROAR
	 fHQ8b6SFpbW7pcxJYDfMZ0R2gfyTOhWCZMsFExc2VO0Be/Ao1GyZV3+rozB5cqZ+BcL0r
	 SFDlfnScAgIZV0qVdM/S0CvD7qv27/8emC81CB+aEs6n2Qa78M3U3OpBIV2GjmE2nZhHK
	 K7hklMGBtFQ0Cxq6/se36EkX4zr1cKDswCwFZSItw32JOU0I5W05MeD8xUlr2pIFizQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178507;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=IA2uZJtFEQQA06lhsYijYhjJu+gVhR2r7o6m6n0S0rM=;
	b=pYG6xCLjIjUUl60+lUL18vUVGRuCJrkYq7X8TykossCykxCLoZrtB67Io4jPqjghgkDZ
	 pPU3pLCtm/yzlOhKc235JdTtY3tXfjcwZ5esYwrGMUUmISPqKvZH7+05id1JvNUOsYiQh
	 75/u74MtdJwPcaZAoyj93nUfGbKxCpQ8xNuiXTN6fGIuWYkzna1VIpP74uf0fbc99Di6U
	 xrh8uiuPmRk+aRDO/wCOKcQ79NgFpSXYwRu4ef3X/V+UVM7w1H8QLkMg87+NZM3+pVZT7
	 DuX/G2h7u/AxFw2bHPWW57z0dMJvQUK7sqT7W0719jERQ8HkpaNVmxU9xhSh5XaHIsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CWO8eAdG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3047C606A6B6;
	Sun, 13 Dec 2026 16:15:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CWO8eAdG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 281841F01801;
	Sun, 13 Dec 2026 16:15:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797178507;
	bh=IA2uZJtFEQQA06lhsYijYhjJu+gVhR2r7o6m6n0S0rM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CWO8eAdGxMhICFSssrlrtIx43/aRjmNv0lr8k+PynyhzWZj7TTRlk47NlX1NyMmbF
	 QTYW+Sevs2YV/0qfn8TMx8BDgxL/YQMmwp4Lrsvr+tLmFDWtew5xJwOP2sCPT0x7cc
	 zAIaKhLqrPxk8pn939XXl52PmMliO4H/Eg+z93PJjXLxskpiuB8ImgOf2KLQQ9f/sP
	 sBgpH5y7AB0CwTc8dCi5y306MuokVVaiFU5RzjU5USDbrQPFWE+qpehpitiBpKoCso
	 8KdyRDIiOIpRiF6rZm99j+7oBEapn2b7nnMIx9YF+aDXansZQww5TEAG5oqpVt++pm
	 oItcO68/XnuQw==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	David Heidelberg <david@ixit.cz>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	phone-devel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: sdm845: DP output must have sound-dai-cells property
Date: Sun, 13 Dec 2026 10:14:40 -0600
Message-ID: <179717849291.1234987.5456441215665111921.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209-sdm845-sound-dai-cells-v1-1-10b05e531979@ixit.cz>
References: <20261209-sdm845-sound-dai-cells-v1-1-10b05e531979@ixit.cz>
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


On Wed, 09 Dec 2026 22:40:53 +0100, David Heidelberg wrote:
> As documentation says, every DP output (excluding eDP) has audio output,
> thus must have #sound-dai-cells property

Applied, thanks!

[1/1] arm64: dts: qcom: sdm845: DP output must have sound-dai-cells property
      commit: 403192ec301f16f8b8ce4eacbcc7a7d5b885277d

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
