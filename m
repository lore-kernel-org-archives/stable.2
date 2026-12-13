Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179152;
	b=IAkdUoecvTKXd3WtMHIfZzuerxfaLrOjB5uGBWm9neDwLjH5/rtxCAGkgDdx0KmQoCuV
	 /EL7twHUvrH9J6cJKs28Q4uPmsppJwrgS/2S8f/xrcWZJvOxznLMhXGhRV8q3Y7o/gaZR
	 8+15FjWwrVmI46K3h6UpHIIsjW1giNDXTP8QVXfX17/iWSHNTO4Ox8lisbCdpVpGV3gT9
	 3ONgyOaH82XSiDWzH59VBzgXdmq2pZCSf4DGwg3vO0AqDCYfDrc4grRI398V3e6Th2spi
	 pLMzhusTsVeOG3JOxY9/cKwcMxsATRa1p3UyDCOfxHcNKSex6dZjdPbiBD6E76bu7FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179152;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=bKsY2mBbQyZSHBM/TRzcXpxobfI+Miz3JyBB1YJMvCM=;
	b=RCNY47cPxnn/XKBzjXs+8sRFfzN3Ae5SzDP89Vlm0TVPw8rysH/Oer7YwtTQPfzuOTPQ
	 WE4D6KHr/0eQL2lObogHTXdqhcC+C5YRbdqs6DfXwVUhptSALLW2mawsoI4LXy8hPvA1/
	 ADfI8Fww/OvCMgwHTHOhD/lfq+qbO5exbauYTaCMKiCoxDcThAUwxq0UZDwRJVexlA+BV
	 UWMsnOCIDr9xjnadjl15k5qc/maJfUmldrGFQwitoeijUIPWcBtVnEu0oK/48PTB11pdF
	 u24rhlupzdesUCqZbIMY+H1WH+ERG3SxojW3fyKNiH1xEVtjwFrmQ5R9kZnR6Odx2vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ucj5CiD2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 692BF606A33B;
	Sun, 13 Dec 2026 16:25:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ucj5CiD2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20EE41F01562;
	Sun, 13 Dec 2026 16:25:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797179152;
	bh=bKsY2mBbQyZSHBM/TRzcXpxobfI+Miz3JyBB1YJMvCM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ucj5CiD2KEYgvxhk3LT+fZI4Z3Vh7u3P0N5DPojl7ZXH1s/3xnj8t+Z8Kvf39p5k5
	 qDFQ6OpGUFpWX93Hat0HGZYLv67FGK+otqf0Rf74IUK2PBGCryeVC9iDPWXcFLOTZx
	 RrPLbG+OEHncPXKD09BFCmyFrlnJrR07LVb3/9b9VErHvvIBbFGvIRLsDb3h4MPhO6
	 nM0JxB0v2E7/6T/lQUXSEthTp/Tx05kXJZ0X/n7ytHSfQFMmfOKcoXryC8J2D2Q7yj
	 iM47QMlHviyegDM/F2UrBAT3aBS+PYz7PSLUE4Vk5rQCYhI+f8Mtu5sKmUSkZ2aNI0
	 WYu0hmLG/6QRQ==
From: Bjorn Andersson <andersson@kernel.org>
To: Srinivas Kandagatla <srini@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Cc: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Mohit Sharma <mohit.sharma@oss.qualcomm.com>,
	Shawn Guo <shengchao.guo@oss.qualcomm.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 0/2] soc: qcom: apr: Fix GPR probe callback race and teardown UAF
Date: Sun, 13 Dec 2026 10:25:44 -0600
Message-ID: <179717914065.1271300.5724399707524960217.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213-apr-gpr-callback-races-v1-0-64cd546c3a65@gmail.com>
References: <20261213-apr-gpr-callback-races-v1-0-64cd546c3a65@gmail.com>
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


On Sun, 13 Dec 2026 14:22:08 +0100, Lorenzo Golluscio wrote:
> This two-patch series fixes two RX callback lifetime bugs in the Qualcomm
> APR/GPR bus driver:
> 
> 1. Install adev->svc.callback under apr->svcs_lock before invoking
>    adrv->probe(), and snapshot svc->callback and svc->priv under
>    gpr->svcs_lock in gpr_do_rx_callback(). On probe failure, clear the
>    callback and flush apr->rxwq before devres unwinds driver state.
> 
> [...]

Applied, thanks!

[1/2] soc: qcom: apr: Install GPR callback before client probe
      commit: c12be8fcd6ca53fa923d514a3c88aa69e66be540
[2/2] soc: qcom: apr: Flush RX workqueue on device removal
      commit: d585740aaf1049fdd2ff033a5f259e41abb2947b

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
