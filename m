Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796535155;
	b=mUb1e1lLYPbO7nUiEinw7mFvqxW3qyu4818baZOoP+N48fGHnNxUdUucHsroVtGOip05
	 VGXm6Y6jUlMr9dvKj4gxsQoIoCAsGtcyy2D+B4o5pZWNHpUynQCY+AMJouYhxx14NSA71
	 8/sktuzWhT6B+2g/ZjUMcyAbcBdZ+oVPKkjTycSQNg0Tl3l1agXnzmwWNSm9uL6BLCZTu
	 qwcvhf5g5bZBicV0G9qMbeXSjdMK6Vv2y5Jgl0lihsTHQy5IckDCyHsRTF+uLqRLxK3w+
	 mrzKZkXoI3FmXKVYtveDavRe420G0hfMq3EyGHo974b5QSN6tzcjRg1lX2SalKYLu5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796535155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=l50nNNcQUIDEwBnbIYtOULdZbbYsfYrc+vrKlLpWWIk=;
	b=LvHEwNmrZYR3x/9HTm/drmgPc6X2mLLOzO6NF1q3FGI0xU5li8Rsb6iw8vprqTOdfH0Z
	 9fFvRHXqBSPvRpufJ0yTRiSkiTx/ICMurU1UXpS5Brf2bSVGTM0+GkWG6B7Dj5WdnFJPd
	 w6+/yn4lDZ8/AUFSxBlKTRnuSDIZnhxT79j6Oos+HAPjjeyouJxDXIeHEGVC5x01iiMjN
	 A5qGH2dlHJsVRZ5zlrjePKrAUvgilNX4YnHA9H8qHqNgGsaqD4Kg7AN4+81Qy8wIYrsVz
	 hnos0JOHSxXZkcKYxDR8FWP/KhLGdrsEzA/b7vBh2D68IIzkyXxxdu8RByuOW4naJZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i3yQ8y2e;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 125E3606A32F
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 05:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 125E3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i3yQ8y2e
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f04e3bf46dso20943005ad.2
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 21:32:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796535154; x=1797139954; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l50nNNcQUIDEwBnbIYtOULdZbbYsfYrc+vrKlLpWWIk=;
        b=i3yQ8y2eBue8u7tnBZQXfttmWVHN4xNUgX765GiKnQzdK2PCivsayIwBAB+t5sAa6C
         G27MbG6wqNwltWYzv2HGwhx01qkFLUoj5AaS7VFnaTBJ4RXEoUKYqusJNH5MzPFf+6eH
         0qG9n4/qrWYROg8Jz16qgBQBt8Ecu4EKT6FMrGi9GF7JchCbQWzGxl/Qq2+ktKWXHpot
         X151wkd+UnixdGrQzNb22GzF4lXG5nmfKICLBlYiAEzJhnitbR9TIZO/9gP+qaDarcRF
         Rz9y5GXBzmpfYJRGubckKVBugyn29lo0aemI62XU/26FKFBehDr4yf7aG0FIDLn302v9
         9cSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796535154; x=1797139954;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l50nNNcQUIDEwBnbIYtOULdZbbYsfYrc+vrKlLpWWIk=;
        b=L4Otb2QP/+0yaRXKScDdcQBMiW5xhArUsFUHE8g6L+tMJTChrRjp7Ip6MlJ2K0F1+y
         aB4M4C+Uo5b/t2ayaA+nqbqhSW6mYb87DGugSmdhMTXkCPrjuokZ8fZuRMChoz/6KWvr
         0+l9RW1L31p17qAavKfWwYrSAlhurrEsU18NDMHK59pYR1aqEMhR8XkignTcnlLmyElU
         eO516S9+WWXgfp8Zs4cJXTshutKWmhu4Ra1sQnBd545nPprYFbJE0Z3Dk/WF7YOT4PsU
         C202OzeCZieOHl2xc6895qA/WtA/eSnUSJHYxPDScX0+8H886iby4is35ZjDSpuDfR2o
         NosA==
X-Forwarded-Encrypted: i=1; AL+hErGCxhjvKWCdYtpoaF66h0KQWsYTMqUu9KKPCyX3lAeNGiBzffC3vFFWnHnZynX5pa7i/3b5fpE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUwyWWhyxtYyhT6vAQIYTEmWhHBS+YelnoNthNYyZfW4c/U1/h
	6SLbn27rGxHnzC0i+2EeaAiQhdCRxrd7XXbBK4C/OHvxHLj5zGBRBLT/
X-Gm-Gg: AZFdTZcI6XURtJO7vsEJPA5kxtYYUs9YU0LLaeIDtu35CyMN6o4XufRlGdyB23IM2xP
	nVnsg981rlI7/v4WNP5iwZC1OdCRTC0QjhS5CHwhwzar8p7YRtuN+G4YrRmk4+veSUG80jNYMUf
	USTqfkUBQN721I5bwKb5PUVH0yHJ0Mi86HbosyNHxV0GQVFvDVTKTX/+PYlwB9WF/QtJq4VxZXy
	tQfkkl/uv6TyMeupPXGHNud/wKLS998chBYbc5io4bcU+UaCdrhhMqFoVJhUbUElL/arpSDa12V
	ZrXHGGalkdgo5YQ5ICWNaXOvAPIlckJiapERmJWjUI9QIMHWukafwwDAHy4rw9V2aKONRyp0QQN
	Bp+h4vLbHtaUjPD2G/2Ll7hqlKgB0rXwiOQzPfpRzJkQwkqZLTJuK0738hhT8gRcFTI2N1vwyVS
	Kggc71+3hZ4oUs1BYD87OWG3OXNG5JuwfLudfXLrSuqCp4/2ruXQhFKTPqnMlGRNCWlE8776rgS
	yPUeY0Tmgmd+dHuY83r2i21ibC/u0pZXQIZEuRYGEwKT4XmGzrf9h+2qO2xT/YAWC+1oBd7Yk12
	cstYc1ndTOeQoAm+Js7hl8Ivy3QQlTuYS5HmBPUv6/cvtTuFyNd9U8URYAFLPIzsv6Cr62hNIaY
	veyiY/tN9Fnrj1lYscoA=
X-Received: by 2002:a17:903:2286:b0:2ed:3e3d:f0ea with SMTP id d9443c01a7336-2f1ba131ac2mr77760555ad.20.1796535154258;
        Sat, 05 Dec 2026 21:32:34 -0800 (PST)
Received: from LDYT9Q2G2M.fudan.edu.cn ([2a09:bac5:cad4:154b::21f:db])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78faa28sm32811875ad.19.2026.12.05.21.32.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 21:32:33 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	Srinivas Kandagatla <srini@kernel.org>
Cc: Zhiqi Zhang <zhiqizhangg@gmail.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	dri-devel@lists.freedesktop.org,
	driver-core@lists.linux.dev,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 1/2] component: release match data on add failure
Date: Sun,  6 Dec 2026 13:32:26 +0800
Message-ID: <20261206025500.37999-1-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261206024833.37825-2-zhiqizhangg@gmail.com>
References: <20261206024833.37825-1-zhiqizhangg@gmail.com> <20261206024833.37825-2-zhiqizhangg@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review.

The double put would happen if the older per-codec match allocation
patches were applied on top of this core change, but v3 supersedes those
per-codec patches.  This v3 series is based on current master, where
pm4125, wcd937x and wcd939x do not drop rxnode/txnode after
component_match_add_release() failure.

So the submitted v3 series does not introduce that double of_node_put().
The old per-codec patches should not be applied together with this core
fix.

I agree that documenting the ownership rule would make the contract
clearer: once compare_data is passed with a release callback,
component_match_add_release() owns releasing it even when adding the entry
fails.  I can send a v4 with a kernel-doc clarification if preferred.

Thanks,
Zhiqi
