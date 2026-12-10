Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927468;
	b=t9rGc57eLVuA+L5Ma/N446K/l+2Y2FBXVSmZOet+9ekHAnm8O5CHOVljV+TstsnaGZ8r
	 t+HbIU5FaHG7f/78+mPWgdIVjy2ARYz3ib6qbnuAMAyLgmQj6AxBrd04446Ax2whBPioO
	 57mNKwlX328XrqBshBCGZOpYWGrmOSV2E3SI26faR6FSZoPhYfTYwKs96v40P1w23DRfO
	 HaMwdFM+1NkIubcOgD6HfQqWfbonUP7cGcbYWmobch6l7tVSQDaMhamYtFU8/JIwa7m2D
	 SNY81B3XPIGHhsTOhfc7IY9AvB4DqPDfwznK2+KgShTfTC7Dt6LA05SERM61B/w393w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927468;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=p0UuDlF1bsys9BgHpgBPvmcHI5PqTHOiDsermvG00Y8=;
	b=ytTsxiinnnEEg8pGs304Wo3Y9MuHbRgTeqLgJ3Nr5m0QOd9y9yME4HX5uXy87gxazA19
	 N+nsrTF4fNDmOII+iFeIo1099J8EhtavvNcvq6n+M9FoVn34w1uQl4T1pH/NtCeUZili8
	 ty3DcURFgOausQHV+WGf8TvPAdxrxby0i2sNAKSSimytisYS9lDo6fuK7OilOUZ+9D/11
	 /7zdl5pcOmJglTlCKzw+MrexQXb8WYI6aVrGKae0YSozY51Vyjnax2ICBj9entyT2sNNx
	 Vc3NtuRv4wgL/axYbf9Rsvmt+4PRUIleeilCuh8GLWQ/LYDPWIm2J5GutrdpwR4UAFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TypoPblU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5FB3606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 18:31:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TypoPblU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C45C1F00A07;
	Thu, 10 Dec 2026 18:31:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796927467;
	bh=p0UuDlF1bsys9BgHpgBPvmcHI5PqTHOiDsermvG00Y8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TypoPblUWOQOYIX7YHCEpcqs/e6+b1FL3w3KTTdmGKMpGlN8kjj9PrrlE2A5ru6+L
	 nAZ8zxv8TidvP7H1Jimr6lls0Ji6mGuaEPURQk8u+0tWvPBpoeE53T7pRTfxvRGmQB
	 Wl0BynAo0PMQgPPI+iDTJqYW8iHcx4LWoQSWysVRNUP/qh0pd+7KZ5lnYHnCqJ9IVa
	 YAWK+8f6NtinzKmJhAxwYmnNRWRtzm3Q73K6kgtsW4npW/vpZvKkqFfkPbPlROA3bB
	 hmP8+w4G9UIO3e6FzYjoOLxlzVqrA6vDomWC7XiNtSSDBaAtJN0Ez2p9v6Qi996mCN
	 rpv2g9IpJ6dfA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: David Collin <davidcollin899@gmail.com>,
	stable@kernel.org,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] usb: dwc3: host: fix dangling xhci pointer on init failure
Date: Thu, 10 Dec 2026 13:31:05 -0500
Message-ID: <20261210183057.4055177-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121055-rust-darkened-5a2d@gregkh>
References: <2026121055-rust-darkened-5a2d@gregkh>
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
index 78e391763d72f..1c45399d20b79 100644
--- a/drivers/usb/dwc3/host.c
+++ b/drivers/usb/dwc3/host.c
@@ -215,11 +215,15 @@ int dwc3_host_init(struct dwc3 *dwc)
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

