Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796550512;
	b=xYj+RcOtZK2QmZ3ZziNhKg4pMea1Fo5qNL8R5JTlELJwPzduygNBMJILIEJRR66K63w1
	 myo61uiLKfWHaF5uWqc23QJjoCguxrM2CZCCmbi5roalDy4i+oB0yXbmbVcHFLyL9KQ39
	 /gQhTRLfiWQ3Ij1DgXzN+Be22T+0JM8JidAktrXiDqcE/cPg0+WWdn1A1g8VPcz+leHr9
	 du3Ffry8zNpbXKh8pn0mJO/pFQKy/CjsO3eME0Pbxx38UINvyScfxumOI92rVtFbG0Snc
	 NjiWdPit0savJBlXeKGEc8DpoYWhFESnHK1QybZb1BJO+dkaZwIhmFL4j1i3aVRGqkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796550512;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AF4TzNtu324zV1C97/XDJ09bS0fc4ms/gQaz5HDIwq4=;
	b=j0sEMHZTHDLkABT/AiBmeGjaWDVmsaBhAVPLUoV0+ipqgHYOvMIYugFD7kffbnC9j7+z
	 A7xWWYzaz7723C7y7EoG9XOdr3tKIIuEoPKMvPJnQSvllZ8YrB0c2JvujFzltVTSXQKZu
	 l4DoHlWAneRO58g9MfKtPVtXIWbgDE+0jhgy5Aw+CPaRIBOzZc9HzJCOy6uh8Dk/8Rct5
	 zcHanBC7OrGt6ZHTCx9L7MtdAF744lLeLqFHg8w6oikoiMkcSVKk0vNYXOGJ9Dt4FD7pJ
	 FGvkRfdu0Z0Hvcmf0H7DKzB1wH++lUCrCtuNUNi24qPDjtxA3uPZmXcXJd5A0gBKrow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kXsX+wtq;
	arc=none smtp.remote-ip=91.218.175.65
Received: from mta0.migadu.com (out-65.mta0.migadu.com [91.218.175.65])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4EF8606A321
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 09:48:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4EF8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kXsX+wtq
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=AF4TzNtu324zV1C97/XDJ09bS0fc4ms/gQaz5HDIwq4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796550508; v=1; x=1797155308;
 b=kXsX+wtqLr1p+xgauLCRczr5FQ3Cu5fSNNtu26G4c5u65nCBh+9jDMqqvjfNB0+63aJaFt2g
 EkjvAKNi0Y4VufryVDa2q8zxvjaIc2iThFCUGRl4jJxv8kVWwD188e3JnrPTg1h6axZ7bsIV2KX
 iQb78K5CWosQiT0p+nJ5Nbns=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b5cc00573dc9a224;
	Sun, 06 Dec 2026 09:48:28 +0000
X-Mizu-Trace-ID: b5cc00573dc9a224
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Kalle Valo <kvalo@kernel.org>,
	Yan-Hsuan Chuang <yhchuang@realtek.com>,
	linux-wireless@vger.kernel.org,
	=?UTF-8?q?Pablo=20Mart=C3=ADnez=20R=C3=ADos?= <pabloriosmartinez@gmail.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH rtw-next] wifi: rtw88: fix coexistence setup for 5 GHz authentication
Date: Sun,  6 Dec 2026 10:48:21 +0100
Message-ID: <20261206094821.143089-1-luka.gejak@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <a373bc703fcf4ffab74861176117cd4e@realtek.com>
References: <a373bc703fcf4ffab74861176117cd4e@realtek.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Ping-Ke,

On December 6, 2026 2:57:42 AM GMT+00:00, Ping-Ke Shih
<pkshih@realtek.com> wrote:

> For the FINISH case, should it add COEX_ASSOCIATE_5G_FINISH?

I don't think so. COEX_ASSOCIATE_FINISH passes COEX_RSN_2GCONFINISH
to rtw_coex_run_coex(), which checks the current band for that reason.
So on 5 GHz the existing finish case already selects the 5 GHz antenna
path. Since it also clears the connection flags, I'd keep the patch
as posted.

Best regards,
Luka Gejak
