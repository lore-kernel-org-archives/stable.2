Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054662;
	b=slr9WVhexxjvwm5ZEhH0Q5ayIKlZCJc3A+NzGb/xjwBx0iMWUNNqNG+IrTeGvCUgUPlN
	 kbN7NqJPPrae7toVk+IGse7yF8qfzoW3TZIJaHdpOexN5HLomkqHbXcewn+JeqT/NX3QI
	 JYQleMyKuHShTJQTlc+ubZqBH0bL3+CxZbK94FYYYuj2WEX5hdfBEiGme1bCOvTDZ3HPl
	 shC4gCA2bexg+a4jM80dBFwxZWsw0zzMWdSLM8IwuS5lvpjKTohv2QwgAwwtXJYU5SxUv
	 wDZ7UNxCDtIXGYRnGlIKL7MT75nnBdkq5nDVpgWQ0Q2EULsMMG1ZcXz0qNwoZdsn3YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054662;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=Bb2pym3bBKQeRbVNzF+zsD/n5YguUpy2kpoK31bBF34=;
	b=2IRzRDrwKj+9+AqZLnrP5HVvyaR9wZOIgbaHcVRLze9zH1zqKN4YGzbOT86lA1m5EA4C
	 zfyyB+D15VdVPEHaTfa5lC9nBamN87l/KOQ36NGLfFuqM0IOqWI74O+AYv+B2w/tuWXar
	 vPq9pcqPnpCr3UG29uvWYkGjcOHKLU12kSK78+73fq0NE0EMKL/fOHazUMAz+MNLaNI6l
	 FwDUVh3OOuPVSz6lBYP+F2xHU9toRv8J5gwgIKArBFlNQmGE70Qi3M75visa5Cja7ogKt
	 ssfoWcmUn8HuAx3oQIihq5Ywr33v2ZeS1JdN6tBQ3ZKIEXyEpHghwzfLCZsLwKdg3UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qxnSdZQX;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D82FC606A32E
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 16:04:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D82FC606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qxnSdZQX
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c51373ae637so733210066b.3
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 08:04:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796054660; x=1796659460; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Bb2pym3bBKQeRbVNzF+zsD/n5YguUpy2kpoK31bBF34=;
        b=qxnSdZQXP6eW8l3E30GRVkTpJ6MQj4b6qdfGoHfx7dTos+j+gNdnOr3Rxt+KhLdL/q
         Yc0pdEWAvs/7rfxDzHYOrKbUzH6vZvUflmY23Xt+D2G9AapS1f/VL6xauwGsB/4bUwmu
         kwKTAKvAFgyaGtx0CgFmJI/1yTzkWZZfoNmEWSVqmPMuOS8s8hl7ramsJ+nqwib6+GDB
         RQgmOTNdHqF2sqzuy27/n/gZolpBULcwZKxoYIp+reSPwueHyQoShd6O049vdIYEWCHh
         jx8rM9mL0s3Ir2aiuV8ZI1DUc8qOGHxWKr5VLj1SbsZtavz+NNnHpKyWEM7T4N9/wDJg
         MAJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054660; x=1796659460;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Bb2pym3bBKQeRbVNzF+zsD/n5YguUpy2kpoK31bBF34=;
        b=eRzGGu6Fe4aUpXhEu2SSdyHNDjlV/BhOSBBzHCI96BRzrf6l5OpdRwRUromqRFHRgJ
         u9UGLPIkUR7CXTXC9524RIY1sWpeDl8iDdcN73umITGqsNqMR3j9KxZK5fNkeB4R3Y1A
         sqSuIeC7EODE/ysXSXquX3iT3slygxsgGqBjQznZT3Id4CVss2t/uKHw2/sqBfwgop0S
         1d6qDjNv7vdzg5SAZWYhUWJYJFzK+Ybg9RkLDLaGBt83su65vdUlpcpDf4RxuYkLuPIt
         dSFBPQ+wiTnHhNnG8vK+l1EnVVuuQF32pRSuH2HLpvPEPubnOL9pFvjqDOfwoqZBCA1R
         LRpA==
X-Forwarded-Encrypted: i=1; AL+hErFh1t3UeSxJ54JJ9R4Ic6TN3sanb/p+QTsbF172d5PDJxI6uAiHRdclL1/43YWv96PHFwAoQA0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9E4tMYZtO0fEEjt0ciMH0o6KCvZb9mKs/S2Ncv7mI7MyM1U8QA
	18uFy70emB01B1TWmeDNfPkqAM/pEmOihmbaCVQFqO1dIY8S7ku6UCACOaze0WiDa6M=
X-Gm-Gg: AZFdTZeIDStL7lJ+JFDsbj/SPJZemeDdQLn2nqax4V0do3J2sIQHYyUZQdg0PNqNu1c
	gXWGpSeAzV2vFYr6FsLtUFkVpCsZ4T/+VBGV3UbbONYqU/0bek+ZPa0ssZLy7x9lXqRYvo8Cvb+
	8a87tVTnk/wv3ghEvZtAr1uqzapCvEg5LdvVhfRVI1kHKnoAxvcalP8xslPEiNjS5KlKwfe3fhL
	kXW+8wYMMo1OQD806isQGdh2IYhgUsee69hPWEDtPoBzQdS2IvWdxiavtmN8a8WzEcbM8K8E+Ow
	GHxk9q4ubXnlxz+DfYGe0NVghQDY5TLNAzYPHl/mt9VJE7yWbUI/4C2TBYvb/owKo3o0/Ys9r2x
	BxCYbRcipiUakwnO5ljhzCwlaIeFY5LOCilzEwSGSC0Z70jfu8KI4Zh5YQGtdIHaFX2X95IzPRJ
	I4VH7qW8ZMGsvw9c7WQjeiLpeVxIY8cQH6gsTFK71f7pFDxrAbOQMLispUeQFkEHk/crgCdF9UA
	x+ykl+XQ9A/sOpPDlLashu6gTKg0zlB+Ji4OFma7QOx5lmuLCgKxo4XplheScAaXyjRADFFKico
	H6FSPgMoNmVzERJanhSZLEScRgOJJ/+u3tO1JohXJXT37KXUTvgjyIyJQgeAHdqk+BdzPXmPT9N
	AxRIRQLMPSA4GY4d3jA==
X-Received: by 2002:a17:906:7b48:b0:c26:1648:a062 with SMTP id a640c23a62f3a-c513a9ae0d9mr2075495866b.29.1796054659715;
        Mon, 30 Nov 2026 08:04:19 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513acfe25asm1166455766b.11.2026.11.30.08.04.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:04:18 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH v3 0/4] usb: typec: tcpm/tcpci_maxim: lockdep, wakeup and
 vbus regulator fixes
Date: Mon, 30 Nov 2026 16:03:58 +0000
Message-Id: <20261130-max77759-wait-v3-0-1ee9034dd228@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIAG6eDWsC/3XM0Q6CIBiG4VtxHEfjR5DoqPtoHYCi/luJA0c25
 72HHlVbh9+3Pe9CogvoIjkXCwkuYUQ/5FEeClL3ZugcxSZvwhmvAHhJH2ZWSklNnwYnCkwr0Yq
 6BN6QbMbgWpz33vWWd49x8uG15xNs779SAspo1RopjJJgrbrccTDBH33oyJZK/JPLX84z1xqE1
 SdZM2a/+Lqub99jvSfqAAAA
X-Change-ID: 20261123-max77759-wait-10974f4c312d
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

Hi,

These four patches fix a lockdep invalid wait context splat, a
probe/unbind wakeup-event race, and two vbus regulator lifetime and
logging bugs in the Maxim 77759 TCPCI driver:

- Call pm_wakeup_event() from the threaded IRQ handler instead of the
  hard IRQ handler (the driver uses IRQF_ONESHOT, so the primary handler
  runs in hard IRQ context even on PREEMPT_RT).
- Initialise device wakeup before requesting the IRQ, so a pending alert
  or an interrupt during unbind cannot miss recording a wakeup event.
- Fix a vbus regulator use-after-free on driver unbind.
- Drop an irrelevant error message when VBUS sourcing is not requested.

Tested on Pixel 6 (Oriole) with CONFIG_PROVE_RAW_LOCK_NESTING=y enabled,
including tcpci_maxim module unload and reload cycles.

Cheers
Andre'

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Changes in v3:
- collect Heikki's Acked-by on patch 3
- also add Cc: stable@vger.kernel.org to patch 4/4
- Link to v2: https://lore.kernel.org/r/20261125-max77759-wait-v2-0-9914b985c00b@linaro.org

Changes in v2:
- add patches for two more issues, a UAF and a spurious irrelevant
  warning
- collect Heikki's Acked-by on patches 1 and 2.
- rebase onto next-20261123.
- Link to v1: https://lore.kernel.org/r/20261123-max77759-wait-v1-0-6fa54a751bb7@linaro.org

---
André Draszik (4):
      usb: typec: tcpm/tcpci_maxim: fix invalid wait context
      usb: typec: tcpm/tcpci_maxim: init wakeup before irq
      usb: typec: tcpm/tcpci_maxim: fix vbus regulator UAF on unbind
      usb: typec: tcpm/tcpci_maxim: only complain about vbus when sourcing

 drivers/usb/typec/tcpm/tcpci_maxim_core.c | 62 +++++++++++++++++--------------
 1 file changed, 35 insertions(+), 27 deletions(-)
---
base-commit: 3191063649dbf7c0d0b768e1f3655e4c5fc6edb5
change-id: 20261123-max77759-wait-10974f4c312d

Best regards,
-- 
André Draszik <andre.draszik@linaro.org>

