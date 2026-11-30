Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063232;
	b=DMdb3t1X1UGd9k5/RRr8JKbdlrSkpoufH1Dg3ZuoxTd8y+ICn3CL1I+gtMVSgzkdznNb
	 wdO8gXVteWFN90m/Ym7kKNk9L/ikNlPmPLF6wb05dfUFnzvlb+fDYpfbGOf+7y6iqR7sE
	 GdWSQ+suoMUeA0s/fX/XAh63zNEibRDxf19VZ9pg/7jOhMlDKjM6QQqf+FeLxYkDaRK1t
	 CZIx1J7odt15teJ12cnhUzZPX3WoOzKcgC09wLbl0YtQTEiZx34voD9YtuEBE2S0onOxt
	 DDhuDtkTIGldz/SO4rf6Ieg3pVRwM6s5t/eVaYxHh28gNxWdc/DwOtT24OOMZlJeTTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nKW0ygY+ZRbJKMAuc0hDt6Xe++SkVaN6uVm3JumCZoM=;
	b=uwbuJBwsUs3IZP4/elG9E445zOSAO9EjUraVHc8zyD7P6PlenSCz4HAkYzY98E5IUtOV
	 EfEl9jmQhSFtQdky1srAbR9HdJmo7iW7cWiKjxwCaOKUN8x6nnxq2PEx5E56UY7m5GCFA
	 0d59zBGEAskeINLerYVr8h4kOEiJn+8cEcymIdl4xy0I6VTLEZ+ymudPT0zMao8Q8T2bp
	 ZCXugdl2lgPdN652yFB3T7fZqSUoR2VkjqJeWZ9jBBmr7KB5gJCwPG1bE7XIKKJYzSnNb
	 n0skafzJjmOQsw7tQvc1b5gCoioMD+lJP/GQgwu7/iDF8PrMyt3Fqz0cmQIl8AwhVMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=openvz.org;
	spf=pass smtp.mailfrom=openvz.org;
	dkim=pass header.d=openvz.org header.i=@openvz.org header.a=rsa-sha256 header.s=google header.b=LQT9FT78;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98D96606A6A0
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 18:27:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98D96606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=openvz.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=openvz.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=openvz.org header.i=@openvz.org header.a=rsa-sha256 header.s=google header.b=LQT9FT78
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so90357785e9.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 10:27:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=openvz.org; s=google; t=1796063230; x=1796668030; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nKW0ygY+ZRbJKMAuc0hDt6Xe++SkVaN6uVm3JumCZoM=;
        b=LQT9FT78/ICHVDD1LC5+JzjwXw8VW483kuRiW7egBeDwmoaGUX3sH7FUwhjO6pY9Y1
         eqtRSiiMZv9SVlA/Fx2pHfixWiZZsdy+Om4eK2R+HGsnTcrsNAqiu5lFyNZlIBMpRBKd
         7q5uAZ2j46pzFQndXtIffn0dqogFqUsSsZgnZEXsPERqP85BL/vX35H0VxPOx6O+MzgR
         eswaQM+DwC95sQg1N6Yzs2+GCLyYb33Oc3wKlOXwlwuyCRxA5noAOLTJPaqPzm8ptJcg
         soZO+OWB6YRYOKZsIquODFLmIrn+g4o0W3CCTkNGZTFLCLq/e/RuOjNKinFQncq9oG8X
         UZNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796063230; x=1796668030;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nKW0ygY+ZRbJKMAuc0hDt6Xe++SkVaN6uVm3JumCZoM=;
        b=qSciXTJ9UhyVzS4N68nvs/1cJnc5CoX3sxm8DTTI2noV1wQqqkG5ZHKslKm2i6uBvW
         g05x1MUZxABrdX0qt9DIkZYY/E2eXVOxHSgldOQV3vgwMM7sUUwMVxHrsiZO9/n4CpuY
         a6uz7PG8z3ZyMCMo6bwc7EN7/3If8LFa3ywu6KOPtjZf/tROzVfFe6qETb79koPVKPnd
         v7yKF/MyshHbp5TiApQxltGLOU4BR0+tR/yvPWit320aAoXpAdkcunAnED22ArK+39/+
         VqKAkTV9jpl9M24CvNlJ9IJbdBjdx6tstNm0WDnxJw5fm46tMxC49DkdtbPKS4/Sk4qi
         fwJw==
X-Forwarded-Encrypted: i=1; AL+hErEOX2mtsTy0BEKRKIl9D75Bj7pKLjwoBB/ll/mjT1Efru0V9SUciMZ97AY3MsfkEQb//Cpw4tY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8b+onjyocLykzVwGSxMVm+1BPdGOvP3stF81ez3hehhPnkZKl1
	SWJ8wl1wUJSxnlqqZSMSxu482OSEvNGPFMWfEU8UeiMsaXLjPR+1tICGcyaMVdP/b60=
X-Gm-Gg: AZFdTZdLGWMo2N9OLBVifwK+HWdQ6dU6OhgJviQuTdihNePmhJM+S6o1VR9ShVkfysn
	elMZVTpcT0pBGzcORUI6bzNzknTJoqNOXsbLY2IZ+rFcG4kATiRHgRXx+MbECydLBRU2Q2/HsLy
	ZxQl4MhR12H77gkOXG4FmMqK8eahYW0zole4gTeV4YZ6tIY1L2Byhc+L1ZgGv5rrqMW2OIhZUwo
	Mz6/I7IFSEx3CSRGjqa+0Sfqwer7smWBz9zV36eLRkZWeWwOQj+v9k0uibqpNXRN2yDjuFFxkhW
	lFlM5+BT/2StJ/n4N0PNIkGwFLLf32cc2BsqleAs419EPFknFQpf2cUvoJwfTgIdk19HZs7KUsh
	rpZ/QzTegaZ/dKTSAjhdICPNwT7Yd2pZ6dRyyn0fpO2loRix+PKQkhNCPIASzBTEZEg9PGuIk2y
	N9EWx6nfG7bBUsWn1db/XQtgWWIyoluq/9EXBiUBY5wKCsj8llOdyNxvHgW2UK4pVT1CFzItjgG
	VnzWLgdYEhWEXmieZ5QYilGwqJRRQCC9cl3RMtsk3a+nHvuCBGTZYaHo+c/J+CqjLysXBYNylA9
	TIcxzhvO8zsW4eg2MxQ3a/tBZVRxz8WdY/ZpgWcfmzSxutPp
X-Received: by 2002:a05:600c:19d0:b0:4bb:65ed:b55c with SMTP id 5b1f17b1804b1-4bb88824b18mr692948395e9.33.1796063229743;
        Mon, 30 Nov 2026 10:27:09 -0800 (PST)
Received: from artemis.sw.ru ([2a06:5b06:b600:300:5748:a9a4:9c41:84f3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm63908482f8f.7.2026.11.30.10.27.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:27:09 -0800 (PST)
From: "Denis V. Lunev" <den@openvz.org>
To: agk@redhat.com,
	snitzer@kernel.org,
	mpatocka@redhat.com,
	dm-devel@lists.linux.dev
Cc: bmarzins@redhat.com,
	thornber@redhat.com,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	den@openvz.org
Subject: [PATCH v3 3/3] dm era: construct the target suspended
Date: Mon, 30 Nov 2026 19:27:03 +0100
Message-ID: <20261130182704.2728591-4-den@openvz.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130182704.2728591-1-den@openvz.org>
References: <20261130182704.2728591-1-den@openvz.org>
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

From: Denis V. Lunev <den@openvz.org>

era_preresume() resizes the era array and commits the metadata in the
thread that resumes the device, and starts the worker only once that is
done. That is safe only while the worker cannot run, and nothing makes
it so: struct era is zeroed, so era->suspended reads as running from
the moment the target is constructed, and an rpc arriving before the
resume wakes the worker alongside the resize. Both allocate from the
same space map and take the same metadata block, which corrupts it:

 device-mapper: block manager: validator mismatch (old=array vs new=index)
 device-mapper: space map common: unable to decrement block
 device-mapper: era: metadata_commit: pre commit failed

Every commit after that fails the same way, the target reports "era
Error", and the writes it tracks fail, which takes the workload's
filesystem read-only.

Userspace gets there without trying. multipathd asks every
device-mapper target appearing on the node for its status, over its own
uevent socket, to learn whether the target is a multipath map, so a
target is asked exactly while it resumes.

Mark the target suspended when it is constructed, which is the state
start_worker() already assumes it is leaving. The resize and the commit
then run with the worker held back, as they must, and a status query in
that window is reported busy rather than served beside them.

Fixes: cca2c6aebe86 ("dm era: only resize metadata in preresume")
Cc: stable@vger.kernel.org # v5.12+
Signed-off-by: Denis V. Lunev <den@openvz.org>
---
 drivers/md/dm-era-target.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/md/dm-era-target.c b/drivers/md/dm-era-target.c
index 29b0602e7849..d40a98169b04 100644
--- a/drivers/md/dm-era-target.c
+++ b/drivers/md/dm-era-target.c
@@ -1557,6 +1557,7 @@ static int era_ctr(struct dm_target *ti, unsigned int argc, char **argv)
 
 	spin_lock_init(&era->rpc_lock);
 	INIT_LIST_HEAD(&era->rpc_calls);
+	atomic_set(&era->suspended, 1);
 
 	ti->private = era;
 	ti->num_flush_bios = 1;
-- 
2.55.0

