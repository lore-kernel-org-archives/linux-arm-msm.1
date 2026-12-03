Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326035;
	b=xUYA7keHgBB7p4oLwM6198wUGrEke0uO/GTiJasC6njs0GcN8cD4yxxnncRsyZp/wwtz
	 DK5JIAEhADQYSFjUdbh8K7Rz5o6Cwp8kzHjy3Wp+lX9tjop1MxocKZIAZQTh3UaK4xZ1k
	 SmXt7mgK4xVvoC/c5OuIbMZPH0rbOuCddTgscoM+LUTnQYjR2P9j229WB/j/hjxDuXEYQ
	 xa4EGzt1zrJXa7inRd/I6mbbu36rE3r73yT67d/PuyTjPA/t9Qb1ostAP4mrRmaYYwb8N
	 kwxDNOlK55gHefj/dfGAuegQXkjzwKjseL5YiX7c1ZsFPTVfkQMbwXDBO6vv9z9u2/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gKYUxN40FlHem07Lw9/4L8aHtziZdirArrgFBMED2dk=;
	b=tuM8e9e8AAWH3g5HVOtJ3Fedf06KVrym0Uc0OPwZkO/fss2B9vzzaAEmoMLsZJzdp9NV
	 CGQFP64kxOwfbc00P32TNbWcKBqzLGE91PoVl3yYjVU6ZoCQzbEVnHHQw9mk9wAW6Xss8
	 HCDgWUDjq0JaId/om4N/99Em/pzib6yeuf/V9P4799n+MbCJC/tzuyBqeF3Y4kk+WPINS
	 Q1iFirylgyCU8cn3ivcY6a+e9BO8GmMXc8JWPhM1RIkeq2sR+sAoxdnDyPS8nzx1T0QpM
	 0P3DRa4upWnVRWevYWZ93ngGkDY5cXAFPbrLEXp4TCLJhiFbWzYz69WtyoKbcGG3vRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="sBSZZo/A";
	arc=none smtp.remote-ip=209.85.167.179
Received: from mail-oi1-f179.google.com (mail-oi1-f179.google.com [209.85.167.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BAC3606A6A0
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 19:27:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BAC3606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sBSZZo/A
Received: by mail-oi1-f179.google.com with SMTP id 5614622812f47-4a451915d8aso146289b6e.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 11:27:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796326033; x=1796930833; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gKYUxN40FlHem07Lw9/4L8aHtziZdirArrgFBMED2dk=;
        b=sBSZZo/A2xGyVNklEA+fYke7U8g5Sxjw3F7HvEQj4tocHZeQlmW249tWfUxHnOL7kE
         yFmno92fTUZ93CFJJihoyhuQm7WxqYaOhGRkZS+NibKGkBpJX2o0jHvp7/4RTn/eeG3D
         w8DGdO4hc8jyV7ec8IKg+T1vHWtEX2eiP5rdlqRaky4Rl3Hm5npBosAQ6CY1o1Ng8xqM
         bqZkK7n5+a4AwO4RCIlLiOgn9ns1NRax+CD7AsxxoYVJSoHBTAvzCyKhHpYsmNpKWAdH
         XkoS3Fp1GiB8qKp8zJFKyT6AChMBIlQYUF/AQKpKaVzNRBWTXuWifhhRbsGok/UjgCms
         v2gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326033; x=1796930833;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gKYUxN40FlHem07Lw9/4L8aHtziZdirArrgFBMED2dk=;
        b=vRe6o8FjcscIzF9kLoAzEguRsRJYW74n8YsFE8GD+m06JSM5xxoSPHvrp9OKRMT7y7
         SeHbQlN46NwjrtoEG3J7QNCRBLJt2fEHIVYKqERIWZyziB2dwmIEKNHXCzy/l3smrk3+
         GhBG8mLiRNw7/YEykEzaGmQ8wjlKPhm7HAM9NVr4sKAeiQlZWnoNlNsZkb8HJelLTwv/
         QBJimgeLN+8xMBw8F59UmatEA/LchJD6bk61+CsxCTC6JE/MDKldP8uUOU0qvKhS/+qc
         B0oV0PEgDgvDbp9RKAJ8w2syBsFw8JF4jWSAi8S34Rzb/C1KoWIW9ZMS5Cj2WA2IrFM2
         kSPw==
X-Forwarded-Encrypted: i=1; AL+hErFQzOm/1YGsON13he7Rx4Dz8xsqW7DCTxejpn6ND3J3Wc/np4TlodM8LEFmggprssl4VBajd7OUP6QzVnfE@vger.kernel.org
X-Gm-Message-State: APuU4Z/Eqxu/YQY4WYfpLozqRiFo/8bMUbLxYt9Wg8UeH88+LTGtOeUJ
	4haZMzaVr1Q+ccTSUqHy42f6GCorCLu7RIpUqyznOLK/yFEXV/8cC3GV
X-Gm-Gg: AZFdTZcAU+BTFelEdhZFUInd5HIJ6/yFYXTKoiewtHaj+b4KqzEZhZcQAjuhMm3LODh
	oXWR3AwGXjdkurLIaqLSKajBR1kE9Q5KIhI7PSjO8pjr4YaQ4SN22lzl/B371md9UW6BsTLEj1J
	/maowr/9K0xpNhoz6eN1t44QqQIqJfNmuMyCz2rfIGHTGJGPc1T+4o+pTR3IfJxqa0uvYcC5imT
	y7Z5V36elLxPbuqYq+tKAd0L1p4ogcFJdob2R6PgitrVhCpVR98CTQ1Va+hg+yrjxasJ6NkHMWC
	mhKrhxqx1rmRx4cbhyn5SAvsTEcGJVuq0MA7VJs4hkm4P95bJOPnp7TY9Ngt0uaDUjhoqOrbQGS
	nzmt1eq+oRzY91XKpb+iXcZzXxkVCjMmD82rac2GXebYUxR1E1JINqtwNRJPtkWHD00/6Z1eQre
	aPk1ZbFNvSwK7kHFEi0C+/OtUa69ZZw3DHsUeXO9UCpXn8qVculFEPkFsRZMp4Y2aGQczcgXXRt
	xbWFTJ0gZgERa2FwMUWvr3hs7K1YyMkYTyKVw514s0VZbrXcS2Zk8CxzmoO8B6vifAkZtqgGX+p
	CDz0JTxqoArNnFoJz2qbtLZ6gQ==
X-Received: by 2002:a05:6808:4f23:b0:4d6:9153:2965 with SMTP id 5614622812f47-57a0a50d421mr45850533b6e.54.1796326033155;
        Thu, 03 Dec 2026 11:27:13 -0800 (PST)
Received: from jeffmr ([173.31.177.155])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a31928e6dsm33062828b6e.2.2026.12.03.11.27.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:27:12 -0800 (PST)
From: Jeff Roach <jeff.roach0@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 1/2] dt-bindings: arm: qcom: Add HP OmniBook X 16-cp1
Date: Thu,  3 Dec 2026 13:25:49 -0600
Message-ID: <20261203192550.1426401-2-jeff.roach0@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261203192550.1426401-1-jeff.roach0@gmail.com>
References: <20261203192550.1426401-1-jeff.roach0@gmail.com>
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

Document the HP OmniBook X 16-cp1 laptop, based on the Qualcomm Mahua
(Snapdragon X2 Elite, 12 cores) SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Jeff Roach <jeff.roach0@gmail.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index badf99e92d..ca13205022 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -213,6 +213,7 @@ properties:
 
       - items:
           - enum:
+              - hp,omnibook-x16-cp1
               - microsoft,surface-laptop-8-13p8
               - qcom,mahua-crd
               - qcom,mahua-qcb
-- 
2.55.0

