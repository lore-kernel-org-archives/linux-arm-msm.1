Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635190;
	b=o+RBvGlrVLedo9xB0X90aLgdrngnOsB/umyLYCsf4wcUzXfyPYej1LS9iBOha7Q82Zwk
	 K+kmTl6wyYUrHcMjF7TZGxVIGS3sv8sdWdfPxeUEVNhDuyLb3xSUI8qwdzNSSsp1eDGLa
	 X9oAYN27Q9XUkTQKYkyqSoVnOh+z13dvtHEBh/EgxCACgWaCMZ9b2bFHrAyg2RKjKix1b
	 JiyTGJ/sV+LkZQRuuywex1RTtBfkb4qON9E7m4fXW3dRAJIL5IEIKkgLzsaLoTovcfTHY
	 3BtmvlmQTQSD8gAp8o3OT87jfhkL3XDJS0z1JgOnRrRY4Hw+P0LphtlkX8XMEDG+XmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635190;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1oNOklJOn56nAcRSHrHdbDoD1JhCkL/T9A1Q4+usY2c=;
	b=eNaEkNIA5FCSIavt3SX+g1zcAjKifBZ85OZ7oNIwHcc2QhDB2GGnhmzF9L9FdmqMXJjc
	 JxH5qEvmiGGD36nxWbIIxHMDc4DqZrLDOa4ZywZFNINBNUOdh8xxNWrGbNAi7zdk3r/vw
	 NWb7nbwvumTedBH97k0OcoTXrEpYhtSUErepLVuJIjl9LaWkIngtBXd/I+a7euGArR9VM
	 bxjdZNt+o6NIpVzMC5tvTZDoiywa9yT4sjZTvAIAqkxxfwTgFoLzzHnSQmryuBkrGOAzv
	 gkvHgC86XVMtr7IvKQ5PioozRhiPpMWack6kkKFSzi+G2kDG7CoK9LKVjrW3JDm/d+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="N/IiOqvH";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B1xGwQkg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4946E606A681
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 23:06:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4946E606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N/IiOqvH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B1xGwQkg
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJamEq3542608
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 23:06:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1oNOklJOn56nAcRSHrHdbDoD1JhCkL/T9A1Q4+usY2c=; b=N/IiOqvHfDvD/NUx
	U6A2X7C0bLY0Pj+Xr/VhdlDdzFG/FRbvubHj1/a/ksaGO+QvyAHBP1kYx1zXCC5C
	/v1E1a82kU9GMMMEenXTf7OZ7pZsvmwl00fgJujC2fKO+KZyX6x4wCVyal0hLwys
	3xCfx2886r+gL/WdXZqQqC6kybNCWeL0vxkTLDNY7AvlO7XoPPFqHs8UbdLkCrp/
	FCuLmtll88ei0zPuGsFv958IJaLfoIlIxOaPwzepN25pcHZ9xUvJKvS5UcyS+K04
	V1jsnGc+W56KNyGDBZBnEEiQ68CBYCb60SIclCDLwR7P06Gl3ALJAVwrIjnnPF6C
	sKlYTQ==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnb4rrk3b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 23:06:27 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9a1868f1d81so364350241.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 15:06:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635187; x=1798239987; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1oNOklJOn56nAcRSHrHdbDoD1JhCkL/T9A1Q4+usY2c=;
        b=B1xGwQkg24KIRwFVJIH3DXBHgbLOpMzhQBlGSkS3Pi97y5+1BQWgDPRmtwN33526NL
         JmqBQAUyq0VqtRVPf3ayMxHX+XC90LmF9O51ssue40Yz3GE02HMKVcThXyxn9Mjzhuvx
         nF0iPfvY6UJIGoLO7Sk0SH6YiHym62CHTI4DzfHl5bUZyj+nDbfr4ZouAFshETf8C7uB
         rRCpeSs0h9uVSfLkT1CvkN6XljkoksOT7uwluRCdSAtA5Evb45/UiPQJXq5q0n5ffUEf
         mkJBGDoviagzblIYqBEbJ87PM6snBwMQJjoRAjbwo+KOgupvSzxsXubT+YtwtLdiTIe8
         +fnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635187; x=1798239987;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1oNOklJOn56nAcRSHrHdbDoD1JhCkL/T9A1Q4+usY2c=;
        b=LLUsbektydoDiNBATqnxznDeRWl0TkVVjBnSnK/EwU5ZPvb+AvsNTS6nemcDkDxmyy
         kxu3e0/nWFVboH9NUrirozfC74J1rMVwystkRwpT95nW9TnWIIKAUEgV/3qBpYidFNOa
         yXik8TTN625f6BC3VJOmShkDz8ofzu3r7Gokc28xmF9RdVaMVZqaxO+x0bZLPuqKg0uU
         iVHzVoXmjNad2NdciIn0PojRXtfy25HaGeFpmMTv0DKmAwPKifU7LykqvKgV0uy2fhFK
         RKbP3lTdpjw6Pnf134WyPsRB36xKRUWP5ufjSgk2PwaH/S8tmIAhEKrgcsnHsEdMjpUm
         yy3A==
X-Gm-Message-State: AB4q+uHqSJUCY2E95TzP98X820YzxI0xOXfL4hviCd+FpstV3KGug6oc
	GsxxX2E8PpkaDcIJ34/srxnY8AqrFljnXqvL37rtuxU9nAXghK5pIPWTLIWugH2meLDnfrtXhhd
	4axtMdpzxdC90ChR2v6P+I88W6T+05CoiZpkxdT3nEoXva/mAGbTR1Izzi+4ik0C/zWKQ
X-Gm-Gg: AZFdTZcAq4HOCrXIr+fylaruDsPk7TlnGN4LYCRt55lf/Nmjmg/UhQKv42pXzjgu2sT
	kBy2nVB7RdmWFZD2Y+gBYElf0e9c4qM+6Pt8yyZxNkDZDenDRwsIzq79GxgQ0zHdYkSI7ixfxbF
	0g4/LsggXDbLBbYS8dguWvnGg2pNVy0D47aUIHks1gGAMy7tVnyNOiv8ZtGKy3QrZtUTcT825LM
	9AOIDsMOWL6lvmk2+P0z3UJO43vPJnhInySSuwoO/IzQ++kWWJCQ3OLlqQjYV/392+GOXn2NAfx
	sJrWGqE7sz0ogkmEhaSr6oHObEu+DiCsXTOzvtzK4hWo2xIoYFVjfhsmdoBPhrLCN15i75bjd5I
	U+6dg7LrwFwFQbLPVFObSTtM/VTfEDvEvLKvTNNRctaguxi14TmDrR6ogNqf7s0VXa3RYS09u8t
	RX+Pom4suhVcOM1R9MTfi2Bl4A5alTRdSL/tGKXbLLqgtMQtivgGSBQE1bAOc4R0jO+I2c15OZ
X-Received: by 2002:a05:6102:a47:b0:7c3:2b19:6266 with SMTP id ada2fe7eead31-7dd908971a4mr53542137.22.1797635186527;
        Fri, 18 Dec 2026 15:06:26 -0800 (PST)
X-Received: by 2002:a05:6102:a47:b0:7c3:2b19:6266 with SMTP id ada2fe7eead31-7dd908971a4mr53513137.22.1797635186020;
        Fri, 18 Dec 2026 15:06:26 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.06.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:06:16 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:54 +0200
Subject: [PATCH v16 10/70] dt-bindings: mfd: syscon: add the MSM8996 APCC
 global block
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
Message-Id: <20261219-cpr3-gfx-v16-10-1c47a84870e3@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=983;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=qLxAPvJ0EpGqyBLpyvRcbXuuq2tiZ6yUV2qnKHUKSEM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwi48lcDkDUh7l3gx/XT2OW4B2MY3usiFidR
 VXSZTWP9UKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8IgAKCRCLPIo+Aiko
 1apJCACX93NeZyhSbFMx6K4LWwuE5Np+DGnE+0ECIGSMOidFoApCwVh9byr85YK5VB6Mp4cFdxB
 lExs49fR3b1PK+QfUBJ3MRnKLlBuLch+1/rOh9ia37E6IylEkRKXKAXpVGQfZI7I1k+BpLmnVKq
 q5mvq1dCbAOS5ZMue57GTL9DOEx8yk2SpMJpBDakxx4D1lyQsX8OMoIGfwfsNbLs3bNASZX6dZ+
 KSZKApbxcLhD/sCPMdRkq0AeBUzK+7cSPlcz8JbYmyZ/aELx+U+m3XHfTur5D4DzRYLgEOFidxi
 SPzNkWdGzvraF7ge6AJPMNW6vCqN3PXyycQB7xuQ48pLlatc
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: ajdV31cV2_YCs36QvYAf6vuSen1HYTHQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXwRDVQM7OWQcg
 x2U1MQVkpb/nxYfn8TGns42I0u2jPO8JBVlMvXDn+0JXSWJ8+sXBvqGqBmDCHzSUVM4VtldmIFr
 wfh7pStvTpiFqJYjE4SUx2lqaRpCi+BoBWMuOtvop7v7kkBpF+jfR5V827w4YT33gypqA3S9QTX
 don1AB8DsJLlsPnh8LxS6vMCyDRMC1JLR6BvTa0J+UMUE9L6fjO981DLnS1YnD4HEc8cvXD3+6z
 OXUW4v4mAD2xmPvU8yVBm2j+wfsb41NCet1BxU20I8MIbjlNP5tFQ9oD+MveALi7EwQl3JqSG/Z
 s8q17g3igKIeMAP8MXpLRGqQGwNSLBNcCY/QD89y98286MUqQSl2ZoSKJFNsJh1I74l+jCb3GbZ
 7HqITcI2baotlKxXUEUAIOs5oGbDZRxShn/cGBg31C0in5m3Xcd2uJlVj6ccLK14jPX8hoQXche
 osD3hDxTC/Na6EAAJpg==
X-Authority-Analysis: v=2.4 cv=H9ZOUOYi c=1 sm=1 tr=0 ts=6b25bc73 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=6yU68FyUe7NTxhNvBrQA:9 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-GUID: ajdV31cV2_YCs36QvYAf6vuSen1HYTHQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX+kbv4IrwyrUI
 pjENwgLPERZ3cbzBYYhLBPbA4p1NwxSjlhdTgE0yU3f/nZj5YPRW1LrZSKg3Luctoa9YpzuUlxJ
 KlI04t6HlpNkzuOEkUlfdeL+9f8hwGs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 clxscore=1015 adultscore=0 bulkscore=0
 priorityscore=1501 phishscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

The APCC global block of MSM8996 holds the array power mux and memory
accelerator selectors of the CPU subsystem, which the CPU CPR switches as
the CPU rail crosses their threshold voltages.

Document its compatible.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/syscon.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/mfd/syscon.yaml b/Documentation/devicetree/bindings/mfd/syscon.yaml
index c8bf46035913..4be7edda3ff6 100644
--- a/Documentation/devicetree/bindings/mfd/syscon.yaml
+++ b/Documentation/devicetree/bindings/mfd/syscon.yaml
@@ -115,6 +115,7 @@ properties:
               - qcom,apq8064-mmss-sfpb
               - qcom,apq8064-sps-sic
               - qcom,msm8960-sps-sic
+              - qcom,msm8996-apcc-glb
               - qcom,msm8996-saw3-cbf
               - rockchip,px30-qos
               - rockchip,rk3036-qos

-- 
2.47.3

