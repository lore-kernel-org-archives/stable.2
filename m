Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797313560;
	b=uIavHXRMHyuG5pPrrImpTeUnLLwa3GWTEGW5HbiMFlr7XU++jc8xFb6l/AeVMgSII53M
	 OXvENJ4bjL0fzFRhiW7ksFGpAslg9KKiFAyLmMOcAKfp5zCggYSKMRpyziIjVkEaW3Xs0
	 FpA9eZLgx0hPsv7GRigl1LuKhOnNX5iL3yCnbz/Hl0f2yIzPOm/2hgaXtCJTY8f/fYpjM
	 sE43v3NbKe6hHJcvQoF1CDYZACL6No+2+bRAYMyqF3bGM8HFJpcKBm5wC2ECwfQxPnZE+
	 Bje7NfMk1zDu3J18+iBTV9U72uG7C/kQEMLAjifMTS27m2+lnUT2eVnmg0ZXJNbv1ZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313560;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=KZO4IGXPT9Zbs7gICDhG3nDKFiqNLjsKy5CAjFU5yTs=;
	b=i2E2tQHbWkHKg2X2A6IInNrKWEKvLf0J7yn4IHk2Ql/hadwa74/V+pGUzfoVikyXr0vs
	 3UGy5CMrNIVAIueuG5/VeFblh9AkuMqORrpvzSXlFzmdhMSqot4p2gXhEHnkGE8f+09zQ
	 jlddgg9xzQQmKFy9QfeAJJx1uGn37buaOOA5YA3ulfwTZpoJusL93o6liMbS42M46lFQl
	 7eZgYOj/e+WKeOl2YolVFVPM923VdmNaAr/srfrYhp6pLTDW5/QHgwlzEfPN3G87ywWnE
	 VmbxhUv/zGeS2l7VNsEvqvDRmLs8h6LOzMx8TRGPNG/OHwx5jKzbrvcm5XcWZkvpKqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=JVioUkfu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25C8D606A31F;
	Tue, 15 Dec 2026 05:45:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25C8D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=JVioUkfu
Received: from dude04.red.stw.pengutronix.de (dude04.red.stw.4.pengutronix.de [10.17.1.12])
	(Authenticated sender: relay-from-dude04.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id BC099201F1A;
	Tue, 15 Dec 2026 06:45:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797313556;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=KZO4IGXPT9Zbs7gICDhG3nDKFiqNLjsKy5CAjFU5yTs=;
	b=JVioUkfumLXXqWQtmbAy1EKhlERIQ2eLpkimCH6EtqjMm9WM7LPZ0kKZLENfy8reZjJtya
	7R8nBdsQp/pxB/Mu6t2ygMgRoyGccV+BlLGtTk0sbAbmkUwAdQYj94kYJPh4Kwcwt/vzll
	Jv9bPwED5N+wNHeI7pWJpvskexkoz7PY1a3AnuuZ/s+XA0WzYAcHC9wiZQPLLZFbinYb0q
	MZBrVQ+pf5ckOxjGkmz/YbjF4LKxIU4OrdryTylNg/rRh9nsw7XL9GaUKHYRPRkhyLvUL1
	588eJUExU55eNZo77Ck0Hl7WmvA22hvWXheN5Y9abfmN5gCMb93hIsPk5cCpjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797313556;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=KZO4IGXPT9Zbs7gICDhG3nDKFiqNLjsKy5CAjFU5yTs=;
	b=QFtNa/S/EfeGTpMTMIOLT8XIUH/yL8TFeZTkL+UVUsopCBS11Kn8l8WYPcZQyGCcSnUdVv
	hBaXLFatp/hZtcAkZ249weWe7hKmzWfVAN0u0eHviukqAOtoTmOMfPzpfnPRHdu5/Z7uTs
	je7eoDLiKQQMC9IqZuNhJjzV3ub6ym/Vpurq4lYRe9Ax6wwJ5HhLJCjJthOS6767LKRx2l
	K3FnBhXmKFMmBmK47ut0auQRBKcz6I3UwR/od+ajMC+/2oGEuffLn3cg7MAXr7RLo2jqq8
	70Z7/rnNpMsJMsoNvrXuZ4w8sh0ukqvfpLjfMYNhIgkRJqgOpuxsCq92o7UNJQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude04.red.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797313556; a=rsa-sha256;
	cv=none;
	b=e6gc2upbD1rp5iBwxA5lKt3ZSwYKZbsCarSA5N4E/sT/zqUvXun1aTO3ZjJXA9gzVMxtkX
	pdy3OCmCuM+O6Lrp/C8MH8engKUtTI7s2KBfvmxNGZbqsnbsGWx3ER3sQYDFoeqwfJIO3v
	gZ8lFHp5/zkDXP7mUDX3rMZlCJph0OJf5cIHOzxL3LsobN1NQUr/Fy0kTM++fvZxVZzenz
	Qx7Om/1BnsSnlrH623vYCZE1JcSUU6eKeaUM10R52h7KHAut8nveRmCbJ0+k9p74BUVsrj
	WBI07RyfauE+MLZotiIlsDMrOlERihI94VFuI2ADTrDRoFYVFYPAYfZYWcRAhQ==
Received: by dude04.red.stw.pengutronix.de (Postfix, from userid 1058)
	id A5CE838142E; Tue, 15 Dec 2026 06:45:56 +0100 (CET)
From: Oleksij Rempel <o.rempel@pengutronix.de>
Subject: [PATCH can 0/4] can: j1939: transport: session fixes for net
Date: Tue, 15 Dec 2026 06:45:52 +0100
Message-Id: <20261215-ore-j1939-rx-fixes-2026-12-13-v1-0-aff464566204@pengutronix.de>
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
X-B4-Tracking: v=1; b=H4sIABDUIGsC/x2M0QqDMAxFf0XyvLC2DrH7lbGHtGYzA+tIRQTx3
 xf3eO65nB0qq3CFe7OD8ipV5mLgLw3kkcqbUQZjCC50PvgWZ2X8+NhG1A1fsnHF06EPaNal2Lt
 +uFHkDqzxVf5/LPGATAWeNiaqjEmp5PFMD7TyhIWX60RS4Dh+gACZN5UAAAA=
X-Change-ID: 20261213-ore-j1939-rx-fixes-2026-12-13-0b9808d4a9e6
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Robin van der Gracht <robin@protonic.nl>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
Cc: Bastian Stender <bst@pengutronix.de>, 
 Elenita Hinds <ecathinds@gmail.com>, 
 Kurt Van Dijck <dev.kurt@vandijck-laurijssen.be>, 
 Maxime Jayat <maxime.jayat@mobile-devices.fr>, 
 kbuild test robot <lkp@intel.com>, linux-can@vger.kernel.org, 
 kernel@pengutronix.de, stable@vger.kernel.org, 
 Oleksij Rempel <o.rempel@pengutronix.de>
X-Mailer: b4 0.14.2

These are j1939 transport fixes for net. They fix TP and ETP sessions:
an EOMA before all data, frames for an aborted session, and an ETP DPO
with a bad offset or a smaller packet count than the CTS allowed.

---
Oleksij Rempel (4):
      can: j1939: transport: do not complete a receive session before the data
      can: j1939: transport: ignore frames for an aborted session
      can: j1939: transport: abort a receive session on a DPO past the message
      can: j1939: transport: honour the packet count of an ETP DPO

 net/can/j1939/transport.c | 55 ++++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 54 insertions(+), 1 deletion(-)
---
base-commit: 4f5fcf28ef40d1da0e6d7fd8334500a1d96b9165
change-id: 20261213-ore-j1939-rx-fixes-2026-12-13-0b9808d4a9e6

Best regards,
-- 
Oleksij Rempel <o.rempel@pengutronix.de>

