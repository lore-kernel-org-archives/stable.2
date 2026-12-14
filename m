Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270583;
	b=tV3zsM2D4UHDDS2TTUD1Xi4AOuCGoaEXXswM4Md7DYNKYYhz2kjOQ3NY+ObyKCktW7F/
	 Mm0dlpqsWmoC8ulikQtXGPvx6MPxV3TWcImqtbGUm3Di7Loa05U5dDle15QDYxIKkXWRh
	 J6warPJ3TVgd4bUb18JVjz+VcYaD9jMuH1MRUvlM2JqkxO+jQ9Q3st182uZbGwDXUjCjD
	 G0mOXKEsEDew9+X87zZEcsEHASwdy4uH5dLx8CjwSYgXEYRZcrTwfL/YYFNzoHVnVduW2
	 1C7N6M3ZgxopzUjJR8A/TyhxTc3dCJEPauCc5X6JufilmQz8RlCpyIc5iqg2Xpyi/BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=6NRCdnywiDlXY+JVx404Szm2RvuTigRHAlMyCg4aEZw=;
	b=yq9wRyqJvacp4fQS/dcDqvgcmTJPRkzvpJz3zmJ5+VdIhQaSx6ocOxtvbgUrLGyDKW8C
	 T7eCzVz6R7PEQqTOGDrc8wT58sbGnjim13SNG9C5oBSh8XykYS0sr0X7WY4+k95rLOvzV
	 vS9IQ1i08zh3AiXWz00wvJmf6qPjIuotUk1UIZGofqEkmCPLyOkWDyb6ezIR6ccHBDY8O
	 +8Lv8ad6EfgdJhlpepfsutZ/EIL8x9miCJbFsCHK9SvBF7XB+bCYc5fDlxE09/RyUcVxN
	 lGjHS8ovz6P9XN1dlFbsfpaSfEV1je3yFlvkLyDQCcwEUrCWuaz5Qoo5LJJdyJnQB1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dNpCk+8w;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 728A2606A321
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 17:49:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 728A2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dNpCk+8w
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c55ceef2408so511842466b.3
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 09:49:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797270582; x=1797875382; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6NRCdnywiDlXY+JVx404Szm2RvuTigRHAlMyCg4aEZw=;
        b=dNpCk+8wuLFZc9bv1+vHgUnxqtc9O69L3iQedl54WwvifwAhH3Tf5RoOm0gQoGQlMD
         Xg3vWWBPUkIAfhdoSU7fnTYm+cZyUidYV8eysepw+ky80WOl0ZKP/qT/KP8rtdCq9xKW
         T8u4KTlhJy7ZNXe6L5KiVVF76nHCeQFMI818p0O1cLsxgU6xC7Qan/nxKRD+ln8rFTNj
         stH/npXE0xG3c8B36TaBEitoVR+vHSRXCKZzL0/CoEtzHxJ89CarE4XwCvI47KEiiESs
         QlOe5/AWzVcPjJhOm1BHe2FxqQzsjg8bFc8k79ZmdfjAFP/8Nd2pIw9c/UnlYHJYqCrm
         67cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797270582; x=1797875382;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6NRCdnywiDlXY+JVx404Szm2RvuTigRHAlMyCg4aEZw=;
        b=E08WIjgX95ZJFyeQF1L7M1Zd0z1h4SsTUgqFTADHaJ6dUGEv0hUucOuHH0l0KPd/kV
         DP5uk/7Y3LnwotRJYQPP4FyrfKJCFnsf7AR8gI6EgTLQmPqEd18PxnJLgjmvb64LLxjV
         q0nYat0LLaVVhMjyMJPHiSF7SnssQiJoUxx3wa+vvcLQJho55IOd+7qjZ2XvNuCLaDzK
         qKyg15rExOV1cCXavW5OUZYILmK01lhi9QjoUpDtRdQg0FdF2SjezYVUp9TMyF9YlsKN
         icECfgW47NFUisa5U/8AwtXrj9oCqrsgiY8GsAFO2+xui+icPoIeuzr1AiRglWer73PL
         XL0w==
X-Forwarded-Encrypted: i=1; AL+hErEyG0A4+uto7ntvB9gulM+dArU0jH3xRuUyx/3D1JWGIJA34kAVupk6uo2l7cRa3dapJuf0lac=@vger.kernel.org
X-Gm-Message-State: APuU4Z9vQdZaiz9H6E1Ft2jT8DSklup7D7tNLLz2zWtRWQJDQ4Oim5Ga
	qw6WjgdSKEEDzR9fpiV0rPU5qQ+b5B0UWq3mhmEok3wD+x780EPxtEci
X-Gm-Gg: AZFdTZehtroAoR+UV0BalcY0oS9QfMWhq9v+WNTtexosiJ0HXeYGo7xeWhWMl1PSfDn
	uR30nnqP/dJ+d2N8J91Zwi8+7nEml3Te7GJ9cov5jytRh+Ctd2lrY9tsr123a1Iy0gmaGkNRVwn
	Xu9zZO8KXSA8VRkgKoy/NriloPNpO8MLTpVWzyhFjkafwBTT0QoBGrrlNrENIpaVw/gZuzdpv7M
	o/cl/I1FQown31P2zLgustdUGpnwOar3UHSRQJK4cNVhURjki6Wv357aCK2hSoYHiDy3NgSCG58
	tz650WBtszWd4VIQ9AnpnZT31nP81WwgWZE9ppOjv21XGSn+KdU2M+bOhUsKdfh9xi8+TY+8N4Q
	aQfQoU2hURC6Bb4zTwUBp+2KhdxvmADXIdpqI6jMmvCjT4c55LajPcZM76Iyc35b/r04AQQAmcl
	rDDPYfO4QaM43QbRv7gOnSLXfhkeyOSXj9zimf9OxfdC0e1GVHOQkMZCv8JNWYc6iRy6wE5OW58
	U8lRKZoNmAGT7S+m48M9eu+DvvjaJiT9+p8Cs9oGbu3ReP4SmqYBVcPnLhJvDhvvUXw5SU2B9qP
	EYU38CiSx81kHLufIDxgBW4T+O/9jfwVUs7t
X-Received: by 2002:a17:907:c392:b0:c52:4d8d:cdd1 with SMTP id a640c23a62f3a-c55f3bf0a9fmr448334366b.41.1797270581780;
        Mon, 14 Dec 2026 09:49:41 -0800 (PST)
Received: from [127.0.1.1] ([2a01:799:3a1:9700:e611:a93c:861:3d92])
        by smtp.googlemail.com with ESMTPSA id a640c23a62f3a-c56017a3e86sm208184666b.31.2026.12.14.09.49.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:49:41 -0800 (PST)
Sender: Torstein Eide <torsteine@gmail.com>
From: Torstein Eide <torsteine+linux@gmail.com>
Date: Mon, 14 Dec 2026 18:49:27 +0100
Subject: [PATCH 2/4] bcache: do not wrap a large writeback rate to the
 minimum
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-bcache-fixes-v1-2-03ff58036674@gmail.com>
References: <20261214-bcache-fixes-v1-0-03ff58036674@gmail.com>
In-Reply-To: <20261214-bcache-fixes-v1-0-03ff58036674@gmail.com>
To: Coly Li <colyli@fygo.io>, Kent Overstreet <kent.overstreet@linux.dev>
Cc: Jens Axboe <axboe@kernel.dk>, Michael Lyle <mlyle@lyle.org>, 
 linux-bcache@vger.kernel.org, Zhou Jifeng <zhoujifeng@kylinos.com.cn>, 
 stable@vger.kernel.org, Torstein Eide <torsteine+linux@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1797270577; l=1887;
 i=torsteine+linux@gmail.com; s=default; h=from:subject:message-id;
 bh=aYHIzkuhQlgovj24tuI7KI83nOMnjHz0BxjgZMh5gpc=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgsfpyQ6/6xYu5ckCOVCuyVpNp+JWsW
 +06rv7xdGhnfB0AAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QF82grWvNcvQn6SVMuBfJZ6BlUYZwv0+CSqpb4bm7QC1wy3u5B8a+3f1Cv9y1ylR3fL5r6SO3mV
 /IHZJknIicwM=
X-Developer-Key: i=torsteine+linux@gmail.com; a=openssh;
 fpr=SHA256:DggMlMJPRKf/Qor1XZYXI/W6wDjoRHLgBF+kDBvUizg

__update_writeback_rate() clamps the sum of two int64_t terms as
int32_t.

A sum above INT32_MAX wraps to a negative value. The clamp then gives
writeback_rate_minimum, so more dirty data can make writeback slower:

  sum = 2^31      -> (int32_t) -2^31  -> rate = minimum
  sum = 2^32 + 5  -> (int32_t) 5      -> rate = minimum
  wanted                                 rate = NSEC_PER_SEC

The sum can pass INT32_MAX with a small writeback_rate_p_term_inverse
or a large writeback_rate_fp_term_high. sysfs allows both.

Coly Li found the same overflow in review of a patch that sets the
fragment term to INT_MAX.

Clamp as int64_t. The result still fits the uint32_t new_rate.

Fixes: e41166c5c44e ("bcache: writeback rate shouldn't artifically clamp")
Link: https://lore.kernel.org/all/dwxgw72rv3tehln3yj3f66wg3gl664obbxkvmirh7l5bbw4sgq@62mtjzuxftdi/
Cc: Zhou Jifeng <zhoujifeng@kylinos.com.cn>
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>
---
 drivers/md/bcache/writeback.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/md/bcache/writeback.c b/drivers/md/bcache/writeback.c
index 4b237074f453..5d264251b267 100644
--- a/drivers/md/bcache/writeback.c
+++ b/drivers/md/bcache/writeback.c
@@ -146,8 +146,8 @@ static void __update_writeback_rate(struct cached_dev *dc)
 	integral_scaled = div_s64(dc->writeback_rate_integral,
 			dc->writeback_rate_i_term_inverse);
 
-	new_rate = clamp_t(int32_t, (proportional_scaled + integral_scaled),
-			dc->writeback_rate_minimum, NSEC_PER_SEC);
+	new_rate = clamp_t(int64_t, (proportional_scaled + integral_scaled),
+			   dc->writeback_rate_minimum, NSEC_PER_SEC);
 
 	dc->writeback_rate_proportional = proportional_scaled;
 	dc->writeback_rate_integral_scaled = integral_scaled;

-- 
2.53.0

