Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796195106;
	b=DhaOnrzALWFZOypH5/3Pf6Z81i9wVQtlwZItq7rYpO1keUW/UYwgRxEa3TBpNaJZPAtd
	 JTikOO7XnEqTzWKTXrRPrebOy1HnXcs9wzMX668t98fwpQ1I9IvQPmWPpli9zGHClKEq4
	 L31vEH0s6VYHBxeKXLqQehnjea3ONny0RrGPf5ljixEVAZtbvL3Z6ejxjOnObv/FS9xt9
	 YDGHNY8ictdfmAwqFSom33ctjXTV5450Ka2peggktAbqKfYQJsEH2+AMyD5B3i0jhkGEs
	 oQKltCfuShBDqQc2FCJBbYpe8J0wBJMYycbvYtOmcTPyeQIoiZ2yjo94KniGwpfl3kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KrsnAd7AmBRoebCTxX7FsLiREb0NQ6xvH0oVzpQ16qY=;
	b=YXzSxtBgiYbLnyfyZ2I0sxbYbTn0g+R1XN2lwklGvHb3PLKnKiFDUDjGgAClpLQEzb17
	 CuqlLh0a2E+DKHzPK2mLKEGhzyMqEgCaBVzdhZ7m+qeHHLOyGVu7BB0I3Y2tKA5T/ZzxN
	 zeLhiiQYXGCk0nm+w1b/Zc2k9BzcwwAhnkRUIXL1idPQnKVgz+JFtlRBmc+CKt3BfHFyH
	 AEBtunj0xjatBd69XVhuBJrQgU2K3slCeivpW2mBKAkh5lYm52yaXmNF4H0hHTw1N/Bni
	 f0Zj3nA2iO2TbFJQpVVsWYqw61c4S4uXUgkGFhfkxyYyqjaNRIipc+xnONlfNIyGykw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V+Nwu9fc;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 094E7606A32E
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 07:05:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 094E7606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V+Nwu9fc
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5b910c838so3072782c88.1
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 23:05:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796195105; x=1796799905; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KrsnAd7AmBRoebCTxX7FsLiREb0NQ6xvH0oVzpQ16qY=;
        b=V+Nwu9fc9saH5C7L5eG6+x8sRCNX8+cn7WIcfG6FqKHcbeu0UnGho2v7cN2X6gialq
         TeLSagThrOnSDF+rXiDxn7+hiRi3HxQ2o5Fxckn33J7ZEIORzgwHu3wuvFkzlG5q/48c
         bDHer/DEI5WjPxM62dL7xug4HPqGxkzIMTwPPnHkw5eI0pkLlbAdIAZ6xGr9OHYTNg70
         T84N5x0U617eL/7wPl/6vi6k189KPZTIl1IvyfkD6vzSip21r6AeKpC0o/my1wIV+tE3
         nrDhBY8Pk5WKv1mV8DNKYZKnTEy8FF0B/wghUQO9UQyszB35YzJw7006PoBTZnKkqYhX
         dFGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796195105; x=1796799905;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KrsnAd7AmBRoebCTxX7FsLiREb0NQ6xvH0oVzpQ16qY=;
        b=FQepVxljTQV2KqW9LEvl7kpOeo9rnnUT8A6Xn/17i+Yn2QCu31dhMMhK5u7DSJkXri
         AiU7HqLEZm+Hz/JZhdhTTacrl0CiyrCATo8QOjD6KlGuKSa4erfCqvBo1cNKWkNKhgW8
         T5sWqcdrF1HbHdIctploPP1f5mFy/VfqhmsYuiSBky1WJrOo9rIKv4FXZgtUySkFbp5a
         EO/19NOY1cV7tKlD/sHeqsnl+9e+rSc0P4PKAw2X1ULi8H19mZCJyPPNIC4jfyOh5YTV
         l6VjugbVI/aymt4ijQ9/sFyOizoN7FqVwK3aWeZPAIbe11H2GHWoaAIJqnrAPC85dcAs
         vUZw==
X-Forwarded-Encrypted: i=1; AL+hErEtLq026pJ0zXEX4LWj6Ubj43JXiZcg8L4DMndLdSYZTkEYS715hhKXATFPD9POMjspRr78JVg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8IDf58k0iagbKBgKn2xAC2xDsRauEbgqNrpHW8oqB6gbj7j5EL
	tBeQJLggPt9e1j8FtJDVlI5FQHK0RM1aEyrYvfoDqsPDT+GseOuozUur
X-Gm-Gg: AZFdTZe379YOQdY07JA0W1tAN6rsW55H91mzaL6Pc0B/b3zi0unYo9oLwlnoDZ5jE+r
	la/2jWF43/iRABysU6r3q2Dj7ezeYPDOgDjlfb1Jyn7ngxcfdCqh+IzQiAq61F2jUKFFFIPZCNv
	8zOCOkcSpxxS2CDcCdhw734gj9w9hjBnEBHe+t0bj+t6fCh3jOdywlS4NPEf5/c4zvrX6NpPVnk
	82i9RSp4x4/tz7PkKAbQe3NMQEVLYPg2XID9L+8jE6OplRpbzZsFN04tW99oubibWa8Wo3n4G1g
	pTRRJIuuym33seffKJuk/2BwnyJBvuBjO6NexBWhKRS88U/FJhotJVerrHDSHXxDY6Nj2aVKQSr
	bYP4JX1zirAEK2Tr8Rbt2wyLlTSG3YYGhmZhocpIyV/cWUNrdm9F3fwwAduWeQKCmwuPPhaoKRH
	ZaKv5OH0vtf4uIlp7iB7U9N0aqbNijs1ewPSL5Z3gMF6RLEQP/0HmrkWLQBcSewzpnV7ghxx+9d
	RTasMJ1LTltg3RcJE4JF7YdVZyAwAaWcHwr2wLG7xq5Q6wV7zr+Ba1pSOs1H+Nv7kRMd1VYP+e5
	y9wdKvMJfEiXXfMQVKYWPNAnSG2U0HEyAg89XTbYBRQDjx2LZ4cLN2u5UaHuY0fZRWTZXPnPiBo
	=
X-Received: by 2002:a05:7022:6985:b0:1af:16c4:d06b with SMTP id a92af1059eb24-1b55686d5c1mr51609129c88.10.1796195104921;
        Tue, 01 Dec 2026 23:05:04 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c3052sm89425931c88.1.2026.12.01.23.05.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:05:04 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Clemens Ladisch <clemens@ladisch.de>,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 3/4] ALSA: oxfw: bound the stream format entries to the response length
Date: Wed,  2 Dec 2026 15:04:51 +0800
Message-Id: <20261202070452.732525-4-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202070452.732525-1-maoyixie.tju@gmail.com>
References: <20261202070452.732525-1-maoyixie.tju@gmail.com>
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

snd_oxfw_stream_parse_format() takes the number of two-byte entries of
a stream format from format[4] and never sees the length of the
response. A count of 254 or 255 can read past the 512-byte response
buffer. An accepted format is copied into a buffer of the response
length and parsed again later. A count that needs more than that length
reads past the copy.

Check the entries of an AM824 compound format against the response
length at discovery, before the format is parsed and cached. The cached
formats need no later check.

Found with a CodeQL-based static analysis tool. Reproduced in a
userspace harness under AddressSanitizer. Not tested on hardware.

Fixes: 5cd1d3f47a63 ("ALSA: oxfw: Change the way to make PCM rules/constraints")
Suggested-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: stable@vger.kernel.org
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
I used an LLM to help write the harness and this patch.

v3: Check at discovery and drop the stored lengths (Takashi Sakamoto).
v2: Move the check into snd_oxfw_stream_parse_format()
    (Takashi Sakamoto).

 sound/firewire/oxfw/oxfw-stream.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/sound/firewire/oxfw/oxfw-stream.c b/sound/firewire/oxfw/oxfw-stream.c
index 5e36d7153a7b..858f4b8a4656 100644
--- a/sound/firewire/oxfw/oxfw-stream.c
+++ b/sound/firewire/oxfw/oxfw-stream.c
@@ -662,6 +662,13 @@ assume_stream_formats(struct snd_oxfw *oxfw, enum avc_general_plug_dir dir,
 		*len = 7;
 	}
 
+	/* The entries of AM824 compound should be within the response. */
+	if (buf[0] == 0x90 && buf[1] == 0x40 &&
+	    (*len < 5 || *len < 5 + buf[4] * 2)) {
+		err = -EIO;
+		goto end;
+	}
+
 	/* parse and set stream format */
 	eid = 0;
 	err = snd_oxfw_stream_parse_format(buf, &formation);
@@ -745,6 +752,13 @@ static int fill_stream_formats(struct snd_oxfw *oxfw,
 			break;
 		}
 
+		/* The entries of AM824 compound should be within the response. */
+		if (buf[0] == 0x90 && buf[1] == 0x40 &&
+		    (len < 5 || len < 5 + buf[4] * 2)) {
+			err = -EIO;
+			break;
+		}
+
 		/* parse and set stream format */
 		err = snd_oxfw_stream_parse_format(buf, &dummy);
 		if (err < 0)
-- 
2.34.1

