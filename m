Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926653;
	b=kpwSP/vXo765Rr8fydPaqKCK9a9hrtEr4hpZDBPocw1bBOK4+9qEwLSyQMGOrc0jy2vj
	 U0Zp5OAOTQMfRl8YhQPDjJv5VIiZ2LdNmrdeCARteGk/2TZLXcDEyaH7nJYrYpDjsUG9B
	 ci7imJ2JHDblsjmiQEPUQ6zx2utU2RzadnEb/N+mmwW4W3TAAt9bA0b1OGAiQVqZrorre
	 XdCZtX6FU+uc8oOtqx9qyEZFepeYhVSP6/5F0g733Ky6oE7u7UYRMnldeNVnWv0mfe5I0
	 aaFvtAVzXn9RqLkoXgsQsuYweUMJL1ioF81ZkFNTvDt8ptIcElcAs34cY727t7y3ncw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926653;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ueU0138s0sEL8D0ur9VUhtMMTNCJF9whCLO/o060DDQ=;
	b=Z+mY3MymVZmNo/WJVTYuboJO9rSQZPGRp9Fyg6Al43fG25A6nxVjbgJZXnkhogy/0cuS
	 A5GlzXqpbrAcmfJ+1vwwiv9wFff0CrsOe7h2MDlZdLTH80DhsFn74tXA4k38ixQhfH0k1
	 EcTUDsI6V1QaxhwkEIJD8FSWbuMfRJ27X2tWbqNXf+IbFXbsVn5ivt6u6zX34i+aFSKKa
	 57avyJUDr8k2ulNDtJgevGFqus9TYUjT3tjGz1CwaU4pwxERmC/eqMpWUPgKwLGnSmPl4
	 WqmeDkTN37IhHcRNdcgsG+HDA+cGZzb4RrJCfAFynjkE2wa2TQr+etoe6hfUiX+hWQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jY3tQXuM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6E3E606A325
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 18:17:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jY3tQXuM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BD031F00A12;
	Thu, 10 Dec 2026 18:17:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796926653;
	bh=ueU0138s0sEL8D0ur9VUhtMMTNCJF9whCLO/o060DDQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jY3tQXuMYiqlPX6od81l/vtb2pKCAf8FJSsHO52FgU+UYGh6R0Qs1r6bqlp1u3Od4
	 TLPNdm1HRWtaTzXG15FDBuZsb5KNHKXoELWjLIETXyODLcJ6HGhQ0K4PsB/PMXnpSh
	 t3lHwkXEfbioOGZWjMnoyiajWLNyLGT6ABJwPvo9xE9Hveh4dW1GsdnbdSWx+d+5nz
	 RiyI+SIAZSjurquoh2jaJMujcj8LHl8n3N1sKDE5pyT4juN2gbnJuY0GgMb2UXBDq0
	 tAYEyTvGc7SLjN2TEdA+cLxuBOiFpaMxFUWWh5y8DWckYOwNyHpTxhyZC1vE5IWAhK
	 IpUq0Gktok1ZA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Minas Harutyunyan <Minas.Harutyunyan@synopsys.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 2/3] usb: dwc2: New bit definition in GOTGCTL register
Date: Thu, 10 Dec 2026 13:17:30 -0500
Message-ID: <20261210181649.4013059-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210181649.4013059-1-sashal@kernel.org>
References: <2026121028-trembling-dreaded-204e@gregkh>
 <20261210181649.4013059-1-sashal@kernel.org>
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

[ Upstream commit f73220f7fda1034b17fd5739965b73066ba6e305 ]

Added new bit EUSB2_DISC_SUPP in GOTGCTL register.
This bit applicable in device mode of HSOTG and HS IOT cores
v5.00 or higher.
This bit used for Device Disconnect detection with eUSB2 PHY.

Signed-off-by: Minas Harutyunyan <Minas.Harutyunyan@synopsys.com>
Link: https://lore.kernel.org/r/21e4401895d586afa23c3fa3d3518bd4b7ebd4d5.1708948356.git.Minas.Harutyunyan@synopsys.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Stable-dep-of: 3424a1e60694 ("usb: dwc2: fix fifo reinit in dwc2_hsotg_core_init_disconnected")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/dwc2/hw.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/usb/dwc2/hw.h b/drivers/usb/dwc2/hw.h
index 12f8c7f86dc98..4b5a876b13ac9 100644
--- a/drivers/usb/dwc2/hw.h
+++ b/drivers/usb/dwc2/hw.h
@@ -11,6 +11,7 @@
 #define HSOTG_REG(x)	(x)
 
 #define GOTGCTL				HSOTG_REG(0x000)
+#define GOTGCTL_EUSB2_DISC_SUPP	BIT(28)
 #define GOTGCTL_CHIRPEN			BIT(27)
 #define GOTGCTL_MULT_VALID_BC_MASK	(0x1f << 22)
 #define GOTGCTL_MULT_VALID_BC_SHIFT	22
-- 
2.53.0

