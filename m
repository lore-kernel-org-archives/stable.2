Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=183.62.165.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796303806;
	b=AzhtfwSvVLlft5rgEKfX/jy8KqPG2p2rMVYXvfcVQBq3X4zjMqu77xpOG5d/CavliO7H
	 Dr/XYqYMRVaIoN6SX61tCoxF99wQZtirRIFPWPYU0v9IapNYq4QxIl3Mtf02UQGb5rOtO
	 llB9ItZmIashdCQURve0x6xWDs+djGBtsNoG0mmmyobJwJK84Cheh+hl0Fsxkf3SWXLGH
	 B9zNl811bvTnRRXbI1LeZRzQAK9t1uBylIjeIcJHUtQTXJlVN9PI5VpG7PZQNIrMHSxxD
	 txPHoDJ0ys5Ct8vNbSwBGuRJG/5kPq/gpwiGhuyXlvxs7YyGYdEd1BHwWRllT3/5Nig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796303806;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=SkLHK+ThhEOkzlajNXneO4HYg+MRGyx+TDfpE5vScCE=;
	b=0U8sLJ4HI1RRgLAZzuhFty79dX51ypkuzf9vUXt9b9nX8usjwZiuP2xmUfdwCrX8ga0H
	 iV+U/XOHmnQB92+oHuDwq/uUV67mqpQS0o2Xa6lQXqleDW13sZNoaMDTNA8Vs9YKDThhQ
	 wi16j21o6r+yX0vUbcDER6F5sZ11ZNW/zarhjI+lOUDa1/t96sQbp4P5+vEzP3ssZ9eaZ
	 QUDnfU6QbP+gIjGNRA6oylxBbfCWl0Em1Jx0o+x+d7F7gDH6CwuFTlg0wfTmGU+RhqM9j
	 1VmFCCaT8v5hy0gQcDkNAwne1qe0xL0D+ZatnW0elU2pO6IjsPIEXTguP59bAqLs6Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=LOFlAccZ;
	arc=none smtp.remote-ip=183.62.165.209
Received: from mxct.zte.com.cn (mxct.zte.com.cn [183.62.165.209])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60D08606A330
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 13:16:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60D08606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=LOFlAccZ
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jgFWq2pWRz5B7RM;
	Thu, 03 Dec 2026 21:16:39 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796303799;
	bh=a28I0lrm4P0X+fsRTmu2Yh0QNrs+gbD821KJSvsfzzU=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=LOFlAccZdLtBUGQkHEnhg5/YMlDncEPHy8c6O+0Hpc2dsbhirZ4MUGpTI+HcEiQoN
	 Gvo9H43iIREadr9EeVT4yXLi2cAawA6MC+O7InBmtF7viUmrIUjNmjtng8YStNUF7I
	 V6qY8l1NMtFu5+jYQx4TlLTLZ4/SCF89udp+Kmq2T+YzK5yQ3jCRbqVZ96d8lvh8KA
	 MXFR1uHsWMrHXPP/X+xircI+Dl9VFEfh43gpEMdAEbeMrr+aNnX2F2Qx47Eh/gg81W
	 JR8yU9DfUTgeyYTXy2xRYS3Y6IiYIC5ebkzPMYsKaW7FEeZKyTSeSo+7kqJHMLxjhH
	 zDUvi6vkNZK+Q==
Received: from xaxapp04.zte.com.cn ([10.99.98.157])
	by mse-fl2.zte.com.cn with SMTP id 6B3DGYD4085482;
	Thu, 3 Dec 2026 21:16:34 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp02[null])
	by mapi (Zmail) with MAPI id mid32;
	Thu, 3 Dec 2026 21:16:37 +0800 (CST)
X-Zmail-TransId: 2afa6b116bb5995-6657e
X-Mailer: Zmail v1.0
Message-ID: <20261203211637272wcobJSEocEOgELTZemwNk@zte.com.cn>
In-Reply-To: <2026120240-olympics-conceded-8003@gregkh>
References: 2026120240-olympics-conceded-8003@gregkh
Date: Thu, 3 Dec 2026 21:16:37 +0800 (CST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <stable@vger.kernel.org>
Cc: <kbusch@kernel.org>
Subject: =?UTF-8?B?W1BBVENIIDYuMS55XSBudm1lOiByZWplY3QgaW52YWxpZCByZWNvbm5lY3RfZGVsYXkgc3lzZnMgdmFsdWVz?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6B3DGYD4085482
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Thu, 03 Dec 2026 21:16:39 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B116BB7.000/4jgFWq2pWRz5B7RM

From: Shao Mingyin <shao.mingyin@zte.com.cn>

commit f92fe8dea19c743eb9e4d998ae0384344dd40091 upstream.

nvme_ctrl_reconnect_delay_store() stores whatever kstrtou32() accepted
into opts->reconnect_delay without validating it.  The nvme-fabrics
option parser refuses reconnect_delay values that are zero or negative,
and the rest of the driver relies on that: nvme_ctrl_loss_tmo_store()
computes

	opts->max_reconnects = DIV_ROUND_UP(ctrl_loss_tmo,
					    opts->reconnect_delay);

Writing 0 to reconnect_delay and then a positive value to ctrl_loss_tmo
therefore divides by zero in the kernel.  In addition, a value larger
than INT_MAX is truncated to a negative int in the assignment and
silently bypasses the checks done by the fabrics parser.

Reject zero and values that do not fit into the signed int field.

This is a backport to 6.1.y, where the attribute is still defined in
drivers/nvme/host/core.c and drivers/nvme/host/sysfs.c does not exist.
The validation is unchanged.

Fixes: 764075fdcb2f ("nvme: expose reconnect_delay and ctrl_loss_tmo via sysfs")
Cc: stable@vger.kernel.org
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
Signed-off-by: Keith Busch <kbusch@kernel.org>
---
 drivers/nvme/host/core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index d3f4fd67a0..23952497d2 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -3781,6 +3781,9 @@ static ssize_t nvme_ctrl_reconnect_delay_store(struct device *dev,
 	if (err)
 		return err;
 
+	if (!v || v > INT_MAX)
+		return -EINVAL;
+
 	ctrl->opts->reconnect_delay = v;
 	return count;
 }
-- 
2.27.0
