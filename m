Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294212;
	b=b03NeGIPiIfIjufE1Aha2A9nYZSduWAveb9ai6qicdCqKLer+M+T81UJnSJO6Mdxr61k
	 4yW8ZEXY8b7oHP4Lu52WTfga/hx+5xgNfhqTe1o7oqiHGcD6yGXG23EILM9PkgWlph0Sr
	 UwmUeF1zntCN91p2bt4P9fsUsjJC9sy6e/lWNdRXAktrISIGtmJzlwoc3NJwyQlHJ6zP3
	 gjmTq68kzrbfrznwa3O+6Tc1KUzdxscMGbjf1QAByfvaJF0xP/wjBpEmSMNfTrgHT0oK/
	 remExQgHewIwQndpaM4M65mTuBltsYsiR76Dv5kD5kSD+LVhCu4WptBAltMdtl4LO8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294212;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=;
	b=08GvliUoDLqg9gpHvyCfRTTP0XKGtbhj0dX3qHILcFxTeLsECPItN7REadYYDa3RMUSi
	 5WimIbsZT5tvXPjHMs99mvnoFrELBAchmg/zU0NElPUemkEhT+5qHKOJcQ/f74RO9QgjX
	 lMr9t6tafnf9dv6fdK1/aK2FVokc+GOj6PontZRvTff7LwnHekGjNCdUD06e/k7DoWPbJ
	 P/atSnQ5suBY0TP0D9W9NaeTLUG5LeWL5hJou2xp5L0lTy9W53oYnZzT/RLHA4N5B4DFr
	 Bpse8UNYqUsB0X/aSvVGraNcVoL2koxyfD9YoC3Th1RJBodxbUb/9HLPvZeXk13nGRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SaLkgfsp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OVikviJX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C306606A332
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 10:36:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C306606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SaLkgfsp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OVikviJX
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AG0Sj3603333
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 10:36:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=; b=SaLkgfspDARs8Cyf
	oT5Pf1hbM5cFRwm6I6ReZqw4fo0S0k+sWf1c27aZ7Gbz8pRESn+6jLuRVwbxiPqf
	N/Y9V4r5oWbHvv8iEr1sZvKmQxItpn707y1WpIBE8RIF2EQFLj8ioAAOrOlF9djB
	k5ia1s1XZHIHTJ9dto+5TQw60gJDIvSn8jMItI/YyhbxUgUchiVmhq1bMbXQ1HH7
	geupBWOMwJYEnvxZMT4RK/j8aFrtn9IJw8KACfDQEr9Xe/IxcUV4UjME3AycC4jK
	QynthzpdgwZBJIbfqlW8QGKj7GH19SRExXIcjVgCYkHCUoNs/J/1g8Dp9bLD9wqX
	PYPHrg==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb4c98rdr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 10:36:51 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce0f6cf2a01so2169966a12.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 02:36:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796294208; x=1796899008; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=;
        b=OVikviJXTnZBXtWhiY8wnxAO3GaYD7Z+BOnBWIiWruX77ZjYm/FTAR6lKf9J+xPxHd
         xMuzz9OpUXxUuxMpSaVQ1RsLLRgMluIAP99Qn2Gkjs7TFul+O2DKr6Jr99hPy6Pyk1nW
         xT64KVE/b9giWJ9a2gGCELMswaj9nC8G+o52/sWbZy6UfHAEgNMTunCUOpKbvO6TBhOJ
         zINe1WfE+xwxdFXmFan65z3V0fYsMCWkjIOqAYaazyLEP18Zz5LzV8oseuAKOmA10Ft6
         4qHyKYaiC7916+uqacC0OAp5XUIq4MiO2waj2JMMqE3HPYQ/MRSr2PRqCegJFnamyRie
         vsgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294208; x=1796899008;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=;
        b=mPdSGCSAP6pduVsFNXD5dfYD7pkCtkWJPhrUGyBi0VLzr8sgISj879sAvicZ5CYAqV
         hdBZV3Zz9uUA2YMRdAkvUs//NwvOAYBCotKw/dfNdrQ1kI9m69CfAt6beVOTvqXHoE1g
         M8+aPNWqJ1HtBWHoWkHW2SY/ckOF/VKvD9WrBM1n0ldTZD7wQAvTVgyL1sj0oQ9KB1dP
         3BEaU/LZCm3Q4FZctFMVQQ3gUZdLPhjuyGLOyvL+qA5J6MIbgS1vVfYgKl4qHiGT0T7c
         xBOFVW/ZqX6/V8iJK1OtD+4lIUaCD5m5DO++R+3BmGf/KwYMgB1r93mpkUDylGXgcSFF
         kxUQ==
X-Forwarded-Encrypted: i=1; AL+hErGSmIaNOIsKDQPjV98BGtoQO78fmFCJQ49YjGls3m0q4Kw5NA3t8gZhK/TyGBWjexAD2eW3JHmHsyDHGLbG@vger.kernel.org
X-Gm-Message-State: APuU4Z/mp3f3x5N+bbWOLKpOuev7bDAOfyZKAD6ubbvkZeD8ILGttlOn
	lddHVW12qwpG3P6Ri29T8sw1c5y+IDXakn/FMM9sYGLdHZmwondYzB4LNq28c7T7+mjaDVBYSa5
	rr3Qi7uwl31TVoX0QnjA6I7KNJ+bzR6gIsp4o1uae3LpaktcZBm5wR18XjR55MrDfp9LA
X-Gm-Gg: AZFdTZc+QAGV+wto1SoQjd0gJ8f2v3YPEcgU5aSY1kZJBB7tWU1SvCIc921Q+VsE060
	QjGPAPmvpdKo2WoM1S2WagjjUz/TFxlm0ZlUDGlg/kqTsHz17EV7Qitempzoi+8LAUhnpUtGM6C
	AtDc8oA2qnN6vOHSElFTkMNAfvOgI98mvwNCrh7vo00S74J8HNqGVQHKbvfxYXV7M0tKKHFcBj4
	JjHHT5Wq4Q5LljsaLwFwqKJCDPnzOHgVLHc/McTeOFnZ91F2qC8cDHjngKcCqR2wSh5IrMNp1H7
	tZHl4Kx/zG6f8UMl1Pccu5+xRbQuncJ0THQGf+y7pfdEbMF9PPysAOQCCTT7P4qc3zEDeMcsrMs
	hoA4lByM+Zut6nnZFHD1fBWZGXkklT5BFEIlktAPgSB6pm7U8Uh4wlfwS5QxSEMjMJsy6HpOtSD
	/6
X-Received: by 2002:a05:6a20:a109:b0:3f9:7db7:7358 with SMTP id adf61e73a8af0-4014b65a870mr46356557637.38.1796294207605;
        Thu, 03 Dec 2026 02:36:47 -0800 (PST)
X-Received: by 2002:a05:6a20:a109:b0:3f9:7db7:7358 with SMTP id adf61e73a8af0-4014b65a870mr46356530637.38.1796294207135;
        Thu, 03 Dec 2026 02:36:47 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872951febsm23361403b3a.14.2026.12.03.02.36.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:36:46 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 16:06:11 +0530
Subject: [PATCH v4 01/10] dt-bindings: phy: qcom,edp-phy: Add DP PHY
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
Message-Id: <20261203-nord-drv-dt-v4-1-a899d23af07a@oss.qualcomm.com>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
In-Reply-To: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796294189; l=1366;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=htFubjaJPIibVGGK/b3gnFKqJhVT4tGAGnQz5T8JsPY=;
 b=chBWV14x1wI58GsAiStYfuLAg5oq0xOFqbId69uS3mSXfW66MKiXMU7HJMkGdk7g2ahNyRVIb
 T0grncM5qfICeiB+N+5uNEPc5nMZQs/MGbbBimZVx8ltREEOGMV+rzD
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=HOVWhYtv c=1 sm=1 tr=0 ts=6b114643 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=kfPMoZk3nD7OVdbVor8A:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-ORIG-GUID: 9PgOQXoub5wS8oxaaTNhSZhF8YUuGVm0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX2sYskWl90iTZ
 ZjWKNYdz7NNfjBS0tNqtORpbWkXlZ5L0meWfTpmOVhImVI4Cbf9NWlGl59NMBj88OpK1tpkeq52
 jbrEVY9qYuh3zF+4ogcYZMm5ojm8dlxGLALPrsg6hcqj9uW9ZKb0BRHVh0+rby+X3GUFb76ips8
 vlyiuyp5jw1rqBZHqWJcolNHMXVfsj4qLTyPtZ/P7VaRULgcT3GSoS0j28I5geDNY1U6L/gi9XL
 98Bx/gzj/9ixawtyxHttI/KqRryqajQ20Ng5mSib/BwXyWdHxty/HAAobDuf+vlq3xfnG2QA/+j
 ZKCSMSib8pfvsoj6ZHHI+WTl3JxvbW+7zQYZD+udvturTwE7DS0N93xA65D5ce1xzq/bUNr8dRo
 nl9cdJg7fCMBEX5ImiWLMQ4sgCo/j0ijhrg2sWLzQOBIAWKzE8d+1SdafihCUIMQ0RNA5dvAm34
 tfEX1JgpDK8Ock015rg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX+g4lrorZ/xWf
 GN4rN9iQx2xPLMZ911qaicQM5mpgPUhy6PqlBrwONv/q7kZ9/HhTiPN2tfVjK4ZOU+QpIAoNbLI
 BLNVk8YepGY2fz1w00a5WoWeN79mluI=
X-Proofpoint-GUID: 9PgOQXoub5wS8oxaaTNhSZhF8YUuGVm0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 adultscore=0 bulkscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030042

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

