Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599336;
	b=qiozixq9TXjDUOdV9C3MKgY0r/r88yFIh3jaGIxnygntMYxYNrK0nXCuBCX472mniCcH
	 OaeZ1p6VFnCg3y79sbmGy0Cs3do/Y8+wjZnGN14ght5ihBTujDo2ReJqR6de1vYVB2rkM
	 BkZpm3cNoZfBgdWL3g0MaXo/miEZOF7OWXutVmGs0XkUYd6mMGfkZHtD3ul/h37XiODn7
	 tKk3Wv0hYbfkY/744alK1Lm2vcd+xk5I5k/TuiBRC/CLPph/QkfHtllvQSvosD5OIgy9g
	 bvJDOENkXvoMHsIX8/7PQWzBPgFGNL36+7BuH0ntl8f6VYwOejaJXWIsbEz2SqIVTAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599336;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=;
	b=Ss2B1rZlcmTx5W+RULqQ3HbGKlDZqjqKfsKIbw/NI4xXLtlbzHO95Fqo+nYvSdxLgOs2
	 r2qZl93Az6ewvNuuDx0KaiJmerQa9hXAbr78dnzVpk9iAqNwDMUhjsD8A5aibSstwVVzk
	 mMHNRm/wPkCF4Ylai/GmD4Ldar1vINpxVEW7ht4ZTjKtWM385XcvhGX1JGqhupo00fDmU
	 aDCybg0oyYbjxz8f6rwBzpoDC3YOaewESbcwtoW4yIBYiMh3oArYna4WeeJ1FEr9NaxD/
	 KSLN4HtuUn+NJH066SKpacxLWWmYlMbOa9YwNe4ARQ9M472Eh+1QHaMlCuC2kayw98w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M9Sk4UT5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IJdpiQl7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29BC2606A699
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:08:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29BC2606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M9Sk4UT5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IJdpiQl7
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfr8k2075045
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:08:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=; b=M9Sk4UT5J704nv/R
	fLvqv4Aq/dqLaqiTko1sf/1dKeETeaxKv7TifGaveqylu9tjdUFfXcRIpz+3bjz5
	s1WWnmY3PpvUhl8SchrRFMbPVPbHai+NufgHSw0uQEtAPIWqY5MQ6FSc7AQosmqr
	cJaxHTx/jBiDI78PbGPlJ89OPO6HCLgWHVgUlM/jtEjFN8WU4KK2gn4N4CckgM2G
	QyZkadPJHDWEis+U6RNBLHZ/hiY9a0ASy7ECWu8Ckp3psTO5xQq+LccGn5p32YHd
	jC6ZKLcDr5lskgdlsLrsRhwxkjQffV5ggzsUf/yJZfUFBIC+Jz+itm5VpORJj9zO
	4xVxBQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum5afv1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:08:55 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8b930598cf0so2698757b3a.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 05:08:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797599335; x=1798204135; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=;
        b=IJdpiQl7jqTCD0aoFD6CzxN1DHWBX0HKwBcQRn168f1jOBjb8imqJPBvt/r3lKAQjg
         /dYOt84b3Yk/HY1EgyVxnzxVRYigmRaD1CJSq4PCPi9WPtz2wSK1yj2CCdH5dsnIoSny
         Yf/SLNlxBTuzb9URKC8Zns3mBrgg1AQHv4eCtQRymYWYCg+SuqyQ3F17YYncTs6FdJ+R
         ZRCGQOzRVKRvWygpdtfkae6CN7dSs4AO0sDc5NxRK7n4gGuOpzlAG3lG7TMxzE3tfZsJ
         8fUCZoPZ3Hs9k0JwPpIoNeodaXEhuG1iG+RLMhbsnkVDh4Hnf8KfkC8f+2Duy3aJ9YVN
         93QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599335; x=1798204135;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=;
        b=Rx3/zdQC4py9LWbQ60zQK3lEqe2W2KOoX79rQENqiDGquXYqvzu/BfPWnQxhafeZxk
         PCKEzInvTa1FYmgv8iz5ZADb7di0SQGvjgltS7XT04/ZtSul7/JB5g/qg7HUfJRzgyLa
         vdEmUMxrK/I++R996VcnWdmu1gDrcM6MK0y1BdNYykCfRhOoR3DFNwVmQwag/e2mgHEM
         ywuZ+67s/1epSA087tP19G+hXJSsec2WThnNhuOcbs0kMISlFyJ+dDvA+VjArG9boFqo
         0VAgkMIYVee//jiymDYU4Mpm5iY1LL7hL5/N/DcNxXVDv7T2AEowUr2BXc8Kf0QolZ33
         3+JQ==
X-Forwarded-Encrypted: i=1; AL+hErHz3qwr+pg3RszlR0R1NNzH7227iONVu9fro80ZWzp2uhkAsRZcz6cY89tqfQoOxb7o0pYtFqpd+y+xT7je@vger.kernel.org
X-Gm-Message-State: AB4q+uHkmWqJTCqJZCjM8ekhQI1oOouScGiFTIxnsopQ1kpf6BeDFEiY
	S51kScF5odNCw4WR1NoCdtah3+SOTfflYl9RZ4tqAbbT5Xjq8iky+lQ0OVLixnL4HRNLkZ0b/kN
	vHIwTa4+gyCP0m6bku+N2A3rmqfi+cMzWUZoh/MtvRJF8yKiUNY1mK7uTyc7PdoCPO04N
X-Gm-Gg: AZFdTZdQKva4FvfM/kwYy8CfxPGx+iF8WQWUVCza1tlV0oHmBY/w54U0TMB8iDDvuqL
	3LMuDWpGhlxSZLR5pq6N1eMgpUzDUVWnyBUHkNuHroFuNE7vcak8ybWnBBslmtIqIZCsc+1I70J
	sfxNqvbNAlIdtZWS6vZ8KcjEr2QhJQY/ZPvF8lgqQOwpBZd24X+zoh3mt71PNtmGcB0iS3bI5V8
	NQmROQnRaO0qMo0XH59c1mt9kxix1xoCooW0oGdgLNEQumktc+hDDU9F/sf8eqDcla8DSt2NvRN
	eOEYgo0VI8kbag0tZ0gZtasSkuPyDve6omgWBOYXln+mLovebBSswpNDQpsmZdOCvzUS3J2HGSD
	7Dbhv1wvY4HQzlQGXVDtdES/sBrSree4p1/Oau7LagN66mcMtS+EeEYNzYoM0/ymVNyM+NFAim0
	BgQ7ENDLy+0ns=
X-Received: by 2002:a05:6a00:3c88:b0:8e1:5e28:e062 with SMTP id d2e1a72fcca58-8f2124b3241mr4408760b3a.56.1797599334762;
        Fri, 18 Dec 2026 05:08:54 -0800 (PST)
X-Received: by 2002:a05:6a00:3c88:b0:8e1:5e28:e062 with SMTP id d2e1a72fcca58-8f2124b3241mr4408703b3a.56.1797599334231;
        Fri, 18 Dec 2026 05:08:54 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970363csm11031645b3a.10.2026.12.18.05.08.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:08:53 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:38:32 +0530
Subject: [PATCH v7 01/10] dt-bindings: phy: qcom,edp-phy: Add DP PHY
 compatible for Nord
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
Message-Id: <20261218-nord-drv-dt-v7-1-4c8863a69d98@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
In-Reply-To: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797599316; l=1366;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=htFubjaJPIibVGGK/b3gnFKqJhVT4tGAGnQz5T8JsPY=;
 b=gTh+LSLQdx/6LcHTICqQO6787FPKzMSCweMmzHZTv7DQxaEXb3LbUjhaeFLkQ/OhqEBVVnUTX
 38IvtH6tStPDp6oAGF+oa92HpjUAL34bg7lQLuMblh2DYzpEioVBfSL
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX4yrLUNI1vQgn
 8WXdN/sXIYSW8VyMPnghHXbpoW36g6+GBD+PNG1D6kVFk7s0+/Dgnx/xYP+4OUxs9jIHd4bCTqw
 fnOFsED360N/b4lxQyrx5I9VrLYVggbYymuM2IjCf7ArG6MviwdG9CE1TNM9zIJgtEOX9rWD898
 AzNZWv4xVIF5UzJeH+djRPsKZbhDOgV3EV92SDJwlT00mnujAYQvtt7QwT5/eEVpP6U2IFdLql2
 dWEUP+ayEHmIGoH40rJj5JuJIbnevNJwngunXxCkG0SWrNZr2hFEUiHJ4LUkOYIFXHtqL9HqSji
 H1GLhlFyMlnaIT1dY3wBTqHyIsAD8RpXpGIFbiVbklTAhR1WuMr5hpV15cygqzmVv8Kn5WVcvwn
 rVdyYm7McTe/PwwYljFlhaugzedNPYdhbSH/9f6u9JWkdfCgRR0Zs2kdi+W8+yWhZ52Eg/Ig0EO
 8EbGU/zmYo5RO8ELVRg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfXyjJ1fubdyzpU
 aMszJQ7T+djnSGvbp6paeleSr45sQTKBxHP4sT30SYFVCHq2iEm3aRehZue31TNxFr2zKxcebDl
 AFxVrji3lzamUkGygw0xXQUOOr7XxTI=
X-Proofpoint-ORIG-GUID: paAKylHYrI7qrE1ara-o4WPVrLygkQ4E
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b253067 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=kfPMoZk3nD7OVdbVor8A:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-GUID: paAKylHYrI7qrE1ara-o4WPVrLygkQ4E
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180052

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Nord relocates several PHY/QSERDES registers relative to existing
SoCs, so it cannot reuse an existing compatible. Add qcom,nord-dp-phy
to the compatible list. Nord also needs a dedicated ref clock besides
aux and cfg_ahb, so add it to the allOf condition that requires
three clocks (aux, cfg_ahb, ref).

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml
index 0bf8bf4f66ac..0ff07ddcb76f 100644
--- a/Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml
@@ -19,6 +19,7 @@ properties:
     oneOf:
       - enum:
           - qcom,glymur-dp-phy
+          - qcom,nord-dp-phy
           - qcom,sa8775p-edp-phy
           - qcom,sc7280-edp-phy
           - qcom,sc8180x-edp-phy
@@ -74,6 +75,7 @@ allOf:
         compatible:
           enum:
             - qcom,glymur-dp-phy
+            - qcom,nord-dp-phy
             - qcom,sa8775p-edp-phy
             - qcom,x1e80100-dp-phy
     then:

-- 
2.34.1

