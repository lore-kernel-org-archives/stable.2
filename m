Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796730631;
	b=w4P1gDknkPko2bFAVcskoAjkRxrKth9eDBySBC3s4MUFNao1S1nGLsILiZX+/Q1rhmHP
	 OHd5JI6PeqMWXP2OtNcm/dXOXlMa79Os9hsAH3OLQ1nQD9Dz+by/Ar9xVq1aeVcVLl6j+
	 /cqV7YqlhvG4Z3o5dE50mWt3sAt1sXS+lKrfkYPftMrizL23XBjcG4NLniE6bMSlTjfsS
	 jn/dKuH9S2lelWh5pawm5YaErHcr29vV9noLRSug7XxWhn5vL5lldEtdJJnTE4XCibNmL
	 SLKW9y3ZNW5z6uW06QX0lrIVu/ex4LWHiml4egC4EATSSSjFXcz5w4AsO0WRcohE+Iw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730631;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=SQAohQLcM48qqnB8lSAdl3FmWN1QMcHaML6OVgO9BSk=;
	b=y3KYPu6L/+/VOdAtiYYT4L8yfZYzzC35p6J4tGFLfuQvIk/DjFR/03zUKFKj+wNYmiZ9
	 bUDRs9ik8q07pUkXzMoQOHnAV8o1Np2q3P3GjGAzBL7Bzyi4xQzm/ChRum2X1Ejrg2c3P
	 kl5JXOiDVG4qqfmcOT8YqqLkZdcShIB3RLRAfOypCUs9qKKhwUmHT4XbMvBh0N4D1RToc
	 FvLvxyIFdGEu0maGr96dWifIUZpAif6E+XOVFlOUYOd5J9jYIUiZyv/IaZwYuHaLGoQLZ
	 b4G2EcaTTS51W6JB2Svmoj5Z78KjtTZgzel48HJMyI4sws9da8N+RSuH4UKnlOfHJlg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iB+BmTBI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76DFA606A31D;
	Tue,  8 Dec 2026 11:50:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iB+BmTBI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796730631;
	b=eGG0Sz8ORa90rLgTHC0ZCEtP+puRx8YconzDT18XtYJgtVswaZjwMovnPnihI/J4jwfE
	 Clr/XWgESKUxPIp/qKCfCfkxVMTzxqU1Ux4Ngwp73hsqX+OGX21fEF2t/4ClynUxDVG2g
	 83c6d6HbwemT9IR0OKTaYWG2HlzG+O7WB/zCdbjR24+4TVkcRGVmBnlzBowhq+UaDp6/c
	 lETK5bPP9QqLLbv/RajLhntiUrZAodEBpTqv0p1D3b8+OgCB/l03fGHWftym+1BBACdsz
	 Cu7N00zEnrppv47CIJ/X0xQ9KrVxtb2aVM6miYmUZjzr2o3LANfmfNRmpPkX2DYEOHw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796730631;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=SQAohQLcM48qqnB8lSAdl3FmWN1QMcHaML6OVgO9BSk=;
	b=JPJQSXRPUSoOovE5fp4yMAErNnxoWD+bMqWZiLfBj/L7+QZdX/0SB0S3KD8mhIi2W0gM
	 zgSHSh++9mirojG3iRV/2MP9L1xa5ZuyjV8gQsBQlQYY4q8VS2Mw19GmIf3uBKdA/ZASX
	 1Xzj8VdK2Ne8k/t4Iik6iPNXFFjBmWvx/RvigO6lUuD1u3UR6QTJ1DzeicsY21YsR/bbB
	 l8q7iY2+283dGRmnmcRbV7QvSJFz4lN1wPQuaKiS73W1J2zfwmuc9hKwfeHo3d6kHw8h0
	 LTXERxBwkvRNWGR1imIUm+BU+1RBiMty2i6GV06l/O5twBrIn/6QkdcQXn0NPVQkWmQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8E7D71F00936;
	Tue,  8 Dec 2026 11:50:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796730631;
	bh=SQAohQLcM48qqnB8lSAdl3FmWN1QMcHaML6OVgO9BSk=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=iB+BmTBIWJs6O5hHUNkLQBVrQBvvqBvHct9jhvESIoDSn1dhqit5V6Ob3ntV2F+Tg
	 0WNGI4iKkEATB7HBn3AA97AbPieQU1Fqt5bYUz31vc7gbVxKVBofCSfHmGS9J8a5ev
	 ebnjDQdhEF98YTMl91VpgQ679lk9g/XsuL9rHOYfE+58Ipv28ki13/3UMyJA+/3jC2
	 BzVKhwoMdyB0IMK2epe2tH120QMGgPLxjY3hBg/2vsa26HW2EuDbdT9TfeAaH7J/Zu
	 KjoKOe2lMhdvy3bY3U11FYcvbJGhks17uP7QJarwuOf9RhGWTdY3sHRZKEV9xOap07
	 WCNXhbYmlH/xQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 084C6512F9;
	Tue,  8 Dec 2026 11:50:30 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Subject: [PATCH 0/2] arm64: dts: qcom: sdm845: Fix battery minimum design
 voltages
Date: Tue, 08 Dec 2026 12:50:27 +0100
Message-Id: <20261208-sdm845-battery-min-voltage-fixes-v1-0-5146981795fd@ixit.cz>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBCF4auQWTtJKcWgVzEsSjvqGCmmU4mEc
 HdGXf55L98KQplJ4FytkGlm4Slp1IcKwt2nGyFHbbDGHmtrWpQ4dq7FwZdCecGRE87Ts3h9Xvl
 Dgl10xhE14dQ4UOaV6Teocun/Le/hQaF8Xdi2HVVy8pGEAAAA
X-Change-ID: 20261205-sdm845-battery-min-voltage-fixes-8d404ee3c934
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Joel Selvaraj <foss@joelselvaraj.com>, 
 Vinod Koul <vkoul@kernel.org>, Sumit Semwal <sumit.semwal@linaro.org>, 
 Amit Pundir <amit.pundir@linaro.org>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Casey Tunturi <casey@samaritansolutions.net>, 
 Alexander Martinz <amartinz@shiftphones.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 phone-devel@vger.kernel.org, stable@vger.kernel.org, 
 David Heidelberg <david@ixit.cz>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=781; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=hjeCF5ZUCPbU3dbHvm+8QbG2FzhK+UcmIpzjlzzXtWo=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrF+8Ec14FEE0Yaa4CRQai4XwBNGvIYRPbwSfF/
 itTUScPIeCJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCaxfvBAAKCRBgAj/E00kg
 cn/BD/9bwJKqNwa3kxkxWS8Z7Pj54O9nzcjTfasDOxp6cAgCS0FvPxQ9I1spyrmqaF+VqOpkcUn
 p2hVPvS/xd0bxuvZ1LKdTzaYRBESUHZwZM358Fd7VISHSBYas6cQJt2ktRihmA219Dhro2kngbJ
 zu+rn1Ixr1ftpQ/lf8HXzFNCyFXunBtwB5cNWe/0WZRjA0ro6W6bs84jYqSupoLHj+0NnA4n55y
 VLJl6YFDwo5Y6QftBkpa0c2cKRvmbmpbEZaXZzf3o+N4Q9EIaV/Tgr1lrWBdJ4UN2zk7vJGCO2X
 VoUZm92bQWJra9akqB3p3ExdTd8E40VtyZfq9Ejq8610+vetCymkbRn9Av75o2P7aiznBUynh7Z
 MKbh27SLCFaGi3cbEN900M3My2wzqkcangXyVi/Pe/FtM7wYdP/IUXKSSVlOO2bVC5V/Dx71u3n
 nuaYPvyvJBiJFdhZg2fm922UrdO4zwgebQKna8NXPRBDqXYFqGsGAH6fTSeoiQcrGPbXXgnG4VQ
 GWIkWSNG2S8Ih0Oi097IDU7qXqngqa0y5NH57WYhwOkdokausKWZZsTnO7etT13eh3zCCq2QoyF
 ahm6Pzcvk1ez9hUKyYgmkm5qfh4nDjSZScmNH6vpXDv7+X6+7NzYe0TON4bcbyQrSONqS9YTHA1
 SueeAi+MtAGsFRg==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz

Fix inaccurate voltage-min-design-microvolt values (3.6 V instead of the
real 3.2-3.3 V fuel gauge cutoff voltages).

Signed-off-by: David Heidelberg <david@ixit.cz>
---
David Heidelberg (2):
      arm64: dts: qcom: sdm845-google: Fix battery minimum design voltage
      arm64: dts: qcom: sdm845-shift-axolotl: Fix battery minimum design voltage

 arch/arm64/boot/dts/qcom/sdm845-google-blueline.dts   | 2 +-
 arch/arm64/boot/dts/qcom/sdm845-google-crosshatch.dts | 2 +-
 arch/arm64/boot/dts/qcom/sdm845-shift-axolotl.dts     | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)
---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
change-id: 20261205-sdm845-battery-min-voltage-fixes-8d404ee3c934

Best regards,
--  
David Heidelberg <david@ixit.cz>


