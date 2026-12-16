Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797464340;
	b=OBrhz6ieP29/Z8QkxNxIsPT7JhpslPlFkLa4OJuizSP/bqP8a2IQ5Rb1sYK/M7X+BVLp
	 Gct+VXPVyUPW6RmHRQ2P1TqRk5HYXKKEJL8MT20vIQJtDI0ZyLBfnf4NVyLqrg6EJ9K3F
	 awqcF/Fx7KG346dFtRHGll1SzDZ1dnOV0Nmu3qfEZNO3l44jBAXWQGfeteEm579mqncX3
	 gH7SEPRoACWVYF6yRV7yt6z8mhcL8mbBmTp/vCiE976/dgVjyEstXWiLB69WR0O2F5r8s
	 /wNGN/e2w6whNek7VHfOvD5fvGUiPqt/NX9lKX+eI2rxKUDvRVOKtu0YIdU9ID6AOcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797464340;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:X-Patch-Reply:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=WwnPNqMnxMTMgZzHWJ8jbwgdVry3q/L37a1S9deDKs4=;
	b=TAYPuyhCSSj3ZzdgOdUHkOGXLK28hExvBYVBaUf0dwuBLBuyxdxA/iV7p8HNiS042mVT
	 wKBztaSla7YvyTl+k2veAGo+10lpDPD0E1Q7LpoYdUCFtC9EQFqBBulbw82MnklhLjBNI
	 vJ5V2qw7f07AlAFH1/akKCVpLUKYspZMfno+NJqXgBVQyKTlH9Le47F1rnODWksQLXNF4
	 IQkpCIfHvAGeoTDE/T6k3lSYXANdShl3StMd346UcqO9nE9Cn1tOgXIPRHOtZgjJ8i7LH
	 g7cqwopZhF95XqY0rdqvrKIkm+3ZKSM7irbRd3AQaIqRm+SrEl5uapPbVcsMe90vLWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E3usArrZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6BC2606A31D;
	Wed, 16 Dec 2026 23:39:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E3usArrZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98A7A1F01562;
	Wed, 16 Dec 2026 23:38:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797464340;
	bh=WwnPNqMnxMTMgZzHWJ8jbwgdVry3q/L37a1S9deDKs4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=E3usArrZb/eCF3YC6SELHe6gXQHyJMzP1Ux/q3KMtC+sD6+EHN8EUwCThjA8v3/XR
	 YuOaAQl+JIjTbBHQdq0+5qMFWYpZEAPQyhlOmYsnbv8oLAk2LxBzKrmCBbz1MOMOpg
	 Zq8ZyAClkqsuZVINXETUf7QBbILxSOspPibIRGafGGw6F0Ds0u7Sh592i7RCidyCwk
	 X1f02Ih8gbhxT3ivFy8H2D6x82H5vNR+ineigBd4/VjRu+QmQrxLNmcQus+9X3jDm8
	 Sv2jLHg/u55N0t32Cabmz+RrQ7BNSj2mzVJjV3si9LgNZ7eM+EZ87fMc6VfTYDFoZ9
	 8iv5QoxgEjH3A==
From: Danilo Krummrich <dakr@kernel.org>
To: Wenwen Fu <wenwfu@qti.qualcomm.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Johan Hovold <johan@kernel.org>,
	Peter Ujfalusi <peter.ujfalusi@ti.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] driver core: Don't advance the trigger count on deferred probe retries
Date: Thu, 17 Dec 2026 00:38:51 +0100
Message-ID: <20261216233851.3863908-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211021123.476483-1-wenwfu@qti.qualcomm.com>
References: <20261211021123.476483-1-wenwfu@qti.qualcomm.com>
X-Patch-Reply: applied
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
Content-Transfer-Encoding: 8bit

On Fri, 11 Dec 2026 10:07:39 +0800, Wenwen Fu wrote:
> [PATCH v2] driver core: Don't advance the trigger count on deferred probe retries

Applied, thanks!

  Branch: driver-core-testing
  Tree:   git://git.kernel.org/pub/scm/linux/kernel/git/driver-core/driver-core.git

[1/1] driver core: Don't advance the trigger count on deferred probe retries
      commit: e5e68000caf7

The patch will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patch is in the driver-core-testing branch and will be promoted to
driver-core-next after validation.
