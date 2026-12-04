Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420411;
	b=EXAJ1BnmiSAK4Fk9f8mYG5xsIdc1vyjxQvmXtVuenysE2XpCnBP2VlsZ75pokaaIGe1D
	 WqJNvJ4r3Q0aCOLLYRz2k7t/6Xpwh5xojPHKUb4U9f57s6dFVFdDPwevisytW9HGr8Cw3
	 lqgykNPbl5wsougek0QhRJuP43tnxYiKQcWA1IL0uCTbkQFJPKDB8+wvFXd4lhMvo7bsm
	 DDKCUVUP+1gKpUWbvuCtHpF2de8pduXTMfw/PAZzEBtRHnNZXHloCjknIrzmXQe89obPK
	 t1V7QCExNkKKFG+FZz1AqaJuD18ljUbear2cYRhsg46onib2/egOZBQLLt4dJjULX2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420411;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=wl5Aew3te0zF9SYnoaIhVe7FsDizyOXSulemmkOdYLM=;
	b=V/Tx/NqOl/TBmEgTEi1asGJGs79HQ7wVi+sqtcDILcMyGnJwPvg1xHWSYod5dHtRzLLf
	 ewRaG1cil8mlfS3HxJrJm9d85FrWYaYPRSYyfy2lIRCBcf3iBReU+x7e4iZ6YvnJDsNwO
	 1IK/m6GtRh0+Fpc8Lfu/9CYizF5oa8YYy32X7QgQux5gHT4iDYcpgINoJ66XPPyja6s5T
	 aPtnjHxzxpp38rNJUtv362iCZHSoCRL6k1ZErlv3btTkA/Mgu9lbDDrFr4+9D6qBrYNFQ
	 44R/dqHhNOm8vqu22ViNdFt1h8YouwfHYv8k2dWSczF6trQkHw0dKYzvJa+Pwm0djnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fZXv6+rX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 300C3606A697;
	Fri,  4 Dec 2026 21:40:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fZXv6+rX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A4641F00A13;
	Fri,  4 Dec 2026 21:40:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796420410;
	bh=wl5Aew3te0zF9SYnoaIhVe7FsDizyOXSulemmkOdYLM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fZXv6+rXweM7knbXu82Nt8QjVG4zE4v65HgODqnQOL6Mmbz0uqIsYBZXeXIP2DbZG
	 85xMtiQc+QOQCOH41G3HrVDXOLxsDbkdewHx6BSRJFxRNV2wcAElhh5k1VvTsrO4i2
	 q+nr+0hszosHfSyJr/XEWSiPxO7vrtPvz0zxoekys8vd7k5eOqEaWogBh7MjDK/HXh
	 MA+DXEFRBknqYyEUjlWJ/trOMD8I2Ow6SvzLCEO1oWOttBGyRqJ9R+QgTmjJJ6NH5R
	 w5d1G/z10GqvB5MBT1FX6UZaOi35WDrbIoPAsEan7m1IsuK4Rx3IGEAjLYu2+FHIa4
	 HiVZaqDUz0OIw==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
	Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	stable@vger.kernel.org
Subject: Re: [PATCH] soc: qcom: geni-se: skip the program RAM on minicore engines
Date: Fri,  4 Dec 2026 15:39:37 -0600
Message-ID: <179642032054.1328189.6753806770127266071.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261114-geni-minicore-v1-1-a825dd549664@oss.qualcomm.com>
References: <20261114-geni-minicore-v1-1-a825dd549664@oss.qualcomm.com>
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


On Sat, 14 Nov 2026 14:33:33 +0100, Igor Opaniuk wrote:
> Four of the six serial engines of the QCM2290 QUPv3 (SE2 to SE5) are
> minicores: they implement SPI, UART and I2C in hardware state machines
> and have no program RAM. Their SE_HW_PARAM_2 reads 0xf000, i.e.
> GEN_USE_MINICORES and the GEN_HW_FSM_* bits set and a PROG_RAM_DEPTH of
> 0 (SE0 and SE1 report 0x3fc and 0x1c8 and do have one). The loader
> refuses every protocol firmware on them:
> 
> [...]

Applied, thanks!

[1/1] soc: qcom: geni-se: skip the program RAM on minicore engines
      commit: 0a8d0f1df197050df6652410b30cf8ad8634e9e0

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
