Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326389;
	b=mOELuZ7KAiX0JW/DhsPEipRqZUxDZgHS8bk1YYmNFWjW0n4VwfjvTEYX3gh/op0llLcU
	 WzDCvqnS2T37SIEDD1Ek5CnmmXVVVJWrlL52BJwkZe78KW6gCtB7IpQrGE0LpYe2mqVON
	 GKYgBqpYpITYtUN909ifJVhaTMKJMlWgH8bL3UP4ZQMjLMxNlhApC4gHAA2FwUQDMzzQk
	 UlM8PfoqILpuh6RAV4WoQCz2A+ADWFcfs7Dxe7ozr98PW2ESJ655fRLyi1kP0tq9OgW21
	 bYZUNHo1DQvPsvY6pRZcxV69kfXUekXZBJ1fCxZgz/u9WkK67fxxKPBYg+4DTBeMd3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nEAQAYKE0/P8N/zcOlSCKunFAh5l0BQkLTONotEasgY=;
	b=gVteF007iFlvNUgM03MdgYiGNiaAmHIwG7ccDP+2sZ4Yf5mdHZn0dY9VMmB5TSxkpXtx
	 2Yy8S5f/dKghAF+1Z3bxxr4K4vtUBCjEOMVwXZ/HfOM8u4WvajHYFXdDqNBjtCdnmWalR
	 TWbUazzp+AoTFyOtHHHPp2CRqCdFRRsAIuYzwf9Mf/RS3SS7IoIfa7LuT2ZCLcN3cmIzW
	 reu2jOPOVHD9M1hxG0CdezEOyo1cfrFonXbzqZVcYQQcqhrZz1QtWqpDEkXgvsau0YtYX
	 b0ULrCSiTTnZBA4PY/7K+oTewF/cQL9gdI7QyLTEGXtqUzAbTYF+ndZqK5Rt4RIbxPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SPRoG7nB;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97AE4606A329
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 23:06:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97AE4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SPRoG7nB
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5ffcf1681so5619075c88.1
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 15:06:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798326388; x=1798931188; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nEAQAYKE0/P8N/zcOlSCKunFAh5l0BQkLTONotEasgY=;
        b=SPRoG7nBocqJ9cSEXOwdqcVuWwYtW+Z+h8UdrNAYw1kWZjQevfzHDZfZzSW2R5l+BM
         gxJ+197Tj/pkTH+cWznZ+SB70mSy7OfX5eA1gn/4exvQtRJbHRadn3g7x+5zzU2a8jLf
         m6DqMduBLXpOpeswBQ7HHLkIE0Es6wFTyWEukqCqwbX08VzrpyWZoZRr9saaStCberHJ
         Z0eCzKq5aR6g0sROBAtZ715jqK49JhTY+b0dIyBngkr5tmt5z/wBoWD5pvWWVdIhSnTr
         ZPhmkB2rALr9VOtcgibWfVSsG80jmzitME4Pdx/wWdOFimWfYErgFJxr4Y9hSqjehVGC
         1RwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326388; x=1798931188;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nEAQAYKE0/P8N/zcOlSCKunFAh5l0BQkLTONotEasgY=;
        b=rO3lf4CrfkXVGF2yQ3nUZTypYzspF50OnhzWGnVZftMJxBdmA4DMUKnqvJDzRWfj+A
         eHxiY4c/tNpXObbKd1XMYA6piwjsyGtZqgnbDHcZTc/gLwoUFLf8aVK7LPEzI68lV0Eg
         xMUAyfh1geSWw6AbVYu0eqgnpMcKAGkivVWlhFryzrdG24+0gxKXD+XqX9u7t2R2TAcJ
         BtIJZuU1TXivag+pp8TlXFWP9aw8lnv4ggAbcy2mczI/67DcVeJUYK2egyL2xBX2zLdg
         unx79lf0zuVtQ4YwKTHdNq+/sGN+75Bu+s5cki53xIfmg8bWUTsEsyUjQ6OrpCaEZcnW
         h5ZQ==
X-Forwarded-Encrypted: i=1; AL+hErGnWzWD/9oYVnFotwGFjO1Nyv1oxgy53gia0Fz82GECWmxFhG63syHtLuWpwuxdjDIFPPT8c8U=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/RGTYW+Q5jsRN79ielAUOi2yIav9uMvMUReuLnVFrutpm4/mz
	o49Qgh94lhTRsO28XGBBHf5q/HMO7ssemTyw3+sFudGdt7r1oKJ9hvRx
X-Gm-Gg: AZFdTZcBZg1hh8GJaQGJEXfxucpa4S8fl8L6e0Q8dRnvWs6aYqqcuI4XWZlWlAWF7Ua
	+GuMlKR3bK4/a6RwOlqDg2Ht654UtemtwbPzgOVnDRzil2D7KTjQ3TVgRnZlMHZnX8VKV3KJWBe
	zBnttOwFYLUO6BzpDQFNAixCKrJOckR09A+Ub8mPxllpAwNkj7eA7DKdL+Jpgb1U6IVX7wwxp4z
	TTtQ74XBnyvLCbz/6f4WysCZbmsZSOyQ41TgkrJQUVFwNTV2haTMEF2NuYAV5ScEwhc2zM2gAMw
	tMustO/tcv6bCApLgZZzypFdh/OTNTxPMiq2/YcUX8voOI0woGacRI1hWsqT6XjPjxKZbDLnZJD
	CnWqwFHD1W97ZltRjwC+U6zdKBYik+HlfUEJNzzO5luEESLFtNT3ObysgmyUa2JhyVY/9OLVrJG
	NJz2yHsz6wY2e84qP4EvvWOjzcNYjpbCAOmCzfj8BmzZL6qPSLh2xG4of+S5RB8x7WYDAms7UyR
	Oqh39Hs9JiEsf8X6cozz3dzD2+9UIDQGpZC5PQCJfPVBWeTZPICVAxgbjzwz4kT022A/wDryHSR
	hkptab19SvED5bhdMwuiyyB8RgJst4hPm1pWhj2Ti2xH8vpQQRPPIxkNoHyZbHleRWInF6GG9pq
	lz9HaBkcwnn0zGXWoKKRDzZe4Th4IHMdg08uAag==
X-Received: by 2002:a05:701a:cc58:10b0:1b5:6e71:3f0b with SMTP id a92af1059eb24-1c9b8f0d488mr14039193c88.18.1798326387659;
        Sat, 26 Dec 2026 15:06:27 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm69495004c88.14.2026.12.26.15.06.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:06:26 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: linux-input@vger.kernel.org
Cc: Naor Livne <naorlivne@gmail.com>,
	lovekeshsolanki00@gmail.com,
	=?UTF-8?q?Istv=C3=A1n=20Bosznai?= <istvan@bosznai.hu>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Andrew Duggan <aduggan@synaptics.com>,
	Vincent Huang <vincent.huang@tw.synaptics.com>,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/4] Input: synaptics-rmi4 - do not write zero doze_holdoff in F01 config
Date: Sat, 26 Dec 2026 15:06:18 -0800
Message-ID: <20261226230621.1562985-2-dmitry.torokhov@gmail.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261226230621.1562985-1-dmitry.torokhov@gmail.com>
References: <20261226230621.1562985-1-dmitry.torokhov@gmail.com>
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

On ThinkPad T490 (LEN205b, TM3471-010) over RMI4/SMBus, short taps are
missed because rmi_f01_config() writes 0 to the doze holdoff register.
When platform data does not override doze_holdoff, rmi_f01_probe() reads
the register, which returns 0, and rmi_f01_config() later writes 0 back
to the hardware, overwriting firmware-internal holdoff state.

Skip writing the doze holdoff register in rmi_f01_config() when the
configured value is 0.

Fixes: 2b6a321da9a2 ("Input: synaptics-rmi4 - add support for Synaptics RMI4 devices")
Reported-by: Naor Livne <naorlivne@gmail.com>
Closes: https://lore.kernel.org/r/CA+zHp_bnBpWbnU3nhFQYvubbAG58XDy+sfUP3DLJpJEYGcjxwQ@mail.gmail.com
Tested-by: Naor Livne <naorlivne@gmail.com>
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/input/rmi4/rmi_f01.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/input/rmi4/rmi_f01.c b/drivers/input/rmi4/rmi_f01.c
index 7d7ed463f74e..8871f85437c4 100644
--- a/drivers/input/rmi4/rmi_f01.c
+++ b/drivers/input/rmi4/rmi_f01.c
@@ -615,7 +615,8 @@ static int rmi_f01_config(struct rmi_function *fn)
 		}
 	}
 
-	if (f01->properties.has_adjustable_doze_holdoff) {
+	if (f01->properties.has_adjustable_doze_holdoff &&
+	    f01->device_control.doze_holdoff) {
 		error = rmi_write(fn->rmi_dev, f01->doze_holdoff_addr,
 				  f01->device_control.doze_holdoff);
 		if (error) {
-- 
2.98.0.rc2.307.g244b56dba8-goog

