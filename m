Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908950;
	b=fBFFt5gVOV84qo+ekAHwdjR8jHHqBSVce5gzAkO/xP6LLY0RZXvoiXsuGCudbHJxGxV8
	 po3z1P8vhJr5j/QunZjbov3bbXAy+mRyKVNZNZiqW/OtNFv5Dxfbh2fbFw1AOneUsLW3o
	 haXwtWvaYy72g2eceq8U3267kk/NavVzBYcTa5/BnaR+P7A697+/dR2iKZuDWLrPoJvJc
	 6z/1AOb82sJ7SqScvp3t8wWIt4ypB/GK3b1qF5agmZVwYyam3tlLubA8vcbxfDMVVdjKN
	 YalKvi3yFYvh7B2lL5xCzsPSahxaLvE5KgrvjYAPogol7+m3aw+n32KwA4G8w991/yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908950;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Message-ID:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=hVNdP8gleEmFKJJ3ZPG1/F9h6SJohrK8QolPQSkQ+X4=;
	b=D4y8JuANm18W6hqElmCv+vTLfDIKY9HI0O+aQF0kj7HkSkLyornNjPQ4OIZ7Iio5071f
	 oOb5GqwbbDQUjARudatfGfx9tderhyOfLWciUo2YPdk1bMcIs2tgKatWskIAWJveXVslA
	 oNlEqppH/2W+LA5bbbub/AtPd9rA5H+NoK6KCRC5yjSOt4G57mJWf7/fJX+iszt5IZY7O
	 kBuCjmbTrI3Q4rEbtt0h8GcSmGP4uozSslzemm+4tFtz/yZBRmAs2BZ3nRwo8Yk58q6Fv
	 u4zD5KJCm0n4uAuFeH80a3vKeBVIQQdrl5xmpmD451KUmqXYURsOJHlV0Sb7CsxCasg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kIbFq8KX;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3000606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 03:09:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3000606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kIbFq8KX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Date:From:To:Message-ID:Subject:MIME-Version:
	Content-Type; bh=hVNdP8gleEmFKJJ3ZPG1/F9h6SJohrK8QolPQSkQ+X4=;
	b=kIbFq8KXSQ5w/1gJ9evq731cn1Oel171VkLjn8XWuJl6whAFSQMr0I8GsFUKOD
	Q5dBCGJ3m3WJC9ObdTJQIIgXnP6omVXYq9XfzhTu3boeNKw1x3nX8CIpndsmO9Xw
	YYqcwn7TkMETDCZ3qy7J8Fl+XoQ2+nSexcvC0jjKtdIaY=
Received: from 210ac5881087 (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgA35x3Q6SlrQizRMQ--.5986S2;
	Tue, 22 Dec 2026 11:09:04 +0800 (CST)
Date: Tue, 22 Dec 2026 11:09:04 +0800 (CST)
From: lmyBizExplore02@163.com
To: stable@vger.kernel.org
Message-ID: <694998353.19674.1797908944354@210ac5881087>
Subject: The Smuggler project has deep technical practices in the Go and C++
 ecosystems.
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:PSgvCgA35x3Q6SlrQizRMQ--.5986S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Jr4xZr17Ar17Kw43KFW8Crg_yoWkXFbE9F
	W8Krnrtw4xXFW2qa4jkF4agFs8W392ga1xJ34Fqw4fK3W7Jws7AFWqvr93Zw1xCFWxJwnx
	GrnIyw1SvFyfCjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUUomh3UUUUU==
X-CM-SenderInfo: xop1uxh2h01zhruhiji6rwjhhfrp/xtbC8BDTYGsp6dDYTAAA38

Hello Smuggler. I noticed that the Smuggler project you maintain on GitHub has a very deep implementation in the Go and C++ ecosystem. Especially the practice in the intersection of image processing and information security is impressive.

 Our team focuses on providing open source developers with an independently run promotion system that can automatically search the entire network for users with potential needs for this type of technology, analyze their usage scenarios, accurately establish connections and introduce your project. Many developers with solid skills like you often face a common problem - the project is well done, but it is difficult for more people to know and use it. This shortcoming in communication is actually a key step that affects the influence and future commercialization of open source.

 BizBot is free and can be used directly after installation. You can directly search xnx3/bizbot in github to see it. If you are interested in learning how to make your open source projects discovered and used by more people, I can demonstrate how BizBot is deployed and operated.

