Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380793;
	b=pi8NfB7WG/peXE70RAqM5L/vk7Ap7J6SJZ6irDEX2zaG3UR3NDREfSGaQTONzHYEFBEk
	 d4aqG4um09VtHOVIixuu2vtOxSnyAIJgu+97/QCnmnzDVGmQ+REubtfzOVR3grq/zMRW+
	 qzr/ZffU284VTUXv+7gxO7OPZs1gBRMoVPN9Wb3Q7IUlPaGSQ8/yXA6eCEER0ryXA3EI0
	 gidCN6tbIlfThoIgsBaa59SpcyvzU8uvor7GpC173QvbvlIiOLTpy09vFbtqDDRHlMoxZ
	 FVfbao3FsFni2eAuPrREFiC9QacvT2DSrbDfKbW/9Bww69xDP/AquM9O1K3uER9mt/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380793;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dyVGJRIl8EqxLeMxoISCmR3OSDXgvdMWsMUE8w0PbD0=;
	b=wP/VwnaCMmgGVobQoCpRIceOgZppLMm3+S84/3CGfXwfDqMDoGktIclzy5yruIiCV3Ic
	 mgOryGPl79jDJ797pYBOWJRBLDBi0b5kQ05CAJjGYnOpQjAZMJizOZLhjn1jluF/8g4/A
	 GtDXSrg9ylxDTzWK04CahM3Go1Jlj1/iUxDc41F6LN3/qjjWXMI5VcmPjse9e12JfCdrC
	 Z+z9ZporQK+nFGBJb+I3xJJpPvZ1SF41s68N9/reci5F5dOokDKmTNxdi93JGgZxfEa9j
	 vQ6owuQtWIO8LjIN/G/niNUn+/xv6OmV3yl+Hor5dX9mzepp7ACC6ufqbtD+LDL2R4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IdN8xDCt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fZsP8Pgt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C659D606A326
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:26:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C659D606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IdN8xDCt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fZsP8Pgt
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGh2e1982899
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:26:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dyVGJRIl8EqxLeMxoISCmR3OSDXgvdMWsMUE8w0PbD0=; b=IdN8xDCtsUZuRODl
	Yr6Mh/Xug9z5Yjzg0V47ONFO/k2oGM94/3ATqqaJDsn6c2yHXxKB2R9XyufVFuKx
	Gjso08kGzr9/BpbdD2+F81tzdlu3UZv8jpCqiz0EEsuxLfaTb5Iz/fdhHWuP7NFL
	PpJFskMsX8/vtdcDNj8+AJVsRt3P6gWc0EAmoNtgZuxN7+7w6+aiUD7CrFX88+LM
	iBMYMh4bxCIJubu9yfBTBTEiJ3g2Sv1HwfpkO8WlwpJSp/FQmQ6v058bzUzNJy3Z
	8y5rYLdwMCwh++szeSC7hmpzMKVGuxml8S0KUM7lYJatIsdpaCoWnf5mTnsjgsL5
	uDZCpg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0cfqh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:26:32 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55ed4f0a7b0so24077921cf.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 16:26:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380791; x=1797985591; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dyVGJRIl8EqxLeMxoISCmR3OSDXgvdMWsMUE8w0PbD0=;
        b=fZsP8PgtiBMmaXWacv2a/hY3YeQRAO/a/IXwDsjFtBHq8TqN7fME/RycnUEdC0ku1g
         AnbjKEP7tZrjh5TF3AtJRwGUvvba7WRm/MJteSBQaSnyODVyIrzM7FYSOSrHJVNS38Vh
         wMOe61Aelqfn2cqxobd3OYbJCGfgmsAgyJB2p00DYKAi5o1eHAcps61sSFP8BZGM8W7+
         N7qgNdLf6Bu1tkMbsNMr7j2p9Bgn5PKWdIcpBbcfUJXWJW7SfV7fbcgGdz1H/FKPPXjw
         mv5uI4V5umT7x78rkcXtO8zfAbmMbWFQdIqaKHLRFwzf8tOr240afGoMyM8CJteypkE6
         0A5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380791; x=1797985591;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dyVGJRIl8EqxLeMxoISCmR3OSDXgvdMWsMUE8w0PbD0=;
        b=KR9ore06n6aAt6pei3CO8rubO20Es+dFOpOlHjqIExXSCWxnQJLk33c/xKOuRzt3Xj
         R88yc+seuX+24gOtnQVVdXGjG3wLk/m/vwmZGtaAKA8rIkAY5qNkZSUw+jnW6Hroxmag
         M29I050SuhWCxbLagCyZaIdNhUMsym5f3ZT6ZgqMu1NcCwAwKSRW8AECP0SR7ZF+hLyq
         qrhRrGnKyjYxOOBJ2++jLjtJOsbYyEiLP80k57kdC9FVpFp/iaf++H8ycp3WIdO1CCfO
         s9O8d8e+RSkmIL6S5oDmnsgjYpViNcktbJ4mfTUKnXBLXi8jpL2Gqqe1OsbRCJL01M3y
         wVAw==
X-Gm-Message-State: AB4q+uFdZFtzfra96DtQzJ46oI144YATnGFa+cjs1MVhwwW7nx2pT1Tn
	qhP7N3p3fS52tLtjFCTD94wWgVhH7zI9rGzHyomjuq87Hn2hFPYHp5xBd8B0JDEOHV1rtP3BGpi
	6DBAOrQwWXkBSoU0ixppaAVNaUvODGHPDkau1XA14mnWZ6ccy7mGf8QKVxdzIX2qfyn/5cjHykN
	gt
X-Gm-Gg: AZFdTZehKBX69IJfoAzw84aIbL8nR9MUFPrnPENX3vWW8rrzzYsEowNia9ujaY+4gQ8
	YcO0YPvVZjtwBKWMYVKQvS+NxE4QG8omQKijjprlSA7xoU2RCnynTuJF0VeNi9i1IdToZPwsUwr
	65mio2qAqvhwQgWnrdw6Uow55UyGn89wPiRcYPRn4T12GjGfULqUkMk3xeiB3a+kJpMAhu2NZqZ
	6s6egaq721COp9J2YTWe84m+aP/3owvSu/FXxOpjp6P4QNYowLnIVPFQ5AYchbBN+iw/eUrF+j4
	RrJ4KGYQjW5j9GckbyKEZISzCp6BaWIiW8aC1rHpdtYeGiRqImwNqQ7ph90mkPx/Fg/hRQh5iiJ
	Xx12Kk34+r/J4P4AV30RIHA2QCbNwh5jZrmlipi2DxU/sIh/e/vc3UTljgGxZ0jtMUe4PCHQphg
	C/mJJo00meiCia7wQDPU9/JCJyZUTs9Qmkbrwe4ud+n0BAZ7F0trpEzgiYr8aJm5lqKpji8vSC
X-Received: by 2002:a05:622a:5d1:b0:55d:3682:d238 with SMTP id d75a77b69052e-5603fe01a1emr7353091cf.16.1797380791124;
        Tue, 15 Dec 2026 16:26:31 -0800 (PST)
X-Received: by 2002:a05:622a:5d1:b0:55d:3682:d238 with SMTP id d75a77b69052e-5603fe01a1emr7352601cf.16.1797380790705;
        Tue, 15 Dec 2026 16:26:30 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:29 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 02:26:11 +0200
Subject: [PATCH v3 04/18] dt-bindings: phy: qcom,ipq806x-usb-phy-ss: add
 the MSM8974 reset and supply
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
Message-Id: <20261216-msm8974-usb3-v3-4-22f424155c58@oss.qualcomm.com>
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1613;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=IjpANmTie0Ukm6uvP6M+wKNryzMBpS2XIqZv514/CY8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIdqmm1uiwNtIF2K1TmCTyXAy7KrwnNMaKgFx7
 VojvH+dwBGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayHapgAKCRCLPIo+Aiko
 1ZDBB/4p2sDHJ4M5xTIlD6b6+CcZxvsyboaGL4PwIQhcPJTKvb24tEIIEX/Kiro0XtpQALpeBJP
 JahrMcTROPV09DAilLLiVwq+G5XuSOPweUfEAeFdyATGO0gQ6gZWWM1ocd755nMUOZ/fyDWRIbB
 J4sQ8gbOSgI5Yt1/Jmp9z3VPJu61ZbPQi8p4vXt/FoU9Q2XjsEk6WbbyPybb8zMhyYJYUztEAys
 V46C0EO7tG7fy+P2l0hlW1tryTD2ZOMu+z5yLHlUoD+djK3gyd/9IrQyPDH9/KwD9+8FZmgioAY
 8CjwH/utNDlN45uD1ZAwyVwRFggwr2FS9pCUqz1gPk52BF5k
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfXyxU/ue94Y6vX
 zeyFnPVYvoo/4uMObuhH/JjqLUqKkq5Nrnza2KrFJz1EbMRM7DIk7BLVGUVACjcsHbBy2Q+a+lL
 STuxdpiYGocELokyQfurz9Nv+981uRCQvW3G+qIizZQdNIWnz4VYKIJoyIBiBD29ywb7FxNuyrR
 CTu8DJFgLa83YitSmOU9H06kOkLdmgRNc+QHh+E0jtWSVum5VB7mS7bnGcBbh5ai3dKkAWma5/W
 GZx82vbXQps7O7f0MhzwfOJ4iexS8VqTbm2JEH6UgNGVFMNWAGw1PYDblUf2RL/WSBiM+V/WyoO
 3oEhPq8IGsi7553tng3/Ien8MsvKVflnlhW3/rTKv0/3fo6CihkDL/AXDkIEmEa3xAisWa2tL+W
 Mrdxht6mz+KnD9BvGhXFcSSXXuGivNPL201V1qc1NugH7yrgHh7a5j61zH+NyKtsCcNL3V0NFq3
 XzNnqVmA8xTBmXgvAHg==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b21dab8 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=LEMT2X68svS8ouk4hoEA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX4Hcg7FzzMqqs
 mUlRCl+MbqZQD5lOcwoz+k5W6FtErEsWXYgZLeOaSW+SflyWSMTiz83X14zufkSrLKljC5kXoAD
 Z9M3TZxqxtZA16gNspsBYrC/KRTdAPc=
X-Proofpoint-ORIG-GUID: 2baqHgigiUpQBLBCigrjfFrQ92npdFRj
X-Proofpoint-GUID: 2baqHgigiUpQBLBCigrjfFrQ92npdFRj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001

The MSM8974 SS PHY has its own block reset in the GCC
(GCC_USB3_PHY_BCR) and is powered from the 1.8 V analog rail supplied
by the PMIC, but the binding can describe neither of them, leaving the
PHY to rely on the bootloader state of its block and on other users
keeping the rail on.

Add the reset and the supply, required for MSM8974. Neither is used on
IPQ806x, so do not allow them there.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../bindings/phy/qcom,ipq806x-usb-phy-ss.yaml        | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml b/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml
index 67f86521c580..d535f36010ab 100644
--- a/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml
@@ -36,6 +36,12 @@ properties:
       - const: ref
       - const: xo
 
+  resets:
+    maxItems: 1
+
+  vdda1p8-supply:
+    description: 1.8 V analog supply
+
   qcom,rx-eq:
     $ref: /schemas/types.yaml#/definitions/uint32
     description: Override value for rx_eq.
@@ -61,6 +67,20 @@ required:
   - clocks
   - clock-names
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          const: qcom,msm8974-usb-phy-ss
+    then:
+      required:
+        - resets
+        - vdda1p8-supply
+    else:
+      properties:
+        resets: false
+        vdda1p8-supply: false
+
 additionalProperties: false
 
 examples:

-- 
2.47.3

