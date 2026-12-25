Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798208125;
	b=attOwxjzkZtQU+b+qwnAuukHodiq9imFN48UZ9/aPcrv+oODpUy5vRI6g8weBdAMWjIU
	 iHMsdLf/k1y5dAqFtE08irueJnXIs3T2O+K84UBml6deIoqRQ+GBxwy/SOuUvXNBrKB0M
	 qH+Mo6keGGcnOSLPZS/Rkd1rL/S1V9QUnEoYHWUxmkdSM6/VdO1HHxDe7SyPT9fE736gt
	 pOrnH71Uo+da1e68vL6IfwducSx8g9AunmTmaOj7fn2EZbnZMlIjy4VYzUQ94+bfvhlX1
	 ha1VpCPdCfftGTPctXnrNeoy42wTiSNFlvDLkS5K13u+CWne1YeOOrX+ywq+lF+6Skw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798208125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9CAf0yTyCq7FTuGY4TPLMuB86QtDvUYM/M/VRNLQAoQ=;
	b=IX0XuZMBxl3omjh4WiJAKeD1pTTtyKowOB/v9D7sI/gg3+Etn7YBHBnlDuHWPU1YYLMw
	 Kr3lft4I8BN3RsDET02yXitabvsLwYTxG+a7J+61/+fBDIrnMsK70ieGTQtzuQi5fFtjt
	 x05EKMnU87LrARpJ4NB2u9mjoNtZQV2uFJKPpTPFgOxn7P+unTHmavIqByp4+pH5orqIs
	 xyT05B+JrYJj6rhLgA2LRlv0J+px18/53TouJBjukM58FyyYS65js7bV1tL/8bgAFjlt1
	 y3p70cbTi1zTFEd6jyu/4ShQiNL+xXEMOqZBC+v2pc3nBYKz56Zxf2qB4LpbMfHJr0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=thinkoid.org;
	spf=none smtp.mailfrom=thinkoid.org;
	dkim=pass header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XVWWOKRq;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3441E606A329
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 14:15:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3441E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=thinkoid.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thinkoid-org.20260707.gappssmtp.com header.i=@thinkoid-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XVWWOKRq
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-9266a65edb5so1693516d6.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 06:15:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thinkoid-org.20260707.gappssmtp.com; s=20260707; t=1798208124; x=1798812924; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9CAf0yTyCq7FTuGY4TPLMuB86QtDvUYM/M/VRNLQAoQ=;
        b=XVWWOKRqF4wU26jEoXxGy9FcGEvreyxSWRAMkNU1NhwTH1R47lv9d/C+rY7qmsAPYE
         VFIC8o/9ZBM3Ol6LQKY4qgOTv8oZx6s+Timpw2De364avWuxS7PSc+1YdAPb9tW4TM4T
         JrJcBF293MUlEoaOW6PhwW/08ZSrGz8w+eJedkv+xtR8VxwUj1Nrlw6xHLxl8fennwb5
         EmmoYeJxSe9hw/bjOJuWieYppQ8Cfdqgz9MyjvCl0Zk1SCQ/WptyE2S6ihfzXO9XSUMb
         EUnDVXY3C4wfmQEqdsg0ceKRsGTy29b2FAgCVicKzkEp6P5DDuhnckztdYOQ5qWPK6yh
         6meA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798208124; x=1798812924;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9CAf0yTyCq7FTuGY4TPLMuB86QtDvUYM/M/VRNLQAoQ=;
        b=GX9UghaAwLQNxpjlLo8effbPT1Npkg19BvQhSBX++nk7yL1g/PMxkQ+z+R3Xe/vsXf
         UG4bpmAEDDmYFDjMIAvic4ndHNQWDF5IfWLi+9jcKoQVTJ9N6gbp6DAG+9nsoQ75Br7U
         ldhnT3iAKG1FSHAxuNld144e6YSq3Z6c16J60ID2gzDdVWlHbnkqGvC2auoImW4xvXHy
         OgvdpJwcYwL2zUcIpidMgGJWJeIirLIyw6di2zg1OCnjs9XcCsNgkVFbQheP3dQMTit4
         aJyFD81Qs4blOCEPwc7Y50UgaQKDQBSneMw6jChb6T9T2IsQmDGlrQPviaZ/tgr9SC90
         UYOQ==
X-Forwarded-Encrypted: i=1; AL+hErEG8IDVCLT5U1HJy6jx3/GIZgY1gC3CoMaY9rSg4BMGDIcygVmzmwyV++E8NRsMkZMflB4vPaaOlK/D2xkP@vger.kernel.org
X-Gm-Message-State: AB4q+uGljXjOJlOo8aleiCBeOnhDJyboEjpN365RMeypzo+QdExZJnNF
	88n27C0AW8yRGvzLQmJVi6ADBx4YiS5b0eI24q/GgZ/N+56vGuN94t1kOSmQs0YVAjM=
X-Gm-Gg: AZFdTZcIy8I/LGzyXvbZciQ42+w4hu4CaeImRCl1beNtlHA6r2LxUbXWZcvNVZGP0Es
	QxkgeW0eV0s3j7VV3K6ScmBxYSGNdJl03UiQPUkNnkrTbH+6w5lGwJ9WtB/hQ6Klv3R6Pel36NS
	UA8lSlWNZiVVC6Sr+mVmx8WHSFJ51oPmvnUIZcoQks6W7qtZ9bOGorpoVHKz6XruuqEfBZP/Sv5
	7XwfBYCZhnzeOZkmaIfkXjjSfM1Ge/6hVUINdxDMS6F4LcAtHQhmHWEWgGxSzCdldrC4dlBQlJc
	NkDx0DNan47Zs1JGcs3wMgAOK/bfBpSeFMUPJ1C5/k/uhb8FN9ikkwpVnBh18i+BsvPogY5CjIo
	uYjC/RJi/L96cB0JL9uD0Dux6USLnU44duAlisFkZ95UqYRZtRxnFSvgHmHCZwaPPeaSDmWVCSX
	3CudcdEO362KIJNTsviwD/fyKvgAG4T1ZHYHIRdFb38zBv0KQGedYyJ5cEx0Kp1dRx/1xYJ3+Rx
	F4miqcwdUjqhiCVXeCpeWLlJXX6p55f+yochw5Nu9WM1hYYf41bPQIM216fBUTjwYmrf70UkOm7
	p1nvcv2SvmKlv3KbhfGs3meyhSA=
X-Received: by 2002:a05:6214:5546:b0:921:dadc:90cf with SMTP id 6a1803df08f44-9249fcc1a0dmr204555876d6.13.1798208124179;
        Fri, 25 Dec 2026 06:15:24 -0800 (PST)
Received: from armok ([2605:a601:9b7d:cc00::9])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-926608ba563sm27158566d6.11.2026.12.25.06.15.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 06:15:24 -0800 (PST)
From: Liviu Nicoara <lnicoara@thinkoid.org>
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Val Packett <val@packett.cool>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	linux-phy@lists.infradead.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] phy: qcom: qmp-combo: reuse qmp_combo_reconfigure_phy() in typec_switch_set()
Date: Fri, 25 Dec 2026 09:15:07 -0500
Message-ID: <20261225141507.27527-3-lnicoara@thinkoid.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261225141507.27527-1-lnicoara@thinkoid.org>
References: <20261225141507.27527-1-lnicoara@thinkoid.org>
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

qmp_combo_typec_switch_set() duplicates the teardown and re-init sequence
of qmp_combo_reconfigure_phy(), but unconditionally calls
qmp_combo_usb_power_on(qmp->usb_phy) whenever usb_init_count or
usb4_init_count is non-zero, without checking qmp->qmpphy_mode !=
QMPPHY_MODE_DP_ONLY.

When a Type-C cable is flipped 180 degrees after a 4-lane DisplayPort
session, qmp_combo_typec_switch_set() runs before
qmp_combo_typec_mux_set() while qmp->qmpphy_mode is still
QMPPHY_MODE_DP_ONLY. Calling qmp_combo_usb_power_on() on a DP-only PHY
always times out polling PHYSTATUS ("phy initialization timed-out").

Reuse qmp_combo_reconfigure_phy(qmp, qmp->qmpphy_mode) in
qmp_combo_typec_switch_set() so orientation changes follow the same
DP-only and DP power-down handling as mode switches.

Fixes: 896277138c13 ("phy: qcom: qmp-combo: register a typec mux to change the QMPPHY_MODE")
Assisted-by: LLM
Signed-off-by: Liviu Nicoara <lnicoara@thinkoid.org>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index d859557faca4..6f87f76e1a34 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -5075,7 +5075,6 @@ static int qmp_combo_typec_switch_set(struct typec_switch_dev *sw,
 				      enum typec_orientation orientation)
 {
 	struct qmp_combo *qmp = typec_switch_get_drvdata(sw);
-	const struct qmp_phy_cfg *cfg = qmp->cfg;
 
 	if (qmp->qmpphy_mode == QMPPHY_MODE_USB4) {
 		/* QMPPHY has no orientation handling in USB4 mode, don't cache the setting */
@@ -5089,17 +5088,8 @@ static int qmp_combo_typec_switch_set(struct typec_switch_dev *sw,
 	guard(mutex)(&qmp->phy_mutex);
 	qmp->orientation = orientation;
 
-	if (qmp->init_count) {
-		if (qmp->usb_init_count || qmp->usb4_init_count)
-			qmp_combo_usb_power_off(qmp->usb_phy);
-		qmp_combo_com_exit(qmp, true);
-
-		qmp_combo_com_init(qmp, true);
-		if (qmp->usb_init_count || qmp->usb4_init_count)
-			qmp_combo_usb_power_on(qmp->usb_phy);
-		if (qmp->dp_init_count)
-			cfg->dp_aux_init(qmp);
-	}
+	if (qmp->init_count)
+		return qmp_combo_reconfigure_phy(qmp, qmp->qmpphy_mode);
 
 	return 0;
 }
-- 
2.56.1

