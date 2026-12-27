Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798396589;
	b=gR6cw1YuWaLlPib11KSwuhgYnFy08+WNB+TpXfHyzSTqrEsd8gFTcboJOE/SOlg1eXZy
	 VdinhzmBjfr3QhdN+otn/QGywtoMT1rELPHRsBQNbHsFTPy+7hBO34i+4XX803Vk5nkG+
	 sG2O35PwikkZpmkVbKaahGQK0rAbufXXSjzXOCNwtb+NHGMn3fVe3GXSY2VraPx1cYSD7
	 r3G8LpDQNZO6/dd2M9gUuhGApiiSqT2hIVimcXxBTh7rQ4/haR18ySLDwDVSdfMQhso7M
	 KHoAW/Tzv+1x2DEmV5Y27Nv8RVyBTGopPGBKE1CPr1k8cNnmTTTS5I5gPyVLGJZaIZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798396589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OqOTpN9GdzdxO+dxNrT5oEoMkjOsFwmwpguWqdhuhic=;
	b=yHLupK6x2aRmZYIA5xtlRjmzeTQHcmrJ04bd2dPyhbMVIzp+bKcAF1G3LxbuI2/mK2UA
	 oLuul+G/4l7zpK7+m1e3PC01w8yX7nr3SaDLj0pgJVt3TYiCeVwSqw3LxaVdFVkPjjQTF
	 IGVS4+hrDog3k3nqDXTjOBOUIUcd0vEeTKzOacNMYIYNbzNJ73dukGmdW1jlEmHgzixdY
	 jXKlzzcoMSaa5eB53gUI3RbYVhvBh0jyixuFxGPQnhwo4ePQKJUftAzk6jtyHSc4A/G0m
	 I+WEiUQQG0Wx4QTLbwcoftsrLXZR9M3lwhIPcWxfRshhD4V1djD59LV+359YMQhyX8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=usdJIOyE;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28135606A31A
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 18:36:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28135606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=usdJIOyE
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so40051655e9.2
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 10:36:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798396587; x=1799001387; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OqOTpN9GdzdxO+dxNrT5oEoMkjOsFwmwpguWqdhuhic=;
        b=usdJIOyE+jAvwEPVIzKlOSp2sUnSHfWQnaMp35+AvKt9Ph70KRvKZ0/7E195XemnB1
         NlBNHfYKGP3tMnoMB+8a5hWS6eSIwFYSKxE3J5XuEM6QPMjeuwo0dZ6GWP4S+HtroChM
         gwjHukVmizBheKEEmjOnOBUWAX1EjcYVytOEcyJ2trupwaGUXBnM+nX4fVk2u5xhV0Xn
         Dke4BRbZ3h/CH3ksL+cL+AZONMiqTsxKS3HcOKdqoimUWyn5U8o3DRtSGoLd3i46kPHx
         gebB8nhTPZ0juTSNMro3nOH+il/O5iqcTlROIYSqTh43HAC+kHaFm5oVKtcskG9VjqB5
         kerg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798396587; x=1799001387;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OqOTpN9GdzdxO+dxNrT5oEoMkjOsFwmwpguWqdhuhic=;
        b=ZEs27vnZvASMRqRHkJRBxtcRwGEjlQzhvtN/IpYv9XWfY3Dyqjgdi2hDTevqooPSoh
         /BgDGNSdCEgsYWQqPf1ATT0HxwVjSC9QbuYhZVQMQoSav4EL8OrscjxiVCFCY+lz5/AA
         Hfop7Op+tJeuBvhSv1n5exSyVmxNn/DFou3vITMYeNFAeqnZrmTbXdmfSfOdJGxaao0h
         dF4XS1rnG8ciocdcTx6VS1W10La94hy5BDU9sCRZUWLTmPlLIg+7br2DU3CQHLci2TFk
         YFuzwnxhMBLToQ9Bm9+NaJSpKHNc/Mgu2FBZL3xGWg21n83+zMEDT/3f4ZXqzAtxLBMG
         NUNw==
X-Forwarded-Encrypted: i=1; AL+hErGNoSewgKmUKVdVSGNsuqRtuxQoKecNxmfHLlcYW6rW0mbORWBeFyuM6IN6kpezFHKZ/nxtP2Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWQaVHUSbvzszsNMuRWxiwEeDAwSpYvGbhJv16bPNBLlZPl6Zb
	mrUDFjlWmArS34ePVQwgehsA6NUmZoMHoT477tyNmNDaI6GxH7FodY75
X-Gm-Gg: AZFdTZenGuN3JUCoWFFOb2ZaTfR/aIz0CYLPqErx9jXReWxNvbw6O17hRWCen06NJJt
	MLuNtGjuYIjyvMP8Dfq8UYPZ3f071QtGd1Zc0bblxFQc7bsFYNeDsT+Wsp/MXQb9D1iGUx2NPV4
	WuUDKs/ic15u4L8PECoxjtimAn7pbxmEUsowIEvPqnyX1mm4rf7evSVQ8YoM5ZUZr8n6Kc/09uy
	VOD2F4m2TQORVyQfdtJeFkF+BHKeFriPOgDC7HccXZBgFKQoSEZ0b89RV5+LhHWSsgHtSAMVkEl
	0vGGDg7NislzZ/g18Plpqqo5+WApWo3cet8HfPeLtmkKvdUHUxbas5254ZjhYbrg51v4MdtGuFj
	IXqtn9HKkBMbH+GmXNIQfVHqGeyvtonbwEPXmRz96vAxUOzkIFlIHVwnGADys3MWqc9rL2ro1jK
	7UwXl8qt7FDusvJ6BuNJCJui/7Oe4xgDKGYfVnGV9FTlrBhGW3+KFFrhwynEmNEm+qRpybXUoYG
	zPtmwFQmrsQ8kIkrGsbtECnuixVTLZLnCrY1N+mF7eqesCNzo5q7l2cRDggPDVWMvwIw9j/LUmf
	dMnkk7t8LaEh+Dqt3mseZp/32plQH2Yl4DDqn5jFvT9/DaNzFxYDFlB7xr7VO045J6SrwmRdkw=
	=
X-Received: by 2002:a05:600c:46c9:b0:4bd:d23e:5ad9 with SMTP id 5b1f17b1804b1-4bdd23e5f27mr285238875e9.29.1798396587399;
        Sun, 27 Dec 2026 10:36:27 -0800 (PST)
Received: from fedora.home ([2a01:e11:601e:c0a0:6945:66f6:1100:dae6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm52902446f8f.12.2026.12.27.10.36.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:36:27 -0800 (PST)
From: Alessandro Vetere <iminelink@gmail.com>
To: Stanislaw Gruszka <stf_xl@wp.pl>
Cc: linux-wireless@vger.kernel.org,
	Helmut Schaa <helmut.schaa@googlemail.com>,
	Ivo van Doorn <IvDoorn@gmail.com>,
	"John W . Linville" <linville@tuxdriver.com>,
	Alessandro Vetere <iminelink@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] wifi: rt2x00: fix TSF sync mode for RT2500USB AP
Date: Sun, 27 Dec 2026 19:33:10 +0100
Message-ID: <20261227183310.22714-1-iminelink@gmail.com>
X-Mailer: git-send-email 2.98.0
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

rt2x00lib_config_intf() selects TSF_SYNC_AP_NONE (3) for AP and mesh
interfaces.  This value is valid on rt2800 devices, but the older
RT2500USB hardware only defines values 0-2 in TXRX_CSR19_TSF_SYNC:
0 = disable, 1 = infrastructure, 2 = ad-hoc/master.

Programming 3 into this field leaves the hardware beacon generator
idle, so the AP does not transmit beacons.  Clients can associate and
exchange some frames, but eventually time out waiting for beacons and
disconnect.

Map TSF_SYNC_AP_NONE to TSF_SYNC_ADHOC (master/beacon-generating mode)
in rt2500usb_config_intf().  This restores the behavior used for AP mode
before commit ab8966ddc2f7 ("rt2x00: Add missing TSF sync mode for AP
operation").

Fixes: ab8966ddc2f7 ("rt2x00: Add missing TSF sync mode for AP operation")
Cc: stable@vger.kernel.org
Signed-off-by: Alessandro Vetere <iminelink@gmail.com>
---
 drivers/net/wireless/ralink/rt2x00/rt2500usb.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ralink/rt2x00/rt2500usb.c b/drivers/net/wireless/ralink/rt2x00/rt2500usb.c
index 58728df..48d64e3 100644
--- a/drivers/net/wireless/ralink/rt2x00/rt2500usb.c
+++ b/drivers/net/wireless/ralink/rt2x00/rt2500usb.c
@@ -453,7 +453,15 @@ static void rt2500usb_config_intf(struct rt2x00_dev *rt2x00dev,
 		rt2500usb_register_write(rt2x00dev, TXRX_CSR18, reg);
 
 		reg = rt2500usb_register_read(rt2x00dev, TXRX_CSR19);
-		rt2x00_set_field16(&reg, TXRX_CSR19_TSF_SYNC, conf->sync);
+		/*
+		 * TXRX_CSR19 only defines TSF_SYNC values 0-2, where 2 is
+		 * ad-hoc/master mode.  TSF_SYNC_AP_NONE (3) leaves the
+		 * hardware beacon generator idle on RT2570, so map AP mode
+		 * to the master sync mode instead.
+		 */
+		rt2x00_set_field16(&reg, TXRX_CSR19_TSF_SYNC,
+				   conf->sync == TSF_SYNC_AP_NONE ?
+				   TSF_SYNC_ADHOC : conf->sync);
 		rt2500usb_register_write(rt2x00dev, TXRX_CSR19, reg);
 	}
 
-- 
2.98.0

