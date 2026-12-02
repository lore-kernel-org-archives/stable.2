Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796251651;
	b=aaDUWEp+98HvikuBt3FNKR/6LBY7xSkdNWyYUTvgpVhTymU8x3BlEhA39YADkxCLcOY3
	 eKNInGMq2ik2QbmuUczaNbAr78E9XDl7HgBZlf+dJLGHuh8J5wwA3W+ai2Jd6qepoLhQU
	 dpjrzXs1oYUzDuhHY4aOi+XlCekcR5vhebx1MrdqrufYTuIXH//vPnHQXAwJ/j0hQHnlB
	 1/8mbbl3J7Yhp7OS/kD1RKtwfD1Z01jIOJqCSn0uVWOG0hAJw9dYX7WaKXDKpe74it2wX
	 N9eajt4pHGffpct8NDGE6Mo5Bmbu/ercm6ToATsCfKslB3xQW52Qe9ImSnaL5Gv2TiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796251651;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=VUIjRzxTNAEHCd+XfXCYW5cvjilDXl5riPXv35Rz58U=;
	b=z0H+V43fjrF51OXwoF+MvRl9TKlzfHBeoB0FF/eamkRtakrrdK7juWnE//Ipraqt2ncF
	 CRJ+JN35cp9Isxuy/+HkSphpcupDUl1Wk6nbvvosyzF+WA5Rsh6BBevDIJJyAQZtaiWp7
	 13MYdTtC+DfbyiXfznBYgC1tlqeE5C53mhpkLKMKZCzRi4QiHmB2hObYW1nvKztcNrAsv
	 ynBvuo7EjKLY6tTfdkJ8OJBzFqnptIyl2l2QBiOB2xYWhHYyOouXYnPYf1McHgQz9ap/e
	 IfccdF7UtLKX/6JeP6Gtb1CnIzmddb/77e5w+p/UPvlFmRi9AgNTx3I+DaE9eSRb7AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IxsCH8Cd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A567606A332;
	Wed,  2 Dec 2026 22:47:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IxsCH8Cd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AF611F00896;
	Wed,  2 Dec 2026 22:47:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796251650;
	bh=VUIjRzxTNAEHCd+XfXCYW5cvjilDXl5riPXv35Rz58U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IxsCH8CdhRWrEKTLcQjCbciQyNvlNAapAtZ8llclnigKmb0vOjdVFFygS9rZFzqd3
	 t/kwVB3yESid5psm8QKK0P1+OQtxiLMKx5k2BrDvKAkK1XBMQC7PdIeVT1zbruyT+H
	 Knape7F5AE2gj4Pj4IQRApnCOP2rYI5XZ6vSYMdXWmMh0bdKDqBCj83J+NRufE9fzn
	 vQbTm2qVhergnIfhIhkwsdAhSjZkNlqqbNn6NuINEEv9cgCkefYdvwRNwey5nHeYUW
	 tAyGQ2DZk+PeHlNLUmJ16IohN/nS8am8DRlulUuyPD6RnTHRAInOsyQShWF+Z5eFid
	 7uoBb7OAZlWcw==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Thara Gopinath <thara.gopinath@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 0/2] soc: qcom: aoss: fix cooling device teardown and bound cooling children
Date: Wed,  2 Dec 2026 16:47:12 -0600
Message-ID: <179625164012.296460.5240191442898390386.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261128-b4-aoss_cooling_upstream-v1-0-55c1b0578582@oss.qualcomm.com>
References: <20261128-b4-aoss_cooling_upstream-v1-0-55c1b0578582@oss.qualcomm.com>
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


On Sat, 28 Nov 2026 21:40:02 +0530, Anup Vishwakarma wrote:
> The first patch leaves the cooling devices and their array to devres,
> and queues the channel close and free as a devres action after
> qmp_open(). Before this, the cooling devices were unregistered by hand
> in the probe error path and in qmp_remove(), and qmp_remove() could read
> the array after the error path or the no-children path had freed it. If
> a later cooling device fails to register, the earlier ones now stay
> registered until removal, and probe still succeeds, as before.
> 
> [...]

Applied, thanks!

[1/2] soc: qcom: aoss: fix cooling device use-after-free on teardown
      commit: 94281d663d9129d907e24506fbd905adecd4a102
[2/2] soc: qcom: aoss: bound the cooling devices to the binding
      commit: 7e497fd52fa2220f1e64bb8360f0ae982f217476

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
