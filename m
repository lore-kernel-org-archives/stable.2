Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243297;
	b=lK4qbnz9tJZ9hyICXmFz/wdl0jhGY9WNFYHTPIGZN04OdO/yvVECCfBu0J8dy2Tj1usS
	 Ks61SYdx/vMpysGga+NEsRGQk14HdBvZnuugsAWCTtiS1EIX9f1NCKVifE825pd93e/2r
	 kXoEJ6IgxP5oCbGF7cygd2nMQyc3bCv4syx1spn6ZlHSoytf6YLH4bxzYdcsEQ2SH533p
	 W8Fmi3C7ZvNDHe4s3YXg5WfG9/9pAydyo4acPSKgxlUilwisqqYoXrH8sUpeyDciT60QD
	 LTR4H7dK67z2FmcliLIsI/DX5gqDNtZFsggPFLCBBuVurGpcS1IuNK0S0tiBbIM7ksg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=8hfmoKZeB8d81jeq4+bw1sVJmsY7d3EBytk3P/uQQfA=;
	b=vgP/f0lwHUww88ZuqAYtqp3Ih7CQf0ROAuAeE/YMd1eX1NGtKsuHqb6D54PgMOntAXvQ
	 DbuELhJoXN0/4JBeiqOPX317ZScGjYedbUZOpokGqHGyR1BChFVS9JIbEp9ENXki76MOV
	 rWHiY4C9J/4ycWZC2KztR6EjiaPDpayT9TAXJnJYIqZc6/nPOcxHIBEdzq71+RbXq+99b
	 0ah8zAe1x10+km5Loji6FC/TggrH1zn5DYNFM6YGp6hUBz8C+5l+ereY8HCodo+4SqsyT
	 7O4Aq6YcgLZSuv1JVwiwAdShExlEeDAqOUGAxXn1KA2ePaE+Nc4Z3bT8pItlP6rItRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LEfd+out;
	arc=none smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7E0B606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 10:14:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7E0B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LEfd+out
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-4c5d8c7f326so1217505b6e.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 02:14:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797243296; x=1797848096; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8hfmoKZeB8d81jeq4+bw1sVJmsY7d3EBytk3P/uQQfA=;
        b=LEfd+outq9HdWtP+8DsA+yjuXOgTg0KZSI/pHU0v4co2b36AimE3B0WvgE9gil7nxY
         FYvO2sU8Gp17uZHEDXw6XJSQhqildDfYaYlTC9x9s+KDzW2Q5YAhC7j0M4BLTeO9cSrt
         KLw4nUzzOzdml4r6DtSjyzRtTNdapC6mmOQ/0h0gbUrW9+Gz5ktVJ022veQRmQ3O87Wi
         OjaIaFdwHTmffGckmtH9YK1bImGu0DVpz0z6sfZjWYjyln5ZxU3cPVGzfrRoAJXFrl/1
         UKesxAHnzcdyWZdVlDWt+jaCUwyaEM6YhiaQVr+w/QVJeXfBHyHsBBnNLYN7lz+WOYj/
         qGfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243296; x=1797848096;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8hfmoKZeB8d81jeq4+bw1sVJmsY7d3EBytk3P/uQQfA=;
        b=c6RjVZBKaWTV7AHSNZU+xuwltshZhJrnTFkBYm9DLuNO/EHwV/fQPEYpEczOP+Fieh
         NTv33b7KTk0ZiJul9iSeTq56xk7X6/CBOfSRHGw4i+frOHFv0GdDmLEy43YARpAPPH8X
         SGh4HkYee/e6s7pj285z3ie4PFZsJ0aSOL0nq7Z5jn1HQslekPN5d8RjAcOWfvykIf3I
         SMUkMIWIqkWzP8AJ/3KLO9tbVAwi8gOVdSGgBy1gI5UM+JaHsyA7a2tEUHz8Sup563eS
         dh3rQqXLR7Z6tE4A2TzYxQJaQpcTpHKh6x7HA+yjvUdOzAEftPGfeR2g2tXoWPEsZQ7z
         ZXOw==
X-Forwarded-Encrypted: i=1; AL+hErFL96kSM9qPzaF8HQ++ON2C0oa4kaxxCLDLbCZscYwy31aK0ft3bZO4X4Z96qWaFa5NlUBk+e4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8z5gYvbIKCDdtCETFEa4JV8YsXznyXA2CDxyWQPDuKhEq8Ck96
	fNyOJUusjqEPea0b3IG8wDKD7F7Ojors5xO5U9u0yhnbcCRskMbsQywS
X-Gm-Gg: AZFdTZdok7ltGBnmUIRgTKp6G/YJcU8/h4WQOHDwNqXw26Iv5XwCneswm6YXYZTQ4vd
	oP4HcRYoAd9H/7vWgNUeqnQkS8sB64ai65Qt/+shQzuAMNdGA3LRXZDjZ7GANTLE8+EgP3Nj+JG
	g/EQ8qduT0iQeo1i8lNoWMRl4PWmQ+z+03Dnc+nh6hlasHcEC9rAmFZRCiq/ZQmGN9yTVn/McFh
	T2VO0Cn1s8xyDBRnKgvSuIsv1CtepM47+DFRz5rWmqyysXgKHZ6W3IdDRxRGyNYWIYaZagp1WWa
	gZbGB26eHFpOyNgHIJ2LOg4fBNvWF1V2CQEcdLV6AY2r1KSZuCC2BDwl2yU60AQ5EYkEs2VRk+I
	dRZcVNddQ50QV/fsYn4h/DEf19TCUrD5wtF3PB7WJyWGxl62LT6XZYQls7kULx8EhxOHhUpZVLW
	9EODHEhPDlsrbLSp986716oNXgUbQShJrgmsqsoehTmhgR9mBQOZ5U11CUTUhdpaBEtL/STDNMO
	wMmflGDpxm0m5yenLIiF4hBmLCMtKwPC7G4ApPl3lnN3gIATte2PKa9tZzGDbfMi3anvTEfa4LT
	t/0xT6e7bjnZOysfoX8uxgbYWOGbsnK37utp2400zX1RFVbOieLEI04QNZP9xRXY+OPtS327QjW
	+ioe57BmhMTz9vuAE/Jm/LW6rVDMY1icH4KdMWB6MFquazCnATEmKzfgdbsgqE9eLAhcFI8UGgm
	ZOkp3RbC6W3ZLriXGdqnE22n68jVhZ42UCCFj3z842ayQl24Uy/G8QgMS9zAWLkBFPKHX/pZoPZ
	XE=
X-Received: by 2002:a05:6820:f026:b0:71a:de33:922c with SMTP id 006d021491bc7-71c623a884emr6058322eaf.45.1797243295698;
        Mon, 14 Dec 2026 02:14:55 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd383bbsm4999495a34.11.2026.12.14.02.14.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:14:55 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v6 0/7] nvmem: disconnect layout cells on unbind
Date: Mon, 14 Dec 2026 03:14:47 -0700
Message-Id: <20261214-submit-nvmem-provider-lifetime-v1-v6-0-6d0b64fc971f@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WRy27DIBREf8Xyuti8jB+qqvxH1QXgi0PrVwFbq
 aL8e7FTqWlWqcRmxOXMzOWcenAWfNok59TBar2dxijEU5Lqoxw7QLaNOqWYCkJIifyiBhvQuA4
 woNlNq23Bod4aCHYAtBJkFFWsJTU1WqaRMzsw9rR7vL5ddYS8gw4b+GfCwecSzcN1LFXSAwoOo
 EmOIcy+yfPOhuwD3Ah9NrkunxeVez3kvR2XU3692GZy7+xo8z1fFnViJodGOIXNaADv5d6pSZ7
 3ShQzjBmnVUYrUeKaIIK89EfZH37NXra3eyQ9DbF9kzDJNZMSlAGOta5aUZBSlbyuKcaiMrKUd
 VtLnG6Fj9aHyX3tO17J3u8f64wHI6aNanlVEaqKQzdI22cxyk5f6S2xfoRII7GKv8NAF4ZU+p7
 IbogUP0JkkVhQJggWBeWY3hP5L5Hih1rzSKxLUxbGSADR3hOLGyJ5KGMRiUKb+NttyQ37s8fL5
 fINhzJU1gsDAAA=
X-Change-ID: 20261117-submit-nvmem-provider-lifetime-v1-fb2b3d192fca
To: Srinivas Kandagatla <srini@kernel.org>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
 Michael Walle <mwalle@kernel.org>, 
 =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>, 
 Michael Walle <michael@walle.cc>, Linus Walleij <linusw@kernel.org>, 
 Khouloud Touil <ktouil@baylibre.com>, Bartosz Golaszewski <brgl@kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Paul Cercueil <paul@crapouillou.net>, linux-kernel@vger.kernel.org, 
 linux-mtd@lists.infradead.org, James Hilliard <james.hilliard1@gmail.com>, 
 stable@vger.kernel.org, stable+noautosel@kernel.org
X-Mailer: b4 0.17-dev

A layout can be unbound while a consumer still holds one of its cells.
Remove the layout's cells from lookup and drain accesses before its
callbacks go away. Existing handles then return -ENODEV, provider cells
remain accessible, and the layout can bind again.

The first two fixes can be picked independently: one drains provider I/O
on registration failure, and the other bounds sysfs reads to the cell
length. The later patches handle cells retained across layout unbind,
keep provider cell files available, and retire cells published by a
failed layout probe. The U-Boot environment parser can then propagate a
cell registration error safely.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v6:
- Defer OF cell lookup if the provider disconnects between matching
  the provider and looking up the cell.
- Document the layout helper's node reference ownership and context.
- Pack the cell reference count and disconnect flag into existing
  padding on 64-bit systems.
- Link to v5: https://patch.msgid.link/20261210-submit-nvmem-provider-lifetime-v1-v5-0-6cf034d74f35@gmail.com

Changes in v5:
- Remove layout cells without another SRCU grace period once the
  provider's disconnection has drained all readers.
- Remove nvmem_add_cells_from_dt(), whose only external user now calls
  the layout helper, and a redundant forward declaration.
- Link to v4: https://patch.msgid.link/20261207-submit-nvmem-provider-lifetime-v1-v4-0-97f75ffaee6d@gmail.com

Changes in v4:
- Rebase on nvmem/for-next and drop the four applied provider fixes.
- Build the per-cell sysfs files on Bartosz's devres removal [0]; each
  cell now owns its attribute instead of the provider's arrays.
- Depend on Sasha's removal of the leftover kfree(ops) [1], which
  nvmem/for-next needs to build.
- Put the independent registration fix first and mark fixes for stable.
- Remove only the layout's files on unbind or failed probe; keep provider
  files in place. Propagate U-Boot environment parser errors after adding
  partial-probe cleanup.
- Bound sysfs reads before publishing late provider cells. Leave the
  explicit module-owner override with its MTD consumer.
- Link to v3: https://patch.msgid.link/20261120-submit-nvmem-provider-lifetime-v1-v3-0-523610652402@gmail.com

[0] https://lore.kernel.org/all/20261028-nvmem-no-devm-in-core-v2-1-8ad001474cc4@oss.qualcomm.com/
[1] https://lore.kernel.org/all/20261203003428.2867091-1-sashal@kernel.org/

Changes in v3:
- Correct the Fixes tag in patch 4 to point to the commit that
  disconnected provider writes but kept the write-protect GPIO held.
- Link to v2: https://patch.msgid.link/20261119-submit-nvmem-provider-lifetime-v1-v2-0-8fca3ec5f18c@gmail.com

Changes in v2:
- Use one SRCU read-side section per register or cell access, including
  keepout traversal, partial-byte writes and cell post-processing.
- Use device_set_of_node_from_dev() when inheriting the provider's OF
  node, following Bartosz's review.
- Use an SRCU notifier chain so listeners can register another provider
  while a cell notification is in progress.
- Check cell publication against disconnection under the list lock and
  drain cell-add notifications before reporting provider removal.
- Simplify error unwinding in sysfs cell creation and layout registration.
- Link to v1: https://patch.msgid.link/20261117-submit-nvmem-provider-lifetime-v1-v1-0-3cfbd48812b5@gmail.com

---
James Hilliard (7):
      nvmem: disconnect published devices before registration rollback
      nvmem: core: bound sysfs reads to the cell contents
      nvmem: reference cell entries independently of their provider list
      nvmem: distinguish layout cells from provider cells
      nvmem: manage sysfs files per cell
      nvmem: disconnect cells before removing their layout
      nvmem: u-boot-env: propagate cell registration errors

 drivers/nvmem/core.c                 | 380 +++++++++++++++++++++--------------
 drivers/nvmem/internals.h            |  13 +-
 drivers/nvmem/layouts.c              |   4 +-
 drivers/nvmem/layouts/fixed-layout.c |   2 +-
 drivers/nvmem/layouts/onie-tlv.c     |  19 +-
 drivers/nvmem/layouts/sl28vpd.c      |   2 +-
 drivers/nvmem/layouts/u-boot-env.c   |  27 ++-
 include/linux/nvmem-provider.h       |  11 +-
 8 files changed, 284 insertions(+), 174 deletions(-)
---
base-commit: 3a4c3aaebfe40cc8d6517b749920068fa7a9d9a0
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/srini/nvmem.git for-next
change-id: 20261117-submit-nvmem-provider-lifetime-v1-fb2b3d192fca
prerequisite-message-id: <20261203003428.2867091-1-sashal@kernel.org>
prerequisite-patch-id: 05bfd644ee49ab62ffcc695e54131b0bf8757524

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

