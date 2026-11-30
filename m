Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062774;
	b=tFugnYMdV7CwKWOeo/eOEG9rglwrcrr37VXYM8EU3nL8X/B4bBGR+ez1q2Zm9lbRFp+M
	 FKY1DZhewFWzLvdFGwa9BMdVHfI6ySeNnMXJuA08gPiAn5LmSx4MbdrwnfsORPLU7ZxwP
	 prqMjKTy9foGCMkkb2DGjtp3eRXi0Krrfm4d6y8LeC3SxaD5u8AyEKyO1rRn/bzn5HX9J
	 d6xVT/S2Rc+fgANiUOdULtivS9O/D1e13bh6dZqrGs8T38IlQIILvYY/bU9snEcX4uFEj
	 c7luD5I+2HrvsSHu1aJeCQnQla4nHy/DdZ63udDw00tEOKpUuoFhIldrwKCg+j31Yzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062774;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=pFopYLWoYLpDCLUz4EDYM4IFdCJYVRfNkJ5YrUSZwgE=;
	b=CRGJIbAPTgEArxwTqUZEdMkmL8x+QGn7ELeOaHuA2N/MC4qLTUyv76ucOwnToHz0VJOM
	 WabH9OwMnuB7nCD9KGH3o16agkIfJq52tGq+SpS7FiQIsNIcipuaRGjn/nlRvL7CRDRdm
	 kMKpgYi1tsQlPvv2u5wimoG3mBrDRuO6+XnihhYIzJWU/p5FxJgu11Hmz11Doz0GV7F2z
	 Dxsn2mICSCY1Lhxw29jiaeDZ5rcjYLDsR8ISzQiB2bR5ObAaKQ7P4+wVLt7Ae2zo1iA2G
	 Ec77bFO+8CTOd479wyCSoomQjko4xD287wuGGtKcLJddDWoh3Uy+wlb3Ax8d1iV2q6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=FlDXySWf;
	arc=none smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40BDE606A688
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 18:19:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40BDE606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=FlDXySWf
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com [209.85.128.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id CC3053F920
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 18:19:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1796062766;
	bh=pFopYLWoYLpDCLUz4EDYM4IFdCJYVRfNkJ5YrUSZwgE=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc;
	b=FlDXySWf/NKIxzqQsUjUoGppeWUnzoI+YsYzMQcXfYkRjy1e4/TxyvthO5ewbNlqn
	 GVXzoAodOC6rHi9PD+LaAy7jmpV9kYkjE/eiN9gDAQsbAc9PEa0xEMynb4e6qWFPP3
	 sQV5ito4SH/Uryqs8D+XrYeYslTT/8ep+/3M0DqCN9o/ISgvNPPtQBAxoWncs56psA
	 1jlCfLnS9X2DYOE687pYmgfV94yaMpZp1HHHTTjjDx30+PlTcF+vSTmwLEbQ90xGJG
	 3WvymDHDdi0Mp2Sq879YT1WVduKABdECIn6UBVj7cclhjkIgm/U+Ayq4FZhE+AqJUm
	 zKzzL5Xu5rGHa0Z2btgTBftaDGeaLgyNGyICRrTFEaHZ3hPNNCG8bTeoy+fJcBBhPw
	 4gfPjqlip7hzt7pXOUAGEu/F0va7TBQzzvkU3b9UfX73zH4J7FqLvArKk6CO2a+a4N
	 YV8A1bOJkUEZi3br4GbKJNcGIR4uItVkixeprg1dhC3CDczGCpaemgF+5yH/Y8wlF7
	 jv9erq6F91SzpJCe4Xw6zbGClEdHeJBU9eujSUY5LHPWxtVfKArKaE62rchmM1QnzV
	 LeZ+r2t/n7pgRre8rqut3DLr8ID/pi3f+IUSsIERH02sCRO5XiqSP1FiwEr052Rf9A
	 cj+o5PPj/DguUvhC9TkOyb+w=
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4a1fdde384cso78624245e9.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 10:19:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062766; x=1796667566;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pFopYLWoYLpDCLUz4EDYM4IFdCJYVRfNkJ5YrUSZwgE=;
        b=WJS0zuBO4PEJaQsAN+1DTmqrB0qdD6U7oeep+6pXY/s6xZrz6uZNE0ZV7gbPeLkvQs
         MzxyeiKFa48jcupKnLexpOULn6RC06ImOG+QtohTBo06ffENtIzkCihdmpky1vTFuvxF
         pnPYOBtICYrTiFsy6+unUC+lN5ir2xsEKT4F6YSJ+/NVDapCuFZZoo347Ig4TWaUTNYE
         uvVmiGTqZ+PuIEgQVsbfjCIW8nbDtcurhMaPFOSm8FkzwunfCI+zeItHeGa4rWEKGoR3
         1t9wxZhgtnDH9/5sLJugx3xdjknzJ9PtLKTy7xRNUhFw8JtVlNTDx4Xq1wERnfnUnWCB
         6nUw==
X-Gm-Message-State: APuU4Z9ONNOmuVYnBjZ9UniL1L8Rat0s1r/O25tyIKJ9c0eysjLC/BgR
	flDQz24A22HPd8Gin8ZRK3U+F5TG8jMgACWOEEz9ZwjOxt455NsIG2zOMgh7iXDEOnlBxNIKZNO
	z5Gabh0bCgTXvWjrSTqFKY3OyeFxWoRHOpqltvIqsl/t0LPTxQMkE00MDqS/QbAOgAprUE6HEik
	ell8Ei2LU=
X-Gm-Gg: AZFdTZe51QaEh7bZDK/ZXbQAzkq8BTauER2C37XAC0RYvkpFcw2xKPfFJqLAqE6YI8z
	0QWCINpFLUy5iQtIG9DPUDn7rv3vQkw5KC+3FbFjShaCA0nzAaaXLF7FhlnVEm2JDMYM5jyaS4J
	WwAcSDX1d8for/Qi9h8shol1H2qbvTIRilaPnE67TIRdX+nawiWehr9Cum736fB1Ev9bxWgHDh5
	bqkcorTckbKPn18q4zWZWEC0SuMlnDLFH8HqVHDrT1m/J86xLb95aRZGP5pEMV/QD++ir3qHZTV
	lIdHBn/GNr56UZbO0I2Gse4oFofjte3Zo+x69iRb6YQ3C0oHd0GjmFBzHiSGYay51/xw3rV5VD/
	1daXE9mabDQPneMNyvmX9bxg4GndzWJu4h2mXnrB9zeRPATjoqPRAYMPMwKFkkSNfToSeUWCbqG
	1GBykgfiuBsUVZ5yyf6n4dsIWH
X-Received: by 2002:a05:600c:4e0d:b0:4bb:5f07:10d7 with SMTP id 5b1f17b1804b1-4bb8882445cmr642265545e9.26.1796062766173;
        Mon, 30 Nov 2026 10:19:26 -0800 (PST)
X-Received: by 2002:a05:600c:4e0d:b0:4bb:5f07:10d7 with SMTP id 5b1f17b1804b1-4bb8882445cmr642265225e9.26.1796062765801;
        Mon, 30 Nov 2026 10:19:25 -0800 (PST)
Received: from [127.0.0.1] (ppp-93-104-161-9.dynamic.mnet-online.de. [93.104.161.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm66186067f8f.42.2026.11.30.10.19.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:19:25 -0800 (PST)
From: Tobias Heider <tobias.heider@canonical.com>
Date: Mon, 30 Nov 2026 19:19:11 +0100
Subject: [PATCH 2/5] dt-bindings: arm: qcom: rename the HP EliteBook X G2q
 Glymur compatible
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
Message-Id: <20261130-hp-elitebook-split-v1-2-6b44d2dde1a8@canonical.com>
References: <20261130-hp-elitebook-split-v1-0-6b44d2dde1a8@canonical.com>
In-Reply-To: <20261130-hp-elitebook-split-v1-0-6b44d2dde1a8@canonical.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Tobias Heider <tobias.heider@canonical.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1437;
 i=tobias.heider@canonical.com; h=from:subject:message-id;
 bh=Ypg0tC3npM69PDKAM9NbaCDadYZcG3+2F8g/QAclkVM=;
 b=owEBbQKS/ZANAwAKARNJjwMsz+naAcsmYgBrDb4p3BaMLlu+8AzMpGyhQix7zJZF6Sn+VmKAB
 FL8oktiGVeJAjMEAAEKAB0WIQSbaT10QIAuim/4A94TSY8DLM/p2gUCaw2+KQAKCRATSY8DLM/p
 2iZlD/91I1TgYbEXs5VsA/UGx3akcrqk/DXy71/V1JiNICoWmFKliiGqvDFs3YodlGos9W/cHEo
 JkqIV1UAdBdhb0WPMkdiu6PCeAfPlEASS16C+c4EyYsERS+/gUsynm3eYeTmb+Q5DTeo5MTBWba
 RAvV2qAJPm0yk19wlSjK251pyb8qJ8VQ462N5q9mLzCPVXAOxmf13/HtiIItW7ZJZVHCZ69ZCPh
 hHjiEi6ZAUTZjRohn7Ekcall4oe5jR9UXqvzWHM0iENdmXCLbUbh9KGFudqZCtCgvwF4IhyMgzc
 rE0onUUhzSJH9NgIdW7e2lZpjBARmiiNogPK5XiHIu+m3tlEQ94Q1RiAA4N2MdYFQtM/eVQpDsA
 Js7EEw06wgWo6QE1h2Buo/TBmOt2mb1ycWrC3V9wN6T9WsCSW55pFmyzSJM7R3J9iPspRt1E/NB
 ns+DkQeD1D72MFWLm3e7m8ECI6qdIfM5QWGstLFEFUe3Uy7YzjFxjMkuBP/UhnU3bQPxh13u+xu
 vOTlGR0uVFSaVDTr5mLxEr6tHgdus33gyfYdN5PhOKoDmKgkZlSHDjmlYhcULN+Hwb2ThDJ5aLK
 Q2G24MtrGfFPt0LUqiKhXll7WjItw8C5B1uYvQ8PWtFr0EWo+GTRGtaZOIcQD8Xag8/+rxEKlk6
 IKjHXkai/SFssmg==
X-Developer-Key: i=tobias.heider@canonical.com; a=openpgp;
 fpr=9B693D7440802E8A6FF803DE13498F032CCFE9DA

The HP EliteBook X G2q 14 AI is available with different panels
and SoCs: There are both Glymur and Kalambo models with either OLED
or LCD panel.
Rename hp,elitebook-x-g2q to hp,glymur-elitebook-x-g2q-oled and keep
the existing compatible as a documented fallback so existing userspace
continues to identify the machine.

Signed-off-by: Tobias Heider <tobias.heider@canonical.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index a7157795870cd..2c436b4cd9cb9 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -99,7 +99,6 @@ properties:
               - asus,ascent-qn10
               - asus,zenbook-a14-ux3407na
               - asus,zenbook-a16-ux3607oa
-              - hp,elitebook-x-g2q
               - hp,omnibook-ultra-kg0xxx
               - lenovo,yoga-slim7x-gen11
               - qcom,glymur-crd
@@ -107,6 +106,12 @@ properties:
               - qcom,glymur-sip-crd
           - const: qcom,glymur
 
+      - items:
+          - enum:
+              - hp,glymur-elitebook-x-g2q-oled
+          - const: hp,elitebook-x-g2q
+          - const: qcom,glymur
+
       - items:
           - enum:
               - 8dev,jalapeno

-- 
2.55.0

