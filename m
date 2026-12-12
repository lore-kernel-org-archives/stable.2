Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797046684;
	b=bMk1+hvn0v5YoNwPxdPdnRuxyu+F3tBY0UgOwyEOd2E6MrHNa0WrL4toJy7MQTsLoDDw
	 FZpySMyMEIo1d695p08SRCGYCsErsLUEY/Kjt4b3T7OAMyaW2I3DCl2m1nt0NZeFSJoQW
	 JmNiR2GbfHFXtlDbvgDgxzQlIKGLMUbP1FZy7vTmna5v57/bM8xtJx48/+vhlOQljjWaX
	 RXLhjKBsund6CBsP3pqij9PRK2q8inCvXtncw5s5yCwiX3DIDRI71NXnGw3RForfj25gi
	 2jjITCYsSQ33mxjkPZniMmptaBhckm9ObjTffpep07NUlGnEOJT0kll8Q+cc32/hjHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797046684;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=Vc9M0K2cq+ws3eRvHKRNtphxibRIXZ+jOS23TsdkQ/w=;
	b=i4XgAGU3nWUgORpINdYbeIuash5ruvXVCawKd2EPCc4fesEzjDai76MrJbWN/IJF5AaU
	 FzNBZ/3c7S4YOeAW/62EeZOBLMUTzXEZpmgOuoSZB1wBPK2kBIjCd2NtNK5RlydRcJWGi
	 7n9E7ZSu3RF7qn7HCogonErJ6yYokGdSxYZEIhoORcyQyOS3xZgAikc5zpOQpTXGOqKJi
	 4t4Bq50dCiJ06FbNPqPBRr6G8Bas2WAIcHfCOhKy52VTz8s0MsB1LBCeeyhCn91ycyo55
	 Nld5PZ/zzF0wB9ktsw+abaOBON+0xprxylbHoGWTvOtAWWXqri7+FxgbZ0NQZUvQOsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XsqDx0ru;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2667606A325;
	Sat, 12 Dec 2026 03:38:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XsqDx0ru
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FA911F00936;
	Sat, 12 Dec 2026 03:37:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797046683;
	bh=Vc9M0K2cq+ws3eRvHKRNtphxibRIXZ+jOS23TsdkQ/w=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=XsqDx0ruJdaFL37DkggfmzTyPiYAxWhdcGiHGCx5I+q6D+TLwLQfjHfJDNAMk+3yh
	 +OgecsRA8OMqjQqDjszPAwhe7cHN0qs4T7llLFcidi1ahoPedFKZ67Rus2Q5u0EQtQ
	 H3lGWwLKrTYo2kcfKUA9xe8NHVkQGyFoKevdtJQlW/KmF4BUCQEP+aKcQAC0FCmIZE
	 HzeqCM9IC90kwVfR8gZSVWMrauTBtXiIeNelzt7Y/sJFLKLNBcHqsPyNsbfFWzPRLD
	 p2+S6QF0QmTjHjFenyjIWv4VREysyUVVyxLZopRcsdv1AovlvBAB96IGE3rBg4++Qg
	 ZBUZvmPavvZfQ==
From: Manivannan Sadhasivam <mani@kernel.org>
To: Jeff Hugo <jeff.hugo@oss.qualcomm.com>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>, 
 Len Brown <len.brown@intel.com>, stable@vger.kernel.org
In-Reply-To: <20261202-mhi-suspend-fix-v1-0-451bdce5733c@oss.qualcomm.com>
References: <20261202-mhi-suspend-fix-v1-0-451bdce5733c@oss.qualcomm.com>
Subject: Re: [PATCH 0/2] bus: mhi: host: Do not abort system suspend when
 the MHI device is busy
Message-Id: <179704667765.9401.4897460259126969462.b4-ty@b4>
Date: Sat, 12 Dec 2026 09:07:57 +0530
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.16.0


On Wed, 02 Dec 2026 09:43:55 +0100, Manivannan Sadhasivam wrote:
> This series fixes the system suspend issue reported on both Qcom Glymur based
> laptops and Lenovo Thinkpad T16. The MHI driver was preventing the system
> suspend by erroring out the suspend callback if the device was busy. But now,
> the series tries to drain the in flight uplink transfers and proceeds with the
> system suspend upon timeout. During resume, the resume callback will recover
> the device if needed.
> 
> [...]

Applied, thanks!

[1/2] bus: mhi: host: Add mhi_pm_suspend_force() API
      commit: 41cff416e25165756ea51d1949153338a3aeaa13
[2/2] bus: mhi: host: pci_generic: Use mhi_pm_suspend_force() for system suspend
      commit: 2e0e254f096341899320821cfac61cb0a2f1e0ea

Best regards,
-- 
மணிவண்ணன் சதாசிவம்


