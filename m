Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797784198;
	b=HcXPbeenNm6BAqaAxTbaixV2gGucHo9DeGQLRGBAMv278xtQbBTFU1Ml/qPFmPEhRR5k
	 Gi3qlIXG9/iv86KZBO1X1kvMiAvqFtQKDahwHeyqSjbDgAR51GcjNCp5u3XMbA0lT/lrk
	 tw7/cHiosMYzO4jLpxs33ujjn9PrpXXmGQkNTRSd/7P/cpYq7L9pOujW5uLWxM0ur6PYw
	 V692mxTYd1WmRyev0lJZURFiU4BbMBfJTvS4GnEm0LIliK11gIVZus2CIPhf5v2BFEubI
	 k6IsCq0D4FZ1+MVYhE/jVXDRVKs3aJxNdj7RJqd1j1Mj56E4Z4hFxPpw0RhmF8pvwUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797784198;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=NKqUB3r7tCPYkgjjuWM7ikjk90H3k7LZM7JKVmBcLVg=;
	b=SYDzanrrDhyfxZj884Bbyg4l6N4DUKteT6arBnWdPIZ+wuzEFWg0//wD0Af71tel72yQ
	 NMeA/cTa6vaoGoHc9hx3db7FtIss3U206dN6/oikFtODo7Yvz9d5wH7ql5f639HgCZfJL
	 Dw+i66KGf59gHYXIVxePp7k2sLeLM4BJg6OheRdbJe0gpG1BKy3SkCnxvS/G3iJ7Pt7a2
	 4Ezg9d9sRb4X8TYEHgVdVhx1a75214hikBDq443Ug23WigQkoABQCaKjy69ZKgRnf+TXk
	 Hem/dHyO66YbRYYnAEniSCSuZyW1yzrCfx41f+tFgkTJi23mH2CuzQsjyI6YuzTGQRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b="M/V1nB0g";
	arc=none smtp.remote-ip=43.163.128.52
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.52])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE900606A31A;
	Sun, 20 Dec 2026 16:29:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE900606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=M/V1nB0g
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797784188;
	bh=NKqUB3r7tCPYkgjjuWM7ikjk90H3k7LZM7JKVmBcLVg=;
	h=From:To:Cc:Subject:In-Reply-To:References;
	b=M/V1nB0gWspHSFheH4tOGHDJ38E7v14yeXNhNZho+ewWRrYyk6Gyo0mMEy/BVcNL2
	 /uFByReLWyrcMPVEpHaCy4YQx6vF7Jeq8iL5FRDrW73Z64qJWDaq8K/DTgXOL+7DDx
	 6qKiAnZYCHS7m5i3+TvDWUeCdV5r/m2vxTxLrFFU=
Received: from [10.232.79.223] ([183.95.251.123])
	by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
	id 76D8AADD; Mon, 21 Dec 2026 00:29:45 +0800
X-QQ-mid: xmsmtpt1797784185txqv4kyfv
Message-ID: <tencent_D085B431653652A041F0DE5E7D5D365DF008@qq.com>
X-QQ-XMAILINFO: MRMtjO3A6C9Xzmz0cLoMiBAvXemHajZDEQwTizBdXqtjUTxDqU/xbzuBmYco0M
	 2X9WfUXCGKSx126xsJIFbfYfXLnp/4vYPJWY8wPIp8xIHU0qDP2j7+enLxCn2J8dZ0WF0Y0+2vzY
	 PdGvMbWf293PLOtSXS6IuTiIfe8G2F/vFQrCXEc5BNfMCROhWXPIDVgVQAPGkZN+F8Jl+Mgg1sXF
	 w+bA9VUj6ARJFekgdVBmYKiJYwYkzycNy943IWGJwLp9GMvzOmTWc2fZXtr7mpt66seQHL+UVQfH
	 BnpYDX2zFx2S4ofUqKRTq7O2FbyAWZFutLaQ7BP0d4inrAqXqx8Hp2dlCfgxQ9ph3QpMa6hwwPD2
	 Rnb3cOeNPpNyir/IvyrBjU97JS6XH7ba61QrrFmhF9NzvQ8/KWaFAgI6Ec6pGAfrCnFwd7sUtT0n
	 cfGwCGDRDb/3f/pVFLdqgepoQDbwgZsEWIGo4EdGgV3cNhqb+egY58aLauUgnZ37jrWuI0KbWq1Z
	 nM9CBex2YwCiYE3LtjE8uoLjzOLQTxMYFxwRNZTQYy+OYvwUunztBfpGp2WdesCh6ZrQcl+u6GtU
	 xPoM9IQd7Agh9sZbH1qfWDh/tFgpkU+P2Yj7y7IG0d0X5Fq/r2GB24uBiehg4qq4hs4ht7u6P4W2
	 BNMyNIWIWH1Hcfj4XiQP3CuxGBAp0Z7taqucCeY/bo+7M6WVlLJxLfalxhmZFXnTQic+tBOGSGmi
	 NdyrMS8UGqETPWpxDVUEzYP5P13On0TuUtMW1+xSVusloxegqgJgKFYlTAWQPw5hSdjpgRiMrTke
	 4XIv5/+L6a2ZSH3YL3bunkGxeG80Ud+V/WwlMFyDz322VnR2KFkMCPdZh6RCiAnTBxmFDoVlZ1rv
	 80mK8KvStzw4zuJW4Tzxif2ytql/UEOY5MhxQcRlkip83BEAcCXl/oQIGMi+3geEOeqGMu8MPuLr
	 KreHit0BEJvrOlQv/asgKCELYruY3HTpEEra/kQLAUiK/FUX9T3Pb5UUWrX9/C7YhMLFUA9BGcV6
	 YfZ5mg9z1wrhdJzX0yCQjjTt0tHFSls35ijob1nOoqPKt3pfHRNYEcgqA3o+6ecTt6xH7dty/lvg
	 J///PuTPUwoGg/zvOb4W6cTRwvJQ==
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: Xiaobo Jin <jinxiaobo25@foxmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: jinxiaobo25@foxmail.com, kuba@kernel.org, linux-kernel@vger.kernel.org,
 netdev@vger.kernel.org, pabeni@redhat.com, shaojijie@huawei.com,
 shenjian15@huawei.com, stable@vger.kernel.org, yanghuaisong@h-partners.com
Subject: Re: [PATCH net] net: hns3: fix copper link down on skipped MAC config
In-Reply-To: <179744542065.3136.8038081963800629719@kernel.org>
References: <tencent_BF18E02D69DDCAFEA56A8228BC99FA366D09@qq.com>
 <179744542065.3136.8038081963800629719@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thanks for the review.  All four findings are valid.

Findings about the stale cache, the unsupported 1G half-duplex and the
invalid req_speed are pre-existing on the hclge_cfg_mac_speed_dup_hw()
path: before c711f6d1cee9 the condition was "!mac.autoneg", which is
true for a copper port with a kernel-managed PHY, so this path was
already reachable since c01f6e6bdc1c.  This patch restores that path
for the reported regression; v2 adds the guards while at it.

The IMP-managed PHY split is newly introduced by this patch:
support_autoneg is 0 for IMP-managed PHYs as well, so v2 excludes them
with hnae3_dev_phy_imp_supported().

v2 has been sent in a separate thread and addresses all four findings:

 - High (stale cache): hclge_set_autoneg_speed_dup() now updates
   mac->speed and mac->duplex after hclge_cfg_mac_speed_dup_hw()
   succeeds, so a later hclge_cfg_mac_speed_dup() from
   hclge_mac_adjust_link() no longer skips the command because of a
   stale cache.

 - Medium (unsupported 1G half-duplex): the duplex is normalized with
   hclge_check_speed_dup() before hclge_cfg_mac_speed_dup_hw(), so an
   unsupported half-duplex combination cannot reach the firmware.

 - Medium (IMP-managed PHY): the condition additionally requires
   !hnae3_dev_phy_imp_supported(hdev), preserving the c711f6d1cee9
   behavior for that topology.

 - Medium (invalid req_speed): req_speed is validated with
   hclge_convert_to_fw_speed() before the command is sent.  An invalid
   value now logs a warning and skips the speed/duplex configuration
   instead of failing the reset.

pw-bot: cr

