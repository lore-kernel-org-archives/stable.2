Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271952;
	b=cVxVkaQPyc/p9USjWbfbDe1IGfjm/Brr3fBCu+cudLhL5KXT8atVJOxF4+7lZDQGkxa6
	 6PIeVuvd55YhQMI0XJSieUxw9uEnGlszbtbYzRcHxVzdmsIKSSX9OCyN9SbOs2El8N89X
	 uZxMBzPVq978KsHHGJbfF//Kl4r4KoWSkwHZ/rgjxJwVnEjfHAgjlkRbvjs5enAqEV5Nq
	 uTmbx14c5rgbYxH32VLDhLZ0vH3fTGc52WRMhHTpnWpgYcXOTyGymINVOyEdz3LO4Wx4J
	 y8FBjeJSvXjKe0WgxMWcI8H4NWLxFf6CYrS3Ez1oruw/atnxDxgbfxZv+Ba1FlhZ10Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Ysi6RrfKaE953CgkTAG8g5xpsaMEmN+E4/u6v4eboQ0=;
	b=KSxiyspNLqhMGy5mxZEMcHrhfT2im5xKlCQTOnV7H7pjpJgAg5gKIqDEiH+uRpTysIs+
	 aJa3ZY9p+kIDxHNIKLXl6n99FvIfmQY+Hr42ry2WsX0zbQQ7tleixTykZHqGgKFGxh3yi
	 PU5LWLfHP5tJ6gIlLu70odkywQdHL4ypqoiq9kyRKMwhR23RjmCH7U981CdM9pmBKAv9F
	 g2Wq10F6aE4eCkBdgStoCuta7zxNGz4hI5WMnHVNoFnKq6tXoOl37Fw3McwEcIoSIutkQ
	 /IJ/G5qChxLKqC132I3R84DXooDi+xcpgA0hmUCKzCD5Mq/Y4ITX40kRhZFaUb/Ps0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Dqnk4/e1";
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94E63606A31F
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 18:12:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94E63606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Dqnk4/e1
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-8642a91b400so5872728a34.3
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 10:12:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797271951; x=1797876751; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ysi6RrfKaE953CgkTAG8g5xpsaMEmN+E4/u6v4eboQ0=;
        b=Dqnk4/e1QlzA8JcryONUjph+yibhPeGExK9uGwRY7DZKkT9a5S7MNRG82fjonJKCWS
         4Lw+OAXT4OXp19hvhm+I1GntOxYL6rTvxnHCsJC8xngq/aLt/tAedHl/9spn9klMMVXE
         oVzdMZW8wh6Qa4qnbfV0v2a2ASQ5S6wcXrFe3ytj40OmvIMMsuuRArGLErIPCvJtZDFE
         cqk1yu01P+raOcGSjmAwn3p5+pumMtKo4VNRLB4Rq/MFQ8+nFyUHQbBJhmh8BDHOojGw
         i4xxUmVx5J5GKiGpxO7b1SICVg1NpZpHYN3cxyHEaTY+C5w8faVgKjiE605wfoEr3CdA
         Y3ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797271951; x=1797876751;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ysi6RrfKaE953CgkTAG8g5xpsaMEmN+E4/u6v4eboQ0=;
        b=EvrTFCuOHjHtQwctDd7nEsEANb+7a+0Y0H9qzc6nG/OPNJHulXzZwm60RVf8UJpTHI
         41e+BfAJIez83jnnFohuPd8EMR33fi7rOb+/mNgttmd5q5eoIogeU8xjSN6cGn5ct9eN
         lk9xLUlM4AlCKaX99nCPpOk3CURay0cWo6XdgUtrVZRo+fcjliI0+EdSLiZaDfGPpgW7
         WOJ1czzrIMwqWN7t4FII+iIp/2fVRxsGiNM6b8oFv0VLAOOfI7Po4E8BR4DEDvDh+vbC
         LOwQ6SLJigrP57aKz+vR4n/QeCrbdJ+Uu+2k08CxHrep7VK6H3jrjkMRhJifyJWFFmCQ
         keUA==
X-Forwarded-Encrypted: i=1; AL+hErEnysRVfVgXUF6eF05VfZSIH1kRBcjlCZg0zqqiAf6YxiHQnUc1qj5A7P3ceMKHjlaBYSsbcx0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/avVcpTnjnx22iPuJkYnzSLnYWJpnuyRtL9U5LDIWMYQTh08y9
	MU/x1VerTmAh0pd6rfh+chJUVc650TqtiZAsc/BKmjggko9gXztUiM/Kkplmqk21sshJHX0EUD2
	iQDCvDoP5mw==
X-Received: from oodz11.prod.google.com ([2002:a05:6820:c20b:b0:71b:7a0d:a879])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:3084:b0:71b:89ce:bb4b
 with SMTP id 006d021491bc7-71c5fc76808mr6232866eaf.88.1797271951216; Mon, 14
 Dec 2026 10:12:31 -0800 (PST)
Date: Mon, 14 Dec 2026 10:12:26 -0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214181226.525799-1-irogers@google.com>
Subject: [PATCH] drm/amd/display: Restore payload->reply on success in dce_aux_transfer_with_retries()
From: Ian Rogers <irogers@google.com>
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>, 
	Alex Deucher <alexander.deucher@amd.com>, 
	"=?UTF-8?q?Christian=20K=C3=B6nig?=" <christian.koenig@amd.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>
Cc: Rodrigo Siqueira <siqueira@igalia.com>, amd-gfx@lists.freedesktop.org, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When a caller passes `payload->reply == NULL` to
dce_aux_transfer_with_retries(), the function temporarily redirects
`payload->reply` to its local stack variable `reply` and sets
`payload_reply = false`. While the `fail:` path restores
`payload->reply = NULL`, the `return true` success path leaves
`payload->reply` pointing to the dead stack variable `reply` in the
caller-owned `struct aux_payload`.

Restore `payload->reply = NULL` when `!payload_reply` on the success
return path as well.

Fixes: 8ae5b1d78d4a ("drm/amd/display: Respect aux return values")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Rogers <irogers@google.com>
---
Found by GCC 15.2 (-Wdangling-pointer=2) on an x86_64 allyesconfig
build; Gemini helped audit the warning and draft the patch.

Verified in QEMU (x86_64 + KASAN/UBSAN) via a temporary KUnit harness
with a mocked dce_aux_transfer_raw() returning AUX_ACK: before the
patch, dce_aux_transfer_with_retries() returned true with payload->reply
still pointing to its dead stack variable (object_is_on_stack() ==
true); after the patch, payload->reply is restored to NULL.

 drivers/gpu/drm/amd/display/dc/dce/dce_aux.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/dc/dce/dce_aux.c b/drivers/gpu/drm/amd/display/dc/dce/dce_aux.c
index 4abf51c8ab52..ae959247b295 100644
--- a/drivers/gpu/drm/amd/display/dc/dce/dce_aux.c
+++ b/drivers/gpu/drm/amd/display/dc/dce/dce_aux.c
@@ -993,8 +993,11 @@ bool dce_aux_transfer_with_retries(struct ddc_service *ddc,
 					payload->write_status_update = true;
 					payload->length = 0;
 					udelay(300);
-				} else
+				} else {
+					if (!payload_reply)
+						payload->reply = NULL;
 					return true;
+				}
 			break;
 
 			case AUX_TRANSACTION_REPLY_AUX_DEFER:
-- 
2.56.1.987.g2ec0ab4260-goog

