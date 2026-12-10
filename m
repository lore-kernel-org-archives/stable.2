Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934222;
	b=ZogTV8luG5mt6fQ1fMROIQDPG6Bg7Yo0EsYavDoI6182h/zZET1755UMY0KKQ2BPuSDY
	 TIERHkQQvRuSqii2kgMBszE6JOfUraVz4D2lcIs1+EIpbclgn78YXDAv+22fKNYr6ynpv
	 5ukTdivKPFDqLcHkjDZOT7MdXCveRhhYhEltnDeZDqJ9U9ex7coQSGvliHi/cwhseifL1
	 CyFkEzLdbKWNUCQ3gO48Emx4QjIoXfS+JFcIBtPMkwpquikYCUvEs9KaVKAO8PtYFt8ye
	 qwwnPhiPnDn5p2+yfCbQz044ASLb/qIvNwR4JK/VPcdddxBL4H75VJbyBkHDyuxBtEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934222;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:X-Patch-Reply:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tCVpdjruAwGgqjHchQrFshaDlHA0pG9gdxhJ6TOnB/U=;
	b=Iibp3IWRszYBxtMK41t0wJk9OPpooLGvsUcwshjfgV/qU3j0L0eGjNZdi9xh3tlwK25+
	 kNUq4t5ypm7foYtTnmzHF4ZOXWQ/OFjYlwJNpTe9ib4oFPb8XvgmXjACWO/maAJNyDG4u
	 zUs6L6lB328SkU2N5Eas/qcbfMgBWCeG+72UyNCoD7ftQCjC52xAmzNvorAXITZK/CIPp
	 srlBZODGQwCadJ4Li7vFZ2mflT6DzbD2NvVxdnIVfz8DwOec9zUu8lRMPYFISnEEmkgS+
	 vFlnWqD2IcW5WXAJDvUz8t6KTyM3Mz53WU3i1qpoiuk+rQ4MPK035aHQAQ7LrROf+zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b5pVALHb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D63F606A31D;
	Thu, 10 Dec 2026 20:23:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b5pVALHb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D6831F0092B;
	Thu, 10 Dec 2026 20:23:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796934222;
	bh=tCVpdjruAwGgqjHchQrFshaDlHA0pG9gdxhJ6TOnB/U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b5pVALHbq/HqLU+0H0N5L024ExGCSaZTloy8WfqXcuI4ltbG1uXXevPqTSS85POWK
	 qerJ5vOTZyA+75XD8UYMR54EkcIfw6UMNgOpg8OltcW+OaZuMexO0Na/E8zth55XK3
	 v7Wu6a16oMNLqzAquF0UM3xPOP9ihOvbSmMvq9mpkPGsbVMR4Ng0b87MMVmhU7eMmn
	 ID5ChhcRkKTpDmW19llWsp7GJJoJUHrpHAv+Uaw+uk4wKo3vVTen5Rrho6XbU/1SqI
	 pJScSZcJxpkqwxM/jVr3woY36h3DiYyTFrGhnMXH/7rGHoVpe4zqI0QdTvWYdXeF6w
	 m49+v5HJG5V6A==
From: Danilo Krummrich <dakr@kernel.org>
To: Alice Ryhl <aliceryhl@google.com>
Cc: Danilo Krummrich <dakr@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Christian Schrefl <chrisi.schrefl@gmail.com>,
	driver-core@lists.linux.dev,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] rust: devres: check that data is still valid in Devres::access()
Date: Thu, 10 Dec 2026 21:23:36 +0100
Message-ID: <20261210202336.2524388-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208-devres-access-check-v1-1-7df0e77b38e9@google.com>
References: <20261208-devres-access-check-v1-1-7df0e77b38e9@google.com>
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

On Tue, 08 Dec 2026 09:04:07 +0000, Alice Ryhl wrote:
> [PATCH] rust: devres: check that data is still valid in Devres::access()

Applied, thanks!

  Branch: driver-core-testing
  Tree:   git://git.kernel.org/pub/scm/linux/kernel/git/driver-core/driver-core.git

[1/1] rust: devres: check that data is still valid in Devres::access()
      commit: 6da49366be87

The patch will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patch is in the driver-core-testing branch and will be promoted to
driver-core-next after validation.
