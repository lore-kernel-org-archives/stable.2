Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340979;
	b=j+fMDru8qnh0AvvTr+1bJE0718r6x0I8JTOQZs4v5rSlwjhIHJEIfA/ZG94z5hfDJQhI
	 c1sgS3BbSCa1VYLl1XIlcyJdYKEgcBfzsRqS88SGJISvO4WOuOtBsPNjBMnkPSsZNdNvv
	 Hv9uWRsudbadEpVrjnrhtAQt2Arq15Uq6Gzza5310Jdl8I5IxPIpkNoMFNmlLSI3+gfWy
	 35bGNYev4MCabnf5PycUC3pdPeFImHyuF1Gp3WjL2Z17UBK85MvQhAGfBVI0Xv3MhsgIt
	 FSmgk667PJ76c6jtkPh0FVFLRC1r/GgW07wLs/zAv41GpQSN7UvIeEDPvGDImeZfQ3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340979;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Zz1RdaT6iw6GDa68dEL6/JwryP3OM44vl3+/Im1qu1o=;
	b=OcqrXYCH4qavyVZ8vvexPQB/kXoQLCWJe/p+12RcT9FvcX/31EqjgQLvs1Es69b1dWw0
	 5NTxzGS/ky0HKHqXEYcY2LGkEzhKFzAm/YIm7eJLp2u2AIUqjnxiPii8HdqeYtA/zRgdd
	 zkkIGxqXD23B2F50CZxRXqqwtQs0CW/1vXcPN2Q6BSLRicyQzA7EAAQnj67ZmIGdjM4Yv
	 af6NjBipqwfTCZ55whJy7wRUAy9uqEqv+OrkejH7ORgKCN5yhDbPPn6mRJwF0FSmvROP0
	 Q07fkJwH2ZJLIdT1lPzVIA8e+SBSOyuvXFl5edbtSgpb359PUQXIunNAGH/0oFhZjSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sUACpSJ8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB51A606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:22:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sUACpSJ8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BBAA1F01564;
	Tue, 15 Dec 2026 13:22:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797340979;
	bh=Zz1RdaT6iw6GDa68dEL6/JwryP3OM44vl3+/Im1qu1o=;
	h=Subject:To:Cc:From:Date;
	b=sUACpSJ8UPwJJJPn5jdqRlYD8UX/GK8j3LRPmhGpsLWk06zXXSDN6SyRApOUnemW8
	 RLq1xk6F0P/Dx54wb/x20osYX0/AN7yt1kPYAI+8+osO2tJED0gNSOCI/Tp5CySr7D
	 ftoJbe5ksvDwnzVlhMO/hkyt+p17nVbZFIa8cZRg=
Subject: FAILED: patch "[PATCH] hwmon: (gpd-fan) Allow forcing the Duo board quirk" failed to apply to 6.18-stable tree
To: cryolitia@uniontech.com,linux@roeck-us.net,shymega@shymega.org.uk
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:19:39 +0100
Message-ID: <2026121539-raffle-maternity-b761@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x 9f86f7570d6ea8c493b01521cb75e509972eb3a3
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121539-raffle-maternity-b761@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 9f86f7570d6ea8c493b01521cb75e509972eb3a3 Mon Sep 17 00:00:00 2001
From: Cryolitia PukNgae <cryolitia@uniontech.com>
Date: Thu, 10 Dec 2026 15:18:41 +0800
Subject: [PATCH] hwmon: (gpd-fan) Allow forcing the Duo board quirk

The GPD Duo board data is not listed in gpd_module_drvdata, so the
gpd_fan_board parameter cannot select its quirk explicitly.

Add the missing entry.

Reported-by: Dom Rodriguez <shymega@shymega.org.uk>
Fixes: 0ab88e239439 ("hwmon: add GPD devices sensor driver")
Cc: stable@vger.kernel.org
Link: https://github.com/Cryolitia/gpd-fan-driver/issues/27
Signed-off-by: Cryolitia PukNgae <cryolitia@uniontech.com>
Link: https://patch.msgid.link/20261210-gpd-v1-1-299f1027eeec@uniontech.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>

diff --git a/drivers/hwmon/gpd-fan.c b/drivers/hwmon/gpd-fan.c
index 547d6d0bff54..ea9b51a053b6 100644
--- a/drivers/hwmon/gpd-fan.c
+++ b/drivers/hwmon/gpd-fan.c
@@ -244,7 +244,8 @@ static const struct dmi_system_id dmi_table[] = {
 };
 
 static const struct gpd_fan_drvdata *gpd_module_drvdata[] = {
-	&gpd_win_mini_drvdata, &gpd_win4_drvdata, &gpd_wm2_drvdata, &gpd_mpc2_drvdata, NULL
+	&gpd_win_mini_drvdata, &gpd_win4_drvdata, &gpd_wm2_drvdata,
+	&gpd_mpc2_drvdata, &gpd_duo_drvdata, NULL
 };
 
 // Helper functions to handle EC read/write

