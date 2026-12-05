Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796474396;
	b=wo3ER6g59RtPVD2quOIR+5Y8Mx9PNL4GhAcR4Jb2BUyUn/fhcFPFTkjDW9qAOeiN5NVR
	 Fj8K+dDoov6Vnydt3KWWJyfSRqjjPjik2Ok3lsUDOqR2ouqq5sEiKCjk97Lsg6nfKrvv1
	 aDXO/zvkUPedWxm/srMebQMMrmhUEKYgwIIYyOca5lRW1jr54ePHHPBfIomLs9FLZcKW8
	 f+pmL00Ye6QI8Y0CU32dJnGCcKtKNu+VEbgJAezSwqnJZwUlBVdls7Wm1/goJliOZb9X6
	 LxBLlF7XmBuostC7DG/jURnX5tYZjmYVD5Kes6dxKb6fJG093LzDtvMDgRz8bKoE6Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796474396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JPUs2L2zf4egwLQ/XMQx7X2wVl/+/xAh6ttMjwEgoX8=;
	b=2qbvlJpaIAo6D4F/H2B6BeR6tpzgvIQ2x161t4/rZoIIqCrqh5cGIXGF6+9rQP/U1WOQ
	 /DoJNTB29asH/wZPezHA0h1pm8+Xo793lF4o1MSFAh9YzsMM6QmhOwZiIwxC/Nm7cOVX6
	 n7p3Ffe8SPseMaTMiTDhJJK2MDIkr9dKzE2L4pmXNorK+WAQYxKx036XVVXx2T1mMhSAW
	 btPQ4AfFhlMoUfmY4Wwl3wSfdCstrm5ghffb8+/W8X4b0ydmmM5xaB9qMDpaE5SIJtLb5
	 klES/XG7PnLneb3LpVkkqsIZL9EcC4u1gA+/NO5Psia91WK5kRL9sIWj8khnaVqbJuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FrUk8ozk;
	arc=none smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FB74606A32F
	for <linux-arm-msm@vger.kernel.org>; Sat,  5 Dec 2026 12:39:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FB74606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FrUk8ozk
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3ae22dcfdc3so15097661fa.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 04:39:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796474393; x=1797079193; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JPUs2L2zf4egwLQ/XMQx7X2wVl/+/xAh6ttMjwEgoX8=;
        b=FrUk8ozkyZHo+tjysbBHvDq0maB6ZyiT4FEy3p2+Rz+gOtucC5QQiusCK7kGIwam/g
         hHfxx7DIdOZJ7TFKwMohQyYhA4GmppZ4gExi/EebVNgU3RpPV9F7epr8jUBgXTj5C2Jb
         o5cvGtGM7z1TwEhMdASmfnYtAbsMTWyyE9jiuAmQUaqzsdIlC1O9cbTLv9d0QRMpwPeG
         GrJUauuwqgDn8kXq6ZFs/J6t9nBGhAXeChX5Rr8tSVa7W/Pc+ciuhfL+9yps/EDXX6iq
         YBvs0DicmDpsNd7s9232bXTAONX+LzmB61ZtnNfR+ZD9uybYIxTzd/2wj9wviX684P9m
         eSyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796474393; x=1797079193;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JPUs2L2zf4egwLQ/XMQx7X2wVl/+/xAh6ttMjwEgoX8=;
        b=cZEonBxi7oyR6QwKSyDNzo/I3CJaamZ+9zniqY9JecYkxhuVHo2p+5wp6JkUfHXW5a
         SaaXhKwA7mta/PeipZACIlmXfAHyKfYB8zBZEUCBXbO7+1ujWgSV2WcnZAfyZkFzJS4V
         Gcfl0gLtkPwvp6ttsEHYpqDR+l63KFLZjKM1E0V2YvMtIcIvhkzRLkcpPAqWeYMj4HDS
         Yn4rRzgDZv2KDMdcT0BggF0oYT4yibnlw1EHBqZKufvPuo3pTRP2BipWGI9UCg8Si1dm
         alHVOudrkW/XwN3NbOXOgXo7FtddGHXtO3icg5O8jGhLi/W/IbTccdXZLbGx4O9M74H+
         7jrQ==
X-Forwarded-Encrypted: i=1; AL+hErHxzTE9qCdwcJeJecoDX0oalVCl5SImXRNxivVMsQtEI/NWHkoD8O4SYIeuSibagiMVHwjAvDYKghaPMGbb@vger.kernel.org
X-Gm-Message-State: AB4q+uFXvYuqw/8VZjmMRjA4UWXTgHL2/Fo1wRhZLR5lmayuKslOJ7nt
	UtOkHR6gRnVO6Lo4fcMj005YcAEJsGs2J0oJxiCclRDe2jKqObGQrKKj
X-Gm-Gg: AZFdTZfTkq7hPGAmP3Zuhm4P+KonbAqfMiaXbG3D4u6KOVSBzFlKOS3e8Y5T5cURG3l
	3OoPvM5MF71+JDH/eojjrlzqk5dxEyvsaQbO4NeFZwoEVi0HOFUKttDjoviihrBJx2xL0DhXSEM
	mCc/ulUByVijbPOW98dNx0icgW1Ae9Oja4wRdBhcdShY3jCTus28Fq9PXa2S9j9fks9RF6Cg8Ie
	1YWFgQT69kunaShMKjM+psOGCqo1vkIZoh/S1xFUOFmSYwU6ztwtCAjY4AnMVnW4fOjkGuRbuI7
	0hUMemAonGm3MMjv955pTyAqSAwx9SfFO1k5MA4m215Ynivn1LPS90RZcos6JqTTOP5lV2f4+XU
	lI5YG6nZafUJmJ7pwww/7I/CbwRKB55KgWBn64GRrVCuM+IjR1rYBGZDb/KyGyG6KMoFpyjfzSE
	3TdVB7lyaUSyAoLbNuv1M/MVaxH/2qHKtbM49+wd3WmhuaBJGA0DJfZXOBCIVOoRA2Ad+6h+N0Q
	124i/YauXxqDR6KcQfpUr3FmDeMAXy4EfTVthZbTZXxshnO48znKMfSuN5LXY5cpgzlXAn/dpRd
	dIBi1oE0xo+SqQB3bamnd4EjG70vh86i5nQQuHbHiHzoRXKDQEYLFU4XTwWs6EXNN0mfG1SC1qS
	ItagcSb0Btqwghc6aj7AYVw9o0ZmbgIHkrcftcVrdDuV8OB0NFdgyxw60ozGJVcMzxdGqcNf4Hk
	5K9hIzhfXQs4m/WWJA6c7HypUWEcLL+fs=
X-Received: by 2002:a05:6512:a86:b0:5c3:8280:3da7 with SMTP id 2adb3069b0e04-5c3861aa356mr1184544e87.63.1796474393170;
        Sat, 05 Dec 2026 04:39:53 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384aa5564sm1441973e87.74.2026.12.05.04.39.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 04:39:52 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Richard Acayan <mailingradian@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH] arm64: dts: qcom: sdm670: Mark the ADSP FastRPC node as non-secure
Date: Sat,  5 Dec 2026 14:39:47 +0200
Message-ID: <20261205123947.1063981-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The ADSP FastRPC node lacks qcom,non-secure-domain, so the fastrpc
driver treats the ADSP as a secure domain and creates only
/dev/fastrpc-adsp-secure. Userspace expects /dev/fastrpc-adsp:
hexagonrpcd, which serves files to the ADSP's root and sensors PDs,
opens it, so on SDM670 it fails to start unless the device is linked by
hand. Without hexagonrpcd the sensors PD stalls and the ADSP restarts
about 40 seconds after every start.

Mark the domain as non-secure, as SDM845 and most other Qualcomm SoCs do
for the ADSP, so that /dev/fastrpc-adsp is created.

Tested on the Xiaomi Mi 9 SE (SDM712, which uses sdm670.dtsi):
/dev/fastrpc-adsp appears, hexagonrpcd attaches to the root and sensors
PDs, and the ADSP keeps running.

Fixes: 2334f8419168 ("arm64: dts: qcom: sdm670: add adsp")
Signed-off-by: Andrey Derkach <gabin278@gmail.com>
---
Commit 6b032524be16 ("arm64: dts: qcom: sm8750: mark the ADSP fastrpc
node as non-secure") in the qcom tree makes the same change for SM8750.

 arch/arm64/boot/dts/qcom/sdm670.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm670.dtsi b/arch/arm64/boot/dts/qcom/sdm670.dtsi
index 1df63c38cf87..a03f44c53871 100644
--- a/arch/arm64/boot/dts/qcom/sdm670.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm670.dtsi
@@ -2735,6 +2735,7 @@ q6routing: routing {
 				fastrpc {
 					compatible = "qcom,fastrpc";
 					qcom,glink-channels = "fastrpcglink-apps-dsp";
+					qcom,non-secure-domain;
 					label = "adsp";
 					#address-cells = <1>;
 					#size-cells = <0>;

base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.53.0

