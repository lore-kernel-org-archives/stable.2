Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796377541;
	b=hikv6c3NJnYJdgQYbYQ/JOSQ5M470UarVXSS8jsws2jdQuDEwp556z5gKbsAkb51G+WH
	 KxA4EgIYE5ZrAT1Bet5StSBOuppj1YRFTvg/RVmbwglBvOAG8Tsl0XlIqkMD9ocsf7An+
	 +HfkP6thWhIrIk26wsYx7uZu1ci7+luQzk7r82/T/LEFlWDzyNA7uI6o1CqxIdF9G72tf
	 1xNMIcZAeE1c6m9X1Jy5S5+DfV9kzLKjBLeZc50N4+9lNf+xQ4aSSGO5xCnZelTpesgjI
	 UuL7gvXYsZP84m4jVLE3v1rPQegzC3Rz7est+/E0bSqGoKCCu6pKkvkYXPfaWfPGi0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796377541;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=F6AeolSfTGdkbru4yOyvqZIM6mBBuwylkz4AHgCae8k=;
	b=YBZfWdjCry4I30afBvDW0MdYJ/+A+qx12CafN8mf85WPKbI714Yayz9YS+E8LTTdoKXa
	 q1EJwO0PTAZ6rpF//in8YhhvxpKPtucdekTCc7PpSa5KfTEESiXkkeGofySMU328NBtQp
	 uQfJRqY/DmqRX0xOfeMYGm0+3SMw559qAs2QQEDkJQkrwSeOVrBZQLQOxrOUNL3tArh3v
	 kZYCFejIIGDG5+0nLdKLswQy4qKMzwHHIns8s7yihT/5TOO9QxvxVeFaa65vHunwDNtwz
	 3kzUuUzzGmxgJ9269FBr405BbGEGjeAVYlrO48KhMlGk5TQLYsTyV7l6we+t62I2oYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XDMsR3CQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18CDA606A32C;
	Fri,  4 Dec 2026 09:45:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XDMsR3CQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76F841F000C2;
	Fri,  4 Dec 2026 09:45:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796377540;
	bh=F6AeolSfTGdkbru4yOyvqZIM6mBBuwylkz4AHgCae8k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XDMsR3CQ+ISolKO3s41lElAFUlfmPaT1jND74aE8ixQeLR8yR9b5D5OFHqlU+gZq6
	 gZEsdLyRx5FC//xu2imdmCBNRFTie49pdxvRHlMY7FxgUEGaJtyKDPFF/I7HA9SuSZ
	 Z+Am37jQeWR/MR7mDvOurBFphTqYEo8BurOZgo3qADwA7z12rMTRyl8ilq5jkNZzOs
	 mc0MEMUpd/qjE5tI3KSO1WlTxK0fov7YvwG8HajlrVWzuFAMOrzhgKMkQ2aiJ8bs0P
	 Pn3VVL7GenbsIX0ru7igLQ1lZHR1gkq4mydEFhIxktpvJrbPWEtbFJNn45uiSi3Sgc
	 TmyoYjt6aoznw==
From: Claudiu Beznea <claudiu.beznea@kernel.org>
To: geert+renesas@glider.be,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com
Cc: claudiu.beznea@tuxon.dev,
	linux-renesas-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] clk: renesas: rzg2l-cpg: Do not set MSTOP to standby on resume if in use
Date: Fri,  4 Dec 2026 11:45:31 +0200
Message-ID: <20261204094532.1052522-2-claudiu.beznea@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204094532.1052522-1-claudiu.beznea@kernel.org>
References: <20261204094532.1052522-1-claudiu.beznea@kernel.org>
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

From: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

When a device is part of the wakeup path, only some of its clocks may be
left enabled during suspend. If those clocks share the same MSTOP with
clocks that were disabled, rzg2l_cpg_resume() calls
rzg2l_mod_clock_module_set_state() for the disabled clocks. This decrements
the MSTOP usage counter, which these clocks never incremented, and may put
the module in standby while it is still in use. Accessing the module
afterwards leads to synchronous aborts.

Set the module MSTOP to standby on init/resume only if its usage counter
is zero.

Fixes: 5cd33db56956 ("clk: renesas: rzg2l: Add support for MSTOP in clock enable/disable API")
Cc: stable@vger.kernel.org
Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---

Changes in v2:
- none, this patch is new

 drivers/clk/renesas/rzg2l-cpg.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/clk/renesas/rzg2l-cpg.c b/drivers/clk/renesas/rzg2l-cpg.c
index 06ae7228a954..49cdb205fcc0 100644
--- a/drivers/clk/renesas/rzg2l-cpg.c
+++ b/drivers/clk/renesas/rzg2l-cpg.c
@@ -2182,11 +2182,13 @@ static void rzg2l_mod_clock_init_mstop_helper(struct rzg2l_cpg_priv *priv,
 {
 	/*
 	 * Out of reset all modules are enabled. Set module state in case
-	 * associated clocks are disabled at probe/resume. Otherwise module
-	 * is in invalid HW state.
+	 * associated clocks are disabled at probe/resume and the shared
+	 * MSTOP usage counter is zero. Otherwise module is in invalid HW
+	 * state.
 	 */
 	scoped_guard(spinlock_irqsave, &priv->rmw_lock) {
-		if (!rzg2l_mod_clock_is_enabled(&clk->hw))
+		if (!rzg2l_mod_clock_is_enabled(&clk->hw) &&
+		    !atomic_read(&clk->mstop->usecnt))
 			rzg2l_mod_clock_module_set_state(clk, true);
 	}
 }
-- 
2.43.0

