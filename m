Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063486;
	b=OMH0BNZ4xfbA8590Wvrad5G9OffeUS7mtio86gZpo4mks0nRYZ9AOUaJyCbh5s8FOCSX
	 xi1ucOwFtfZAoNLukWrg0ku2nKkvrvaiusuaVZdye0VM8DgzE5lmTz5LRnnA0LQFLiJA7
	 VbV+RrNzH13TR8K0nayvIci9NaaCNitA/jcWX7p134b184ht5bU2E5etT1QSGBhN2LWpe
	 uu2yQlSSEPmrLbLnOAqkk/8r7sQ5qB1VOZvWYF7Jj/2AWsHxoPQrxT8OEySP/dibZsQnf
	 sTaDpt5DX9kK9s5Z8Ec2a3qMuAqAxEZOiJ1IYwgjefSuDSbFBGTMLxPToi8N7eNLSLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063486;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2Mq4C/Rsh0VFfIvc/WKLPgzk2Mf42pX4nTk8cQaccT4=;
	b=291j5UDWQ352VdhqULP2ajF4mf2NqHqtfuQBUzskmOUPS2nVC8ICsIzstxaHcQJLi/n2
	 Nc4iy1w/VZ/MHrl+P48ZfH2YEVRhoaEteHfs1m6KgqFQkSAiNu+69xAPsJHncGsJXXANG
	 obg1uupUr1piT1ZyZWNnTFfFGM0/1PkUNkuh1oPLQtoM+uMFcUWPRmVsKygdtzfPPatrt
	 VH6mR8jTFcJm+nfxvGzJeGmlSf7prOlVV0KSu4Zj0h5uU54dJzU2mTX64dHqfHH2NInQj
	 EiW6C6d8yUCrhDQH1+2kb9qStVYOgCCp7SZZ1mQS0G2LZyAuQHw8zIHrV03rLoi38Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=U4+9n5gw;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AACC60A2617;
	Mon, 30 Nov 2026 18:31:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AACC60A2617
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=U4+9n5gw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063484;
	bh=qUifrTLVfAA2mRvdw5mGOyByldcQk7K7gz0Trf2hqzQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=U4+9n5gw1G1JjN66auBgQ1kvWoBA2lBxekDpkFMOdWqfwFZ7M36F8Lpelp71EQqMe
	 kFLPdDB4jqJzBllojwZ+jzvFB57eXNE29bqG4bQWa6ORjGwN8SDxR8qOZsWd4rxcsU
	 RoJX2n4StHL91VDch19JjMWx1VBGHuf3Zc3GeOjZ21nemiTNlN0uGF/nWK0lWLZbTQ
	 Lnmfg4LibGP0MzRpBt9xKF+ayHbAfSbt7tr6d9H0k+zlWNX6iJV1IOMpzsqy8kFxbp
	 dJv6+fyhR5IyHPymR8v0fxqB9jF9vDiFkQvFdDcSsdyVuL0oMuN+uStI/Eau4OBOML
	 xzEF0aqmd+Tow==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 721AE17E0B36;
	Mon, 30 Nov 2026 19:31:22 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: Tiffany Lin <tiffany.lin@mediatek.com>,
	Andrew-CT Chen <andrew-ct.chen@mediatek.com>,
	Yunfei Dong <yunfei.dong@mediatek.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	Jiale Yao <yaojiale02@163.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH] media: mediatek: vcodec: NUL-terminate debugfs input
Date: Mon, 30 Nov 2026 13:29:52 -0500
Message-ID: <179606297698.348956.2317691960753731649.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261029053024.2526059-1-yaojiale02@163.com>
References: <20261029053024.2526059-1-yaojiale02@163.com>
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


On Thu, 29 Oct 2026 13:30:23 +0800, Jiale Yao wrote:
> mtk_vdec_dbgfs_write() allows userspace to overwrite every byte in the
> persistent debugfs buffer. The read handler later searches that buffer with
> strstr(), which can read past its end when no NUL remains.
> 
> Reserve one byte and terminate the copied input at the updated file
> position before releasing the debugfs lock.
> 
> [...]

Applied, thanks!

[1/1] media: mediatek: vcodec: NUL-terminate debugfs input
      commit: 4e17155a121b7073e38dca501d0b6792bd6b90df

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>
