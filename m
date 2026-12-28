Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462701;
	b=5NJOmHgeJrERrl3QqzHwZlo4ARtb7YH38yyOm1E4y3X8ytACvenGMH9HlHE4j+DLl+Qm
	 umB1QqaUIxM2N9fPz5ojsxvXjOBv252Bb28rUcp/6cTtr5redvxUtNeSEBqHUg14/pjG6
	 WaUCm4dH7zsplwZ2spe9rzBep+AQD1ec0xsbeGJ48jXTBVhwonQw5XkzEUhsO2dxfbjnt
	 Vrp54lkn4L14SuofDicf4GfkBh2fiObOUZXArXsPUtqsR78wQF5KB+fHWYfiaoTMJj8UX
	 c3ngRf2DuGIzbenBYsUf3o2Ve2NdHhmNylnBwsQn91LJkx6r+WW5zguHv1xUWeOaE4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462701;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=t8EOT/7LI++18yIQXXXZ0gYfO16tsiT4DlK0pIWCYNU=;
	b=QvzCsXgIw0nsI30CU4dFL1hISuus2nn+cKnsC1/yxT6qOtbGBawuYjyVoyzes2L2HRk+
	 /mFMdOtq8nNRqyJhcHKEESqchTMDwtNVCwGpbUoZ6ZjIpAaR23g8ijhp+5wMkriceuUSj
	 JcykuOdGRhmr3zpsJzPMmymiU/oDzf7xeb/6ViZcgw6y79NS3XNcsEpraME7S/KdorhuN
	 KHPuwrL+gwvmW07yXHwy6mm9IMcGc+kksn2y+WSoIlE7jDzR0UW/fTWygqwOtkHCgrAvl
	 iApqIBnRBK5NG1hauA4M4W7UlO4iDI74TGD+S0jhALBcOyDwsUrV822bnjij9w2LWWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JtfgYlGj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99FAD606A68F;
	Mon, 28 Dec 2026 12:58:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JtfgYlGj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73EDB1F000D9;
	Mon, 28 Dec 2026 12:58:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798462701;
	bh=t8EOT/7LI++18yIQXXXZ0gYfO16tsiT4DlK0pIWCYNU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JtfgYlGjZz1cY00iDTatxSi/dhhsF+8lg1pa2AtP6dO6anKYBMmtW96IQCT6aKYnt
	 fodwlh939IJwlm21YH+jaymMSWqhsG9XITphdhODYAlxPEhDWTZ7q9G6D8dr/40sEF
	 7HGVQX7GXW/trpb0ZdXLWowI7K1rbF62KNNaSWqM=
Date: Mon, 28 Dec 2026 13:58:54 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: River Zhou <riverzhou2000@163.com>
Cc: vkoul@kernel.org, yung-chuan.liao@linux.intel.com,
	pierre-louis.bossart@linux.dev, srini@kernel.org,
	david.rhodes@cirrus.com, rf@opensource.cirrus.com,
	lgirdwood@gmail.com, broonie@kernel.org, perex@perex.cz,
	tiwai@suse.com, i@seaslug.moe, j@metarealtyinc.ca,
	arpith99@gmail.com, hverkuil+cisco@kernel.org,
	sakari.ailus@linux.intel.com, linux-arm-msm@vger.kernel.org,
	alsa-devel@alsa-project.org, linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 0/4] ASoC: qcom and codec fixes for SM8250/Y700
Message-ID: <2026122843-sandbox-preaching-c14b@gregkh>
References: <river-03-audio-cover-20261228@163.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <river-03-audio-cover-20261228@163.com>

On Mon, Dec 28, 2026 at 08:49:11PM +0800, River Zhou wrote:
> This is a corrected series containing only patches authored by River Zhou.
> The earlier mixed-author series was withdrawn.
> 
> ASoC: qcom and codec fixes for SM8250/Y700
> 
> Testing was done on Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC)
> with Linux 7.3.11 and the corresponding board support.
> ---
> 

You obviously did not even run checkpatch.pl on this series :(
