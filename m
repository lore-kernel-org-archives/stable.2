Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750422;
	b=P5WcsKjZlzpSERWw9hnUPSBdsA57zw76sTndsNbn8lmmZv0DiBoE+mMDPA44KAMnVdHN
	 7Rqi2vENnxinC7E9QB1BhjBGN9r1qpitpstf34yxuWdjULw4uVBCcxVWPhvwsc1hnHj1W
	 jfWeq+j8iygPk17LOQHxbgqu2Kz9VVShEElXRxqSTskm4WEuF7x3FEHLYJqFrbyJxKj3G
	 6a4HJln3+TEwFPG0Db9X3We2ieCO691Oz936QsMUGSF+3fLs8uInLaX1lm93VeZg5ttQc
	 I8ZwiNN3YfMCSo8NIAt3/FAnBn+P1y8eDA2KbOWNGbJqB12xD+W98oGjKRwIAJBb1gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750422;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=TEmm0XAwzYHsUKtSiTfa3DqpH4nlMnpC5ZRjbtpVS5g=;
	b=KJTsDB/OKZ4cMjXDIyin4MPgm+tmbKglq5BgAIDMfvfegzDRfAseBsrKAg1ag33XDWM4
	 Tn3zcbFtalsf9+YMuD1is4J0w1JspqfQvxxP3w52C6LLe3PXiRDl+7EpGW3Tb0F0sSgte
	 dX5nPV0k/RUVOHduGu8KvZAKyl/7hTzBfzgfga+R/S7cxujn9VXCiOY10K+A4SKdzVorQ
	 pah0oN3h7XCRvDNENPXqmPHWAswRoe15a1hB6E0TneRpWFK2D5fkRzprMr/vaFBkdg5jx
	 JVqLxDETUpdJcfoLkeGGse/PZWMJjwvuhL9mAn0fjXtVN6iDPcslgtnY5eWiP3GT+rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CJb7pOqT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F4EB606A31D;
	Tue,  8 Dec 2026 17:20:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CJb7pOqT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD1821F00936;
	Tue,  8 Dec 2026 17:20:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796750421;
	bh=TEmm0XAwzYHsUKtSiTfa3DqpH4nlMnpC5ZRjbtpVS5g=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=CJb7pOqTkW4JsyPJaz7uq2SPxW0UPembKkcB4vEF+21JDRT0K2j9cv7jmfS77xwpG
	 nUHb73GCEZ1kq0aIr7ajpsqj1egFG+TVAdmejhiBwKfBJZffAoa7qiLyfkHFgoghlJ
	 02sSB5SPaKwKI09d7o4d0+0EZrlMVyLoAYFTGKdGhDrNOzLzC05+lsCjWBxbBosNrp
	 ljDY+PQujrCCogwzJWmg/Z3JU7A4PTyFd11WQQLDG1G18NSJXpndnnU2YtIJHLFR9e
	 dU7ws4KGUBuKvFBL4i6utvyPKsQOPFFm5+VT6pZiNm70TKE1ptwRNTQ2EHx5dQRBgE
	 q1MBF2RYHOQMA==
From: Brian Masney <masneyb@kernel.org>
To: Paul Cercueil <paul@crapouillou.net>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 "H. Nikolaus Schaller" <hns@goldelico.com>
Cc: linux-mips@vger.kernel.org, linux-clk@vger.kernel.org, 
 letux-kernel@openphoenux.org, stable@vger.kernel.org, 
 Brian Masney <masneyb@kernel.org>
In-Reply-To: <29a4e27e5efbfd835f9f35ea68d00a5e74ce2a8d.1796745505.git.hns@goldelico.com>
References: <29a4e27e5efbfd835f9f35ea68d00a5e74ce2a8d.1796745505.git.hns@goldelico.com>
Subject: Re: [PATCH] clk: ingenic: jz4780: fix the CGU gate bit for
 JZ4780_CLK_SMB2
Message-Id: <179675041098.189647.14018898196530141593.b4-ty@b4>
Date: Tue, 08 Dec 2026 12:20:10 -0500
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
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=335; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=g+LPi44x8kyyoBbCWpZzLoC2En/u6lyYqcuTyq3nO7g=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLIlbHy+zHJbcmCx51+rZ/Gt669eer5wEpultbHN1b0na
 iUWMgqXdpSyMIhxMciKKbIsyTUqiEhdZXvvjiYLzBxWJpAhDFycAjARyX0M//QrU0wP3jJRDp+w
 abm5q6y3esz1U82MPr+eFB44elKx+DjD/xIOk+bnLnv7Dl6frBGz7cYhsU/3c+coJx3rYJQPV87
 j4QYA
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087


On Tue, 08 Dec 2026 16:58:25 +0100, H. Nikolaus Schaller wrote:
> clk: ingenic: jz4780: fix the CGU gate bit for JZ4780_CLK_SMB2

Applied, thanks!

[1/1] clk: ingenic: jz4780: fix the CGU gate bit for JZ4780_CLK_SMB2
      https://git.kernel.org/clk/linux/c/0429cc2a3e7e

Best regards,
-- 
Brian Masney <masneyb@kernel.org>

