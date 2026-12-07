Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643843;
	b=sv8iJlcmg1T6mpy6G1+JO88J907XHfcyS7dnPisme9BjACwJC1EvbvZA3L28b1G4koF6
	 j0Y+eM56aqrgTPeez7mPHni6CaW1Pj82x9mmzrUrnU1ZjC60K+1DYeUi+3Sh6KBGGcu4V
	 QHu1A+Wj6i1xHkzQD41GkClOmeUBDl45CbDFVd1ussm+UnqbD04aEdE4s0TJiZPl12uxz
	 ZeLrIP++8WFHukdoMSg6w4RIw7P4xISzsT++lzGpH/d8ZECoUc05Ktm25ZSXzCWbQ/AJn
	 hTGkTNHc/kU156nqmV60dPpUlP5uHP8U1fZdlrmgDObXkIqF+ukSJeV5+ECNYJ2Gvpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643843;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=YvTX13EVLZky+ByC1BHdf4ePiUEtypGb7Its/Kn6FoY=;
	b=BPemDTOuqERKGtg1u9UYpo5xIkNKoPTUvvOlmsv6OM6fbQtZre8Tn3FbUrbj7nfTNeFg
	 Tw6cmZStYNjBXGXhFngRxcMNslWp2PCwqNhyqYZeXD9LsRf88++IVI+hs2xEosbGcdlJK
	 s8v1rxFwAqKDaVRT3ridF20XNbPvxaDlNwzlV2NRM2t9wwxD9TMsTSSizq768fB03EDNc
	 VWppBaiTEEo0oiuKPB/rslzfhmNEC0zrChJQRW6No0/jgGFDFK1vqQPD4EFPnGppxbURM
	 fDasBBmPdNFw4E4GmvSEp/jvUrWA9MHsc1DCivUxLkY5aN2V5nHXRRqNxEtRBdUpLsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R8sS0XZL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E13A6606A326;
	Mon,  7 Dec 2026 11:44:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R8sS0XZL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BA3D1F0093B;
	Mon,  7 Dec 2026 11:43:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796643842;
	bh=YvTX13EVLZky+ByC1BHdf4ePiUEtypGb7Its/Kn6FoY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=R8sS0XZLfFwZp7zvgb7Bq4Ikj3sFqHbSE5LJpJw8P+B4ApGEvxktIx/7LYkD3OoUy
	 L0eLaob7WYspept7x1P7Tr4ny8E/Z/b5YLw1gkE2yjSUSLeRxX+910VveNmEoI+CVw
	 tQJnbmApukSiRJKzGoeC3hJwxaKQEc1tas010cFEiwGekTVZBF9ycZRmCBTJDwW0e1
	 ESJGwsawi6I/Z/k+KPIm1rpDE9yvX45mH4urqxaqK0zmvf9w9WRyjUZEt3p20uYkUz
	 ySI5vVa7uhmH2SCyC9W/iWQMCncrtHeeMXgaHAibjgVzHXIXoaG4ta+0Ibzmp81UYB
	 t/lnKtBANDO9w==
Date: Mon, 7 Dec 2026 17:13:55 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Len Brown <len.brown@intel.com>
Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>, 
	Loic Poulain <loic.poulain@oss.qualcomm.com>, mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>, stable@vger.kernel.org
Subject: Re: [PATCH 0/2] bus: mhi: host: Do not abort system suspend when the
 MHI device is busy
Message-ID: <axabxb6U3oRYmn_t@debian>
References: <20261202-mhi-suspend-fix-v1-0-451bdce5733c@oss.qualcomm.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261202-mhi-suspend-fix-v1-0-451bdce5733c@oss.qualcomm.com>

On Wed, Dec 02, 2026 at 09:43:55AM +0100, Manivannan Sadhasivam via B4 Relay wrote:
> Hi,
> 
> This series fixes the system suspend issue reported on both Qcom Glymur based
> laptops and Lenovo Thinkpad T16. The MHI driver was preventing the system
> suspend by erroring out the suspend callback if the device was busy. But now,
> the series tries to drain the in flight uplink transfers and proceeds with the
> system suspend upon timeout. During resume, the resume callback will recover
> the device if needed.
> 
> This series supersedes the series from Len Brown [1], which just ignored the
> error returned by the suspend callback. That lets system suspend proceed, but
> the failed suspend has already cleared MHI_PCI_DEV_SUSPENDED, so the resume
> callback bails out early and never recovers a device that lost power while
> suspended.
> 
> [1] https://lore.kernel.org/mhi/20261113151940.2922539-1-lenb@kernel.org
> 
> Testing
> =======
> 
> I've tested this series on Glymur CRD. But testing needs to be done on Lenovo
> Thinkpad T16. I hope Len can test it on his machine.
> 

Hi Len,

Did you get a chance to test this series on your machine?

- Mani

-- 
மணிவண்ணன் சதாசிவம்
