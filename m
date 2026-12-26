Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.63.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798248880;
	b=OhnGGicJ1pjK6BoX2ruJFX7UusqX+Rfq9g4m2A5832AmZ/qDOEqcS5MeLd2CKLk2SvN0
	 uYEawcdMPG9A9CRBgzVgcCdfGXhSCKDKn40b9qKlV5w48NJfButcj8TqpGUcCZsQuzXWg
	 jL7AMp4AZqgRvzqWx6slry6WS5Brw2AuJ9RauA33leH3MiJa3BaUJIU3YkCEWdBsO73Wm
	 myPU54zSylgR3ui0whfNT0Dv13gK7iU2/A12NQm9T1HDkomjssSTftxxa1yPxmNkWbs3Z
	 I7xKKrb+nZqPGfLFpvJES3emcMkAN/+XgFfGPFwqKWLNs4uS18hDV9Wu4hormpiYxwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798248880;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-USESPAMBG:From:To:Cc:Subject:Date:
	 X-OQ-MSGID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VdqAFmkYptCrbUQ8IueEF1Mlst1cUUpqO/NllBDMa2A=;
	b=pi1SRhhJHUnhmhtx/QpjQpH0iN+EwfTSad9YUt7wfLKeQ8IwwQC10btsHbxvoPMcKGY0
	 YEG5qHqmTVfU4AqdxAg7/4P5TdYFjbaGjEpmiTeGxUkh8SgDExLxP8ebEKQkgM38tFz+k
	 YhQbxoui7HtUfjQfX+RAV3FjvLtb8Qckwo350a8z3g2tPhG/9cohK/H+XDM4UfenuKEVl
	 Oono6lMfXIuUWF07jQvwKZxyPorjPWfLJh4SOnnrffs4yP6eyIbZ6dPoueP+35SX3tjW8
	 XyOf/X5xi3EoBh0ww2PECL1DyltgqHnfvzxHy4ffgbPah9jK9ImqQYgxVUhE9kIQIUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=IQli9gfV;
	arc=none smtp.remote-ip=162.62.63.194
Received: from out162-62-63-194.mail.qq.com (out162-62-63-194.mail.qq.com [162.62.63.194])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBCD0606A31F
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 01:34:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBCD0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=IQli9gfV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798248874; bh=VdqAFmkYptCrbUQ8IueEF1Mlst1cUUpqO/NllBDMa2A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IQli9gfVwWVxbelj7BCJ8NRFE8Jt5eHQDkhVenWA+tAQIfoQSQYIeb29BzidAGrKD
	 rJ4RumHXVSvYnrYs3KvaihKuz8v/ljbbN/7kQN3ai0ZjWB9jBXSfa0PvxS22kFB3F1
	 sQmuqNhPZ9GCmeJyHzx0h6a7Dsi+/wYJ4m4H/V5M=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id 896B526C; Sat, 26 Dec 2026 09:34:22 +0800
X-QQ-mid: xmsmtpt1798248862tp7mkdvnc
Message-ID: <tencent_E1857CE0A7D1F65A624EABDDB175F32A7C09@qq.com>
X-QQ-XMAILINFO: OZMlMiGBv3y9P2KjeZZRgu/GlAPs7jyj0HG/h83PCE100UA7zV1pi7rvB3Or23
	 hLBtmso/PiRycQEKxYXBibigMm/OY5SE1CDAEEKhu6f5PwHGLpRDMZ2nm676Lb3mpRRRzyH9B6zA
	 0e7ixqxopcrEqwuUBiVPfN/MlA4XfgW1lOKpGpRJe8N4pGuimXmbJM1pEFMC43NWMiHc8z5kWnY7
	 YJxS7lUeU6HxSxbVZVv4n2+wVz1SVG0lo8YYda6P6bxeozn0FxUM7nH5Lc1XXFiglCCW2DbmWw8i
	 ez6djIDDnJotblt1OnyYMgok9RN+h66YQzUMbz9JNX+m91F0irZ0GPCdFhV2tv1s8SF403KV6/Up
	 ydTpO/tOki82llwOica6Rj1kr9aX0QFgwjPiTqrUQo7ZA9G99iTbfJ+Klbh9v9Bf1kgGg1iVuNc8
	 oQXs166F1bEk0moei0rL09mWfR6YpPyBdHyZCfMOMAf2jR1uAqbr+7HKmo+mvyftrbeHLCGAdysS
	 kHoBtJb5LspnXjPURcUwwqIM+Tgd1kAI82hbhbATH568wXXB3Ga/T+lu8ZaPfdUIvUg7GWllPSqp
	 Mp0rbQbvSGEGfy+YewNQypfu+Q1CuwqD0DdtqIBxR6xC/d3NGO++bfVbpiAsFq5+HAnlvLAqfMds
	 VXx+NFe+N3pvD7N7bAlDelP7sKO5Tnz89+4B1mI7gIwwzqQ+7kyQVF3NJn7TdIgHBKr0h29o1WWf
	 lIEGnoa0XmT+1qZI3CnpomQA+jI0vS9NDbYRT0Rn2pIgkvMjUm7I/whOWomWVAimJvOU11nW+t8B
	 NKttoqsEMfyeALDWqoS1uutM62WN94lpxw9iyykT/HXVNT65mCjKx5OukjXa9afJ4kxS+dvup/KB
	 aDJe8B2gVhYmApESrwRnMplPv/9EMngqrriHL+u2wEvTXPJYh0eiMMVYcZx7ir/U/iTL3dU+vOu0
	 v2Erfn0aBu5mdLTTypou7EFmYdSgfO1E/C3SN7A2l2CQpAh+ASBpf57hO8E/i0GCjiCAOS40ZwF5
	 E09mqUluBT6pUY4FaEs0uXasjcFySk4ZCGyhZpeiJhnR4gUugCEuUi5T9GKmxED2yQE19pwPl7/x
	 O6teED
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
X-QQ-USESPAMBG: true
From: Jingyi Sun <1045704958@qq.com>
To: Brian Mak <brian@bmak.me>
Cc: Pavee Zheng <pavee.zheng@gmail.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	David Hildenbrand <david@kernel.org>,
	linux-riscv@lists.infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>
Subject: Re: [PATCH RESEND] riscv: mm: make pud_leaf() only care about the leaf bits
Date: Sat, 26 Dec 2026 09:34:16 +0800
X-OQ-MSGID: <20261226013416.31068-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <ay10-UVMJblwp4hf@bmak.me>
References: <ay10-UVMJblwp4hf@bmak.me>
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

Hi Brian, Pavee,

Thanks for pointing out Pavee's series!

I took a closer look at [1] and agree that Pavee's series addresses the
problem more broadly -- in addition to the change_huge_pud()/zap_pud_range()
PROT_NONE PUD failure we reproduced on a 1G VFIO BAR, it also covers the
1 GiB HugeTLB FOLL_FORCE livelock and wires pud_protnone() into GUP/HMM.

Looking closely at Patch 4/5 also reminded me of an edge case in my
standalone patch: on riscv with CONFIG_MEM_SOFT_DIRTY (SVRSW60T59B),
_PAGE_SWP_SOFT_DIRTY borrows _PAGE_EXEC (bit 3, which is inside
_PAGE_LEAF), so checking bare (pud_val(pud) & _PAGE_LEAF) without gating
on (_PAGE_PRESENT | _PAGE_PROT_NONE) would misclassify a soft-dirty
non-present PUD swap entry as a leaf.

At the same time, note that with Patch 4/5 making pud_present() return
true for _PAGE_PROT_NONE, mm/memory.c:follow_pfnmap_start() currently
checks pud_present() and pud_leaf() without rejecting pud_protnone() (as
also flagged by sashiko-bot on Patch 4/5). That path directly intersects
with VM_PFNMAP 1G BAR mappings revoked via mprotect(PROT_NONE).

Since fixing the full pud_present()/pud_protnone() contract cleanly is
better long-term, I am happy to hold/drop my standalone patch in favor of
Pavee's series once the follow_pfnmap_start() PROT_NONE check is addressed
(after the holiday freeze). I already have a QEMU riscv64 Sv57 + ivshmem
VFIO 1G BAR reproducer set up and would be glad to test v2 of Pavee's
series against it and provide a Tested-by.

[1] https://lore.kernel.org/all/20261221-patch-fix-mm2-pud-hugetlb-gup-v1-0-ad2d165c88a4@gmail.com/

Best regards,
Jingyi Sun

