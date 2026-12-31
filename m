Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749002;
	b=a5VVnF/Yqf6tfsBe6sHgOsT/YzkIkuhJ1ZUAvzspruldR1O+s4kJT6Mgj/weRR82PkML
	 HXUWyv2acFXDZCF0VoFq6wKZw/z0YQlwFxEiWdvi7+pcUeE8za/Zwc+f36AKBrNZ1MUvj
	 GN34Si5065bz9tUhSULgBNtvSauSG9qJHFsnX35MmzYZbsrHSiUwOMPv7wqJ1MDnqNdco
	 rw5RfLWN9zEvYvjW8oCUoz+z99wk7V2LWI/uP+MHKT8LnVTbs9ruaRgudm2BkMpMqPyXy
	 Dfb0AOOAFPY9zjHSpJNFKSzhcma8gAblCoIIym1Ji21TvTZK9ERnykb+x71lFdMzkiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N86UAx19syVzxVJBA89MbRo9d/dTgUXyRz+GGmf2sQY=;
	b=I+LQ3sldKF0kPo8T25vBKLL4JomRshRD7ZJ2f9eMtOVS4mPNDU7IPPAn8FD9YzwxOCmO
	 c8mPu0jjSeqNGp573WrLUgQPFFomPcWtuqvVv7bzQwECYP+4rVm6L2dXRCJwJmetvf8gv
	 B13yshyrw/br1XxLwXwo1oBhBdXFdXiJ09SlrS9dQUq8fDOkUMtP1UkmQkXhrhVq5cwtP
	 N8UjuFgMP2kM+cyUzttXCZ1RmqG82n7k9hobA6AIZ17nWaa9VyLL1+arNcVnAg9i358b5
	 9QMIZ1qoEJ0DpJ7il3+RM24ibCMpXDEfHyo8jE77BMMXhWJUB3UAFJSw4LjtvSO3wEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a3BTtF0L;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F561606A31F
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 20:30:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F561606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a3BTtF0L
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38acbc73b74so8023532eec.0
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 12:30:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798749001; x=1799353801; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=N86UAx19syVzxVJBA89MbRo9d/dTgUXyRz+GGmf2sQY=;
        b=a3BTtF0LBgi+p5JhtbzU+7eB75r+23iCeKywFZnUrZ3GQX9LpS1IxDTVn9O45E0siE
         Ha/01KHMwhbsV03f07yJK2ja4XqvGdp+MsY1y7zJM9G+Io/9bPNbrgPA6RsX4hgOJ9JA
         e17f3XboymDsWd0lNCyjVFAyjBY3HGO7dFovVRPXIUUBBEpqOafFrExrJwybnPjmNeul
         TvPSl6mKogXT84dM393YamwubTSlhajAUs65Ikij/6lsHEs4AYNljNbWGQFezjiA14hF
         qYvu6Zb1/587n+TgkQLOh4vRy5f2xc8sZPMCA871ZuCVzDHalKhu7wxAaOKLc0Q4Yvm7
         EMyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798749001; x=1799353801;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N86UAx19syVzxVJBA89MbRo9d/dTgUXyRz+GGmf2sQY=;
        b=2Xvdvo6pPQQRUJ+hmgVjQ05JpVv5YNQd4bejGEpBgzhFEoSq2rZyH302sJAs/9DtOk
         USNWp///dqHpBsSE17FKPPTW79qYMEFNrGo/YRnz3YTR/llF2ti2i3GzPD1FX+PqmZeM
         VCWMG+rKaDAVE4a+AsxJAZ7ITvKVtZ/XVmDQuCQLGc0gMsYVx23XKd3u9rfHBfhiiZOV
         HhZLCEOvxrbL46ru5OxrccoGfSZaT9VSuJi1AXHTPMhi7rWmwFZsvxhus7Uz8F4/0hI9
         v7+lACEIoOQf1wFOtOen/Dvnews1dP8L1nI1hFBj+SuI1dhzFJpSxUJ8ySvh8j2ecez+
         0EnQ==
X-Forwarded-Encrypted: i=1; AL+hErEIVGdg8FDOz445inuE073rOgp5UoeVBzFq7jLeRsrQuOXYsEHrXXDzHALnZi0qbBt5fFhEa4Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEaHGi5r/pUgkluifysc0ivuAXfUHr/IBzc6ZKW5bS4I2hMIk8c
	TlqgceNB2ZfMh8N8XrahTHNcFyuI4vyFb3XkF6NNgNVmPHFjo6yA5Sil
X-Gm-Gg: AZFdTZds7k+b4DIpBLv7cGukKHaU72H14S1GkKeg19g7ybiMnWkZ2f4vD4yUfjx90t2
	bPtrqz98tbTBKKHH2z28kxnXE8ValLLIIc3ob06qqwZAl2gsViO1ZG+ERKjWMhLUKq0qJWhRwai
	p9uTD4W2JFplDzsPX56rqNpL+5oOWQhGsm3zzyHyTzrWALxAuhvfW8C9Kd6KhLdObEoWKXQTCE4
	JMbbvD+308nIiK+soW2fixJuRzlfejet19SNBkxVpJ/tTll1s2PCeka8s7NaRIqeEAXI/2Hwnwi
	tukjru5+vApsUPxSNYH0peoRVQiCdK9B312PfWEXHkNJpbMv9bwSOGfua/GZ76RF8Rut5FqjuDP
	/l2e0xxOnaOeD/5uV/zesQ40enBV6bqgcEr8LeCFBvB+mwAX/EYS3RLgGwEV/T2srf1+62b0V/I
	oJx+M1QD0jmvlpLJ0trEG6MIKV5EwzzI5eA9D1GnbqfYL3ATjJnBjf5uGJ68h5WPVJSWulnoxsA
	8wgfXFQ56oKFx2/urQ6WoSSxGJli1GlX5mwzJMZptIPsXD/+hXteSh/Mq2Pgd1iJBtQ6nwpgBtn
	zfmmkpBXZ8fUZbOCX4Xh6NyUJhXVmwdoOQo=
X-Received: by 2002:a05:693c:8604:b0:38d:289d:b304 with SMTP id 5a478bee46e88-38d289dba0dmr27045653eec.1.1798749001186;
        Thu, 31 Dec 2026 12:30:01 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm73133058eec.27.2026.12.31.12.29.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:30:00 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] tty: n_gsm: shut down timers before releasing DLCIs
Date: Fri,  1 Jan 2027 04:29:56 +0800
Message-ID: <20261231202956.3226757-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

gsm_cleanup_mux() deletes gsm->kick_timer, t2_timer and ka_timer before
unregistering devices and releasing DLCIs, but it leaves each DLCI's t1
timer alive. A concurrent t1 callback can call gsm_dlci_open() and re-arm
ka_timer after the mux timer was deleted; gsm_mux is then freed while
that timer remains pending, causing a use-after-free when it fires.

Shut down the mux timers, shut down each DLCI's t1 timer before releasing
it, and reinitialize the mux timers when activating a mux again.

Fixes: 72206cc730b5 ("tty: n_gsm: add keep alive support")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/tty/n_gsm.c | 25 ++++++++++++++++---------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/drivers/tty/n_gsm.c b/drivers/tty/n_gsm.c
index babd9df..8cdb241 100644
--- a/drivers/tty/n_gsm.c
+++ b/drivers/tty/n_gsm.c
@@ -3142,22 +3142,25 @@ static void gsm_cleanup_mux(struct gsm_mux *gsm, bool disc)
 		dlci->dead = true;
 	}
 
-	/* Finish outstanding timers, making sure they are done */
-	timer_delete_sync(&gsm->kick_timer);
-	timer_delete_sync(&gsm->t2_timer);
-	timer_delete_sync(&gsm->ka_timer);
-
-	/* Finish writing to ldisc */
-	flush_work(&gsm->tx_work);
+	/* Shut down mux timers; live DLCI timers must not re-arm them. */
+	timer_shutdown_sync(&gsm->kick_timer);
+	timer_shutdown_sync(&gsm->t2_timer);
+	timer_shutdown_sync(&gsm->ka_timer);
 
 	/* Free up any link layer users and finally the control channel */
 	if (gsm->has_devices) {
 		gsm_unregister_devices(gsm_tty_driver, gsm->num);
 		gsm->has_devices = false;
 	}
-	for (i = NUM_DLCI - 1; i >= 0; i--)
-		if (gsm->dlci[i])
+	for (i = NUM_DLCI - 1; i >= 0; i--) {
+		if (gsm->dlci[i]) {
+			timer_shutdown_sync(&gsm->dlci[i]->t1);
 			gsm_dlci_release(gsm->dlci[i]);
+		}
+	}
+
+	/* Finish writing to ldisc after all DLCI timers are quiet. */
+	flush_work(&gsm->tx_work);
 	mutex_unlock(&gsm->mutex);
 	/* Now wipe the queues */
 	tty_ldisc_flush(gsm->tty);
@@ -3194,6 +3197,10 @@ static int gsm_activate_mux(struct gsm_mux *gsm)
 	else
 		gsm->receive = gsm1_receive;
 
+	timer_setup(&gsm->kick_timer, gsm_kick_timer, 0);
+	timer_setup(&gsm->t2_timer, gsm_control_retransmit, 0);
+	timer_setup(&gsm->ka_timer, gsm_control_keep_alive, 0);
+
 	ret = gsm_register_devices(gsm_tty_driver, gsm->num);
 	if (ret)
 		return ret;
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

