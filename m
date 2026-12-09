Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844948;
	b=gBsgZG6SkN9wWBhHqeZ3k1oCWfHEiYhQeYg1oBsAXfFnNyBRYJ2QRciFmMOiIJh2yWrj
	 sq14lREFPX3EidvqsRvbBJHMY6HyRhzE7FLPLFjBulGFO+xdREpXqXgJSldkrl0Wi5uw6
	 /04jVilevl+iDHYp8DbLj2DVkodDgFlYj3iphSiA29NAuqKnVSeobtw2vq6UCqvbAyHH5
	 Z5JyPirIR64p9ZLzk6znMHrQcB9ZC7GfNOEF8rUoXqIl7sKRfSLiB7FG2Dx32cLsEeLll
	 Jocdbw3GMF1XCcJoTyrc4zGFkFSNhQ/GWmr4h8o94CxNjGpWxlWo+jJhHKXE3HvM9Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844948;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=JPC0/alPjskYJree2cULHfpEiHwR07N3BJcZzIKJqVk=;
	b=2hznI4b/3NInJ91G2vmoY8D3A9OC0VkRYp3cvLlOMcq4N2geo3tgYo0C2ea0JOuHDBBu
	 P1M7MdF4uYySQBrwBcc5crrPjDsEGB4/yTZ1YtSjRbqbp1rzwFgGLmCi4ZtfDQrmgx8mn
	 SF1YQ8sf/MV+bwxMCX6QQEsNwqK5QBgJmCOOSQ+FMRe+68xNsG/qrVe3ypJwzqnh2GJyA
	 n2gLDZYcZGsK6eXCQbaboV/gBIm5Vf0faRN/26UY04eXBR+4yypQq3jnJx6yDgVN1ecGJ
	 q9oYhVw8SBCe/myy0jEXAtQH4IVlOchs+EksQbeKH3jBoLB78XprM7vkXMhqRqNklJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pwTCv2GZ;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DF8A606A31D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 19:35:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DF8A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pwTCv2GZ
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-8451a619da7so880333a34.1
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 11:35:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844947; x=1797449747; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JPC0/alPjskYJree2cULHfpEiHwR07N3BJcZzIKJqVk=;
        b=pwTCv2GZyRmmSWkolINRAfTruqc6cR9DS/N9N3/TAyr7rFKjFElejHx1i4XqX0hx+r
         fo1Zy8wqtRJwSFUa5hfLW0KGjcMImm/m90rzCs5+w7UCMOBZcWcul7aS+4Xep6/sSHfq
         cTh/y38eml3cFr9K+Wxk8j0WeJpGPgrUEe7ttoypmxCzrBj/MyeHaYRCgKbCN/Oumteu
         7yBbTF3csbr9BKFe9hcpbSp7J70MpatAhv00zPuORUcfpo1fsqfUs2gOpuM020VkS+bv
         Dr1r7wHIfQLXqpTXxZIsbV7V1pODNIjn6NHXPjQXBxomD3YhdfoiC/XXD+PiBzchLqoP
         PntA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844947; x=1797449747;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JPC0/alPjskYJree2cULHfpEiHwR07N3BJcZzIKJqVk=;
        b=qKJriFXjFCSFjDhheRlLiXinPcezmi4L5HfIdvWxHDIXU2Y4Jwfj55AEDWkWfHVAUP
         NTP/RNuiyLenbN2uTN0ZZ0/rApYVTpignDFiFij2NSH1H/OUk7ciH0DX3p5mrZRBD/8/
         gOnU44esYGsdvX87CUTjkUNncKDJd4SwaejMC1+cjL0gHiWmcbaHF9T6XO58uypW+XGD
         DeFeAzAb6vKhNQgRxV/my1vxL/svJuAw4yIGzTb9zOKb74UqJ1JZr/TTFus+WJ+Y3oiA
         AgFNiKZWA4YxEKpiZA6oRlsusGOOwG0x1O3oB4kG1/m3zYR30G4qXZsUPQZvZTHV6m4f
         MCMw==
X-Forwarded-Encrypted: i=1; AL+hErEioRhVXa2+J8eF7CHUFxq8LwjU35R6OARWrbjTv7k8qMiCJCHnV8da0WWgz4sSmPKQhNaS3Qc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9fKgTuGSVfaBGJOYwlOCzi5U7H8nDpPhpoboRuExslZ4yzfPh/
	FLFvfYYrh7Zvc6iS4i14JlW3xMtDRyTO6d0wrKwBrAghLKmDO8XhzL3r
X-Gm-Gg: AZFdTZdHoxPX24nD0P86wocmu/YQTWLeHyo3XgxHtIpRmOAJK4mlwGiKrVGHZKGijVK
	HUkjeRzj4orBTQuGM9VZlH9J9HDSFnjqHdT/70XGlfwXXsnnFBdykVMPPxQ43B3Du45mPOLGOjG
	AcYShBsTBIpHzGXACKZzlGjqNv5KLqWJsFfYipJl1je1M9Pf1BqWa2zQzEArszWB8CFbI7m8D0I
	R+oc0RaUr42xIupP3hboiIWDBVT/nAAiQKPY2J8plzbIbyW1qDwpygHVT417WLPjmzMDFt2cqOX
	Sej0E167g9gK4HzSjm3xr5/axceUk36sTea59oGAbSO0fN+yGNmYnkoLRWAoqbcR72AnYnEsbx5
	DwZJGEGpAW7+447hNy4V9nLFtCEquuYA4WAhzL50NJ4KfEBEWduIt6/wV+9ZeBwl/jtv++dLsoJ
	e5C5qVE5cgNFvZ3y47Nh/VWQi376gGyqX+K4xnORIDN7SqOaaBXRoXXinevnfr02Txn7LWceqwn
	LqS334rgRsiMfowNmarEFKTqcbU828tLuAVxlsU/9er6F7cmZp9r+OKCmbAIt65xPSg7Ha1rNAk
	AtuEMz+dt4DDh9WkIm/VHnNa8Qjzwf05WYUZhSH5wiA+nyHL/fL5v5XhJPRal7HFk7fuI9VzsYf
	O+fZ3DP1z0cYl/0Xwd3FOyl8tgZWPq170HowvHqNOJrGXvfm8VZ4SuRnGgY4KFZaAzMmIv1UdL7
	+e/gzaFnfB82PB+nT0FwM3sVQyHqW97f02y49t8uzwgmgFq/EZBq4DhKHCwTQ7iG4YHXlvgTkCh
	Hk=
X-Received: by 2002:a05:6830:44a0:b0:862:af57:790 with SMTP id 46e09a7af769-8643c40ab5emr2917982a34.16.1796844946966;
        Wed, 09 Dec 2026 11:35:46 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d936f4csm3178192a34.6.2026.12.09.11.35.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:35:46 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v6 0/5] mtd: keep data and OOB aligned across ioctl chunks
Date: Wed, 09 Dec 2026 12:35:36 -0700
Message-Id: <20261209-submit-mtdchar-page-chunking-v1-v6-0-1889f63bba04@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43PwU7EIBAG4FfZcBYFBij15HsYD0Bpi1q6AbZZs
 +m7C+vBppduAodhJt/83FBy0buEXk83FN3ik59DKeTTCdlRh8Fh35UaMcIkpUTidDGTz3jKXel
 HfNZlxI6X8OXDgBeKpVQSpCHG2Q4V5Rxd76/3De8ff3UhPp3Nla0TRieHTdTBjvWpyC/1BnfNt
 T36lOf4c0+40Mo8HqYcglnbgCYggBr7Nkzafz/beUI1zMK2njr2WPEUKNurFrjRcu/Bv8cIP/a
 g5utBtkJp6VS39/jWe+C/vHjCMLANV00Hau+Jrdcee6J4xpJecMUYaejWW9f1F4tE0Jg/AgAA
X-Change-ID: 20261106-submit-mtdchar-page-chunking-v1-668636b0becd
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>, 
 David Woodhouse <dwmw2@infradead.org>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

MEMREAD and MEMWRITE transfer the data and spare bytes of a request in
chunks. This series fixes the places where the spare bytes can end up
on the wrong pages, be returned twice or be rejected, in mtdchar and in
concatenated devices.

Patches 1-2 make a concatenated device pass each member only the spare
bytes of its own pages, and keep the ECC statistics of every member it
reads.

Patch 3 rejects a request whose spare bytes run past the end of the
device before transferring anything. Patch 4 stops the spare bytes of
each intermediate MEMREAD chunk at its last data page, and patch 5
advances OOB-only requests by the pages whose spare areas they
transferred.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

---
Changes in v6:
- Add two concat fixes: pass each member only the spare bytes of its
  own pages, and keep the ECC statistics of every member read.
- Add patch 3 to check the spare bytes of the whole request before
  transferring anything, following Sashiko's review of v5.
- Drop the zero-spare-byte guard from patch 5; patch 3 rejects such
  requests before the loop.
- Change the cover subject prefix from "mtdchar:" to "mtd:".
- Link to v5: https://patch.msgid.link/20261209-submit-mtdchar-page-chunking-v1-v5-0-bc0f54822071@gmail.com

Changes in v5:
- Limit the series to the two failures reachable with in-tree drivers.
  Patch 1 is the v1 change that stops the spare bytes of intermediate
  MEMREAD chunks at their last data page. Patch 2 advances OOB-only
  requests by the pages they transferred.
- Drop all other patches and the DiskOnChip G3 and OneNAND
  prerequisites.
- Link to v4: https://patch.msgid.link/20261206-submit-mtdchar-page-chunking-v1-v4-0-5b23c7487d38@gmail.com

Changes in v4:
- Check the whole data and OOB range, including each concat member,
  before splitting a request. Use the backing page column for unaligned
  partitions.
- Use the DiskOnChip G3 write validator before programming any prefix;
  keep the native DiskOnChip and OneNAND OOB fixes in separate series.
- Keep the OOB buffer on later data chunks of a combined MEMWRITE so
  DiskOnChip G3 cannot use a spare area staged by an earlier request.
- Check each member's writability, NAND subpage alignment and known raw
  write restrictions on OneNAND, raw NAND and SPI-NAND. Limit OOB-only
  writes to one page on devices that require it.
- Use each backing member's geometry even on data-only continuations.
- Keep MEMREAD's returned start tied to main data. After a short read,
  resume the remaining stream at its own offset. If both streams remain,
  require a common restart address.
- Return a concat member's short write to the caller before advancing.
  Stop a mixed write if a retry would program the same page again.
- Preserve ECC errors across clean MEMREAD chunks.
- Link to v3: https://patch.msgid.link/20261204-submit-mtdchar-page-chunking-v1-v3-0-2f36958a6e8d@gmail.com

Changes in v3:
- Rebase on mtd/next and preserve the per-chunk MEMREAD statistics
  initialization in patch 4.
- Link to v2: https://patch.msgid.link/20261108-submit-mtdchar-page-chunking-v1-v2-0-838cf8934ba6@gmail.com

Changes in v2:
- Add a fourth patch to finish requests whose OOB extends past the data,
  following Sashiko's review of patch 3.
- Switch to OOB-only operations once the data runs out, including when
  the original non-NULL data buffer has zero remaining length.
- Advance beyond the final data page when OOB was consumed there, and
  keep raw-NAND OOB-only writes to one page per backend operation.
- Link to v1: https://patch.msgid.link/20261106-submit-mtdchar-page-chunking-v1-v1-0-2973a03531bc@gmail.com

---
James Hilliard (5):
      mtd: concat: pass each member only the spare bytes of its own pages
      mtd: concat: keep the ECC statistics of every member read
      mtdchar: reject OOB requests that run past the end of the device
      mtdchar: bound OOB reads to the data in intermediate chunks
      mtdchar: advance OOB-only requests past the pages they transfer

 drivers/mtd/mtdchar.c   | 57 +++++++++++++++++++++++++++++++++++++++++++------
 drivers/mtd/mtdconcat.c | 34 ++++++++++++++++++++++++++++-
 2 files changed, 84 insertions(+), 7 deletions(-)
---
base-commit: 921ae7b784ed3ffc2960c6d84c6f06e88f068780
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git mtd/next
change-id: 20261106-submit-mtdchar-page-chunking-v1-668636b0becd

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

