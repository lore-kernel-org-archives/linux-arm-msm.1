Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798217665;
	b=4myJtyuiKyinahpY+V1yDnzzM7PYcs6BanJBhuJ4063qgcGp62oXeZN+QqPedreSI72n
	 h0LwtZFzw/1ItIzkAwkGc79TDIiXWlFEsNc1TOiktP3ItP8viSU4ZdMC7tC8iUxhVsAXL
	 pCDldG3nbLOGd6m0OofG360qZHwkZxVM/Ry8J2DhQPWNxDe/DPkKsBgGv5nsZR2FiSWB/
	 1ovUFRU4jO8ezv6pqQnlWVsYPbGSWbQls8SyQkBosiieo5at65Tyofh4ic0yxF1u1TIJR
	 M6BCxSCfg+7Kb66uSffRAY/zWtawOqf2v6yp71kbrMdY0s0K89FUhWcDtqy8wYXL52g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798217665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ewkUC6g5sd+nQioZ3O1NwnwL/QDPCaQYUBBsJJZF/RQ=;
	b=S8nqhPMXxPW0iDYkxK/+20GF/j0TlaOT6JvaB1ZCTR8owhCVSS4KihrrQpjPiyk849mt
	 HrUnDtPY+8PcRYUjVWMBTmt+IvR19Cc/+jkeWuAiQAA9Uz70b7G3cMoxz7+Y+aT9u+vm6
	 A+C+R0eXkt/VlRaI7QgCwbD5+Xxyt21zanlV6l8MvpYYrI13W/3S4BvczewHEbpT8pli0
	 bdYbldYXIQ6tzkPlkr4g3oozZWvPD9RsKj4r0lIcQax+i1jti92btUI/YSkVXOnDs7Mh0
	 LSiyDea+W5Fm9RVk+z9iqGGM5RFxGnQa/uGHD5x+Ob4jRMPXIuCHj3syCRo3fIMeB2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thinkoid.org;
	spf=none smtp.mailfrom=thinkoid.org;
	dkim=pass header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=J6v9vvhH;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1021D606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 16:54:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1021D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=J6v9vvhH
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55fc7e8596fso41663411cf.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 08:54:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1798217663; x=1798822463; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ewkUC6g5sd+nQioZ3O1NwnwL/QDPCaQYUBBsJJZF/RQ=;
        b=J6v9vvhHzl1eIG6MEJGlwp58wfjAZfjjNUEYX0bG56CCNqulHKg6pYL50a/5/JG7nh
         L4BnFqjqButnANbQGMYyk/GCslqnaI30fqgof3oj4ZfnxsNgVYiOkdsgW8ErdjlhC+rI
         xu0AJFwtCaLH9T4ZgInJbTCIY2AjcBZWg1cvunk5SEgeyYkNtUe6Q6hWxx1wKIIpxEzb
         HcKlzSJGNrK121In8GKk7O+U9pJIOQPP1NT2j23X8YduAUs+Z9E7HbdjXobDXN/4B4WN
         BbUOTBS8biRy49Xt6Wk2QG5tt/OfdSNCA+Fru3Jb9BLLf1yJ3SCYm7KbK00F4rkm/98W
         cNpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798217663; x=1798822463;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ewkUC6g5sd+nQioZ3O1NwnwL/QDPCaQYUBBsJJZF/RQ=;
        b=QM6noi0ot3nOImkfRCikBfray+yD4ON8P/96RPZSc5aA3bVrw71wt3QGFhyhr0OFey
         HTbvPKcFlO338CmFXTT+vG3X4T3XO85gksAz5aAL6zsC2O/VdZNz48p3lJWr/jmC8nfI
         QuxjywsTqsAid8LVMUcvK1gzDhd/L19hdPw2JO8L9N22ijQVJnLye/y+JJ1V/6f73OWp
         XOMtwogcP4Agkp02vjaFpO1E5WLn5zC/b/pUbZIFcdkbYggHcqqeWfK83X7k+0OlHxhP
         PSh0lA6e6ljRQKFjRaKGn6GrNQibAtKG+EoAsSeIymbe6w9RDyC3ouKlmTi6Eh9koUC2
         olRg==
X-Forwarded-Encrypted: i=1; AL+hErEQIJyHibJDHP/JfrJi3b5d6M1q12TRMGj18bykUrKe3DHiXbP9cE73i4AV3fnFkEGtfatttR5QVWRVdUSv@vger.kernel.org
X-Gm-Message-State: AB4q+uE3Wcd+ObZXqm7v7BPHSUQKqpqeJ/oABzW0KAmViLYL6Pv8gK83
	eFy3zgj8VFaNLbo3DdrxppBYLAzL3K/Ofu06493IzLdl+v/3B1xnUZhW0SAWtN4654g=
X-Gm-Gg: AZFdTZc6KGA5inBLT+YMAJWIFjGSH3VO8jYeKCC70IE7TZg/yDR+FnuASW206iXa1Ws
	Y7IOSESUM5ELDD0AMIOIl4t4XBrEq/KwZ5sT8L8TtzihdEO3gKcDcJWTlyXRzwjsgD254Rn3uYF
	JtXPd0PU3wl9xReEIRA13v5dz82fxah33JjYxid866pWUv0kJfPq1Kd3fSHwU4LiAtd6pQzpt3q
	7qnmDrCbOk9p+mebrBkckiMR1tVU0ijN2RuoELH7fvejX1YO3nAJP6fjCgJsVMDIkc+slpl1iZt
	gO7iavhPrO8P/X1Fm3C3Dce6r7ruz2dNTSMRhB8m0/SqFFXT7rIO2xRMgmOW9UEvnw9dFVaL1In
	CqTNrX6puK+JW996s8uWaZ45PiKRmVaToHVDPJ420Qm0JyvjFu693ZgmjHbu13PTOFZC5AnstmL
	NVwOISDpz5PFxArswxP0MlCcxPJH5Ig6rfjuTcdUtoRT7Uj1G5loNgw7h/HBS726XO9vfHXz51y
	7cDf1y/hClkovZZkfbrDxMY3taoSeSUfjIxVGTZo+++6RJOk65+N7Rc3sZqS95Uigp/p3ZUW9X4
	wZgzdtQcGEVkHyNlZaHv4cULMQ8=
X-Received: by 2002:ac8:5a43:0:b0:560:2e99:1d92 with SMTP id d75a77b69052e-5608f42f2bemr221489581cf.1.1798217663013;
        Fri, 25 Dec 2026 08:54:23 -0800 (PST)
Received: from armok ([2605:a601:9b7d:cc00::9])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a4cfcdbsm168273171cf.2.2026.12.25.08.54.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 08:54:22 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	linux-phy@lists.infradead.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] phy: qcom: qmp-combo: read DP_TUNNELING_CLOCK_GEN_EN from DP_COM_PHY_MODE_CTRL
Date: Fri, 25 Dec 2026 11:54:17 -0500
Message-ID: <20261225165417.14840-1-lnicoara@thinkoid.org>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

DP_TUNNELING_CLOCK_GEN_EN (BIT(3)) is a bit of
QPHY_V3_DP_COM_PHY_MODE_CTRL, not QPHY_V3_DP_COM_RESET_OVRD_CTRL (where
BIT(3) is SW_USB3PHY_RESET_MUX).

Read QPHY_V3_DP_COM_PHY_MODE_CTRL when checking for an active DP tunnel
in qmp_combo_com_init().

Fixes: 89563a152973 ("phy: qualcomm: qmp-combo: Add preliminary USB4 support")
Assisted-by: LLM
Signed-off-by: Liviu Nicoara <lnicoara@thinkoid.org>
---
Apologies for sending a compile-tested-only patch -- I do not have a
USB4 host-router setup here (nor is there an upstream QMP_USB43DP_USB4_PHY
consumer in next/master yet to exercise QMPPHY_MODE_USB4), and I only
spotted this by inspection while chasing an unrelated Type-C mode-switch
issue.  Since the register mismatch is clear from the bit definitions, I
figured it was better to send the one-liner than sit on it; please feel
free to drop or fold it if it is already fixed in an out-of-tree USB4
branch.

While looking at the same QMPPHY_MODE_USB4 block, two other things caught
my eye that I deliberately left alone without hardware to test:
1. Both the pcs_aon clamp write and this DP_COM read happen before
   regulator_bulk_enable() / clk_bulk_prepare_enable() in
   qmp_combo_com_init().
2. When DP_TUNNELING_CLOCK_GEN_EN is set, clearing SW_DPPHY_RESET_MUX
   leaves SW_DPPHY_RESET set (hardware-controlled rather than held out
   of reset), and the subsequent writel(USB4_MODE, ...) overwrites
   DP_TUNNELING_CLOCK_GEN_EN.

 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index cd3b30b99335..25020d853a6e 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -4113,7 +4113,7 @@ static int qmp_combo_com_init(struct qmp_combo *qmp, bool force)
 		qphy_setbits(pcs_aon, cfg->regs[QPHY_PCS_USB4_CLAMP_ENABLE], CLAMP_EN);
 
 		/* Do not disturb the DP PLL in case there's an active DP tunnel */
-		if (readl(com + QPHY_V3_DP_COM_RESET_OVRD_CTRL) & DP_TUNNELING_CLOCK_GEN_EN)
+		if (readl(com + QPHY_V3_DP_COM_PHY_MODE_CTRL) & DP_TUNNELING_CLOCK_GEN_EN)
 			dp_reset_val &= ~SW_DPPHY_RESET_MUX;
 	}
 
-- 
2.56.1
