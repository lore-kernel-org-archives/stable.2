Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796265207;
	b=MLaI3EEuQjGVwVPLvgy8og5+vhzQjr4veI5i+3vTubISDmJAanU3hgclTxJNAhxQVn4y
	 JDAyetragXmEn7V5wQZ0mv6Q71fbE2TIIWtOkciChES/TONFv+f5FM9XqPGwamDxFKb2x
	 7Qogm4pnVKImGyrmx52RFU9l1xqVtCmNcE6qBy0vBVuIEKBP8DrRsBR+tGwlua04hMhFF
	 IIqcxtRRRE4XXLr5XdzO5mek4FDnHMS9wQTkOgOdGwZLDSURv0tVxAbMXnC+2HNOwhZtv
	 vPKKMOQ5JO3OsysDywhOuhzRGCRdl/XaVaTCxxTJ23vYJQtfr+cUf1DxxBClymmOkdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=1+2wvaxOs9q58zv+Ye8ZiqStjNwYAUCDrtyMrQDBPgo=;
	b=LPgvWsk7vQtj79qDIagoPW4U3COZjyIkfQk7kiTEFExvCq+i9XS9nE7aVxT+a13HNQZv
	 C5KlXLnhgCnDKjQwSpX241rU19SGVhlf3855eXQdQx7Ni/VE2gHk8GzS6yjgJUaxpLVmr
	 KsrKUHTSVCRsUigeWD4h4dyrF/OfZQPzZ7yNK6gb7jnxymQpLVAM2+kO+zJWB444YdOCq
	 b91hkYunvlH4m5ywnDL4btWn7Y6NA+49LVpp73ALq4aq7cK+FmqH+VPvVhoXo0fzYLkYu
	 W3yW4Rjw21cSCs1jdpI4Agr9N/lUFB9+fc35gOjucRpGjykLjZtbGtsGbNlr1YnhpJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=modal.com;
	spf=pass smtp.mailfrom=modal.com;
	dkim=pass header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=P2Uz02+b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03972606A33A
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 02:33:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03972606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=modal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=modal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=P2Uz02+b
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-385c497bf94so3753695eec.1
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 18:33:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796265206; cv=none;
        d=google.com; s=arc-20260327;
        b=bunLcpW77tXXyIrp2uwwX/LnIsLyLO1Mjkf/9MmAgMs5NpxN0zfUgo/t2HcvS386uj
         D5UtbtHBjxMX/M2qMEFdroMBgZAyJMqTWDv5mUkLYrvFROMS1AF1V5G3tQExQoOp2pkF
         2UwZL+kHNad7gf1FxozM3Htz9YnoxEiI/HLAhoFhs74+isGdHZhWINnq4zR61pc502ah
         X1iJIaqicTYuz3fMiafvgYaaLGYjAK3C6M8izF7w8zTbPQRIdcchZNdiuxDCzLxTu/sz
         GTsru3Hi1dGxj39DuK65QSWHg+2WpP5tYZlySkD3nkwKp9fasz6dJeELOklJgakXPv66
         +1tA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=1+2wvaxOs9q58zv+Ye8ZiqStjNwYAUCDrtyMrQDBPgo=;
        fh=vk1u/s4R1w4wBVoIoFEoOU2qRgY4NAukIHtdJ4SoqxM=;
        b=bjPZqzsM8rAE46mC3qg/PtU7Wxh5heuW+bXA8R1LwF07s+LxLmwjH0LpQviB2CosNg
         Su5BXFuakxbyeTd1CTzfK+9P85RiE4UlJmnsEj37c5wMiCm/H8l37EUDBIrByOH3ApEU
         aRmGzoBl191iMVGtsT8dTBNshOsf+5iUBylIZEIXtkVE+W2B7sQVZ+Kwx+gax8kAKBoj
         bk7QiiTd7TEBs/2riJQsQAqXEpa2X8pAm0V4Msy0roAhzXhCGEp2Ue/INfc19UMyhwPo
         Rf2xl4ZIsxMmDUvBHl60Gy5Cd5+qObv3wn+XWaOvzKTwKPNOP7nrvbS0Gwz39cKJzE9X
         UxkA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=modal.com; s=google; t=1796265206; x=1796870006; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1+2wvaxOs9q58zv+Ye8ZiqStjNwYAUCDrtyMrQDBPgo=;
        b=P2Uz02+bySm3llR7loIJb33GK6HKxBtdwsdsHUhiZb/sMJKo70jIT7QJMeVlOZex3w
         D64hYSwjgq6PkRBymoqj5QPmIuky2b/AmNt40X6EY096i/351A5pOFHq7AN2ALx8bYoM
         9zCgPhGe01WWhoe+9OWGhnOlV60qut5OCJ6thW7F6ty0QBjicCi/bfHMgsz+0zVMF9GA
         fzWWsbOE8KWZK7HlaMrTnS9Op0ZBJ12jNlzcl2uShpSwph2st+JDsLnYOQrQgqRWMsTs
         HnqBgoU0C85tLCYouNXBF7S1V8fsr0rHPXUwiBjqcUYMrZPnVs+ym4vBSWIjtC0FjH4j
         kt6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796265206; x=1796870006;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1+2wvaxOs9q58zv+Ye8ZiqStjNwYAUCDrtyMrQDBPgo=;
        b=Nw5AJvTw8g0zDZA9ZEl99Oz9bEfmxJgyRdCSXRApGFtqivhKep7Ob2KbpcDtHWCB0V
         LZMrt7IgcoDSyhpdt2cpMXWWA7DjrnkhO7YLYWrE2DZe3y2U2B1j0qVpk95zDUHOspCx
         hEPyLzWd4Osfs1x/7CvIoCyvFOqfIZ660yjAFhg53KuzaxzGoAFeMS2rcc+rXfRgOg48
         6m6z/kJTLNfe8MAGeD4MIrnUfCBww9Nvo3/Tc0SfiAakUcn4C9ICJRAiKatGamkZAd9D
         UVYNAl6uSxuLecn4Tgdp9OMWKGgsQCgao311Z35zLDeJhA1++PyWrpbWIKaiCXUkwn/p
         TRLA==
X-Forwarded-Encrypted: i=1; AL+hErF38bek3TNSwq33GVGdPJPRrQLSm+ePg/eii8vjcNKPHYx4bElAT08TFcnUonTfdRlrrNy76hU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8kPTiL5oYKjkm513+Km8pVEBkwOF9Q1f9IN3pDsbmMbAWK4cHr
	qZ9Hzeb6NTnIjIf/JRe1VlGxMXdWzfQWRB+PegaDXG4oESOH6HsW4nfnQe1pbqB5/dXnYa6ga8o
	MrEFtaAbQgDi4kH/m1gW+kt9Ihci2HmF+Fh+338nezQ==
X-Gm-Gg: AZFdTZcntBk0mxnFjxy/zBZ5yS9OCCzcdFURl3h2rygcsNyixke2vgXXskIPGHi3Chc
	dVoBLwHtt0TiE0Q7wyeaipvFk5C/C4KvYU6LF96SjU/bLVkrI+e8pssC50KGDe4MOi6xa6nkRjd
	HFEsZCh3LT6+X1xQznviikTqmSlDOYrYLffmHQ6M5tFVo0dxgU/vi6SlOrYqIJeHM7BHsyz7Pqh
	DMgPkKJAOzoUH41SR1Ke6f930sOb3VoamvsW8AGQNzQ8dYpWXBZnIn86k08ECMOV+CUSkBzPRHn
	x8KIkiQlR/gBFXKRSgFn+Ea9Bd8y9W6r0qTcZk71scVdX4m0/3dpDXWCRDrCX3TAui2LhnZHt7k
	91yUTonj47jp1LcCYAmYN76T0I2ILYOhvkVkaxA==
X-Received: by 2002:a05:7301:4308:b0:385:496e:80d0 with SMTP id
 5a478bee46e88-3856f55636amr46596163eec.29.1796265206036; Wed, 02 Dec 2026
 18:33:26 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201174324.5991-1-amit@modal.com> <20261201174324.5991-2-amit@modal.com>
 <axC4nR6158JWFbQ6@nvdebian.thelocal>
In-Reply-To: <axC4nR6158JWFbQ6@nvdebian.thelocal>
From: Amit Prasad <amit@modal.com>
Date: Wed, 2 Dec 2026 21:33:15 -0500
X-Gm-Features: Aa3M54p0anu8HvzYm1vDnLSHkvkUB0e81BbwE1ClI0lIdk5Z8_CBIF9dvwPBkc8
Message-ID: <CAOZ=hg7G4367_TH8anNZfWOV2=xdNQpEh4FnEN1OacsxZx52Ww@mail.gmail.com>
Subject: Re: [PATCH 1/2] fsdax: check the mapped length for all
 dax_iomap_direct_access() callers
To: Alistair Popple <apopple@nvidia.com>
Cc: brauner@kernel.org, viro@zeniv.linux.org.uk, jack@suse.cz, 
	willy@infradead.org, djwong@kernel.org, alison.schofield@intel.com, 
	nvdimm@lists.linux.dev, linux-fsdevel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> This does have a user visible side-effect - specifically a PMD sized
> copy-on-write fault could now cause an application to crash with SIGBUS rather
> than silently corrupting data.

Thanks for the prompt review! I've updated the message and submitted a v2:

https://lore.kernel.org/nvdimm/20261203022139.1022927-1-amit@modal.com/

> Just a nit for future - I don't think this is required as responsibility for the
> patch lies with the author regardless of the tools used to generate it.

Makes sense; I wasn't sure what the disclosure policies/standards are (this is
the first patch I've submitted upstream). Updated!

Amit
