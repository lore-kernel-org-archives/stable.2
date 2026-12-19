Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797651026;
	b=N5E+wQsTby759RP6uF2BTYdBFgGRMgMGc7irny56JhTGnGz8HhV/68WDWULdt97bQpMU
	 78q7bcFH5H8UjjelSh0ILzwuFp7rI+qHj5igblQb6weOIG4K+oG07c+hWDekwyVODE/19
	 FHKPwkreyrgY+JIHzAqWknKZiEcxydIjNJPLMx7nQ6hyU5UMw3UG0PPiiRMS6/A2PdzLG
	 iUpsdQGZ8wEiMzMkP4heze2Qj0Dg+zZPeWuLA5MXR2lgdsX79uNIKCvLOfnRkFW5NsqIj
	 rbEk+0ZDK8uHsd3xQCiv9AEiRdCIZKsKa8KhF4bQaw9reKjEHMcN/CGUCg9RBsSWxHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797651026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:To:Cc:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=S0BYksvPKTTbZ827wENmMRnkgRi/aU9XU0obfOTc4l0=;
	b=eOsPmNZR6dgOi4K3XdN2poZIVtzJ+fyyfBW+3oM5kSEqFVVt3YfZVv35lgsRnyW+S9qj
	 JKEOh4KdoBomojesev50L4lfgdb3Tvsy9t7fazVQGSSDIzzJ+e9thvgEvmFF4mgdqkJKK
	 gmnaSgXqpolPzaRx/Q0z6Ip7d1GgF/Ko5yAjvxjHhxbGKK8l7BXNKUJPM171omGNTA7nF
	 4Zr008HhyVO0yoGdEohJGUqO5NKovaJ/axBgveXki/qUlNLj0Fc9xHGy2K/D4duMwXcrB
	 qnwZUWh6J9TsVzVtP8t5GnB/th9uF4irXcJD54hQEPIS1W5NFdHUGPdxO+yAqa6WNJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aYjOEQPp;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10BC8606A32D
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 03:30:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10BC8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aYjOEQPp
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-5602618c178so27379241cf.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 19:30:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797651025; x=1798255825; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=S0BYksvPKTTbZ827wENmMRnkgRi/aU9XU0obfOTc4l0=;
        b=aYjOEQPp0E9pBuaquhrBCaLRpBGE/k96p9bdgxhiiDXXsFHsKawsvSoJdHggZ0cr03
         0VQTEXG/jc/TTQlvuRl/gppIEq331Jlsyz3SduAiIHJdSPZKbGieGcYO/0PDKp/uW9f5
         0GFADmgZgJtlzvtUNsjb+pzfgpEatr2mg5chEJ9ZwHIdZpbgbkWH5cAmxDP5JJVHq924
         xvkXsMKwv1weY/Bmc5rvnJkx7Zt37AExHU714R40jgGkmHkrqcFGyYcN4wxBDES9h2+z
         UZtNw4aiXgv7MBBbSd/ogLKEfS7duXwEgTTf+Sds1OC9pxlDYnTJoQF7C6tEhR2mMXWS
         FXFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797651025; x=1798255825;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=S0BYksvPKTTbZ827wENmMRnkgRi/aU9XU0obfOTc4l0=;
        b=ovTor3PVfhjv32t98fdGvQQ8oJkbOXtrsKSZ5ngTx9jIWrzTdBi0giC/pPRwCDPA9L
         ykEoIedwxtPUzYdytGxYC8RqPVcjh5B6vAPIQQiP/GIYCQof1Z4witqJ4adyo/LKP7du
         K9a1ooJeSIidXMFrqEi3KhzdlvmiYkNd29Y7EJSf35O1QPCGMBsER1DpEQSca7K/i3sK
         +ksPpCG+Y/QSy43qp8oHaj0igj8ONAPMOCf1ABv0asvwY1QUq7EE+pUgmoar89qEH8fq
         gDOeg80daq8s64Bbf2nBQDmwVVLSCNBaDplycqfrb28Q/Dsf5dMpTPUeD0XNLAvqkGUv
         G+BQ==
X-Gm-Message-State: AB4q+uF0efrkV3tcoYKdwsghMMW79e2g/8GvIZ9lA9Y3tgvSOD+jrd1x
	L4yLi33P4Fn228YBNfqzz17L/+gPC5M42sfMSsfXXcZS8s6+u80/bnjUONvgI5hQNoBiZw==
X-Gm-Gg: AZFdTZekpbR8eRtPAeS9DdgYSifEB9yxNSvKm16fk1oGvoHBwWX2KobDQmEEIM/czZ6
	U26a0EgfZQAEep1/eUmTdi/3EI7nyU4vReAwrsJIWSLpzcH4f7VC/oKgGicnpPSmlV0a+Jctu7K
	CsFhhl24wX+VsjiMBsObjneV82QeAIElTAQf59/Uy3vdGzmkXKU9P8SpVnFyXKhBKqb/GjBDn4e
	yY8qXnm0CDDWfMALiSwDM3M7cFdWSL12ftmsonE1/Xkm76JHCCTXXpc31AEdr+WXVl2MFqV+FI5
	c/DZ8mdspUIE1E9DrRuVVttvSazlWuZM3shcwsmLsLcxYtRFwA9AGGP8uXTqJOLRH0/fuqPpXYE
	ubSR8TLP6Cky+rH3Xapgf0W8/UdlhkR+aYRS2iA4xmHxaK0ykmubibqN7i9INXC4Lfq6ApiAXP0
	DfZYX0K2cpE2BAJZVPzib9ky9YTCWMamWVccW0AsbI8WnQ4Ee148iJtoqgwdYmGq5SkYyJlVM58
	59sNvI+SZvGh59Q/XzKDhIWWHwJmpUjswNOLYfgMrr9F0MUb4tM11SoAN4uApc0Dzi7sP1StEV4
	cyhISIprk/2d9LMYcsx0D3zeZWnwa78SZixaW058QJHHZbpnpmC141+KZCHQX+pIyrpGQwxWy4X
	VMWvY4esNU9JwnlnSZafy1C0vmXCsP5gdQpKZwMKkDLTbHSwL69AlPa1aK/sUjtYJIYEUCtTrPk
	oiNH6mCvmy7hM2CDDyTLfaFKxC/KbplwXnALlvaW6Rt9CRcZShsvr7ksis4VqxdJE7Iuf5Fgjuk
	+V3Y/WdF8z4POYNIquu5ZMfZw==
X-Received: by 2002:a05:622a:393:b0:560:21ec:18f4 with SMTP id d75a77b69052e-5606a62f6a3mr10282681cf.57.1797651024876;
        Fri, 18 Dec 2026 19:30:24 -0800 (PST)
Received: from runnervmee2he.ntzxwseytpkudfr5piyeebg5wg.cx.internal.cloudapp.net ([20.97.191.99])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a68591fsm5160051cf.27.2026.12.18.19.30.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 19:30:24 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject: [PATCH v3 0/4] md/raid0: backport device count and allocation fixes
 to 6.18.y and 6.12.y
Date: Sat, 19 Dec 2026 03:30:24 +0000
Message-ID: <20261219-raid0-cover-v3@ylh440104.gmail.com>
To: stable@vger.kernel.org
Cc: linux-raid@vger.kernel.org, Song Liu <song@kernel.org>,
 Yu Kuai <yukuai3@huawei.com>, Sasha Levin <sashal@kernel.org>,
 Markus Elfring <Markus.Elfring@web.de>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Both 6.18.y and 6.12.y carry the same two problems in create_strip_zones():

  - the strip_zone and devlist allocations use the kzalloc family, so a
    large raid_disks can request an allocation order above MAX_PAGE_ORDER
    and trip WARN_ON_ONCE_GFP() in __alloc_pages_noprof();
  - the device count validation runs after those allocations, so an
    invalid raid_disks reaches the allocator before it is rejected.

Neither tree has these commits:

  078d1d8e688d md/raid0: use kvzalloc/kvfree for strip_zone and devlist alloc=
ations
  cf5963d6781d md/raid0: validate device count before allocating devlist

This series backports both, first to 6.18.y and then to 6.12.y.  The
6.18.y patches apply on v6.18.1, the 6.12.y patches on v6.12.118.

Changes since v2: moved the err =3D -ENOMEM assignment after the device
count check so it is not overwritten immediately by the -EINVAL path,
as suggested by Markus Elfring.
