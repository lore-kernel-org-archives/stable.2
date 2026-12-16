Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797382210;
	b=nsYNAwBO5OIffeMfHbG4UyQxxNIjBiTHIdzQprP5cKaJmSVTq6vHsSFXL2Ooegd23g4M
	 cUAS3F8oiNz2WFvyQsYzfGEnUQeA/D9w873/mpdnUX2tpIUuTvgy5v5+eeKWTAk/wTfRp
	 p+qv2CIIjva9jMvuNudnKVdvCH2QrFlhIo5vRzg+jcAKnNuLHNsuXWb4DgbXEeyQ+evSe
	 AFFosxizuS3S/9sHSZBkFoPLZTd7mmq0vmWU5VcbwEEMI0oE8WMOkkvBLd76QFQLldwcZ
	 dEYd+ztSkME5bTase56QSiqbQxpt8gx1ZQfJ9GPa3dTdF4SfkTvKK3xXWhXA3RB/jOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=0PzSUUswQ6ON50jLSV3KxDSrZ/u/7K85251eypyEAfs=;
	b=njKLfI6PWLmLd71svLQK/yb56iZrw4JdzZGgSocq7EKkG4XNgyAbQsBi2aV0Rj9yqfGl
	 Bk5qMCrt5GeOVKTIrew3lIHW0stUsoLnIDwcMvlk7jtK0wCEcJJnw+S/guvm9tu/A17Bo
	 k8gPNFj6YKhgAkL2xMZtunnNDgIg5zu9phIORO6rji4tvGwtxVwBzvX/tOkxi+A75PZWP
	 2QlmZ1vXYJw1bqQTw8Xnl5ATxtae4lj5czR24K6re+bbFChqMadZggkDFzBwU7HPr0ll0
	 QR6G5JGVLrjNpcGZtPHakiBq2HTHhm91/uJ2e0XrDFM5UCVie/lmq4xwMeBAzq1eniQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="TO8sUS/k";
	arc=none smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EDC4606A326
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:50:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EDC4606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TO8sUS/k
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-4877837890fso773956fac.2
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:50:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797382209; x=1797987009; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0PzSUUswQ6ON50jLSV3KxDSrZ/u/7K85251eypyEAfs=;
        b=TO8sUS/kceEJliEvCg3LTFpkmRsed/WuGVRxACplVlqAFL1WvHZ6vKDUReUavVvZvS
         5iB4GZMOYJF/tJIcuHuxwpvCwylcxM5d/m3tFXsvM7GMqwKMQmp7YYJ3hPFSMZ4bNokJ
         TRAuy3z67I6Ws+FRAUMPyoRUF0HABVu1ZhXXYzZ7+cJsY1f0yZ0TIpL4TSfm6sxbcAGQ
         tvIkmB+BsQJp0Aw8tuTJUn8tDm/9g0mnHIqhu5quE6YyfyUrit00jBOBiBy/zjxXLucP
         Nnp8zDxw5cENQdnWuEoY4vjOSGBEUfzxwcbFI654RU41kE30DcXdnabrXyZONDdK8bIf
         diLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797382209; x=1797987009;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0PzSUUswQ6ON50jLSV3KxDSrZ/u/7K85251eypyEAfs=;
        b=NqsS9afGtCChwipX3nfuMa9jSGZz6HxeFgOKW5K2cUwwu5iFhdilJxBC/3u7UG4jus
         V5R2PNOTBrkiqhoE/xD1p29F2f7NpwwCm97fmJ1fff17zac8Pjn31qzcolPvHxzKTs30
         Tqlao/g3Y9BUxuAcTaQhwZRupGbq46xbCUl9lxBq8LLKenyh++OimrMw0Ooo+fhYYOEX
         kI3kJM4evNcSESY/VmbjUVPKgrkON075MjBR3Kf08z4RZe5+rRqt00H3QkU3oDqZTLsD
         db75LxKn7hMuJDZZeM6MgEKikhURWOrTh1eoY1TfDPu8a4rbeMJj9O8n0O3v4RaW/9QL
         vGeg==
X-Forwarded-Encrypted: i=1; AL+hErGl42rplXuuDh0xpdq9XSblC2exrOr0lrPRSZVd65NIGpGVc5BE2dQl3E3xVYJeFZoO/SnE3CM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdLmrO4Xz8e9Iny1NlZ6yLMSCTdVaxCgpEeUVWdaj+VM9NypMI
	dESFYhADKY2zJNWQsc2XmnBEQOxdJKuaZnpEmD04znNmhUmaz7JOX1GV
X-Gm-Gg: AZFdTZcpOCbW8xf5MyqVuEZ/Wrq5OahdcI/LQKsxBabSJJ3n+NuJQHLChzlzT82LLJ+
	U79r/yXMwQ9L7q2qFeaVOs+noeLZaCzM7rTKFHAauNW9FiT/N4z23IClYltmWdJ8w8NZYO11p5j
	ZtXknhTJfBT6lq06Ml9qKHsGbd4eIZwZ1j1mKbGCyTimGqeMh6BCGvJwiELFK259ncsEItLPs4H
	ZOFRcp1R9Ao6PsDmxQrz2VenvQTHybWh+jJKokD1hiy2ZkbkZMjjHUzngfI7KPIqzg1xX1h3Sfr
	MVsY5pttAfufe1DMYBTrVjKi5TLoR6TldiYsx+2E1sTZknGCiXJbwihzLGaT6AJc2LnPadf5mcj
	UfZ8KNuJuIYtar1PJ7Hj0pw+3NDWA2kRAhufDYnEIteoKMs2xAgr8Emeu7dD8tCzQarZx0LnKry
	9LTFXNCjFY4PxRJZDMZ51/BRzqMXs80iyhVW2mSirL7qv97YLt/4afPIN0XadBIrfLjUmqWUt41
	Up2EiwPWSP8qV5EvMHYhKiPirM+p9inoSFy121ZqYFicrPEf0R/eBlhA9CiZtyhUAJxkfjBriLm
	ba7DnV92VYN8UJwnKlxP5sNjB97IQTULW1ast27QVuzXA701l2ggijsoZgfpSG28ykNVIlUagE6
	pS2NJYT4ACJPhPxV8fUrL8F6JoUQnOmkS+dnMH0b9IYkc5T8Fu+kMs+ur9dwN64kpsSpTHTQfXF
	4Ps/ecdrLIUfZc8OjfkCN8CWXw1wSXs6c7/FB5/JDiI6vlrpY7q7qJc0A56ryXx3zW07sI/iLrG
	lrqwpAuor7zhNIbtafNJE8pUw==
X-Received: by 2002:a05:6870:1430:b0:4ad:95cd:49c9 with SMTP id 586e51a60fabf-508c41e9c73mr1496908fac.25.1797382209056;
        Tue, 15 Dec 2026 16:50:09 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bc013686sm3045723fac.11.2026.12.15.16.50.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:50:08 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v7 0/6] nvmem: disconnect layout cells on unbind
Date: Tue, 15 Dec 2026 17:50:01 -0700
Message-Id: <20261215-submit-nvmem-provider-lifetime-v1-v7-0-091482ce6831@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XRyW7DIBAG4FexOJeY3cup71H1YGBIaL2kQKxUV
 d692KlUK724EpcRo29+hi8UIXiIqC2+UIDZRz+NuaieCmRO3XgE7G2uESNMUUorHC968AmP8wA
 DPodp9hYC7r2D5AfAM8VOM80tbZgzHcrOOYDz13XGy+u9zsgbmLTAPx0BPi55eLq3Id1FwCkAt
 MUppXNsy/Lo0+Edwgj9YQrH8nzRZTRD2fvxci3vF0tPGYMffbnmO+S6cFPAI1zTMmhlzTTkF7S
 F4pqpupNCV0wJTrSivFPUWSprZmvNCFgH3KIl9MnHNIXPdU8zXTP+YyX5EMyN01bUNWVaPh+Hz
 veHHGXVZ7YVmz0iy2KdN8zBSEdr8yjyjcjIHpFnUTKuKFGSCcIeRfErMrLr1SKLTeUq6VwHoOy
 jKDci3ZVRZlEZR7iwlXD8zx7VVhR7RLWINn++cKapqNuKt9vtG4VkkbIhAwAA
X-Change-ID: 20261117-submit-nvmem-provider-lifetime-v1-fb2b3d192fca
To: Srinivas Kandagatla <srini@kernel.org>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
 Michael Walle <mwalle@kernel.org>, 
 =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>, 
 Michael Walle <michael@walle.cc>, Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>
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

Patch 1 drains provider I/O if registration fails after the device is
published. It can be applied independently. Patches 2-5 track cell
ownership and lifetime so the core can remove just the layout's cells
on unbind or probe failure. Patch 6 relies on that cleanup to propagate
cell registration errors from the U-Boot environment parser.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v7:
- Rebase on nvmem/for-next, which no longer needs Sasha's build fix.
- Drop the sysfs read bounds fix, now covered by 2bdbc3500fe9.
- Recheck the provider for lookup-table cells and defer missing cells
  while initial registration is incomplete.
- Link to v6: https://patch.msgid.link/20261214-submit-nvmem-provider-lifetime-v1-v6-0-6d0b64fc971f@gmail.com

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
James Hilliard (6):
      nvmem: disconnect published devices before registration rollback
      nvmem: reference cell entries independently of their provider list
      nvmem: distinguish layout cells from provider cells
      nvmem: manage sysfs files per cell
      nvmem: disconnect cells before removing their layout
      nvmem: u-boot-env: propagate cell registration errors

 drivers/nvmem/core.c                 | 397 ++++++++++++++++++++++-------------
 drivers/nvmem/internals.h            |  13 +-
 drivers/nvmem/layouts.c              |   4 +-
 drivers/nvmem/layouts/fixed-layout.c |   2 +-
 drivers/nvmem/layouts/onie-tlv.c     |  19 +-
 drivers/nvmem/layouts/sl28vpd.c      |   2 +-
 drivers/nvmem/layouts/u-boot-env.c   |  27 ++-
 include/linux/nvmem-provider.h       |  11 +-
 8 files changed, 298 insertions(+), 177 deletions(-)
---
base-commit: 63b268a54b726430b613a61fd1582d8b20edfe3d
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/srini/nvmem.git for-next
change-id: 20261117-submit-nvmem-provider-lifetime-v1-fb2b3d192fca

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

