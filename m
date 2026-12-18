Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589787;
	b=YmCN3DISlwhTONzpGbNe5pceu4ln5QuYVSKyNVfSyfnZsF42cVpgWnugHLo/OtEVghtK
	 3taBS+XGSY35Kur4YeONZvFrlHlCcFGvMy6aCw5ZShLN5DhFPbZDQzQUcWTmtNG4WzUUp
	 JkDD8VRDp1VT8cdWgJJ6UFxhlgcUjNbsQfdbLUkLOkt7IZuPUWNA/nZDpUpHGDbpgyvvv
	 SixhWT1O0nEjaNBxhQdPcmmxRwoKnC+cmI3YNe/syfgvWUuuUEZ7HPzA/KrOawVErhFRj
	 EBBiylWn/7zTXL5/Ok4cI1wVRS+Ah+fBEf/o6yqZtNCHs7UjUgFhbmikaPgKO4YU15Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589787;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=HstIZicj6JIRHBPjWKD9RxcLCzPXhMy/NnOjPuLnc/0=;
	b=pBKT55GYCBOllkq6VlIijwv85HCxlFKl3SVKqj7amstc/W6OvVTPpVx+ZDiLuQGCAkvo
	 FRLqCSjzsu371B3BviKOo7Q0ePlzT1B08bKenlDXTvg3ql/hzi5vEgn/X0uuc1U/whO1m
	 CxoRMtVY1B+Ph7MIg6KcfRa5g8gpPbTTbSRsxO0gnEf6VVZcMY95Lm/8bSMlwBcFr1Ojt
	 twaXSkoNewgfSu6n8ObC5VzwMeZ6x5dbcVBdJxmN5h25ffzYnnNH5VkQAHGMZVPbgsj76
	 hJp/o+uzF0hmLZsE1pyjaQ9JfJxty7HvHkCKFob62B3KjaN5oo7AQSMob2J0rRrcAxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pnoi2s68;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cut0qX+X;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 052EA606A32F
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:29:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 052EA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pnoi2s68;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cut0qX+X
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q4dU3189065
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:29:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HstIZicj6JIRHBPjWKD9RxcLCzPXhMy/NnOjPuLnc/0=; b=Pnoi2s68jYC19aj1
	uzhw52t4t2CdR/mJsKAs/N88g0IHMghl26oLg1AN4Va+9IxUqpQAoOm0jPGk6bqo
	DFs94HD7JsTy5iS9fVXmu3w9mXu984IQAAGQkZC3ENFLsyQFni1bpJRiaOcZadhS
	cT8f+ZpbKDQlQ6y37YFvGNMllkzsHDBavrXVuHSBjyBim6LH5xqoHHTQRsNOFq3k
	3o49UpK2yVgfLyVksm3lpLuq+g5Z6tZJnvMZGd+P1oAV447NGAa+hvvq4vPlDZZg
	fyGwJrnxEHfA276cnA7z2UVKxTEoxZeYxswDTa12RIggbnlhvPcIM6Q54H9CdoAI
	8DsPsw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm313s50-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:29:44 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f3969a2a7so310398685a.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:29:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797589784; x=1798194584; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HstIZicj6JIRHBPjWKD9RxcLCzPXhMy/NnOjPuLnc/0=;
        b=cut0qX+Xt7afw7qjV0XKgmDHQe2HTPgNw+IEfe5jzbRn+aoGYpZnynNoI3ufbyL/LJ
         mbet7DP8vgaSVMBhTjjBlQ02jpEfDnn1My0dm2EdqEnOsK27LMmT8WptfrFfBoHmZbOS
         JpBEj6fXuVzVcmPKDBhIAFrclOP1gl6PWL37j5yEPik/vdwJJZDvOGej33jD46BDcRSk
         eHhAlyZKGgpnzZK3vfS/8YIj/w9Nn7hChrc8X/M0DSRmA0hWqkM+eLB/tYF67KmH6jje
         n2vNYkl4UlH6S/MW9A9LSrzGYnY86HUdJRGLkixjGv7vvjiCfJeD6J4muMCFw/5AKDkx
         R37Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589784; x=1798194584;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HstIZicj6JIRHBPjWKD9RxcLCzPXhMy/NnOjPuLnc/0=;
        b=HFbfI9iuiMbTPZxna3W0AiR7mkIHTDYjUaiJoU4iRY8fnyOpl7BSt6LDdll4GgN68A
         /aEHr+yUmxR/5uIgSqVKZTtcOybwsC/A4SjJDPef4wNZ7BaRKGSWtGP5pqdaygp9gqWN
         e1aPDtaHWA26dGUQ3pft+ImQ8GEPAMpSL6dEwyhvhXRIpxREv541mDj7mJKYz0jS5KWA
         5nKE1R/298gpF7Lfgha3+KSfAsKriSAh4h/GYuiU+KXgXPTEnX0L9IAudfWnmIJq8wOf
         tDdGfiHxA39atE6B/Qe4MNi1VKAc7K2YdSqVOpsNdZQG36v2MP5uUutjsJa7ID0xyM9T
         INQw==
X-Gm-Message-State: AB4q+uFQBOo9fEdKqd6jbjIKJNl5ckDQ8YYmgbnTmyfnKfa93zKjP5y7
	xMNheRqrMZd0uOAsDIOvWw4bLXX2qrdcxc6uz0sYPF9z5JDvLmzRbuaOM3F+5Pd5X4+Td/O2jQe
	Kem8F4Bj6t+kLNots1yp28BCevi4dcScbmnl8S3DVwfAdDyCg55Cill8NJccF4RRanKEd
X-Gm-Gg: AZFdTZdKQzCSitbEdWVS+dRoGXyGmqJcv0/e0ifWqDv6pi3n7EXCbjIn53E30T5V7MP
	Lvz4FsiNNw3TRW6p7LpsU5YBGHrbKtYnE0Y0uZE/WGA9HWgPPBF0YpFcmGEuJGZXR0YahLlFkDV
	5CvlWIXpHCOCpPNXFjMQH9Xh/h1VMFzufU0KexBt3eRuIwbDUK/RxK1Yz8/byxZrJcDKWlK9iBK
	kkTj7m499/MRXyffrJltlybfK54DGPS+Fol0sza6ZaM1agNOJEGshWT2DTTpLVTbh7FbogRXoqI
	JuiKGfKqN3P8wzch14M1tMAnFFbXw7NJ6wOAOdyRSDL+6BLnjeM6+qXn4J4li6GnwbFNbej6dzH
	Gr1bHA6iAUEAd5x1MvcmGPmQ+fJhL2U+DEMq8ucrxzAYatHKC8iOFKJRPFZ9x4l6KKvC75jnzaB
	M2DKOdi4vRKf9LuPBVUZscRVVzr7yPxCBob/H92p0Z+WjQqVbtytbukMSzfekxt2mMpF7zV2LcD
	A==
X-Received: by 2002:a05:620a:414a:b0:93f:228c:5301 with SMTP id af79cd13be357-94f13843501mr976161285a.64.1797589784139;
        Fri, 18 Dec 2026 02:29:44 -0800 (PST)
X-Received: by 2002:a05:620a:414a:b0:93f:228c:5301 with SMTP id af79cd13be357-94f13843501mr976156285a.64.1797589783485;
        Fri, 18 Dec 2026 02:29:43 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46d19f1sm20585215e9.2.2026.12.18.02.29.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:29:42 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:29:35 +0100
Subject: [PATCH v2 1/3] dt-bindings: clock: qcom: rename the Seca TCSR
 clock controller compatible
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
Message-Id: <20261218-seca-tcsrcc-fix-name-v2-1-b2c23a755b4d@oss.qualcomm.com>
References: <20261218-seca-tcsrcc-fix-name-v2-0-b2c23a755b4d@oss.qualcomm.com>
In-Reply-To: <20261218-seca-tcsrcc-fix-name-v2-0-b2c23a755b4d@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Tyler Baker <tyler.baker@oss.qualcomm.com>, Lee Jones <lee@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2159;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=MZiCXxCTxRupwbtZY7y7c4Wa5EF5nCTpMFviuO3V56c=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrJQsR1JXWrO4j0Z0W0UAkRvVik756uOIWYaTX5
 1iYwHvjK7+JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayULEQAKCRAFnS7L/zaE
 w6AkD/4tyrRH9lSfR5XkmSqqZNHC/tU2UedMSIbcYWTPICWxAimwmWjV/HpjfL/RF6E7VPUoRNY
 I2Lj05heOUoWKqpljXO1uiD2Q7MlUqRLTtcYZ/kfN7sk+oXUVsUbmfg2MtFIbVdxQ0Z/J88LA6g
 hZUrJQheaIu0Kua5eE+nLuvlbLFtpcjF/HThXtJqSNLYWUTTPwp3xgg1PSgaGJjBawhDtuLio9J
 nGX68ocEFmmNjRXxONKjO4P2hMIfIXQEC8H1SAmXNCEvDtL2bpozcM3OfuGWx0fh5vmUOHdgQyU
 9ib1bnrkG9HXZNIengU/cSWRA1jSb9k9HOKH2G+Og8wN3dgFT9pOyqz7WotRJGNQ2ZlclotPvQg
 kCGoKvJ+zgqpGk15anKLjyB+CImkQ0NAmiSks9LUiQs/VDHitBpnpeUwweor5nGUeCuktMRWkUy
 CKCZJLUEz4po4ebT92UaCOsTAstZs72WuIukxzKLeaKYBd+vJ7NInn5miSL/7NnMFo+rXNt6jg3
 TVzKTzuEvUkFnjugWoKjw/YxjgAClWpSZmUXxopIxvSwUdUzDdhekpQADY/GcBtQ42qzpXdL1wa
 v7i0N3+9V03Ce62kOZeeHe+T2sO4qCzRfSFuK6fP2ErzlkL7h2Q4TaIkSGoE6Tsla0vocAIG1bJ
 TfazcBDUvNM7sgQ==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfXzNtYtBA2xN+C
 j5RXZtnm/Q6k/YNKFAG4oLHvs7Lqnc8yOSNDeUqYmLoE4xgGzdOuFcNFIV9ExAEtroSPH7GPAAS
 9NEmnj2r3YM8jL+moAatik0XtnhVFcY=
X-Proofpoint-GUID: hvyv4UTmhKaR0fFMJWUTW8oENdxMKdHQ
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b250b18 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=0T0GSI-QCUeNIzyyRBoA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX5E3+74RHkBop
 aTh5m16XrSUOl5FGjcQPEm++UH7Q+/Vn9/nGrQBEE1KbeHUvr6FshYvJczcafqgHMgU54L+QDX+
 RwZ6UJo/mkI16cN5aUp/vYqb9DmIbeyIYZzVkM3fyJKka+Oqkk5q/gil+sEEWhPqX4Ktj5xcklZ
 6WGegtELLKhihxwupQ58CcXTX5SDl8Bs1Mc5LGL72MbSYLnHTpWko/19P/SR0Gtk+Mx4jxS8ozj
 sh8QR1tGtIAjNBy2eKAn6C+l+LvgNIXXXpy/51YAPh+4DovMgCDTJA+Rcxiv6cQwoAliBioFYgw
 2IcuQEmLsWgSVTGujpYLuz9mKQoIrvA9m5ktL5TNacJlZV5t7sWHPBulYVAY4lKDMfv1F7oqzKG
 EkX91jWXTNSMJnl3tl4FpdBWC0xkXwr8M4s1J06euIZ83egvN5z3UXDFWXCW/mY56h1JZwiL5AU
 05QC9y3YiIM1eBle/sQ==
X-Proofpoint-ORIG-GUID: hvyv4UTmhKaR0fFMJWUTW8oENdxMKdHQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180041

The GCC clock changes for Seca used the "qcom,seca-tcsr" compatible to
refer to the TCSR *clock controller*. However, on its cousin platform
Nord, we use "qcom,nord-tcsrcc" to that end while "qcom,nord-tcsr" refers
to the register block modelled as syscon and provided to the SCM driver.

In order to avoid confusion and free up "qcom,seca-tcsr" for the syscon
device on Seca, align the naming convention between Nord and Seca by
changing the compatible to "qcom,seca-tcsrcc".

Fixes: 2606a05944a6 ("dt-bindings: clock: qcom: document the Seca TCSR Clock Controller")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 .../bindings/clock/{qcom,seca-tcsr.yaml => qcom,seca-tcsrcc.yaml}   | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/clock/qcom,seca-tcsr.yaml b/Documentation/devicetree/bindings/clock/qcom,seca-tcsrcc.yaml
similarity index 90%
rename from Documentation/devicetree/bindings/clock/qcom,seca-tcsr.yaml
rename to Documentation/devicetree/bindings/clock/qcom,seca-tcsrcc.yaml
index c1ba7827cb83c26fb99a3905c287426cba30a4af..55d3db131bee7acc030fa68343862d1ac599b98b 100644
--- a/Documentation/devicetree/bindings/clock/qcom,seca-tcsr.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,seca-tcsrcc.yaml
@@ -1,7 +1,7 @@
 # SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
 %YAML 1.2
 ---
-$id: http://devicetree.org/schemas/clock/qcom,seca-tcsr.yaml#
+$id: http://devicetree.org/schemas/clock/qcom,seca-tcsrcc.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
 title: Top Control and Status Register Clock Controller on Qualcomm Seca SoC
@@ -17,7 +17,7 @@ description: |
 
 properties:
   compatible:
-    const: qcom,seca-tcsr
+    const: qcom,seca-tcsrcc
 
   reg:
     maxItems: 1
@@ -51,7 +51,7 @@ examples:
     #include <dt-bindings/clock/qcom,rpmh.h>
 
     clock-controller@f1d7000 {
-      compatible = "qcom,seca-tcsr";
+      compatible = "qcom,seca-tcsrcc";
       reg = <0xf1d7000 0xf00c>;
       clocks = <&rpmhcc RPMH_CXO_CLK>;
       #clock-cells = <1>;

-- 
2.47.3

