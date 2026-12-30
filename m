Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635294;
	b=PnHH20n7Hg4777VQ+mDC6+X13ipwK05sIsE88N70i7TeABirSk16+2o00y8iBS87o/Ff
	 iQMe7Qi6G3O/vTTVLdGZ4/GvqwXs7N9nqbpKjfP6rF2TH7/J+cZpuxrtugGMR5WjKYR13
	 yzdu8U91+rd0u2kDeEKMms2tSmUpojc/ubbjYe7VprGts8DmXHIoQc1ts83vcxPvk9qP/
	 2fduvctXRKdDSoRaLhnpqsbxVVI5+4hHrEU8PqG/cxyphTyQZTFq3oSzI86NzWJjJrsCS
	 rnIFEHnmOeTh0mya6x2EV0h50FNto5HkdMDZZQS8wUyYF3iOZfHzwstY5COwGElD/3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635294;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=g+5xP4p02XY+lam2HYT8/pDacDN5DTvdGBKc7fK+PAQ=;
	b=gR7oBJAs1QLmd3LiD5vqaRd6iC8UTvzi5jaJmHNt+fCasCIPX7fKggxkfPsFlwwahmgu
	 8M1XsT1z8HRHl1D6DNn7o6d9d3lARqB/UBGa2u/DX+4A3NpL/PInD3VoVThDpF2gpjPQE
	 D9W09mgbxxLa/A65cBhC2H/I8zowWXQh1DreKaLtiJm3ThGP+Fj1YhPI9QtoFyArfz6dO
	 Kxvi7xdV7DCVkNfW22iiAzqIm8HWeKPIMP4Tl4hB0nJUZ1ssWrDFrAFdNgt/vnYnDkol2
	 4e8IgcRmGLWRsYXGYBLBXCn8obwv29DExopJJtLBCFQE0CKajTsb6Il8q0gW2n6XtoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ma9TxIvw;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F5CF606A31F;
	Wed, 30 Dec 2026 12:54:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F5CF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ma9TxIvw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=g+5xP4p02XY+lam2HYT8/pDacDN5DTvdGBKc7fK+PAQ=;
	b=Ma9TxIvwnBGgdEyfORrGEr57uLRFSX9CmukEyAPjTu/HWNoGtx2ewpa1w4AMgF
	WhteHdb8SCfJZXDeg+rWchhNZ+DwqGhyYRD5RXYlFXyiG+BkDfu2j+KdQyKwL5WC
	HZtZ8N/0VfDm3+gG9RFoS55tRbCVomAXOYzoJjKsW21fE=
Received: from NUCI9.lan (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wDnx8pv_jRrw+VJSQ--.3472S2;
	Wed, 30 Dec 2026 20:52:00 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: Mark Brown <broonie@kernel.org>
Cc: vkoul@kernel.org, yung-chuan.liao@linux.intel.com,
 pierre-louis.bossart@linux.dev, srini@kernel.org, david.rhodes@cirrus.com,
 rf@opensource.cirrus.com, lgirdwood@gmail.com, perex@perex.cz, tiwai@suse.com,
 i@seaslug.moe, gregkh@linuxfoundation.org, arpith99@gmail.com,
 hverkuil+cisco@kernel.org, sakari.ailus@linux.intel.com,
 linux-arm-msm@vger.kernel.org, alsa-devel@alsa-project.org,
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH v4 0/1] ASoC: qcom: q6asm: allow 96 kHz capture
Date: Wed, 30 Dec 2026 20:51:58 +0800
Message-ID: <179863511893.16016.3179035868889332795@163.com>
In-Reply-To: <62384610-ecb4-4dc8-b624-ba68e8506a70@sirena.org.uk>
References: <179861959953.8848.1038507440272515679@163.com>
 <62384610-ecb4-4dc8-b624-ba68e8506a70@sirena.org.uk>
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
X-CM-TRANSID:_____wDnx8pv_jRrw+VJSQ--.3472S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxU5iSdDUUUU
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6xDDx2s0-nB+OgAA3q

Hi Mark,

Thank you for the feedback. I agree, and I will stop sending cover letters
for single-patch series. For future single patches, the changelog will go
in the commit message and any administrative notes will go after the
`---` separator, so the information stays with the patch and mail volume
is reduced.

For context, the q6asm 96 kHz capture submission has since been withdrawn
(v7) because it overlapped with Jiekai He's published WIP work; I will
coordinate with him before any resubmission. I will follow your guidance
on future submissions.

Thanks,
River Zhou

