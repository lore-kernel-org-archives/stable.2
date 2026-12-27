Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798402579;
	b=KQkZ530j+hOcyshpJRtvuHuBnR2rClEqFubRjdtu5qxfLhsOnEa/lp4Xw3P9AO4IK6Rr
	 ObAechVvelX2LdOZM9rkAHBBVtt3TJQVRFjeBbRF/r68VfdtbC7/8XJcuCcpGOoL/n6Vc
	 rBBYnNt0FAJLi/U0s0b5y3zU4y4Wwwv5W5ZoseWkrSeTdEp2SpmLQD7uwtYgO6VW+2Snf
	 pSyVYfaIsE27U5YdD1RheSoONS2aXQn7enB76gHKjMxxBy0wrhyQd6RTQ+3goajD/8liA
	 TUaqohGwz30t6BvkEwEMFjT56sfDjKS8FZQRMOcmbLpfTBO+ooq6RQEAdUT/uW0UekQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798402579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fKqEI+mUAScUpqaXFLMh+mpyg3TQTPEnv8O0atwo5fI=;
	b=szoO8wYhGKMCLtf2KbqzxumdRgQ06cBSmd0nsPnlcYZubtPdn9On1Rys8yP0zWm3Qqee
	 /xLUM2BIfoNH69H6h+yLKhCKmOwuH+npEeWG/W+TyTfZwXUohkiO9E2cEdpvKfqIh/na9
	 mauGXnZijq5yGse9JnFiYoysezuYF0WtKPa7VJvGv9XJmrTU8jWWT6mR24GXacTQ/sBUL
	 8YiT3J+n2mocx+QbvousI0gKyxdTtqVTvXg85rdVYeu7TTBu6yflcHstNSeLIJfaCziXd
	 OuUzReYiPOFjGEabLEAatG928oaBrETwLvlMb4D75ejiySAK1Mcu6w4fF7h8bRlIMoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ujGoN/fh";
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A9E8606A322
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 20:16:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A9E8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ujGoN/fh
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f152bd44b5so1736819f8f.1
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 12:16:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798402577; x=1799007377; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fKqEI+mUAScUpqaXFLMh+mpyg3TQTPEnv8O0atwo5fI=;
        b=ujGoN/fhV+r8iW+NjIlRjQXllWRuOpbeVrGM4u6wiyTl4tzorLSwtHm0qrb33MWQ/S
         Wa0QRPOnnXQuf1J0/bQEcPwctBf2OGXmE7/M5Q6RocguPdzLX2fyK1STs/mikUa/NiuJ
         VwJMJ3Q0Mqa6r21+EYb5uv+JmJRshUV28N/LDLKqRz0d5ZZvHYjUHpIED/t93KhxFVIq
         uE312+v+YXZIi4e2+PvtPcDvYCHZV+e9JuPkNXFRlLqYF/7pKdHoQw4dlme5Zqu7jBYr
         JD1zeatxuh60iFzVsonlUMLNgNr0TYjOz1tm3//zg/XSOce9P+oW+49LveObA5bunyGN
         seJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798402577; x=1799007377;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fKqEI+mUAScUpqaXFLMh+mpyg3TQTPEnv8O0atwo5fI=;
        b=2OxsFXqJI7FhUJLhYCDybofbWV5bKTuyoloQcCgA2R23qOQRUCpRnIauLI/9FAJtq9
         urBl/84L1VtIyCVN1y2vtLikBDsxrj3NRE9ihz8dwXlzkViu3yooqiENz85TEt/mLOzg
         wRSYaBfxhsKPHO5XsJxkwqxpXyUuIzNeNisoNYjXg6u3usSSKXenz0oE4frPgj1NhOpT
         PxcoMkGzBbTgkDtcozeN88Fir2CeQQPDTE0sf9XaMvi9EQmEWo7EaPflaJakIxK8LE7V
         25HnglpEKXRen2kpQUM2yn6eNqyARQlxU75ULEWLS9uKmwRHsAFQwEovpecTnO9Mixkg
         a/ag==
X-Forwarded-Encrypted: i=1; AL+hErFxtTO4hBmCFYsMBL60jCuy/UzXYEUT/YQaSiP1Umcoe8Sjm8+PRsWDwIuVkrYgTsWahK3YlIY=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7p4UAcFtxvbA8H3cNh1KPu/J5PyPTk2spICx5Awl9RBFG2t8W
	tFAsCnampuYe1FQz6Oz+jTSUdQ7OUyLpz8wreU8i7Mn3EwfGGoRPtevT
X-Gm-Gg: AZFdTZcoSrPhWMlWJNPaltoMTSq5hM+t7nOMLWX+QUMES3D1zeRe+xO/MuNO/S4ibKA
	t7u7RJ0KQlYUDkw3Gyzg7nFKloHyWzXjL/3Vcj51I8VRF5Y/qcpseDB5AKZ5KpDSPgqMQ8LdvSd
	DrdEE+mM5zyFLzfcFxtmpLtMySu7gMTssxDuU/cgHQ+3Vd71SSWnMy7HuwXV2XSaeQJLrB+R1ml
	rWTOIjVwzehHfdSprQvV9wP3q7FnG2GKssu5C1ymw7rGiixS1xv1J6In7lU/9Z4RGvhJU1sAGJI
	QfXdQ27ifRIG4zRbuHRUqudq1XkJkK7lyfUGN0PUSelpdj63MgFk8y/veQilBXwDM8RR1dsgW0p
	Uemc99caHJkacEN3SwEwvwco0n0duvxtZ5H6yH22GR6oC6DXoVelBQ5fk41Kz+88+2u6uM/Xk6s
	E92X+5Ul0Ru+xB+duBymH6ANyzJxp3I+48F5DyrPLjFhvtnVheeiT1cgGFIsZZz+0W0BjEx0KKB
	+P86Vz5KAo1g7PfJgRRND1l5Qgi0Q/LzLifB4kiQfFANMXFEKr+hyL4AxCgYJdBL2/7Sz5lJn8O
	BYE172GsU2sooYZ87kEpqscbUzWYTk1IGVpF21/MKH7wuNt2H7INFDSiT5oWYnCfntKl1Vw5CFO
	Z+NGBBsRh48q4jPNuDelDvxbiH/r/BK2Gzgvshy5JxpqfWvIDTtMm53PT/PcD484zu29LYFjIED
	wwzdWh9+vcSRQjjtMohhSDOY2crCnGExRMUiXfEFvcr/x8cHZV6OFIT8+Eu/PNWfykP/omZTMlv
	aU=
X-Received: by 2002:a05:6000:2c0c:b0:4f1:4fa6:62b2 with SMTP id ffacd0b85a97d-4f14fa66482mr18380627f8f.20.1798402576823;
        Sun, 27 Dec 2026 12:16:16 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-a031-d5f9-01fd-ca52.ipv6.o2.cz. [2a00:1028:8388:a84e:a031:d5f9:1fd:ca52])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ddb8cb2sm30863319f8f.28.2026.12.27.12.16.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 12:16:16 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Madalin Bucur <madalin.bucur@nxp.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] net: dpaa: Do not release a channel that was never allocated
Date: Sun, 27 Dec 2026 21:16:14 +0100
Message-ID: <20261227201614.42268-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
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

The driver releases its pool channel when the module is removed. It gets
the channel in the probe function, so on a machine without DPAA there is
none. qman_release_pool() then uses a portal that was never set up, and
the kernel crashes on a NULL pointer in qman_query_fq_np().

Release the channel only if there is one. Tested in QEMU (arm64 virt).

Fixes: 9ad1a3749333 ("dpaa_eth: add support for DPAA Ethernet")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 drivers/net/ethernet/freescale/dpaa/dpaa_eth.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/freescale/dpaa/dpaa_eth.c b/drivers/net/ethernet/freescale/dpaa/dpaa_eth.c
index 7846a6485..3e2e2ae20 100644
--- a/drivers/net/ethernet/freescale/dpaa/dpaa_eth.c
+++ b/drivers/net/ethernet/freescale/dpaa/dpaa_eth.c
@@ -801,7 +801,8 @@ static int dpaa_get_channel(void)
 
 static void dpaa_release_channel(void)
 {
-	qman_release_pool(rx_pool_channel);
+	if (rx_pool_channel)
+		qman_release_pool(rx_pool_channel);
 }
 
 static void dpaa_eth_add_channel(u16 channel, struct device *dev)
-- 
2.54.0 (Apple Git-157)

