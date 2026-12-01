Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145789;
	b=0opyI95fmg3pbhIjbrfaniwUQozcAoKsXtR7rsaG7cp0MTH60WKue6swY76I2NbdO2jo
	 oKIk1kH2OamAvC9Q2NHkHwAJPzOj8UL0HCW2DJ9bTAsZzYDzfS/UM60R4ew/7omV3Mb7s
	 vFeySYMJ3ciN1uUMQj0YxN3+h2CzZBlidptsw7YuiVVZ8PGcIM+B6HySlFiH/ngPGuR2Q
	 oJJU7O1aCZiq1UPB9YQlweju+Plpc2hpxQVrwdapdN+p/+Dc4aWw2IETQbpcj5wEbh8bU
	 mNOE+zSBW4eGRHg/1Hwv959f8Ifbu1sZ/zgVgZksTAkGIFjcQ8uS1llmvtTkIoMnsoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145789;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=D0jEiXB602u94QTWSlyoeY/JP8pC4VfI64BaIlj6zvM=;
	b=4v5rOT0zil9AbTbC4BhkVm+0MAimklEEh7BCaokvadRzY+dsz7+A3/mNeWfUcSOFknFZ
	 aNGpR035/nbEAOKbUPtsQkIECJsB2upMjYRONyAr8N7wDyyWKF7QnbNLU7hNcSlBAz10f
	 BZaFw/a94ZhXbInd5838EDx1uq97jbGYLE0XN5V4KmNEuc2Zm0K6VJK+WUllcfzp3V+b7
	 fnE3SOWhTFInzjXcdfZBs8rsUswubH/6B5cAhdLEaohApvn+4z2N5WhejsymrvHx05ORH
	 +X6drZQPUocVp1vdPio+QieWPFQCFe5rqbewzj6sgLwpog6xAi3ZdDvdRPrJYvutZAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hqRYf+uI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8190606A327;
	Tue,  1 Dec 2026 17:23:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hqRYf+uI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4281D1F008A0;
	Tue,  1 Dec 2026 17:23:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796145789;
	bh=D0jEiXB602u94QTWSlyoeY/JP8pC4VfI64BaIlj6zvM=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=hqRYf+uIGWaMXW0EMpQjhguXVFa1JW1TaHx+yNDSyQLtm+TiC2+ZmZUcdVv6D8wKh
	 9rwIgcAd0b+Yf4AZorR2PtsLTolLoc43V6Xy+8aOS1hnR+3/4nJHAkC/uer4dhfGrr
	 AXRyr37jGorKqKyg6SGwrxJgBRYwIT09MU5Wkc7Tw47y2D0nnVUAieQ14H6HK+EIe4
	 5qHgtVtaZhDcmrUMe+Km2xYDgCcOsEisHLgfZaUf/YYnQMFLfG41XZkGPaGRQfuEnW
	 VuBaDwpvam851sn9yXdF+44g0Q63BE5WTI3Q0+1T0Huj/XZH3FGFIYFVFZ6oiyvMUa
	 6/M5Dqr+CHtfw==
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
Subject: Re: [PATCH v3] media: iris: Retain firmware confirmed video_format
 across GOP restarts
From: bod@kernel.org
To: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, Bryan O'Donoghue <bod@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, stable@vger.kernel.org, 
 Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261130-read_video_format_from_firmware-v3-1-338b8067b54d@oss.qualcomm.com>
References: <20261130-read_video_format_from_firmware-v3-1-338b8067b54d@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 17:23:04 +0000
Message-Id: <179614578481.1465785.7696065635492758291.b4-reply@b4>
X-Mailer: b4 0.17-dev-cdd92
X-Developer-Signature: v=1; a=openpgp-sha256; l=1670; i=bod@kernel.org;
 h=from:subject:message-id; bh=17n6wozNN8wx/r3H3Rba2bRHDifSuXOea5gh2g6ILkY=;
 b=owEBbQKS/ZANAwAKASJxO7Ohjcg6AcsmYgBrDwJ5gOPtJPZKZoz0R7ccN4Sl/SXdrMfk2k6tc
 P69BzKfHfOJAjMEAAEKAB0WIQTmk/sqq6Nt4Rerb7QicTuzoY3IOgUCaw8CeQAKCRAicTuzoY3I
 Oq9OEACSjO5Apv+E7v250MtcNm3MDRImWJD1NIds19wbF1gRzg5xEHi5/bTXQIY1f4W7eHb73fT
 q/OPz/EjdN8tMNunBzoCtkrejj87GwO5yEz6juCqBNaZq+D+yyFOcTF0SNEfN6cE1AyywMAa9+Z
 K7klYPTymO24Is8sr7GC9n6ZN1LT8ss4lzXCuPCvpuo2XwjqYGHfpn/1gtbN9HJZjb6ZMPOHmZa
 nmeKWicQO+X6IeVhUCMve45M0jUiqD+yV1Od+WvAHhflt3TUTjN17sK57VHMW/tHEXqtpUGQ4by
 vIQpQmMeTzOQG27vl94iPkIHuFVFO0Q+eac8q7ZKqEm+Q2A+HbnKOLF3mupo9IQRIX/h7kIS9SK
 eG4ruGQh8ut/FFg+/blJqgeHsGgjfFculN+2DIJKtl7/3e8fpA3EwbUAUZYz83hCPcQa+szJWWa
 hRCSc2et7G09ywpqRaqPTde6jZPB+UVAvPDYAOZ5Jy3GvX75SSd4dd4MdbXV4Gs75FI/qYcQJrK
 YzZR+AW7ZPc+Eck0pObHYT4kjeMnShrh2qkA9RUbX6o7igOQPUtmZHu02uBUE/VtLN9SP1wrnM2
 FAw+FLm/0Hk9f7FXhrnM3qcTIpsKKpFEurHmxzsoy3ixd/nXSGvPEl+UEp9gntGCyHJtGP+N2+A
 EgERNIzjfiKLNFA==
X-Developer-Key: i=bod@kernel.org; a=openpgp;
 fpr=E693FB2AABA36DE117AB6FB422713BB3A18DC83A

On 2026-11-30 16:15 +0530, Vishnu Reddy wrote:
> During speed-based rewind, the client restarts the decoder queues once per
> group of pictures (GOP). This is because playing a GOP-based stream in
> reverse requires decoding each group forward first and then showing its
> frames in reverse order. Each restart makes the driver resend the colour
> info property on the bitstream port, which firmware always treats as a
> sign that the stream's properties may have changed. The driver never
> stored the video_format value that firmware had last confirmed, so it
> resent colour info with a fixed unspecified value instead of the real one,
> and the value firmware received kept differing from what it already had.
> 
> On every restart during rewind, this looked to firmware like a real change
> on the bitstream port, so firmware sent a settings-change notification,
> and the driver treated it as a dynamic resolution change and paused the
> port. The client then removed its buffers and built new ones for a
> resolution that had not actually changed, stalling playback once per GOP.
> 
> Store and send back the same video_format value firmware already confirmed
> so both sides stay in agreement across every restart, avoiding the false
> settings-change notification.
> 
> Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
> Cc: stable@vger.kernel.org
> Tested-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
> Reviewed-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
> Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
---
bod

