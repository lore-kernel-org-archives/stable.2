Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797013942;
	b=M1V8XnqhNd/O9VCoLpygTlCkEhifxPWweVswmFJkDa4loMTVYdOOVY0s4uo1OAVVzI1A
	 L1IW3k4BuC/jMgKQ25B/qb4jHrF19zWUOIJjCngScsY5NMLEx52AWZrXS0atem8GJm+vF
	 ZzGWT7q9T3Z7CyC+BX8BszeeunxHvomCZJdHF11vBo/MwccU1TFJyiFM2EpaM21lepTXY
	 7QWF1qm5KybKMf40fe6tLdxpcca6kaaAukVOhIgJ5cVOLI6KT09+svERe8yyfUOixo6hD
	 5BzVShbt9DYIMC9uVCtaMw/r2Y1GbFJ3LsJ4mjjDpSDEH0kRFTS7x2rfSekCMnVfkIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013942;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=s4SOPaYpV4cCCpHI1G/j8J9Dwgw7uD9zc4+Hmtr+7z8=;
	b=hJ8N6bOlN6oYRA904jBoaaGwUOcZlUltBKmHBeAOjMIo2HCYgq+2y/mrmu/8GlBRDrbE
	 AdXVEuolSD3x5IhdL4VoCMDtKYkXiVBv0xoyZpENJPkfr06YPR6Ge/WRSNKk06KLWCXAl
	 NzfiRGfMup7T3nCsbq3na+ZPM6SpQGwdGktSxsSO0W/3hOnvy0SQKrPokrM9wd00I01JE
	 IiX2QVCOAjfUsyRRbWEuH/4NOBV5C5Lz1uzjS8bunAm1CB573+iwksyJiytkxEVpZ3z9c
	 5wvKsoTfs87YxiApPFTksPDBZcv9MMji8cI4WgofU6CMSlez6zLOVGNUSrkJ+ispI5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=DNTIeLpZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AF20606A31D;
	Fri, 11 Dec 2026 18:32:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AF20606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=DNTIeLpZ
Received: from pengutronix.de (p20030102af17cb000705791b5e148598.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:705:791b:5e14:8598])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id B28C22007E0;
	Fri, 11 Dec 2026 19:32:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797013935;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=s4SOPaYpV4cCCpHI1G/j8J9Dwgw7uD9zc4+Hmtr+7z8=;
	b=DNTIeLpZCnHElKgPS661FsAtPgZB2Z3odYhn3AxU9GbfDtB6spYvpS9ww+FQgwn4v8vxvb
	sfiTV97kdyKLWbkIue//rkbrV2JlM2TG2pu4z6DXWkOxYDv9sTeN2KGk9Uimbl0S/QVdPw
	5B+XiyLbNbQrcdWDevZkL61bXJwkTjqpsEcfU/8dnxtmkcuWuejva3E+qNFUZJxd94jYKY
	qBCfv65n04s9v92dhUG8e3jFsGxnjgRDJqOIxhbss0g9zWGFls5pAvLcq2o7PvEfR3ttbz
	xx/+Hp+1sua9dldeTZMPqGIQq/mmx8S3rXGSIa7gi3BxF9XxdYYrdKTVfL2QgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797013935;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=s4SOPaYpV4cCCpHI1G/j8J9Dwgw7uD9zc4+Hmtr+7z8=;
	b=AyampX5pBRNBl54wBAtmjLCBoTZ3P/i6NRfCGBsdmOZT5KDLzOADjzKP8RAK7RKUX5vPm/
	MJqibc/Tj9x7y+mZLYisSASo6s07l1hyQVfMUMLPlU+akVYgUOdAnjnL9e4LsOjc7VPmZY
	1ecRfXr2aSeLo6VVvOvkxzTp8lsF+46H4Hdb7gQ7+GxywzUaDu+tF9vHyfnSUCrst33GAe
	zEBLz2s0wKDOXf32RA5j0Pv/zEex2DPMEWOXatM1bzlrApTOZbnmb4Wc3Ien+f/r2mXz6m
	CvF9uUfpMaxoYqkWJjDjXK7YBBDh8zIk2C25MFg1n1ZkkMipy4MOai3aj9aoDA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797013935; a=rsa-sha256;
	cv=none;
	b=UpK2rAQbgLF23VHzYy7av6HUpPGaYmb0WnnBXpa3WDMQ1JssmgkVn3C3HWmuh6wZgVKeE+
	HqmIWD6rcm0/VM2vj4gPrw9uHNih1ek54cjILeQBeFwdcpO9urdgexT0GJaWbi9xruWQSf
	ap9YRAVDYwCLfHJQ3atBY/t9FFp9AJic7TcLAtx2NthEDenS2WtichiwzxfqlGK7AGzbUQ
	TGyJ1LepOqfeSKB4biK+hsuUyUuDDlwDs4KJPSwxG8OqpR8eHiABgQffSgXxX7sIM0fsDE
	fBFhrS5xA9uQhHjtckJrdAY1OF9wZe80w+s1ltX7ejTZRbiCd4meYcaD5e3v6Q==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Hungyu Lin <dennylin0707@gmail.com>,
	stable@vger.kernel.org,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net 1/2] can: gw: reject frame format changes in UID updates
Date: Fri, 11 Dec 2026 19:28:34 +0100
Message-ID: <20261211183209.55813-2-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211183209.55813-1-mkl@pengutronix.de>
References: <20261211183209.55813-1-mkl@pengutronix.de>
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

From: Hungyu Lin <dennylin0707@gmail.com>

UID updates replace only the modification rules of an existing gateway
job. The job keeps its original flags and hop limit, while cgw_parse_attr()
selects modification functions using the flags supplied with the update.
A request that changes CGW_FLAGS_CAN_FD can therefore install CAN FD data
operations on a Classical CAN job.

As in cgw_remove_job(), require both the flags and the hop limit to match
when updating a job by UID. Changes to either setting are ineffective
because the job keeps its original settings.

Fixes: 456a8a646b25 ("can: gw: add support for CAN FD frames")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
Acked-by: Oliver Hartkopp <socketcan@hartkopp.net>
Link: https://patch.msgid.link/20261205094741.38176-1-dennylin0707@gmail.com
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 net/can/gw.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/can/gw.c b/net/can/gw.c
index 8a5327d8a00e..a46f781aa67f 100644
--- a/net/can/gw.c
+++ b/net/can/gw.c
@@ -1123,7 +1123,9 @@ static int cgw_create_job(struct sk_buff *skb,  struct nlmsghdr *nlh,
 				continue;
 
 			/* interfaces & filters must be identical */
-			if (memcmp(&gwj->ccgw, &ccgw, sizeof(ccgw))) {
+			if (gwj->flags != r->flags ||
+			    gwj->limit_hops != limhops ||
+			    memcmp(&gwj->ccgw, &ccgw, sizeof(ccgw))) {
 				err = -EINVAL;
 				goto out_free_cf;
 			}

base-commit: e5868cdc60f78420eca34ee2e3529de776d26250
-- 
2.53.0

