Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912492;
	b=aogP/0imtpUe2AqXaxfDE4bLxavAP/cJI9WR8KXQ5LkaaBFS+P+OUb2tYr+40IL4q1Qm
	 Mv37WK7hUJ5tOs1Z5Vmgv0ToAlF0PkunLVJ13fEsQ/byD4Dx279ZYwMPcRxGPX05LQSK2
	 D6tx3eAeikLQwAyLwz4x9B1I3pdGwvJ7amRY6qmXnkdKsvRdO6JjTnTHQzZeiJbYijT59
	 Pm7NhPeDQKbIZwxUm7Gx3DqO0USxUwEwLJd5pQlfDJXrtO33n6Z7Wa4RcKXbY574wiBAT
	 EEIi17Vw2AsP0UXFk1XHa5WTCZbG9DbGMXXlcJfl3q/xVxCzQBSmMXy+xSaYej0ip/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=tZmjGJEXctPQioUz5HNHMEpqPgMmW+AxTwrXG0KCNPw=;
	b=Pxfbj0k26J13ibdiCvhpT4/7MO7Snm1PxzJETMry0chRXZ47F2q3XiiHbaiNjdANOTMY
	 wQrMgXIxzHlXVzi03Zz8Ca2TguLagBBg1s7QrMji0WBT50mNQPj+fNZUYeuiJRw2yKvWn
	 eYJMcUYbGKXSpYQHQ5HSc1u46JqSXknsTPuoozBI3E85sZwnkKQMfyk6FqasPXniPCjPE
	 iahZlsfyUu/ad/y2V1bmdPlKMufDlkMLFu2L0wNycFzHZDZUx/sGXSWNRgpSZNCjI3ir2
	 Uv+ujXKPdEc+bm9dhoQgS0m04YhyKhmYaysOYkFXqPxsNWmPhk4fjPcJDJWpIaRgb9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ujUDTfA6;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C7E1606A6A4
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:21:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C7E1606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ujUDTfA6
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc0b273d2dso17141915e9.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 06:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912490; x=1797517290; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tZmjGJEXctPQioUz5HNHMEpqPgMmW+AxTwrXG0KCNPw=;
        b=ujUDTfA69pdC0wCqswyi4PrsZ3dXV6jb3r40eiyDbeYQcAiRyeYaj95Vt4fv9sBdb+
         mZ5OT/LL2ZWcQ+5r8oUzys3AJu4R0erKyjRbdk7BLh9xFn0qzI5AsOSdLLGLJ1i4FL0h
         aiCVFUJOb8oAkRPhIs0Zve+/NcwBRqZfdjHM0y2DpsRdcODzLdG+VyKndUFCfZwOCBms
         tNO8sNRV/C5sZAKV6Rsc5u3JMTVLvryMpjRty4jCSPiEQrmViqK0Os3JY/QUd440vgrE
         bfC0A8AnJvSrP6H5UKOYTcWS5uL9lW2yR6em42eBgEgqsO4jaw5nxx0VDqmz1MVzila5
         Df7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912490; x=1797517290;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tZmjGJEXctPQioUz5HNHMEpqPgMmW+AxTwrXG0KCNPw=;
        b=cWJD7AJcjC7CvitGaJ/DvoEOzInaw/JrRKdrKoLSHjTFIm1KcJD5Uu0k5h54aUFcoB
         cal0g25n0r6VuKw8VF6ewSx5+xJI9lTatOuNVprrHQ/9Nt4+Dh7Xknv72ZkhrXl2AIss
         hu0vNJMY0HpcyIneb2fKxht9fZJKz0q+iVXZ5nlnk+NrE37OPGv2gfjakUJxhVcoCSIC
         9wMYMwMfTKu8WDcaWxX8ynt2V482ipQtfuvwJAwn01WmaQfgO5WVw2Nh0uJV+qQ/QoS0
         UxsvRcvFnJx13ZSIgeNFmpvUo3JMOFwhnqRsYrVEyynhsGONAxOHiO2PEmYCub2HL9YK
         ltSg==
X-Gm-Message-State: APuU4Z8tx6qOpzEBHJsZX5F9eXj48NzLp5jeJOsTx33mzBD9hPfXdOha
	O/479p2os68FqIVhD4YIaO0WIULGaR4XBn4Qsmf8GUKmYmLCEFCiJjEo
X-Gm-Gg: AZFdTZdjbZ0lA/I06nxNWYrlVQ5xguZf7+75axSoFcLBdsNSrP/dvWHTimogSmIr2oY
	3G6g5Cbe0w9as7MGautRdpXTXbWIft8q2XqIuu/LxcrhveaTMCkKED8eAciHA38GTVfP+hNyl8i
	xUOGBSmtJcm09f9Dg8e77+zZ+pstDohDsFf5TH/0Y5z6MWJB1lu1cMwdEf+fj86hh0Mtt2DKP9x
	GVr39TL5EDhdXaj/jratOScF0baQHIt+/uEXLtOT3TY6CpzX7zZKIi+kQ0sBU/vtQWHfSFlpAxk
	AhV2eUDBVuFDJ41DjV7uYPaity4Oe8xDE2gUDeEplVCK1Hdie8jAXY5F/shQbBpEdPmaq4t2yd1
	dRJkL/jdyYXl08V8Xb6+Bhc73Rd1hhaAGPus89Qie51dwqQepx5A5XDWTBM+W+x3ZrWAmacwnwB
	w3PuHg57rLTpOkGnPCnvv4vovfgTxdDSAX9tBH9tsElOsJRTRyjgwsc/I6pJPWWNy5M4bZGGvN0
	QET5UaKsUvxg/mSn0/1gxuGTrZRuWAstlvtkB4xjw6lrPyWJwPp8KfJsHGSPWpXH5o9zK2J24Wh
	/KLM6ZT/LzoV+5cZJd+vODiMraXe+qXRmXnhEroL5boXQfeJ4Yzg7v671jQxoIaKiRbrWEuyhrS
	L
X-Received: by 2002:a05:600c:64c7:b0:4bc:2368:13b8 with SMTP id 5b1f17b1804b1-4bc236841c1mr18000115e9.29.1796912489804;
        Thu, 10 Dec 2026 06:21:29 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:29 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:44 +0000
Subject: [PATCH v5 04/10] dt-bindings: phy: qcom,usb-snps-femto-v2: Add
 Halliday HS PHY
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
Message-Id: <20261210-halliday-dts-v5-4-43cdd5b695dd@gmail.com>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
In-Reply-To: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-crypto@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=961;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=nq2I76WtSoyzNXWSnUp5g1XlpOyHpW4jDegy1F7Qxn8=;
 b=eHYWjTX+KUiaqBeoRH7P+Z+dHoc4SlCalMmJsRHT0wgN+4gLJkUgduvs3fAxRWQkDbPA5bk2T
 SJXMlmXhE/6DbBI1YAb/ZrlSenYwhugRyxPvtCclFlxdn1W8adADULo
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the Synopsys femto USB high-speed PHY on the Qualcomm Halliday
SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml b/Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml
index db00f5a99d80..0832f7c6ccac 100644
--- a/Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,usb-snps-femto-v2.yaml
@@ -24,6 +24,7 @@ properties:
           - const: qcom,usb-snps-hs-5nm-phy
       - items:
           - enum:
+              - qcom,halliday-usb-hs-phy
               - qcom,qcs8300-usb-hs-phy
               - qcom,qdu1000-usb-hs-phy
               - qcom,sc7280-usb-hs-phy

-- 
2.56.1

