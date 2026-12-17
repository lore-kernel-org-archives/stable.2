Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538143;
	b=vOUNIZ2AD9xWZfBaUMLgAepygmNwoNDcV/YTIKCxoJRomrb990e31b6lgyfM3INs/YrQ
	 uQfsKzOqzGNZUtuN3XnNxPp4axMgIVpWO1ggJrCjb+mHpKUiHB6qTVsqtfapQyeRu0QiQ
	 uiGOcxO7btPVRrp2HMq7SrXZGVgdONltc2eiv4DYsiH6aXvElzbPrvFYEilaL/868Lpeo
	 qT887JUpK0H8L7txkCg42UCLM3BiL35q8pz9v+06yY+D7loHfwcvuROeqy88T+9kDJiDu
	 GrVW14jRLwN6hip8VLha/bRLcyJFhCdctA2M/PDcJ57u2laePtnM/fEMqoZjQ/jdx5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538143;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=X4PGvU5sfvR/xZk9FVYNn516UhCAvHSEJgwaoSf2BUU=;
	b=CbbA+ca7VGK3nYeR+hnrCJzIVjjbRb1fvqpfInoGO04pY8RIZpgm/Uh3lZ985/ZtAsRQ
	 qjNPyt4dPPPOm3LDSyoYsiDMV1l2R0a8M+2ZjJjB5IXXvaqU6nU8j7HPUFybpLDJuJLyl
	 R3nUIhHA/VJuDBj12OvNsLs9S3vR3EEalVonC6FKbGDr4zchUHN5wV2o+ZM7vvwTBHdhJ
	 1b8F0iHSnJFqQdhfQHdFdtsVo8S7zwfMjW65TMuZ1U61xYkH2vlfdfOEwYhkQin13vcHl
	 BIYGh3GSAvUMbDe/7Vh3wYUnaiTop8U8+K70ADGzScVwBXLFpOW/YtkJKAb+gVanfiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bnvG+hgz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71CE8606A31D;
	Thu, 17 Dec 2026 20:09:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bnvG+hgz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AABDC1F000D9;
	Thu, 17 Dec 2026 20:09:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797538143;
	bh=X4PGvU5sfvR/xZk9FVYNn516UhCAvHSEJgwaoSf2BUU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bnvG+hgzUOo6g+nR8Zhfrj9T8rZ/8xwsprsvt+denoPI0rhYGsTDbpCCym0vaJlm9
	 YESYDY2+GDoQRlOUxnfVKczgQUw97TjIQZbOtFF9/UvtZNtTI+5GcDAvKOirD7WDxg
	 upws+xZRYo9JoSq7m89xr5A5YrskIbdiHvIZQ33M=
Date: Thu, 17 Dec 2026 21:05:46 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: VaibhaavRam.TL@microchip.com
Cc: 23159100078@stu.xidian.edu.cn, Kumaravel.Thiagarajan@microchip.com,
	Thangaraj.S@microchip.com, arnd@arndb.de,
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org, byu@xidian.edu.cn, wencheng@xidian.edu.cn,
	26031212453@stu.xidian.edu.cn
Subject: Re: [PATCH] misc: microchip: pci1xxxx: use a raw spinlock for GPIO
 IRQs
Message-ID: <2026121729-quilt-outright-d628@gregkh>
References: <20261119023624.689-1-23159100078@stu.xidian.edu.cn>
 <CH3PR11MB84666B70DF15EBB1C5345FA6975F2@CH3PR11MB8466.namprd11.prod.outlook.com>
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
In-Reply-To: <CH3PR11MB84666B70DF15EBB1C5345FA6975F2@CH3PR11MB8466.namprd11.prod.outlook.com>

On Tue, Dec 15, 2026 at 08:45:16AM +0000, VaibhaavRam.TL@microchip.com wrote:
> Hi Shuo,
> Thanks for the patch, and apologies for the delayed review.
> The patch looks good to me.

Can you provide an acked-by or reviewed-by please?

thanks,

greg k-h
