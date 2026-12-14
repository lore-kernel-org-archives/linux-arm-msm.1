Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242597;
	b=Hhr+4THL1XO5qoEozIFX9KtdduYAwbva1CWNvthrkQEuKxTkyKB6s9un/A0DwZyq75l3
	 47hMl7p/cgGqf9mMODKWBjalV/B3csxfszJPCM8Mof8I0WW1fOka//Fh2OIBpKPJAzUi5
	 qRfAvVeP1XU5lxocELHEm5KT4Q+jsCzpZW0HQwx8CiSCaULWVAS4raMQ9l4pi0EPw3WHt
	 JAdEecrTuxRksMTAyg8gWLKfk4gGlwQKXaL3KS2TbcG6SjNst1SOLxU+0GS/dd9DtkzD6
	 3wVN3EUV6fY6tr1gjyns3bnuP4a9+ucAwShodZvlfeWkP8pmze7GM/PFl7jjIkvl+6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Nq5H3D0euCZbOqXD7Z9fPhPXwWstdtaDfGJwD5+ZOc4=;
	b=ER0wAJ5KcOCZrXb0HdaQrvNyWRh0MuqHIpKPw6Uw54C8xCuyAFsq/aJgt4pX770t3HvE
	 LpzppIWSN7Bq27m3UmtxVFPqr81HZQoEarQ/MjvLgqQzOnb43sikvXijbulgh7d5agRl0
	 2pOmSP/iheLH1OPslh29557qImCqD52h707zmH6mhMxqRq7EXL5Mqjat3bZSJ4su6sop/
	 lPhJ4WRLDgwvtsdan62e9t6YaCN2mpKyLx80PlIvhbtNmrqS3P7xS3aCdwXCSZl0vYIc3
	 YHHGRjKBCpNY4tapunqKjrzVsV3eZbAenOBj3eQ2Uei9IRax+MFsp8lCHpMWpRkXxrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d+vjhQ0H;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A425A606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 10:03:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A425A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d+vjhQ0H
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3874cf7625cso3518122eec.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 02:03:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797242596; x=1797847396; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nq5H3D0euCZbOqXD7Z9fPhPXwWstdtaDfGJwD5+ZOc4=;
        b=d+vjhQ0HqSA3uftcBwT8FOpiUtl1s1gPab6a/3Ruxt5AZNDJ4sVh9B7W0KGE3Xqg9e
         ym5YrczEvs3BQ3Mtt3MtXGmlaVODaawcvhmTGKWXs25o7oF1ok5l/vXSsdFghQsT++nG
         bGYBIWA61ZgoFOgxfSqi7CH9dHBelGzUYYXTFIXqV8fXH3srNbtc5DfZKRPrhaCx4nXc
         OrJC2kMDLxiBar/4eFvPu+y8eY4lpkSsVQuPgrJm1HYzjKQ+ce9bNDtIbg+GfWFYBY3b
         rNZ2Lk1Chf0j+Lvxomia6wjgo01iN5HBgkHXbe7rv0tRAYCNP6QFca7sW5Dd4205y6IO
         5FOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242596; x=1797847396;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nq5H3D0euCZbOqXD7Z9fPhPXwWstdtaDfGJwD5+ZOc4=;
        b=lYc1Rxom/59SUWIy4Ma5+2rmqiXi8HH2C+J7n/kO9FNRL5zQZOR9aQtw8cYV60kGym
         KMhl6Xs7oPWgfeJWxDtKphMsosEiFn//oOI4Lbno89MqdgXnCVHDBLlG8khB84DecjEY
         3qJlDNyNh+tatmjBflbIjhEkaen+qwSTJtMvoBy9kCFMsQ3YmXx6pHhsr7rVb5Xv+4+M
         /8ej3uyFP1ZP/oCLHfW6uNsZaCbSlLSar+7j56NpGfZB9SUdrOiKn0VIJJ9fdN3CXYiR
         Uz1ysygrHN/v+Pd5xKFnLqz+92+IGQslXZFtpZBXQUrV7+4XB1UdlcS214Wq0yustocA
         iAGQ==
X-Gm-Message-State: AB4q+uG0588IRiWFpzqk2Y/b2MuVVZ08UN9CTyrwlXBVvPpVmoq4kjb5
	uJfzfKJMOlHB4xgnM99J6WFTUXfo4G4gn6wJKHQ5/VRA2E0F7+lTGDUK
X-Gm-Gg: AZFdTZdO5n059N6bi13E5hFTaJPwRKfGo5lr37VPHn9qfEZy/1mQtdqDWCsmQWKKjDr
	2E4L5s2WayrjnS83+rKcfnN1XEu7BkuUF7qor6ZsIjPeclQLUPGJ1cnHde+nvCw+9EkpQK1Kj3A
	oO8WAm0ZkM1GJG+mWyQdm+ONT595wY7GAD5Ku6x48k3Ol1SbNKojWqdyrBrm0oAb8PaPYvcKJXd
	YpGKz2tt5v+sMxiTlwN14I9rjY0XRFskXcYKW2vLf+tkKV3Bw46jAjgIqPhmZ2ywqdy4HUrFGud
	sbVxLLxDBN+4XDiC6OKETVvzoZwJt/PTx+hR+EKXvGXCQHBobfZdbWtIqhlRJ6x2kl59Ue2wN2a
	0CSza/imiAHhflmCsdzLrqrZFPhG/3GKXppe0Uq46l3kWUNqzI14bHl5z255SYvm5tfXif5LMcV
	BxRlO7kxQ/qhvsNbMArvigOQSL50ixvL36P5aFL9i6uSgoetK0IND+vi0LcAa65vKFf4zGqcyOr
	vKvTdNaRovehBgCROWLgQ8OoyDPF9PuMiuoEGdsa8I+2v6ssjBXQi7MwrMbyM2BA8wymNcOjVc4
	eeSdj9jjyYqwZdALkeGrDr1E/GhxIefpFpbpNEjiZoomiaDJhoWXtlyXJZUKD6slQzZVSLl/1Xu
	qKccv
X-Received: by 2002:a05:7300:231c:b0:385:3595:5e87 with SMTP id 5a478bee46e88-389fc944554mr6790068eec.16.1797242595652;
        Mon, 14 Dec 2026 02:03:15 -0800 (PST)
Received: from localhost.localdomain (SODfx-101p7-110.ppp11.odn.ad.jp. [210.237.238.110])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f6b3385bsm26871997eec.0.2026.12.14.02.03.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:03:15 -0800 (PST)
From: ShiTou Hong <redstone.dcity@gmail.com>
X-Google-Original-From: ShiTou Hong <dc_redstone@outlook.com>
To: andersson@kernel.org,
	konradybcio@kernel.org,
	conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	ShiTou Hong <dc_redstone@outlook.com>
Subject: [PATCH RESEND v3 6/6] arm64: dts: qcom: sm8250-hdk: Add PM8150b LEDs
Date: Mon, 14 Dec 2026 18:02:25 +0800
Message-ID: <20261214100225.2115624-7-dc_redstone@outlook.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214100225.2115624-1-dc_redstone@outlook.com>
References: <20261214100225.2115624-1-dc_redstone@outlook.com>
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

There are 2 LEDs controlled by PM8150b on sm8250-hdk
which are not added in the dts file.
The LED1 is for heartbeat indicator,
the LED2 is for wifi activity.

Enable the LED controller of PM8150b,
add the LED nodes with proper triggers into it.

Signed-off-by: ShiTou Hong <dc_redstone@outlook.com>
---
 arch/arm64/boot/dts/qcom/sm8250-hdk.dts | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8250-hdk.dts b/arch/arm64/boot/dts/qcom/sm8250-hdk.dts
index f25447f1d..58b58fca4 100644
--- a/arch/arm64/boot/dts/qcom/sm8250-hdk.dts
+++ b/arch/arm64/boot/dts/qcom/sm8250-hdk.dts
@@ -7,6 +7,7 @@
 
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 #include <dt-bindings/usb/pd.h>
+#include <dt-bindings/leds/common.h>
 #include "sm8250.dtsi"
 #include "pm8150.dtsi"
 #include "pm8150b.dtsi"
@@ -618,6 +619,24 @@ &pcie2_phy {
 	status = "okay";
 };
 
+&pm8150b_lpg {
+	status = "okay";
+
+	led@1 {
+		reg = <1>;
+		function = LED_FUNCTION_HEARTBEAT;
+		color = <LED_COLOR_ID_GREEN>;
+		linux,default-trigger = "heartbeat";
+	};
+
+	led@2 {
+		reg = <2>;
+		function = LED_FUNCTION_WLAN;
+		color = <LED_COLOR_ID_RED>;
+		linux,default-trigger = "phy0tx";
+	};
+};
+
 &pm8150b_typec {
 	status = "okay";
 
-- 
2.47.3

