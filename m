Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796677790;
	b=l8Ca2a7E7vT6xizT7dSlaKo+gHO6yIuftFDFn5C+nuRXzKJJkCvRIUMGLxZjzJZLlRSt
	 Bidu4C2M73GpzHBLsXZ/b1zRwjde7loedPlCN0ixkY08GywkuTNqJv94cMtfYX0LwtVI/
	 vDbw9JGMTRryvO0j3KcFJ1jD54tOn8GEzjfRRXA/3QxtP71rriWZvN9DT8utj72bY8kv7
	 V4wA9DW18GzZiQlK3zuZfM15/zBJ0CmzFwSb7VqAHJuYcUnX7qP3pMS3YdcxI3yzjuWCr
	 iKxIBYKlHOYsERVXb0cf/Dzbbol0ZlXasityOqRaJk+5gtAfcpzhsHlKYwHqq2O6Prg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677790;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=7jWLM3FxgSnAohipXC9jgHxMnP3FJZuELNWeuT6/mZw=;
	b=uTiLXndL3TOwqFAXFrggq1Og5qIeuVZK2vQaYatntNLG/u8KzgAjqj8d0LSdh6Cr4UcU
	 tBG5z/laCNcBo0EWsV85kfeTbN7vwEE2NoJFgbl/vEjk0y11cg2fgHCsaXU27dpcOckBv
	 uCSviEtOciybQe9m9WfPNlg/YL1ICCKn9DefgVKi+cwpgAimNSnH0/RoS01d4DTTDA0ys
	 ab5Wmmtl8MssTr++6eGtU8mTmeudHhuwtSa3g7cTeE0HZVBBJTrX9Og5oXkiEo76aWu5O
	 /tHmBmwv8f0nzb73AbdbO096xTnePIFAzHz+l/vOEcbYkXWs4yOxUBYNfRGecA9cKew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AvgioaHg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF9AB606A32F;
	Mon,  7 Dec 2026 21:09:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AvgioaHg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796677790;
	b=SC6JQgDrYKErMDFfyX+nFohLIe4VJylFmKVUpU6cslzli6iJnSrxHdIfrpPSAE4YA0wS
	 LADbPoA0iADInGAcS/7GB07xIMIXNbk56N/zi+kqlAIaxXzwj4fnMVgStfWKUWAM/N8dZ
	 tWlwC4dv1Cxzx8eXzsX9zqE6Nq/wodHBHBZ0XJXjPRMVN0o8NJYvHheAk7ZTE9G7O/OUv
	 D4HXYskWRvOmDKg1szjtGY533y9pMNtIsUpITV8gPLy3GQoTHLbJAHUeFsYICnB/pz38O
	 rGeWnNCqJcBaGIH43R7BwP1K4pR5uNRE6cgG6Y5ir9ZjSDP8+KZNQrWN9QyfYsjXZvg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796677790;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=7jWLM3FxgSnAohipXC9jgHxMnP3FJZuELNWeuT6/mZw=;
	b=K7U0nr3LVW9IUk572bNCDzmbqaqeA/Iaj/K4Vht9N5ATkSCptgjjjXQsULKLNFlVmqeA
	 0V2NRwCjOjSsINCg7MaA430KDf9mb1FR7aBllBx+vqzu0AY78Y8R0zO/13hSoiXgZJgeo
	 OTkGGxSjUkG7tk4GpcFaT2Pfsb0ZQdfw8h6I0onFKdoRfLuJM9tdKmLCnBXhBb2bDoybY
	 bte/Qf9kwjACkeOf2OQAIvSDcxIud7qUUZUIq1nx0yIDSABn1uGjwGXIjmvfMuPpQtVhj
	 OtvqjHmhK6XiSLrqpnuTJEgwGPyTz97HhwZlSPxIWAJRdSCx9j3aYFvcvN6HqlB91XA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1CB841F0093B;
	Mon,  7 Dec 2026 21:09:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677790;
	bh=7jWLM3FxgSnAohipXC9jgHxMnP3FJZuELNWeuT6/mZw=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=AvgioaHgo6min3zT3eBK5Z283MAiRbwAuq50sufVQujcCJQuHZgPJfal7UYauQu/r
	 ekaj3Uan9bJ+E/qwyBWXsj/lBPxg02ppYrE8EHtA2uGOtCHdzQcKHUxNKoXh0JaWvx
	 9GkolX1KtRbG7hdwaiOzFRbXL/wn3skA3LUIx15tocNG/xcTy8XtTqfz9O+yCCCT8r
	 7DhJIbcRwah4xCTuCGN8s5hrL/4EXoq69WMF1kYm99l6b7iCkZIwR5mFBowGZ5654v
	 TOv3f4w/vCrA4nT0KQRvJdSmlZZLH7gIvKTerf2N7UTQsygAjlEhU06KOC8Pwm9Gfm
	 qiEjqszuuyYDQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9188F50F07;
	Mon,  7 Dec 2026 21:09:49 +0000 (UTC)
From: Malcolm Macdonald via B4 Relay <devnull+malcmacd.gmail.com@kernel.org>
Subject: [PATCH 0/2] usb: dwc2: gadget: two fixes for stuck OUT traffic and
 resume
Date: Tue, 08 Dec 2026 08:09:44 +1100
Message-Id: <20261208-dwc2-gadget-fixes-v1-0-1568b806b095@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMywqDMBCF4VeRWTsQgwTbVxEXcTJNpwsrGW8gv
 rtRlx+H/+ygnIQV3sUOiRdR+Q8ZVVkAff0QGSVkgzXWVdY0GFayGH2IPOFHNlZ8Ue0bR7UzwUD
 uxsT3kLO2e6xz/2OariM4jhNt03VcdQAAAA==
X-Change-ID: 20261208-dwc2-gadget-fixes-9c4a86c460d0
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, Marek Szyprowski <m.szyprowski@samsung.com>, 
 Malcolm Macdonald <malcmacd@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796677788; l=2214;
 i=malcmacd@gmail.com; s=b4-relay; h=from:subject:message-id;
 bh=+FobDlbe9hwV8CkqkTEzS449EG9BSNtwm6nknLqb7oo=;
 b=jrPIuLSykCLan0XlzRtWxQUzzU5SYqnYfu0+Ftz+aa4IexN6zTsElfuNQY9GEppIc+6poW3N5
 1LFHHpxGMJoCyqejo8PT7wJZV4JcDmHy5HTmwgf8NyGLzhVLfEgSsbR
X-Developer-Key: i=malcmacd@gmail.com; a=ed25519;
 pk=lNfzs8hyfkJEtisQEVZrLloLvayK2UW73syodewlHPE=
X-Endpoint-Received: by B4 Relay for malcmacd@gmail.com/b4-relay with
 auth_id=1785
X-Original-From: Malcolm Macdonald <malcmacd@gmail.com>
Reply-To: malcmacd@gmail.com

Two dwc2 gadget fixes found while bringing up Linux on an Apple A5
(iPad mini, DWC2 2.72a, out of tree) as a USB gadget, then checked on a
Raspberry Pi Zero 2 W with the Raspberry Pi OS 6.18.60 kernel.

1/2: an OUT endpoint with no request queued takes the host's packet into
the shared RxFIFO, and in DMA mode that stops every OUT endpoint until
the core is reset. One byte written to the host's ttyACM of an ECM+ACM
gadget whose tty is closed is enough (ModemManager's probe does it).
On the Pi (buffer DMA): 7 of 7 stalls without the patch, 0 of 5 with it.

2/2: with power_down NONE and no_clock_gating (s3c6400, rk and
socfpga-agilex params) the core stays in L2 after a bus resume, so the
reply to the host's GET_STATUS fails and the host has to reset the
device. On the Pi with no_clock_gating forced on: 3 of 3 failed resumes
without the patch, 0 of 3 with it.

Both were developed with an AI coding assistant (Anthropic's Claude, run
through Hermes Agent), which traced the bugs, wrote the fixes and
changelogs, and ran the tests; see each changelog.

Not done:
- Runtime tests were on 6.12 (A5) and 6.18.60 (Pi), not on usb-next.
  On usb-next (d6ed2c3c5bb6) it was only compile-tested: x86_64,
  W=1, no new warnings.
- 2/2 is not tested on a board that really has the s3c6400, rk or
  socfpga-agilex params; the Pi only emulates them via no_clock_gating.
- 1/2: the descriptor DMA window described in its changelog (a packet
  back to back with the last request, cores before 2.93a) is not closed
  by this patch and was not tested on the Pi (buffer DMA only).

These are functional bugs that need a USB host connected to the gadget,
not security issues.

---
Malcolm Macdonald (2):
      usb: dwc2: gadget: NAK OUT endpoints that have no request queued
      usb: dwc2: gadget: return to L0 on resume when no low-power state was entered

 drivers/usb/dwc2/core_intr.c | 10 ++++++++++
 drivers/usb/dwc2/gadget.c    | 15 ++++++++++++++-
 2 files changed, 24 insertions(+), 1 deletion(-)
---
base-commit: d6ed2c3c5bb60dc173b2edf38044695b6aefedd2
change-id: 20261208-dwc2-gadget-fixes-9c4a86c460d0

Best regards,
--  
Malcolm Macdonald <malcmacd@gmail.com>


