Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031114;
	b=szGXthFrgiaZv5ACu3TzAPKgnudWKRdp8JyABBvZSTswCSvsairPnOYWLteJDTL+Kp39
	 ag47WnfDaUZH8ilHMkV41ZVb3dsGCG+pAf/Om8F4DDd5BQsmn9H9dJwetB0dtUS3FZrPL
	 9XsjFqiPQyy7uoomPNBxiVBMNnT2LlWxMdX4sFLR5cK0HiefQyH5CsAmVXhaPdUk10At1
	 LzuMUjS9Idf1Lpv3jtHBN4zYDEHRi7TQjFmEb5PDqY0RBtf/eYAzmb4zaOK8meKuG92Vh
	 9lmK3T+jRQmjwRA19SudbXPn5l5DQY/IKsQazNSqY7P56g/dm3cjZ0t2UUKqYcPhufg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=o68EvH7CLi/bf4dj9icoB30qnj7lmCowAEev6I63dEw=;
	b=vXDtSH9uKUF6fJ0LprtCITmfu74GxGh6VOTaXPvNz/ANdIQYK289op2tNj2bSQoSu8lm
	 U2mIQifNczCKab1K2UGkqhvz/eZCN0PEfHpk1Ub2T+aebnOhae+dF9AJ5OcAFoGILKHEZ
	 /ug6KMvD5cCSHhugkcaNTkzY+HOf8/ziuyvpNKbfm0RSE6/TTEVANi50K+5qdEgo7BGRY
	 sxZesY/x8Zlno07gKKuGlIaZLRXOw6sDeUxv20Hp2l0j6GG+DebHjfgSz/85ONHFGYNmB
	 kyTj/gYws6BwAOIB9V/KLBo9R4QAbXOtcRGtpcEAVOxoclOtp3i8iBaJTaAADjkvvkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AkU9euNF;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 505C0606A333
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 13:05:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 505C0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AkU9euNF
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce1a8387e58so1641505a12.0
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 05:05:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798031114; x=1798635914; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=o68EvH7CLi/bf4dj9icoB30qnj7lmCowAEev6I63dEw=;
        b=AkU9euNFisFrbmUE8cLRYDo57+hyDOp6+C+QPoBcj/AFW3qBk4t9QdQkbm3ihLwD8A
         dSSF9m6yT/P4JnEqIuUP7YKfbI2UgLyS9SgJR5AdVm4UduJJl9jRLj8y9pvP+uwFsJNW
         1K+YpEyi225bWP50JILOiAmiTNBH/UtibALVC3d+3zKLGA+KAbZXxiLpKMnOypW0AZBi
         B+wJGUhS1zAQ+/rljCmjXjMi4S1TOhUNFz2k8JVY5RnIDEctPwBkKgtJX9kz85BMV2dI
         d7COneie4M+q2aWwRm7vlH07tandRK9Mz96kcNYhWuVOF9zTE3StZXwU7x9bn/nwK+YS
         jNpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798031114; x=1798635914;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o68EvH7CLi/bf4dj9icoB30qnj7lmCowAEev6I63dEw=;
        b=lYC/KJocGvjhjtC/8piU5MfjhA1zS04yIrZRdV377kh2fupYGeBTUNRQ6haMHidfyc
         qEOPxUfPDBcLtff/Z7wQ43Wvb+m1GdqEd3RBigdnf6LJ7d90vMmHBNNIOrCZPD9lSF5W
         /O26+9kzV9Rcwk7jP8h/wTzno1vtDWzosKhWqfuAT/jFPMXvzN/CmAuYsAjh1eqmJoYx
         fJ1dajzDWwmUlzKZqSASMERNVD2AB3guSfEakI8nOxbx7XO/lMoj+fF67eLYIXeHpZKL
         MbOaubMyRRT1yROPnw1aAaY0lBr5qG43wKZBVdMg/PxlPwW796o6hq8zW0Voy+Y/ovVD
         jnCg==
X-Forwarded-Encrypted: i=1; AL+hErEcEOsHaLPvSnA0tO4gp5xFHOMlX9fhzfOLIWVdjuh9fE46XeV7w3TEoAI+xzCRskitYHykZv4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/YFB6+bp1wPtj9GVYlu3Ff+Yx2XRW2VSaOj3beeibpDMwBZB0
	/e9q1MqDoBUhkEWX21bzF1pjTQfBReC4IR+MAM3NBpXfW/Pww3w5IfTt
X-Gm-Gg: AZFdTZdc9Ti2XH5g3LJeGFaZpviFQslgAxVq9Dupw3b5hlcDXZfDl0G2IWdCy8n63Jy
	WoZ4QLGNA1pcWgU8NGnFFLaXlY8wJuij+YZXRGtChvX1I89baOMMdp8hi8mX1s6bNc6BPellB6X
	gWq0zGz7/jkx/vECYIIxSqTjXykmfp1smV/OfiDn42FaEs7cW4LTl4n2v00jT2sJFI0aW6DpfJf
	bCN+W87zVaqrt5Xz+BHHqz5g/a6dO4reJwdkfqHdO0TqD3QSdk8iVnPQ/kGypUBYYEN0eiiMQOS
	DYyKTXMBlYCQzGeXayhIRl4QTzu0IZdCil+WUhqlO6c9v/XqzuTT/uCIS5lUy2klGNtgLSKOHi7
	mPgr3v4h5N/x46WH+ECtXr+ofskN7wg/3J5kemXA3N0A6GmUEiKEpYV5CJ9b+LFXj/GjrIgQAiY
	zaaBnJAtpRZ9tHmMaKw838pt5xRd2Y6yIUuih8sk4iqj5siJewo/jY8whZX8eDWcORnckSHlhSo
	LuGR5+WOo+I/YteGnpgrKVjrVQOWVVg6PQFHvKSm9bzyGRz7RmLXiUMB8lG5PmO8kObdaC1Fj9M
	E69k136Hulw6BEey1WH/hm64T+cGuHUWxJ48ndgIdHP/CBjmXUxjCDFXAd4lGSlWO6bQuizIeAQ
	wM1kjBR7RbSxvv/1DEY1ahBqVofg1iXUoPDegxMUDirAMg4Ymy+zTwhI8HhlDUEPnhjU9JuLxSM
	R/88GMVo1tLK5vpc1OJwvqWxlzAXE1ICY=
X-Received: by 2002:a17:90b:3849:b0:3b9:582d:f5a7 with SMTP id 98e67ed59e1d1-3bbbb440e35mr5365767a91.17.1798031113630;
        Wed, 23 Dec 2026 05:05:13 -0800 (PST)
Received: from MSI ([182.10.71.65])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98db32f32sm13295343a91.2.2026.12.23.05.05.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:05:13 -0800 (PST)
From: Elvand Lie <elvandlie@gmail.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>,
	Hannes Reinecke <hare@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Elvand Lie <elvandlie@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] nvmet: make the DH-HMAC-CHAP keys in configfs readable by root only
Date: Wed, 23 Dec 2026 20:05:02 +0700
Message-ID: <20261223130502.1953-1-elvandlie@gmail.com>
X-Mailer: git-send-email 2.50.0.windows.1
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

The dhchap_key and dhchap_ctrl_key attributes of a host have mode 0644
and their show functions return the key. Any local user of the target
can read the keys of all hosts, and use them to connect as one of the
hosts or to pose as the target.

Use mode 0600. Writing the attributes was already limited to root and is
not changed.

Commit bbca7c312ab2 ("nvme: make the DH-HMAC-CHAP secret attributes
readable by root only") did the same on the host side.

Tested in QEMU: without this patch uid 65534 can read both keys, with it
only root can. dhchap_hash is still readable by everybody.

An AI assistant (Claude Code) was used to assist in finding this and to
write the patch.

Fixes: db1312dd9548 ("nvmet: implement basic In-Band Authentication")
Cc: <stable@vger.kernel.org> # 6.1.x: eae324ca6445: configfs: Add CONFIGFS_ATTR_PERM helper
Cc: <stable@vger.kernel.org> # 6.1.x
Signed-off-by: Elvand Lie <elvandlie@gmail.com>
---
This also applies to nvme-7.5. Hannes' series "nvmet-auth: parse dhchap
key from configfs attribute" (v12 10/11) changes the lines right above
and keeps mode 0644, so whoever comes second has a small conflict.

 drivers/nvme/target/configfs.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configfs.c
index 0e69aa2fd8c6..255b186b16cb 100644
--- a/drivers/nvme/target/configfs.c
+++ b/drivers/nvme/target/configfs.c
@@ -2263,7 +2263,7 @@ static ssize_t nvmet_host_dhchap_key_store(struct config_item *item,
 	return ret < 0 ? ret : count;
 }
 
-CONFIGFS_ATTR(nvmet_host_, dhchap_key);
+CONFIGFS_ATTR_PERM(nvmet_host_, dhchap_key, 0600);
 
 static ssize_t nvmet_host_dhchap_ctrl_key_show(struct config_item *item,
 		char *page)
@@ -2296,7 +2296,7 @@ static ssize_t nvmet_host_dhchap_ctrl_key_store(struct config_item *item,
 	return ret < 0 ? ret : count;
 }
 
-CONFIGFS_ATTR(nvmet_host_, dhchap_ctrl_key);
+CONFIGFS_ATTR_PERM(nvmet_host_, dhchap_ctrl_key, 0600);
 
 static ssize_t nvmet_host_dhchap_hash_show(struct config_item *item,
 		char *page)

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0

