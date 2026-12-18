Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590545;
	b=V2w9UzhCKLAAKb5tO00o8pU3rIeM1tZv1HDoyF/frYwSBR3RrZv4dPLIwsmtI8YasfbQ
	 qgqIw0/ORdb9SqKtfkC+a3w4yEIgt9ykzjKj15cafN2EufLh7PgouEfjzDCDJl7TpbH7N
	 VzjLpoXd3iaAaD2Vx/ad53C3T6goB/EThRXClhfsCzTQ0oChptIoaEyz5LjJee7ud+/t1
	 2X/9S0ayA59rbBvc9GvfKGzHKjQBFGlBnk8ZtgtDL0b8z3+sMKvbYu6DQgFm1cRMNtzIR
	 d4gfE/IdX3IUwXXE4os22A8APkAAa1gW6xqIAifBeDPoCg2e1vAGtSXwkMPunyEQklw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590545;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=jkU9OLYVtIDVb+vmUuhS2F5SGNsG34w7RcLKc6Xh53A=;
	b=nyvwMR5+pYB/IgYzFDyF6b4sJxGkbxRI508B5m5rcREYjMEjgSRPckGq9TtHxG4ciMV5
	 cRcLrFTl0mBHVB80beaCklLI1nHCCbj9BUzSsAGQ7NBxUpfPqTzNeealCTR4QBTlInQfm
	 bsCCmNTWOsEl9a+Gz90orFYKPY/luNby/K0SS8hz/B80+IGEJblRpm5CFp8vnQXP90xYx
	 yesexZJqCP7rY4/Rhk+AjK/W0oB9EIoiuBq2iaK2jQvPossbZpo1fAdGEkh0SxrK3TTd2
	 QpM9UYs9eWyugM+x4CGiMMg8zA5FKVhqcweGJGRndnG+rijqvY9c8tTpHrdUAlegqLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=A3NX51G7;
	arc=none smtp.remote-ip=95.215.58.201
Received: from mta1.migadu.com (out-201.mta1.migadu.com [95.215.58.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7C64606A32D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 10:42:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7C64606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=A3NX51G7
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=p/I6fw6F6EwM8Bz9kdNmPGJKMgMotuCbGW0dTJFGaZ4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797590542; v=1; x=1798195342;
 b=A3NX51G7ECyEGPZ3aaqVVTllmNLBO8BVc71Z8om7Zde/vEP1gyStWxZofirhLiB8m+/lykUz
 hrWENajh2YzieZmenxrN7f+BruZi4Vkb5dDR66JyR918LqzZ7rmc3SmENCBcXLxk9fgsPmEkH46
 u89KsE1nCmoZ0JnzHE8Ub6FU=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e3be3053104b22e2;
	Fri, 18 Dec 2026 10:42:21 +0000
X-Mizu-Trace-ID: e3be3053104b22e2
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
Subject: Re: [PATCH] iio: imu: inv_icm42600: select IIO_KFIFO_BUF
From: Siratul Islam <siratul.islam@linux.dev>
To: Batu Ada Tutkun <batuadatutkun@gmail.com>
Cc: Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261218101759.13255-1-batuadatutkun@gmail.com>
References: <20261218101759.13255-1-batuadatutkun@gmail.com>
Date: Fri, 18 Dec 2026 16:42:15 +0600
Message-Id: <179759053565.2638.8522030336002814306.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1797590538; l=542;
 i=siratul.islam@linux.dev; h=from:subject:message-id;
 bh=p/I6fw6F6EwM8Bz9kdNmPGJKMgMotuCbGW0dTJFGaZ4=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAg+/WbDJbmZCHSQKMbMrWYNr61BdGVW
 3NQdfyhdtvQb5IAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QDMiVifcxflRF34qNlWM+HVWKflxfOPQfCssss/jf3LiQlbtqe0FEeSgwdsGKnZQQA9kWIG+uMi
 jgCqtaQBY5AQ=
X-Developer-Key: i=siratul.islam@linux.dev; a=openssh;
 fpr=SHA256:4URYBhQs9vb0OrhRK81uLHzlUhHomCc1AVj7iJwN1OE

On Fri, 18 Dec 2026 13:17:59 +0300, Batu Ada Tutkun <batuadatutkun@gmail.com> wrote:
> The inv_icm42600 driver uses devm_iio_kfifo_buffer_setup_ext()
> but does not select IIO_KFIFO_BUF in Kconfig. This results in
> an undefined reference when IIO_KFIFO_BUF is disabled, or built
> as a module while the driver is built-in.
> 
> Select IIO_KFIFO_BUF from the shared INV_ICM42600 symbol to
> satisfy the dependency for both I2C and SPI.
> 
> [...]

Reviewed-by: Siratul Islam <siratul.islam@linux.dev>

-- 
Best regards,
Sirat

