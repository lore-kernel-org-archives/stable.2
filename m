Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927037;
	b=ApniTrmBSshs/JQpAtB9WYDM6RkDs+4NweTY8NDfAsStA2HVtK1bTYjOuM1uOyIwssJP
	 POg5Z9+UiB7HCdpJPuG8d9nbWDgpf6lgbjQOKLRV+eQCZLz5BHvdYd2nLrUJ7wwF1t4yV
	 L6nDTuL78EkeX/lfEhfEuNQS7VZoljn+KCSFef/9zRJ5b9KUXPbaziBafVmctjxMVnh31
	 1MzOsi8NaisPK4Uq3wSJkIot+/41o7AFfdAbdeXAtUeA+DU5xUUo9B99OcMXmZ9Kyns3C
	 zu6qWkdeVprUPEIBEG5R/eCDogQc1ZOVGrFxOHcBAgp5+magQIOZYazuTZ7Zlea7+RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927037;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=EXgG2wKAM8HHk9Tpcd3N/kKViL/HjNcuc7w8/TbAScw=;
	b=o8qP4+ZBS1Z1DEHU2FnwJ2/IXOOhjYEbuo4WFdE32QrUDZW9HvCMsmtPzEMwmmFhwf6t
	 MCJEVTvx08VpZu6SPEQ7LRi0T8z4Ui0456wFwh46zoItCQADMA0PChgQ3IPz5iv777wrW
	 zUmJu7+E+jtrHYUPMOf1kkJ2p4mTlujZs0HoNCld7hcoxgfkcsxIfdkaTMLCNfxu74cOz
	 XZRKsdu5Rg4odVwGhB4zfvrelolo5vmcQh2cbTZpLaw6lhIIuKO4ePtS/IRs8jcrbCb1X
	 dts8Me8Dk5FcAd6UTQ2OORMM1b7oodssB+Mse2AIw1PHgsVU49/46Zj4rBRi5/B7+iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WaHTPTSL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A7F5606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 18:23:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WaHTPTSL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56EF11F0092B;
	Thu, 10 Dec 2026 18:23:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796927037;
	bh=EXgG2wKAM8HHk9Tpcd3N/kKViL/HjNcuc7w8/TbAScw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WaHTPTSLJloKPb/da04UycKCkVuBfiO6CNf6dOPj/9vjQ8UVFBsovMfG9n4zULWRo
	 cOi0v3Y48Yu4eD5zUixlD/I2EcGKeNiMv/fm5ms+WOLFZyN67iEyxQX8YKWmcEN6Tk
	 yl/9ooUzaFNa713dGoUFElbg2w913AyLIAnG1UuSwOdB5/UtMCP3pxVaMXiwAPYlD0
	 JSqxCKsf9JmRLe3iO3nz9Nlr41y5rZdTa7lMdvgqtU+sUpYBwKO+rXQML+kW7IYExc
	 0BCJhMPA3p48/M3QN7jpoZ81QJW6CN0iVMhgqF4gZaO9zv2EJY4z5WbWXJuOX6vRnA
	 nTIyp1oImvMKA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: David Collin <davidcollin899@gmail.com>,
	stable@kernel.org,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] usb: dwc3: host: fix dangling xhci pointer on init failure
Date: Thu, 10 Dec 2026 13:23:55 -0500
Message-ID: <20261210182349.4045896-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121054-unlisted-scrimmage-8613@gregkh>
References: <2026121054-unlisted-scrimmage-8613@gregkh>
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

From: David Collin <davidcollin899@gmail.com>

[ Upstream commit a3fee4e3cebe7094864b0c9d0a6176fc7941ff45 ]

dwc3_host_init()'s error path frees xhci via platform_device_put()
but never clears dwc->xhci, leaving a dangling pointer that
dwc3_host_exit() dereferences unconditionally on removal/shutdown.
Clear dwc->xhci on the error path and return early from
dwc3_host_exit() if NULL.

Fixes: d07e8819a03d ("usb: dwc3: add xHCI Host support")
Cc: stable@kernel.org
Signed-off-by: David Collin <davidcollin899@gmail.com>
Acked-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Link: https://patch.msgid.link/20260905164448.209348-1-davidcollin899@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/dwc3/host.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/usb/dwc3/host.c b/drivers/usb/dwc3/host.c
index effb703baccc7..4d2612604a2ac 100644
--- a/drivers/usb/dwc3/host.c
+++ b/drivers/usb/dwc3/host.c
@@ -218,11 +218,15 @@ int dwc3_host_init(struct dwc3 *dwc)
 	return 0;
 err:
 	platform_device_put(xhci);
+	dwc->xhci = NULL;
 	return ret;
 }
 
 void dwc3_host_exit(struct dwc3 *dwc)
 {
+	if (!dwc->xhci)
+		return;
+
 	if (dwc->sys_wakeup)
 		device_init_wakeup(&dwc->xhci->dev, false);
 
-- 
2.53.0

