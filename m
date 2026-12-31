Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798677776;
	b=huKYJhZ/OHkvOF4VUOholT4WozfnEQV6UsTL7bSNZe5RPikuaplPf5TVAPCSO00isJOi
	 HtcES/77NGzBpu8mf5Ymc3qAHd8TUGHwPq8vg3Am8OKilw+HrmmFLKg91mrJcwfrIOtzw
	 /xe1hHL95uPy/PybrQzXF/0/ZaMLmDmyuyVTSvM2e9GsiBjud2NTwgIEb1C2BkQF+y/OH
	 yJ8zenZY6LLSQAMZQ0ow6E8QXHahvlgi7lT1JlyzOTbrTbgY6g98IXYdrxLIv2AUFeA3r
	 G48vQDz6EDFB2zowLGSUNGPs3bGUn5iQUmE4JzpUUjAmjHa1kI7k4Q6EqALd7KyQlSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798677776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yMIPPY8T7vWy2r5tJzHNv0v5UPX1Kj1x1uKOC4htxuE=;
	b=5M9guIDXVL3d4lmucnZlAyLgqPoGpvdaRlckUsOPOQAa5CrLaElkSwbzgX29HIZjJJes
	 FjIGYKgbo4wA9tpVfst/qvtAetVuPHrjMfx/8glwhx+2uEYvMVdvJq125QsEOr/axgYiX
	 umUE0yk261Zwin4GV6z3v62E/xsvnaFzbgxktokhj671iDlRFn67tZY/qu1asGFbJPWJR
	 hAim2BcI8JwFmfGk5z0AQluiJf/cXEI6kYpj0NC4JXPd3sxLeJTZryeNNT5sLOu/YU2tA
	 ZZLJ+xJAAjbZN3iuFVHWcCYUnM1NNULuCKHPRWeYIKjEwQnkuUwfPvtoRpmh+rAaOKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="J7+/kDrU";
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 500A6606A31F
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 00:42:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 500A6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J7+/kDrU
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38ab8092b33so11623963eec.1
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 16:42:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798677775; x=1799282575; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yMIPPY8T7vWy2r5tJzHNv0v5UPX1Kj1x1uKOC4htxuE=;
        b=J7+/kDrUx4FZFOUsjHjkK3xe0QLen3LOrVpe9QyydXhrhUUwlBv5lh6vdFWqz6SHs8
         g86v682lZoeL72+UZ9Ix+SgNKT4bYclC3Vk/KPtglSVc0nf8lbCJ045enoHZ12xlV+v8
         TFZfgzm9+eIAKjmsZ8WsLet0ZDPD+e+y+aD0vUPXN/1DIub6wDIQtDiC7WnhT5lJ2dLW
         A4UfPO0ooJMgJr+bqMaqxZ/RtUqMk2GnGGGvoQxjzTXtWomnfLT3Lkb6MHv3UY6JSdVs
         OY6kKH1Az+509WqiNLsJkgmRflXyZ5JoQOHey2flRtMcMHSUs8HKZvzwmh2x3pvbHtTy
         h32g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798677775; x=1799282575;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yMIPPY8T7vWy2r5tJzHNv0v5UPX1Kj1x1uKOC4htxuE=;
        b=fTZMYXguan3SpnvMPNxWTV5bJY7zb1MVoXHAe8suyf25sVC7dDKck9+xep0Y26igDW
         mEdoauYijet/fEBQfUELOU45d8Gzyl00/lbgRToBQpSz8DPAZPIG6ZBTZdm0yHB5tz0I
         HIPpF7pbV0oNdoiLXMY7CBHyZWCaSceJT6WniVdn8eTpa2E8xWMEhvNolgyCVtBZe+Cp
         xSDgQDXjgot52RIk7QEhKpm2Kwz+n8OXcap7gJ1OA0F+8ctUV1BUhyFCMj1LhYjf/WpS
         EPP3YX3kWqcD80Q4wojDTDTxlGaJBTCo8qcF1PqyozRnI2AcBJBeuOxGPbJHF9WCjTzf
         vuew==
X-Forwarded-Encrypted: i=1; AL+hErGA/v70Zbe7ue94zq2S7mgA9M/JWZMxHWfMuYD09YBKA8jlSxICr2+kt1JX2bfD6pw9eRmg8xs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPrILnL5OvgVR8ZFubqlAeTKlu6ZD4CAzuFbWK5VNZ/87smn+W
	Anq/jOSsPgqB8F7ju0DHAOaO6dATUbYmWrcpV7UgSkVWJwaor3uXJ7L0
X-Gm-Gg: AZFdTZdBH/OJPOUdjcCOloPDDuArh1eDiKcsnABENV5Z7Y+9XsShdKnWWHK5e3L62b3
	0IUML6y5deVBKNNJ0gusytP8a6ii0U86rqGx/CSUCepmfKKEJmtgSyIs7pHpdFgd3UHfQ7TDuNU
	tkhZkwpwhGHQ9w8P/Ysp8e1UVFiCuUGAdoLguVxocy9THqXj5X7gfE+PIDHFJrPGEfJFRU2Fu62
	Cwt/RmfKl9nLqNmtKcAE3Zd0k8Ziou3P28ZI70KL7txdusrYZGZBLSVeltpJLUKy4OUbCnwQRXk
	HRdAjFvTq2Tja19XF9DDZPMGZ2T8M22asjIaQcjfcieWQ9PJC0UsqHjH5I9tzJZIv4vxFMh5nk4
	JeDhFUKZhk68c9wxFK5WEfxjUZOpGM+c2ubzY4aTvQGtfPiMRw/F7698AkLSGKRPAyeL1ejPsRQ
	P/JWPwI2qxU50SnmqiMfwsqYTdvnMZl2fwMSCMXBMleo4dDHCZAez8MF/KCwgA/V/df66qqqoxU
	O2DzfK2793Zz+A8qWb/+kT+/IL8kMzHPDKaOtssxTXV2a7nntfUjhTs78JQegs/Hx5yKkE3wAly
	oS733yQXZEtieq9nOABa7gk6kRBKpV4z+EZhUAXhoxW+UNlI/NMHzlt5+ia3xZFhrHffxMW5f/m
	i/jsf2EN3fdUlDVxJ3pQ=
X-Received: by 2002:a05:7300:f692:b0:38a:808c:bc57 with SMTP id 5a478bee46e88-38b278e403cmr39059740eec.22.1798677775342;
        Wed, 30 Dec 2026 16:42:55 -0800 (PST)
Received: from mpc.phoenix-boa.ts.net ([105.208.111.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d4f4535c9sm32540939eec.5.2026.12.30.16.42.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:42:54 -0800 (PST)
From: Denver A <denvera@gmail.com>
To: johannes@sipsolutions.net
Cc: linux-wireless@vger.kernel.org,
	regressions@lists.linux.dev,
	Denver A <denvera@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH wireless] wifi: cfg80211: clear wdev->connected when reassociation fails
Date: Thu, 31 Dec 2026 02:42:37 +0200
Message-ID: <20261231004237.1120734-1-denvera@gmail.com>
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

When a driver that implements .connect reports a failed connection
attempt while the interface was already connected,
__cfg80211_connect_result() drops the old BSS and clears ssid_len, but
leaves wdev->connected set. 

From then on:

 - cfg80211_connect() returns -EALREADY, because wdev->connected is set;
 - cfg80211_disconnect() returns 0 without calling the driver, because
   ssid_len is 0.

wpa_supplicant reacts to -EALREADY by disconnecting and trying again, so
it never gets out of this state:

  wlan0: CTRL-EVENT-ASSOC-REJECT bssid=xx:xx:xx:xx:xx:xx status_code=16
  wlan0: Trying to associate with xx:xx:xx:xx:xx:xx (SSID='xxx' freq=2437 MHz)
  wlan0: Association request to the driver failed

So one failed roam keeps the interface offline until the driver happens to
report a disconnection or is reloaded.

This path used to clear wdev->current_bss, which was also what
cfg80211_connect() checked. The commit below split that into the
per-link BSS pointers and added the connected flag, but did not clear the
flag here. Clear it, as __cfg80211_disconnected() already does.

LLM assistance was used here.

Fixes: 7b0a0e3c3a88 ("wifi: cfg80211: do some rework towards MLO link APIs")
Cc: stable@vger.kernel.org
Signed-off-by: Denver A <denvera@gmail.com>
---
This was discovered on rtl8723bs, where an unrelated driver bug made every roam
fail, and reproduced with brcmfmac and virt_wifi.

Tested with virt_wifi and on a Raspberry Pi 3 (brcmfmac, 6.18): without the
patch, a failed roam leaves it stuck offline. With it, wpa_supplicant
reconnects by itself.

This used to work: 5.19 recovers, 6.0.1 gets stuck (both unpatched,
virt_wifi). I have a reproducer if it's useful.

mac80211 drivers are not affected, as mac80211 reports the disconnection from
the old AP before it tries the new one.

Not tested: ath6kl and wilc1000, which look affected from reading the code.

 net/wireless/sme.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/wireless/sme.c b/net/wireless/sme.c
index 7a6cbc2e0..50bbad20c 100644
--- a/net/wireless/sme.c
+++ b/net/wireless/sme.c
@@ -840,6 +840,8 @@ void __cfg80211_connect_result(struct net_device *dev,
 		wdev->connect_keys = NULL;
 		wdev->u.client.ssid_len = 0;
 		wdev->conn_owner_nlportid = 0;
+		/* a failed reassociation also ends the old connection */
+		wdev->connected = false;
 		cfg80211_connect_result_release_bsses(wdev, cr);
 		cfg80211_sme_free(wdev);
 		return;

base-commit: 82d24687e952478cfa364386f16db49a3e55ade9
