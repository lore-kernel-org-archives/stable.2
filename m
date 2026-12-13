Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797159856;
	b=YXDR1x+GGerGSDA2R72NT4oDbRIXSNjfOCnUEiZkaoLUmMm0iLr8YAkZTmgTeeh29NYY
	 MwuvRBBKkypv+AJx3As4P8q040PTAb1rypoBdgBr4vPYM6sRGHyWO71l8zHPrSOtaOFQX
	 GGPoCBa3pO7lAT3/QJxGG0S55DwwVlvo0fTltgLDcT++37WO17hLDXfvSFXW0ct9InyFZ
	 qDcBZhoTc2xQeI2+mMz26Ny6NVkMMrEScprR1OBnbtesBRJqcUW7hYSKSjPYSl523cIsU
	 6ytWq2McCb+H1s2VMTE9Op/SVVawM3c6pKcsY+DU2Lg9ZfoEzDkAVXk/C7qQZEOHyFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797159856;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=9ESSZv52hjCpca9TIp0T2KicDr7Su5zGW5YNH+NjB2w=;
	b=QdNiQhcq6+EiuxA9Lg0rSjNCWgelFKy8gbm8XCNXGPpggzE6qUYua24oyDYzB/mrlr7M
	 Pv5ySdHKCPt41CXGru//P5dLkGRCz/Jhswqdzwf85Vdc5h93mjBfpZkNDawl1HtzKOBlf
	 dJd8dXcyQuDu9QS/J7X4x1e+zw+KlmQwteE5aLbV+Pepe72OtECebpn1N/8h4b8cCEr42
	 FtTwjHqo5BPSPHE+B0Q53ObYgbTu3dxbCewhGliaZL2qYC+qKVYmZkog9+LVQIt9stfiJ
	 buzSEe3Avi0bRBexiSgZlr9941VmL6VgkilXXQe3qim7wp5iIFzNhBvqz7PQCkpqGEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QVbVGzDe;
	arc=none smtp.remote-ip=91.218.175.65
Received: from mta0.migadu.com (out-65.mta0.migadu.com [91.218.175.65])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17BE1606A329
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 11:04:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17BE1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QVbVGzDe
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=GhLGD3k8hrwnQDMLaunMTpFciG6jpCwFdooTIjlH5us=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797159853; v=1; x=1797764653;
 b=QVbVGzDeCVxonrDGXwMm2NuIul8Ri6grd1TBfSnqf0prZK1W8DiXOVJS0632tGcxCGpBZ/R8
 y8KfIzc9x0KO2C5Fj3mNdEzT5/F3lMFkwR67DZZbsACr6X5qirll6W/clVEF52bolhStG5B1nkf
 Q/EV+tEl7QN8Wo4bZdwx9fmo=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e417373d59c9a637;
	Sun, 13 Dec 2026 11:04:13 +0000
X-Mizu-Trace-ID: e417373d59c9a637
X-Migadu-Flow: FLOW_OUT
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
Subject: Re: [PATCH] iio: accel: bma220: notify trigger when reading data
 fails
From: Siratul Islam <siratul.islam@linux.dev>
To: Vineet Thakran <vineet789thakran@gmail.com>
Cc: jic23@kernel.org, dlechner@baylibre.com, nuno.sa@analog.com, 
 andy@kernel.org, linux-iio@vger.kernel.org, petre.rodan@subdimension.ro, 
 stable@vger.kernel.org
In-Reply-To: <20261213104937.232440-1-vineet789thakran@gmail.com>
References: <20261213104937.232440-1-vineet789thakran@gmail.com>
Date: Sun, 13 Dec 2026 17:04:04 +0600
Message-Id: <179715984458.11373.18274489363318580442.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1797159847; l=664;
 i=siratul.islam@linux.dev; h=from:subject:message-id;
 bh=GhLGD3k8hrwnQDMLaunMTpFciG6jpCwFdooTIjlH5us=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAg+/WbDJbmZCHSQKMbMrWYNr61BdGVW
 3NQdfyhdtvQb5IAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QHem5QOWDaQ/MfPjTFAHk86YLrPeHi15TrCKPhg51txS9joPncAvT4/Gm2zsZav9yBLQHlo8SFJ
 oas2ApoFoBQI=
X-Developer-Key: i=siratul.islam@linux.dev; a=openssh;
 fpr=SHA256:4URYBhQs9vb0OrhRK81uLHzlUhHomCc1AVj7iJwN1OE

On Sun, 13 Dec 2026 10:49:37 +0000, Vineet Thakran <vineet789thakran@gmail.com> wrote:
> If regmap_bulk_read() fails, bma220_trigger_handler() returns IRQ_NONE
> without calling iio_trigger_notify_done(). The trigger's use_count then
> never drops back to zero, so iio_trigger_poll() and
> iio_trigger_poll_nested() ignore every later trigger event, and buffered
> capture stops after a single failed bus read.
> 
> Skip pushing the sample on error, but still notify the trigger and
> return IRQ_HANDLED, as the handler did before the conversion to regmap.
> 
> [...]

Reviewed-by: Siratul Islam <siratul.islam@linux.dev>

-- 
Best regards,
Sirat

