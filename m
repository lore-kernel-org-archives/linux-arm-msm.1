Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140899;
	b=ugcozZ5xDUVKqBl4dmRrdAJP8jx5vKbIfvfVeJKGwWK2oSXADDTkB5VJp+Ug3+Sy0a1e
	 Ogt+CUFzK8bDf+ge+ySLX3/EPm6Gh3E5gqmR35Q4DDGafCfhEDg6ygvNQkbKllSJIk3jk
	 DQB+KRg1x+VjVb0e9/iNsrYHtK7o3DQe5w6wzZrBi5JvODfD8tIVAOBA0RO1adeiTHsxk
	 FeQ93oS4rJh1N7w0qGv4tvSqgaJCiBXn6hWeVPedHtNH0z6gsy52JgJSGuOqdmMs2/xop
	 ZGE2ra1dMA0f1+zIF+10sU2FkdMDFzdsySCgKwNP8yq77SKEcDFZOwByx1z0w3GvJVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=pR9rDP5Xidr0UyM1eFf7/PdAGH8GtcAx4LVdRZgYG6M=;
	b=Dsko5Pu55M9fH1N8U0M1twRkWfO7FIrOwDA8p5pN7jPQuikg3erFeuGZPfTz2YQeOU+5
	 87BdQ884K8i9cEMO+wEECJFjgSlBzRi1MrBiXuuFS0NR3FEVk6VMLih3x5nkajVEWPC61
	 ORc47YC7T5ocE+MIOlQLCdpjulhFTbtOWM1t/QlYq0pvvqp1P4qyNGnLmAUZa+E+WnMcH
	 qhlsImu0dErDiwU3AJxQz71xODSY0IIFW2HDDtFnwR34SFLtjMPcprLVS3diWExM6ooVA
	 SAy9rBqScPVtlDIpKmK7otQepoVxdKtkjJh4q2qK40Y905Sm1YSLsVvelI7nJTjuIVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b="qV/Ludj/";
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31273606A689
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 16:01:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31273606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=qV/Ludj/
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b88bc47e23so15413640a12.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 08:01:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1796140897; x=1796745697; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pR9rDP5Xidr0UyM1eFf7/PdAGH8GtcAx4LVdRZgYG6M=;
        b=qV/Ludj/n5tKlw1LghRhXwR6XrNaDbT+y8u482pwxBWFqbQBw3P0G6O0NnHYxhtHPo
         m5puSvfcwdKpMyRrj7aJjQFHoCp95lSOYv9aI+w7kfIZWMczYqwuAXHS23H+OYQGLTpR
         HNcfBEntIIJ6KNmvXnvvgA+TOkD2qrkhOsKYhwzXu8PQhFU+cDOjgicDGOEnS9dcZ9Fb
         bYyna0/7+ZQptg9EdNGfkKtuWP5sKJtQJtnSzQ75fIpp0bjDtG5pTSADqLflDRMyQy8B
         uiKv6hJUxOHZ6R25Z0UgIOF3vTjQkcUtfdMsHkOcE2NAHCkLZ0NIdupwjZpeps1OHOEK
         dxvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140897; x=1796745697;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pR9rDP5Xidr0UyM1eFf7/PdAGH8GtcAx4LVdRZgYG6M=;
        b=RO/YJJimPLyPDjjrp2xCfT9yvnmi8rqskMWAN4Fo2I8WEFY1k0uToKiJ2I6n1+JYi9
         /KTG4AOMSJupvH0Ue+SlPBjrAzw6KBq+kR0UmZ+0Kq5hLHIjxuzn5uyhhvLWxtAmmltl
         elEFlR2po5Lm4UlNtdcoUgHibYK82FUWAonVSdID+jePtHCOqrWbqOGB+TBWxjesjRrm
         GKqGlSAkh70ud0h3STCqunrzLMfaST3YSqXJoEu3dR+7PyGuF64tAnrbCGKJrJ0aKL3+
         tZNwkQPBki8KfFAMGT+9DFHj/ldX6xMRExZZ0wO5LOl/9UGhXbydaXRVww9RqwPXiHYN
         llSw==
X-Forwarded-Encrypted: i=1; AL+hErFLTz3cas84GsDFYoQauUvdoC21Zaj2M6HexabLHkqIydUJHHkQxKZQwmDUuSI1OW3Y+NuZzuGtyoJvxu/Y@vger.kernel.org
X-Gm-Message-State: APuU4Z9NBRte6bE58g+5fA/f0l6ZT0NCfZJz7cSPLQNCtqC73GkGYUK4
	KBfAXpcuNwsQ1LBZC8t5q189x6BgAx45dGA5bSFLNDRayEofM+ITGgTodgTAl98S1Ak=
X-Gm-Gg: AZFdTZeGkRnX8v+d0UhJTBvqGMot0dpgI5MeEHdh2wWBe2nqHm5DTiae5DOS9TDTuYy
	/Sg7+jL7I4DKTq4YGUvvt+2X8Bdq04J9SY4/lRisuIDjKaWRxjQwYVEGng1X/2cvvC/zMKGyuJR
	YTlqnj8uDv2mZEAOIL1KU6YCIIAAhDetUolSZ56VHcTMPH+tXoZ4FnHruIJ95xZyaxf/dF4KLxc
	yVrLfkz2ZJGQAz5rfOWipYEp4rC9vRX3SONxxn0LhgVxMJpBOTu5Ct0tBi9X1BVzGCZep2bfzyy
	L44XPzpCSXthf+xW4FN5yBLfPR5uCcJup3/2iiy0dnftRwQD+uBvUeuafbW9D4HgdqldA9AKphA
	yQ9X40H/avtWA+DQXYA0ODtwAjiRxpTgmP0sM5Tvg0yO+Jtt/YU0ejqx2LSs/AsQtOhpFxS6aKE
	imiVjotwVcxQETPUy+ARRjf3PUDdwTpcCTZq+Xpc1hrhgTkCDQjlhSSPbzx6WpD+y6uZ+IAK7XU
	yefF4+uwzqmAU5WtGYzlEYzwfVMO4C0QS0gA3hUsNPkZWMuqRMpEyA5J+v5r4MCDCy/RsCW93EA
	05rbkIapp5B1VdpGzX0GDgbHBavXWb42bGczpi+Icb/rRPaotUn7+y8wkhg2GTzZhKSN
X-Received: by 2002:a05:6402:4001:b0:6b7:a357:3761 with SMTP id 4fb4d7f45d1cf-6ba37ec0a9fmr27155826a12.31.1796140896558;
        Tue, 01 Dec 2026 08:01:36 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370e8ad0sm15395305a12.18.2026.12.01.08.01.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:01:36 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Tue, 01 Dec 2026 17:01:19 +0100
Subject: [PATCH v2 2/2] arm64: dts: qcom: sm8650: Fix swapped CSI*PHY &
 CSI*PHYTIMER clocks
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-sm8650-camss-clocks-v2-2-aa78a823751b@fairphone.com>
References: <20261201-sm8650-camss-clocks-v2-0-aa78a823751b@fairphone.com>
In-Reply-To: <20261201-sm8650-camss-clocks-v2-0-aa78a823751b@fairphone.com>
To: Bryan O'Donoghue <bod@kernel.org>, 
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796140894; l=1843;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=tSbYgEYxZBWeMO6AZMBEY4sZuSvK4h3xuBWp25b21lU=;
 b=P3JwKl1c4dDPAS3CqDw5xN9706uTdlbpPR5nNL35lT0Dc2fltaO45Zmx+AQMJ9Ao+qQ54Miq7
 LAEn8j37KEgB8YI0JRCoNBm6DPaN+EjefeRe/qoGULgZnxEwVCeXM7O
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

While CSI PHY 0 uses CSIPHY0_CLK for "csiphy0" and CSI0PHYTIMER_CLK for
"csiphy0_timer", the CSI PHYs 1-5 have those swapped around.

Fix this situation by swapping the clocks around to match.

Found by manual code review. Since in the current camss driver both
clocks get the same rate set, I don't expect any changes in behavior.

Fixes: e8560ac937d9 ("arm64: dts: qcom: sm8650: Add CAMSS device tree node")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
Not tested on a device.
---
 arch/arm64/boot/dts/qcom/sm8650.dtsi | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8650.dtsi b/arch/arm64/boot/dts/qcom/sm8650.dtsi
index 86fbb0fd6472..bb771c95c3bc 100644
--- a/arch/arm64/boot/dts/qcom/sm8650.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8650.dtsi
@@ -5492,16 +5492,16 @@ camss: isp@acb6000 {
 				 <&camcc CAM_CC_CSID_CLK>,
 				 <&camcc CAM_CC_CSIPHY0_CLK>,
 				 <&camcc CAM_CC_CSI0PHYTIMER_CLK>,
-				 <&camcc CAM_CC_CSI1PHYTIMER_CLK>,
 				 <&camcc CAM_CC_CSIPHY1_CLK>,
-				 <&camcc CAM_CC_CSI2PHYTIMER_CLK>,
+				 <&camcc CAM_CC_CSI1PHYTIMER_CLK>,
 				 <&camcc CAM_CC_CSIPHY2_CLK>,
-				 <&camcc CAM_CC_CSI3PHYTIMER_CLK>,
+				 <&camcc CAM_CC_CSI2PHYTIMER_CLK>,
 				 <&camcc CAM_CC_CSIPHY3_CLK>,
-				 <&camcc CAM_CC_CSI4PHYTIMER_CLK>,
+				 <&camcc CAM_CC_CSI3PHYTIMER_CLK>,
 				 <&camcc CAM_CC_CSIPHY4_CLK>,
-				 <&camcc CAM_CC_CSI5PHYTIMER_CLK>,
+				 <&camcc CAM_CC_CSI4PHYTIMER_CLK>,
 				 <&camcc CAM_CC_CSIPHY5_CLK>,
+				 <&camcc CAM_CC_CSI5PHYTIMER_CLK>,
 				 <&camcc CAM_CC_CSID_CSIPHY_RX_CLK>,
 				 <&gcc GCC_CAMERA_HF_AXI_CLK>,
 				 <&camcc CAM_CC_QDSS_DEBUG_XO_CLK>,

-- 
2.56.1

