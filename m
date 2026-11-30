Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054663;
	b=BELIyF1Ut1C+i3j9abmNcQn1CGec89cLKUZ1qJSw3xKD8eVerX/q35KZi8zIWfd6mPly
	 ULJM81AIFnNgN3OM9x9WX4qrPBV1pdRowO9XKuoJpdiFkz9Epv2ed5jMphG6KzRoex9CQ
	 51sBLHJA4vMm8uUc+37HU/BdYJf2uLSUl6ltS6adsmr03MJptALrD62NZwZ3bDSGE+UGu
	 dFOESnjlHUKVuPegHn72URn8WVDdmcHLZ8K03g/3vZu0EoBq91npJFdndf75G60X8nzKv
	 cGuYEvnURhqMlQzw0msMmCNWxtUiNC6qWLRLIb9Hnh0dOwB+LIteL2imgDUSyzxkm/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=zZK+eZQf6vQzlY2bt9hSqz03A8meZde7Y38fn7RQi8M=;
	b=oxwaWRC86pw0kfbTwN9nvxdYRaBoFPr9x0hJ+tJY+SNK2wuOPC8a0lTdOxSkLrlgH0Me
	 CWviuzEnri7LVW6cRxzptq6ZZ5PHNXPA8ZSVrK38QHY/6FaD85vSBb/duMLism2hEQv1F
	 XeS6TK0jEY4yJFnHSpjNYv8cdzgxCPPivXzAkQeZRougp/DdafJvUQK93rjFOOnOdoln6
	 W0FlDIpabhoIzkA7hzBjgWP9V6x6kNxOLLdYZbmJgIzlUv4cHVc1UH7ta2x0f56WhI1Wr
	 jwFeYdVyNJAx1Ngkk002/869ybPpyotKkjeWDcauTikeEXz/Tya+s68hSCabll8X/mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=x3flZZCw;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23A6A606A680
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 16:04:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23A6A606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=x3flZZCw
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c511c0e2826so1243166966b.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 08:04:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796054661; x=1796659461; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zZK+eZQf6vQzlY2bt9hSqz03A8meZde7Y38fn7RQi8M=;
        b=x3flZZCw+I5vDMkyJi74fVRNEUKN9E5BTDae5V+7UCNEVjTuFEw+R6fkq/xFsFWoR9
         hcdCoG3SAc3QvKjfMfG/c+taNMbnyavbqZ9IwL6y48zWk7Hdol20g0pNZ1VUoYsTNC15
         fLWrBS/jOAxSmJBOKSgT6h1J3fZ4JjW3S7MthIdZnv5MxIq1rzewSMrgW55mnruARKuJ
         bwJWLCrf6zKNHNl6rd9BST/b2Phmfz1nMbzLzn4+/IiFu3b8RvTsbSl9WOngryRMgJUp
         jqJs0ZgEhwQX2AclOJqmVqPqCJK8tTNUw81hOp4o7smqlG3LZiEwiAL5abDxStz0aTRo
         qpaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054661; x=1796659461;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zZK+eZQf6vQzlY2bt9hSqz03A8meZde7Y38fn7RQi8M=;
        b=etCdihTU5nj+NTZlGzvIWSjr9KKolF3mJ7/YMem5FLXWjjurnp/NdLw8yY7w4jYE6Z
         VpK+oXxSLFB5jYlNfRXFJcxj3e4LlREyVgZMkOFaMIY67ZObh31Qo+oJUan50HERBv3u
         4ymIiv/sttEXXg+0NITG6N999Ms/1dRbV1rGN6S9W4wNRVcVIvzSaMsz4cAhpGAKD9fs
         g2wPpP4UvCcdKWro9rjYNou0C+hYUcQ2FY4uUFv6cF5KoImmAhEz2SCzoz2e02U+rXMa
         POxpuma8k0JTqlOA35eEJ4EwOu1cQWbCMXkzxX4+IvxJ9Via/0GG4BtfvBa9PvrmBYWl
         O5fw==
X-Forwarded-Encrypted: i=1; AL+hErEOrUVfNPWsMUdexIMzQ7/4ipnSIkM37L/FVKmzpJRCfCb6bbG9xtxJ14dicEFuasMhDqLXMQ4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8rIEuookSC3ia2bW4ILmPRmbNojtbRYQ57RMqBvLnAF1gaR003
	GtleHAQ9Ge+WHZPTIKIFbFUTEpTnHQpq3mks+/02zNNSGzZ8wZCZmWHf0gAxiGMMyAU=
X-Gm-Gg: AZFdTZfbCK0uvvcOZXtvLi4vZV7fSQKTAiFGwXD5LGCNUahfEdbIVPeBlvrokcYyAtD
	9i+ngURxEYYrl4Hrnx9v55pxpVWuu+tfsGCOHfJ0lq4H+u15v3240x/qwPTlVF8loo9+Ag5JFsj
	+BavQ8nJMhnJEgf+E5W4GGuuNKvxZuJDI+6Hpdenkp/6RyS8opp7fdf63YjtCHgdA9bu6T7VRjG
	baRi69iYIlSuVJ7FHVAtillVxD2LwPVHJ8R0LiRo14nEPnGXmnoH6q9anlB5m59l2ZMktYgOo+V
	Lkoh2hW65iqP+NR4jRMtxSNtphHmNlJCfAUs1ucmkgPCPU1VqMTn7YSrZ0G3Du3GcFPWSxidf26
	9q/qkm3zXZWDWw++qwaaL6xEUXgNLN00LC6Rwjxh8FLYAb3H+RQe6hT1EuwWFd0CxsweLZ4unyl
	Xu9J3Sj2oQv9r8gNVbq/pS/V4gb4JdfLw1Ow3j2TSUJ1ispw1OoYuOA+g1P9XqXpkNyvAehDXaU
	/Fok1CRT50/OPMhHaUt64fNS9C6pvjJcJNiuNln+sIjmTs9GISZgX8gLs7uSP/vJCjln8FHmZRY
	ta1WEraUXIBQPjPmgbsi21ilimNsRAY5t0YGLlKMeDcguHbaUmqbzdKUaICV/XKsas3l+1MuelH
	bBwsys2951jper6uduA==
X-Received: by 2002:a17:907:d01:b0:c51:8f06:99c0 with SMTP id a640c23a62f3a-c518f06aa3dmr1704720666b.25.1796054661131;
        Mon, 30 Nov 2026 08:04:21 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfe25asm1166455766b.11.2026.11.30.08.04.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:04:20 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Mon, 30 Nov 2026 16:04:00 +0000
Subject: [PATCH v3 2/4] usb: typec: tcpm/tcpci_maxim: init wakeup before
 irq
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
Message-Id: <20261130-max77759-wait-v3-2-1ee9034dd228@linaro.org>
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

max_tcpci_probe() requests the TCPC interrupt before it initialises
the wakeup source of the device. Since the interrupt is level
triggered, an already asserted alert can trigger the interrupt handler
before devm_device_init_wakeup() is called. Its pm_wakeup_event() does
nothing while the device has no wakeup source, so the wakeup event of
such an early interrupt is not recorded, meaning the system is then not
prevented from suspending for PD_ACTIVITY_TIMEOUT_MS while handling
that alert.

When the driver unbinds, devres works in reverse order and in this case
removes the wakeup source before it frees the interrupt, which leaves a
similar window.

Call devm_device_init_wakeup() before devm_request_threaded_irq(), so
that the wakeup source exists for as long as the interrupt handler can
run.

Fixes: 6f413b559f86 ("usb: typec: tcpci_maxim: Chip level TCPC driver")
Cc: stable@vger.kernel.org
Acked-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/usb/typec/tcpm/tcpci_maxim_core.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/typec/tcpm/tcpci_maxim_core.c b/drivers/usb/typec/tcpm/tcpci_maxim_core.c
index 6e202171f57a..2bb306b6b1f9 100644
--- a/drivers/usb/typec/tcpm/tcpci_maxim_core.c
+++ b/drivers/usb/typec/tcpm/tcpci_maxim_core.c
@@ -528,16 +528,16 @@ static int max_tcpci_probe(struct i2c_client *client)
 
 	chip->port = tcpci_get_tcpm_port(chip->tcpci);
 
+	ret = devm_device_init_wakeup(chip->dev);
+	if (ret)
+		return dev_err_probe(chip->dev, ret, "Failed to init wakeup\n");
+
 	ret = devm_request_threaded_irq(&client->dev, client->irq, NULL, max_tcpci_irq,
 					(IRQF_TRIGGER_LOW | IRQF_ONESHOT), dev_name(chip->dev),
 					chip);
 	if (ret < 0)
 		return ret;
 
-	ret = devm_device_init_wakeup(chip->dev);
-	if (ret)
-		return dev_err_probe(chip->dev, ret, "Failed to init wakeup\n");
-
 	return 0;
 }
 

-- 
2.56.1.839.g22a8290db9-goog

