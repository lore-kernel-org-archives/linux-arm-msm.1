Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347914;
	b=L7X3chsASI/0k+ryhLaL3AkhmLzxEz76tCpWQNXsbGpXN6aElk3ISSw+tOXIzVZpOq74
	 Szt4edFd1qxRKEnMlrhRhrC7gokR+QZbsTaFgWEUk3csWEZeMr0LorHY24lXdXOuzn1f8
	 CgLIg8m+n8YtVokHHBRPbHJcv5xT+Q/pkBQMCcs8bnTtkGhLoiJGcH0Ed9VVRjkM0XT0o
	 P54gYgI7VI0qvz83cDhFnqzXyU8ECugIOhDDl8H//l7PVX5nCZ4RxEW1C+dbUBzk3FT6J
	 /0X1wfGogvRaMDcE603TZNHOXBznpB4FmcKBrOOOjHvv2de3W/irgqPdmYt2/8oNlvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347914;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KlA9BC3U/uvbw7KUtF1asl5inf3eZOTrph3YP+CCZX4=;
	b=ikOc88shtA3NICX/ppeZNxrluOYCKqI5UJwcwigpiAEQos2mCjw07r0VvDXzuBvN9Q3H
	 czEc7GNWRIkxXLnyyIUnoqaA/0VCAvaWwhUmb9ucBYyLXGqNmVdQP0gK8weSkx5Cgzpfe
	 tN5sGDFyPvsiZVAgtPl9yXZYKfCdvh2JkC1ttc414HV2Z+4w2paxekFvPWmwX9niV5SAb
	 ISyxMXwOHS0xyJqIeJwa9Z2Y1DHtJek7cKAnjjcNBQ5GZAcdUhPmxU2FdkBxAiOA3jGd7
	 pfaBOJxD3e4ziymm2FqhpNqQaBg9pjJOdrGxjbFKNvPd0IBJiy/pGk3UqkpnZw3kicQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YAUK3CPk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BJLljDNg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E954560A5BCD
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:18:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E954560A5BCD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YAUK3CPk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BJLljDNg
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1pkg469230
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:18:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KlA9BC3U/uvbw7KUtF1asl5inf3eZOTrph3YP+CCZX4=; b=YAUK3CPk4ofwbdhf
	KNyx7I08eYQd7Sdhjl8a5NCTwlmrghtkg1H6TwW0WHdwTJ21WKiGJ/INyMDfrHyu
	mwJfUbU3L/NDWN2jAknNxfbOhvyiCAKD+F7CHmLwGbM+UsBRgp+8OduBdaJaqoBr
	jD0szA+WCiipEoKdLQKjdPduMySsikUzUh5b7/cO0U4Jcrk3h5UlJoFKixQlW4jO
	8LtLqu8L6GGP0KTfJLUiEnAGUKUuBElVwd49A2ZWdVpS/I8CM6joUNxNYPVdc6x3
	nhi5j21K8TrIfToLXsp/f0c7AzS0E7JaZN34Z/GeR5N8Wl06qPpB0WkDNCkebw2M
	gZzMpg==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgt2fx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:18:31 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f033ea9894so296478e0c.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:18:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347911; x=1797952711; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KlA9BC3U/uvbw7KUtF1asl5inf3eZOTrph3YP+CCZX4=;
        b=BJLljDNg/hreT4gkYZVkUlGrk4u6HrbfWgAAFcNdy3QmqNof3dKLO1uzJnI43tt+yx
         S6s2heUumgGTY1rQJIod7NBuc+NVFIgDnfXMs3rILjm7IJ95lEYXGcYz4Zc4qUHw36UL
         aFI0pV+nn5v2rK6uKBsnXlxxIkbPnnSiNmbo4NkAEoYAGM8TsKQeOJnCCwEIQxrg9QDo
         KZyONOkBBN/yflSgg7VCSO9yzUoZAPYyfk9S8GDqdAFN+AVVbtZND2ODQYdIqXiZoeSi
         wXW05JtpfTdqDh+ZgSJgJD5p9OGfIT2Ox9e513KtlvaYyCHyCyRV6vqgFzMaI9NzSiEA
         d+Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347911; x=1797952711;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KlA9BC3U/uvbw7KUtF1asl5inf3eZOTrph3YP+CCZX4=;
        b=NLlyaAwTkbK7vI6WtrPMZzrTHW7jqUGEDRrA562XN5s7F1hNhDLorUTE+7t0oiiWd4
         laNxtGgEx/wiXH7CUvrrxy0nAjWNFWLwI3swg3waqDC6HR7ksixmo4aMqtYZlQzHO9TF
         jXWMJhqzKKoaBxaJt8M4BN4Obz6caziwLaVliBE1UQ+qVYc8V7l8i8D0BF1MCA27oVc4
         NnKqhGQXMjiJdA6MALbrGUnNqpx5hW07AmHfIyPf68iUjCn58lWGYAMLeUpzQG/7w+jM
         P/8aZbROqnZGNKIbfw1bFnEp5lTxglH6/pUSSUtGsgfo0Inl/jb6Rr8k+8NtRXZm6n7x
         M47w==
X-Gm-Message-State: AB4q+uEnrORv6n/JWrv4tZsEpFN8aV+DZqizjbTQzBGxK8aBe+vtHXnw
	uCc12YLqCFINm3/bfRPHFV/KjUVd6gC5w+weIeu27ceYVxiE0rOOCbegUKKJlw57JIh9uJXIQFk
	Ym9yq+jj/msRm7RrjGO0zXt4uDKPp8HLU8x6aGba0CXLltbrt0Qf8Gox00OgdWdHwkdlk
X-Gm-Gg: AZFdTZe0+YoI7woJUQVRyc1eHePd6Kq793iCOeWaJQoeUQBwgwe10GLlG6rDrFU0/Zd
	7hfvuqdmy6/VJGFq0icobQ2Qh0zfVMWttmXy34LHlZIDPdLt0VxXNCwxAOf1zZlEO5pXURLfkDM
	QGBgbLkKCNXcck0xMaHV0gNbXr6sFkj+Yymw2/H3sHa/WpfeGPFaEXM7Grti3SUNzx85wlaRJkq
	+CMKHCWNg+UoGuHU2+LeXvN+YPdVz5Dg0NWz/dSAzD1mExUHDYFLmunbH4M0iOR1Zf/p+BA9grM
	RmbLXJFv0Tjqrz8LeYX7sMz5sGbj95P+4qIjYoPOw9Uy0eH8TO0DtfQFZO58o1VJEgkwxBZHk5V
	DHMjy+tiSwU6PIXHsvnijCnM0XkK6ewHXjlGRJHgylFNYrzsik49w1kDc5NaV5DhCA0TGEcVcE8
	UC1CO0z7obprpC4pDOMPDevWxR0C+K7kXVxAob5FwwMt8/lRfbL4jZOuDNyuBAHlbG4hrlkqxLO
	A==
X-Received: by 2002:a05:6122:3a06:b0:5f0:47fc:bee with SMTP id 71dfb90a1353d-5f1802139b0mr4179806e0c.8.1797347911027;
        Tue, 15 Dec 2026 07:18:31 -0800 (PST)
X-Received: by 2002:a05:6122:3a06:b0:5f0:47fc:bee with SMTP id 71dfb90a1353d-5f1802139b0mr4179753e0c.8.1797347910548;
        Tue, 15 Dec 2026 07:18:30 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95ae5fe0esm4232707f8f.2.2026.12.15.07.18.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:18:29 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:18:21 +0100
Subject: [PATCH 3/4] dt-bindings: clock: qcom: document the Seca South-East
 Global Clock Controller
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
Message-Id: <20261215-seca-gcc-segcc-v1-3-005852d6ae90@oss.qualcomm.com>
References: <20261215-seca-gcc-segcc-v1-0-005852d6ae90@oss.qualcomm.com>
In-Reply-To: <20261215-seca-gcc-segcc-v1-0-005852d6ae90@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        netdev@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4925;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=wqkGiwD52yFsf0KkAvfvU+Mv37c0qs4sISjc0vHTJ6M=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIVo+wrkAzG/qkJIiAWXD7HPPVLD1FlQKQ/VoQ
 63Nq4I44DqJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayFaPgAKCRAFnS7L/zaE
 w3g+EACCX5Oof0httFOmdSM2y01ykW1ulivF93SFT+GGAmpWPbF8GO2G4/pR37IE0GT2fN/FAUg
 hBLJMCelyG5YHDGlNJ7Z8d9MpTVzVuMizE9E5yMb1WW7WK2LerOV3TkDSPSrjEQO3v81OGPo2D0
 QhU5yjsFMlxvK0Mz0q1YxOclBOTyFVbq6cGENo6CAmaONGli4brS1dWZQEWJuMXYE8XAgQ1iEwP
 Baw2mqYCJ1hAg8qlV2gFuOlcd/dW34RXPFvOYZ87IAeEDOX5pS7+wN+dqKBXEKljEoe4P5qiA9r
 80UYEuppDVSuJufNqgM6skfVYlWzrwxRlr5FFpSKBDQ7M8j8lWWIgncjJh5njT+1jHGGXRnSnR2
 Yu3jAQv71a3ERJMDYxFfSGrikeBU6cKgRtrmLqN5cOMt5cczJ1lG/ktmje1m9pe8PDjxvPAKxkH
 erlI3aFycgL5JzdMKu58Q1kM9BK2fHF54q07Xoayy6ukmUZ+ulGMzoC1mKqVO//uqJfuon3pyut
 3UXZ+PsRWHIHFKdKp9PLDlE4kr4nIirE35kme76VQOjfD9mueZV87y5t0yhmAYER2xKtaNmrzOg
 aYSEO6Zly3zxTLBCEEQAqgI5qghQ5a8ajX+a3DCQad4CnzNkS514YekAyP002eMqySX9PJau3il
 cQQakUdpEEQkc+g==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: fY5ctb0vw9qg6h-Az2BzIwf4mG6Gmdi5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfXz6eHCq3h2lvg
 0DIDW/8ISMFkBqlHzNJsMOom+j1HKfXJ3YvwXyQNyMBlFjlVLIUvEJEZtS1GL2cT0ADsE1h1CwR
 FS6gXkMRS2tRsg7fJbWGAX/MNCxmIKc=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b215a47 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=S4IR1ZvLYy77qMVlJDIA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfXwEVY0lHvygUm
 hovw/EDSvMKTRWlfdhfIdAXBLBNYAReakMyRlKyH4tcJ7qlC9TGfaLOXaI8eMit1Ah+W/9uwC+f
 N32pFPys8RKOf7sIuhTNljdU/gDqEe/j4TafAjuTPaSwnz0TACzgsQlyu2XbWmBzsK4oKHhP97Z
 wB+CiZoumiLGLxFrP3iMfuhK3NR9F/A3k7rzOzvY2/o6PWdQcIWaLiTjax2t3AVurTkOmEm2lDG
 Va2GG3NgsTM7bEuQwhiVLA6e6sUyK30OjBK2+cpX7GxG0bUTs1hC6MrtkmtZmATthvjqZswHEL6
 Tn+pT3Rqx1qv3txvDJjScc40aQHp1O2eH/Ok1bo8AIIDgBEQjgCiV6IPMCaUkjvdT8l77z9+tRr
 gYleT1lPBc8qVkwowuBqQhTpV2QMY8Z1WJkwuObB+RmR2wxoJnV6vKOr6KCCD26fBIeyzhL4mh6
 QQ6AlayH6444Wape5Qg==
X-Proofpoint-ORIG-GUID: fY5ctb0vw9qg6h-Az2BzIwf4mG6Gmdi5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150060

The South-East module of the Global Clock Controller on Qualcomm Seca
provides the EMAC, GP and TSCSS clocks, power domains and resets. Add a
devicetree binding describing it.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 .../devicetree/bindings/clock/qcom,seca-segcc.yaml | 57 ++++++++++++++++++
 include/dt-bindings/clock/qcom,seca-segcc.h        | 68 ++++++++++++++++++++++
 2 files changed, 125 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,seca-segcc.yaml b/Documentation/devicetree/bindings/clock/qcom,seca-segcc.yaml
new file mode 100644
index 0000000000000000000000000000000000000000..37ce4fdbeb4db2044bc0a1d0cdc6fd81263c23a4
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/qcom,seca-segcc.yaml
@@ -0,0 +1,57 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/clock/qcom,seca-segcc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: South East Global Clock & Reset Controller on Qualcomm Seca SoC
+
+maintainers:
+  - Bartosz Golaszewski <brgl@kernel.org>
+
+description: |
+  Qualcomm South East Global Clock Control (SE) module provides the clocks,
+  resets and power domains on Seca SoC.
+
+  See also: include/dt-bindings/clock/qcom,seca-segcc.h
+
+properties:
+  compatible:
+    const: qcom,seca-segcc
+
+  clocks:
+    items:
+      - description: Board XO source
+      - description: Sleep clock source
+
+  power-domains:
+    items:
+      - description: CX power domain
+
+required:
+  - compatible
+  - clocks
+  - power-domains
+  - '#power-domain-cells'
+
+allOf:
+  - $ref: qcom,gcc.yaml#
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,rpmh.h>
+    #include <dt-bindings/power/qcom,rpmhpd.h>
+    clock-controller@8a00000 {
+      compatible = "qcom,seca-segcc";
+      reg = <0x08a00000 0xf4200>;
+      clocks = <&rpmhcc RPMH_CXO_CLK>,
+               <&sleep_clk>;
+      power-domains = <&rpmhpd RPMHPD_CX>;
+      #clock-cells = <1>;
+      #reset-cells = <1>;
+      #power-domain-cells = <1>;
+    };
+
+...
diff --git a/include/dt-bindings/clock/qcom,seca-segcc.h b/include/dt-bindings/clock/qcom,seca-segcc.h
new file mode 100644
index 0000000000000000000000000000000000000000..fd796dfb233633630fb32cf49744de1adfa8c1b2
--- /dev/null
+++ b/include/dt-bindings/clock/qcom,seca-segcc.h
@@ -0,0 +1,68 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef _DT_BINDINGS_CLK_QCOM_SE_GCC_SECA_H
+#define _DT_BINDINGS_CLK_QCOM_SE_GCC_SECA_H
+
+/* SE_GCC clocks */
+#define SE_GCC_EEE_EMAC0_CLK					0
+#define SE_GCC_EEE_EMAC0_CLK_SRC				1
+#define SE_GCC_EEE_EMAC1_CLK					2
+#define SE_GCC_EEE_EMAC1_CLK_SRC				3
+#define SE_GCC_EMAC0_AXI_CLK					4
+#define SE_GCC_EMAC0_CC_SGMIIPHY_RX_CLK				5
+#define SE_GCC_EMAC0_CC_SGMIIPHY_TX_CLK				6
+#define SE_GCC_EMAC0_PHY_AUX_CLK				7
+#define SE_GCC_EMAC0_PHY_AUX_CLK_SRC				8
+#define SE_GCC_EMAC0_PTP_CLK					9
+#define SE_GCC_EMAC0_PTP_CLK_SRC				10
+#define SE_GCC_EMAC0_RGMII_CLK					11
+#define SE_GCC_EMAC0_RGMII_CLK_SRC				12
+#define SE_GCC_EMAC0_RPCS_RX_CLK				13
+#define SE_GCC_EMAC0_RPCS_TX_CLK				14
+#define SE_GCC_EMAC0_XGXS_RX_CLK				15
+#define SE_GCC_EMAC0_XGXS_TX_CLK				16
+#define SE_GCC_EMAC1_AXI_CLK					17
+#define SE_GCC_EMAC1_CC_SGMIIPHY_RX_CLK				18
+#define SE_GCC_EMAC1_CC_SGMIIPHY_TX_CLK				19
+#define SE_GCC_EMAC1_PHY_AUX_CLK				20
+#define SE_GCC_EMAC1_PHY_AUX_CLK_SRC				21
+#define SE_GCC_EMAC1_PTP_CLK					22
+#define SE_GCC_EMAC1_PTP_CLK_SRC				23
+#define SE_GCC_EMAC1_RGMII_CLK					24
+#define SE_GCC_EMAC1_RGMII_CLK_SRC				25
+#define SE_GCC_EMAC1_RPCS_RX_CLK				26
+#define SE_GCC_EMAC1_RPCS_TX_CLK				27
+#define SE_GCC_EMAC1_XGXS_RX_CLK				28
+#define SE_GCC_EMAC1_XGXS_TX_CLK				29
+#define SE_GCC_FRQ_MEASURE_REF_CLK				30
+#define SE_GCC_GP1_CLK						31
+#define SE_GCC_GP1_CLK_SRC					32
+#define SE_GCC_GP2_CLK						33
+#define SE_GCC_GP2_CLK_SRC					34
+#define SE_GCC_GPLL0						35
+#define SE_GCC_GPLL0_OUT_EVEN					36
+#define SE_GCC_GPLL2						37
+#define SE_GCC_GPLL4						38
+#define SE_GCC_GPLL5						39
+#define SE_GCC_MMU_2_TCU_VOTE_CLK				40
+#define SE_GCC_EMAC0_CNOC_APB_CLK				41
+#define SE_GCC_EMAC1_CNOC_APB_CLK				42
+#define SE_GCC_GPLL1						43
+#define SE_GCC_TSCSS_AHB_CLK					44
+#define SE_GCC_TSCSS_CLK_SRC					45
+#define SE_GCC_TSCSS_CNTR_CLK					46
+#define SE_GCC_TSCSS_ETU_CLK					47
+
+/* SE_GCC power domains */
+#define SE_GCC_EMAC0_GDSC					0
+#define SE_GCC_EMAC1_GDSC					1
+
+/* SE_GCC resets */
+#define SE_GCC_EMAC0_BCR					0
+#define SE_GCC_EMAC1_BCR					1
+#define SE_GCC_TSCSS_BCR					2
+
+#endif

-- 
2.47.3

