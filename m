Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663506;
	b=mcE8UrdpYglOPYhREEd5zrAyjLL/XlQTpqXVLva4vwkn4TINRiqBdu2QTxWu8tIgVmeP
	 K32HUHa5RlIPIV2QzUNOvAE9AoVSMKQAaPxQnV9dbe3Y1JJWZOa+XaucFNwf8lPdyh0JS
	 DgJvcVclkRLAc383GnXjiXZ6DseMkUpfRxP1i8aeqkAxMqoSvAFi5GwoamoEcIoY+yvlf
	 g4yZhZSJP6MTE0AwpLvMm34dUcLOzaR961j4050j/QonvaG2edl/oZ0wz/qTbbSiFLLJO
	 0VHCX1tB68BbAOe6DK/CCCNsCsLuYZ6gbzfW9KI5j55B1QnoLRtUIFsGWfDOrYqHXIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663506;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+Y4E8obPVVOOzL9+K0WsvznQ16TcLQRlGf1lZxTYDxQ=;
	b=5JfmjSH5E55hsau5R2ktBq1TrAq2NWR5SDBX+jwFbIKSqQ//RzRYRa7JtoeQdr0Xvgce
	 4WWM4oM9nk9lti/OR0DsZYZEdhdwa+JndDhDdUO3p2ucPDUe4Tw/3mKSJCk5jqwya8uat
	 5wh8ZZRj/BLm/KtakGoKhf0Q3EnkjSvGBfdC7YZTRqO+hh1prt5RyMnUQvM2WZC6NmVVN
	 prURNAimFgRn6rEqO3kYlSZ58N+w5tYCtwZkNXromcXBmefaY8Gt08QbElgme6A0EV50b
	 nenA4eg+LSGmf5R8J1W5eY0nu0q2Q2Xg3A4XcHh0OdDRlksBPOzQIHnKrZ1xgzWJD3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q0dnuJsP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD0DC606A688
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 20:45:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q0dnuJsP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 049BB1F000E7;
	Wed, 30 Dec 2026 20:45:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798663506;
	bh=+Y4E8obPVVOOzL9+K0WsvznQ16TcLQRlGf1lZxTYDxQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q0dnuJsP9pwR4Nqa3FJEEeQSvaODkWNIXtecssMjYqhPPP+bR7QgLVbOiZcsfUUII
	 jUQkYb4imQcvdKB9w+5VKMg2Zt/QlgbGay1Ew2EYP7RSla6Y/el/AHrWMekZfVE+2d
	 pJMCCOyO0kvZtGwg7xXxhjd6QaM/s0UKRwwSf7481BhgnKXSpJRJZWP8OmTw4k11uS
	 uohIDKMajWbwqcbqeEoehPDb3TNTomNtxKhrBvuhtJZCzLYTEwqz3pKwiPHAI6uVMw
	 Ep8b2K/I5MKqzfCI72BNvNYOutNNcNZZhZ1g9syomYpromzOOgVqLZpRpNaY6gzcIo
	 ajhTlQt+p24lw==
From: Sasha Levin <sashal@kernel.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: Request: Inforce IFC6560 ADV7535 interrupt fixes for 7.4.y and 7.3.y
Date: Wed, 30 Dec 2026 15:44:35 -0500
Message-ID: <2026-12-30-1-daily-reply-0003@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <wurz3mum7v7e74ps5idr57owcbmvso4y24dflpnrroglqerfpy@6pb6db44om6x>
References: <wurz3mum7v7e74ps5idr57owcbmvso4y24dflpnrroglqerfpy@6pb6db44om6x>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sun, Dec 27, 2026 at 05:07:34AM +0200, Dmitry Baryshkov wrote:
> Please consider the following two upstream commits for 7.4.y and 7.3.y:
>
>   ce13924a93f2 ("arm64: dts: qcom: sda660-inforce-ifc6560: fix ADV7535 interrupt parent")
>   05329d94fcd4 ("arm64: dts: qcom: sda660-inforce-ifc6560: fix ADV7535 interrupt pin")

Queued both for 7.4 and 7.3, thanks.

-- 
Thanks,
Sasha
