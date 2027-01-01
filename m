Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798765607;
	b=ZUsJhf/LXgbfzcY9YpdY8eeMhbk/27uawWNFTfs4DhUQYXWwsa712sHyuvnbWn4LT3MD
	 gWxn003+JJ4qnFSTxNixN5pZXGSxQ24xmqNgHH1vde6NAdPUgVQfvm/wEaWZ6qxCzJFZL
	 c2LsdOlfj+O90lk3f5FzNJV+dPEO/C7VNIkFXEVGHduShtJvL4NfGUDbrctHcdiu3LO+P
	 hxwxFz2tf2xxM25+umypuqIaIrC71gRhmI5ht+j56+c/S9n2Az8gP8Fv+XYB14x2bUurj
	 tvTm/OUZTR/7zrh71YYijkex8XHhNUjz9hQCfIAXM+OfVU58Xbnd8HZ6UPXQV7PrY5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798765607;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GjcFxWryNdRsPGkHBcKz6r7d0pSbsG98FhLrzbXha4E=;
	b=FOI7h51YJa/FXGce5BJNdo76rTkQPEpYqEY4B+DBSDP81f6Mrbe++pe/B84DCLL5kpjD
	 HsUTNlYv5aYKSgzjMKsA5/0EwkaOLyC72Avdi18NbAPRnzDh2/CnkxC3+Af5WUXfcUkFn
	 faV6zK2X+lYcSgLW16r053rYXm7OXYPbv9ItOfhyzDp5nXUW/w3gyHkzy3/nI31DDER8W
	 j3Uj/XSKSJi6MH989UG9ilN1HQf5BXYF0FlXE2MldzBupFdoQZuaXHT3WTPiy45iw/ZV4
	 BX/oeDqy7M70RG63amqAcKWQauK0l5bmoQ+fc1alL0/UDHknGnEe0OmZSix5c+h8xYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wu1IuVg5;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DB2E606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 01:06:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DB2E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wu1IuVg5
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-954564905e3so1017115185a.3
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 17:06:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798765605; x=1799370405; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GjcFxWryNdRsPGkHBcKz6r7d0pSbsG98FhLrzbXha4E=;
        b=Wu1IuVg5o+yBVQbxXbRZdDv0I+eoHwi+1T8cS0YsXEQDnY2YpufZvuGHnIOLEQ07hB
         K8FzwhWLXN+x1TgN7v9Meu9JzIFZzYkOC/S1zul345FatcYci4x94Kjp5I8SA2ssTxNl
         bYzsMRiaMPFkMKHfJb88yDljG2eSyAnZvkbKQpfYu1HqKcpFDH2TSjQPO03c35O87vgv
         K3fAUa1d+/Nh8bZoeM3gsTlkNZUaQke0KNLuOVg0NaTA+UTj7rv7QSW75rospIS2XBim
         gcUQwjPPZsBAbI/ccv63PfT8IG6Iyf/YSkF4xWRVuASKbLDaLMjzUfaBqAMBAwv374aJ
         jkKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798765605; x=1799370405;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GjcFxWryNdRsPGkHBcKz6r7d0pSbsG98FhLrzbXha4E=;
        b=265DultWn2m31w7BqeQJpm3XfkJEC3cdo40h5rBbjL37ZkIrPDeeNoeNNAgrekYdEH
         Y4cVicGIzISb7YOViMv4yqL6CzdILOCYyGJopYUnM9FuKVf3wnMunfDZcWZMP8xdmjfy
         tZZTG5z8BUlesehMjOHOnCFBAEcwAZ+2Lq3c41Gn3sIzwwUwOVhXTe0uwK96ng2zg3JL
         7SxXjDFhX/PZ3mjYE/a9vzaU5rfm1SFI49nhsgCrGx+eoW9bk5v5FDSRQt6xeEAs9Koq
         tZauVGwbRm2V7cAOy3+7SVg1ZRyJBxqk1KFq+2HohxSvQRRZArxPUzmI1EYPz4XywXZO
         hLIw==
X-Forwarded-Encrypted: i=1; AL+hErHOiZiOSWlPzAtZAdRYYl8JRPzw6l1jFRNd1gAfANJgeO4WiZwbwmQkO0zT9+GnC7o4+Gv0W8I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtqENhDJxd/TmIV9zLMsFbWG+Y2vRpmvnIeUVZckd+xbCqMin3
	uvwhAnIzi97/STdPORG+zwnXX80WJ8nxTmwXkwHa2WRe2JUAw51pYiF2
X-Gm-Gg: AZFdTZd+sF6nhvhdRwgFB3sgf1DTvzB15fqvmuU7qmG8McniNSi2joexWnVyeuEQPM8
	xngEHuF+Tux+/QD/Mx+gmaHXhGDZ7vSap62aJjPnV0zLF9PjCmOZZnS4x/pjpRWshM/pu3qB1pS
	FBWLF3fvDE0x+gbPFDuMN79NWidcNtb9h7626M5P8T3G3ULN7TThKsWydrxilfeVGUuj7Wn70J+
	BkGaKbU/Ld3HpuJKsSLmXAoP2CTXLfD57LB0DPg+l+So3dmamX0t+0SuufE88LpQrP6ZdOJtKsx
	ZnXUOz4tiHTx4i3I76vvMzZXfaRBYboAQsw7Qit6aBGiLWUbi1A/nAmnq0CcLCX5GzZwZZBIjhk
	VsKZme8b5aqdLh4qlz9N9bJCRKachg14T7NylGCaWSySCzP8Qy+mm0fA1szHsWWEOrd9wuCI4yM
	99eLecz+qkTaY/d2j51cKttW87PXR+5H1H9uueMDaqunN0YEEZ5wqwdlXbjJAUA8artZNwxN1Jq
	2bkjX7d9zeGLpa8q+rhfuWE1puyX+xD++Z9lJFtJZR8278Q7MVBBQI69d4gO4m4PVyuHl19NLZw
	+Nwp0XltrpootB4Uc4xhwXNAbQSHEtqEb1s6c8k3l1xuegOsylS3uV6spfCGuXoV0k7h3eADPqd
	/WHwcih1/BIegPDiJpdcQlW7MO3ABuJJhZ0PNlCyUSw==
X-Received: by 2002:a05:620a:7107:b0:94b:b2b5:4078 with SMTP id af79cd13be357-95628aacfc4mr5977236985a.4.1798765605627;
        Thu, 31 Dec 2026 17:06:45 -0800 (PST)
Received: from 14900k.tailf8403.ts.net (modemcable085.159-22-96.mc.videotron.ca. [96.22.159.85])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-953725c0feasm2738744385a.38.2026.12.31.17.06.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 17:06:45 -0800 (PST)
From: floydiansound <djfloydiansound@gmail.com>
To: devnull+codemunkie.gmail.com@kernel.org
Cc: bentiss@kernel.org,
	codemunkie@gmail.com,
	erikhakan@gmail.com,
	jikos@kernel.org,
	linux-input@vger.kernel.org,
	martin.oberleiter@netixx.it,
	stable@vger.kernel.org,
	floydiansound <djfloydiansound@gmail.com>
Subject: Re: [PATCH v3] HID: steelseries: Fix Arctis 7 (2018) receiver lockup on status poll
Date: Thu, 31 Dec 2026 20:05:40 -0500
Message-ID: <20270101010540.510617-1-djfloydiansound@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229-arctis7-2018-status-fix-v3-1-2b56937c7fb5@gmail.com>
References: <20261229-arctis7-2018-status-fix-v3-1-2b56937c7fb5@gmail.com>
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

On Tue, Dec 29, 2026 at 09:04:54AM -0600, Ben Zweber wrote:
> Requesting the battery level while the headset is not linked to the
> receiver breaks the receiver until it is replugged. Right after
> plug-in, the hub disables the port:
>
>   usb usb1-port9: disabled by hub (EMI?), re-enabling...
>
> With the headset switched off, the interrupt endpoint starts failing
> at the polling rate:
>
>   usb 1-9: input irq status -75 received

Tested this patch on Linux 7.4.0-6-cachyos (x86_64, Intel 700 Series xHCI
[8086:7a60], root port 1-1) with a SteelSeries Arctis 7 (2018) wireless
receiver (USB ID 1038:12ad, bcdDevice 1.19).

Before the patch, the kernel journal was flooded at ~1000/sec with
"usb 1-1: input irq status -75 received", the receiver wedged/dropped off
the bus until replugged, and power_supply stayed stuck at 100% / Unknown.

With this patch applied:
- Receiver plug-in and headset power-off / power-on cycles produce zero
  "input irq status -75 received" errors and no USB disconnects.
- Audio (Game/Chat/mic) stays stable across power cycles.
- power_supply now reports live battery telemetry (e.g. 27% / Discharging).

Tested-by: floydiansound <djfloydiansound@gmail.com>
