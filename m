Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796887089;
	b=OkgUd/ePdDRn8R1OCkzFuVEp5aZYz14kn2977gdTEKGCXIo/jtTbE3kjoa34plho4ksM
	 amrqOmPG0KQ9JNWabrXIhtVH3g6Z6YKf0xLXLjCD0kO2/eQwBJu3P/RWTGlUma8nh3mBc
	 YAKLq86XZhB+m3Jp397WpIRndN4o9HabsBdKE6fbRzWGNuzVnTMhSK/TApmGm/2Vl1jeC
	 0lBm4/jlzwyLMtSiGGEUBFh12S6o2CliHySICFLK0e6eBNWxsYEyZseO4osnm9H1YoxHm
	 KYwEhnSU5XCtrEGJOh2uwFDH8GjbYRNdEn1KyRvFmR0orvjN4f84I/VFY+Dp4mWc+2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887089;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=OutQ8zhmgwCor2i/X/1xFDE7GIzaUfUq5rtq7erzx+c=;
	b=ebsuCBqmf91sg9Bh4VQBNh0pWI++RjscY+fkMQo/OhaZ5v8X2+VetLQmKJWkjucF4Weq
	 15frMQC+M+Z9o82ufQYs0wOFB6/nQqEHE+ZPsv8bFXNWT9BvGz3WX8e6ZJwScb66WZkql
	 aurPoFfr1PpgNlqozXYXpS6sbCvbP/IbT69kPlBGHnauEOEAp7mj51WVjwIy/VE0ABxgN
	 ER55Vu6tbSQC4WQxWYYNJLSh6WfdRLWqEVsuyNxh2F20uDWrYKXKbqb3Etsl+WX3qTvsZ
	 wBjIKBqsOa/308Qbb6gQviSLdFlFft7k/8WJqPq62iEkGf4vGfhaUCC+knY7Rnxyaag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lq9YkdTx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D233606A31D;
	Thu, 10 Dec 2026 07:18:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lq9YkdTx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B40001F00936;
	Thu, 10 Dec 2026 07:18:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796887088;
	bh=OutQ8zhmgwCor2i/X/1xFDE7GIzaUfUq5rtq7erzx+c=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=Lq9YkdTxQB5SxkYNtpDXXN0n2dT6W/vHcc+iX7RUhRlC5GJnMS2YYrir4njeswwgP
	 +pIaHmEhyixleoVO1n48ioaTAPdRLG0erztd0RS1Hy3vo0hJCtW3rgDv+YjZTUcwEI
	 uEH2ejiqb3zJHG3Yn+LKYgbx/L+YbHtfXZWsCL+41DGA7bNquPI2oW0b7M0tpHvnfT
	 q4RnGpTaINjRsDaWt1Dg8KPaXNNJpNPcwLELWFAAxEEGzeevLaNpCKGBuqp3xEZ53x
	 IhfMt327DfV/RDVUqIVihvt4X+IJBX+rpL20ANx9pIu4MtAScmn3D2ghd26HGQR/nI
	 b7BaPuJy2C+9A==
Message-ID: <53051f5a-7d6e-4c90-9299-01ed272a0672@kernel.org>
Date: Thu, 10 Dec 2026 15:18:06 +0800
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
Subject: Re: [PATCH v3 2/3] f2fs: reject MAIN_AREA boundary underflow
To: Cheng Yongkang <teel4res@gmail.com>, Jaegeuk Kim <jaegeuk@kernel.org>
References: <20261026105042.1148554-1-teel4res@gmail.com>
 <20261026105042.1148554-3-teel4res@gmail.com>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <20261026105042.1148554-3-teel4res@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 10/26/26 18:50, Cheng Yongkang wrote:
> sanity_check_area_boundary() computes
> 
> 	main_end_blkaddr - segment0_blkaddr
> 
> as u64 when main_end_blkaddr < seg_end_blkaddr.  A crafted superblock
> can make main_end_blkaddr smaller than segment0_blkaddr, so the
> subtraction underflows and cpu_to_le32() truncates the result; the
> function persists a wrapped segment_count (0xfffffffd in the
> crafted image) and the next mount rejects the filesystem.  The
> same path can also leave the error workqueue dereferencing freed
> superblock state:
> 
>   BUG: KASAN: slab-use-after-free in f2fs_commit_super
> 
> Reject the underflowing geometry before the subtraction.
> 
> Fixes: fd694733d523 ("f2fs: cover large section in sanity check of super")
> Cc: stable@vger.kernel.org
> Assisted-by: LLM
> Signed-off-by: Cheng Yongkang <teel4res@gmail.com>

Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,
