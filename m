Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798708184;
	b=mA+RazR+yYSLJG6RJQdHPOP9yEGOkLOcNTcJ75clvH6fDnT5QmmxCdGWro4dbHYNJTav
	 Mn+RIm8fn5Z5BR+GN9qkIrrBv/kLvaeqPUbQ0I9Yd0sLMf5XZXzo70yBjB883PEdtfPeW
	 ENHj4IKO9jbehnNhqeL1IPth/4ZG1DtGG5+fE3OejoPknYDhxx3zjlNSt9/gI5Kv2lif7
	 jbMwYOv3oQHKf89bC96bzypts+Ioe0pA+YXAeCkIJH4lj2bH4GGHPURDdkGTCiuU87ajc
	 UfD2v0AP2F7ef3BoC0SDSM9qTV0gNtLb/7vB0Yq7Eu+MHRBXg3EZlQI8FfVnS9hx3Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798708184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tsTzbuTFyERc/eOUu4elrtBzhdmDsxorlHUgdAzzJpI=;
	b=BXik876SWfX7J3PUFywCV/hDZXf1YZucy0r6FM+e9XtkR4uR4jmVRS+RIKZH39HmYdRd
	 +cVp9fXT/a3LPt41w3qOV3TxcszCC+PU7oLTZ4ncSzacalPmK9t4r2SU4cYLH3dUDAdUL
	 9+GVhdOdKLIgYq6IO/7oxxrUdpBJYD81P1GV/SXEUihCbaEc8+rVvwzqsjv4fwfGo7Nte
	 5H4zUmjTXn6ifuxNucK/d4tyKHzms42FJvfMga+DlmakBK2dtWLngI5Zu7LHRB/CSbz53
	 hckgM9zjbnWbX8WEoAxUqMakZl8ebdrrRLqaLUT8C85+a2cu87rEX3+HTD89ogD1WmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rGd8zRi/";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A72B1606A686
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 09:09:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A72B1606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rGd8zRi/
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so70626085e9.3
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 01:09:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798708182; x=1799312982; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tsTzbuTFyERc/eOUu4elrtBzhdmDsxorlHUgdAzzJpI=;
        b=rGd8zRi/z8izn7nBMOtuXwVSkKhYwzct9zG9hLaID0G7y3Q2RGHeMuodM8JL4QKKG0
         MAYZD+gaosFEBni1u/jV+zNGITkL3wuopHFXackqar14+FE0xeFQEVu1dg7lCpxzQhhp
         HDD12LQsBgI3woggAdp4W9JQ48h6G784EVFnW9pxoa47gUss9Qk32VtHj5SdNT+RmVvP
         YaPZu8XvyKF6m90xs6JGi76Z3yEm/MCX5FWEOfo26JlXr9Us6pjoy7Sr04keb8ZQbEkz
         OzglSl9tJqrIXU7EP3A+pGdJNupivhGKUu87mT68IcR7e3bdgAXraY7qn7Dk26p0pQ6O
         jZ5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798708182; x=1799312982;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tsTzbuTFyERc/eOUu4elrtBzhdmDsxorlHUgdAzzJpI=;
        b=LeoPDJwzT6wtxMBoRjWhNJmTMQBUSV0eujCvJC271tUph/vjDP9uvua/RUfOXFvkZ2
         u3+b6Il/5NVCkgY6PIbCf6XC4PvTXt5WrzAOUe9SyXfZoWpXxCJsYD3l12Ul7p5/XsPh
         C9nRdETTOLlQoTRmIl+M1if34g29kneSVc6z4ltwUzpsMzN3Sh6uJ9B7jtHSc5GzED5w
         AuKljEGk3Kc7+M3FoqlxX+v4fa3jhR6PAIQB6a/M3+g3+/w9jHFVnzhrSILAHZSILNhg
         z5PXYYEfADsOdAJhIhSQzt6nZSCRK23LTClW1ychzzfUUnw+5di1vsjf+OvYRHoinK/Q
         KTgQ==
X-Forwarded-Encrypted: i=1; AL+hErGXrPY+id7wVBEoKe78+y7E9l8lb4GuTY3kCvzcGU4z1p1L3aFgBb8S7QpyfCWjbia0bBwgdb8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZV4y0EUGsPQXOxcfSbRUQfcea+GU0gyJbHKC1q6JIwp5MSFzh
	OCfmFFnUBSZtJC6N5Jx9QorWlIpKo0/g2LbZ6TCxekMVbDyjBS70B7qC
X-Gm-Gg: AZFdTZccU1Op16Fye3h2UKe8lYqE0Zvqgjt0WVQD4QVUm2V+45HI1tmNTeXtm15Zv6F
	Y5KAV0vhPp4fOTOuXS6XDizemY/7utwxg9WWLtr+m2mOg/Wpqb9OI+Zvge8rTgiemxIq+EXafml
	0PPv0BlwwK3d8V78ZsmayMa9623optYfEnJsTYRsdAI4W1KfHwf/U1J1QwdoKhvQprJwmGTBxx6
	4+a9DlxSvPjbZ+Fn6XY3TCl1tbVD3DeCvcyEC8+L7y18wOSy4KKRSGCfATUBcDdwgFH3CcBwuBK
	q3T2dbnAHxzgwpZM+Kdd0ldYWQT+EihrbpQIz4IqZLotP2ALpMZgpp9rq7IuQysPywWB2eMT3ZX
	9ARzVOSGSKiItlqu0RmJJEi61hGX8Xd+zXVzRNeEJncP+B1qsIrZAJ20sa6hP8sb5SHr4bloOVk
	g9JqofT10kQUX1dliYJ/9RfurpjJmcK/3xQVNZNd3noJf5V+p/Ds81+pgTJBv/RnvLxJBisOHOz
	DMZZaKe+9Z2kWFM7MFF/3b4dN47gwD0TsU+QUG9aqw2+vN2pHP0nKsmr37KXsPSx0kck9+9PqD8
	zvuj57C5ImKTCxuVeVjnNJgPl8PqCUY9o9MegC4QOPGzA+XAx5WtpnFEWqAOz/TxiuO/aLrhVB6
	Fx1oqVQDmVg86ptZ3zAJmEcMt8PByw2eeO5x/Lyih9N8NXdUtlDLrAaZB9ZAxfrxZEwWQoQ1p+y
	cbVmUGbcvNk8r2ySCOq32Kaa6XXL44AD9MNQYkcw==
X-Received: by 2002:a05:600d:82c5:b0:4bd:d328:8371 with SMTP id 5b1f17b1804b1-4bdd328864fmr399457155e9.9.1798708182032;
        Thu, 31 Dec 2026 01:09:42 -0800 (PST)
Received: from rumirand-microsoft-surfacepro.lan (136.red-80-29-143.dynamicip.rima-tde.net. [80.29.143.136])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm71461035f8f.21.2026.12.31.01.09.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:09:41 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: wenst@chromium.org
Cc: lgirdwood@gmail.com,
	broonie@kernel.org,
	perex@perex.cz,
	tiwai@suse.com,
	jbrunet@baylibre.com,
	rongh7426@gmail.com,
	stable@vger.kernel.org,
	linux-sound@vger.kernel.org,
	=?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
Subject: Re: [PATCH 1/2] ASoC: hdmi-codec: Clear jack on component remove
Date: Thu, 31 Dec 2026 10:09:28 +0100
Message-ID: <20261231090928.133915-1-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231041320.615640-2-wenst@chromium.org>
References: <20261231041320.615640-1-wenst@chromium.org> <20261231041320.615640-2-wenst@chromium.org>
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

On Thu, Dec 31, 2026 at 12:13:18PM +0800, Chen-Yu Tsai wrote:
> Clear hcp->jack to NULL in hdmi_remove() after unhooking plugged_cb.

Thanks for this. I hit the same bug on a Surface Pro 11 (X1E80100): with a
USB-C dock and a TV connected, resuming from hibernation oopsed in
snd_soc_jack_report(), called from hdmi_probe(), and the sound card was
gone.

Both patches of this series were tested on top of f69035c81d76 in an arm64
QEMU VM with KASAN. A small test driver binds the card, unbinds it, changes
the plug state and binds it again:

- without the series: KASAN use-after-free, 2 of 2 runs
- with the series: no report, and the new jack gets the right state,
  2 of 2 runs

The test does not exercise the race fixed by patch 2.

I have not run this series on the Surface itself. There I use a 7.4 kernel
with an equivalent change (hcp->jack = NULL at the same place), and the
sound card came back after hibernation in 2 of 2 attempts.

The VM test was written and run with an AI assistant (Claude).

Tested-by: Ramón Jesús Miranda <ramonjesusmiranda@gmail.com>
