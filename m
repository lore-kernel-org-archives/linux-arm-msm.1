Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797157575;
	b=QlAkl0Co0nzT5Rb/KOvmOqGILhk0QWeKLRVmdSiJuRd3s+6AQu1I1WDrzpiIQkYQLPoi
	 lbfR3Ao5SqO33X2/5UbA9mcCNFX5CbBXPIgM73WoEonndUGdtDE9OZqXTytfDobIM6xAM
	 L5dnokHk1HqyBoBDOu1RIQvH4ZQ7KsXeugODvQ65WRGq7fSgWOZfpN5N+c7PXkf81ieB8
	 iSeo82vMbDa+2KYxrGzBb3x5IEc9vkQFqHrJGv66LdOfykCfLvczZiDrwk7IjR6xG9kyy
	 24aB2Is/ByK+RwtTwliAq8KWtZ9ElDuCRBm8VUaQg1XxzVjgnxlWnHnUaBwoAHokvyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797157575;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uq/hu90Trx8agYlaY57WYUWoRlUus3HC3TNu0EGI/k0=;
	b=0x4yLsadw4hU8qEqJsAFElH/EerbI5pixa9t3l+ig+tsnSlbltPSLWAn02Egu+a4+jHH
	 a5p8QC2kqLWUhBinu/+zvLRbupONKZ8VpIvsehbEQBHuA5vkk8cMkC057yUuCkmUtuqjS
	 dRCGyRPmrJ/wv+HuIh0kF9tLRzYf1cz1404RhuzXWL4A19WJOARSe2N9/dEMXkakhQfIq
	 zWxQnJ0j0h7/xqlACa8GJOqDJlg6PUwNe7Z12YGpVLh+0fP7GoJRWOcp8ogDeku3HCl8W
	 Bm8VdB0hCiJW7+3ygWly6nJ6b3TWUYCGvcWj5WFO5sa3MWvkZy0GFKyvytwCsYmFnZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=mswin.me;
	spf=none smtp.mailfrom=mswin.me;
	dkim=pass header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=E7ixPYnr;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A81F1606A327
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 10:26:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A81F1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=mswin.me
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mswin.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=E7ixPYnr
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so2866914a12.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 02:26:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1797157573; x=1797762373; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uq/hu90Trx8agYlaY57WYUWoRlUus3HC3TNu0EGI/k0=;
        b=E7ixPYnrWydD//ldrR/9ty58fhmTKhFLDLg9we7hjwxiR62SmDzpd65AUm/IvsR500
         xI5dwPmCPygJYCnB77gjAXzizDq2DZIeSIknivx2HVt6oXNHarslR7nOQ6GmxwikH/Tw
         MT41rl5QGyS/jpXf6VHOiLsS76/6JvuvNMx4fvoqnuYw0wnV3Opd6sq0dEa8fQAeC2y3
         SFXmSPFjP8NZjC0Q3OGukyGVA1AAh+de6+IqG5urtACimBDg69R1SDPlkxBqcYic2UWP
         /RVcb/Ts+Eba57tecUPAqmkJBDdIXnXApYPTEUTNbmbMl5Sf8cgVua8KiDqokhRjTZI7
         XNRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797157573; x=1797762373;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uq/hu90Trx8agYlaY57WYUWoRlUus3HC3TNu0EGI/k0=;
        b=kruvONDDrDACvmcbk0d7qLRLLG+Y4nFoyotOro3otdqB0jnuYp7AtBSPklGqIqiuPQ
         xUov04+rcg3njcupXaxEtVQqwwxl+KzNIiDp41q8wgmIWCKQoo4cvpAgynvEc7IQXBTW
         LRfqsHjN+GsonmCi+MoCJRxB7EnXJiL9e3AjYo973RyB7TQzd2yRN5a8nb/JKqmF49Pg
         s5Q7AiuvFP6DLvc7ckIe/IzElZUJg8bhVo6lU1ndCx2xyfBNTssQUdRUP3GZksQ2/9q3
         RZXz0F/sOUooXg1uaA9DDSEkLc4dFMuu0pwkTcVVuqWiTUrCcG3M7aN6P2jPn0O2pFtK
         6fnw==
X-Forwarded-Encrypted: i=1; AL+hErGr00anklkaJuA6NpEbsHJVviAYTrkkLe7Ux4ZeUYNLcAwP1UspHKK2Uy/ztbb1LCU+5oJTe2rus+fPZcJa@vger.kernel.org
X-Gm-Message-State: APuU4Z9ABKFt9egQ2UHdD4/Mqxrwan7tKldmayzMbrP+r6v4M5uFnQOR
	QBbqTQCSHQ9Masl92WdyT9YBgpt+XKGFtRxeLFu/be7yiJXPsgGCNt9FsDdLi+rEBh4=
X-Gm-Gg: AZFdTZc2nnfMlqPTXvlVjRb46pZjc0B55u5Z1jrE4Vdp3L3pWRSiMREjQUb6L8eS2SR
	XFdFu0/5XznM+8X7QCW73OYW2YVC/Agw7OaKXwnRAt31rzTKUV5PTmdmBCYnzPgrDIPI7Ax1GtI
	P8ZtzQoXxfHqz8V9Zx/KupyawgtGFt77n1NmSNBucQMxfPQx+vSHJbrRMcj/+XzzAdt4w8TI7Zr
	DiqkbUbMcQPiVJaajAn7hVFtXHiZDHUKM3hxHwQ776yamdxL/hIm43MYqq3KCDEWhY/uL9yW38m
	5XvtNaS4eX/FLbpt+xXWo/fom6oMV61NfHJuDE6Q1DTzI/45tOIKm7D6GPUyVuuWpgIkEJs2E5L
	17m85Bue3VXj0AJsw+Vv1LAkAyCMNPaM1NJMtliMzO+S2BSmkwc4hiuXAFIMaKxMkCtW4YTdOOF
	0ChhdPVLhmzMNHG0HMA+XU4mcEhPXNdW36DuNuq/6y0H+mkUyszdiy2JAWXgbLjOfdHMSgs3Xqt
	lM85E7OXbYPA+5ac5nhqauAcy+f6+IlzBOScQhIUNHk7y+bLxcYnysVIYGJYXRJcCHFuZsQTScR
	tzGqwjt2MiTTo34f3kcUr54/
X-Received: by 2002:a17:907:859c:b0:c55:8c17:377c with SMTP id a640c23a62f3a-c55ed9572abmr216626066b.4.1797157572873;
        Sun, 13 Dec 2026 02:26:12 -0800 (PST)
Received: from zephyr.int.serkovo.ru ([169.40.129.30])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b6811sm53230166b.49.2026.12.13.02.26.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:26:11 -0800 (PST)
From: Roman Linev <admin@mswin.me>
To: andersson@kernel.org,
	konradybcio@kernel.org
Cc: abelvesa@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	lumag@kernel.org,
	jonathan@marek.ca,
	freedreno@lists.freedesktop.org,
	robin.clark@oss.qualcomm.com,
	dri-devel@lists.freedesktop.org,
	abhinav.kumar@linux.dev,
	jesszhan0024@gmail.com,
	sean@poorly.run,
	marijn.suijten@somainline.org,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch
Subject: [PATCH 2/2] arm64: dts: qcom: sc8180x: Select the v4.0 DSI PHYs
Date: Sun, 13 Dec 2026 13:25:49 +0300
Message-ID: <20261213102549.870390-3-admin@mswin.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213102549.870390-1-admin@mswin.me>
References: <20261213102549.870390-1-admin@mswin.me>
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

The SC8180X DSI PHYs at 0xae94400 and 0xae96400 are described as
qcom,dsi-phy-7nm. This selects the v4.1 configuration in the MSM DSI
PHY driver. The downstream SDMshrike description identifies both
blocks at these addresses as v4.0.

On the Huawei MateBook E Go LTE (gaokun2), both DSI hosts bound and
the CRTC was active, but the panel displayed noise. Selecting the
existing SM8150 v4.0 configuration for both PHYs restored readable
1600x2560 scanout at 60 Hz. A probe-time PLL lock warning remained.

Use the v4.0 compatible on both instances. Leave enablement, supplies
and the panel description to the board.

The visual comparison used an out-of-tree board DT on v7.4-rc3.
A follow-up RAM boot used this patch unchanged on linux-qclaptops
b46f2b89ca3d with both board PHY overrides removed. Both PHY nodes
matched the patched Qualcomm tree byte for byte. The live DT showed
qcom,dsi-phy-7nm-8150 on both PHYs and DRM reported DSI-1 connected
and enabled at 1600x2560, 60 Hz. The second run did not independently
verify the image on the panel.

An OpenAI coding assistant compared the sources, prepared this patch
and message, and ran the automated follow-up test.

Fixes: 494dec9b6f54 ("arm64: dts: qcom: sc8180x: Add display and gpu nodes")
Link: https://github.com/yhnu/op7t/blob/611f5f8640441eb3a9da8409017f96d5b84443bb/blu7t/op7-r70/arch/arm64/boot/dts/qcom/sdmshrike-sde.dtsi#L545-L583
Signed-off-by: Roman Linev <admin@mswin.me>
---
 arch/arm64/boot/dts/qcom/sc8180x.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
--- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
@@ -3183,7 +3183,7 @@
 			};
 
 			mdss_dsi0_phy: phy@ae94400 {
-				compatible = "qcom,dsi-phy-7nm";
+				compatible = "qcom,dsi-phy-7nm-8150";
 				reg = <0 0x0ae94400 0 0x200>,
 				      <0 0x0ae94600 0 0x280>,
 				      <0 0x0ae94900 0 0x260>;
@@ -3253,7 +3253,7 @@
 			};
 
 			mdss_dsi1_phy: phy@ae96400 {
-				compatible = "qcom,dsi-phy-7nm";
+				compatible = "qcom,dsi-phy-7nm-8150";
 				reg = <0 0x0ae96400 0 0x200>,
 				      <0 0x0ae96600 0 0x280>,
 				      <0 0x0ae96900 0 0x260>;
