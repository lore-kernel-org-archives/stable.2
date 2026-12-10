Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901480;
	b=HHLnLwDnCH8oy0BOSPdIEGEtQK3XscyFYYbxwHu/jWCAUmaQp0ZW8Tcal6IekyyugbQ3
	 MEHOKHf2fj1H+UaPl2QLdn7swLsr35yVnrr0V1VWu61boYzS7o5plt+UKRoFmMNkdpPJL
	 Zyhm/GlTl3nfYD29IUvbXvElYKeRpi0X0Bu2cWKN5SRCPYPaz7GhSh17ssBcjPYQP3PO+
	 I26RYteWnweIklZQ/12wOC4dn1z38yMJGLp6sEOiPDQ66P+qy75iPV3SUqOdsZDTxIGiG
	 0mCvlMn4fY6diWCXt+0Bm0yLM0hBEgjiw1nDeXklUdlcBYHC0Lwmej2ey8f/R0GKJhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pJBoQcDQp3Y5fcn/SzTTNqkc0q1KEEgASsBLqnmhqEk=;
	b=IIzVnzVW0k26V7JxlcGKRym4CYyWXUX8UN+qQ00LdevwoEnS79pKKpb7jDHQluzoSTes
	 fpOnoiLx/8b4Guy/bgQLz+Z733SL/qynbq9FRxwDl2sdwnni2dIweL6wJBJgsMufJjvAL
	 tg5F74o8B+pEHUkkgMrFqol7ENs4dHFcxZomnathHCpffQehboXnsfTeFAtVn3AvHpM/P
	 q+NjD7C3seGgXwQmi5kyETDMxnezpndeZuz49aUhq8Rdd5KePZErTuYb2p9vRsc/MJOa0
	 NKGSeMih1o1hLwTMaBxQsNauPdpy/lwA18eGtpJYUVj6dwsuCe8lX+m3MK/dIuWDiNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XCjUxKhB;
	arc=none smtp.remote-ip=74.125.225.133
Received: from mail-wm2-f5.google.com (mail-wm2-f5.google.com [74.125.225.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CB73606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 11:17:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CB73606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XCjUxKhB
Received: by mail-wm2-f5.google.com with SMTP id 5b1f17b1804b1-4bc083a5affso7752925e9.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 03:17:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796901478; x=1797506278; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pJBoQcDQp3Y5fcn/SzTTNqkc0q1KEEgASsBLqnmhqEk=;
        b=XCjUxKhBiEIaLlJDEu0G3XgeHSFs2BS78Eg0RDFKQzgtY0zAiJdkvgytNmujI4AC+n
         /ZNv+ye/BpXR9VU1vY2/+3JieqZcNC4R4zTiNTlikZLGZC/vNlKRgot74V/e2Qu8iUbN
         mpFmZ3cqA3twk1RTGhy+obad/mT+BSwyICpjZlMB790vbB1vFH8B4paOfCeMpkIhAF3Q
         6K7swqogoezBuZ/FWAdBYCvVTBFxw0x1BPokplLb7cmPvvaDkaGT8929vjVi5U/fdRmc
         wFosMqWfaH56HKUUGcwIhCgqX7ncbJpg2lL56WXs/Gi9gz/q/VUahqS2Wh4TmUXf/+Vv
         joag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901478; x=1797506278;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pJBoQcDQp3Y5fcn/SzTTNqkc0q1KEEgASsBLqnmhqEk=;
        b=pDdqIbGHMI4ldESSi3NvlMvp8o/gHfYMmolDQ3T85cIE8Escxcu7JHrGEO+luyRGEK
         U8gFzilxJZak+ENqQ95Rg9TPWCT1fXaPq+xOXr3TR/oDoz/19uyV9b1TvA5iU/EzDCAy
         iRFmU7qt+NtAcP2AlhcFJEClktZ8W0AXxJdiwxkZNeTYhhsFiqch7WuYEX4H/+kFEzb7
         V9KUOBEqxof1xWgZWL7gRFleoD/XGJKZxfIP34a6WpZuKXujAt9NJn5NHIltcgvMDL+P
         sqGiSqo/O9qv5KDekeVx6UDuSA8lP+N89KuNkFMTHEdzj6V32ynZn4hbZMtzWIFX9Y0e
         uyaQ==
X-Forwarded-Encrypted: i=1; AL+hErEzL/V0Dx1i2yNHoA7XjWbi7wUw6gN9Q/Yt5+sEeg45vdcFhVCxz5f2b+tzxUtWEBkvOzbbpG0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/piU4Fms+hoerhFxRGD1oTeVjHzKfxnZ0THbmxwygcjHm7e2vn
	iEyUJZKggJAp4iOYUiJLnt0Kr29M1xBle0k7YY1PXOXqEbo3fCn10qqQM/XTUeI1tjoSfN8=
X-Gm-Gg: AZFdTZdQO1a/Uih7ylpU/eJhjzG1QV0FWxlvjWGlEu6Xi3N5OWBKQHHiqkOujUAGJrs
	z4LumjJL5sY5tB978/cZQ/LO8Gw0HJQQLA1wOV06Usw7twl4Vohsn+ZJjw/pVv+C63rli83jilL
	MkDqcGQL62OQpFICXMKWr1H0ttT+xbqOTjbwUdUy/OKMp80DBe2mopb79VkTesvvFBr9Fw33yJt
	zIfJlZKT0YhwEsvSbsf1oHug8mc1HDUlvI1HRWyU2A3AojC5VDpJaF22Ew5gj4sOAy3Xek6PtiE
	e12Rv5OXiXPKAZvZrryM9j/f0bRDS9X3pcbN/2iTPx3bv3dOxMIGb+b54T8l88a0rBRnBJYijzU
	xClgeudFS+8daknmHXFCoVVdcO9IRmkhvhwkL/CI2MP8MMn/9ltG5uslwd+YvOB+rXSt/nC6Cki
	JjIUAp1mGZJe5aMdKikdC1JMiooG2UuSf8Wn9z+ywjeVhEGR+6ZdzNV3hsRrinHQiFNixDvq2T/
	XRuhtktk4vAabvCVyyi6rKWyk5T9C173zkdWFPl12parwjsUOBcKaO+Zp6aYumqm2IJv5J5e2XP
	+kaA0RvxUmEd8H/Ui53QXx+8FpqdDybgwDtL2vBNJc20I8ZgaFSyZfvXHTXrd05Tint0ZMbpcnR
	0R5bYwKokHkrk+VzfxHvwlwZXHlw=
X-Received: by 2002:a05:600c:8b2f:b0:4bb:68b9:f610 with SMTP id 5b1f17b1804b1-4bc0ed14c6emr108887455e9.9.1796901478345;
        Thu, 10 Dec 2026 03:17:58 -0800 (PST)
Received: from llm-01.drunkbatya.int (ec2-52-57-49-181.eu-central-1.compute.amazonaws.com. [52.57.49.181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a02e30csm60456875e9.13.2026.12.10.03.17.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:17:57 -0800 (PST)
From: Max Andreev <drunkbatya.js@gmail.com>
To: Badhri Jagan Sridharan <badhri@google.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Max Andreev <drunkbatya.js@gmail.com>,
	stable@vger.kernel.org,
	linux-usb@vger.kernel.org
Subject: [PATCH] usb: typec: tcpm: clear vbus_charge after FRS
Date: Thu, 10 Dec 2026 11:17:40 +0000
Message-ID: <20261210111741.79633-1-drunkbatya.js@gmail.com>
X-Mailer: git-send-email 2.47.3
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

On FRS TCPC stops sinking and starts sourcing VBUS by itself.
TCPM finds out about it through the TCPM_SOURCING_VBUS event
and sets vbus_source, but nobody sets vbus_charge back to false
and calls power_supply_changed().

This is another part of the same problem as commit 863c74a0a63c
("usb: typec: tcpm: fix missed frs_sourcing_vbus() call during FRS").
On FRS TCPC switches the power role on its own, and TCPM needs to
update its state to match. That commit lets the TCPC driver know about it,
while this one fixes TCPM's own sink flag.

The port's power supply still reports being online with the old
voltage and current, even though the port is now sourcing power.
On Pixel 11 Pro XL the charging session is not closed and the
battery defender state is not reset, this makes charging throttle
after the next attach.

Clear vbus_charge together with setting vbus_source.

Fixes: 8dc4bd073663 ("usb: typec: tcpm: Add support for Sink Fast Role SWAP(FRS)")
Cc: stable@vger.kernel.org
Signed-off-by: Max Andreev <drunkbatya.js@gmail.com>

---
I'm also not test theese changes on mainline, but tested on Pixel 11 Pro XL vendor
kernel 6.1 with the same vbus_source and charge handling flow as in mainline.
---
 drivers/usb/typec/tcpm/tcpm.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/usb/typec/tcpm/tcpm.c b/drivers/usb/typec/tcpm/tcpm.c
index b95946d42162..c966138dedfa 100644
--- a/drivers/usb/typec/tcpm/tcpm.c
+++ b/drivers/usb/typec/tcpm/tcpm.c
@@ -7194,6 +7194,10 @@ static void tcpm_pd_event_handler(struct kthread_work *work)
 			    port->state == FR_SWAP_SNK_SRC_SOURCE_VBUS_APPLIED) {
 				tcpm_log(port, "sourcing vbus");
 				port->vbus_source = true;
+				if (port->vbus_charge) {
+					port->vbus_charge = false;
+					power_supply_changed(port->psy);
+				}
 				_tcpm_pd_vbus_on(port);
 			} else {
 				tcpm_log(port, "Discarding sourcing vbus! Invalid state %s",
-- 
2.47.3

