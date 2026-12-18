Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797589246;
	b=HG9r9ylQLJOoOfXNwVsHNgFek7s2hgf7k6v57kRD/0Y9ETSp9weJvk+rny2FmLJ05I3r
	 qWZiDdqfjtqRro7DQ6hRS29WQdayvUm6olgovR+fAe1iOFdSggIf0Ky3UKdqqQeeseBVs
	 52grDe1BHlDyEe3iYVYsFAyGgxCOxKsaC4v2OoVqUdkjjHmhJeLnrwnBamohI8ahhDPgZ
	 bcxN52DmeYH4gHeiPdGbGWsccYi5GZ1Uxn7u4TnRi44jv7hklPTW/iegZKSEdyiB4MQsm
	 reELOj5688rbKIrjvoAv/xTTvdeFuBss0K3pSPI0LGxnXcUWM9NM4Hp0zIxN8dgOXOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589246;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=e+u7aG9DjHUT5Ui0nlSVYaRxj4abs/7xdcOdBOFOGKw=;
	b=BBxoWD2Wi2GzkqqDuhUaMk0taLULcahltBKu7XAPZrGYDBx/qkQrvcG8mVkrxlXM61Fh
	 VuU9Vt2k6KgGPfRMIgS8uAAVMZvyUaKMpR99eK82PlLKx2Y1jukwSYJ3NMhNzgWnGlBWF
	 tSyjBAt5nmeX93TZl2QpKgKSLykCihy6ldtJjzSgH5dgTOkDT7vMHMIIph9YABaMzBLnl
	 n5Kc5no6ZmCrrNhRaC4R0mHxZuo2QSY6LTZfTuuAlV63SyUoAK7v/JudBkhOxSm/PaxwU
	 +RrDSZyoeX4vSn9ll2zUAGZtKaihFdx56j/f2rcZXjZA2AWiXmJ179nHvg9QdMu5q3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=aWxdvkJj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 489EC606A32E;
	Fri, 18 Dec 2026 10:20:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 489EC606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=aWxdvkJj
Received: from pengutronix.de (p20030102af17cb00ce3a85e7338f6e9b.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:ce3a:85e7:338f:6e9b])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id B8963205AD5;
	Fri, 18 Dec 2026 11:20:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797589239;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=e+u7aG9DjHUT5Ui0nlSVYaRxj4abs/7xdcOdBOFOGKw=;
	b=aWxdvkJjyLeXKAt0qwuVHRqcBg0hlwuEVisntiMQpGZCm8FTNrMAczMeR7hblwUfMTO9DJ
	iWN6nB4TM6nipKtJMwPZJl5qRH91ejLZp7Mp89FsYuLzz32/+9F1vpAKNyXMpdVU6eVj/v
	wUCu8ff4ZMXR/Pt8OtC9+6RBNI2nXLiLz7vZjNmU+ztabJ2utqG3Godadf+Ms/du6prrnC
	0ttqnis3MVgn3ZVa6vcpZTWIlE9fgchNOYCTmEC012FXXEhlpB0IQDOujHec5WGBp/oJtA
	67sXPNAWULik7fO5K9XKa2unNIyoHeUliXS+G3FGapriImd6N6zVsFdFIx8baA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797589239; a=rsa-sha256;
	cv=none;
	b=fwKWAFCTkEiGOkoIjdS6rJKuYPZjIXQuZCs/grEYhn8uk7VXitehBJjepIMiXkcXBpgz3+
	iPVcgfoQvc4y58/HhVF0FqLGoGu01zftZMFhaYbCWdKk3dbsdiNaZhOTI2T6FFd7PAa86r
	nblHmqpDwmphjjuO+JQ08nr9lqPeyJg0zdz8UQrqfm0AxcELeRkd32JhALOPuP65H/vFCD
	bGFSeJwDeXxx7wxHcSgd2KDjikrzX4boEuUaZMWIUy9sSKg4pq882HOuk/+I6rczRsLB5y
	Xl4ggvo0y9VfXbAWIrvkC6rp2HXmRsig3LgqWSamMxkUJg6I3hJ2g3H0G7PFRg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797589239;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=e+u7aG9DjHUT5Ui0nlSVYaRxj4abs/7xdcOdBOFOGKw=;
	b=VBrL9u5K5Xm8o9CPDGwwi1jyBvnoMTkspDurrlr0HjQtnoDo0S0uhMasvmLi0lKDuE8kpR
	TT4wX+7V/lJwdcsSjNMZ/UkJGQW0c9mGmqTBuijuZ9AJY1m7DI2LVzh8VaZ3E3ADebTYZG
	Jdto4cEFymczllYM/WAsLZlS5TSxyZ0gptieBhv8lIyRGXyJLrEdhaz3gGZkPa9LbC0rXu
	zbYJPu0xX//+AFyIZ6yQXETmjNLZddJgC7P4HdHMz1ceLaHP1TYjwq9LVPqcGdZW60bFvu
	MjxADHwIXQKeh6Arj20nmce99AceGJ1BUIH6iUzbqIHiy1IEkwb1JqriS5WIKw==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Wentao Liang <vulab@iscas.ac.cn>,
	stable@vger.kernel.org,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 05/16] can: flexcan: flexcan_setup_stop_mode_gpr: fix OF node reference leak
Date: Fri, 18 Dec 2026 11:02:17 +0100
Message-ID: <20261218102036.781628-6-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218102036.781628-1-mkl@pengutronix.de>
References: <20261218102036.781628-1-mkl@pengutronix.de>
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

From: Wentao Liang <vulab@iscas.ac.cn>

of_find_node_by_phandle() takes a reference on the GPR node and the error
path releases it through out_put_nodeq. The success path returns before
reaching that label, so the reference is leaked every time the stop mode is
set up successfully, and the node can never be freed.

Release the node reference before returning.

Fixes: e9f2a856e102 ("can: flexcan: fix an use-after-free in flexcan_setup_stop_mode()")
Cc: stable@vger.kernel.org
Signed-off-by: Wentao Liang <vulab@iscas.ac.cn>
Link: https://patch.msgid.link/20260917095302.2145506-1-vulab@iscas.ac.cn
[mkl: update Fixes: tag]
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/flexcan/flexcan-core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/can/flexcan/flexcan-core.c b/drivers/net/can/flexcan/flexcan-core.c
index e9b822678213..1411343d941d 100644
--- a/drivers/net/can/flexcan/flexcan-core.c
+++ b/drivers/net/can/flexcan/flexcan-core.c
@@ -1986,6 +1986,7 @@ static int flexcan_setup_stop_mode_gpr(struct platform_device *pdev)
 		"gpr %s req_gpr=0x02%x req_bit=%u\n",
 		gpr_np->full_name, priv->stm.req_gpr, priv->stm.req_bit);
 
+	of_node_put(gpr_np);
 	return 0;
 
 out_put_node:
-- 
2.53.0

