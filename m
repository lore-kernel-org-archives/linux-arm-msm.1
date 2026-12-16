Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417176;
	b=oz+Mv0jqzKpVyq6IKEs0gKDwBE9rJs18xcbE6VKFDQun/ChjC4MrsTtsSj/FqiCFFOT5
	 lciJjKSupmvM6nZ7zCVESaXw4ugRW1r9304yER47XscuAfT5cVMM3No4vczteuLbC2iwy
	 dfs2tRPlJUHLStHs6FHKBjZxWCvaFZ2lPB3S6kuxrL4A174k499jv95quiOvdb21Kia8I
	 yWEuD1qOLMuWfESge6HH04E+Ws+7wUbassi/N29cQa/l0TF6r8TkmBr9lwqsT1Syz2IQc
	 ezoE2IhDTriJx/XJVjdwIvKt/tjJ60P+o30e4ZAIuGmlyO1Ghn8sJLmJbm0hNAKhTBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AwvfMPJXGDsNrv0FOvpK2Ujh8SX+gyhdNwwtnn9cIrI=;
	b=L5BllVV6kPfC9hEQWL+Oxszr6gnWJ4vqGjaGRfs+TaitIs0PAvPKPLm7dZIbguTJad6F
	 Yr0QOZFag1Vjw1nBYGzLLrKemeqohdleyTrcCXSDoLb1rIaUoq1Mg7W3BCN+8eT14r9YB
	 zNgu1Ahn54DeiH6bTWceDB2DN8J9q+8VgpDkC2hth9w31JC/ShfceuMMBcDDQb0sDMF0q
	 T3rLdqEqeprBxxDoS7iS8+DPz7wz1yHF7x31+pQPbQKPHaks2kymWE+SjwUYltFMEKWML
	 69XX211uL+Gn+so8KExX4EMYiAj35M3JCp+7PVxS1RcekBX8kYEfRNWCpKXGSqH5rww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=mswin.me;
	spf=none smtp.mailfrom=mswin.me;
	dkim=pass header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=REQjpOxz;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD3A8606A33A
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 10:32:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD3A8606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=mswin.me
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mswin.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=REQjpOxz
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso3642245a12.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 02:32:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1797417174; x=1798021974; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AwvfMPJXGDsNrv0FOvpK2Ujh8SX+gyhdNwwtnn9cIrI=;
        b=REQjpOxzXQ6DbddLcmK5qn1OZ/hteuPAdsIZc28qBHnAwu3UZNHkKlkt4YsVZgHGEp
         A4Qf+ASA+Wthcy90itrD3DbyTxoEHAn96MHJA+2hbtUbs/FHBO5fJ/T8VNGWQxi+LTDH
         QBk5RQk9V51eX2D6eDnG42HhZDxi7B3SBxePjJjtq0c2Y2ijxWGE/6ADzXQw+1JnsrhZ
         xdFxkcGXKGgWZieA2Qn+ruPtuiny/cVq+URRHlNEin3f9MOKEaxOQj+iHbyeXKB8vGOb
         65EgZ0E7dOopP0EiEsV+voI2Z5CTqOUuKBzy9FeTHkJVIZvYhmH0GadUXs4/zV0GhmkK
         kw1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417174; x=1798021974;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AwvfMPJXGDsNrv0FOvpK2Ujh8SX+gyhdNwwtnn9cIrI=;
        b=NAV3kDs5Zg2s2VRobHytFXJ8q6Mpsim58FCLvvrvNDWNXM5nZ0FsYr8frNakHGY/wh
         S+2knENLT340Gk5S2KIDWWCOA7b1SugXpOqIC4bzSL+rPMEvzhP8mzv/gbBWt2eDXIt3
         bchRhF0I/bJT00XRN615+wpJcWHjDYymXffTvcEV7E6vcViNGija8qVNYootMj9Gf+Gg
         1VFSPVCRkE88mQG3XYRIhGhPivlpTwD2eCt0kX4YOXSplsEogIFHgHf61HsrCPVt0+26
         m/BZTXz2IQkyCUukQafE/4YLD8vFMxiU0IFKJ3FpMC9ANa7Ir0WXnqlXup4PFERS1YYP
         ceDA==
X-Forwarded-Encrypted: i=1; AL+hErEMl+/NI1N5CW4ynaSm8S9f1NqhFYZvM7qep2CTUrVVQI79nLrFUvyNRg5NkvgRaprl1pKPdD8WXX9v6bQJ@vger.kernel.org
X-Gm-Message-State: AB4q+uGdbu/YVcautGe3vykGfx2g6BlexZHv000r7SWAhE3zvAMSW/OH
	KcElCLLF19iklm8kZhEzP97b3lppkBXOf7S8lGYJFLlNswoCtARBi6XiX9IlpY1IpGY=
X-Gm-Gg: AZFdTZede83JjcaR/odlDkTA0f2m0IfsmRUiJZm35VoRtj8Xx7pk3fb/QNsxcZUQ01A
	PojNpN3DUsLvYLWDeITmkU2pZyCPY4p4Zz6GSA+Q0ynTrL5HINQCaDrAySt6MxFYg+AxH1/u4pp
	uFG3LvmNdKMnYzkOvgF/nwQz6eLEp5GC9rnP755XbleP1GNRkTHGLx8NgCCJl2mCAlkpJ8a5jUg
	XH4NVXoDBJ/UEyaXnDJY3hNaKtmff9brZNZQ9Ai65kjKsj40p1/8/KIIU+Q1XleHihv+Daoz3Dv
	Bmg4by3VPhImSonSILroi7IO2k9MefrLGXeDpq5j1rq2wsfBOsqXCIhBl+DHiKtu3h5GULFE/ZU
	kcrAIPcqNzIZqE1M7js8Cflj5Nt2dX+Zie8RX9qw9FkaNx2OX6s8KWVdqykAd041KSgyva/tBcz
	75mbxLCVsWiJnZ4p6TgJVsTtHFIF+cbaXvPe5D77+iJ6K4opOzHCNzFnm0OA93NLZszQkwTrDmt
	PHqQiD1urCaSkAJDQorSqWmP2dlYj4aLQmT3VOjO4gcpjI2JEBI/WFNOc676qRu2I0r+2e0fXc0
	bqoaU7eloYj1xP9H/Sra6+BM5I9uSH4v1yFjsIk=
X-Received: by 2002:a17:907:7287:b0:c56:752e:9229 with SMTP id a640c23a62f3a-c56752e949dmr126108166b.20.1797417174364;
        Wed, 16 Dec 2026 02:32:54 -0800 (PST)
Received: from zephyr.guest.lc ([169.40.129.30])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b286d2sm1607006a12.17.2026.12.16.02.32.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:32:53 -0800 (PST)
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
	vkoul@kernel.org,
	neil.armstrong@linaro.org,
	mani@kernel.org,
	linux-phy@lists.infradead.org,
	jonathan@marek.ca,
	lumag@kernel.org,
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
Subject: [PATCH v3 2/3] dt-bindings: display/msm: Fix SC8180X DSI PHY selection
Date: Wed, 16 Dec 2026 13:32:42 +0300
Message-ID: <20261216103243.345527-3-admin@mswin.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216103243.345527-1-admin@mswin.me>
References: <20261216103243.345527-1-admin@mswin.me>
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

The SC8180X MDSS binding requires qcom,dsi-phy-7nm, which selects
v4.1 PLL and lane settings. Both PHYs are v4.0. With the v4.1 settings
the Huawei MateBook E Go LTE displays noise instead of a readable
image. Neither in-tree SC8180X board enables DSI: Qualcomm Primus and
Lenovo Flex 5G both use eDP.

Require the SC8180X PHY compatible and update both examples. The PHY
binding specifies the SM8150 fallback.

Fixes: fd5c9b3c99da ("dt-bindings: display/msm: describe MDSS on SC8180X")
Link: https://github.com/yhnu/op7t/blob/611f5f8640441eb3a9da8409017f96d5b84443bb/blu7t/op7-r70/arch/arm64/boot/dts/qcom/sdmshrike-sde.dtsi#L545-L583
Signed-off-by: Roman Linev <admin@mswin.me>
---
v3: Require the SoC-specific compatible instead of retaining the old
    value as deprecated. Explain the impact on existing boards.

An OpenAI coding assistant checked the in-tree users, prepared this
patch and message, and ran the host checks.

 .../devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml   | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml
index 00e82bdb..d4645c59 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml
@@ -78,7 +78,8 @@ patternProperties:
 
     properties:
       compatible:
-        const: qcom,dsi-phy-7nm
+        contains:
+          const: qcom,sc8180x-dsi-phy-7nm
 
 unevaluatedProperties: false
 
@@ -267,7 +268,8 @@ examples:
         };
 
         dsi0_phy: phy@ae94400 {
-            compatible = "qcom,dsi-phy-7nm";
+            compatible = "qcom,sc8180x-dsi-phy-7nm",
+                         "qcom,dsi-phy-7nm-8150";
             reg = <0x0ae94400 0x200>,
                   <0x0ae94600 0x280>,
                   <0x0ae94900 0x260>;
@@ -339,7 +341,8 @@ examples:
         };
 
         dsi1_phy: phy@ae96400 {
-            compatible = "qcom,dsi-phy-7nm";
+            compatible = "qcom,sc8180x-dsi-phy-7nm",
+                         "qcom,dsi-phy-7nm-8150";
             reg = <0x0ae96400 0x200>,
                   <0x0ae96600 0x280>,
                   <0x0ae96900 0x260>;
