Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616578;
	b=wzvWxdQrN/KeCzbGOUGcdhYmz3GN3H2nFantewlY9lv6D3hekThwqL11ZEDVymGwwe4X
	 osM5cUGc3/kjdUBd5dW0jTsIBD7Kig8iAbPzhhJS/asov9snbOm43tg5BBBO0bHRyuJ8g
	 udEeyH2rJeELAB6PfxgbvBhnjDhYQWSU0DqwpCQn9kw2DLvcsI23ft29CUk3Kh5MAGDet
	 V+MVJ8cZ7kZhEYV1HCYih4Y81olEEyNP8ad9JqP6axPT92CC/+Ba8IEHSAl6pcOrFK2u3
	 miz27PdqVPlTaCBwGkw/UTwQ0KoKWIq9wm9XbdPMW+HUNAHCQescL2Z0EMwblLwioBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=CW+kpdxq35/iEjZnk8NAjoHa1qOJZQq4BS0ogpNc0jo=;
	b=QJk49BOIGN7jf36D7qEnuCcvJNwDocOmV87sHIr4+Tu78xQL3XR0J+za2lckRvY2gcIy
	 HWmndP88sjDrTTWvKGwt/F+4vYTyvWKVycE2+7/XWpDp2KV7DQSGFE0XC8+rvqRSwpti7
	 q0RfktN0tI5S9LBmmny5yrztOiWj8n1SKQMovo8Z2mN7P7N0dmO4VJZOMSG/pXMKuwMqH
	 L9047B1dBxJzJeY+biCSwwPqX43UmHkAmsZ67SKUj7QZ0T+6uCeEBVgjUueRX4lZpdURU
	 B6ZBscC1Cdrf7ms3Mo9RLsm01A8/9srdfMPtzXymd8XuaoxoUuyS1+OnUjtGZuiCS8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="egya/hID";
	arc=none smtp.remote-ip=209.85.210.197
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 403F1606A32E
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 17:56:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 403F1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=egya/hID
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8f23cefc9deso286073b3a.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 09:56:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797616577; x=1798221377; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CW+kpdxq35/iEjZnk8NAjoHa1qOJZQq4BS0ogpNc0jo=;
        b=egya/hIDo8Oz6urf6li3KL0Gh1z21HOcG/kM64MQIk5m3/dtQASKQzYRhvMmHKxY7R
         DqYjPJsmQC2Q9yJYBg7Ns0KB/NOO/bDRILrDhzYvLB4FpARPDWxtHQdUzCsCgtHsgQu0
         6A47GtvfrB+Un1p469JiwYICfRJRcoJyJwzpF+ocmSfEjB9przR5Wv5HpAmNILxUS30E
         +gQi25pTxOUBIfJMYetGsu6LViMGCfvd1tVIrLHggoK2OWbxUb35v9vSwfMcqyniJAKs
         hEX/w4NHHGf71vWSw6fhCc7M+VXJ1xNeNxMUXYC29G2fOStdiYdoRgJPmzik2DQe7w0H
         /t3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616577; x=1798221377;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CW+kpdxq35/iEjZnk8NAjoHa1qOJZQq4BS0ogpNc0jo=;
        b=KlI9PwzfccvSJcRsGipvjkFi1K6hw/QiZuvK6+3k/UE6LlmI31tjqz1Llm9+Oy3YxG
         soi4Hl6WJBImbaUCn4XcSV8DoWY6jh5T+mFdbaw5+7ZJMTgCNwMmNq6QTzn0P3/qf+qR
         frrJ0FFXbiQENfHxnN0JqH/raN+IinXH1jlPV6zdKB+2s8uwBcv5PEpo4tcHti/Xoj5G
         p/rgjafg24YlwCLNzvfHeEIc2QnnOE4LJtZNmQrLv4JGGIxGFyLPz3r/lfKN5oab9BL+
         qHKlGC6nf0W0Ob/hzRD/RjFqWdJMWFOOs03CvwjqwCYQeIdgOSCUZsyCyKGlXCEWrWdC
         PdUQ==
X-Forwarded-Encrypted: i=1; AL+hErHiioMWppYvFN+Wq23sIAYXqUJfkBFZNRcLT30vhrdDwQJoyegiiIUw6zq8SIbFQ29CBy/TeXY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGoajOVeObdoNa78L7jglXfttjKCqs0BFTxTjm6BhcF0U5r7/4D
	2xFKF65lbaZ1goMoq12kyLSz4Vs4HfD1W7nnPslXxl/l2lbUdeJpyqHQ0C0Vhqm9aYFDv6NcyEh
	PrBeS65/eV+wdaVc8eFZ5juJaOwPZUoCe4w==
X-Received: from pfnu22.prod.google.com ([2002:aa7:8496:0:b0:8e0:9cce:d05d])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:a29:b0:8e1:9416:8b2e with SMTP id d2e1a72fcca58-8f2406fa63bmr479663b3a.5.1797616577376;
 Fri, 18 Dec 2026 09:56:17 -0800 (PST)
Date: Fri, 18 Dec 2026 17:56:16 +0000
In-Reply-To: <20261217195004.1541-1-ilpo.jarvinen@linux.intel.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217195004.1541-1-ilpo.jarvinen@linux.intel.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218175616.1885810-1-rathodpriyank@google.com>
Subject: Re: [PATCH 1/1] PCI: Fix too low head alignment due to remainder leftover
From: Priyank Rathod <rathodpriyank@google.com>
To: "=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hey Ilpo,

On Thu, 17 Dec 2026 21:50:03 +0200, Ilpo J=C3=A4rvinen wrote:
> The remainder cannot be used to fill gaps smaller than its own
> alignment. Therefore, zero the leftover when head_align has reached the
> alignment of the current order.

Looks good to me. Zeroing remainder once head_align reaches align1 stops
leftover >=3D align1 resources from incorrectly pulling head_align down to
1M in later iterations, while keeping valid leftovers when head_align >
align1.

Reviewed-by: Priyank Rathod <rathodpriyank@google.com>

Thanks,
Priyank
