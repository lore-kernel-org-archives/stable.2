Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798440433;
	b=fJoaugZAjcXZNEuxFCrL5COlChrUnaQk7FbYMugah5IWiG66QxHlMm/fe7MG1hROjkMy
	 hDdeFxPdDaJvI0cTjku5+gyOvd/DCJKghR3TTNWx4R69B7SC+MS8xTErtOtYvSxu/niyZ
	 msXzXeXh10PQj3DSVp6kR+90WhDNbkV+ZO+BPLt7VcgTqLNVLXTuvKkyPHfIVjskNGUJn
	 0xDfKFf9vmJxsrAG4v7lmAxKi7cjKbZjDm4kYC5hA2fFzVL+zSYKiqGU68bromYqaQ9d8
	 T/4p4SHiN6IB1/fZ9lVrtrhw0ntbVkzjS2EpMdMAMiLX+fNcXP1NKbC/wNHRtjOYo2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798440433;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:MIME-Version:X-Received:
	 In-Reply-To:References:Message-ID:Date:Subject:From:To:Cc:
	 Content-Type;
	bh=K3p+QdA9zpurtuXJP+BLjG9KDc7x9sIDZ01yS1UcQk0=;
	b=AKvQE1QfW/UUfiUEMMFkcMNUFEOVjoTiJfdREc1PbHAuN1lGk3sMPaYZIKnnlXk5TS8l
	 ug9r7xdjEMXvjLM3mIPrjdWxGurqfuUD/T9hEtezxttdhSc97oRTYTKYAA0RPabJKu8bi
	 F5CqkCBBaC46ff3HEP3iWpbdi7d/8DIRCE/fdzb9aNXynSzdFt58bjnLcstShdqmuCB/p
	 i6rMe3t/qhuFhFwAH3lZWGnXyzSIKMJZyA4IrLON2fXqD6pp7YjWpgRkhX5ugcyGedPSU
	 KGxL7R59Cm19kalVbY4LVIHGoBHnTgquVl/9YTQ+oCCh98j0Z3DoSC0VxWPzHCpeQDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rohithkollalsi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="ohmW/A/0";
	arc=none smtp.remote-ip=209.85.160.69
Received: from mail-oa1-f69.google.com (mail-oa1-f69.google.com [209.85.160.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14DC7606A682
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 06:47:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14DC7606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rohithkollalsi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ohmW/A/0
Received: by mail-oa1-f69.google.com with SMTP id 586e51a60fabf-523dec5216eso1625128fac.3
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 22:47:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798440431; x=1799045231; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:date:message-id:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=K3p+QdA9zpurtuXJP+BLjG9KDc7x9sIDZ01yS1UcQk0=;
        b=ohmW/A/0WoxtExbd+GZhjZ8npe6Q2rPt1YOhIafiCVlnsirpTIBO7hN/AEwKybE/lN
         XL/nylAHEmdfCuOru6XvWEjUAQZDAms9j4S9YlriLI4Rc1ZIO7wGkZ5EMf6qzkQzcu7z
         5gUxEgWnSm4VLbBPqAhjWPYUaL13tIA4Q3Kuqyau8jE0tkRc6JB3bvP8e80KNyWw/fht
         pT0Y/WJanrcPptDHja6Vq+vrsorMG6FsgAB09yjOTgWJcsWMcpqWXVPJxkDoy7r0r09+
         rXBJ5BCO9AoH11kGcioULWHV+UzSo9c8j18LoqEuW9f9ahiQYM/ol65OcGqrxEjAc7c8
         VDSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798440431; x=1799045231;
        h=content-type:cc:to:from:subject:date:message-id:references
         :in-reply-to:mime-version:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K3p+QdA9zpurtuXJP+BLjG9KDc7x9sIDZ01yS1UcQk0=;
        b=tn4Bm9zvdMBJa1HNsI/gnWT4Z8DTxR437BMWFKy8xkGmuLaULafwNnBJW4/eV1igvZ
         5swKMoQOGx9uU+KVla8RJ+mv54kAn/j+eI9GDdVC+ImXCbh8ahOOoVz42BKAY00S0eSk
         StYEgkpMSuSzEe7dKKB5+kWITxZM/sjNly/4DFQRS4lri57R3ciCmc9d5U34b1wdIJbG
         je3X2Yp+O9fWJTWECNIJpHCzCKxUIzDyD8pneSfMSehqaKqeUDqfgeLXkjmaF87I+rLH
         xRjUq/fZK8f0gTgWWRimjak4PHTgYtoxBzmcu7Td1lA09j+bvcxvo7HYl+XidbMgJq6A
         U/Jw==
X-Forwarded-Encrypted: i=1; AL+hErEKnFTQ0b6cUAx2jlDT0pt8P+lo0Ok1R+SKe/nOuKL22WL6R6tQIjXWo+jE6RXuC8roU9S0PRk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/KjeaKdz3bGBehh5eUWXc4z3OYEgBqACmb6lLDUYdOPRh/fl5
	2exzJnouc/DK9SC3jXcaAkaKNtlQRUb9Kf1YiF7nafUHMK+vvXLuhiWsmFNLLFp+O3qxt4HKRa/
	QCF2P1n+lj9K/bponOEBzSeDFGdQ7K6lxskyebw==
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: from jabhf4.prod.google.com ([2002:a05:6638:6d84:b0:626:8402:99b6])
 (user=rohithkollalsi job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:1388:b0:581:b833:6c7f with SMTP id 5614622812f47-589a3972e49mr17191319b6e.55.1798440431464;
 Sun, 27 Dec 2026 22:47:11 -0800 (PST)
In-Reply-To: <20261225-u_ether-stale-suspend-v2-1-4704321614a5@gmail.com>
References: <20261225-u_ether-stale-suspend-v2-1-4704321614a5@gmail.com>
Message-ID: <18f5580b394de5f1.3137322e31392e36362e3634.fb605.0000sendgmr@google.com>
Date: Mon, 28 Dec 2026 06:47:11 +0000
Subject: Re: [PATCH v2] usb: gadget: u_ether: Clear stale is_suspend flag on connect
From: Rohith Kollalsi <rohithkollalsi@google.com>
To: Malcolm Macdonald <malcmacd@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Neill Kapron <nkapron@google.com>, 
	linux-usb@vger.kernel.org, Elson Roy Serrao <quic_eserrao@quicinc.com>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes

I reproduced this in QEMU with dummy_hcd (high-speed) on usb-next
(190437dbf86e), using an ECM configfs gadget and cdc_ether on the host,
with KASAN enabled.

I followed the sequence from the commit message: unbind cdc_ether (data
interface back to alt 0), let the device runtime-suspend, toggle the
port's "disable" attribute, and let cdc_ether bind again. To check for
traffic, I pinged out of the gadget interface and compared the gadget
tx_packets and host rx_packets counters before and after that sequence.

Without the patch, traffic flowed before the sequence, but in all 3
runs the gadget sent nothing afterwards (0 packets).
With the patch, traffic still flowed after the sequence in all 3 runs.
There were no KASAN reports or warnings.

I only tested high-speed, so this doesn't cover the USB 3
function-suspend case raised in the Sashiko review.

Tested-by: Rohith Kollalsi <rohithkollalsi@google.com>
