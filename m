Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797064043;
	b=n9t9131nTudSUBkmUKJwmFpeCeZ1mlMRDwoHT4xawNrCaTHVLzwOAffYe4wSbKjY/r9A
	 /J0S80LBDdQ1qWGbZc2aIeeaXtjKVB+28MexdRHbZUXtw5+mqQrv/PIXodYgdlQwDr42z
	 FgsEUWkv5RONMqwdx5uE9HR0o4h8klw6MfP6ZfTxiHHEF5xpU87ymIn0vLtJCELOfQOyJ
	 4iVWIs1ytd/bUCu6xI6Vlia6RItqiXqvky486ut+Snp5+ZveM+kAgv3RJhElnNfuKk21r
	 6KeHC/B/0zohJo35vrUwHVXNijmATtZ1eGpld3QbgtdkDyDRWgle+K0nw98MWSMr/PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797064043;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v+wQWYDK05YvGb5yy95JRZYFZqAXC2Eh64cbyFMHnhk=;
	b=b16W6Y4z4CI1BNnigL/8tIanZ48boUdU999lDRSLGQyFAORdaYP5rIfNGE5Ln6r3F2u1
	 jx/MOBuQBTNGUsJ27iw6mrB3FhheHuH512QgDA+0p1oKriguS4D4JC1niH/voMEJEcILl
	 dCLxW7iW9Bq5MEF946b0dFl7VFWqc0CsLaV7GZSb8nbMMiY/Z7Ois6mp7207Bky9acd3Y
	 ijNBLvg9s/EejPC2Obhby5mwHuAW1LEvgJfqSgfRn+K6AwC5BSxslggavc7y4t7IR17Xv
	 7YMmuGOi7Q95oavSyLGrqU0y8+J304xrXM6c1ciNdU8EbU2vB/6aXgs8QWHapzXUNcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=tA3qD0pg;
	arc=none smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E98E606A31A
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 08:27:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E98E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=tA3qD0pg
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id A9C80401F4
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 08:27:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797064035;
	bh=v+wQWYDK05YvGb5yy95JRZYFZqAXC2Eh64cbyFMHnhk=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version;
	b=tA3qD0pgKXTnC8B9KOdlnk+IrgTJvIqyr+MgypJ9hcgL09Q9SqT13Zed8r1ROk5W4
	 jF/XgmJj355wWuMlUH/5oGmYGyuxY2a6J9K3yYCWOB8zYzazOY1oO3RoESpLg1LtkU
	 H9cchrSOeWmZTz2/PUsgyGVi7iTBxsGzwjsYmEsuV60K4rJPgB+6XS4MM56NAekZav
	 vjZmTHydplXq9vO3V+fPH+Sy+nfbJe4M/nbmKc8aTa7dJ6BQ9pXFi8cGLptAJE+xXU
	 KPqRcegT3LQxX5QnpHhYYJQOsA7Jzi3oG4LEGyZzD0PYyxsv+sxkL8Sy+m73QJERtB
	 sDmdd84DA26NKOZK3l0osxxoa5xelQTNJYpqbxQhH90Bgl5X5yBHCLZYX8kJeUpMWS
	 PWLciwdRIGNhUywxLKxP5qikp7QxvoZrWfq/+hfJi/cz3ZXxtZqyUaFc1hU5S0dtJ2
	 C1m9nvGR+2C18RS2Qq7GRc0dTl28g6Miunnc6o/txAjnY1vmuDsP7VxgzgEDE8BW+f
	 6A2BBKeWU5rIBkb3TUo396pZzO8ILumpa1UtSLf1PMezCuchZjDOMprZ9B9N2L6L15
	 hH+4Tu7wOENreGBKDzj8GQKojRBg15GYm2Mqm0gve2xXLxlTHI2CGQPmGTNlVrKb9Z
	 VlneCWbUD0e4Ets/h+b9tNqY=
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so2355558a91.0
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 00:27:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797064034; x=1797668834;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v+wQWYDK05YvGb5yy95JRZYFZqAXC2Eh64cbyFMHnhk=;
        b=UFxHsZaZ1EXQS1t111coUvRRzH47s00JOVtw0aQiwMelnWGavAQpupKFd5v3zomkHT
         0DKo8ArYG+hhUtdq9QGNlD/FB7S/sArtdbJzg/1CYmU8PNtoe0iDnpVT4/N1Bf/d8AyR
         +fXL640XJk1cwF5ciNZCM9a0YeRuwvRzxeO8x4pg8GbqACM9mdp5L/0rFNxr94ONwgP1
         1uuP8RQ1ibYBoQtt9ZKiVKvwpYQFxt/fzDqE9ROz+VCrqb+ftfxWTs5u8DpIPQdRFxoz
         Wt75ssOmm1qa1GTWGzjiaTyX5JaUxi9VCb9Fxgu3HOavibTkf0UqXA2djrnHIyzOV47T
         H03Q==
X-Forwarded-Encrypted: i=1; AL+hErFdIJnqIGQX+s6ow6zb0uDEiT3vZiILMGx3Q5rHtdrFbhCGDHM2UuF7GCsTJjxvEKje9fCN8LM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgNzBpmYzDJ0d1QFC9+wmU/WNeFY2bnidnapLnPTGmO/n9GbLM
	vW1LwKQhO8E4f84QF7SsCA0qz9HazC+PySs9Qb+vrc/6AcPh3geW8BpkES9rDhpDDd7r69QVKim
	wVsFivFU4HAv534h3E+YLrE9zpicToOUkea+TiwCw1ZgVonB0BWrgcCeJzZGYdWJIYpplZJ9Fng
	==
X-Gm-Gg: AZFdTZfSn7t1c5yo/bVfmYV3ktZXKu5OIG8qG9BWJjjsacU42aRn1M5PRVSABvoMTX5
	Uy5+J57ybqx3el36gkpj4D+U4muHiuNqrfuyR29eXQrb0H7Eoi29/z9YBCZmHs81f38i5KuvbQK
	bBGo2JcumKaj328oXHhxG4EwNL6I7f/9EWR0KzE3AVjFxTNQjlRNKZk8JDZr69GN+eRrpqStoVu
	K7uPDc2fyMlznQBlBGCOxPJKQosjAjhF8jQog4KedjDOxwtPg5RIMhFXnAeaEWW6XHjTKMYn6lt
	SN+2reOw8RGy7yK/L+MwP+9ZJA4bnQreV1yNBbyNRjTaN6tU2gwEzgHsYUUAzlh94JVlNy5ZIkx
	DK8bLhWMrbQiAllkclab0rAgX6JuVvOhEVlS2/kCVPctQMZbpSM1C4ELaSw2cWzcxOIkOk2XsGl
	7M72oxhmdtEpaiqFEKR3nKJDeufzVeQLKQSfmutyUWd5qQth0N8zwbqwsGyrReMFjG1l4=
X-Received: by 2002:a17:90b:17cd:b0:3b1:bdc8:c32b with SMTP id 98e67ed59e1d1-3b8ea027207mr187719a91.53.1797064034081;
        Sat, 12 Dec 2026 00:27:14 -0800 (PST)
X-Received: by 2002:a17:90b:17cd:b0:3b1:bdc8:c32b with SMTP id 98e67ed59e1d1-3b8ea027207mr187707a91.53.1797064033663;
        Sat, 12 Dec 2026 00:27:13 -0800 (PST)
Received: from resolute-linux.lxd (2001-b011-3808-be6e-a6cc-3bfc-3120-23b9.dynamic-ip6.hinet.net. [2001:b011:3808:be6e:a6cc:3bfc:3120:23b9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d8c3csm7434131a91.10.2026.12.12.00.27.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 00:27:13 -0800 (PST)
From: Aristo Chen <aristo.chen@canonical.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Mathias Nyman <mathias.nyman@linux.intel.com>,
	Alan Stern <stern@rowland.harvard.edu>,
	Kannappan R <r.kannappan@intel.com>,
	Amardeep Rai <amardeep.rai@intel.com>,
	Michal Pecio <michal.pecio@gmail.com>,
	linux-usb@vger.kernel.org,
	Aristo Chen <aristo.chen@canonical.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] usb: core: ignore invalid eUSB2 isoc endpoint companion descriptors
Date: Sat, 12 Dec 2026 08:23:03 +0000
Message-ID: <20261212082304.238297-2-aristo.chen@canonical.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212082304.238297-1-aristo.chen@canonical.com>
References: <20261212082304.238297-1-aristo.chen@canonical.com>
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

A high speed device with bcdUSB 0x0220 can have isochronous IN
endpoints with a wMaxPacketSize of 0. The real packet size and the
bytes per interval are then in an eUSB2 isochronous endpoint companion
descriptor. usb_parse_eusb2_isoc_endpoint_companion() copies the first
descriptor of that type without checking it.

The length is not checked. A descriptor with a bLength below 8 is
still copied as 8 bytes. The copy stays inside the buffer of the
configuration descriptor, but the values then come from the bytes that
follow the short descriptor.

The packet size is not checked either. Once a companion is stored,
usb_submit_urb() no longer rejects URBs for this endpoint because of
its packet size of 0, and xHCI takes the packet size from the
companion. If that is 0 too, xhci_queue_isoc_tx() divides the length
of each isochronous packet by zero, with the xhci lock held.

xHCI only accepts such an endpoint if the controller has the Double
Isochronous IN Bandwidth capability (HCC2_EUSB2_DIC), so only hosts
with such a controller can be affected.

Ignore a companion that is too short or that has a packet size of 0,
and print a notice. The endpoint is then an ordinary endpoint with a
packet size of 0, and usb_submit_urb() rejects URBs for it. The other
alternate settings of the device still work.

I do not have such a device or controller. I tested with a KUnit test
under User Mode Linux that is not part of this patch. A small gadget
driver on dummy_hcd returns the descriptors of such a device. Without
this patch, USB core uses a companion with a packet size of 0 and one
with a bLength of 2, and usb_submit_urb() accepts an isochronous URB
for the endpoint. With this patch, both are ignored and the URB is
rejected with -EMSGSIZE. A valid companion is used as before.

dummy_hcd does not use the packet size of the companion, so the test
does not reach the division. That part comes from reading the xHCI
code. I do not know if a real controller accepts an endpoint with a
packet size of 0.

The bug was found by an AI code review. This patch and the test were
written with an AI coding assistant.

Fixes: c749f058b437 ("USB: core: Add eUSB2 descriptor and parsing in USB core")
Cc: stable@vger.kernel.org
Signed-off-by: Aristo Chen <aristo.chen@canonical.com>
---
 drivers/usb/core/config.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/usb/core/config.c b/drivers/usb/core/config.c
index 0e79b7f8a73d..d982b77015ad 100644
--- a/drivers/usb/core/config.c
+++ b/drivers/usb/core/config.c
@@ -79,6 +79,12 @@ static void usb_parse_eusb2_isoc_endpoint_companion(struct device *ddev,
 
 		if (h->bDescriptorType == USB_DT_EUSB2_ISOC_ENDPOINT_COMP) {
 			desc = (struct usb_eusb2_isoc_ep_comp_descriptor *)buffer;
+			if (h->bLength < USB_DT_EUSB2_ISOC_EP_COMP_SIZE ||
+			    !le16_to_cpu(desc->wMaxPacketSize)) {
+				dev_notice(ddev, "Invalid eUSB2 isoc ep 0x%X companion for config %d interface %d altsetting %d\n",
+					   ep->desc.bEndpointAddress, cfgno, inum, asnum);
+				return;
+			}
 			ep->eusb2_isoc_ep_comp = *desc;
 			return;
 		}
-- 
2.53.0

