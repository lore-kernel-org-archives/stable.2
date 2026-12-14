Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.97.204.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282071;
	b=OUfFMWL2HXnLLcKiq+TBC7iQYMmlY0ygh+UXoPFokitLmjyrsIoCe4O+B700osqraqAj
	 IWAHi5KEivD0WEA36CyJSrL4/mHYz6+Qvetqv9uVLfmSA0MapubWSBBhNIuba9+sES89s
	 Q6EYcC11+e1O9UL1ZHJrOPAP3AwDOy2su6DxKO6Ff7elSCSsYsjSILA3WR6LK7FPIvnOy
	 kQN+QUZP9PwTYZfW5cBxxHSp4cGpMhibGxIcYyRW+maBPrsPj0Esy+q+nWWbmc9/so3Us
	 7+BtzMCb/01D+m82cXpMSBs7HwlUfa7AKSFyji++ToWp0Z8pxVOhVKmdxc8u2bnrJSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282071;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:From:To:Cc:Subject:
	 Content-Type:Content-Transfer-Encoding:X-FN-MUUID:X-Scan-TS;
	bh=bI+k2DgLuqGn8wsBBt7jpVrCLAv0dahwJpkFYYiJZ2M=;
	b=C7iRVUaGNhlWg4kkxv+3ObS3cLuwsWgKnzQCawg0bmBzfVixO6jetneM2ZAnh2yCtBPs
	 g5JM8Rzr3Ukwmy+HGHW9OZXeHcYHxp1RLD4WAhvvjEfpGE0aXlFplPsZlq1/7fIf+SUlC
	 jsW/NmyzASfRC2IBP2QK8hBAh0ZkKLgHWO+TqqHqpz34nNNzNzUEtZ0D596neXAKMiD1k
	 bT0/jv1TH97KTx6CnFQhsfEWAw9VIwmCZc5RGDST2UqJ00FK/0hizJTLGHxr24ckT3Sut
	 kfLc3XsL/KK9qIMmama+72taiF/I+gO2h1+z0XNFCY2S7lu/cWquPU89IBNBsJXkaMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=freenet.de;
	spf=pass smtp.mailfrom=freenet.de;
	dkim=pass header.d=freenet.de header.i=@freenet.de header.a=rsa-sha256 header.s=mjaymdexmjqk header.b=pZmGyI7f;
	arc=none smtp.remote-ip=194.97.204.12
Received: from mout.freenet.de (mout.freenet.de [194.97.204.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D1C606A327
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 21:01:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2D1C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=freenet.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=freenet.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=freenet.de header.i=@freenet.de header.a=rsa-sha256 header.s=mjaymdexmjqk header.b=pZmGyI7f
Received: from [2001:748:400:1319::4] (helo=sub4.mail.fnrz.de)
	by mout5.mail.fnrz.de with esmtpa (ID viktor.jaegerskuepper@freenet.de) (port 25) (Exim 4.98.2 #2)
	id 1xdDAM-00000002KqL-09NU;
	Mon, 14 Dec 2026 22:01:02 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=freenet.de;
	s=mjaymdexmjqk; h=Content-Transfer-Encoding:Content-Type:Subject:Cc:To:From:
	MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References; bh=bI+k2DgLuqGn8wsBBt7jpVrCLAv0dahwJpkFYYiJZ2M=; b=pZ
	mGyI7f3x99wv3CugGmfslQiqIY+Bq2IXkH+gehzHNflqil8tYr0mIVDqYfXIUCCWFfgxzk24/IyoB
	NhJXwvSs6d8gkrkd2lmtkcjSNrEKBrGrHMhEbrPekGwN7exRvz8BdyIPPWNoSO6lYbcaVwhTTLzQi
	TaxUBZfxUR8Elz0F0H7SzzJvjXeV0QnKRZo/X8Dk0ZT8qc39Q/GK3K+7FKZBiIb6wjM/zcLgHZRRY
	IRHOZ2l/8jtfi7frgi8l3v2WkEtvuMLVSZT2NMcU5NelfYx0kHIY6RpgfiT7/x9n3lC9hd4/+DJCM
	S+PQMz6I+xwhTMO66+4ByepkRZIWSyHA==;
Authentication-Results: freenet.de;
	iprev=fail smtp.remote-ip=2a02:8071:6b15:3140:a9f5:d7bf:8f8b:83e8;
	auth=pass (PLAIN) smtp.auth=viktor.jaegerskuepper@freenet.de
Received: from [2a02:8071:6b15:3140:a9f5:d7bf:8f8b:83e8] (port=40292 helo=[127.0.0.1])
	by sub4.mail.fnrz.de with esmtpsa (ID viktor.jaegerskuepper@freenet.de) (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (port 465) (Exim 4.98.2 #2)
	id 1xdDAL-00000009H81-3a6s;
	Mon, 14 Dec 2026 22:01:01 +0100
Message-ID: <1ab91277-e7cd-4493-b533-92bbce76e0a4@freenet.de>
Date: Mon, 14 Dec 2026 22:00:55 +0100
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
Content-Language: en-US
From: =?UTF-8?B?VmlrdG9yIErDpGdlcnNrw7xwcGVy?=
 <viktor_jaegerskuepper@freenet.de>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Sasha Levin <sashal@kernel.org>
Cc: stable@vger.kernel.org, Dan Wheeler <daniel.wheeler@amd.com>,
 Wayne Lin <Wayne.Lin@amd.com>,
 Nicholas Kazlauskas <nicholas.kazlauskas@amd.com>,
 Harry Wentland <harry.wentland@amd.com>, James Lin <pinglei.lin@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>, amd-gfx@lists.freedesktop.org,
 viktor_jaegerskuepper@freenet.de
Subject: Backport request for two AMD display commits
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-FN-MUUID: 179728206144A37DB47402O
X-Scan-TS: Mon, 14 Dec 2026 22:01:01 +0100

Hi Greg and Sasha,

please backport the following two commits from mainline to the 7.3 stable kernel:

7e3c6322940e drm/amd/display: Add RGBA8888 surface pixel format support
3024a6cb596a drm/amd/display: Fix DCE crossbar for RGBA8888 surface format

Both have "Cc: stable@vger.kernel.org". They fix an issue which can lead to
freezes of the KDE GUI under certain conditions and which affects all
generations supported by the amdgpu driver, see [1].

Thanks,
Viktor

[1] https://gitlab.freedesktop.org/drm/amd/-/issues/5339
