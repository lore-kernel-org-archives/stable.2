Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927507;
	b=h2mF1rLtqQSvFA7imbiSWTQxTulhpKeTHFV0auN+i3DDqrRlYfnku+uVG97+g+DIIrOI
	 Bse8QIYdxHd/gkj7FuLgDtbi50qFHaQMRAGZUX6+zCouoPzQXQn5Bvw1zns0mdheRvFay
	 SHNHd1gGwGLFe7mF+BFRyZPirwMY/jo1aHe+A85tATAlqTNulacflK58kqdzpzYYyvBtx
	 m/8vomSa8Y5h2DPUmkpvBX/RbZJi/+w4YApFrY4WRfUKbxQKF0cJPtkycXrUBJEi4S+bb
	 +7ToMgJhMRKQpj+pYmxB2qRSVyyKo88vhK6bXuipw//bHnl+qnOzfJ0l6DZ4TrkLTJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927507;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gHLuxPDnpbothdOVGJrdjQdyqp2iE+Vo1cLttZe6MrI=;
	b=crgn6a9DcVmxg2Oo0N7yWsGw/YevKhM9LFRsXbPygsh/W9T6Zh1JM8kn/jLlGG0ZQUkG
	 qIkASVqXXdLfWFsHRInJD/6C4D5NcMGJiOn2rGBQKrHfITHYIfP5j7NYex1mU0VlJc6V/
	 XvNKlsGlHeVGBAWSR7WcIlIGGFCaaZU6wVaMBF6zx/98NqO9QlCKzGQ7uYBvVOKL5JTbc
	 rYWC9Ab/eHij8YMrfQ4K9uNQ+AlTP/ymLScgdBravkLMbgprGO41Dc4gDpR8vJfAozs6e
	 NHgR4y110u5rypupl4NRv/BBfSGDNGbANyyaPxOmJVkRCZYrHIHPLEIXrnYwegZsuHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TzqdcgFo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF61A606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 18:31:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TzqdcgFo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26FFC1F0092B;
	Thu, 10 Dec 2026 18:31:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796927507;
	bh=gHLuxPDnpbothdOVGJrdjQdyqp2iE+Vo1cLttZe6MrI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TzqdcgFocf5WvbrgiDrMh4y8sGYIio9U2V1cYAuStjTu7LY9XQ7YWiDw77pKjVVp7
	 5FnQ8BJEz8XhRm1eszVlBslE+D9o5zmPlxbj/VoeqU/tEtkRJNDQGu50NbQyIxjNKN
	 Ycg1bUnJ8xblffOayOQEarklAr/G3BsPNSTBgg1QBy7FHpLBRYA0bWlV167aaNlZT9
	 deH+NmSxjzTLEFnXoRJRV9odj6mEv79ZiaDvzd3oTgnJR+tg+UXuMJG/KpjN42YWOk
	 H8b1cEpSiVDTbYpXRp9QcnP3F/Oug8xp+6ELfcW+D3cEIchnv1BJgpF6uacyEWN+po
	 mXY35f8I+ndoQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Minas Harutyunyan <Minas.Harutyunyan@synopsys.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 1/3] usb: dwc2: Add core new versions definition
Date: Thu, 10 Dec 2026 13:31:43 -0500
Message-ID: <20261210183126.4045930-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121028-handful-stood-a072@gregkh>
References: <2026121028-handful-stood-a072@gregkh>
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

From: Minas Harutyunyan <Minas.Harutyunyan@synopsys.com>

[ Upstream commit 799d9c2750b885ad46d5eea9fb1a331b31e1cde5 ]

Added new versions definition for HSOTG core v5.00a and
IOT HS device core v5.00.

Signed-off-by: Minas Harutyunyan <Minas.Harutyunyan@synopsys.com>
Link: https://lore.kernel.org/r/7fc17fe275a54c8a9e00cd00ffc19e62418c1f84.1708948356.git.Minas.Harutyunyan@synopsys.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Stable-dep-of: 3424a1e60694 ("usb: dwc2: fix fifo reinit in dwc2_hsotg_core_init_disconnected")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/dwc2/core.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/usb/dwc2/core.h b/drivers/usb/dwc2/core.h
index 580dbc1ae3a3c..fbd0a7c939b21 100644
--- a/drivers/usb/dwc2/core.h
+++ b/drivers/usb/dwc2/core.h
@@ -1109,8 +1109,10 @@ struct dwc2_hsotg {
 #define DWC2_CORE_REV_3_10a	0x4f54310a
 #define DWC2_CORE_REV_4_00a	0x4f54400a
 #define DWC2_CORE_REV_4_20a	0x4f54420a
+#define DWC2_CORE_REV_5_00a	0x4f54500a
 #define DWC2_FS_IOT_REV_1_00a	0x5531100a
 #define DWC2_HS_IOT_REV_1_00a	0x5532100a
+#define DWC2_HS_IOT_REV_5_00a	0x5532500a
 #define DWC2_CORE_REV_MASK	0x0000ffff
 
 	/* DWC OTG HW Core ID */
-- 
2.53.0

