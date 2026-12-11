Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796969836;
	b=HpuQMm64WHlnYwG4ccQxI2w7TgqzzY3gceE+43RFI3P2u/1jgEVf01ur+dkV5DcqW8wS
	 T2kvZQXb018Uia75Km+4I3FI6Sqk1kuZZfA09BtZHJBOsUIsM1aVOID/TC7HDQcw+/rF2
	 cFYzU305yUpwoqV1r01C2RBBzmI+MXvZkgAGZuvtWoPB+i+qsvr6bamWi0NGUCMncKgT5
	 ozWTm6dVr4OPM+M91qcQrr8Z/Ts7cwT2b5/Z1eoznHhcJKQJAjr3fONQdTjLtvvh37AER
	 oYVTsgjKJXTB44j4x0rtminqs3XGqKBR/Gnz+7B6gms3tvRMgKFa7CMi+B1Lm27zEXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969836;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=PyWeZ4tAjV1LLCRGh5bbS/NbW0yv9yPqXMXiQWSkpaE=;
	b=yd3QiN832jo4CtC6EJb2Gogx382zJMQFNpWOFevfTWjBdXcmBAWbDwkQF45OalJIbT0R
	 iS7GoifpTity57cBJ+Yl4NTJLrlts7QEGy2ooeB04Koorwzxd7sRa2IZ3Mh+XTf6dF6Cv
	 hvtMD8vtvKcNboc/ro77s2gBiLdoOrLnBq0tTF/t/QHEVbM7isXaMPFZmDXrfPHf7rB58
	 yVqypC4+AiIcxxxe7ha88BG/cRNpcUQScC6/98zRBcA7UpwkndJxNOJDNQthxcC1sHHQA
	 Lb3LAD6ciDQ1n6VWqF0K7hzTUyh4KcKhZVJrf9pKEGIoQt4dVgbqniK5onDlJdS46NQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pmt0rCN4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 135F8606A688;
	Fri, 11 Dec 2026 06:17:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pmt0rCN4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796969835;
	b=ug4Jm65CWkc84K0DKaznbvLc8ZXf8I7/al7ffAAOTDeTo819VUVLC9l5oiM5TsEf5bWp
	 Vh99riZivBsAvB9HO6U9pBE6jF19/qthEK7DinAyJ+dhTzo9M4d9aeD3Vpzwn4/xX5xi/
	 DzpN8FHJA3dDH1ez7YNV2rjZj0e7VOKR3p+PRPYHlboR/vAs1Gkbt0iaX3Mhs7dStcD8v
	 RWXFvWgmJGUxfSlTQmTFda8pD14jlBXZpnXNc42lmvh3LO1X6kwltqSx2ikG/wieT11nY
	 S4IPzRYkJhMAfCZCYMMkg0ZkzEyDqWDV85HTjM+tgKYXpbI1A764HSbSsWbE3yxlKdQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796969835;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=PyWeZ4tAjV1LLCRGh5bbS/NbW0yv9yPqXMXiQWSkpaE=;
	b=kSwG65a6/pA4ZYaJxW+jdplll5VBXZLwLRYf49HB5MbEpAzMRJFcyuwTyaa66s1AHojy
	 N6x/wKnCUacXVf14qlCE8KnDHKI+mP5mGIULxXWRyjKChzxOYvayRplT053X6PZcWIod9
	 OLXzJGpWkQTgZn0OsNoAH+7Z7hpFflwjDw54rSB4cPJy7TUSN0wAuR2LTDavjdhc6AduU
	 Fv03jaUTaahjp6DQBwXdU0cF/YP9y1fUbu0xYVQ5qTqj5T1avUi77KCi4yLSP1w4bX1zv
	 90DBAki82c/bpCMiWlrk5MMHyjIsyCS/tOwVnpVm1PKloxPscFD2BD4tpLvNKNBHOkA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 063C51F00A04;
	Fri, 11 Dec 2026 06:17:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796969835;
	bh=PyWeZ4tAjV1LLCRGh5bbS/NbW0yv9yPqXMXiQWSkpaE=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Pmt0rCN4/iARhMvZ9d+Oz1eodgJ2Krx8UVzZTf8yr0WB/EYGGF9nNGPp5517qBk6I
	 nfV2h64ahZldLnkNPBJKJpdq+Iq3OxRsjXtaOMQPCi9rRTAKZAjriO5oOXAedksOTT
	 9279usXCw+W0oFwlAQ3FcAYx4BGNo/1f2xzAvykv3VGwAmuSLOrPoiWiOKw1Jn1Pq0
	 gdEl9RkljsCjGNWakTAL6PE4WqGL/JeGouqaS1CLqSGPZN56B8JrYdUX2IFvFKbeHk
	 IEyzqE4AVaMIaF5jPLkpTNHv9mNvffg6jl2XsesxsHQyKKNC9w9Q2aF8HzZoO09WAF
	 WCgoK7RGZsG8g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7383B52557;
	Fri, 11 Dec 2026 06:17:14 +0000 (UTC)
From: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>
Subject: [PATCH v2 0/2] riscv: kexec: fix kexec_file with CMA-backed
 segments
Date: Fri, 11 Dec 2026 14:17:04 +0800
Message-Id: <20261211-riscv-kexec-cma-fixes-v2-0-839d5393018f@iscas.ac.cn>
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
X-B4-Tracking: v=1; b=H4sIAGCVG2sC/yXM0QqCQBCF4VeRuW5ANzLXVwkv1umYk2ixoyKI7
 95Wlx+H/+xkiAqjOtspYlXT15TgThlJH6YHWO/J5HJXFrk7c1STlQdsEJYxcKcbjH0rpb/6Kly
 ko9S+I35DSm/N37a0T8j8PaPj+AC0/2OweQAAAA==
X-Change-ID: 20261023-riscv-kexec-cma-fixes-9bc69798a5cf
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Andrew Morton <akpm@linux-foundation.org>, Alexander Graf <graf@amazon.com>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Baoquan He <baoquan.he@linux.dev>, Nathan Chancellor <nathan@kernel.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 Li Zhengyu <lizhengyu3@huawei.com>, Mike Rapoport <rppt@kernel.org>, 
 Pratyush Yadav <pratyush@kernel.org>, Yao Zi <me@ziyao.cc>
Cc: linux-riscv@lists.infradead.org, llvm@lists.linux.dev, 
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Han Gao <rabenda.cn@gmail.com>, stable@vger.kernel.org, 
 Kevin Hilman <khilman@baylibre.com>, Han Gao <gaohan@iscas.ac.cn>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796969833; l=1827;
 i=gaohan@iscas.ac.cn; s=20261021; h=from:subject:message-id;
 bh=JavIJcK1fT1SpZ/bvr1Tl5ooUHXh5PPsLpDMWhllF1Q=;
 b=K+ILK+ZhcUbApJo8PVGNFNe1oF0Ox8w3FWzr9PZbmXeeDafFrf8Bo6VdvNt8+w9I8sbmsP2Ln
 9hxBtrRUp8AA/pzfqpYzHPqLT/P70Ek1OEmv2KxYkeBFXP/Lgs56zEr
X-Developer-Key: i=gaohan@iscas.ac.cn; a=ed25519;
 pk=J8WHEK3filS86QaCaIHDGafqhxKyQ4K7+vFgRirTIiY=
X-Endpoint-Received: by B4 Relay for gaohan@iscas.ac.cn/20261021 with
 auth_id=1262
X-Original-From: Han Gao <gaohan@iscas.ac.cn>
Reply-To: gaohan@iscas.ac.cn

I ran into these while doing kexec_file reboots in a loop on a Zhihe
A210 board. Things mostly worked, but every few rounds the next kernel
would hang or purgatory would spin, depending on where the segments and
the DTB happened to land.

Patch 1 lets the RISC-V relocation code turn the MMU off even when the
entry list has no indirection page, which is the normal case now that
segments can be allocated from CMA. Patch 2 fixes the purgatory
relocations, which assumed a PC-relative low part always sits right
after its high part. Without patch 2, kexec_file is broken on every
reboot with a clang-built kernel.

The generic kexec patches from v1 have been applied to the kexec tree,
and the DTB reservation patch is in mainline, so v2 only carries the
two RISC-V patches.

---
Changes in v2:
- Drop "kexec_file: Honor the segment alignment for CMA allocations" and
  "kexec_core: Clear the unused part of CMA segments", applied to the
  kexec-7.5 branch of liveupdate/linux.git.
- Drop "riscv: mm: Reserve the DTB before scanning reserved memory",
  merged as fc91dacd0c2b.
- Add Cc: stable to both patches.
- Collect Tested-by from Kevin.
- Rebase onto riscv for-next.
- Link to v1: https://lore.kernel.org/r/20261023-riscv-kexec-cma-fixes-v1-0-825b90ea23c4@iscas.ac.cn

---
Han Gao (2):
      riscv: kexec: Disable the MMU before walking the entry list
      riscv: kexec_file: Pair PC-relative low parts with their high parts

 arch/riscv/kernel/kexec_relocate.S     | 29 ++++++------
 arch/riscv/kernel/machine_kexec_file.c | 84 ++++++++++++++++++++++++++--------
 2 files changed, 79 insertions(+), 34 deletions(-)
---
base-commit: cdd490c34b760202b36e0d855a5aaa847a036431
change-id: 20261023-riscv-kexec-cma-fixes-9bc69798a5cf

Best regards,
-- 
Han Gao <gaohan@iscas.ac.cn>


