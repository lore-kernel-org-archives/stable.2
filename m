Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721185;
	b=DpXhvU8s6lmmolAEwSwZZMyRt8yoChUTWqgLdbbH6U5ywkj34qHLs3S+eAc9hcUVgtNu
	 PxVjJPRmwyosd5Gquv84j3X89pbAph78jepLyo0qPJexiaadf5Mlg4V+9wSuYn/YLWkhP
	 /AK6kE12VxTrm1V9/pzMRrrOJRPHJUrdw2jJUvv5HqyMFP4fc9prFvHnOczpTg4Acis5d
	 sze8TssD+snVLy8Wjm2Et3vb4Lluo4aJ0K8eyv/VSTwmms5QStLpAxDvMR0kVbGFUNbaK
	 9qu7VSkdE4xRBL+eeQ0FYjkLn0lWL1wqclXRV0k/yw9GETox3JI3NWsqz5yua5/3XFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xZ8zXiRTsakv5nF/l4a+Q2Ima9JX8Cdbds6TkLFhJDM=;
	b=pz7ZrD/m3OtxITRZGD2vr+1Wld+6a95CybBhLUSpbu5PQZ6fJOe+pIGBc8A5jhS//qWn
	 ECd4fRQAhrFVOxa9mpHFXmOthCU850M2ogIRCgdS9dyfrDsTKX7rQabwDlhacEJ8BFLEx
	 3KE1185TZ/d+8PqOUVWREsexgmc7hqF+yChpMqpniyEEnZA6M5LFNBtF4zMUadhHEZ4F5
	 7LgELhYlchqRLU1dgPCSTPGPg6L9wHYKrRtxA1j7YvdCJgrGWu4lWrf0r/ka0DcMBNaqb
	 oh96iC/DQMK5U1BTC+EHRzpH2E8xDbyD+Snmk6uG44xnf5GnMZM2PKUiamTLxKKOYww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o52xEcox;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F11F1606A688
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 12:46:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F11F1606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o52xEcox
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c598e3634b5so1367611866b.1
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 04:46:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721183; x=1799325983; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xZ8zXiRTsakv5nF/l4a+Q2Ima9JX8Cdbds6TkLFhJDM=;
        b=o52xEcoxJZ4PmpfVsIYWbeHhYwiDbeq7rL5DFvwsuMGmCkynkun/DQKrtKgcs0dXfo
         iIT9uODYW8iKtHRxHsky2EPhSTCYrjHQ7qLa/0RL3p1p3A9qahKXyCiqEbky7VL1Mx5v
         QoWM16iA+aI4sbER9gl2mwVY3PlbGVivi2psRueKozJ+8X90kfEJHAFW7PikBEeSYoM2
         KtFPv9goEA8lH32SY+pVkyuRj9gHbdZhrjibE/9h1sTsOZyNlq6p54M5NlA1JC41g8p3
         coqssFgsN7OWySsX82ywhkjZl9hft67UAZ7HuNEeOddQpmEKnnQveG/3Ppwb5/oe2d1E
         5fMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721183; x=1799325983;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xZ8zXiRTsakv5nF/l4a+Q2Ima9JX8Cdbds6TkLFhJDM=;
        b=c3iSUG9DH5mJTBBlnAfdtIoxg/mnF7fMyiyL3tml99934CHAxvo7PD/B3ORAyjnny+
         +rRwj/H3nmK7Xj5cUoHHrgjL/8+ZyB3Dv0eV8D8SIjwCikdwL/pSal1bXBBTMm7zvFAH
         ieA096m/BG79MsasXtPCliK6Ti9fDTc50BhxAJafW2HqtJ8J1kLn66QSi94GWXvY3FUS
         pq0JFrvq41PJ9k1WEVFEWIg/jsgZIr4Rz9C7Vt0cGUKJDpEpcKfUg1Yeb5FGMTHhmm2R
         uZi9lkJm4Ne+2Vb3ounkOY5q/TGyFgx+pmZSn0TQLU5mKFDyuzgkkAzFzrhTZ6fJ9MNj
         BgAw==
X-Forwarded-Encrypted: i=1; AL+hErFmx7SsdDTQmt0CunjAfHg5D54vC0TaAEcnVjABSYZO5tGGo6Pka1Kgm21l5x98uzhhnq3Bed4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsh3XZB7eYbXObIm5xetjIm76pir32ybDReYhZoMXJTCw+e/8e
	gkKwIQrCfehCW7Xs+Kq3XZL9qXWou8Q8o1LoTVFEJ+i0bvnaWngHKMA6
X-Gm-Gg: AZFdTZf8qZK8WhhlqMT8WtzOH5zceKZHbdBHq0O74XLPRtYki/5xF1qxLx26TnKVNIx
	i6mmcOylulYRBBtYBuIcyYmPyW1/CMc0R1u5/KkLxoG1Akc92mteQ+mYZmVN0WFTH7qGnSKY9cT
	1DdSr9Im3Dm9ZllnF2UGPSYBDpVtnmxWxb+T1g/TUT12ZHB/QCFRncYvOmLM0/ANHbpUNpdA9tH
	eKOmWGa/o3lnT9gEsWmDxN8A/KuzfXQVnOKj9eqzL+yxKooTrj8lzAnhkhnkVPj7aJ5O7nofk5u
	xgEwFQBWTAAe0y1YkBhz0vJCc7b9npepTMLsuNq2ul1anyiuMd4c37MgENmet8pONnDgya10w46
	yUEYc7OPt3TNK1Dvn5YzoAgBPG4V7/PnlMDa2x7SrOqy9WPt+oSpgzVEmXcIK+e/gr/2hk+xUS8
	85YmpOjYl5mHPf+p0hC0hErgi4CdtYh1raU3mgqO+2yCtijsVpAvfHBU/HYZk/cOxj3DbBrM9rx
	5obCRkFQUskjGZ3dhdAjVQS/JS9SgAZ0OZbhSWEEHCsv/FMNlBpuNJ4mceK97TfNdllXIKEPzlQ
	bv5tGsHXx02b74wMe9Fjc3VKAieGmqDgjOeuFWhlCSoPOpfvMdzIza7eNLpNd7SlMHh8S5wfrb9
	QkjEoSw8bicHXOHvXLFkWDhzTA5+CuQ6LTiTamw==
X-Received: by 2002:a17:907:d643:b0:c50:52b4:eb04 with SMTP id a640c23a62f3a-c59ea7f87bfmr1875668066b.16.1798721183235;
        Thu, 31 Dec 2026 04:46:23 -0800 (PST)
Received: from buildhost.darklands.se ([2001:9b1:ff:d701:51eb:176f:63d9:53f8])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6374basm1076528966b.63.2026.12.31.04.46.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:46:22 -0800 (PST)
From: Magnus Lindholm <linmag7@gmail.com>
To: richard.henderson@linaro.org,
	mattst88@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-alpha@vger.kernel.org,
	linux-hardening@vger.kernel.org
Cc: linmag7@gmail.com,
	kees@kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/8] alpha: fix strncat() termination at quadword boundaries on EV67
Date: Thu, 31 Dec 2026 13:45:23 +0100
Message-ID: <20261231124614.1639465-2-linmag7@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261231124614.1639465-1-linmag7@gmail.com>
References: <20261231124614.1639465-1-linmag7@gmail.com>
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

When strncat() exhausts the count at the last byte of a quadword,
it must clear the first byte of the next quadword.  __stxncpy returns
an address in $16 that still has the low bits of the append pointer.
Unlike stq_u, stb uses those bits, so storing at 8($16) can leave the
result unterminated and clear a later byte instead.

For example, appending one byte to "abc" at offset four in a
quadword puts the appended byte at offset seven. The byte store
then lands seven bytes past the intended terminator.

Clear the low three address bits before the byte store. Use one of
the existing nop slots, keeping the code size and the other paths
unchanged.

The source need not be truncated.  Appending "d" with a count of one
uses the whole count even though the source fits. I know of no
production caller in the tree that triggers this on EV67.

A new string_kunit test, added separately, fails without this fix and
passes with it on a DP264 EV67 kernel under QEMU. On an AlphaServer
ES40, a userspace harness running the kernel code went from 57,344
mismatches to none in 788,480 strncat() checks.

OpenAI Codex assisted with the diagnosis and testing.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Magnus Lindholm <linmag7@gmail.com>
---
 arch/alpha/lib/ev67-strncat.S | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/alpha/lib/ev67-strncat.S b/arch/alpha/lib/ev67-strncat.S
index 8f313233e3a7..6c52d2a66ab6 100644
--- a/arch/alpha/lib/ev67-strncat.S
+++ b/arch/alpha/lib/ev67-strncat.S
@@ -81,9 +81,9 @@ $found:	cttz	$2, $3		# U0 :
 	ret			# L0 :
 
 1:	/* Here we must clear the first byte of the next DST word */
+	andnot	$16, 7, $16	# E : __stxncpy can leave $16 unaligned
 	stb	$31, 8($16)	# L :
 	nop			# E :
-	nop			# E :
 	ret			# L0 :
 
 $zerocount:
