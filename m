Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054664;
	b=vnIYI2gvcArP4vhtgo/f+UBZgCYQA9BxG+Lzu09/caaOH9h8zAEiFGEP9bfZgSlpu+eS
	 Pfwa6gpGqxWvtKts0iMs05vT9CopXkRFRrfl64RErs3ugOTq+F1o+Hwve3JUEneJh03Kj
	 80HtrFCzJY5r+WoY/wBrXzzoqEwf4B+S9Fp6y+tc+/WSMJv+7Npw/miI8poytl1A6kctl
	 Bhq35wx8MFETKBMq8qdn6ZXy8jAK81h1KAQS1zz0gpBLpnQw9VOYKkBIZ9cHPcjw8dOq+
	 dZA6kHI7XYpqQQBfv+Kejcg/xv+N/4UMOBb7YoPLofGo/KN+MBo0aXCIBndKUM7Zo9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Em498X8Ln+/gg1fmhlUC02tvbsmO+oCEpmZbie3QPac=;
	b=j7sYPoamfpwdqpCdfEgRfy/Zi5YZ9W01Nla2TGiWyoOfJtyfs9qBpU9KfbX27REKZPPN
	 rJ41rakUJXT6kjHBEWDP0adn55T+YUd7O22K2y+iCMSIISVk3JSeHP0XZiRojAXdkWFHq
	 JFTjndGHMRn8lnWQskzbuYOpCRWHwEEeIGzvl/mCxSNDsmcJMoFhUJZDxORN6ZfKiRSy5
	 qXeaY9sMglwPvn8YTTDgRjenxAolLluZuwuCuLTXmAsq2DwlkPqr6RqMK/WNsS0IKInuW
	 es3AM+IGbb7c5d8Eo5NXXsG4B1ay8mGxFtP6z1jMeWY2wujDnWwGeCOrOEuBF40t2PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jq3dAKpk;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B968606A338
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 16:04:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B968606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jq3dAKpk
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c51a14bd405so724993766b.2
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 08:04:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796054662; x=1796659462; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Em498X8Ln+/gg1fmhlUC02tvbsmO+oCEpmZbie3QPac=;
        b=jq3dAKpkf6eLvBBYz1fG4SK5iQXYvirI5uJK9mDNahg4GY7ps2Cpb+sQaPSSh2ANNd
         afnBr/zgcVIHW4ID2+KU6j8DbcfXD8pK2fMmPlr+v62w+jTKLQ9DXZXa4DW0Fj+qdiQJ
         ynYKk6AvO/5O0p1GYIh2j/CkxatZsruotNUFWTXDkwm8xy+TwcrO36zhXLtiV9B9oJmr
         JoTF7Amjz/TwCPgIO+8T3JdPtlC8NVf/u1yIgSpv9N6sDgmdLKII+KE/c6+yjQGxwjg8
         ego57JlZdKlolSKcnxBvWv2puXkAX67QJzWCZVSKn6w9e0dJ5SPeqadZUksF7Wj9PFim
         obsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054662; x=1796659462;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Em498X8Ln+/gg1fmhlUC02tvbsmO+oCEpmZbie3QPac=;
        b=nGyOC/1LfURrNZuLgCvzSk+lNhAcGCDA22lZuz3GaBPAXnePVyS7FmUPXfShxuORlE
         KdfzImxj1W0z8/wNIZUNhv23rS4JWPQuNb6Nh2c4KXBguk+tdOAAZC/EkcnIkDmBF/ds
         NvoyWH2F3koqlT5cTorjeN8E1pGNa+T7xMHzon4FvaUVwbh8/M3WxRjTiucuJUgyLh6x
         ifhKFlTr8uKOFv9HLHAiMG/I8o31gPodmUdO4RH3FSXunaHpQPY9EFIuqiVVl3twETVN
         3LGzHjFWiKF+Vt78HOijkmEAeqcNV0KRwDFzWjYpdFZEc4odbUsgcKxdcqTqlMwEt322
         5OWw==
X-Forwarded-Encrypted: i=1; AL+hErFg4j4ZqQmR7uxcJrVwAL17dVDDDo43CauD4U/AWcy25WA/wPZQQBlagyB6Ia0LsvDY6y7+wzA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9m7bGl7ePGGG6/QEuFnsiMGvRcdYmjerxCahllUY2KiEEP4Frp
	zGkyzKKBXffZ51jSVrP4Dmu1OWivo+hksqZV9fUdOnU85Qd295qgo9lC3omf5A3nSOw=
X-Gm-Gg: AZFdTZfDWlQ7nKetauN7m9BBiNKYv3ev/XqmWbO7o7a5MU90e+2xr9llnWxsGemrFwT
	vGq0dXx056YeBKW6zHNXZ76q1vrTKGVV54nZP7vfbvzoP1cZVjx6koYrgjeBMgnbpXjFGFjVD3r
	+JHt4883fgPna5IdynaZq6Hp76DqdA7cP5ncrJa12ForpDPTEyhZmPCgyVcEAbVPz9W6CGCSS0S
	ZIuTs86C1pi6m2QtIC5pA91OL16f+7N6CwFNJfsfDPpIdmUzpdCE89UqOf/Epm3rbekuhnwM8++
	78go1XgH0Duqj5lYUtTuxDYKDDmcDAT06LXwB7YWECNH5MPVgqqYOBVsCtJF0cj6sA2DtLoYgED
	jvVwgYNLQ+sD2gLo7OfTIEO6pwf0sIpJWihqlIeLY4ShV29cDOzINVl1jz0DjV0i/MHBw6ToegR
	/1ov2I61Sa0qLF8Jnw627SQlzfNwDFCLOOO2CEjd9fuA5eBx9ssj5YLwCQ7+emdy4tlQfwt1cRX
	WAMjRFDZobLeBXC0ByUoILcNOyN6EKvQR+m+HK4dozCWTWkjpHS2+8NNc14/wpQT5Ud2i4dSlxe
	lhmp4hubhoV+W5PxuNp6lWud7AMJcCbd9xnLA28XjBrcklENhSZHAn7QZSd/XDnnYuoZdEJ2WLV
	EX9psY53fF6sd/l4aFA==
X-Received: by 2002:a17:907:3f20:b0:c29:4fcb:2886 with SMTP id a640c23a62f3a-c51d34ed7ecmr931296966b.39.1796054661841;
        Mon, 30 Nov 2026 08:04:21 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfe25asm1166455766b.11.2026.11.30.08.04.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:04:21 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Mon, 30 Nov 2026 16:04:01 +0000
Subject: [PATCH v3 3/4] usb: typec: tcpm/tcpci_maxim: fix vbus regulator
 UAF on unbind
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-max77759-wait-v3-3-1ee9034dd228@linaro.org>
References: <20261130-max77759-wait-v3-0-1ee9034dd228@linaro.org>
In-Reply-To: <20261130-max77759-wait-v3-0-1ee9034dd228@linaro.org>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Badhri Jagan Sridharan <badhri@google.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>, 
 Amit Sunil Dhamne <amitsd@google.com>, kernel-team@android.com, 
 linux-usb@vger.kernel.org, linux-rt-devel@lists.linux.dev, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3

Unbinding the tcpci_maxim driver triggers a use-after-free in
regulator_disable() if the driver has acquired the vbus regulator:

    Unable to handle kernel paging request at virtual address
    006b6b6b6b6b6bb7
    pc : regulator_lock_recursive+0x20/0x218
    lr : regulator_lock_dependent+0x198/0x2c0
    Call trace:
     regulator_lock_recursive+0x20/0x218 (P)
     regulator_lock_dependent+0x198/0x2c0
     regulator_disable+0x4c/0x100
     max_tcpci_set_vbus+0x70/0x108 [tcpci_maxim]
     tcpci_set_vbus+0x44/0x100 [tcpci]
     tcpm_reset_port+0x13c/0x288 [tcpm]
     tcpm_unregister_port+0x70/0x120 [tcpm]
     tcpci_unregister_port+0x24/0x68 [tcpci]
     max_tcpci_unregister_tcpci_port+0x18/0x30 [tcpci_maxim]
     devm_action_release+0x1c/0x30

max_tcpci_set_vbus() obtains chip->vbus_reg lazily via
devm_regulator_get_exclusive(). When the regulator is acquired after
max_tcpci_probe() has queued max_tcpci_unregister_tcpci_port() with
devm_add_action_or_reset(), devres releases resources in reverse order
and frees the regulator handle before max_tcpci_unregister_tcpci_port()
unregisters the port and max_tcpci_set_vbus() accesses chip->vbus_reg.

Switch to regulator_get_exclusive() and register a devres cleanup action
for regulator_put() before tcpci_register_port(), so the port is
unregistered and tcpm_reset_port() disables VBUS before the regulator
handle is released.

Fixes: 0c8935642cb0 ("usb: typec: tcpm/tcpci_maxim: deprecate WAR for setting charger mode")
Cc: stable@vger.kernel.org
Acked-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/usb/typec/tcpm/tcpci_maxim_core.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/typec/tcpm/tcpci_maxim_core.c b/drivers/usb/typec/tcpm/tcpci_maxim_core.c
index 2bb306b6b1f9..2e6a8906fb32 100644
--- a/drivers/usb/typec/tcpm/tcpci_maxim_core.c
+++ b/drivers/usb/typec/tcpm/tcpci_maxim_core.c
@@ -209,8 +209,7 @@ static void process_rx(struct max_tcpci_chip *chip, u16 status)
 static int get_vbus_regulator_handle(struct max_tcpci_chip *chip)
 {
 	if (IS_ERR_OR_NULL(chip->vbus_reg)) {
-		chip->vbus_reg = devm_regulator_get_exclusive(chip->dev,
-							      "vbus");
+		chip->vbus_reg = regulator_get_exclusive(chip->dev, "vbus");
 		if (IS_ERR_OR_NULL(chip->vbus_reg)) {
 			dev_err(chip->dev,
 				"Failed to get vbus regulator handle\n");
@@ -221,6 +220,14 @@ static int get_vbus_regulator_handle(struct max_tcpci_chip *chip)
 	return 0;
 }
 
+static void max_tcpci_put_vbus_regulator(void *data)
+{
+	struct max_tcpci_chip *chip = data;
+
+	if (!IS_ERR_OR_NULL(chip->vbus_reg))
+		regulator_put(chip->vbus_reg);
+}
+
 static int max_tcpci_set_vbus(struct tcpci *tcpci, struct tcpci_data *tdata, bool source, bool sink)
 {
 	struct max_tcpci_chip *chip = tdata_to_max_tcpci(tdata);
@@ -514,6 +521,11 @@ static int max_tcpci_probe(struct i2c_client *client)
 	chip->data.cable_comm_capable = true;
 	chip->data.attempt_vconn_swap_discovery = max_tcpci_attempt_vconn_swap_discovery;
 
+	ret = devm_add_action_or_reset(&client->dev,
+				       max_tcpci_put_vbus_regulator, chip);
+	if (ret)
+		return ret;
+
 	max_tcpci_init_regs(chip);
 	chip->tcpci = tcpci_register_port(chip->dev, &chip->data);
 	if (IS_ERR(chip->tcpci))

-- 
2.56.1.839.g22a8290db9-goog

