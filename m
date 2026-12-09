Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854072;
	b=c0/rgM/M8ufSdH9T9fWYhXXTSgIEl8MnNCGd6o2H1ZWjAUshp032WSccZge6FQCaqEQN
	 1W2YEHv5gxHHDIiGrDx0iwt+z0vtIWnFjtBmkUwq5zRtgPWOtbOJYEoT+xh0qvGFoiuvs
	 RmLRjj7mQBQwDZYvf7veNRKilJ2CFxHUXUr4twWaQwu3usQsygpZruAvblMkwSXSIEFIT
	 lHph7q+jXZ7WDOjIbZbVDGNI2uKjnK7vbHeTKNC8UwVcUbz53jP6ls+9N6uPmhTv10sVL
	 5IF13hbZpTlsRQ5+GJLKY1UY4auW0bEXxWbzy6NTP9KMYWDFdhUqo/CXcCiJGP92b4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854072;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=MvG+f0cOGWPTsKnUydSXU2Vp/oirZdCFHk2XrVzeKY8=;
	b=JIWZ48C51fJqrV2dgQYcw/CxOI1nX/anORpohHOZ+sCqUxiE3hmFHe7IE54FDYTZ89Xq
	 HP3cSYbSytBqNQceAtgbuzUj/OsNGG1azR8BgSYcQTJFwY2Hpx+sS40fjn6c2ZQahDEcV
	 8KvB4w/X8UCVu3tsdOLG+AJaOlU+4HIl+/XwJ56vsLnxb+qXtcfV8qbZdHJmNCZrCH+Jp
	 P9XSy2CCAldqWTwMBMTPAbz6qvqCAzXkPgfgwW+2JBx2CssescyHRvIjpDozHrRowR/tb
	 YpGuB8WBhbugtzOLMwuhLT+lIg/75bCy9qg5X1939zCPrZzYHjyRF00Zz1+/r9jTZ2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="OH0/pTqV";
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6494606A32F
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 22:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6494606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OH0/pTqV
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c521de65d01so223326366b.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 14:07:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796854070; x=1797458870; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MvG+f0cOGWPTsKnUydSXU2Vp/oirZdCFHk2XrVzeKY8=;
        b=OH0/pTqV9vLq23GRHvQoS/kBauwiGtaXWVDlJ735CqmVF+TLlatGYOk5sPvzgFRm3N
         udBJT5FRJ/I9YsNaEtD9SBFbEoIM3sr7W5lQ8KMSk/0r/LRQlDyLmsH+xhCivSxcf3oX
         RIK9sKggdDRGQRYef9NG2axfTwhleLBu4t6BDtbHG/AZGgrqXfVldwBBkdwjMbE35dun
         Ak78UGoR8zHgioFFZk1RY1nnzY6ewABlBeFLnMPiiSS4seYosn/Mww5GutHW0B2TZrcP
         F6H+kpzdBmT05VbrzSXsCHZjP28/QwjbNquZqPJ2fWpuHrVjiK1Df3X1O3hRh6hgy5pu
         IirA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796854070; x=1797458870;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MvG+f0cOGWPTsKnUydSXU2Vp/oirZdCFHk2XrVzeKY8=;
        b=ojeKZdr/VHn0SqgDXlLpdnAslygV6Z0+xV+Q93ioJkoaRP2n1r5U9Wi/TNzmv58SKs
         vzubgmkC9noyw0/RfQutpi0CqP4vwK8UNC/LOsXy1oJIbek9rwjoMfFKU5ftwmxIjulD
         PVvXaEHx6tbis9qaSRegtS4DB7yAzBZYeeU+C8JA345Z5qRoN5xjxF6gLnmk5BR4jQQ9
         YSluf0ksg/OevooxJ9MhGvC6YQ/fNg1wUugjnu2UfqVnxypH1m44xOundanpFfTRfRob
         Gdb5Ho0+Umx8/Bz0hBd8wkNUmsmiqatv64eklxKKxh5o5BgwMi++rC2uTj9r02PXVJZC
         dMHg==
X-Gm-Message-State: AB4q+uFHMfuKy2hEJtCfXsFAjiQESMdS/0MSn6Z+Nhu4LSB0l8aGBGv3
	LsH0riAgs9vOPlXfN63e3C+w7oH2yo8BW4F7LyfIvuBz82dwXduPH+oq
X-Gm-Gg: AZFdTZfBo+cQigLDeuzXSoMzZfB/+QK0pDeNSs2qqVSfGbicpYaqGxvGJmcJzwl1lO6
	0B21tZAlPGcDloqX9WGT3f0V5W1t+b04QuAy2FCd4/pXIfXGycE8MYBzT16zBdmW2FeqvIG9/49
	k6UtjkQxMemBN1wlySeqhg+bXsOqT3jm7FAqeCO18JZoL/+FUShoQYGWiOl6Y+Byaa1fzx73Tb+
	Fmrf8DXTulfjjtGI5KNFr1ACL5pymmxxgclz5A0gaJQC7Rgl9ifQIE6MQ95JxLUk/aY51HR4Ff8
	3vshjT//1aYyR78wqKeN4LnGvCnPcLBahqHDoS+cb0cfB8FcLFQlS5YG2WVROhN0+2S1mAXs/7m
	DyRBH24L1MQ6EQWXprASEU+23pTqKgSTlOHexwa9VcUNzzTrnCIGTCZPyDa18J39pd9DJHpTseF
	0zYqxw/mdKoL3r3dM7lUSQYNE0YJm11f2BuhPHITgbv55pyTAMX9VbtaY6jSy/8EkUOAm+IBmiS
	K8mLmy35pRCWyxV/TWnQjfnvN1xj1MwiJz7lKSZlUKNw8rLscgKH6ofKAadevTCyI+8431JLAxJ
	QQ/vJiNRcpD2gSWiJ50TfSzL5J3OfQI/nuSJ6e7WXPnfLNn9FpOD16JRs3PXq5Yj
X-Received: by 2002:a17:907:d504:b0:c46:ca2b:84bd with SMTP id a640c23a62f3a-c55965bfa8fmr294550566b.30.1796854070364;
        Wed, 09 Dec 2026 14:07:50 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7c13sm116321966b.20.2026.12.09.14.07.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:07:50 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Thu, 10 Dec 2026 00:07:40 +0200
Subject: [PATCH v3 5/7] dt-bindings: remoteproc: document SC7180 CDSP PAS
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
Message-Id: <20261210-sm7125-samsung-remoteprocs-v3-5-1362e367ffa3@gmail.com>
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 Erikas Bitovtas <erikas99876@gmail.com>, linux-remoteproc@vger.kernel.org
X-Mailer: b4 0.15.2

Document the SC7180 CDSP Peripheral Authentication Service which is
fully compatible with the one found in SM6350.

Along with that, allow the compatibles to only contain SM6350 CDSP (or
ADSP) PAS so SC7180 CDSP can be matched by max items rule for interrupts
as well.

Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 .../bindings/remoteproc/qcom,sm6350-pas.yaml          | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,sm6350-pas.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,sm6350-pas.yaml
index 42e02c64347a..63d55274006b 100644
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

-- 
2.56.1

