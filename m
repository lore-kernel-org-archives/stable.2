Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054662;
	b=GbHd/Q4FVKpddpYn3mm+GjnGpl0dbNypctI0IUIg7YJjM4715aTN22nZLKmkE7BzqAYb
	 3Uw+ke6kG8y09ZKP+D4174ecWVMzlUO1VDqxdVU4rigpjTwCNybNKsP6BGXwMPcua6nB4
	 PSwlHgbt/A5wN4PiadaSgaUi3IV+5eoZ1nhmN1leW/C9qiyW20UapbXuhg91CJP/D6wQg
	 nqEnM/9mp8mgWU2uJLTRmtnsIO5oX3H7sIBvU6L05sY5B9/R9bOYTLV6GeLoS6p5KyWEN
	 zvueLP/eAv+6xxgm0gjxDZyQ2j6hzJDNLpec+qSmhDXo94asPywqJhOKQDKBA922kgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054662;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=x8KYxT5EQw/oj6Nd5fPyPFkGoWiQjPfcY3C7w+QDghY=;
	b=j+k7sYRveoDxMGmCHHa//x8JSk/ws3+HTJejL9EpkME5yGWFCSFaDYNiRw6r6x9tu1Td
	 XRc0VvW/S5QOETjeRJtW/DcY9aasnUX0SBDZY3pHTJhpo1vEEkqQwi1lFIPEYYeJN9Rmg
	 kgUT1qnKEUFOSHGJWIHkZSjmnt04NhjFGRFZ8VcYM+6beyTUqhcpHiO5sQ2+KmXrMY8qP
	 uTpNTS2e0sGDBXpeFhC/7g8/ppukBS7cr5Cp4aPDr4FxSirqWWlaYDH6XXtWRvDQGihEe
	 Nis+3P2gLr2NsjWVVVQnsVuEyzezZLBVLMfLp7S2MLB0csIg2RgSMoRwexqlFdlOH+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=T+7WTyUj;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C635606A337
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 16:04:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C635606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=T+7WTyUj
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c4d28f75d62so1762309666b.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 08:04:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796054661; x=1796659461; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x8KYxT5EQw/oj6Nd5fPyPFkGoWiQjPfcY3C7w+QDghY=;
        b=T+7WTyUjqwPYcNiEIL4Bsg0ckCkjikSwVtFDR50urtyIVf+2BwEHp6SPtCZ3RXbn7u
         akTRTjEsbgHjc2fuRxPMpdlk4dTrn9ZD24KckwO/SaL6uUJZ7EoruvQPSjOgoFC0eKqW
         8Uab7ndo+aRHLb1AwU91xxZTXZEtETh3vc0vq1LEl4fIRYXR4TL3KX7BiixIh8uezI+n
         wZ9lrpJd4WfV2lRPVOym+jq730E5+q2K1CWHEeCMw2K5/ox+ZXOt7Zk1b0J3WK64Zq99
         xv94WN60J2XC2cgBLFWHIherIaUFrPP2AsONT+qLnmF3ugL4NDy6QpuXdFKMn1mqq+I9
         Uddg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054661; x=1796659461;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x8KYxT5EQw/oj6Nd5fPyPFkGoWiQjPfcY3C7w+QDghY=;
        b=tP+OXnLv8BFm9yfioPAnaT3UzZaMqjFEdQS4wVVaGsaKNEzICpb7gRWua/fel40Sza
         qAlyuNMqt3J+siXfyPRMVv/LET9JS8/8sd6fPPOsji1/dullWX5mJwT5tpGIOoMnveLl
         arT+ng1S9Y67Jc+lrJVRt7uc3a8iSVnYYM2o+eVdjai8IlS2jxV1tBVZ4CWTwg/0xQZH
         cNoCjUMSIk4DQVtT1EBg4YIjAUoH3n7MQF1YMI7tyX5IVmxNg1RBhVUik8Ss8cBpN7yn
         jsHzEpP1UWwhjhQxiAGQpNC+Kouhzz9uYv9RnWdfifxvplrCHKOVBSOwqY15aJ5zZRaf
         TJnA==
X-Forwarded-Encrypted: i=1; AL+hErHCsUnxj+mqDTqU9JtM0QsA56VeFbyk0feni1anqV8xa9bM/MbvyEJbk90Wye41VJEz7e0iaEA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+lDSl2DJhDZ/UMkHuzBXKeWqhfd4G5Sg8M/yws6grFcYiEZwgL
	iPOpgbDxNeIbQ5dUd6WC+1mfjKhE8dzPEqiha1fBYpvU7VeU2YZ8U90SsAUXNKGh4nk=
X-Gm-Gg: AZFdTZe7Jot1sFFphkmyxFhPhyNi8OJxyjuWD/LfhYbQCbhnB1m4JrTaBxkj7eDXu3a
	8xvy6Z39PPCUePa2tHuyMPxvPbkTxLfACnHOCQ10zLlX7Ufzmch1EfQfk5+UKJWc7fSPOnjDdF5
	D/GKi3FX3wypjvJzmQZjjWUeppG13CKPGnntQeCXhRTnFkvwbIbKnt/RB+t5aYtzGwL5w4E3lev
	LuAJ0DHp5W4UJB/cu/I+wmYDZzdhy9bLSX9XkJBdtkw87taPMP+xwsSA8nJHuS8xAeIohERKH6c
	CebD42JKmzoEOHISl2BppzLNbptJTOLr4Ib+Gu1UAWHpV68exJ+ZzKZXyRJHY1jpfSZ5jly3m9t
	bJeJVLHlFZw6MMRE81DoOkszDs1znnUfTuyFpKWyW9BW244EDhMJlLBojAf8MvQ/rTt9Ah+YBYY
	b1TXCFT0Y/e9jUJA8Z2EUWhuu4CheX/56lHVpbQolxh1gX29Wi+HewPyghgg13UeFXxnVMgLiZ7
	nM4PlDOroRo2VEG8urSdGlmwTwHIa+y8uhCakIwxGx6Pp/eYjqNtZvBwJzj/WScZP6WydzogH2b
	IDvnjVUM4mDKyCweys7TJnweaVnP/165J3nNjTmDEYgMm5XpTr7TI90+cTwNkjTcuPM0wVKjWeE
	61Ld7J7OWpLK9G4XS8g==
X-Received: by 2002:a17:907:a4cb:b0:c4c:ddd1:cffa with SMTP id a640c23a62f3a-c513ab48b7emr2575722966b.29.1796054660432;
        Mon, 30 Nov 2026 08:04:20 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfe25asm1166455766b.11.2026.11.30.08.04.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:04:20 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Mon, 30 Nov 2026 16:03:59 +0000
Subject: [PATCH v3 1/4] usb: typec: tcpm/tcpci_maxim: fix invalid wait
 context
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
Message-Id: <20261130-max77759-wait-v3-1-1ee9034dd228@linaro.org>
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

Lockdep reports the following with CONFIG_PROVE_RAW_LOCK_NESTING=y:

    [ BUG: Invalid wait context ]
    swapper/0/0 is trying to lock:
    (&dev->power.lock){-...}-{3:3}, at: pm_wakeup_dev_event+0x38/0x80
    other info that might help us debug this:
    context-{2:2}
    locks held by swapper/0/0: 0, on CPU#0
    Call trace:
     _raw_spin_lock_irqsave+0x60/0x98
     pm_wakeup_dev_event+0x38/0x80
     max_tcpci_isr+0x2c/0x58 [tcpci_maxim]
     __handle_irq_event_percpu+0xc4/0x4d8
     handle_irq_event+0x4c/0x100
     handle_level_irq+0xe8/0x188

max_tcpci_isr() calls pm_wakeup_event(), which acquires two spinlocks
(spinlock_t): dev->power.lock and the lock of the device's wakeup
source. On PREEMPT_RT, spinlock_t turns into a sleeping lock. Since the
interrupt is requested with IRQF_ONESHOT, max_tcpci_isr() is never
force-threaded and runs in hard irq context even on PREEMPT_RT. Taking
a sleeping lock in hard irq context is invalid, triggering the lockdep
report above.

Move pm_wakeup_event() to the interrupt thread max_tcpci_irq() instead.
Drop max_tcpci_isr() altogether, since its chip->port check is already
duplicated in max_tcpci_irq(), and request the interrupt without a
primary handler.

Note: Moving pm_wakeup_event() to the interrupt thread doesn't allow
the system to suspend before the event is reported:
suspend_device_irqs() uses synchronize_irq() to wait for the interrupt
thread to finish, and pm_wakeup_pending() is checked after
suspend_device_irqs() returns. Once suspend_device_irqs() has armed the
wake interrupt, the interrupt core reports the wakeup itself and
doesn't call the driver's handlers.

Fixes: 6f413b559f86 ("usb: typec: tcpci_maxim: Chip level TCPC driver")
Cc: stable@vger.kernel.org
Acked-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/usb/typec/tcpm/tcpci_maxim_core.c | 16 +++-------------
 1 file changed, 3 insertions(+), 13 deletions(-)

diff --git a/drivers/usb/typec/tcpm/tcpci_maxim_core.c b/drivers/usb/typec/tcpm/tcpci_maxim_core.c
index a19f52515429..6e202171f57a 100644
--- a/drivers/usb/typec/tcpm/tcpci_maxim_core.c
+++ b/drivers/usb/typec/tcpm/tcpci_maxim_core.c
@@ -411,6 +411,8 @@ static irqreturn_t max_tcpci_irq(int irq, void *dev_id)
 	irqreturn_t irq_return = IRQ_HANDLED;
 	int ret;
 
+	pm_wakeup_event(chip->dev, PD_ACTIVITY_TIMEOUT_MS);
+
 	if (!chip->port)
 		return IRQ_HANDLED;
 
@@ -430,18 +432,6 @@ static irqreturn_t max_tcpci_irq(int irq, void *dev_id)
 	return irq_return;
 }
 
-static irqreturn_t max_tcpci_isr(int irq, void *dev_id)
-{
-	struct max_tcpci_chip *chip = dev_id;
-
-	pm_wakeup_event(chip->dev, PD_ACTIVITY_TIMEOUT_MS);
-
-	if (!chip->port)
-		return IRQ_HANDLED;
-
-	return IRQ_WAKE_THREAD;
-}
-
 static int max_tcpci_start_toggling(struct tcpci *tcpci, struct tcpci_data *tdata,
 				    enum typec_cc_status cc)
 {
@@ -538,7 +528,7 @@ static int max_tcpci_probe(struct i2c_client *client)
 
 	chip->port = tcpci_get_tcpm_port(chip->tcpci);
 
-	ret = devm_request_threaded_irq(&client->dev, client->irq, max_tcpci_isr, max_tcpci_irq,
+	ret = devm_request_threaded_irq(&client->dev, client->irq, NULL, max_tcpci_irq,
 					(IRQF_TRIGGER_LOW | IRQF_ONESHOT), dev_name(chip->dev),
 					chip);
 	if (ret < 0)

-- 
2.56.1.839.g22a8290db9-goog

