Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062774;
	b=QXnfDxXaw1p/L2RCFnjv7dBr+PUVGnu1oDzseXElrgQnKzrA233PfPuY4gQD9tgd37ha
	 PqkGYRM4MUOVJDC+os6vcm/vHUnIX9sPVYvq84nm81WAt6Poffwf9P87ddSFaxW2sNTz3
	 nb3wlSNjQtg6p16zIyMy2SEFxrtlnUieH/Uc/p7f2Vp3HFrkgB4zNx3W/IMRvYBVWknOs
	 eAZ0WjFmSGGa7Wisigzj6RQMFdJCwpsRTFl+76AVus9EiJVtPw5oAmBUoM8/OD2BtzOr9
	 Srqu2rUirry0H4MufskE02SDuOVwQNSjGL0hjzjBOPOYOKrhizrKB1R/jusFMzIYNfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062774;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=7JPw3XGrs0s/D1H7OUnvjHHu4T3ubZHucQgvDT3GmrU=;
	b=D25Dtnv7oK25VCcvro8qKS+H9RKqld37j+eusZ7kaajlIhQhzCJgv4AdbmPmIZ7K48A+
	 QhPebaQb7YfO2OLz6/OXGce/HgTa3OD7px3eISSScNHOrJD8XUcGtBFDIRwt0l2yJ1nn9
	 W9EimAgP3fMDLqKDBAtMwi/Bbamwu+w8NEq+Amjt6uCKvErmeurJenBszNscHiJnHrJyr
	 ENMwFil/ZAMBs94H0LpPnNmUmlNBjSd84tsVkiT97rTkj/SRqDAdTtOy5ZGy6RnWnCG+m
	 1LwuArgKk17Kc+B8VY59RGQnMZk1AnwLUPpQZ+zYBru84aBeKD5euL1KrhuJvryluhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=kOATSumO;
	arc=none smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54FD7606A68C
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 18:19:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54FD7606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=kOATSumO
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com [209.85.221.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 720343F9C8
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 18:19:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1796062768;
	bh=7JPw3XGrs0s/D1H7OUnvjHHu4T3ubZHucQgvDT3GmrU=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc;
	b=kOATSumO/4RY4iae4NJRwYq+o4V2Y/0zZD3PZm59dbqDtOhGYjARJknescw7rc/DY
	 i2NyEVFKPqArlxOhKCUBrkQBF95YNU34BuOQcpueB3nXcOUXaaRhODX/3aMuuHdsr8
	 zSvkO2q89sZa21LM3sS6RZK2zgryMQPKOq5BilRGUhU33j7COw41NPWrP7atYioWLp
	 yw0oFQzmpsTq9BdL5Ol1uI2S6GWFQ6XU852obuNcYgYz0XA3zoFwJt1ntYVdmvsO+g
	 COvVwln4PRbVzWewX/GWnvXkZVdVtwgeAv0rMRsT3g0eun6PvLdzWfcfMKOjcF3oDj
	 Q6ERQl/aIauP1axv2MQUiHk06/nSwyNg8jBNWWAinFjInEOzfKn/cU8EtUoXN1Eow5
	 Exd9KRqO9c1stVojtQdQatxcxrVepCJ2//1mKJuCvdDCPEqTOgGRlzKbEKQEGNf/zL
	 M0Xj7JsZsni2q6YUm0eek35oUNyoaZuSK6eCTjQTpL7bXDIsFKRGi8CNvyl5JvZcZx
	 tw/NAqgAYN335b7TwLNEbzOMAqKfkrYUWqPSa1MPIbn36Ge1Q77ZV6gjpcibHuIWtZ
	 zFRn2l/J+8G9gnAXI501Seri7gQnr3n745PAPjzmQUPK0lFReSS5gSC7BXgMsZNYDY
	 wv6Jx1cgWpcblLgjuL5P+xE8=
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4925ef75fc4so6489552f8f.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 10:19:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062768; x=1796667568;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7JPw3XGrs0s/D1H7OUnvjHHu4T3ubZHucQgvDT3GmrU=;
        b=wYdM9q+eFcLOEkdmZ14ye3294r2FZt4cj0CbZ6koZbt600Lw28073P94SPT3/R/AEY
         areSfrJIC2IX+EU+DEz2NS53y+baVKb9dfB2+e38KbJ+oiipacMNDITvOqZ6UwLGomfa
         vNsskvH4Z2AfF4j/lV7113QQmQrS6CRehsYhtHVD6f2FCSi4hVuOrnWsAoGw5BWKFORG
         fCKxAVVc8jUGbWJh4TIgQShzIGy4Ml2u2Hw78gWurIwEqGXd1akULNOQ7rbdVcQshbMm
         uaHg08kzHZHCYalWwbECJPxm4T4BnWw6GwQ2wEPIbiOqKfykh7HqPBA0446OqDWaiMzR
         6v6A==
X-Gm-Message-State: APuU4Z/hVnWNwMHY0i2PB2X1d9QOCkSIHRvhzMwlp1Ff2B9Rd4UlsnRH
	LuKT424XAx76449RbD+pBWqhtCEtkivqD88Vb73WPC7xx7ouocn6p9qCxq9YBZTZ0vKQtBYwYx2
	aJhHc6QRw5XHVCrwRDn2pDzsdLa6NSjyXUogXAA3qZvWIEhpuQZ5Je2M/nwJz6aubtI9VJL97UR
	dPGEFc7L4=
X-Gm-Gg: AZFdTZdykVSq2PqnLwUZec389hA+mwn7tp7B/Xh2UIoOR6/GCrKK9OEuOs6L3rbt02G
	KQ1W6KdbLdQcoSKnS9v7h5gbzblhqTUnxHRmx+3l3YMRtVRlmspaW3byRSrffAgIqYAa8XEpx9R
	TeiGAlRe3cWhhuEjisSsbHqTq3sKWjA1Gtk2tWDL3tzfY3xihBPnmJG0TMTSbD0fb+MdqsGsHAr
	HOjD/dtUoIlcim/GBJz1tFqzQG+v38jEHl4iJrsLX+et9iBBvxNxbBKepKEaQsZg6KasGDS20T8
	M7h6jHC70t0ZCHSvUwJvBeLoXyuRsA4aDW6WY6Hd/FPRGvLyoz3j8s4RHS/E8XADorQrAihS1Yp
	A3mm/UqE1R+hmTBqeU6lEq35ES+mj6CFiAtx+H/kB/PHrGTXO593QLRFXMSTRUMOr4voKP6GhwD
	WxVPl181kUWBZkFga1MaEKekRb
X-Received: by 2002:a05:6000:26ca:b0:4a7:1fca:e52b with SMTP id ffacd0b85a97d-4abb0e469damr70363788f8f.19.1796062768020;
        Mon, 30 Nov 2026 10:19:28 -0800 (PST)
X-Received: by 2002:a05:6000:26ca:b0:4a7:1fca:e52b with SMTP id ffacd0b85a97d-4abb0e469damr70363750f8f.19.1796062767656;
        Mon, 30 Nov 2026 10:19:27 -0800 (PST)
Received: from [127.0.0.1] (ppp-93-104-161-9.dynamic.mnet-online.de. [93.104.161.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm66186067f8f.42.2026.11.30.10.19.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:19:27 -0800 (PST)
From: Tobias Heider <tobias.heider@canonical.com>
Date: Mon, 30 Nov 2026 19:19:13 +0100
Subject: [PATCH 4/5] dt-bindings: arm: qcom: document the HP EliteBook X
 G2q Kalambo variant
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
Message-Id: <20261130-hp-elitebook-split-v1-4-6b44d2dde1a8@canonical.com>
References: <20261130-hp-elitebook-split-v1-0-6b44d2dde1a8@canonical.com>
In-Reply-To: <20261130-hp-elitebook-split-v1-0-6b44d2dde1a8@canonical.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Tobias Heider <tobias.heider@canonical.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=881;
 i=tobias.heider@canonical.com; h=from:subject:message-id;
 bh=rlwCpwBAT7U1BS+XBo8V+EJYvbhaNgtlAQx4Lp8veio=;
 b=owEBbQKS/ZANAwAKARNJjwMsz+naAcsmYgBrDb4q5oHoCuOhVMAgnNwOIiYHJu9z58Zn6bj0D
 2ePCwgmVl6JAjMEAAEKAB0WIQSbaT10QIAuim/4A94TSY8DLM/p2gUCaw2+KgAKCRATSY8DLM/p
 2pggD/4g0ZOgLzNJK/ZDQnhliibXMXisi/bgxhc2L/N9yvAKwbHdAzlUiQeZuBUn8pG1+jMPrLd
 0DwPh26BoFIfDyaA5DOt38lCfDvXfLCiwa94ByetJ4G1JLZpOY5hXFuAHc5EOl6ENsZnIlZtvp8
 XIuAb2kUDY1VIxXBdktPznFIJin2L06bICN5azB9+5ak2ArfbPWIxrRXKhfIXdlv4ykY9bqT35I
 4gmY4E78DtAoAzLm+lEn6Q66h2PBJzDA8iFWeH0KMm2SGz0GWwclM9BdDLWJXEDw+ueDkl1jk9g
 6NRSrrCvWmZ3MoRNg521MNj/zbCnCjvHCrOyN5eCkJcWCuSZfRXm6LR/5pFqVOh4K/u+en50myr
 Ei2/D8FJZdYpjNbQSP+608VJHCzQL3Z5L0aHUjtbj3Ab3C/6rzW68EFOdiutVstCROOirxoonuz
 QbWbQlGblrNyGn6TxF53FWOy6RWHZCia7SpGHhX0NPwqjDn2KYJyyXq8e02wnGDHuZ7u4RaajPS
 4l0FPhEclskyE/R3UWRkzN+mNZbftqX7SyRJLoPhAUrSGxyc6/x1KgmYFOXyVLs9t//pyb21W2C
 REY2jZD3106nDqSXO2jSfVtIm/w7Hdo8oTQEi0PeYhqtN/C+ay8gCciIMzmQ1owXgdPgzT/YrD1
 7wZ/FtNa7HE+VGQ==
X-Developer-Key: i=tobias.heider@canonical.com; a=openpgp;
 fpr=9B693D7440802E8A6FF803DE13498F032CCFE9DA

Add the compatible for the HP EliteBook X G2q 14 AI with a Kalambo
(X2P42100) SoC and LCD panel.

Signed-off-by: Tobias Heider <tobias.heider@canonical.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index 2c436b4cd9cb9..ea1bdd227eeb0 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -211,6 +211,12 @@ properties:
               - qcom,kalambo-crd
           - const: qcom,kalambo
 
+      - items:
+          - enum:
+              - hp,kalambo-elitebook-x-g2q-lcd
+          - const: hp,elitebook-x-g2q
+          - const: qcom,kalambo
+
       - items:
           - enum:
               - qcom,kuno-idp

-- 
2.55.0

