Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130548;
	b=pY3ckGcesVaG97B3gsvYd6fGgxeM27iHgEy7NJkovaDxUcI57sE8mycccmSc+e8d8zgh
	 +TA5IXGwjgijLfv4qgzOLHPT1/SABA7LBq9jjQ/U5zWkTO5fnVnyQ4REHUmmlfhR14vfX
	 XFJBIzo2MQtHBRSQtowy5jJhjq4Gg+n1ce+/X0GPgFkdeLy/JKVKQ9rpqU3zjyDoKaBii
	 NHXdEVFsmWh7N9O1mECo4fgV6Q7zR+YaqerM8NIW0wQ5ukB1XU9ZXIpL54Ul8gz+ILmju
	 casdCp5xJOr8Mj0bQqEcy5WPMC8NnJCnifT8NCPfs/ATghRUEchBjaJUungJgb/xylw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130548;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=GvsyyPeKRZk713ukKMaZm6jZqCkwfT214cyc3UHVUAwkk6aoVw3xfgpdyVZVcarIobYK
	 h7jmQI0hbkND1N2W3+3nT5G0of1mx0n3p0DXN7aChjEV6kmbH2h/U7fhKalP2Qnls739E
	 vYvBJTQ0mHHIqiWl15BnUP5s4Gl+vGy+b9o574DCOzkT41gId/rdXkdv09a5XTcJopKsH
	 nF/buSvO2DQDY7AnpGKN/wKlpm820hf8mcoFTVPELcD3ksCKFWqFNJiVS2mWKS+mWMBB+
	 8jakzIp1Wl4S+RxbyckoGcweVY9uN8AasgpZP7z0iKgElQlw5IHp8GLAAfR7mpOpbXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oWT6VgvD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 649F7606A32F;
	Tue,  1 Dec 2026 13:09:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oWT6VgvD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DBDF1F000C1;
	Tue,  1 Dec 2026 13:09:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796130547;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oWT6VgvDY8/C5yFcLLMmwKn5pzZg1t3Lfi9AjVeNXwVYS2eHme10a/rYpzGKDaSMg
	 ks28z2c6ba69MHALzPOMFcrlF37Qm8pEx7q7GOfebNZsljC8SflL8iQK8CWhGzzQpD
	 Fw0yKUT8i5vL+9l8vUoMbyseuNqLk07gqzO1evo7303zos2euqcOUi8SLwa90YVvz/
	 FaQ23GMVMEPDsWFXiWD/tMr5Wmhvym5BeJW+s02C24jEiliwrF9n5BMUQoma7MNYMe
	 KCECCC7hTIe4AiPDr07DSPcloUQSpbV+8piYCnAUKwBA1T+sSLbYuePCAoaEZu8yDw
	 zJ1nLHXoJPImw==
From: netdev-bot+sinfo@kernel.org
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 linux-can@vger.kernel.org, kernel@pengutronix.de,
 Vincent Mailhol <mailhol@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH net-next 1/9] can: gs_usb: gs_usb_probe(): init netdev
 completely before register_candev()
Date: Tue, 01 Dec 2026 13:09:06 +0000
Message-ID: <179613054668.3305.7948648498139485724@kernel.org>
In-Reply-To: <20261201130450.2195418-2-mkl@pengutronix.de>
References: <20261201130450.2195418-1-mkl@pengutronix.de>
 <20261201130450.2195418-2-mkl@pengutronix.de>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
