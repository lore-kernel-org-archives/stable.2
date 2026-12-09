Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843608;
	b=y96YFnxYU3qNJfOJPoqG/rnoLEKeKxq++mHPLtj/BOBuRBgDhYnyb/I+pOh3WJRMwR7k
	 d2kcr/exoZz0oJv8OcD8gcd5vYc11YY3oJlW7Wbse2guei0SqAg/oRV9aVDKY/Uf5S2nJ
	 twzq5yWGn+ePQm8WsfnD7jd9IlxJvSRACV9lP47b5ikfjgkj7MXkkdavbKUJDA/vLTYdg
	 3ka7WS9oCbe+fD0EGAYYcsrKkEL5dWYn63efuaUPOo/GqPa3LCJLeM58N+xSCG106tscS
	 FZqmOU/rbFkkbnnKg6ZoW/n3TuELPMp4AZDRHFuA18oqjjt8XtO+MF5z9JvSMPF4y4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843608;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=toZ9FlCAtPEbOgG5jYLYAL8cJ6LEbIbszc3W0sI+QmY=;
	b=QsQPSEQUXTUYBcZJjQjfUlvgr+vs79wbH6/JAHMJiApPKl7Ber+1sWdrq9rKsNRtD++g
	 VGRTdRMpbblkCjmF9qHmut5HrAqwn6su8bwLnzRANLmmbSJZ8HJjZNKjrlNvf7ONGLcFI
	 zW51tsN6oeDJt2st7CSEeRoFqbVoLfarQNg+kYxiyUtYyyjAumoJf7A2+kJgFSwjqcJ3D
	 VdrkTye2mf7wG4lkkeUsJkW43LjAl1ACl0gHV3amiN7GUO3OfO6p33NEFGk7+OK3Te8Jh
	 T7Wy8cNfIO4OX4dAf3B0HHjweCJdDVO7DjUFQ/fIlsueAblzq+Y5jnGxNFSxP3AyPTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cr9kFYiu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A98D6606A32D;
	Wed,  9 Dec 2026 19:13:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cr9kFYiu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31E981F00A11;
	Wed,  9 Dec 2026 19:13:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796843608;
	bh=toZ9FlCAtPEbOgG5jYLYAL8cJ6LEbIbszc3W0sI+QmY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cr9kFYiuCJvcFiXOavj/xSFRVA7A6x+93VaoQNmHsLTREHSESjYVk1XBk3iA8Ca9X
	 NMCJiD/R01lkrUxDou8cloqCft4ZWCa9xzVVTji0/alWcoNFn+Au9YXZM4eGJiytmc
	 T8p7eIyZumKq+K2NX/bmjMvlBfpDP6rVh2lha1fhB2FCuogExNIF82m5cfLCyJASgo
	 jwvDsChJU3upshNMxVI7yQ/Q0pq0mvZw6woUaQaBcgVCdw9tm2sp8VlGo1KWIrKgjP
	 Sx/UuJKUZLFtBJx9cGaY0BNVhyTE4q4cjAPDzVUELPZqLtIDmnUm8wv3iAmqFtAvgQ
	 EhbeuliuKXRXw==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Selvaraj <foss@joelselvaraj.com>,
	Vinod Koul <vkoul@kernel.org>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Amit Pundir <amit.pundir@linaro.org>,
	Casey Connolly <casey.connolly@linaro.org>,
	Casey Tunturi <casey@samaritansolutions.net>,
	Alexander Martinz <amartinz@shiftphones.com>,
	David Heidelberg <david@ixit.cz>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	phone-devel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 0/2] arm64: dts: qcom: sdm845: Fix battery minimum design voltages
Date: Wed,  9 Dec 2026 13:13:14 -0600
Message-ID: <179684360158.665079.3036073780579787903.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208-sdm845-battery-min-voltage-fixes-v1-0-5146981795fd@ixit.cz>
References: <20261208-sdm845-battery-min-voltage-fixes-v1-0-5146981795fd@ixit.cz>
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


On Tue, 08 Dec 2026 12:50:27 +0100, David Heidelberg wrote:
> Fix inaccurate voltage-min-design-microvolt values (3.6 V instead of the
> real 3.2-3.3 V fuel gauge cutoff voltages).

Applied, thanks!

[1/2] arm64: dts: qcom: sdm845-google: Fix battery minimum design voltage
      commit: b207f8adce70d8e921bd167d6ec64bb6f06de3a5
[2/2] arm64: dts: qcom: sdm845-shift-axolotl: Fix battery minimum design voltage
      commit: 4f495c819aa1178862bd92198fbbabd885326730

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
