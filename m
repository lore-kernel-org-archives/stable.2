Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662203;
	b=wI/e1oXJdgkIxvOglFwxO09K2o6XctPBcwgcs7YHI4SZY7Ta6NVoXLEkSpBSTZ2PsIe1
	 eP3swITmbX3+71zpcz94PCc+9ibyAuLPutQ+6wRQaUfoQgwzygpLU7d4mYElCcGbhN9zu
	 P5BXKS4Nc2GMJdfB3tOmGrnG2KdWZkVLfTXFHa+DQzCQKGzcbvQSLMiwCz/01G2TOyYgv
	 T/6rQSKJyKYtY9tZp4x4DkTx1JFDi90xSHpAepKB5+Bgbe3Ev2idGvgedW2SSTimJulNM
	 qIwJWFOuTkwdhe3qtgGPgEvZ3O9/OOnotOIWBCF6Wumx50mMiMN2jNC1hwSyA/ZKKRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662203;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=GuFADAX54CiKM6Wx2nDVZIMr5CavPX+EVGnTAkiAwm0=;
	b=ZXMNIcpB0Y8J0RH4JwRpbXzkIEjODRScio1WcNbKhbvfverOgBq1EebTcZk0Sp/0xqea
	 4otDS9zTMPsJbB4WT0oYOYcY4eM9zy0A95TCwFQFsj525UU63fCTAiSq7FjzH75TdWkq4
	 ZAW/ly73+CGL9i7HqOzVd+Yz5o+ASUXgIK4gon4zQpzlPwNCydZ69MRvJa2KvvuqqW1Ir
	 K0AIjSe6iegCzlYBGPW/wy6TtWSykvAr0e+yl9oYvLYUQS7CK+s+iQbziRrYe+YXWrogl
	 JUjyyk2rPe+yboOm/Lz+ADaMOEMsnGD9Hj27ik6MlufAGVa63GCP9++9akPeCQgXVRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C+RrHxYq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id DE772606A321;
	Mon,  7 Dec 2026 16:50:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C+RrHxYq
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 45FEC1F0093B;
	Mon,  7 Dec 2026 16:50:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796662203;
	bh=GuFADAX54CiKM6Wx2nDVZIMr5CavPX+EVGnTAkiAwm0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=C+RrHxYqiHoh8NEWBQ3WFnYmLHnR13wohQ+RlP0LMNygGGvXlWnusKpUwE0fjZNl2
	 TlNW1HieRGm+EsgRTgd1rRIcXA4+nrNFSiCEbMUkTqZOvGi2fT+CPS16RBRmA3gtFi
	 AhC8fEFDKW1/ShSoZeQuceFhvSsTTGf5OItOBfT5KRldnzQfMpDOzLYlSbctd0HeRw
	 xncWAGkz3dRsQgHmH4SvuXgxa/kYr3V4/9NjuxqMtZP5qMBCqfRaxwY3AcaJ1e7jlI
	 6vQyX7j0eKQvnT3dOFWqVj5Z/+IKjKpfqCMumf4sfFq//wIk1Rrz0M/IPMedRjafOu
	 etUYZksYNsxPQ==
From: Nicolas Schier <nsc@kernel.org>
To: Nathan Chancellor <nathan@kernel.org>, HONG Yifan <elsk@google.com>
Cc: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>, 
 Masahiro Yamada <masahiroy@kernel.org>, Richard Weinberger <richard@nod.at>, 
 Anton Ivanov <anton.ivanov@cambridgegreys.com>, 
 Johannes Berg <johannes@sipsolutions.net>, linux-kbuild@vger.kernel.org, 
 linux-um@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261204232102.1380500-1-elsk@google.com>
References: <20261204232102.1380500-1-elsk@google.com>
Subject: Re: [PATCH] kbuild: avoid recursive make headers when HEADER_ARCH
 is set
Message-Id: <179666028251.634644.11000162281106441279.b4-ty@b4>
Date: Mon, 07 Dec 2026 17:18:02 +0100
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
X-Mailer: b4 0.17-dev-96b3f
X-Developer-Signature: v=1; a=openpgp-sha256; l=736; i=nsc@kernel.org;
 s=20250924; h=from:subject:message-id;
 bh=55VE46ndIiNHYhjsUznvKi7Tn79UOrtkJ9kuKJxB6rY=;
 b=owEBbQKS/ZANAwAKAQdSCnAWJhJpAcsmYgBrFtw9H1CoHIGZQuRSkaF5HuQATAxJQy6N9wFIE
 DrlHPPjfpiJAjMEAAEKAB0WIQSHQTenhzckp4G+wsYHUgpwFiYSaQUCaxbcPQAKCRAHUgpwFiYS
 aco2EACeqY7S0jqbkCFm8bkNw6C4egWheS1GHY+0aVPtzY8uF9RrDtU+1d5qaXi/iBLJnXTfdrC
 vBmBdX15kJx/E+Ekj5qgd0La6kT/8VQfuxwJmASniu80MRb+v73CVE6I6BBIQX7TiPjHkrGL+S8
 U/5Co4XAsSoMLBCwF10zMCdLgWPzeL+Qg1t9XW5rdIMHqlJxAM2TbqXJgXbsx9zh5g5PTLB06cH
 NY13d8qKy69Wt4MUxJ0FY4V0nVLoC1TB/4kvFFMU9jF3dvYjzfdGgUj3Bmzs6Ik9cZHuaL9RiWP
 N6PikvlFGKePGSCT43GpVqrj/42LRG3SU3LpbZd6EaS2Fb5Sed9i/MxepWQ9IvdJ4eI+HEkm4jQ
 z2Yie7Yk0bp3s2V4liZmE1BbtDxR0KtxCFmDsOt3DAJu1E7NBdYfLomWtoepJjJgrfRLGZk739n
 s6btiTUMwU2ywNL1Lm+9YNA9HI8Igf0y3CxrU3w0NcNqYYJazjD1Ef4/QF/sxdH2jE9PuP1DosX
 xIdln99NrYtSEEp+82Tvyzm8B8Ha2fyBhD210rjp7+NLsQ/kQWonwzUoQk3yG7zO1/vMuIYzkeG
 428EJVie2k7fLoCRuMkurLjANXAh67pMADmHv5DdRNFNY5cKXYx4YtG6wnC3ia9nJ29MzMwxDW3
 HSBvWU3yS3clDsQ==
X-Developer-Key: i=nsc@kernel.org; a=openpgp;
 fpr=18ED52DBE34F860EE9FBC82B7D97093255A0CE7F

On Fri, 04 Dec 2026 23:21:02 +0000, HONG Yifan wrote:
> kbuild: avoid recursive make headers when HEADER_ARCH is set

Applied to kbuild/linux.git (kbuild-next-unstable), thanks!

[1/1] kbuild: avoid recursive make headers when HEADER_ARCH is set
      https://git.kernel.org/kbuild/c/5c07d041

Please look out for regression or issue reports or other follow up
comments, as they may result in the patch/series getting dropped,
reverted or modified (e.g. trailers).

Patches applied to the kbuild-next-unstable branch are accepted pending
wider testing in linux-next and any post-commit review; they will
generally be moved to the kbuild-next branch in about a week if no
issues are found.

Best regards,
-- 
Nicolas


