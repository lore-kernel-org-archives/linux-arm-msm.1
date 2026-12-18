Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601216;
	b=UNmiO642XbnXoEGULnY36kaQJKg91Hq8aihF9VG1AO6xRMhCZ9wRG9jKPC7u1zloD+rc
	 Tyjz8vuDgpf6yRZLLk9H+5MYbgTECPlR6te/covbRo+Uz7QoEN9hdpVwuw1OVonN/F0Hq
	 zciAXGovak8Bx37dJDtTmmnIs6QgInIvjlZN2Y7h92dV2MpFjOAIrGcFVlQY8eLSuLxOf
	 J7UR5+/+sk4AqiA+vuHFhpnsKwNyMDOLlJZtnd/+QlE0E7hDDwv1I4J11XvYta3eSC6fd
	 dNkrJp9fzY04Vokhql+Jf551TEQ9lW0RblD0PMEBqVnTySZgRQ2vCFuG9DwyjnOFweA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=Vr/Uyi0bRW7/WCbnhFREU82y4aVJ9tZP10TI52ZEImg=;
	b=nac+fIENYfE99e1eowRUNe0+fRBrmzC+IeDzzmQOveAV5XW1//1uhLFBlXgcLZ0iVeG8
	 bocux+OlXWLTPeuaB5Fu4dXFTA3Yz/ogcO791pzggKYuYbuGhj+leRccpIuOVrOuldDOL
	 LVcVJVxg58RsqTp1Np6zFMxtTZz4WZJcbTAjnPQGjfEFsxIUgETbQ1V76MrCfioUZDAmD
	 n/P4aCZXnKyX9YN8fn5K4MtUnf7Bdw+Q7tHflJPH0sIhiml7sQp2teB/CIau6kkCdagmP
	 j1CndzTLMzjvv5vh/KwDxEIlysg1gSeor3HHxVm3IjSatVhjbjdAqQUwHOLTy1b8MGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IdXycqPp;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53C82606A692
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:40:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53C82606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IdXycqPp
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c55410acdb0so263027566b.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 05:40:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797601215; x=1798206015; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vr/Uyi0bRW7/WCbnhFREU82y4aVJ9tZP10TI52ZEImg=;
        b=IdXycqPpKuYKEK2l0Jiqgqc56mkc5O/H14mnqY0Ayf6S2h4nBAA+pe+9MZhiBzl/8G
         639lSKeGiJ6miENBi6grKwgnvprjFsntVXaz/iVJSJAnRM4RbMaa38bRLSqQ3t7mkCIV
         1Dyq6OM50vUvjZ++WBq485EGZ/zmUTVK+5V/RYajalqlemEvveRyscomT00UL//VwK9k
         YUBf3Xbta1HQ2gIMa1/JQcueFMFP9zLaIPELaYWqisin9W9bbHyZT6c0yc5FHTtNod6A
         ImhL5ReD0LdV28wTl5WyduyGgO7q7vM0VjSsut8rz+/Ou4kdmUjNeObcHiBJb60UOH/M
         mWyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797601215; x=1798206015;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vr/Uyi0bRW7/WCbnhFREU82y4aVJ9tZP10TI52ZEImg=;
        b=SJ4K1JAeUVkZUaP8NGV25YaQiXasW2T1PgAM8qaMQa9XuB8zrFBONdXedfuK1Hhl8q
         JrMaMo0s0BnRfZ0K92/S764RrCrszxBwrUMBhwY2Jlo/Wa9JT7lFTfE+fp2sojIcef+g
         rcjxRPiO2bZS0g6gUZAnj81uG7s+Qe9NUYTh9A0J6pp+O3ySdRKAe7FNyPQZUdM8reWx
         1kNM8Z2KXx+sI2I3jDcUZxFsZj8ErqKJRBkUQgOKzx/CmluHCIRU+7R7Tn/H+L6b/5Jf
         F2h0SM0ffvthdw3cER1X/BVN7l8j+fy52T2HFHjUxxezGdAITLeP4D9XeNG2CyXZ/u9K
         JY4g==
X-Gm-Message-State: AB4q+uG30mKEUVLVOJXVoGMqoKecp+NhbLZ5srKaOYqLropAmqPGHKHV
	ae9piZTavzWWgRLRvVZNDC/yUaM4iMcSQqJe8iCHtLJ22HK8QVpIB1qY
X-Gm-Gg: AZFdTZeMr6K2RDllsw0ziaFRl0WburBoX3DhwDHWr0fbi7B9AdxYQvcwY4QE3Ej2srY
	Y87v8U+dt0jZ0rzW+KEJNB2XxscVffC9Izy7b24GsjALXRHXO986gZWOPDIg5/n7XYmVx1tzO/n
	rOwTjcjMrEKWCaD5+TpIN6BL5kWpWGQb+uRIQ9YVXJZxbtI4LZxd2fKDxaqtT0AZA3+s0Xxi7N/
	bPiN/1HM+Hy442e4YHdxzkAxrI5utPA0yGLh7jYwq+fCw2ULTThIe7Hdo1SVbJaqShMz/WHwJdB
	9ukzSSCKduuPBpYR9zis1griZp0p9qMw+muoX8CAPyaWWlaZRZRSxxEzqjKjKgYrleFQeFGSzEF
	3aFk/Sy++A1lwtEipq6125g+ij+aEQlG0Bd7HTZmZkhyPhWvXI7eB3dFxeARkEGS03m0knCogfS
	USNhl8d/L8LUfNsdhz18+qOgdBArJ8ptvwApD3mT+tKZubBzst6MHMqhbpBhczSf5OlnkRmDJov
	KHEB5a+EK2wK6AubUbIvAnBpkN8WO+hgTFwjrjryyjiKvP2OitbynS7PJ5vJMvEmVkjv2LNNPSq
	4EUzf+zU4tA+DlRFVcvW/bbr5/KkQU/Mo452uwjG5mnBJrqTNjW8+N1vfDYPEdxS
X-Received: by 2002:a17:907:968d:b0:c59:8ea9:91ec with SMTP id a640c23a62f3a-c598ea9926amr30766166b.29.1797601214631;
        Fri, 18 Dec 2026 05:40:14 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecf0absm262451866b.57.2026.12.18.05.40.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:40:14 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Fri, 18 Dec 2026 15:40:06 +0200
Subject: [PATCH v2 1/2] dt-bindings: dma: qcom-gpi: add SC7180 GPI DMA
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
Message-Id: <20261218-sc7180-gpi-dma-v2-1-60700ae295c5@gmail.com>
References: <20261218-sc7180-gpi-dma-v2-0-60700ae295c5@gmail.com>
In-Reply-To: <20261218-sc7180-gpi-dma-v2-0-60700ae295c5@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Erikas Bitovtas <xerikasxx@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2

From: Erikas Bitovtas <xerikasxx@gmail.com>

Document the device tree compatible for the SC7180 GPI DMA controller.

Signed-off-by: Erikas Bitovtas <xerikasxx@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/dma/qcom,gpi.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/dma/qcom,gpi.yaml b/Documentation/devicetree/bindings/dma/qcom,gpi.yaml
index dc7bdf7c4201..01766475d1b5 100644
--- a/Documentation/devicetree/bindings/dma/qcom,gpi.yaml
+++ b/Documentation/devicetree/bindings/dma/qcom,gpi.yaml
@@ -36,6 +36,7 @@ properties:
               - qcom,qdu1000-gpi-dma
               - qcom,sa8775p-gpi-dma
               - qcom,sar2130p-gpi-dma
+              - qcom,sc7180-gpi-dma
               - qcom,sc7280-gpi-dma
               - qcom,sc8280xp-gpi-dma
               - qcom,sdx75-gpi-dma

-- 
2.56.1

