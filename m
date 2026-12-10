Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927911;
	b=IJLzWPqS4GgU7gI9vD/kkv234xx9wdnu9WDxhTG5uLyJul1g2VjT8S0jLWEGtJEh/q4v
	 AZbeT+lk2XKYBol8PxZ9HRjcVGPSSiyPx6MxAaN5drIJRff0Ht7cNc1TE4V3l5Ma4/FNe
	 BK9j+VntHjPiw86rLQ9YzbC999Vh0tU9KkzWBFv1HR9VOB6QuCL625jmX+BB707w3L+H1
	 9+6zyxPGyR1pE8nltNDTVvB1e2KdgjOEhEwRYqux1bsu/gkfe04AHBPSS5iBF9szfJql5
	 7pJtMRkrt/VT5536E36LX0P5cNUUwrcUevvrc4BEnyL5PkzqbPuUvcZCDOBUZY3q0sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927911;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=PiUoskG4yohwwGnKjF59RRwYx7WnnuSkVX4PBqY/BG8=;
	b=dFgct7ltYbl4h918NZfkoJ4itnFugspFIUIlUr67yTBU0KrShN/yTtmD6EYJvQDFBbOs
	 dMDADF2n9cHJ3hSMgpjLArzH+1q1LWlT8eH6UWTHovnrRiHXBYP0JnvmtTeJaG1ztqm29
	 2x6uygWJuqeE3zTFxSZL77vUXUh4ZfWpV2dv3I9Ie7fJ2WiON25QLJl92JkXdPxIaQW1T
	 gOqg3I8/exd55AYNEoaxMaz9+bl7yvGhVUcYHKtUv9FHHIQ7C0tgU6rDpuWC7Njh7YFuw
	 JFkbJ+Mk8sCfzEYHBtssgRHfhBW/RooYDd++ZnDmHGDom/9ZQMlifwunhzs1liZVYaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nKBYm+9t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E7AD606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 18:38:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nKBYm+9t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A24601F00936;
	Thu, 10 Dec 2026 18:38:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796927911;
	bh=PiUoskG4yohwwGnKjF59RRwYx7WnnuSkVX4PBqY/BG8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nKBYm+9t1rf+GAulyYVt6qnCfQK7VhPDkDkxn81zXge9rs4Mm4OlI4tto8fthtcOO
	 mQ0eBgp64EWjNH/a3c8uTv0LY3dHuYdVDXfFsHEey98MMy3n0dIrI4tC0dniT8ATym
	 TRiubrtwh0WpdiEFTKA//kFrShiz1z34qtIea9XcMFDchvQ9ckxvK2ROCIG0Tvm9nc
	 Ymkzglc02yKgll7jKX8HIbxsNuALbxf8GQMpUtVRxi8wLDomy8gVDbAcLsci8VNZS9
	 IpG/eNlJ1ju5l+xxL7p9OIWElIel8OhB0E6GiX/BNC+1Kth0lAx9u4AFgszo27eru8
	 6j5hrqbXjnD8Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: David Collin <davidcollin899@gmail.com>,
	stable@kernel.org,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] usb: dwc3: host: fix dangling xhci pointer on init failure
Date: Thu, 10 Dec 2026 13:38:29 -0500
Message-ID: <20261210183821.4077450-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121055-list-skittle-06e7@gregkh>
References: <2026121055-list-skittle-06e7@gregkh>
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
index 42510a3f8c39c..9afdf4a6d97e3 100644
--- a/drivers/usb/dwc3/host.c
+++ b/drivers/usb/dwc3/host.c
@@ -160,11 +160,15 @@ int dwc3_host_init(struct dwc3 *dwc)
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

