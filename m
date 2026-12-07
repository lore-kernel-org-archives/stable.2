Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796679802;
	b=q8jzXfApxHYB+O53yfP1AHlqpu21gsDXa6DeAdJ7g5Wfw0W1NU7nn8L+SnPphMUzPnJm
	 5oldUkyeeb9qX2/4D78+LCxTuFgKE8x6yt8dTJN64ErADDqKj9yrmFU9zQufI6i19eWrJ
	 qNBs8Ru6CktrRkwM0g4fmvvHGv2lWXJHqW/EtrxcUbKpEIxuQljuhUZ7vGNn9vLuxIcFW
	 +d9eEx0A4ERoAGTsj4iZaWr/6KgJl9NmagPVaGg/pLBo1I9tT//cat1VCyzNNYST8VOMq
	 OhBaDRmsgRJZ8/92O441o0P03pCvsjrFAGcCWPvKdJVCtyxQcSOS6Gvx6esU+vje+3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=d3zI4nYwslf44pPY3zPjjoBBYEefFwKBWjITCxLeQ3A=;
	b=oG7o5Sv7H5DOE1ml/GzaeVeMl8CMEReJfNvFaIp3RP5oNJHAnel1S/eo8RQ1f0neDbVc
	 fkM6kp4xrZ8FI5h4AVuaafmW9pBHbc7SWQJIFNrzwS9Y2G40Aj9o4XSW+arRhGLrqZwl4
	 cSTbWSwveZxeYawdgBCMLlHX6r0M823Xs10j5PDtIXKconAyjPeaelO7LYI9B3kXf0C+f
	 Dr+FIx7ju+zyjLDYNcM8sj3vgqm5hLhNr7lVYDBu+8JPxP+vcYqnNbPC/nDLe29BBTNSC
	 dUvJWd9RSAjiw9pHaAZEVV/F+2jERA8n+hS7+TEH0w7O5DKldcOSIsPCEcN4NGnK/+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UARyRJvK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48992606A31C
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 21:43:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48992606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UARyRJvK
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-71aea92f666so2166330eaf.2
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 13:43:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796679801; cv=none;
        d=google.com; s=arc-20260327;
        b=ovRSeSMvLcixmWKM7VuygK8k4pLjZb26bLQGB/l8USEQEWZeXxosL0XwiH2mW04hoZ
         TlpWpgv0eklFjPNWADP2YUUe59Q0qkgJOp2mhF6BovYwsuOPk31CqGCI1r7xKRMOdyKF
         YLTPSGAx+1HSPvlFQCGSEU2aR7RKpgBhEaGOIkN5iBxI4iMOJum+L46bkkvtqXwlu0G5
         AzennlcPIBcOE0BHE5B6rpjEaP4fEv+lXSOTaO10jn/I4HdyXi8jQ6OjuLN4oyHLFKuS
         588PvYHLi6wnVVClwyQtTCIlc7PcG/NYXfmracvZa0xRRu7H2u+nhnYYu2Phj0qHj0MN
         tooQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=d3zI4nYwslf44pPY3zPjjoBBYEefFwKBWjITCxLeQ3A=;
        fh=XVjzf7HeDZRcIfHHBjQDDPcxMvAzkYXR/9D15oK9o2w=;
        b=M7kfFbO8qRHrQGaPNeYe4rhVoD18hoxQ7EvD1viscBEHXQq2k+at17nhtJ9h18qBOl
         E679j7p97fU1TmOZIs9ZZhnXoaCi9noz5QeCUiFD3ihdmC0VHB5t8gKKusHGAB8OJ0iw
         DTIwob+hQlkaU7SlvevEg0DZigAN75LEGndPlRm6MiUQVYDAYvps9zGCEhpnq1Jtou2G
         x+IeyFrfAADH/km/sKB66Vfu9fz2Wv5kJVq+GtBKcjFNRLbhrWDwiMMIYRRtLqNoXNnw
         +Z6NYS4byKCrRSwvoWGEQXN3QwuENR7xL1Cxa9YX2fdnF0cgKElVvZAt7J3WBPKodvw6
         bPgA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796679801; x=1797284601; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d3zI4nYwslf44pPY3zPjjoBBYEefFwKBWjITCxLeQ3A=;
        b=UARyRJvKKBn/0+YKNm4GgPAhBM8ZaKZclvXKWRUl4Y5zMmevJEDaoTfl9dp6+So80x
         ysjQZWVzLM0MaaZ2QsrfGv1YS2NYczfsWJZ3r6otLBXT3iLNZhG9/0c8YvOzEBeAVuUt
         ESE+4aqm3zmClxJ3Revq+0dimbzmZ9ARZlY9kUlVOnoBNTc++yVFAHmU7NXZlGoEwuPk
         wY7920LUrF14NCizdXgig0SBn8J7DINl1Xe1zLJXc5vISufyN5x2b+hSUu9ErRHMoha9
         xBc+liovLjb/fISjbVV0F/FeNh33ImwFU8tQ6AYjiKTa5TF1AeaamyCNJhgijSUJAeps
         J7Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679801; x=1797284601;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=d3zI4nYwslf44pPY3zPjjoBBYEefFwKBWjITCxLeQ3A=;
        b=uNGzdI0pWcZQhuXrWN1extigTWGY6G3CVEp50hNyzkkABC0Jr0CQDRVnw1sgkwtDWc
         o8N2sjaAJkTubCSnKNdGJCN0RTegTuwNHQ5230jsFDrEoqjg7CiMpkb+69tjM/D5k1aF
         cRXRxab6WaB8bkbjjQ9GXyUTlhOzcrCGFJWVgvLzoM1OMwbfN2a9NQdSCRoVcwQTLT6m
         LjRZoa1+rBmNBHEeyeaEkkKMc3OemglOdr+ylpIWE+W2P+90G2m2fnl390IfYhJ4LoxS
         E/s3j5fDZ9cvHUrmpYfblmlDJdr+LZgo/WsMg/QhhD7OTmJp3MRnpDNPeAW4C6dyvvU4
         9SFg==
X-Forwarded-Encrypted: i=1; AL+hErGma6Cd2SCjZyurxgDKIv+8G8D2Efw2avWk8KxxJwhL99jxBv5JMhS5yiCPEk+dk6IxDOuUIYA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/6LJm/7ruLLYTVIFlDxylYA2/8sI5zEpDqRULhHHUA3fQZqAs+
	a7OGUrBIrUOoAqFpz/fUJNB+YrNCfH8KakgoMEhpbZqOGLLywbD50fTiogiKPAuW0UJ0KjrFCeE
	iFGvPWEmCg0RL5n23PcQCbTvAAfcp2A8U+ktrunfN
X-Gm-Gg: AZFdTZdl/mL7OeiGvKbxEQx5i8PuQ8Ls7LZsUaHWpPddT/MwJfFGhmruucAXSg/tiSh
	S8tP7jggiHjYM2gWsPCBO11ME9Weo6VSTc28mcHMzEEHGE7awlUamTmJkZDTWOx2fFCQN60Zqk9
	CjmK2Yl9PcrrZbLBKhC0n+91+SgV4fUOfGsO4F5n/qVVnQmoVfDy/mU0PgT1gXq7SEb/PFnq0Ft
	PU+IF7hm0C1gDv0iUCQoNcZA8lmfOcumiWvtsA/w4eePBA7M+AZxcEdjQ/P/7FOyXhgRffCvWgj
	NiXWYdNi8nJ0k90DpBHRB1xSISeP/NqGXXhADwv01MAHV7tk9zIMNBbiAtfVKavfFo144fnpibn
	KHzjdIxlKNUjDaZHkUPZ+Zy4g4BfHFw5W8IRuBcTyWXb9edwsm78P9tI4hTJWebochQ3z/oKOAu
	mvnHWGAg==
X-Received: by 2002:a05:6820:1504:b0:71b:77ba:bdfa with SMTP id
 006d021491bc7-71bf20aa492mr9002344eaf.76.1796679800770; Mon, 07 Dec 2026
 13:43:20 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205145247.1712139-1-0xbeac@gmail.com>
In-Reply-To: <20261205145247.1712139-1-0xbeac@gmail.com>
From: Jacob Moroni <jmoroni@google.com>
Date: Mon, 7 Dec 2026 16:43:08 -0500
X-Gm-Features: Aa3M54qdMLxrW5CvQ3-NxQ-G0xB5umowRLYsUV3QatEWSDyPpQwo_44U-DX-ceE
Message-ID: <CAHYDg1T3YvhziRsx+O4R3ssrocU6XamhZoYgJ7TP+m2P3HYvTw@mail.gmail.com>
Subject: Re: [PATCH] RDMA/irdma: clear push_wqe_mmap_entry on error in irdma_setup_push_mmap_entries()
To: Yuansheng Yang <0xbeac@gmail.com>
Cc: Tatyana Nikolova <tatyana.e.nikolova@intel.com>, linux-rdma@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

The fix itself looks correct to me, but all of this push page code
is unreachable today from what I can tell (which is a separate issue...).

iwdev->push_mode is never set to true anywhere, so push_idx is
never allocated and irdma_setup_push_mmap_entries() is never called.

Given that, I don't think this needs Cc: stable. It should probably go to
rdma-next, provided push mode gets plumbed in rather than just removed.

Thanks,
Jake
