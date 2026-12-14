Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270584;
	b=GZNmvxKcc6qJbFkqQkZF/wGqsW34xFYV5KiDUxJmZddr+R1WCz87eayHcjAxckZIvWJz
	 FSOUA/hIEfKdUlsCSs0KsOp+ecwYfSluYlwdnVZM87834scku8MMyGi5kWO6+UA5Zfimg
	 kwFmPrb5PQ4FDsSHGBdm/VSc8AyUx6Cky/kHLeRYI52hF67i4dB1LW1IHKxIxiFldegYy
	 BR3369Pv8kGaGAKx62/GI3JVTLP6XUWo1uHqVN+O3RMkEI2eELMTlKOv4m3/DteI4SFG+
	 xNrEUYhFzXww0prWlbEHa2drpPs5bQjVbnE/Qyj20MjIXXCDq/88ojgjYNHsTZspd+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=HXZs72Is4EfP4kaEt59PVJpLYfEmdIH8WjGUhGkq34o=;
	b=qZgowY5CO0qfdcSE5n16CHOth5LQKSeZVXPLoXoCprUfuxhP7FpzehAO0+PrUzQrLkW/
	 2FlroPRQEH6T3RmIIsiSa71RqPSilw5V/RlCgUakwBXTlbHcDmXvJXeHdV8wY8vtF80dU
	 nntIwnw0vU4am8rWC7qvl5XwfOuKHeE/68wDpW8uezWnJLF4y10nusRrOUnazwRQDB54d
	 /lnsTqOQEPNzg0Ue1gh22umxr6xKBjoQAVKc6XVn+w2YLQtYRVn1qFbkx5t0AeC1H5+Er
	 paWTQXaVhAJG1J1rc5pQggHH7NXF04UMmfoGAGhdG3rY8XY8B+DXak+kTbWvTUfQM/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cyYYWDBV;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B858606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 17:49:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B858606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cyYYWDBV
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c55e81a5ecbso431996466b.3
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 09:49:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797270583; x=1797875383; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HXZs72Is4EfP4kaEt59PVJpLYfEmdIH8WjGUhGkq34o=;
        b=cyYYWDBVDxvm92EaSqS9CNpkkiLnJKQ5oWJzLa5XRv5jvrT4u3Lu5dehX0HVI3zNtH
         9QVrN09henuK+SRJR9cgZkY2/jmzx4zDi8nieGOB/S62LSR7WGo4QLpCRMdGNinH22G3
         JzabLOs1k/gTJBsJ2BGg/PucM3495fnjGbRKMorhnOMdw7BbbuFXzWuEJnMpFRzLJGQ+
         OL1u10xtoelzMbhrBXIpN1PodUEps2pzTZGHjpS0A9Nli8NUb5IUuYpDo+1m2/RDJOB6
         E26XNPmpdl4n88wLpGdqfyfBEn5/2nsQrZxVX3kIUfCwwYDkax26m3q26jcEoMTG2sKK
         mmDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797270583; x=1797875383;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HXZs72Is4EfP4kaEt59PVJpLYfEmdIH8WjGUhGkq34o=;
        b=U/iKIDzA0wht4+Cl9enLuYo4J4giKUjmCcPo8xOWBcLWKGzIt9BwHZrvyR4mIxyjap
         Cig0H6chqXz+kPPmNVQnD6KXo5v4SvJW8SkT0jAKrrstR/N6z5/FmryksIiRO/aPyCXR
         4Mj8jUcDCpWjHTrT40rLRlxSXMwXEIG1d7cnjGh7qUBypK9rlUBhpY19+OMVSvJ/4zn/
         6IT8m5volT3sTPttHTpse+tTNYzlQx3q7gjg1WYaeCONn65ryEG6fpUjIJcqGerNBVAb
         fjy+vr0ajLeMTSqqQlgZqdqea9JuVwNoObSbk5zpk4ffvf7AFnSZH10jA3isfoXcSZoo
         iunA==
X-Forwarded-Encrypted: i=1; AL+hErERHmmwGE4ibConPRuJMWh2Q38mR6XwjURsb8xEarKItOWjFYCoaTIPCc/B9A6T4VRGuv12xb8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQN6jJfIMpIFYSWqqemmZkT12u6ryLJ83VYX2X1faSP7JHVyr2
	3lXqQe25oHIUpLNmRSVJ1TmTrMBOtUirjGn4ArmbNWon2a/K/59L5CBS
X-Gm-Gg: AZFdTZd42T48Kl1PJdcF5AcQhByvWDb2WX+6MklwltjaKIIKK/zZikZkO2dOZXMdZB3
	hw7TDfBVnjMmsylPlQZKjKnXU8goaLo+sYCk00/VWCdFM1HkYyOpO4bDVLsn167LN8D7FqV/TC9
	95dxQV31rYlmFoRiHUwNcTL3DOniz1PEdG/7sw3Pb6bVAQhicRD6yiG58QRrS9BTVaU0LQCoHXL
	uTnZAqSKyW22w6qenzwEIllmiuBsUjhqi7uqvuGhL/4v0hRtKvqVNllqIAd8rIPoiCNLmWIFswF
	O85nE2j+eK56oPYUFP7Pg/XOE3N46fkcsQ94navUaLSVDg9gFrfdDQMc/l9h3mvsxZaRlabdmRZ
	2vf9c4s4IMXElUaaaLuNbONkvqY6zEqfUh4aKoBSE/C+9tnfKDGM44RyU6JezODAW0x217epNA6
	tEXmpmrri9v7/d0BWfwf9TY7PUfSDvBf2tfQc1pZ4ySUi09LMOA1KIOFu05jP2GcNVN36H9cevO
	8kmPbPPbVrCVaTJ/2okDbVjWo056gYW3zYnls+kbPgQX5ViaO3VuxSWZ1MMMn9APppxvJ2zmR5l
	gKde7A/aiZux9O3qQXer1lP0UWmzcbLc3SIk
X-Received: by 2002:a17:907:d046:b0:c55:53cc:a871 with SMTP id a640c23a62f3a-c55f39aaf48mr457692666b.35.1797270582771;
        Mon, 14 Dec 2026 09:49:42 -0800 (PST)
Received: from [127.0.1.1] ([2a01:799:3a1:9700:e611:a93c:861:3d92])
        by smtp.googlemail.com with ESMTPSA id a640c23a62f3a-c56017a3e86sm208184666b.31.2026.12.14.09.49.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:49:42 -0800 (PST)
Sender: Torstein Eide <torsteine@gmail.com>
From: Torstein Eide <torsteine+linux@gmail.com>
Date: Mon, 14 Dec 2026 18:49:28 +0100
Subject: [PATCH 3/4] bcache: compare the congestion threshold as unsigned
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
Message-Id: <20261214-bcache-fixes-v1-3-03ff58036674@gmail.com>
References: <20261214-bcache-fixes-v1-0-03ff58036674@gmail.com>
In-Reply-To: <20261214-bcache-fixes-v1-0-03ff58036674@gmail.com>
To: Coly Li <colyli@fygo.io>, Kent Overstreet <kent.overstreet@linux.dev>
Cc: Jens Axboe <axboe@kernel.dk>, Michael Lyle <mlyle@lyle.org>, 
 linux-bcache@vger.kernel.org, stable@vger.kernel.org, 
 Torstein Eide <torsteine+linux@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1797270577; l=1281;
 i=torsteine+linux@gmail.com; s=default; h=from:subject:message-id;
 bh=B2GoHxSiuYuIRGtrE44HAdtE2xrQXcDf83zbEt0kvYo=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgsfpyQ6/6xYu5ckCOVCuyVpNp+JWsW
 +06rv7xdGhnfB0AAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QLW1RSYIBhnLo3qDj58tpoDJwRD77qz/+UivVMuQOuzwT250v/iuQKi7PwiP3GO7vv9b1QnS+vQ
 EAnzh7BSm3gM=
X-Developer-Key: i=torsteine+linux@gmail.com; a=openssh;
 fpr=SHA256:DggMlMJPRKf/Qor1XZYXI/W6wDjoRHLgBF+kDBvUizg

bch_bbio_count_io_errors() compares the I/O time with
"us > (int) threshold".

Commit f54478c6e226
("bcache: fix input integer overflow of congested threshold") lets
sysfs accept the congestion thresholds up to UINT_MAX.

A threshold above INT_MAX becomes negative after the cast.

Each cache I/O then counts as slow, and the cache set stays
congested. That is the opposite of what a large threshold asks for.

Compare as unsigned. A negative time (the clock is behind on the
completing CPU) is never slow.

Fixes: cafe56359144 ("bcache: A block layer cache")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Torstein Eide <torsteine+linux@gmail.com>
---
 drivers/md/bcache/io.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/md/bcache/io.c b/drivers/md/bcache/io.c
index 2386d08bf4e4..01b61488759e 100644
--- a/drivers/md/bcache/io.c
+++ b/drivers/md/bcache/io.c
@@ -149,7 +149,7 @@ void bch_bbio_count_io_errors(struct cache_set *c, struct bio *bio,
 		int us = t - b->submit_time_us;
 		int congested = atomic_read(&c->congested);
 
-		if (us > (int) threshold) {
+		if (us > 0 && (unsigned int)us > threshold) {
 			int ms = us / 1024;
 
 			c->congested_last_us = t;

-- 
2.53.0

