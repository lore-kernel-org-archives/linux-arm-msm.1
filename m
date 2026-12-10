Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874900;
	b=GRBr9EHyaB8B8XpMI7Q1l1RD/pcy1RI1eJFNb7ffYyKxRdf0n9vwksL2rubKOwZvZrih
	 KZrv8WTtfCRrgVp6FjlpbHGxgui3Vr61nvqaPFboWFVYqKmEP/L/h5lbRHl0VPZkwaHjy
	 QdTdQxXJp0+AI/Q+mGGXWOXPxXqmQVOJWHShMKQuIoesRa8HE6z0/OtQyKEopAEi0m2dz
	 9OcCFhUXiK3qmX01awrwhbq6J07K8NNvwD5IIsl/WPU5z6bLyjAjChIK3B+bmrTscXHpF
	 O0WuPpkGkg1l9XP5+y23Z3RK/srfnklxQ/CNIDFGrC/vkLdKJuXDZOhvUnbJvOTfYqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874900;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=k6VnyTbD/yiL2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=;
	b=u2UhM7j5eUyVyt06VKGmbbcqoIwC1Q7NrF6LuBlBx7EtAL0b1pEc1lmMI+80K04ir+Oa
	 YL3WrysUgb9AV16iYtlqVeskT91IdO2DYfe4Xz3Nu2IETJepzyrWWkscEvdvJW7f6l7mb
	 cUAz7x895hMaZCp6psNsYYRo43u9x3uRopjBCAqso0n46QwKQA5JmBLlwwWzhpUx7JYLC
	 wAUO1FOqdDljjaXkil0hM7Psnb0t6JSagYF6QWDZarVqLMSWCtiz77zLVwEldU7kAaNJ2
	 vSTreNugMN7cXADodXv4IOsonYrXGZnThEKXdgOyCTQd5AjnFSk0DCkcJSs7b3G/8cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lH1mO6uM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RrRW20z5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AB67606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 03:54:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AB67606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lH1mO6uM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RrRW20z5
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9L0OuL1114409
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 03:54:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=k6VnyTbD/yi
	L2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=; b=lH1mO6uM6N5MYBj/zxSuGr7h467
	Nop+n4w5Ws61EYgokyhq10iyqFGPvim+uQKrNlbNULkwboyZooLKEusJOcCAXc+H
	PZbWPVzogdfTSUut2SbF+sPmkiPEucP8nbhoRfippmg5LPQjtJWZrJ7RPSB5cTcn
	uZxKUuJZ6/UafOcidvzzd7yEHZ7uKu/sH2LpLHiiW+26ll/khJ79G8j/o2TCTqGo
	nUSYDDadEtMFj194IkXY8NmQDZn92mbS2+WzAbhcSs+oWNvvyv3TNHN5RENoF2yQ
	5rgdqwlyfYKK0d7Wwqe6Mv1wqP/lKTSxwMqvvNseFOBw8QLJQi0BtI2dsog==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8mrb26n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 03:54:58 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5e0a8cdso1004260c88.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 19:54:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796874898; x=1797479698; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k6VnyTbD/yiL2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=;
        b=RrRW20z5PKZ1bnYLd90QBfjsOFbA4Epf6H5WL6eUYj+2242vKerJzVduvbPUyt/gdt
         imtXOBZg24wA6E1zEKNgbOd22s89BT1Ws6hVBRWMM+z+AwH46m1s6KmW4HUAu8MLsV0r
         xRbfS91wghHHhCeirPSOkAlLsn0PLNidLY5uRUy1MJiORWhLpjznbvlNmaZFgqGCyfpm
         5GenBdDLrgiTUpzVfcKXhqoOjE0cA+EPkzqEsXn+Pf/ihFd1fB3OP69E6I3YbCs7aGUY
         0aDPkk+gY/hWGWYCIIH4OlXFd6j76tqGvxdr6rdiOR1WOlvWw8QdmmaTumD0wcD/KBYt
         DqeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796874898; x=1797479698;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k6VnyTbD/yiL2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=;
        b=mFqo7VmLD3poaflVLXDfKcLEORkrzx6OOqJvvxdNtI0b3YwtVNwce1sVot3zU7tYTa
         nT5Zdmdqaf+H03Wl4zHY6v8VxWg43rq4asJJJsNO2WwmIh7AEQgdOYM8oA2jLW+MOsNq
         wyZlvcOfhujOg4x34Qveq/NUljdY2YM8Eoj8ld5NKnvsVupxuWimXxZtfox9F6kUrHNG
         +AbB+egLl+orw87isz0Xkse3xolgjJbgaXDWj6HZFad1PaHtlAM4XmOJs/8cpmBzPYeU
         X2Yxdd27Bg09bjVnq/x5ZfjAIZTDZ6GxDHjtEW/Ahixs1mqxqgukssYtyMKGlP2ZGu8o
         oT6A==
X-Forwarded-Encrypted: i=1; AL+hErG1zD9XsD6pbRoQWg5DLuXFGfpJ9NyDrpkU7rcX8LSqjfx3svROhIuIVTJaTfjLn3qhyWoPQpMO0J1dextn@vger.kernel.org
X-Gm-Message-State: APuU4Z8g+xevGC2x8k69anqwFzxpDk1hdsuQNDlFDbEZdnprjODnaIrO
	JjUqg/FUB3Na2s4HVaoWxdRgu+WVw4OBpB8sWd1zr9d6ZR5saLfb3vtbWmYmByzK/hGFrXnmUjW
	14L8KmTF0cZ7uZwm0wLe1c4PkhtLlT+LqsVlOLtD9Z3/IdE0+xtAWI8ZAELQx7zDbinqG
X-Gm-Gg: AZFdTZc0nHDbKB0Si/pjhH+nC/couaY9vlCwXifF1Nqe2qZ+zjJA2b3706R6+tnLuHt
	X9w/OWEDY2MQNaMyS5dWGl7ndM0oJy9B7VZxpdRGikc0U58B21tlGCjHF14Uq+VrUqmiPHYuIXT
	A4/ND+Tfp6DOfId+BrOoS7jk8hVXjFqGccymSumCBrZXji/Ob2DKVrMhRiHXrJWVmTiu70ZU+Nr
	MxvOlVnCQfsG4W3wfZzb66QlOyrgB2DUzScoNNGzhwz3MY4Sc0eKxcIy2Uj6Wi8kt5T6Twv1xqX
	qe3VUJpFnlZ2eDD+mBJjXAeXu8emvimORhnVfvkeasWGrzIgKbRZteRo5NsZRdnXC2k0fRSgiTW
	hgAHTjqPSJzI5izNgpcKP70+ACPsi9XwBAa2hMrVhReXFY+pj9+sSG7tB874chG7/gEO1XSLncZ
	4oVEHvMf4Y7oaTk0z4wYUq1wKpc26e1rSh
X-Received: by 2002:a05:7022:e80e:b0:1a0:b8f5:872d with SMTP id a92af1059eb24-1b5fe75fd7emr4004276c88.4.1796874898033;
        Wed, 09 Dec 2026 19:54:58 -0800 (PST)
X-Received: by 2002:a05:7022:e80e:b0:1a0:b8f5:872d with SMTP id a92af1059eb24-1b5fe75fd7emr4004257c88.4.1796874897501;
        Wed, 09 Dec 2026 19:54:57 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe689c7esm16557461c88.10.2026.12.09.19.54.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:54:57 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Jie Gan <jie.gan@oss.qualcomm.com>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH v6 1/2] dt-bindings: arm: qcom,coresight-ctcu: add Nord
Date: Thu, 10 Dec 2026 11:54:38 +0800
Message-ID: <20261210035442.762233-2-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210035442.762233-1-shengchao.guo@oss.qualcomm.com>
References: <20261210035442.762233-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: DQltlNJEYdtq6QFEpn_a46-1cyZpCNDm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAxNSBTYWx0ZWRfX0MdR8hJmJEl6
 WojWMjOm8mbmld0gURZ6rfcOUkrIP7ngQmAEqecxjbqX6CKcZmpTeiNG85TZMPl15pcFtQlrO8F
 wGiNPnJTyD8i1l6Z9QQnYfGpDFNASvY=
X-Authority-Analysis: v=2.4 cv=Z6V5j3RA c=1 sm=1 tr=0 ts=6b1a2292 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=Pbp3yVwj6iIoPtAh08QA:9 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-GUID: DQltlNJEYdtq6QFEpn_a46-1cyZpCNDm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAxNSBTYWx0ZWRfX1BBFgyYyLavL
 3xhpbA/XLUiEA0ENXBsJqXUoMDFkZQC/+y8EMpEgpao3upN77aOdrD8D6p51HflbeMU0+HXnDcW
 5NfJwARs0DIesp1ve0SpJtJ8CqW9rhbJ4wvFakW64PYS/O2mu6ZzPYi2sBgxwib4Rs734f7sA+W
 cRG6bCjmx5ZOyeqSaG6VT4bj+3vdKY/vUw3DydLh6nQyPXXmXEwFeUEyxfgx1s/EU03G5quBusf
 E54Wv+a7e70uoEOkqHN++2udMWJFtFg5cQiT2+EFZ0X/6+nZyHxSA+FVqWj9pdz/L0CC5ooCAqC
 EeZi/JuqZiYvICXkv12wTeUlYi1nYHfKjEcMbwG1w8eGob9qfjT52njC2GjyhOVLnXCLwAzAypL
 xcCfm7p+s1NCk/sKQ68ObNonR+Y0xRz3vUslgLT1mR2noP3wkKiXUojP3j/Msy89PmFfWBFf9U5
 WC0q50HTAyF8lBrFe5g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 lowpriorityscore=0 priorityscore=1501
 impostorscore=0 malwarescore=0 phishscore=0 clxscore=1015 bulkscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100015

From: Jie Gan <jie.gan@oss.qualcomm.com>

The CTCU device for nord shares the same configurations as SA8775p. Add
a fallback to enable the CTCU for nord to utilize the compatible of the
SA8775p.

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml b/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
index 335a8e1a5a9e..1d5bf79f4984 100644
--- a/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
@@ -31,6 +31,7 @@ properties:
           - enum:
               - qcom,glymur-ctcu
               - qcom,kaanapali-ctcu
+              - qcom,nord-ctcu
               - qcom,qcs8300-ctcu
               - qcom,shikra-ctcu
               - qcom,sm8750-ctcu
-- 
2.43.0

