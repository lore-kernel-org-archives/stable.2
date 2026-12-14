Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239276;
	b=FNu/eKzIiFZQhfMkEDEhyAIVgWNymx4CYjBXjPTwLO1BDOGXgLvXacBiqDf1joTl+Lrg
	 vDp4wf/0U+k5+js4762llWXknV83VvpRfUCDYXvTgn1Ja0QlI/8c8SishX6RHpDl3sEZ5
	 KpH9oDlwv94f94VXOJtQsWlpcZNeOXCoOqrt7Z16DlSPtJsSaeUjjfDzPX+7btT9h0cXE
	 bfUw/o1/ZZdIFnrlfppp4ZzdDVpb7+gVRrkMmwrzpBub1BGlJ6vlZUHuOh2nMQ9lQBQ3n
	 TnL3TQrh5T6OTrsZoxF3d45aRgkyuFxxliAjcFdhkGLXV5C3JdbxiJ73IXjFfYPjTgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239276;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=RyQIrOxEpRh++zRaGtENMsh0gbv4QQrnpUNO9JVun7Q=;
	b=JXgpzXI0kddofHIcCOID3jQw+n9L4CFS1BNAOqzAb9+2kmNUezLDWKL/F3zr1GyEGz0s
	 QBjMDbpU5UXkk4RKLt4uiRRAMdx/UChemFGZapTpp1Xtin+B+GcAY5Pm0rqazh6TeQKHK
	 Q6nVgq9dew7seAJQVx2z4bR53F6IPfGYqcPUQDP/tS7KtkVCOLAuMfOCLdFEKBDm5ULmi
	 J1aJpVJiiA4peHMPxCvNFYP5Q+F9/sSvM+/5z2ftCHGDTg4hZ+8KxFdXGNQeeIefKQlMV
	 oa1L1D431FCJUfxgLSBoFaOrNwqxaVbA8CeC5Ce06xlyO83mmujIzTSD3NTeK/0S7Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SHtyImuc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 543B6606B596;
	Mon, 14 Dec 2026 09:07:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SHtyImuc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 908791F01D5F;
	Mon, 14 Dec 2026 09:07:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239276;
	bh=RyQIrOxEpRh++zRaGtENMsh0gbv4QQrnpUNO9JVun7Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SHtyImuc1q2GfBhAzhwIC364EuiObi6837+JJAJXU9w4iWRI0vPNuoNY804NvMCHA
	 wOZcU/qhU1qFYNqVCx3ErzL0d8EcN5PJBfpMIfvVXsVHJzKBIg+LskxqxqxAzGiSF3
	 kOy45TaYX/dT1AN/VEWkzwwfoiU6mriVEz12NXYE433dXwD0WXri8TeS7i/U6wymBa
	 gWGH9zb5m0Hr3/dIMgAzXzt8zMBpd09uT5xsmdgpxJJ9+d5q15SDyKXZrFNaKR8Thf
	 4KKPR5zW1ujfjKL97PVFVl6+n8SLLCHwzFksr5+nxNsTsIfm2n76qOeIA0lgo5uHdI
	 VaSXR3xHAYtnw==
Date: Mon, 14 Dec 2026 10:07:53 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>, 
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, stable@vger.kernel.org, 
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v2] media: qcom: camss: set vdev drvdata before
 video_register_device()
Message-ID: <20261214-psychedelic-daffy-pigeon-b1f3cf@quoll>
References: <20261213-b103-v2-v2-1-e7f26aee4d2a@stu.pku.edu.cn>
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
In-Reply-To: <20261213-b103-v2-v2-1-e7f26aee4d2a@stu.pku.edu.cn>


On Sun, 13 Dec 2026 16:21:08 +0800, Yuanfu Xie wrote:
> video_register_device() makes the video node usable before
> video_set_drvdata() runs.  A user with access to the video device can
> trigger this during probe, causing a NULL video_drvdata() dereference.
> Set the driver data before registering the device.
> 
> Fixes: 0ac2586c410f ("media: camss: Add files which handle the video device nodes")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Fix the probe ordering so video_set_drvdata() runs before the video node is registered.
> ---
>  drivers/media/platform/qcom/camss/camss-video.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof




