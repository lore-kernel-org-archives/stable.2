Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041925;
	b=ko/yPyr8aHH+raQBoe/tH8DBrT5zoja/S08+wRzSzdJ8nL16s1/i++IWNy6HklpWT8Gt
	 dunhwlw030lfB6m7gJVrY4kodjxtQNhYuvDDjMY7VMbAtyP53ZcMsUnk98nJkNQMUreUd
	 Owh7J5yGeopGF3qQeYUP4J2CPFLoBp/ODns2m3lQNIAUZ1ihbUKnfYqOaFMSDNGDP5wdS
	 k1TKNBbhJkKT9IEsSBvjemh7Fmp9OTjeOEs5TO7sM8GTFyKdQKvnKn3WNyrnwW6/l6qEI
	 yLsB2Ncg2fzZB87WEcLojoKNmDb4ErzHvbV3XCxyp9ZRBTXMtmSjYV21A8ATF4t2CBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041925;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=iQzHPbPy2ML0T5EKcipbwQZiB4qt7EzCfu5Dr3nvRbg=;
	b=rulK7C1r1s6QrPSFkTOmcxAt6BjOtxVJzt7iTfnS+SiLOqJaalcMVfklO0TkJ9o+g1IX
	 I4UirW4yAbLwVD8jrgqUhBpN5YmXpl/fKa7sop+lV8IG3pGqiecjHQ/rbjqnLjpT3nedB
	 QvEPzqz3nX5KkwBqdht/k5BruRgIHv3ssOGq9+hjX9NTCKk5Dom5M5L6+sjV3ZIX70i5J
	 a8CQKQ6Sr7qkXq/s9YZywfEJTDpNuHqvgwOyja6qI6uVmeGNTC/7uWfDzsYFwDVLY4NLb
	 rpKPEEJNgz97DKoTP0TuMJaeSDBJB6hzKl7P0byff5o9vKkPPgaKSRzhuoNELjz7MMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hbITs+3D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D05DE606A31C;
	Mon, 30 Nov 2026 12:32:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hbITs+3D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51A711F00896;
	Mon, 30 Nov 2026 12:32:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796041925;
	bh=iQzHPbPy2ML0T5EKcipbwQZiB4qt7EzCfu5Dr3nvRbg=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=hbITs+3DllS6jYUzHX+yPctD+7EyukoV3y4Kc90UHavvpfAuqrHsujs6OKRmu4H+y
	 iWJcdHxT5v4NZYZQrdZUR5xiECyJw/dtqqNoA+OiT/daCh9X1xVbAo/03l9zHez2qO
	 jb4HynG4f7sKgENYjyRp1BkoX6jwVE1AKv0jd55U/AdniT4Lsnhkjr9zOjj6dIJWZD
	 hjzRwnep0cK+xu6PqY81EuxmXnbrsIgIF2zkp/JZ8fGEvUHVFE3V+VQV/czJU+7NT0
	 gjJjSlBd3L3PWu+x0mCR1v/sWZm7R7DnsPRkh/8Z3qnkwv3NakwJW8RiRycIj1X+h6
	 n9tv+SMQqUp6g==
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
Subject: Re: [PATCH v2] media: iris: Fix out-of-bounds read in timestamp
 metadata fallback
From: bod@kernel.org
To: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, Bryan O'Donoghue <bod@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil@kernel.org>, 
 Stefan Schmidt <stefan.schmidt@linaro.org>, linux-media@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Birk Skyum <birk.skyum@pm.me>, 
 Deepa Madivalara <deepa.madivalara@oss.qualcomm.com>
In-Reply-To: <20261117-fix-oob-tss-v2-1-8bbf753a4ee0@oss.qualcomm.com>
References: <20261117-fix-oob-tss-v2-1-8bbf753a4ee0@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:32:00 +0000
Message-Id: <179604192017.1329975.10213243658804079374.b4-reply@b4>
X-Mailer: b4 0.17-dev-cdd92
X-Developer-Signature: v=1; a=openpgp-sha256; l=1213; i=bod@kernel.org;
 h=from:subject:message-id; bh=PMByAKTpQvb21EJ014/9gXdO7iz5n9idLGYloiwBUEo=;
 b=owEBbQKS/ZANAwAKASJxO7Ohjcg6AcsmYgBrDWzAmfrLMRTdzlAo5bqUKr2U4IrJtECC8NfSs
 gj/UHP7SRmJAjMEAAEKAB0WIQTmk/sqq6Nt4Rerb7QicTuzoY3IOgUCaw1swAAKCRAicTuzoY3I
 OhQTEAC6k9qVpPKSAj6LoWvOAPfglsSK2QcilEncSYF+9+HpFMu40thrC3yNEa9sg+a70vmLjQd
 csoKd8jXl6oKwlZyxIm7u+KQu3SnpMBOXWcO+8bgBU7GshXgRVp2U2l59qW3s8qKCoA1QRCdHAh
 R2+NN6H63AZ4HZJfoKqnUA5mWW6YHY8gc6jQFdhOU/lQZZgjKTcuEdyUAgAjsywJcgDlCwBGrqT
 VVBki1+iRSkB8V79bytcHagapHtkpxNQLYG/S2O12EmpgRidR6M+a2dAa++RcRNlMXXor/ADB4j
 jjW9H+bumqBr9pF1XTapFgTccZS0134xWGRSYGUHNc5uQwaRi+6wMjnppfthtN1ljLKiikhXyTw
 onRaxIT8rPI34HzWdQW2lWfY27S6/0K/Ylkrn/3AuD/5znOfcBLhUEWGlwRJuQJ+X/IYnh5IAzY
 wQt1mKVsCZSprWAfe8SxqfWfFXnwtu+bt4EyTWi1nZm6/ID6O31WL5gU0p6THEpuG1zVKLSSiUL
 N3y73dOaCokOSCGjMscBdW2pq/cfxzGhHYdVnz6DUC3TEkQcmrgKKJf+BoqcV3GJcqVCmv2JhBs
 hQw/qRG6mtxAYoiZ0J5Zcm3IraceOi2x5YFZTpmNRfa6BiQhFn7PBrwzyuCCbZg0XE2UJoi/TEF
 cwS3DYC+ir7oHDA==
X-Developer-Key: i=bod@kernel.org; a=openpgp;
 fpr=E693FB2AABA36DE117AB6FB422713BB3A18DC83A

On 2026-11-17 17:13 +0530, Vishnu Reddy wrote:
> inst->tss[] has VIDEO_MAX_FRAME (32) entries, so valid indexes are 0
> through 31. iris_set_ts_metadata() writes at metadata_idx and then
> increments it, wrapping only on the next call. After the 32nd input
> buffer, metadata_idx is 32 until the next input buffer is queued.
> 
> If iris_get_ts_metadata() finds no matching timestamp in that window,
> its fallback reads inst->tss[32], one entry past the end of the array.
> UBSAN reports this as an array-index-out-of-bounds error.
> 
> Advance metadata_idx before the write instead, starting from the last
> slot so the first write still lands in slot 0. The index then always
> refers to the last written entry and is never out of range, so the
> fallback read needs no special handling.
> 
> Fixes: 17f2a485ca67 ("media: iris: implement vb2 ops for buf_queue and firmware response")
> Cc: stable@vger.kernel.org
> Tested-by: Birk Skyum <birk.skyum@pm.me> # Lenovo Yoga Slim 7x (X1E80100)
> Tested-by: Deepa Madivalara <deepa.madivalara@oss.qualcomm.com>
> Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
---
bod

