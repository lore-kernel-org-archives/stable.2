Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796525330;
	b=QFkwkN5PHHXxnp3LR46Tl1K+fJjnNCu4i4T18CTvN/Bu9Uix3l8fm9Hwtw62wi7WP9NA
	 9nhVZdk555fUNOLIOdPI39LOX4LSrYbSm/ipmfKxY6UK8ow8qCaZT3kmUAwXp00SwRzix
	 78ydq/e4Vld0lVGPBwm9kf4Vp1hhqcJwSXQUOSFZPDRZC4fL9fmGS4UFFfDKIKU/aN7KL
	 EFBLSPLvj6knpWGISJs6eaes5n0m3WGfNAiS+L4ULk+Lc5DmmFV5VRCe1GU8k3Eem1T3D
	 6p/MTlzfHZHHnclpxUbl0uWPPpbbhhil0dxUNV+qiOxV1s1LAMUcn5TJEPfjUbotKsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796525330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=80sfQGYEuA6OWvae2SJWhWA1R4UdRWta8Nu10YcL8N0=;
	b=Selsv+yLi06zpMQ/4UZzodjqOmY8EccrBR1us7qFm7YlkeTDhs5VhZjHxWxXf0mFGftt
	 Nx/mOA4tBJg1m7BBoGV2khjK+azJi1sZ20OAyQTC+rh+MBROjuvtaw1cddINxu3al4kNt
	 g3qZOv3NY8dOzBpo+LBIeb9/tWDdFzRVFrZlC+FWGrf308BF02vM2eGGp1rywJbLfs2f2
	 dQbiiRqpHyeyLm4cRVfREiP6KKtmI9nFrnnpDro24wq1RMROjUA6S6iA720RVx5KQ0od2
	 n8XnpfdQPQTEwpSzjQxOEst/H12HKkbn5qOx3pwrY/6INMzyn4TjzR08+UOAclu9nLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zeLNluKG;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A7BC606A322
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 02:48:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A7BC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zeLNluKG
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cded697ba49so937137a12.1
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 18:48:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796525329; x=1797130129; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=80sfQGYEuA6OWvae2SJWhWA1R4UdRWta8Nu10YcL8N0=;
        b=zeLNluKGSSfkMToijwVeOT2bH8y7qIm/POpoZPAnfxhEfrZJQ1PPm0cVhhcJq4BCW+
         vjC+o/MF5sWvIqG3vKwf4WxlswRyXIHMylBkVeATTphanXmO9ORdP8ahBAY9+lG6KKNA
         ALKqylDYFwEkk7fPHnd1+HYukMkYRPjXItA+vRNHkOw90KNcG8oeVR+UtyLPa6NIhKH7
         gSKlFUkhONZvnx7p81+4hUaBCvuhduDYacU9UCV5coQXzL5fH8NoX3f6rc9r6eUnBoT2
         yAl1NSWDhF8nuWaAtJx7/4pTFoGxMSoNQRVusi9YIZVJcLaZtDmLgJjRAc8WUgmza0jP
         oWBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796525329; x=1797130129;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=80sfQGYEuA6OWvae2SJWhWA1R4UdRWta8Nu10YcL8N0=;
        b=vm6pjzuO0utlDWS0bMa+r61HP/X2vy3DnNgHBWiCJ1zFCQKghkKzXO5IlH15O556+t
         o/2D761Jo/ghVH+nyxHBXgkNFd5ZXiclrEMCW7fcSDKlaldFaFNDoZfwbajN2OIX4fRz
         dndU8Xr7wdt1Ibu7czVaI6ohb1AdvUZb1zTKOQX42BjXzq+bpWb7mHZrmVkSutVd4y+j
         S1PKYjYNWzXXjlgsF/+gPOo5PwwrvhdxUt/UdM5/kahui2H1hnfTOLtV5iHzB0sDUBjS
         odutUkx1w79zj+Zz50dpFSVowgwMrSzz1aNlvlIV1aGX47OzusDkYastHvnr4y+QQelQ
         XQXw==
X-Forwarded-Encrypted: i=1; AL+hErFsZ785qBzur/IOUi6kCh/TCP5RZzndF+mQKNcA44UDBM+8CRFY714zpOl9wB+gyv5opU4QeuY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Z+Tb/rZJzPG0Yd9WbJinASJM2jv7L67PsGACS6FAv5sgxfrdX
	kM7dDcAZ7ECfccV0YP9uh0mrK+jaMUgI6mSOIybf016Rdn7daO9EWtSI
X-Gm-Gg: AZFdTZdsV3IpAilEfbJF8bLJ4obppOgl9Y3hF4DtnDzpIOZEfRSeNCy0EcIQaOtneJO
	EG7I0M/rRg9kKz64IT9EqbRvsQS7gDKri5F58WtOPdthOJiIEA7TuXik41KCdX+fWGZmWvf82mF
	FibWj6e8ziy2zyuGPQYOMBxZzd5gD14V3N1/UAdfkXRhlklnaxHFG8TsQbAQpOkUBWdGWuElgpQ
	daEGBgd3pgOpwNArc3+yZipuMmXk4tRk//SNHvSm58HmVo2+9zsWUum9Td+KSq+KfzA07v8SL4/
	3l0A7BIW3aQ8cSiKN2lNZJBHa8EIFgEHc1kxxaI02kVkCHtRSKw60AOcNmmv6KIrfBXJ1dPV/AA
	jvLj3mW5nL3/mi9tgP6LBXfDo/+Dj9SQtkrDuIwEX1pHEykBoxe3sV3Vsw95GkwbEBy33VjRVsg
	h1ImbZ6ifxr8UJIOlHLAlJMew3sb3Naew2GpD7RohMGbjqzekx5gKeLZNT+MokpyxzDfqNtAy/J
	OHhDthTUl8jt51JzkA11eC2zpbNBdI56ASD877d/kqOKU1ONO/fRL4zX1BK9ttM/rIo0uBxsWyg
	11Y6uPwGRTYct9lQ44MPu0jJhS371KMGijVwrWK/nSJ289VzXjSQvu+UOOREdxHwh6IexHHiyti
	79A==
X-Received: by 2002:a05:6a20:431b:b0:3eb:4b16:1afb with SMTP id adf61e73a8af0-4156241af35mr6976789637.56.1796525329430;
        Sat, 05 Dec 2026 18:48:49 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad4:154b::21f:db])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce14ac081c7sm37523a12.29.2026.12.05.18.48.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 18:48:47 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	rafael@kernel.org,
	Mark Brown <broonie@kernel.org>,
	Srinivas Kandagatla <srini@kernel.org>
Cc: Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	dri-devel@lists.freedesktop.org,
	driver-core@lists.linux.dev,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 1/2] component: release match data on add failure
Date: Sun,  6 Dec 2026 10:48:32 +0800
Message-ID: <20261206024833.37825-2-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261206024833.37825-1-zhiqizhangg@gmail.com>
References: <20261206024833.37825-1-zhiqizhangg@gmail.com>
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

component_match_add_release() transfers ownership of compare_data to the
component core so the release callback can drop it when the match list is
destroyed.

If __component_match_add() fails to allocate the match list or grow its
match array, no entry is recorded and the release callback is never run.
Later add calls after matchptr already holds an ERR_PTR have the same
problem, because callers batch matches through void helpers and have no
return value to act on.

The stored ERR_PTR can also be passed to component_master_add_with_match(),
which dereferences match->num before returning an error.

Release the compare data on add failure and make
component_master_add_with_match() return the stored error when it receives
an ERR_PTR match list.

Fixes: ce657b1cddf1 ("component: add support for releasing match data")
Cc: stable@vger.kernel.org
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
 drivers/base/component.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/drivers/base/component.c b/drivers/base/component.c
index 655d68deb5..6b84ce9581 100644
--- a/drivers/base/component.c
+++ b/drivers/base/component.c
@@ -356,6 +356,14 @@ static void devm_component_match_release(struct device *parent, void *res)
 	kfree(match->compare);
 }
 
+static void component_match_release(struct device *parent,
+				    void (*release)(struct device *, void *),
+				    void *compare_data)
+{
+	if (release)
+		release(parent, compare_data);
+}
+
 static int component_match_realloc(struct component_match *match, size_t num)
 {
 	struct component_match_array *new;
@@ -387,13 +395,16 @@ static void __component_match_add(struct device *parent,
 {
 	struct component_match *match = *matchptr;
 
-	if (IS_ERR(match))
+	if (IS_ERR(match)) {
+		component_match_release(parent, release, compare_data);
 		return;
+	}
 
 	if (!match) {
 		match = devres_alloc(devm_component_match_release,
 				     sizeof(*match), GFP_KERNEL);
 		if (!match) {
+			component_match_release(parent, release, compare_data);
 			*matchptr = ERR_PTR(-ENOMEM);
 			return;
 		}
@@ -409,6 +420,7 @@ static void __component_match_add(struct device *parent,
 
 		ret = component_match_realloc(match, new_size);
 		if (ret) {
+			component_match_release(parent, release, compare_data);
 			*matchptr = ERR_PTR(ret);
 			return;
 		}
@@ -516,6 +528,9 @@ int component_master_add_with_match(struct device *parent,
 	struct aggregate_device *adev;
 	int ret;
 
+	if (IS_ERR(match))
+		return PTR_ERR(match);
+
 	/* Reallocate the match array for its true size */
 	ret = component_match_realloc(match, match->num);
 	if (ret)
-- 
2.54.0 (Apple Git-157)

