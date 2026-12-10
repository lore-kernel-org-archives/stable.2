Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796887216;
	b=Idpc/8d3XFgaYdEcIuExKojcZZb82ju1e3USgFTtP1tocrLJU/jPU+nfwKim6wcVzRAg
	 SM2Sz03YFcCMWAGohhq4Kx/hVcSfeLLGl7N1Ep8Z58Kl5pWWUHyaTpInTHivnEX4+juoY
	 X2qMdEhQi5v93qtKb1oruoryscGvqwRXjQvI0RR94V5MFLKG6blFyreMlZl5Zc5/yALOV
	 3PeL0X1RJ/9TrMLB+I4lzjwzALrJbXO97FuBNn/+SeGslKBIz2IMKpEOhSG3LWO+fwO5L
	 V3ryUF7kf/VZ/Nfy2M1AQ8jkDi5iA0tJw5CjdCc0jM1x3TBdpRDiyhRwgUD2COJWDMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887216;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=O5GxKar454wchpK9gUsRay6KjAXntJ9rqfAeHOC7Eag=;
	b=RE+BvZKA7RSDyDWJmNNWFkQrum3Mn64Gpz0bYwo7oGyJ7SAmd4Y1NSONmpFsV03xV/1q
	 2BTeHl1WpB09b8jteb3ExaTmze6n40M4BWjX+E78stbrLfAENXl4colOVWbW2ETKY9SqQ
	 vaId9ezjXs/BTeYACju2LUlPBLdmLoKEazvWCsdBpTlsux645z2BjE9EgszL8k9Ym7e1Y
	 jbiHgXP+mh4Cpp1D/Xpd4wfzOIKxj49zACZNkuYHvN+JqdEGmoJLRXPo4fnHf0rFXGEsm
	 H0YpcQG+wTCVzVdLJHxbrh6opp4Kf5HcNrnzEM14JpdmrbFPYgxsIsogM80q3MZmqNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y56g+wGW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77974606A31D;
	Thu, 10 Dec 2026 07:20:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y56g+wGW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29D901F0092B;
	Thu, 10 Dec 2026 07:20:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796887216;
	bh=O5GxKar454wchpK9gUsRay6KjAXntJ9rqfAeHOC7Eag=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=Y56g+wGWxgMN5eAK3e2VkCo/UJ8MijR+RBx9a7dHrdCTogwSrhbR7x8EfMuWRMUyM
	 IFaH1DGWgrOyYc9pmU5IBj7DTxPxL83WFMQtvgL1w8cYA/fAyBgFifsYrIQdbX6tYg
	 wP+f0Q2OqOCzlfYwPczfZxcBA5J6uSfg3Md1BJj2uwI++KXLXFvXSa1dcMWHe1Ex1O
	 E4OW7/y8aJW0XvrhZxgairUOeV9WnkHRF7wTX5RjzLBZeCPBhi8Mq/WZ1jsLw/3y5C
	 RBMeO2GSjcuJl+3xDol5gdgdf8BI5rM/yrEAPT/qRFr9NVg+T/wVZi2UhtPkDQKAra
	 vTi0UVD/bhblg==
Message-ID: <3397bbe1-264d-468b-9ca5-51fc4fdc4549@kernel.org>
Date: Thu, 10 Dec 2026 15:20:13 +0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: chao@kernel.org, linux-f2fs-devel@lists.sourceforge.net,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 3/3] f2fs: refresh superblock CRC after MAIN_AREA
 alignment fix
To: Cheng Yongkang <teel4res@gmail.com>, Jaegeuk Kim <jaegeuk@kernel.org>
References: <20261026105042.1148554-1-teel4res@gmail.com>
 <20261026105042.1148554-4-teel4res@gmail.com>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <20261026105042.1148554-4-teel4res@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 10/26/26 18:50, Cheng Yongkang wrote:
> sanity_check_area_boundary() fixes the on-disk segment_count through
> __f2fs_commit_super(..., false), which does not refresh the superblock
> checksum.  segment_count is covered by the checksum, so the next mount
> fails with -EFSCORRUPTED after the alignment fix.
> 
> Recompute the CRC over the modified superblock before writing it.  Use the
> raw superblock's feature bit: sanity_check_area_boundary() runs from
> read_raw_super_block(), before sbi->raw_super is assigned.

Thanks, fixed w/ https://lore.kernel.org/linux-f2fs-devel/20261026002350.1451587-2-chao@kernel.org

Thanks,

> 
> Fixes: fd694733d523 ("f2fs: cover large section in sanity check of super")
> Cc: stable@vger.kernel.org
> Assisted-by: LLM
> Signed-off-by: Cheng Yongkang <teel4res@gmail.com>
> ---
>  fs/f2fs/super.c | 7 +++++++
>  1 file changed, 7 insertions(+)
> 
> diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
> index b90831e..7dcf15e 100644
> --- a/fs/f2fs/super.c
> +++ b/fs/f2fs/super.c
> @@ -4023,6 +4023,13 @@ static inline bool sanity_check_area_boundary(struct f2fs_sb_info *sbi,
>  		raw_super->segment_count = cpu_to_le32((main_end_blkaddr -
>  				segment0_blkaddr) >> log_blocks_per_seg);
>  
> +		if (__F2FS_HAS_FEATURE(raw_super, F2FS_FEATURE_SB_CHKSUM)) {
> +			u32 crc;
> +
> +			crc = f2fs_crc32(raw_super, offsetof(struct f2fs_super_block, crc));
> +			raw_super->crc = cpu_to_le32(crc);
> +		}
> +
>  		if (f2fs_readonly(sb) || f2fs_hw_is_readonly(sbi)) {
>  			set_sbi_flag(sbi, SBI_NEED_SB_WRITE);
>  			res = "internally";

