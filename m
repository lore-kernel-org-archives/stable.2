Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797965385;
	b=BYtt4wwvSzRw9f9nYpxX2zSwVosil4jkFiJ0z8RZ0w/2eRFmdT7Br5GUXALFC8IWG6K4
	 yTIrfw4KatHr+fswhgqkfwt8SudjoAg/yup/JBMhZKmJuUw5OXXrMXgs98gqpRNRl05iJ
	 w8Yn7fRsfN1QuT0EkrFcyvrl1dY7/ngwAWmEuBmnUpYTgMJ+gC7NvJMCyc5wISw2+ww+V
	 /I4plyahdukmo9jLpOBFgjVb0s767f922Vr0ISYybOZRmYpK/0BIEC19J/Fx/37n7Die6
	 iFrQ/fPzdTZX8Nz5cNIW1SLRurn7oMS9HXVFKl7g3dRopwTSsj04faPpJSA7bsrWyGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3/QW9zmjGyjCVaIs1uw6i9WVRmwzRXtDpC6za/qH8bk=;
	b=0HfQ4a5irzgialgzaRlMU3xUj1KAM700Z36EAwOtYg0SA1fhv4nkY8YIht6LSZWkx5O7
	 MfuLkfA2oNXlH/xwNwkuWCheLtfk/kyl3ZCRqzJgrR+k/qzG70kXaGwsMATyn0VfsOgkn
	 LJmxAinukMxM+esS0izqAKtPb/siKsv+jKt3JqpsiTLN8TPQOIkwj8CI4Q0adxiDUTaBW
	 EZdtwjuvVMIUxxXHdwpp+ndWcp/IKuEA06RILzP3rFLWkrnlFxoG7khMRKiCAcQjzHALT
	 Bcw0wR6967J1lGtwtpQCiW1Fs1ZDXIznnnLGWu73cQht+KHyD4NzCI38Agqo1ee9KNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s2oA67SE;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65975606A334
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 18:49:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65975606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s2oA67SE
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso687603f8f.2
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 10:49:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797965383; x=1798570183; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3/QW9zmjGyjCVaIs1uw6i9WVRmwzRXtDpC6za/qH8bk=;
        b=s2oA67SE9TgE8Y4coGvnzXv206szk+xuf4n6J8oYawlb4dfarUD2T6xcqGD7pbnfO9
         vLbsMY1EA2FEpvLeRBWFu6h/auuPyHuO12+qEEPQS0kCfpELQfpMYzFgt28YvO8XFIY9
         eLunoN6XG0vd49wl0+ZV9XUIAG/zT4Z/SxnXxNZxf8tTrHB8U2yXXDOsY3+4JRgZfUpV
         jiGMacgdfqTsHJvpVEBK8gDySScjLTebCOCiSpoh03gzDhQK0axp6QGR/J1/8D5M6yh9
         Y3PpOcSxb5ameCcIZ8ePKJSicMRlZN8oJonC2YPHH3xUGV1bZObWE8YlYI0Nxd0DDCzl
         /4UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797965383; x=1798570183;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3/QW9zmjGyjCVaIs1uw6i9WVRmwzRXtDpC6za/qH8bk=;
        b=rJxvLE26lxm7SzeYka4UeF4V2u1bu6qVhJdng/IBcyT6lG2hTjJ5hFxmer70Pgdk09
         0ry4bz9b24+Hs0w+SjSOadDi+MK7AsjSQvQeooZ6mFiogFNHzNZP54RiY3YtyB/se4rR
         iAkycMDM08frIvhDm578GQvjrDEHas0wRn6wGSVS/rT92WMYPq7dpPh56VNgv9sRI/OM
         rAUC8mte20e/IrI3p63a8Nnj5Na+IhHQRKdyz3q3MNHV7rYZISPzXL4gdcbjTyAvDBMd
         WBWnOsQ+nAmqy3JCOD0ALkiKPl0QRm1bCDYEZ7DtpeF/3pfMqqVlhu6u499Apowg1dIT
         zMkg==
X-Forwarded-Encrypted: i=1; AL+hErFcWZrjr8jyebmGIa45P3W1USaPRDInWDkOzBniXSfdaA3fgDpy47zOmEqDHXCvHaXFzu04iVA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqtsVHFJnXJOgd43fEKP5Kci+edD7LmttRHi/Pk/uKtV42c4xg
	ac3juyUKtsot7rGldG04DE5aPmrG0SJhFKF7gIAAUzPEqsLJtcNNv6UH
X-Gm-Gg: AZFdTZdms82VIu90G1mhGHIbfVD7obiN4gzyAsykZ/lZorMfIgfNgG3FY1HyWmjnPHR
	DSRziZ76zQCcByYzUWlpkvmna7i68tvlwkyEITI9Zlwii8pnrDXOdReWVTGOsm3QOr1nH/4sEBn
	fq9ilnv9dvsLb6huEVMpcq5E3tXuJQq9Z/doTVw4M4WDqlay3d/ivnM23yNrTSnyyISxkqO1AKU
	C75K0VN6tzEpCqxk5cGsoL9vMNxg/p9PuFO6tCBU56jp2dpMsALkJT9fAa21lM53oS6baZdJSNq
	oAg8KJvJjcoBgbcGG7WwiVXlf3YQHTMaxushObu2VWuCxuezxCbW8qSSTxetakDhOYuqsu0d5Xe
	spk7+anAV6KnjwEYggQLhAtskQRqYoAeVYvfiIHBq1vmgEasSxJeAQdKWyyOfugpch1kCopiSt4
	M6ErFja88XAVYaqmY3cfUw98En6r1UKtDJGiqea4z1F9DRm/THL3rti0d0ICBOOG7v/GJwlIro0
	mo64axYM0yKwbG0Rv5lSB87U0cocCa0EsYs44893/9MKgHu0Gl89NwGytWzpwBAJS/2J4geMKGn
	a1PAil5J1FhqbBrxQuKTt5PQEXlfbZ3yY7caN/TZqAdwvEBknoIF/ARx/hg8URTRpMZLhxrU3za
	AokrPz2WXbfoJm10RBfpbtuZBHw9w2U+2bMAyMOlPZsIFiXEj3m1OFXpca5tyApL0/CsiaB6Ijd
	pWtY7wWOT2KsSNElEHZyFKQw7cicQaMssCG9rSu9tPvyAaDdv/uKtNi3Tmqwfq7FT2IjoBSs8G1
	aEd
X-Received: by 2002:a05:6000:288c:b0:490:411a:1eed with SMTP id ffacd0b85a97d-4f00def1407mr5848716f8f.39.1797965382711;
        Tue, 22 Dec 2026 10:49:42 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-6db8-f33c-adf2-fedb.ipv6.o2.cz. [2a00:1028:8388:a84e:6db8:f33c:adf2:fedb])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0bcc1ee0bsm4686155f8f.4.2026.12.22.10.49.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 10:49:42 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH ath-next 1/7] wifi: ath6kl: close an interface before ath6kl_stop_txrx() removes it
Date: Tue, 22 Dec 2026 19:49:35 +0100
Message-ID: <20261222184941.63865-2-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261222184941.63865-1-pepe.schlehofer@gmail.com>
References: <20261222184941.63865-1-pepe.schlehofer@gmail.com>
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

ath6kl_stop_txrx() unregisters each interface with the wiphy mutex held.
If the interface is still up, the unregistration closes it, and the
NETDEV_GOING_DOWN notifier of cfg80211 takes the same mutex. Removing the
driver or the device with an interface up then hangs with RTNL held.

Call dev_close() before wiphy_lock(), as nl80211_del_interface() does.
RTNL stays held until the interface is unregistered, so nothing can open
it again in between.

Fixes: a05829a7222e ("cfg80211: avoid holding the RTNL when calling the driver")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 drivers/net/wireless/ath/ath6kl/init.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/net/wireless/ath/ath6kl/init.c b/drivers/net/wireless/ath/ath6kl/init.c
index 6481da4c1..6fb9cb00e 100644
--- a/drivers/net/wireless/ath/ath6kl/init.c
+++ b/drivers/net/wireless/ath/ath6kl/init.c
@@ -1904,6 +1904,11 @@ void ath6kl_stop_txrx(struct ath6kl *ar)
 		spin_unlock_bh(&ar->list_lock);
 		ath6kl_cfg80211_vif_stop(vif, test_bit(WMI_READY, &ar->flag));
 		rtnl_lock();
+		/*
+		 * The netdev notifier of cfg80211 takes the wiphy mutex to
+		 * close an open interface, so close it before taking it here.
+		 */
+		dev_close(vif->ndev);
 		wiphy_lock(ar->wiphy);
 		ath6kl_cfg80211_vif_cleanup(vif);
 		wiphy_unlock(ar->wiphy);
-- 
2.54.0 (Apple Git-157)

