Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797589246;
	b=g5uzjYlYtdI8+LV47simU5AHxuzYdimxW+A4vYuzdh5e2byamv12O9lDl/p7PoymEtNa
	 uHWZYIWk9xhzvZY/NGK9BUW9iewUdQJGc1+rT2uVhTnARSV2yJX3jvJx4cTGMdkv9t7pk
	 wA1SK1wY7TgoE9R+cf+E+BrsbqpeGNu5pdPKjrLOtG4P+14dta4CBXxIKJeCGfdW2ZEsT
	 BN273l2q8NxKDALXnSooYMe1ZbwUQPUa+d5m1CSaq+yeMo2FBLYcjznBxtE29skIyH5y2
	 CO5Dhyvi4Ig92LYVTCfGQMDaAuCPXYUT9WnO+tB3vM0Cv/FTwSpl91V/Yq7ngQ8UAww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589246;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XVfaiHfN1z0sLsRST89F+gSzK1DVg/e0PZJQCFq2CAk=;
	b=M1SLILCaHybggehe1w280hzl1yjrpXPqhkeFTakiieJsmsgq8VYql8e/UXhgSxHyYedA
	 inYAPChlVZhon95Yy28+NK66odYWfvofTfiDrK50GUOQ2UZ1d/njFyrtZvV+fDK6GjhHM
	 sQGjFUmWe226FwE0/Ge3Dcg6bPGscJY+rhAkPU5BorZr3CpbvgC5xAdCPnzmGH0b1yoCh
	 1tUx3g3XDPrzZXNDizXHc0LdARBQZKWd65yfAsdqTrxqHu/t0EM2brYw5UaG19FfpF9wC
	 tNH5cQ/byYjFW9d/LjIdGv2XdcC2STWISV1nJfNQ03KJzgwx0kYvMQpbfcNOHi0cc9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=ebLCaqQW;
	arc=fail smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFDD6606A339;
	Fri, 18 Dec 2026 10:20:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFDD6606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=ebLCaqQW
Received: from pengutronix.de (p20030102af17cb00ce3a85e7338f6e9b.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:ce3a:85e7:338f:6e9b])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 55AA0205C52;
	Fri, 18 Dec 2026 11:20:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797589241;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=XVfaiHfN1z0sLsRST89F+gSzK1DVg/e0PZJQCFq2CAk=;
	b=ebLCaqQWRPpy9B4iEUMbewJ1pJg7SU1grg+w8PxteA+chJ9dFe6zwroH7LTcvBOs6MSBjN
	+7NlPY3Zkoy51vIfV++pnwMsMbSd/RFauTefRPKmM1EsesD1a5fxSstiaPOitBtEmm0skN
	luyDruBOUOWdRIewxIB3QJTsaLM7BmyTafQXP3hdCngIkgXzXEGNND69NV20/+1CpypZMQ
	BF1/yot7i8Exni8mM88tdliPjG/hJ2FZtshktjH53Z4F78tT2KOJGOV3d7xYezOwuPI5po
	WcH1ldgq+JDEpuVkIHGw9aP3Z6h3FSKPiIceRczv3n6LiveqzX6XudLVLBtqxg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797589241; a=rsa-sha256;
	cv=none;
	b=V3bx9dbqGSZ4xyfhbeVOrLvv8pZx3O1oqhxSBQufQIkNy600qDiVP9GApIDx3Mco6dSz1S
	bVmRLTE2ilaRkPDyW9AH/WG/QR8zUwbmqJTnYVo/o9lGLp9/gzm8jugHJ/cgIb/gX55HCP
	s4waC80c5e3+sRtzxJO0CIHfBuquyQPJYX/fqO2vsCSDJRhI2jEpdKDg0UYgl/YGsBCggN
	F1BfhbVqrFab5LbSmxxY9+snEkxkMonLVEFaDqG2aaQJOmL6vmDj0S3xF4Lxucn42/57/v
	RJPzejQJDoPYq4YXnImudu773X7RJBtvgIfx/qdtZ2XDvQwEc2pkdkgDoiNMEA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797589241;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=XVfaiHfN1z0sLsRST89F+gSzK1DVg/e0PZJQCFq2CAk=;
	b=Pau6znwJyM3rWkM8DsBmOoeofz+hrP6pHsHNJr81SzvRxj9SG39wk4XVmuPTwDZ0/WREpU
	g89IWb/r7PzX426giAuKinOjVX4FVBWyoJyo6b+jz5RgV7jk4nnmgIdcxNYIFduB0Xhdfm
	di1hlirIBJh9S7NlndcZc4aqJU+bNIdLBg8L52HYgXS/o8KpgY8xhO86zCugyOMx8JutF+
	ZvDNLZMMx5H2yqwjw41/chPaxXH30ra72qkV/+1W6vLtlzruzLeDJ55FJpOJ6dkaXRfruM
	ukBp/a9CJJFTDHviZXEWPKvYT2dRIW+3gC/Z5WoWTsdtxDJv+8phL3nE/ls55Q==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Fan Wu <fanwu01@zju.edu.cn>,
	stable@vger.kernel.org,
	Song Li <songl@zju.edu.cn>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 12/16] can: ems_usb: use usb_kill_urb() to stop the intr URB
Date: Fri, 18 Dec 2026 11:02:24 +0100
Message-ID: <20261218102036.781628-13-mkl@pengutronix.de>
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

From: Fan Wu <fanwu01@zju.edu.cn>

The intr URB submitted in ems_usb_start() is not anchored, and its
completion handler ems_usb_read_interrupt_callback() resubmits it, so
it stays in flight as long as the interface is up. But unlink_all_urbs()
stops this URB with usb_unlink_urb(), which only initiates an
asynchronous unlink and returns without waiting for the handler.

The handler can therefore still be running while ems_usb_disconnect()
frees its data: it reads the transfer buffer dev->intr_in_buffer, which
is kfree()d there, and dereferences the private context, which is
released via free_candev() together with the network device.

Fix this by stopping the intr URB with usb_kill_urb(), which waits
until the handler has returned, so the frees in ems_usb_disconnect()
happen strictly after the last callback.

The handler treats the -ENOENT completion of a killed URB as terminal and
does not take RTNL or any sleeping lock, so the resubmit loop is cut and
no RTNL deadlock occurs.

This issue was found by an in-house static analysis tool.

Fixes: 702171adeed3 ("ems_usb: Added support for EMS CPC-USB/ARM7 CAN/USB interface")
Cc: stable@vger.kernel.org
Co-developed-by: Song Li <songl@zju.edu.cn>
Signed-off-by: Song Li <songl@zju.edu.cn>
Signed-off-by: Fan Wu <fanwu01@zju.edu.cn>
Link: https://patch.msgid.link/20260923030522.409344-1-fanwu01@zju.edu.cn
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/ems_usb.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/can/usb/ems_usb.c b/drivers/net/can/usb/ems_usb.c
index 24cf8f651f8f..2d31f0b86859 100644
--- a/drivers/net/can/usb/ems_usb.c
+++ b/drivers/net/can/usb/ems_usb.c
@@ -748,7 +748,7 @@ static void unlink_all_urbs(struct ems_usb *dev)
 {
 	int i;
 
-	usb_unlink_urb(dev->intr_urb);
+	usb_kill_urb(dev->intr_urb);
 
 	usb_kill_anchored_urbs(&dev->rx_submitted);
 
-- 
2.53.0

