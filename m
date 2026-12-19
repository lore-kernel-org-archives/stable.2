Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720890;
	b=zrDtIyWy4U63O4dSn8i2Pf9yHsIIgZHb8YWjmiB+XoXFcvdgxUFu29WbXmwh7OtvDv7D
	 kd9AjPAppPuzNWq1kOklI5ewD4wPvA0sQdEiqLqSDa0AAdCa6PzQWfkrYM9LSyknE8+Dl
	 wkfUKtUarIjYrcpzXb84maQ59uOLMA3qG5d2kA4rH0Zh63MKVTImQqa3ydrNb4NdsrFpw
	 jQsdlMgI5i6yilfcFef8SPTlJ0lf/30Qk81SZlB0lCvtpDIqG6R9T11sBWZM7NDmxCNht
	 hCZM2QoIk2+Xm5oX+QofuYMWM9A2YDT7CNjT8d+A1ZIC85RjDVSxjefzGAgDDb20yrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=5d57Al9+LJjXhzQ9Nb6cLfEIgzFr8mbmA204kc2Qp4E=;
	b=4tTFmRV2QIzh/uClL22wCVkRt39d71zdcGKNXTLgaWQ6mp6Q1kkveMe1uUvDyqbpGBe5
	 wmxGFpM8/Hv6QuMOg3/ThG3xw3q3ZD1roRxm5q0K/ckkhKhLTR5sjT5rTzgJ46kO5JRNq
	 eo86RJNNQw1sJzurBL+vCubqCDI2CkkSAF1FsSg0KpBYEVCcC+fgvTQrDaogpOD6M908V
	 kDaQKmItElJtclZOATlFXU2ymX3FXeNLwaFsDgD5XMIU/KKuKh2o80gjMVfm8fXGba1ou
	 TJ9QuIHkBuSrlRK+mmEvjeYDDYVd8kNNGvuAZ8ss7vF7c6bPhpPj3f9EoV6x1GR9GSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lXYPSn04;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91174606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 22:54:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91174606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lXYPSn04
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-8643e92736eso2068115a34.1
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 14:54:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720888; x=1798325688; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5d57Al9+LJjXhzQ9Nb6cLfEIgzFr8mbmA204kc2Qp4E=;
        b=lXYPSn04vBnCMVOLjt8x8RInQ63OQZio0d3Nm6ii+sCFr+D3ndBCZjS7Yvsuac863h
         /eHxRnknzPh4Q/KD5Ay43qlbJOiQdI2NqWCCg2cv1WFXiSCg1/FUMPS1ZyjrGiBQCjov
         8JINyxEuBOT3HyGs/mv16ZooopF6Um2tbZ8hPflQ+lzaHSXfdRfM9QkFUuNIR+j2BfpW
         PCt9Ls9JHkjUzRqjpXCzOkW+3hMRDWm+f0WM10PAYllzeIp7ZFO0ljJ9sEMlG/0CMHaZ
         3WTrCQkpYP6uhcikQlziB3TGqW/EzeYGcrXK4Tn4Uo9VPWiVV9uGhGZc/APAzAMDi0Mb
         VShg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720888; x=1798325688;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5d57Al9+LJjXhzQ9Nb6cLfEIgzFr8mbmA204kc2Qp4E=;
        b=FcA9gPSiqQihlmHQTL3bx3KgYdhqA0QT479Tz/1NPAc2QRqE8WUHSzEjZOtVxp+7l5
         64qEBafn+M0x42amyGfCjmeE0NGuSOGq8zk3lTw6CmQlWoE01Ms2U8PstggZr47VbH8w
         fn9fVjGMIZDp5AOxowhXxSMuY8qXDoVJRl2b5wFjDDfc7l6EkGC9KdTImzgS8XlxGyfH
         DjkeEt2faJG29brz8P+eiL7GNgiFTfQbeQ9Nj9sz4F/Y+CPjU9WDueI9GDuxuKdU65cT
         a0Ol3w+3H30Grstmi55Ce0VrwsANT+xcI5rgPbl1u8mOb/92VjZizAp3u+wVh2ADsfFs
         /kOg==
X-Forwarded-Encrypted: i=1; AL+hErEdCuzQ2QrUnvMvWWe7LFK0fxXMmZpDm4g7daBgg2vuD6ySgbhKeDo6eVkdIUzyf+2Q4boUI8A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcW3HImVMQB9EojNtw0b9LO3vkLWxSOfgpeR11wYrXu3QG5q1s
	ThLHR33/ANz2dyQ15SCuNv6p7XStK7kc1m8UHq/oNMA9CulGVmP0qHiL
X-Gm-Gg: AZFdTZeeGCyZSK2agXBlrQ6QcG5M72TH4A6z67M3TGvfqPXDjFE1mR/sz/pjuQ2DwUA
	Ooh4/yU4O6wvbKilzP18Z2at3H0LOUgKUtyZW2nz6s7eeNyx6tkKRdAr9RfeNT3Vbg09djbJEkb
	1hojHGgA5DZD1hKA3tGyuGZDhe4aeijhbD2jQNC07yy8apaTU56WA53Tt25b1pO+ygvcOk0PMtM
	IHuLNSsek5DnLfIR1Cg+QVCHME0ht4T2ohrQT7ZceQCKmvhSTVCux6BPGoNCfkX163ObLbYqlQi
	fbDHBlnxCpXVS8XNvQ/JAOjSsFfcMaczMVDZ1T60DnO45R9mGaatvpUQ66J7oj4C1aHFhQFXDR1
	uQlrCOuhCJSc18XCSAMxX0LEbTZ0uedTC0h9xjLHhQpt3gHhAhU2LwTE+LKfieHyiQ3SnZV95On
	JIhZrYfM+3rkaNSBE14OF47DMPCgedO/dYbYZWDvvRML1MyLK7TkdU9+071L1ZmvDDKpPgvKAcR
	qUe51Ywdc45szs0B4Uw5rov3qbwBdJbrVFB+ZAtIXxo9CWLM7uKCOzNmwcSWN45JQ1trUCgwPFS
	asUKUcDF8Sc/t3gqmZ+5d15ttKWv95Mm7IDgDwDLWIVkO/Iu3v/boFYN2CoqrfpS3bjcf6984th
	wSbo2KlAtX3iZ9puR2XKpKnUsmj5WR3d5gIeDx89HD9PrFE6rqU81XQ+qZBz+b2fkf2Om5g+B3f
	OKrfGTllaVMnw5H+KJy5dbqOCU1cO5mWQ8/M0tlEfnkOyRF0u4iqOXiJ7IlVGGmB3ig2PqVzPyZ
	FQ=
X-Received: by 2002:a05:6830:44a8:b0:864:4b22:cfff with SMTP id 46e09a7af769-8664bad3fc7mr2413774a34.30.1797720888462;
        Sat, 19 Dec 2026 14:54:48 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffe76sm3278501a34.3.2026.12.19.14.54.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:54:47 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v8 0/6] nvmem: disconnect layout cells on unbind
Date: Sat, 19 Dec 2026 15:54:40 -0700
Message-Id: <20261219-submit-nvmem-provider-lifetime-v1-v8-0-fefead5f6833@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XRzY7bIBAH8FexfC4xDB/GOe17rHowMCRsYzsLx
 Eq1yrsXO5VqpRevxGXE6Dd/hq86YQyY6mP1VUecQwrTWAr9o6rtuR9PSIIrdQ0UFGOsJelmhpD
 JOA84kGuc5uAwkkvwmMOAZGbEGzDcsQ687eviXCP6cF9nvP981gX5QJsX+G9HxM9bGZ6fbbXpE
 5IcEY/VOedrOjbNKeTDL4wjXg5TPDXXm2mSHZpLGG/35nmx9DQphjE0a75DqSs/RTLiPS+DVtZ
 OQ3nBsVLcgNK9FKYFJTg1ivFeMe+Y1OC0AYrOI3f1EvocUp7i73VPM1szfmMl5VDCrTdOaM3Ay
 LfT0IfLoURZ9Rm2YrdHhCLqsmGOVnqm7avINyLQPSIvogSuGFUSBIVXUfwTge56tShi1/pWet8
 jKvcqyo3IdmWURVTWUy5cKzz/b49qK4o9olpEVz5feNu1zL+K7VaUe8S2iLRjQoNFpTnbio/H4
 w8TGOgDcwMAAA==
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
Changes in v8:
- Keep the existing CONFIG_NVMEM_SYSFS guard in internals.h.
- Collect Bartosz's Reviewed-by tags on patches 1, 3 and 6.
- Link to v7: https://patch.msgid.link/20261215-submit-nvmem-provider-lifetime-v1-v7-0-091482ce6831@gmail.com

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
 drivers/nvmem/internals.h            |   9 +-
 drivers/nvmem/layouts.c              |   4 +-
 drivers/nvmem/layouts/fixed-layout.c |   2 +-
 drivers/nvmem/layouts/onie-tlv.c     |  19 +-
 drivers/nvmem/layouts/sl28vpd.c      |   2 +-
 drivers/nvmem/layouts/u-boot-env.c   |  27 ++-
 include/linux/nvmem-provider.h       |  11 +-
 8 files changed, 296 insertions(+), 175 deletions(-)
---
base-commit: 63b268a54b726430b613a61fd1582d8b20edfe3d
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/srini/nvmem.git for-next
change-id: 20261117-submit-nvmem-provider-lifetime-v1-fb2b3d192fca

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

