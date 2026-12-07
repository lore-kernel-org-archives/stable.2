Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681474;
	b=C1hgXoGCk0sC4npCoXQlQGDb62P6982CBt6XyZLGqB6oMxKmj9jkA8EBbjjNYMFE6vcn
	 211+DAszXClzlmyEY12MhcIq9k2N5MhuAetW2ePBjx8oD3LtDenL1+WwP1O/ZL2WZv5ex
	 aSxk9yBOthYe7DarYt7zB5L7ohe2M1jPmecfC9K4/5BgTccTlO85raXzwtATpa1htWrPn
	 Y2fF3yGFIf88c0krWPcHb1bOWeiZBtbzgH1u7nu4EhDpMSFsyN0RXn9anAg82STd+15T+
	 AwWy5rvTq90FkVnMgdNXwkqlXvRrg8gFaFJDPe31Jzbu7oqf6A9+PEEIlEzyCAkdxUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=HIML8buMHQoPhHW7biYaZLph0poRt9dW8diYuw4AHkY=;
	b=oCvrvKkfcre/fHe9hl3cNveLVwCZpuq9DmXONH2oEUuHyCWfkXHMTgKWXprF9ihS5CNj
	 e3SswGp7YpdHF9Mm+b32JRYrnGRga4tZGibd+Yz6fT4CNeLmwXQjoI4NL4bxwbej+cOiQ
	 grD1MISQVovEnicqZi8yNemTWVi+Ovl0YKWPy8ldvjoE18XtZMJ0FnSLPAvHTwe/J7z6d
	 XfF7B3Dhf8yBfn1csKFFuh2qYqlo8xeVz76u8gc3/rfsYRkRxkJOmoSst8wej5Rf2F3ZI
	 uEpUELyimQ0lGoY1OJENu7RkxS9ipzTJIGjvDuEoAnhmtEuRdU+pMQlaNPuUmKpeLUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=It1aQ9Ff;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A8E6606A6A1
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 22:11:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A8E6606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=It1aQ9Ff
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-86298f9267fso2301406a34.0
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 14:11:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796681473; x=1797286273; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HIML8buMHQoPhHW7biYaZLph0poRt9dW8diYuw4AHkY=;
        b=It1aQ9FfGqeHzWvLMLY2oAOQkabMnOOIZ8L5/o9dsr+9G5OWC0EQEQihUZLkd2D6HW
         c+2vlgFNlckoiJ1txKOiidMe3LWFK/d71D7dFYiQkXAE+ULnVHDb8DaXFT5/ZpedtjqG
         J2VilEP1ruRhk4XrUaa4cHbrglN0hSa04b0MtbufmqHs/CbJH30zw2pd9k5YqoDOPiO8
         sP+EIgEqYcBAYY+CX7Fu9Ip/TL7/D1bszf7YS+5AiqHSHdGuuxB2zxjBHuoOdcSP87Sv
         zYccYj5qSKksvl0foUG8emGMT7E9tLLLDRkyJnSM0TY4ED4p7S+CWX/7deR4yHvdfPpl
         +Cnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681473; x=1797286273;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HIML8buMHQoPhHW7biYaZLph0poRt9dW8diYuw4AHkY=;
        b=Rg9+6D9/gkvNWnQwLs55fKjMi9O8ciQagjFNqGZwDNpNnAAENXZvb7xfMqTP7ylTC4
         8OZ2r4fwJMzy4MKLtp84o4WY/ZU34CB+rP1u2doR3yrYdn7bSwLqe9hxL2BgC9UsA1KK
         MJM4rPMs1ICOcXSRNVv1KgH9GXpn8OBfhhjaJnVR6DrizcypKWKul72s7RnlmTC+o6QJ
         Q9hOS2Rvh8f128O9gv423aNB3FCpgHGImg0aX+WmlZzkvxDNHEyV8bagLS1uDjueMuEU
         1L4lBtn0R55niSF0/oqNwYOy7mKmIjo9UeI5qQkNvsL6HffD57HgUX2JjN5HpruHvBhK
         wjaQ==
X-Forwarded-Encrypted: i=1; AL+hErEHnuQntZ5gaCTkf8UE/MFDESTnM2/Qctv6XrxFOeV8jzHY8CicfZp9z8McJqm6ToUw46M9b8w=@vger.kernel.org
X-Gm-Message-State: APuU4Z8kvTxVOAUAHWaW4CCGiPPuH/xO4m6w62iUeOu6gZ42rATaWx9s
	CKy2Wr56QJH04t3JYq48N892cl47PE2nXN4GNhhbOX4O+FXE5RZg8EAK
X-Gm-Gg: AZFdTZeue2jXIwGEeg00rx1UsYg63msU9NkXthoHOBDP9bzF3L/TRpZOcYi9TI1g3K9
	Rakrttu4aD9CVj29q6OkFpi8UpUO4Ec0h14whIllAVuHKCKYflnB5PzA4uIiNlkkKREq43EuBF1
	JUMTOV28kzZADYrXyThGGGbO0SWnizYtyk/kKc80ZIBHus5TcEGuEesQ3HzFaGUaN58i4+loLqR
	T6TcRuSzYhhR9I7+VUPUqZtavEZMMXMDHZ+bntWDr89ZC6GBdQKL0x3V+d1oUJo1mDXP1Upl0VW
	7Oym5fneHuEhawJSxQo8SvE0p6Z1C0XSlmkRjNAvqhCrEniwdB96x2FMI3cCSqLiD2zJs+Pyd4E
	G8CWzC9n3GLmv+pmSrdsJbQl9FOOLOLa67JeyK7CE/xa5B4XL1DgHSq76cD83njR90qUxcSeweD
	cGFB1Ip2XBt4k7U2HrMLe85e80Kgw/9XCU2o0PPGWJXZRBa7ZZr+uxI/JmHd1U+tw/GgFef0Nuw
	wfoVMkRLcnWN0Vb2rv7urzcBfuHvleQ96uRy5Qwqy66oUoPTY4edzAKmaOsscZBFuIYe+n8xDfP
	ZDADBWqkCoaVqJJrXABe4+8DSRKtuI8Bf/ydvw5lXB76/sKPWBwNst69SaSqnlGXNknsvHg/wrm
	R+c28U3YSJzEr28T4NMTd9nVlFwjrSw2pOos8bPh6UWVdSnxHzlxMvjQbJuHQbkAVKqsfmcHez0
	aHKuQy9awUG7uf1TtvirXEHz5F+uHWA/fqg99IeJ+gxVBkoXJo2EFgi0Q=
X-Received: by 2002:a05:6830:71aa:b0:862:9239:b5f4 with SMTP id 46e09a7af769-863f8a468e5mr11545861a34.28.1796681473017;
        Mon, 07 Dec 2026 14:11:13 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313e75sm11751763a34.18.2026.12.07.14.11.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:11:12 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v4 0/7] nvmem: disconnect layout cells on unbind
Date: Mon, 07 Dec 2026 15:11:00 -0700
Message-Id: <20261207-submit-nvmem-provider-lifetime-v1-v4-0-97f75ffaee6d@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WRzW6EIBSFX8W4LvLnf5pm3qPpAvCitKIW0Ewzm
 XcvOk066WqasDnh8p1zLpfUgzPg0za5pA424808RZE/JakaxNQDMl3UKSOspJRWyK/SmoCmzYJ
 Fi5s304FDo9EQjAW0UaQlk7yjDdNKpJGzONDmfHi8vt10hLyDCjv4Z8LB5xrNw20slcIDCg6gT
 YYQFt9i3JuQfYCbYMxm1+Nlldgri0czrWd8u9hnsHdmMvjIl0Wd6NmhCc5hN7LgvTg6tcnzUYk
 RTgjPWZ2xuqxIQxFFXvhBjKdfs5f97RFJzTa2bxMucsWFAKkhJ0rVXVnQSlZ50zBCylqLSjRdI
 0i6Fx6MD7P7Ona80aPfP9YZD0FcadnldU2ZLE69FWbMYpSDvrF7YvMIkUViHX+Hgyo0rdVfIr8
 jMvIIkUdiwXhJSVmwnLB74vV6/QZ6QfzSZwIAAA==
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

The registration rollback and sysfs read bounds fixes can each be picked
independently. The remaining patches keep provider cell files available
across layout changes and retire cells published by a failed layout
probe. The U-Boot environment parser can then propagate a cell
registration error safely.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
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

 drivers/nvmem/core.c                 | 362 +++++++++++++++++++++--------------
 drivers/nvmem/internals.h            |  11 +-
 drivers/nvmem/layouts.c              |   4 +-
 drivers/nvmem/layouts/fixed-layout.c |   2 +-
 drivers/nvmem/layouts/onie-tlv.c     |  19 +-
 drivers/nvmem/layouts/sl28vpd.c      |   2 +-
 drivers/nvmem/layouts/u-boot-env.c   |  27 ++-
 include/linux/nvmem-provider.h       |  13 +-
 8 files changed, 275 insertions(+), 165 deletions(-)
---
base-commit: 3a4c3aaebfe40cc8d6517b749920068fa7a9d9a0
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/srini/nvmem.git for-next
change-id: 20261117-submit-nvmem-provider-lifetime-v1-fb2b3d192fca
prerequisite-message-id: <20261203003428.2867091-1-sashal@kernel.org>
prerequisite-patch-id: 05bfd644ee49ab62ffcc695e54131b0bf8757524

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

