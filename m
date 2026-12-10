Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899064;
	b=Gvq8R05Bog4P3OEwt/SG/YLwUT4V4ivDL8o8+VHBvm1QqUmkbSNftzcqnsjyHge7uSxT
	 iYB4wUhlMtbGGU87FHyz4quZlRJ/x3/R7xJ7T5spicWHQ2z1sXa/VO/HpWZ4U+yerrdIW
	 mQ8bFBpP5nxJHIWmv6x+MoHD80RMhTcUfmtWwTK51my7xUPOlhhIkGasXBd2UHzprRoJZ
	 yPOssMvuALKq1CEhRe0ekWdVKfHydp4LDMCAaYRp3kDTiGDK7Nlw5XGEfAW39kF2j7cb4
	 TydOJ58DBb6vS+DRUEPLJoevGH+alT3xpwK97GRcjyCld0hOjA056bHfeondOXI0e8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=8T/ANMYHDnp4t25gvO1MYntpxCypLEccNbkjWBau2Z0=;
	b=hYnTyeLemNYhB9BjZcnPujzGdSAFtlp1zSrYu/+j/Ky/X5UCrxLcZedY1sAMPsS/ttvr
	 AXNn3WlnUcCXWiswezv3h0sk5WhQ4THUcd5B58gs0Gl9lQ4kDUH+jTNZPd0800iniZ59j
	 jCZtK48SKwB4i+vPno0i6wISX4Yqy9EK8dFA7UIRIGe+toicm7czuFNhh+OSjksV/tgSS
	 Nptv+l7xYThdN076EatEtSzuWmnzV+T3j0apcXurSmNa3Isb88Ftz1FUPms7+vU3+PaZA
	 5M2s0ElzHhWcvACIgbwQb55INrLkr+ZUsTn5bTRlAhafw/W32MZ/Zv8aeNKiZ7Y+FtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hhHAq0O7;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C2C9606A681
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:37:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C2C9606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hhHAq0O7
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-71ad099391dso842504eaf.3
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 02:37:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796899062; x=1797503862; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8T/ANMYHDnp4t25gvO1MYntpxCypLEccNbkjWBau2Z0=;
        b=hhHAq0O7Agh6rZPETeIiQU14kzuV4+7UNqRQdDgYqWNg6yEsejPE6Zc6vXcL+1EoD0
         rHaKM2EkGuX/im1ZHM2Pz06c6oMDi6OrhzUJ1kIf3zT+6njIICRBexIxAoEUmItp+YQg
         hcJcE3cNZ8U2jgY/a8xa7REu8/F2gOQWqw9L2g9HbYUGJO7WiXoGssQTaAEUwOeGqbD3
         jSq5NGk9VDZ97OoDKCxhD9Fmb3BcEtQQBKIG8pib7FGDywLhYEaBbp2T510LSK1frfsh
         Fo6ZvNQxwf41dyAVa0Vyn5E030npfMqLIlilh+C9xxshwCSWnj45P4Bm+7sE++3kJv+d
         Qeaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899062; x=1797503862;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8T/ANMYHDnp4t25gvO1MYntpxCypLEccNbkjWBau2Z0=;
        b=pLObj+s1pmpU7TAgq0vY7dzJWAUNTf0JM9YWtk948Uqdbviq3lLT+bRe8q0smY1rRL
         zSB7f6/Bw7h2e8co7yPxMKAl4qLiUwarlsAutoMOBKa6tvUaQueiLwMA7speHzTJzjot
         0qAsB7J0pmvP/ClqtXaK1u/P3Ud0TZh5jTc9rHyr0xdjrmA/FkOPpGCEzO1gMJNM0mNA
         1jE47BmHB61Y1KdVLDSke+tbw+yql1s4+1VoZy4v23UY6D9uBXAm/BNLMnaipwherwM6
         sqS+b44nFRvf/ys8WCNY/KuEq8Kxg2o6WSiduf6sAAaFOF8TJfWF6L3vay3f7/EB5B4r
         foqw==
X-Forwarded-Encrypted: i=1; AL+hErHBYLQsYGp+NEbPOyXBzNRnyKtqbQw7GdVfwjbKvj6g1WBbDAf+j+zFY23MBTOC4hsM1mpC63k=@vger.kernel.org
X-Gm-Message-State: APuU4Z/5NnXH9H4/qxt+0uKuGsFZz9CsUxHkX5WWMozusgRxXohhoXwv
	2Y5D66h8V1HvTMWN99LnJoDHkuNnLiIyuGdzxzLm37phtLw7tMniCg7q
X-Gm-Gg: AZFdTZeIkWZG1c0Ac0OBUCxGXYECsF3Ow9tURukLBm/qO6QXrKLxd9Vss+dkTPgcITu
	jlkHsQ0kGQY1OmCyGUaJQlBJ5IsTEelYrEvmYw8svc02ZzJ4I79Z05h3LJ5lzeIDEzUsMC5XdCK
	WrjQ8RZ6qYzvS6WR9M0f/ABsnKOyWEbJETeAJ5+qc269oEvlCbeuFMPeotCsaVUWG9cJKTo/rnk
	Mcls6yo1/CvcrRcmzzyIG+qgp03w55BgZZHxXlLn5tZYm+mwG5tgrkZaBDL/Mvlpn2dhbJH8/6G
	TczMSSRW9UIK1vamlt8GUFZLqJJ9wB/GPFE4NSkAJAx7L/BaXKVfQhSVFvxGL2msCfQWGpHIgnk
	1EZRnxu4o8TBpjuLz/g4I9/qCuSnRzug7GhEYQkQV0HPmRBnNc5xNOdyciObBMfLfZLMRcnuwtg
	9HANT79TEp7ABSpw5f+MtGBEjAXPjNO4qCTs4XDw/i4zwonnxiLSUBLDctenxnzkqrCqOttd1qe
	x3q4oC25gNrYxqPnB+Y/l/IdaGS3plozFzOlwa17Cb6BT0fkPFeKYRelzjvbogi/4R2b4FokGSH
	1gsbelNTtNNkM60FskdflDLOayHh9sQmX0eI6Aw41eKM5HGKuakoXIsQmCJ8PEJxPONtOu3NnO9
	mmaHG4K5Ie6hmEc7Zi9CUDothUtzPIjgB+NnLMxsl7HE9OkNB5EgbHc6jK+4bjeWfv7ymVfYllG
	UB6Yy0Zh/rH4RVtt9Hi5FCc7SkxFhyhOHemiuwguWwUiQS7aS+6hNcaHshIp1mGNVJPerwq3YMl
	0CLLPq7dDpg/OEPnceYnDZ+
X-Received: by 2002:a05:6820:161f:b0:70d:9063:1ff3 with SMTP id 006d021491bc7-71c2928d7eamr4378071eaf.0.1796899062029;
        Thu, 10 Dec 2026 02:37:42 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86450c4c6cesm1270269a34.6.2026.12.10.02.37.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:37:41 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v5 0/7] nvmem: disconnect layout cells on unbind
Date: Thu, 10 Dec 2026 03:37:34 -0700
Message-Id: <20261210-submit-nvmem-provider-lifetime-v1-v5-0-6cf034d74f35@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WRy27DIBREf8ViXWxefqqq8h9VF4AvDq1fBWyli
 vLvxU6lRFmlEpsRlzMzlzPy4Cx41CRn5GC13k5jFPlLgvRRjh1g20aNGGEFpbTEflGDDXhcBxj
 w7KbVtuBwbw0EOwBeKTaKKd7SmhktUeTMDow97R7vH1cdIZ+gwwb+m3DwvUTzcB1DSnrAwQE0y
 TGE2TdZ1tmQfoEboU8n12XzojKvh6y343LKrhfbTOadHW2250ujTszk8AinsBkN4L3cOzXJ616
 JEU4IF6xKWVWUpKaYYi/9UfaHm9nb9naPpKchtm8SLoXmUoIyIIjWVVvktFSlqGtGSFEZWcq6r
 SVBW+Gj9WFyP/uOV7r3+8c64yGYa6NaUVWUqfzQDdL2aYyy01d2T6yfIbJIrOLvcNC5oZV+JPI
 7IiPPEHkk5owXlBQ5E4Q9EsWNyMhTrUUk1qUpc2MkQNHeEy+Xyy96HhgcuQIAAA==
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

 drivers/nvmem/core.c                 | 366 +++++++++++++++++++++--------------
 drivers/nvmem/internals.h            |  13 +-
 drivers/nvmem/layouts.c              |   4 +-
 drivers/nvmem/layouts/fixed-layout.c |   2 +-
 drivers/nvmem/layouts/onie-tlv.c     |  19 +-
 drivers/nvmem/layouts/sl28vpd.c      |   2 +-
 drivers/nvmem/layouts/u-boot-env.c   |  27 ++-
 include/linux/nvmem-provider.h       |  11 +-
 8 files changed, 274 insertions(+), 170 deletions(-)
---
base-commit: 3a4c3aaebfe40cc8d6517b749920068fa7a9d9a0
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/srini/nvmem.git for-next
change-id: 20261117-submit-nvmem-provider-lifetime-v1-fb2b3d192fca
prerequisite-message-id: <20261203003428.2867091-1-sashal@kernel.org>
prerequisite-patch-id: 05bfd644ee49ab62ffcc695e54131b0bf8757524

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

