Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354679;
	b=hWnQoSL7ZR4ZRPZMwCKYe1jcXdZ2Jk0Z/yk5/173b+JPMSyR9Sw3THlRGPbbg1geNPUO
	 WuyYnbHRLCZ1lIll2C8IVBVLiFNHu6hGWJk30ZI9jtDMFutXjgy3RVyNax3DEc4VXwyq9
	 qCKxp9LeqfC8X1f8wj/vJMfJSzeHfgtzsYE9q5psCSXVC9OJTzQtF2FWjPQAoaFuYcqiD
	 5HMVc0aehz9wdUjGvpi3JsYd+H4hopzmT3yAlvaCCQSlwIpaS95wcVin1xi//RSaEaGxm
	 BlRhAa73CZj5/mCGZI20tE7Lm8YCYAVYAjaNzMhCcbKeA/YHawktex6lr+Zo8+H831A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ei0z7Kt8g2jd2A6A/1wgT4vXHKyvCnVjqFg2EYVn5Ew=;
	b=HlGhYa5It92WYQjnXaURpAIgmmtUptJw6d7cVxgbx5RIfrwrRwoI9tTz9sxqFvi2VQM7
	 tRitJ6z6P6oYHmze70jNB1iDGdYrkANictuFnuJXkPfj9krVM4DyJmNcjEYRsnjoHEZzU
	 UGb0EEYl1FB0lbz0ENv39bSK0hSsS+1lVkZcqzp8NTGh2wp4ec0wejnbHzGNbfzPyJEWf
	 sQT6RLYksd8C3gEMsLyzU10rrSUi35FaD1p1l/8ce2hft8sAOGntJAhkyEGj0fOFA8jsE
	 mz8B4oDQG9GbWJWGyjHJkV6oKfyAErfeg2n1PxE+PqU7OdIJUZGaCFPfLeMTRoHSKvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fabRWekw;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F319D606A321
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 17:11:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F319D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fabRWekw
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so1119508c88.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 09:11:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797354678; x=1797959478; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ei0z7Kt8g2jd2A6A/1wgT4vXHKyvCnVjqFg2EYVn5Ew=;
        b=fabRWekwkPyOqYTshdeNZxZFdB+Dusdzwhxj0jOzpgOidEdgzuzTI6V7hxynGYuEoE
         JXqlt6vEXeP22bmB55JSY9D2MxuGNv4YntnY6pzwPGtoK9JDhlQ88ODXtccD77vx0E5j
         Z2bX4F0v1OhHKCDgBgYre2KJoNc0zy6rlCIZRKf/WeczqFmV0Qc2ukFcP6HoFQvKLzZg
         RYLCJesEhZqn/bs7PEK3mgdc1IMCXQKV8Lp+6mL9+X3w3U/G2u92RAKDAXLsDStTKL7b
         PKEq88FjsCVrhI/2Gv2RFfMo0NxRX46m+LFjCxvlY9xW14ZQcVNQyPEGCxCEpe0jSbSJ
         dbrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354678; x=1797959478;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ei0z7Kt8g2jd2A6A/1wgT4vXHKyvCnVjqFg2EYVn5Ew=;
        b=p+tIHE6POp6IJH9NuW7n9i6tU5gNTfAUSiXtha21aQZXoOkd9YP/tM+tQvU90m6XH6
         YMWbQidRLOKPR1AVaholzdbuAoqYX0KgzuP6X9DXxr/Ss9J0oJAZ9Q76wQrB5S8elIUf
         N1udA1qhFyazsJzbh6CDQNhSe5IRFdsxN3iIDwRmaaG5YSqFWjBQMc1fXkVa2PGKgx+n
         dEaAb7RG3jst0xUxPpIWk7KrwsmJ2iMLh/S76FlOER553nmsJ1dX5EGtN6JqbYJvBAED
         SxVy9570WiWS1h4swd9IqY/05bUBMACkYonvFTfSgDCMG7R4SLGWzM2sIY2XKazhqoYa
         vk5A==
X-Forwarded-Encrypted: i=1; AL+hErFtb4BsOETeibCNd/Pny8zF283MmlCWdFLqkrujkOjaacWU1GagiyiuA8kFQmY81QJYsB/OstE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkWOeDhyL239sbAvif267ZmitfwIQi/VIjKdjYimK03YrD3jsR
	vGqzlsvJRWp0OKNWwgySLFdEGbZ5tYjS4Ibyb2xuQaobd9MjwBPB1xTI
X-Gm-Gg: AZFdTZc+zbMYA2pxlf+KVeG+VsvW0l8oUFVTx7sXf4dAEqizWimVjYxcJLOYdCcWvnm
	W04BZBO3Lfz0C36/jJU8wx4Cn2mI4mcU/T1nDxWlDg6Aotfsw9ZuUxB4QX2bX4kAwe8jfzDr/ZK
	2IZmOA1eB/n3/H8IR7UIPUf3AsxWL8DrN1tQWWdDjcfocwI2sICBUBv0sn5tC9fQe2s1yix0O8q
	TG4lG+XCIcA8FCqrf3RLfyHNSviE7pv4hqvRZjDPk9EI/dHBS4HP3fhEYNqHEBEwhcDkJJngaTZ
	f97yvP94fG06ZV8Odqv7xUwmP8GOx3ADR566jqCBb66/YCGDn4AQqIWNKlv2qCfWXmeisIXnitb
	ti/xwzPlBpI4OhL9fb5yr72tyXTvyojMzkg12eb/fKewC5jdMrKmmY4inZyl1rrhTK5zGqamT9p
	PgmM2fnxpWxuOYvB+yW8QuHFyhh0+sfjoZ8DbYoEz3M9AyVV2wls/+Oeb58zzd/VxIgcFLhD9s0
	NDmwgHMmXUtjS309NnVc268Dy30kwnwC4JGR/0gBfWu45/fJzDLozsTtZKpa85d+vPO0ioHSXt6
	prqxb4KhoiD9MzgyQUQa+10uqdh0BomC+XYPCIOwfJHl1MEti6M9EigVW23/pdwYN/YbwOBAjo0
	=
X-Received: by 2002:a05:7300:80d6:b0:366:83dd:46f7 with SMTP id 5a478bee46e88-389fc94be6bmr12701346eec.17.1797354678004;
        Tue, 15 Dec 2026 09:11:18 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ffe03sm6316175eec.13.2026.12.15.09.11.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:11:12 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Sergei Khomenkov <shomenkow@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Hugues Fruchet <hugues.fruchet@foss.st.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 2/3] media: verisilicon: program the JPEG encoder stream limit in 64-bit words
Date: Tue, 15 Dec 2026 17:10:48 +0000
Message-ID: <20261215171051.2074901-5-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261124-hantro-buflimit-v3-2-780903970ca0@gmail.com>
References: <20261124-hantro-buflimit-v3-0-780903970ca0@gmail.com> <20261124-hantro-buflimit-v3-2-780903970ca0@gmail.com>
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

On Tue, Nov 24, 2026 at 04:40:18PM +0300, Sergei Khomenkov wrote:
> it write up to 56 bytes past it. rockchip_vpu2_jpeg_enc_set_buffers()
> has the same bug with VEPU_REG_STR_BUF_LIMIT, which
> rockchip_vpu2_jpeg_enc_done() reads back as a bit count; give the VEPU2
> the same limit.

Hi Sergei,

The VEPU2 side, which your cover says you couldn't test: an RK3588
laptop (VEPU121, the VEPU2 JPEG code), v7.4-rc6 plus the laptop's own
patches, then your v3 and Arun Iyengar's "Fix the JPEG encoder format
handling" v3.

Without the series, a second YM12 job once faulted in the IOMMU with a
write past its CAPTURE buffer.

With it, a quality 100 noise frame (1.85 MB when it fits) into 1 MB,
100 kB and 8 kB planes ends with an empty buffer, no IOMMU fault and no
timeout. 35 jobs into the default 6768-byte plane ended the same way,
and the encodes that followed in the same boot were good (1, 10 and
50-frame runs). So on the VEPU121 the unchanged VEPU2 interrupt handler
seems to need no stop like 1/3's: the next job doesn't time out.

1/3 is VEPU1 only and the RK3588 has none, so no tag there.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588 VEPU121

Thanks,
Weihong
