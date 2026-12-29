Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798554277;
	b=0maoRmbYuN6vyXxrCX2n/F6zlmzWKW6K8/bWEI2nhrrNYZU/AYpT9ivemJPPP211gvZl
	 L9ybVlqcox3rLReBtA0J6B8fjL3zeAOXUXD6BZK+i4F7Qgx7ThWol1UJLWkYR0noMwvIx
	 6QoZ5hP7cnHr1EWe96plsSp7VLxNA8H8I8uPIYaBE3F2nk1VKzVeFK/3QDHuMQAr5OsxC
	 oL3vUO91xYXk+FHVVC4CSfL21iY9H6XC9teZYoVesludywQRBXn4WCFU5pqCM7kphix1D
	 38/VirUe8MG39yelOLUAN65TO84Qj+BYpPRH+hLYTicpN4uarClIk13dq6d2Yz9NLVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798554277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=LRbjIhL3jDrfhNThO4dRzZJipMlWWL7XdpjHzafp+94=;
	b=ogOQD5qHYM5keo5ms8CG1ZtAyiN7qpUREKXTVfOpA9hXoHt1LT4veTTPsuYKAl5b669t
	 5IOdwXoO3Ak+1jNfW+UlsMmQLrt+tz87pLzvnzN2BIAqzDvOXV6iRrSNTbzakLJ0I5Oz7
	 abl3vrdsDuzjmT4k1X38HWSclE212g4lmyO3Gsk1N2/88COkzfKzB+3PpzcRqx9ZZWZgl
	 om/QYxWFQhOOpipeiIUdhBKtzW9XU4ImtFim38rBwW0L1MvROIIoNChvZq8+cdpGK3UPD
	 UnS8y3YYk51X56XG7AW1OKbZ6j2h1cC2b4avaB9KjN/hV7c/7k7hjCV5hlkXMYLO2OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="DS6ug/x+";
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92C76606A682
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 14:24:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92C76606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=DS6ug/x+
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1a3c08d6928so7233092c88.0
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 06:24:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1798554275; x=1799159075; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LRbjIhL3jDrfhNThO4dRzZJipMlWWL7XdpjHzafp+94=;
        b=DS6ug/x+xQakaBCSvrD3HQ/9XPNwQf8gBAS5dCjV9F4aYSVjj+riz2pyz4+rCmzePl
         ZjRFdVGMaEcmyH8aceTjEkLtBYWeC5IQLCsLTH4x+NRHOOCYTctPpEJPDBYYbbQZPm/9
         Q8qhW3wAGG4/L4ydrPR2XU0cH8WLtv40Gx43k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798554275; x=1799159075;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LRbjIhL3jDrfhNThO4dRzZJipMlWWL7XdpjHzafp+94=;
        b=NaV6Pu2EGZqvikZeQUKyWNqtMHsovSUCDz+8q2JoRDpxbRmoU9MjrPY8qHBW1WqSA3
         kk2QT6ClQVecjl9bictEoM1c/LZz4tO7yij4yBDsiFnZWOa1FoLFbh3fOL/Et5avUdPx
         0ONkkvXvpVuabIw1Uo3k5HhZSHGgL+6ZYgu4qkPgWno1yaYGz88vAXWh3TciAE/uE6+d
         YWCv0N8Sdc7+C0n3lKVK0hds3oZauY0vsDB0sTLF680jU8u71NmMUj8MYOW08QLO/p/4
         b79ZZshqpZamAUoGCR/4jkNyxpD8xxH4I8am0VlX5kcUjE/jp9J2jSJr3GsarCgWbabT
         aWsA==
X-Forwarded-Encrypted: i=1; AL+hErEI5+jEcGfrjPXO/umwEDAtwjmDTk8y51cpT0qiSEOOn3snrLVNtrAlWSDsRcDTqF+isKKwuBg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpxfGRMRQsvNPvkrCyNbxzsx8euWQvbNVeCMWY75PE6pZWz3y8
	VQzKlL3579XuzmMzfoGNrOj4xgtow6fQpFlVvpRwNJxgyFH5cPTC44Wq/4WAb36Brw==
X-Gm-Gg: AZFdTZeaybTUBqnb//ILIC8LU1vHt88oxNvAPv3Wj42PkfjW/Md8RM8gXXZLr4LbS7C
	8EkLzqK6OhfYKUghKuUSy7THHAt3yXSmzvFOpTAs53nP1cJ0I5HPegGUEtluaKBlXgQS+L5T6na
	Zz+LiQmY0Gd6AYSaACsxLgzjTh+qfkLTrMyB5vWzpD70nrFHJiXNoCY/+v8vDwVKLsG8+svHaRr
	ZCSLh9j5p0y10ByFXM9wGHrzH+mmXrG2RM1i3o85lgzwQMEn94zNFEBYe5j4BItFZtPb6uC7p2J
	2Yq3JCG3vLCYaoZVFHV3dkpvYAhEjsZEK18EVD/WznAoQN4YgLXqmUJp9XgL+6Y//6zo52EQ5kS
	CO3IUuD6jran2Zuw5I9fm1B5Z2z1O7Rq4Rmc8z9yN/X9nvPwa0/Ee6U7z1cbjjhviwDY/pA3Kiy
	WmrCw5Zr0TrI32tF6asWJztVq+qnCnxlVZO5/jt74UhuXSpAKDqvEPidpFDL+aTBrPjg32C7JiT
	vT93xvr391cvEbLak4+5kXfKWTK6c3eT34px2FUeYI+DbnavZhfad6CH//9O7oJ/CETuN8lskCQ
	WQtm8v2B19QlMOMrfLX7AEw9vHowq9kSg7Ae6KCnkf+FU5YBlpGDiXPxLGjKSkK3taQFrEJtxeh
	3zPf4h5z+HawB6Gu48JjHJVPIo4K1Nz5GlKkioZKI
X-Received: by 2002:a05:701a:cc94:20b0:1b7:8093:dd0b with SMTP id a92af1059eb24-1c9b2109cbamr19987769c88.1.1798554275323;
        Tue, 29 Dec 2026 06:24:35 -0800 (PST)
Received: from fshao-cloudtop.c.googlers.com (244.140.236.35.bc.googleusercontent.com. [35.236.140.244])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm80935728c88.2.2026.12.29.06.24.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:24:34 -0800 (PST)
From: Fei Shao <fshao@chromium.org>
Date: Tue, 29 Dec 2026 22:24:10 +0800
Subject: [PATCH] usb: xhci-mtk: re-enable host on suspend failure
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
Message-Id: <20261229-b4-xhci-mtk-rollback-port-power-v1-1-5e2dd1d8af9b@chromium.org>
X-B4-Tracking: v=1; b=H4sIAInCM2sC/yXNQQ6CMBCF4auQWTuJTImNXsW4aMsgI0jJtCgJ4
 e5W3bzk2/xvg8QqnOBSbaD8kiRxKqgPFYTeTXdGaYuBjnSqiQh9g2sfBJ95QI3j6F0YcI6ay7x
 ZsTG2tfZsvHEdlMqs3Mn6e7je/k6Lf3DI3yzs+wcRvMupgwAAAA==
X-Change-ID: 20261222-b4-xhci-mtk-rollback-port-power-437d7793b3af
To: Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Mathias Nyman <mathias.nyman@intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Fei Shao <fshao@chromium.org>
X-Mailer: b4 0.16.0

If xhci_mtk_host_disable() fails, it returns an error without unwinding
the host controller and port power-down. Because xhci_mtk_suspend()
aborts on that error, the PM core skips xhci_mtk_resume() and leaves
them powered down, causing subsequent xHCI commands to time out and
attached USB devices to be lost.

Explicitly call xhci_mtk_host_enable() in the suspend error path to
restore the host state before restarting root-hub polling, and skip
restarting polling if re-enabling fails.

Fixes: 82dad9fb68fb ("usb: xhci-mtk: check return value in suspend/resume hooks")
Cc: stable@vger.kernel.org
Signed-off-by: Fei Shao <fshao@chromium.org>
---
 drivers/usb/host/xhci-mtk.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/host/xhci-mtk.c b/drivers/usb/host/xhci-mtk.c
index 45ec1e98c287..37a19c4a4a8f 100644
--- a/drivers/usb/host/xhci-mtk.c
+++ b/drivers/usb/host/xhci-mtk.c
@@ -763,13 +763,15 @@ static int __maybe_unused xhci_mtk_suspend(struct device *dev)
 
 	ret = xhci_mtk_host_disable(mtk);
 	if (ret)
-		goto restart_poll_rh;
+		goto enable_host;
 
 	clk_bulk_disable_unprepare(BULK_CLKS_NUM, mtk->clks);
 	usb_wakeup_set(mtk, true);
 	return 0;
 
-restart_poll_rh:
+enable_host:
+	if (xhci_mtk_host_enable(mtk))
+		return ret;
 	xhci_dbg(xhci, "%s: restart port polling\n", __func__);
 	if (shared_hcd) {
 		set_bit(HCD_FLAG_POLL_RH, &shared_hcd->flags);

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261222-b4-xhci-mtk-rollback-port-power-437d7793b3af

