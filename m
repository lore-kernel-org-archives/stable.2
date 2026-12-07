Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666803;
	b=QMOv2QuXkllUB8bCPwqJAoTds9FqbegLk1hZrxhzFe9JOCFyO3fH/1ZyViJL4S9lYVHq
	 80BMX98bPzhXlMQwb+66CdiSSOwsZENY7J/8WvOko+oifg6qWhJWNVQna1BL64kVU8IOC
	 4uvgeXoQSPp/FybBu7WCYu2lvXTkUVfnHRe34oFuc6k55+ppeoIfjDJomEGG0CktXkyNd
	 EeBLyJNPHj0u2hJtwdZiEdmdTM1/69q6qVNB0vKXZPNJaXICIYo+nIpXGgsyjJ8ueJitw
	 QtcI2MoK2d+33luUrvNtOUwBhffpwtO8RkpdH7Py0YvNpRz4cjXLtuxUU+5EC1EQJ7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666803;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=BuQdIgam8/yXvjOo870/WZbAUJpebes/VfQft/8jt28=;
	b=dv7pWWxGX2yGSfObW9KYJBsPxIfbXhGHRkykev+yvF1YhYAGKNqt2OlhE7LJU3drpUTV
	 SXRxtDeXK9KYaJtyNIXTw4KCqZIvWpG3A1cDEwkAS0qCpsgIi8nh1Uad7BmwgGERikYzl
	 5PtE9EBwWbweR+5K9t6rEvov/WYAxssut9sIG2I4GnV0lN3PhIOt7hhl4JWf4jNT6+kpJ
	 UcQIbN2j2gBc7qPi8wYvsFq83Muvm8RnVCd2sAgNOApZETzOlzL8ktzORpk9QsHnc0cNf
	 CSZz/CNWjSwp9IFDx79G05qugace3JAGG6HD1SO8U98m86IlTRWLyPYOU11nCPB/8aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="eq/p1WSI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30357606A336;
	Mon,  7 Dec 2026 18:06:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eq/p1WSI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C94461F00A06;
	Mon,  7 Dec 2026 18:06:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796666802;
	bh=BuQdIgam8/yXvjOo870/WZbAUJpebes/VfQft/8jt28=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=eq/p1WSIZQwLyUenFqoyMO9QKC0xaoJwyv+4TMwDm58bVAo5EY5O4kdqleiC0HHTk
	 BMM8fSG4BukRg81f874jbIvOw5lrwTh7G3pX0zQT9ZS/2n7IdLsWYZO6krG9OtIpmU
	 OLV5BUIjte73F3ay3HFJaHDZvnNYmJy3v8irpR7XFdkBXsyamrmvWeZE5obheAZoFs
	 KuZ+v8wV2o+VzpE/Sj5idgTeq7NRSwAJz84BFCRxbhi17fvsADDRbotywcAP3FXqtb
	 CCHzctuG/dE9nCTV4G5Xf4NhOhV1k9ZF5zGMbnkPWySMpwjR3WsspAijzBeGmbVqOE
	 Ubmeti8rnUdEw==
From: Brian Masney <masneyb@kernel.org>
To: Prashant Gaikwad <pgaikwad@nvidia.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, 
 Praneeth Balasubramanian <praneethb2002@gmail.com>
Cc: stable@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261205064043.2526214-1-praneethb2002@gmail.com>
References: <20261205064043.2526214-1-praneethb2002@gmail.com>
Subject: Re: [PATCH] clk: tegra: tegra124: Stop clock init when the
 preamble fails
Message-Id: <179666679642.22468.11495748964026842342.b4-ty@b4>
Date: Mon, 07 Dec 2026 13:06:36 -0500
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
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=337; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=pMabg31bgys+qUUyZYPMxrbGulbqtl859N2nC+Ofvvw=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLLFvq67F2Vobe7EVPDi6+XdyYLec43rVS+eVTnO05gjH
 ejavcG2o5SFQYyLQVZMkWVJrlFBROoq23t3NFlg5rAygQxh4OIUgInsS2H4KxRhKPpQ4GdNxUQb
 hTscJWX2us9/rAos3bR3C98Hl95QcYbfLHm+F6SfthxKirnz5fKfYLZJU7gPMxUyvPp3619e7+N
 3fAA=
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087


On Fri, 04 Dec 2026 22:40:43 -0800, Praneeth Balasubramanian wrote:
> clk: tegra: tegra124: Stop clock init when the preamble fails

Applied, thanks!

[1/1] clk: tegra: tegra124: Stop clock init when the preamble fails
      https://git.kernel.org/clk/linux/c/3789773e05ca

Best regards,
-- 
Brian Masney <masneyb@kernel.org>

