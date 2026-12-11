Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007699;
	b=gp4nV71bgv1zNrCLH247dHS145Tn1PvfGUsobPS/2CgtRsfffQW1n8gKpzZRgoZXSoZg
	 dqQL0WAWTR+LHWk/GzrRAUwemjAJbWnWzzpwV/ZLQG+OniqtpaI5j75bMHFn5vOkuhal5
	 AayZgIpCwYwxJkTH+nRixHH/5eLqGKVsNNcpGtdz5gtBZeVJUjbyAQaS5Xs621hXFXE5d
	 4j557M29IQAsgwLWhaUUySQHlkc8Rq3sOKaP/d7u7yE8SjtegZmXQZZFTP0NceXVG5kWy
	 yJKvuUeCW4EtBC5iWq7akrlktljU4uwbGd0dc+rBw3+U2TLROZhX3XsITBBAihzkb0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=rmNbvbbpaSk1kfNEnRTOB2QYWlaC85+6fd0YUgSjeD4=;
	b=sZR3tmfljgvzHupuapOnMSpPqXoIkFEgb2ic3uCwDAhWyZAW8m6v5HlpGq7CyfZWYqIp
	 2gTGuzrGU5KXO1E55HMPmJu0nKW6+cW4A0Pi8ZH8vfQW80KfBNm98Hms4vNYEmK2QHpp1
	 5z4+MwQgv0aEBGPbUq1fhj/D9IFOEl5ONggfefVNUFNGDBfBt1NX1/QTttuBzKVFxGukD
	 qxv65mW6jpeNiuEMkBdV6zvtOLCII3+HNKj22lDBhBwk0IGR4g/CMwYP3bkVfSqjs2Qlc
	 w0MIVZqHkcORRT+S1UjGdBBcQIbc81bCqiNBehg1wpr0CiG2FezvZFq22XLKC1XX1WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KAYpOvTq;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F37AF606A325
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 16:48:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F37AF606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KAYpOvTq
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso1482286a12.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 08:48:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007697; x=1797612497; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rmNbvbbpaSk1kfNEnRTOB2QYWlaC85+6fd0YUgSjeD4=;
        b=KAYpOvTqCt/fNCLniH+hlYvRMg3W8b3dCXIqBRl74S3YuO6J94jftQ2gBmMlNajnC4
         CS0l0u0/gkkkoEzDaLzaJMDwtx0bsEc/zN5Gbot5apOm7B/oQ5BVW7bbWTjkLCSuIEra
         eZAjVBTxSD2ijVFK6Al/J7kA1GO23rtsATwpvCSrsf9HCrtM5zc+E67rtO038AAb9eYr
         opglfrmMoSZupBRPzgT9gXbQgGE7CCoVOE7shpZMqJBWV0VB8NWAKwSHMoriMcJN0Cb+
         v+JjHiXcBkMOvDzBLCmeP11tP/ZvWO+8a15yqU7BKt0DIKDlaIKKoMhRp/hhBCxyNf3K
         xsoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007697; x=1797612497;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rmNbvbbpaSk1kfNEnRTOB2QYWlaC85+6fd0YUgSjeD4=;
        b=fZwt2PqDcjpRdPBi5qlJ+EqVxpEVw6x3TVSiunC+tn/kvCEmo6g8rcGm2bkOQAyJhI
         dU5hI5qIOgx00ziJ31CFF5TiSiPJIPtrvozDz4JyuGbbGJf/E4u1f18w19BlLsnrOX4T
         YKdftnl8LPnwus+kIfh5XfjYP8vsjnfsf34vj5MOLkB7IUDINhhOU5H//nyVLOHAtwwI
         92yRfFF8cbGlI1d+CQe/KZtKcrdV9TLoNfqke0+vIzFziGiYMNviQTwIpau4EYQOEJ72
         xQwxdctQunKtLrRJkIje3iIp9Q+TT/cniKlx0okGla2O+kC8Tco06RB++CUtSy8pV4rn
         S6Ug==
X-Gm-Message-State: AB4q+uF9/0pJjEaeJk/YtI9Inus3Pp114fHHC3b3CSz+8KLhJKgtEjrt
	rooBAYXsf8M4jPbvgEvIE5huxdx8FtkYwoSFLmQaAx8EyfpaBPBwPUac
X-Gm-Gg: AZFdTZdGhgjwWldrMHe/sqrC/R8Lo3M7HsXAyU3Xd3bV5G20Af+AckpL9V3OX6YGkuJ
	jfpCg0poRl0AS/9+8r281av6+lPZgTnZH/n7br2T/pQcesJAvATQrXbVRNJ29+tCvj+8OmI6sl0
	T2oAJ/Mq1S6/HJcOVShGdEIFL1H/U+0oODb5s5eC9z25JToU6Y/WJPPm8ykZGU9iMVmCmWwf19n
	IdAIcdjn5PT4xcJP7FMcEARU0QP5mm/Qj1BQlvnE6s6ZeuHzpse2mMCr2wTVuid0STAJoM53tPE
	OVO77EVz/4Py5GC2Y1qCXjdcq1qJXeeCzlMXXTynIjlT5nT1ccJg/w5Fhizk/MMYTGwteC3OGv7
	nwuQOz1bt50mo6KiFBrd7N0yyklmjLgMSE+mItAn2zQiyJneq3fjBsdyZNgTPtKQQOZULAgDcQ5
	IrlKAlTIiMiGTdAspzM3Mw7/4UZhCXIvJYvUiv9qPLPe2XmD2TPqlkHbv9/gAoGfZB6E91Ob+6w
	J4ZRURCcDaUJJDUnNBMzw6b0vYxhXRWGryfxrazK0v7UZElml+miH4uhoV5P0K9pFXGP20kYER3
	6c4nGIKOZVeiCHYeoYXy7e3o4VRyMleYq8tORRnFJp0=
X-Received: by 2002:a05:6402:a6ce:10b0:6bd:8508:1ce8 with SMTP id 4fb4d7f45d1cf-6c20088fc22mr1087329a12.14.1797007697581;
        Fri, 11 Dec 2026 08:48:17 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5568sm864335a12.1.2026.12.11.08.48.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:48:17 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Fri, 11 Dec 2026 18:48:02 +0200
Subject: [PATCH v4 5/7] dt-bindings: remoteproc: document SC7180 CDSP PAS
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
Message-Id: <20261211-sm7125-samsung-remoteprocs-v4-5-6373edc3cf60@gmail.com>
References: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
In-Reply-To: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Stephen Boyd <swboyd@chromium.org>, 
 Nikita Travkin <nikita@trvn.ru>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 stable@vger.kernel.org, Erikas Bitovtas <erikas99876@gmail.com>, 
 linux-remoteproc@vger.kernel.org
X-Mailer: b4 0.15.2

Document the SC7180 CDSP Peripheral Authentication Service which is
fully compatible with the one found in SM6350.

Along with that, allow the compatibles to only contain SM6350 CDSP (or
ADSP) PAS so SC7180 CDSP can be matched by max items rule for interrupts
and power domains as well.

Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 .../bindings/remoteproc/qcom,sm6350-pas.yaml       | 24 ++++++++++++++--------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,sm6350-pas.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,sm6350-pas.yaml
index 42e02c64347a..076906d5027c 100644
--- a/Documentation/devicetree/bindings/remoteproc/qcom,sm6350-pas.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/qcom,sm6350-pas.yaml
@@ -15,10 +15,14 @@ description:
 
 properties:
   compatible:
-    enum:
-      - qcom,sm6350-adsp-pas
-      - qcom,sm6350-cdsp-pas
-      - qcom,sm6350-mpss-pas
+    oneOf:
+      - enum:
+          - qcom,sm6350-adsp-pas
+          - qcom,sm6350-cdsp-pas
+          - qcom,sm6350-mpss-pas
+      - items:
+          - const: qcom,sc7180-cdsp-pas
+          - const: qcom,sm6350-cdsp-pas
 
   reg:
     maxItems: 1
@@ -83,9 +87,10 @@ allOf:
   - if:
       properties:
         compatible:
-          enum:
-            - qcom,sm6350-adsp-pas
-            - qcom,sm6350-cdsp-pas
+          contains:
+            enum:
+              - qcom,sm6350-adsp-pas
+              - qcom,sm6350-cdsp-pas
     then:
       properties:
         interrupts:
@@ -118,8 +123,9 @@ allOf:
   - if:
       properties:
         compatible:
-          enum:
-            - qcom,sm6350-cdsp-pas
+          contains:
+            enum:
+              - qcom,sm6350-cdsp-pas
     then:
       properties:
         power-domains:

-- 
2.56.1

