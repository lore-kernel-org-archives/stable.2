Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928358;
	b=it+zg6HBawD77a1AehmNWJyTOaL/iCO7vvzVa8vHT3m4g2jAD++QB0ulirDawelnyCWr
	 g9mY7lOwHcWldStjcRv0MgkAkxcHN1OBt9jvOcMl3E39NcznBqkt9rQVy1bsS/1jnHwYW
	 46fi1a7jWR/H29QUEmurMq7QamaTAnBdcDjyTo1T33hsaWXIYwrwM8OjIvt5tSrWp3V/U
	 xGMPj7eMq4EoCh0GTNtkOWR6vRUUSr5vP8KVLrVtDfoBoHbs02Hy7vngww+JgsNmaBpiC
	 w60UcMYeyOvSY6KMtuDRX6q6OgsPhtXYuTcMgSpIIGHdhAqUjrPHoAb7cLJ48/pVETA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928358;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=iMRqhZ/FMPwVi+9NSZsCoPVf2GMuh4llcDZOoJesP0g=;
	b=gI1NJHAWAjXzSr/UMHXGmeXube8GSo8Aki+51n2/4RL07M9+2y80czOHEqX7h1cHhcEO
	 rN+ZZ+qqTH8MUYXOc/YceCoVSNIA0lAhlEkJbyr6yxJJDTVngUrsLOnoGTvg7GToXRPn3
	 XyH7xBAyzumb7zJpQXCrm/bCZ8b/AiC2HFNcNfmQPpTNYKEK9lNGQ2Wf15l1xbOCqqVot
	 FjYKI1JpPn0OAtjKcACnnpUJxQZsGlt3p5QPHGZDU57+yLN2o4rWvggoHAO1ycQXnNpQk
	 B3gWEbKzR/dNgti+7aY0IZdI9AND2iOft3CMPrJtDYeGOpH3vQ2nU56xs/uorAOaquQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C44pC8G6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2365606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 18:45:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C44pC8G6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DAB01F0092B;
	Thu, 10 Dec 2026 18:45:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796928357;
	bh=iMRqhZ/FMPwVi+9NSZsCoPVf2GMuh4llcDZOoJesP0g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C44pC8G6fQoPzLVdzDdzRfsz641az0Rkxu827jUc7CZU+qmdJGAmDN445icwxsdwI
	 fY9jKEvFfn6Eisl613/NwJqsYoaVi123QpRnWPkwwiuMhLMsecrHLKKHnR12SH6FGm
	 jnhq2CtJkZUovOSj3krhnKwpXMLs4YyXfCXZKSrC8Ry7nAFPg0qkx8aDoRxH7LK69n
	 R5+5l/o2inLJF3BO6jpCVcJXYZ1wmCIq9APg2yRaKpG8f6snmcv2aJLrmQ2zOtJ+s2
	 5mCJgCS8ZZOu4yOY9S75N3V+mpqAZImXEXg9wJcOe0ozJ06QB3F6N3dB4+bAH1C5fj
	 GUZED1ck+F3iA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: David Collin <davidcollin899@gmail.com>,
	stable@kernel.org,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] usb: dwc3: host: fix dangling xhci pointer on init failure
Date: Thu, 10 Dec 2026 13:45:55 -0500
Message-ID: <20261210184542.4103159-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121055-contempt-slacking-90b0@gregkh>
References: <2026121055-contempt-slacking-90b0@gregkh>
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
[ sashal: Placed the NULL check before dwc3_enable_susphy() because the upstream wakeup block is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/dwc3/host.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/usb/dwc3/host.c b/drivers/usb/dwc3/host.c
index 5a5e51f6148b5..e01e932a5a1f2 100644
--- a/drivers/usb/dwc3/host.c
+++ b/drivers/usb/dwc3/host.c
@@ -157,11 +157,15 @@ int dwc3_host_init(struct dwc3 *dwc)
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
 	dwc3_enable_susphy(dwc, true);
 	platform_device_unregister(dwc->xhci);
 	dwc->xhci = NULL;
-- 
2.53.0

